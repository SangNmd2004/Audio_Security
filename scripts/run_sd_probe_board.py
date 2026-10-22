"""Automate SD latency probe on board ZC702 over UART/JTAG."""
import argparse, datetime, hashlib, json, re, subprocess, time
from pathlib import Path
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
    script = out / 'program_probe.tcl'
    script.write_text('if {[catch {\n' + body + '\n} message]} {puts "V3_PROGRAM_ERROR=$message";exit 1}\nexit 0\n')
    return script

def parse_probe_output(text):
    m_read = re.search(r'\[SD_PROBE\] READ:\s+ops=(\d+)\s+bytes=(\d+)\s+min_us=(\d+)\s+max_us=(\d+)\s+avg_us=(\d+)\s+stalls=(\d+)\s+max_streak=(\d+)\s+err=(\d+)', text)
    m_write = re.search(r'\[SD_PROBE\] WRITE:\s+ops=(\d+)\s+bytes=(\d+)\s+min_us=(\d+)\s+max_us=(\d+)\s+avg_us=(\d+)\s+stalls=(\d+)\s+max_streak=(\d+)\s+err=(\d+)', text)
    m_sync = re.search(r'\[SD_PROBE\] SYNC:\s+ops=(\d+)\s+min_us=(\d+)\s+max_us=(\d+)\s+avg_us=(\d+)\s+stalls=(\d+)\s+max_streak=(\d+)\s+err=(\d+)', text)
    m_hist_r = re.search(r'\[SD_PROBE\] HISTOGRAM READ:\s+([^\r\n]+)', text)
    m_hist_w = re.search(r'\[SD_PROBE\] HISTOGRAM WRITE:\s+([^\r\n]+)', text)
    m_rec = re.search(r'\[SD_PROBE\] MAX_STALL_US=(\d+)\s+RECOMMENDED_N=(\d+)', text)
    m_res = re.search(r'\[SD_PROBE\] RESULT=(PASS|FAIL)', text)

    if not (m_read and m_write and m_sync and m_rec and m_res):
        raise ValueError('Incomplete SD probe report in UART stream')

    def to_dict(m, is_sync=False):
        g = list(map(int, m.groups()))
        if is_sync:
            return dict(ops=g[0], min_us=g[1], max_us=g[2], avg_us=g[3], stalls=g[4], max_streak=g[5], err=g[6])
        return dict(ops=g[0], bytes=g[1], min_us=g[2], max_us=g[3], avg_us=g[4], stalls=g[5], max_streak=g[6], err=g[7])

    return {
        'status': 'BOARD_SD_PROBE_' + m_res.group(1),
        'read': to_dict(m_read),
        'write': to_dict(m_write),
        'sync': to_dict(m_sync, is_sync=True),
        'histogram_read': m_hist_r.group(1).strip() if m_hist_r else '',
        'histogram_write': m_hist_w.group(1).strip() if m_hist_w else '',
        'max_stall_us': int(m_rec.group(1)),
        'recommended_pool_n': int(m_rec.group(2)),
        'result': m_res.group(1)
    }

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--bundle', type=Path, default=ROOT / 'build/security/streaming_sg_probe_deploy/manifest.json')
    parser.add_argument('--port', default='COM3')
    parser.add_argument('--blocks', type=int, default=1000)
    args = parser.parse_args()

    manifest = json.loads(args.bundle.read_text())
    out = ROOT / 'build/security/rekey_v3_board_runs' / f'sd_probe_{datetime.datetime.now().strftime("%Y%m%d_%H%M%S")}'
    out.mkdir(parents=True, exist_ok=True)

    script = loader(out, manifest)
    with serial.Serial(args.port, 115200, timeout=0.1) as port, open(out / 'uart.txt', 'wb') as log, open(out / 'program_output.txt', 'w') as tool:
        port.reset_input_buffer()
        print('Programming board with streaming ELF...')
        p = subprocess.Popen([XSCT, str(script)], stdout=tool, stderr=subprocess.STDOUT, cwd=ROOT)
        text = ''
        t_end = time.monotonic() + 90
        while not re.search(PROMPT, text):
            if time.monotonic() > t_end: raise TimeoutError('Timeout waiting for initial UART prompt')
            b = port.read(4096)
            if b: log.write(b); log.flush(); text += b.decode('ascii', 'replace')

        print('UART ready! Triggering SD probe (P)...')
        port.write(b'P\r\n')
        port.flush()

        t_end = time.monotonic() + 180
        while not re.search(r'\[SD_PROBE\] RESULT=(PASS|FAIL)', text):
            if time.monotonic() > t_end: raise TimeoutError('Timeout waiting for SD probe completion')
            b = port.read(4096)
            if b: log.write(b); log.flush(); text += b.decode('ascii', 'replace')

        code = p.wait(timeout=20)
        report = parse_probe_output(text)
        report['raw_uart_log'] = str(out / 'uart.txt')
        report['programmer_exit_code'] = code

        res_path = ROOT / 'docs/results/SD_LATENCY_20261020.json'
        res_path.write_text(json.dumps(report, indent=2), encoding='utf-8')
        (out / 'result.json').write_text(json.dumps(report, indent=2), encoding='utf-8')

        print('=== SD PROBE BOARD RESULTS ===')
        print(f"Status: {report['status']}")
        print(f"Read:  min={report['read']['min_us']}us, max={report['read']['max_us']}us, avg={report['read']['avg_us']}us, stalls={report['read']['stalls']}")
        print(f"Write: min={report['write']['min_us']}us, max={report['write']['max_us']}us, avg={report['write']['avg_us']}us, stalls={report['write']['stalls']}")
        print(f"Sync:  min={report['sync']['min_us']}us, max={report['sync']['max_us']}us, avg={report['sync']['avg_us']}us, stalls={report['sync']['stalls']}")
        print(f"Max Stall: {report['max_stall_us']} us")
        print(f"Recommended Pool N: {report['recommended_pool_n']}")
        print(f"Saved: {res_path}")

if __name__ == '__main__':
    main()
