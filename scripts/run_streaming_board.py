"""Automate Streaming Multi-Buffer Audio on ZC702 board over JTAG/UART."""
import argparse, datetime, json, re, subprocess, time, zlib, wave
from pathlib import Path
import numpy as np
import serial

ROOT = Path(__file__).resolve().parents[1]
XSCT = 'D:/Xilinx/Vitis/2020.2/bin/xsct.bat'
PROMPT = r'Select \(6=session, S=SD rekey, B=SD baseline, D=status\): '

def loader(out, bundle):
    def path(name): return Path(bundle['artifacts'][name]['path']).as_posix()
    body = f'''connect -url tcp:127.0.0.1:3121
if {{[llength [targets -target-properties -filter {{name =~ "APU*"}}]]!=1}} {{error "Expected exactly one APU"}}
targets -set -nocase -filter {{name =~ "APU*"}}
rst -system
after 1000
targets -set -nocase -filter {{name =~ "ARM*#0"}}
catch {{stop}}
fpga -file {{{path('rekey_v3.bit')}}}
uplevel #0 [list source {{{path('ps7_init.tcl')}}}]
ps7_init
ps7_post_config
rst -processor
bpremove -all
configparams force-mem-access 1
foreach address {{0x40020000 0x40030000 0x4004000c}} expected {{53454333 53454333 41443132}} {{
 set value [mrd $address 1]
 puts "V3_REGISTER $value"
 if {{![regexp [format {{:\\s+%s}} $expected] $value]}} {{error "ID mismatch at $address"}}
}}
set sg_value [mrd 0x40000004 1]
if {{![regexp {{:\\s+([0-9a-fA-F]+)}} $sg_value unused hex]}} {{error "Cannot read DMA SG capability"}}
scan $hex %x sg_status
if {{!($sg_status & 8)}} {{error "SG hardware required; refuse Simple bit"}}
puts "SG_HARDWARE_VERIFIED"
configparams force-mem-access 0
dow {{{path('rekey_v3.elf')}}}
con
after 1000
puts "V3_PROGRAM_PASS"
disconnect
'''
    script = out / 'program_stream.tcl'
    script.write_text('if {[catch {\n' + body + '\n} message]} {puts "V3_PROGRAM_ERROR=$message";exit 1}\nexit 0\n')
    return script

def parse_stream_output(text, negative_control=False):
    m_kem = re.search(r'SESSION_READY SINGLE_NODE KEM_CALLS=(\d+)(?: KEYGEN_US=(\d+) ENCAPS_US=(\d+) DECAPS_US=(\d+))? KEM_US=(\d+) INIT_KDF_US=(\d+) EPOCH=1', text)
    if not m_kem: raise ValueError('KEM session setup failed')

    kem_info = {
        'kem_calls': int(m_kem.group(1)),
        'keygen_us': int(m_kem.group(2)) if m_kem.group(2) else None,
        'encaps_us': int(m_kem.group(3)) if m_kem.group(3) else None,
        'decaps_us': int(m_kem.group(4)) if m_kem.group(4) else None,
        'kem_us': int(m_kem.group(5)),
        'init_kdf_us': int(m_kem.group(6))
    }

    if negative_control:
        m_fail = re.search(r'\[STREAM\] STREAM_V1 FAIL phase=(\d+) auth_err=(\d+)', text)
        m_diag = re.search(r'\[V3\] TX_STATUS=([0-9a-fA-F]+) RX_STATUS=([0-9a-fA-F]+) AUTH_OK=(\d+) AUTH_ERR=(\d+)', text)
        auth_err = int(m_fail.group(2)) if m_fail else (int(m_diag.group(4)) if m_diag else 0)
        if auth_err == 0: raise ValueError('Negative control did not detect expected MAC auth error')
        return {
            'status': 'NEGATIVE_CONTROL_PASS',
            'auth_err': auth_err,
            'fail_phase': int(m_fail.group(1)) if m_fail else None,
            'note': 'Intentionally skewed rekey triggered hardware MAC auth error and failed closed as expected',
            **kem_info
        }

    m_done = re.search(r'STREAM_V1 COMPLETE samples=(\d+) rate=(\d+) blocks=(\d+) (?:rekeys=(\d+) )?input_crc32=([0-9a-fA-F]+) output_crc32=([0-9a-fA-F]+) auth_ok=(\d+) auth_err=(\d+) last_seq=(\d+) elapsed_us=(\d+)(?: max_gap_us=(\d+))? file=(\S+)', text)
    if not m_done: raise ValueError('STREAM_V1 did not complete successfully')

    g = m_done.groups()
    rekey_events = []
    for m in re.finditer(r'STREAM_V1 REKEY epoch=(\d+) target=(\d+) observed_slot=(\d+) arm_busy=(\d+) switch_busy=(\d+) wait_us=(\d+)', text):
        rekey_events.append({
            'epoch': int(m.group(1)), 'target': int(m.group(2)), 'observed_slot': int(m.group(3)),
            'arm_busy': int(m.group(4)), 'switch_busy': int(m.group(5)), 'wait_us': int(m.group(6))
        })

    return {
        'status': 'BOARD_STREAMING_PASS',
        'samples': int(g[0]), 'sample_rate': int(g[1]), 'blocks': int(g[2]),
        'rekeys': int(g[3]) if g[3] is not None else 0,
        'rekey_events': rekey_events,
        'input_crc32': g[4].lower(), 'output_crc32': g[5].lower(),
        'auth_ok': int(g[6]), 'auth_err': int(g[7]), 'last_seq': int(g[8]),
        'elapsed_us': int(g[9]),
        'max_gap_us': int(g[10]) if g[10] else None,
        'published_file': g[11],
        **kem_info
    }

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rekeys', type=int, default=3, help='Number of in-flight rekeys (0 for baseline, default 3)')
    parser.add_argument('--negative-control', action='store_true', help='Execute negative control test with skewed rekeying')
    args = parser.parse_args()

    bundle_path = ROOT / 'build/security/streaming_sg_probe_deploy/manifest.json'
    bundle = json.loads(bundle_path.read_text())
    out = ROOT / 'build/security/rekey_v3_board_runs' / f'streaming_{datetime.datetime.now().strftime("%Y%m%d_%H%M%S")}'
    out.mkdir(parents=True, exist_ok=True)

    script = loader(out, bundle)
    with serial.Serial('COM3', 115200, timeout=0.1) as port, open(out / 'uart.txt', 'wb') as log, open(out / 'program.txt', 'w') as tool:
        port.reset_input_buffer()
        print(f'Programming board (rekeys={args.rekeys}, neg_ctrl={args.negative_control})...')
        p = subprocess.Popen([XSCT, str(script)], stdout=tool, stderr=subprocess.STDOUT, cwd=ROOT)
        text = ''
        t_end = time.monotonic() + 90
        while not re.search(PROMPT, text):
            if time.monotonic() > t_end: raise TimeoutError('Timeout waiting for initial UART prompt')
            b = port.read(4096)
            if b: log.write(b); log.flush(); text += b.decode('ascii', 'replace')

        print('UART ready! Establishing session (6)...')
        port.write(b'6\r\n'); port.flush()
        t_end = time.monotonic() + 30
        while not re.search(r'SESSION_READY', text):
            if time.monotonic() > t_end: raise TimeoutError('Timeout waiting for SESSION_READY')
            b = port.read(4096)
            if b: log.write(b); log.flush(); text += b.decode('ascii', 'replace')

        while not re.search(PROMPT, text[text.find('SESSION_READY'):]):
            b = port.read(4096)
            if b: log.write(b); log.flush(); text += b.decode('ascii', 'replace')

        cmd_char = b'X\r\n' if args.negative_control else (b'K\r\n' if args.rekeys > 0 else b'T\r\n')
        print(f'Session ready! Triggering streaming run ({cmd_char.decode().strip()})...')
        port.write(cmd_char); port.flush()

        t_end = time.monotonic() + 180
        while not re.search(r'\[STREAM\] STREAM_V1 (COMPLETE|FAIL)', text):
            if time.monotonic() > t_end: raise TimeoutError('Timeout waiting for STREAM_V1 completion')
            b = port.read(4096)
            if b: log.write(b); log.flush(); text += b.decode('ascii', 'replace')

        print('Streaming finished! Requesting diagnostic (D)...')
        port.write(b'D\r\n'); port.flush()
        t_end = time.monotonic() + 15
        while not re.search(PROMPT, text[text.find('STREAM_V1'):]):
            if time.monotonic() > t_end: break
            b = port.read(4096)
            if b: log.write(b); log.flush(); text += b.decode('ascii', 'replace')

        code = p.wait(timeout=20)
        report = parse_stream_output(text, negative_control=args.negative_control)
        report['raw_uart_log'] = str(out / 'uart.txt')
        report['programmer_exit_code'] = code

        if not args.negative_control:
            from audio_reference import model_pcm
            with wave.open(str(ROOT / 'Measure/input.wav'), 'rb') as w: ref_raw = w.readframes(w.getnframes())
            expected_pcm = model_pcm(np.frombuffer(ref_raw, dtype='<i2')).tobytes()
            expected_crc = f'{zlib.crc32(expected_pcm):08x}'
            report['expected_output_crc32'] = expected_crc
            report['model_crc_match'] = (report['output_crc32'] == expected_crc)
            report['realtime_ratio'] = round(report['elapsed_us'] / 26011104, 3)

        res_filename = 'STREAMING_NEG_CTRL_20261020.json' if args.negative_control else ('STREAMING_REKEY_BOARD_20261020.json' if args.rekeys > 0 else 'STREAMING_BOARD_PASS_20261020.json')
        res_path = ROOT / 'docs/results' / res_filename
        res_path.write_text(json.dumps(report, indent=2), encoding='utf-8')
        (out / 'result.json').write_text(json.dumps(report, indent=2), encoding='utf-8')

        print('=== STREAMING BOARD RESULTS ===')
        print(f"Status: {report['status']}")
        print(f"KEM Breakdown: KeyGen={report.get('keygen_us')} us, Encaps={report.get('encaps_us')} us, Decaps={report.get('decaps_us')} us, Total={report.get('kem_us')} us, KDF={report.get('init_kdf_us')} us")
        if not args.negative_control:
            print(f"Samples: {report['samples']}, Blocks: {report['blocks']}, Rekeys confirmed: {len(report['rekey_events'])}")
            print(f"Output CRC: {report['output_crc32']} (Match: {report['model_crc_match']}), Max Gap: {report.get('max_gap_us')} us, Realtime Ratio: {report.get('realtime_ratio')}")
            print(f"Auth OK: {report['auth_ok']}, Auth Err: {report['auth_err']}, File: {report['published_file']}")
        else:
            print(f"Negative Control: Auth Err={report['auth_err']}, Phase={report['fail_phase']}, Result: PASS (Fail-Closed)")
        print(f"Saved: {res_path}")

if __name__ == '__main__':
    main()
