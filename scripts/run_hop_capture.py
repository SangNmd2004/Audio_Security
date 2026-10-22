"""After programming fresh PL/diagnostic ELF: UART -> arm -> G -> ILA -> verify."""
import argparse
from datetime import datetime
import hashlib
import json
import os
from pathlib import Path
import queue
import re
import subprocess
import threading
import time
import uuid
import serial
from verify_hop_ila import verify as verify_hops, MODES
from verify_dds_ila import verify as verify_dds

ROOT = Path(__file__).resolve().parents[1]


def uart_read(port, log):
    size = min(port.in_waiting, 4096)
    if not size: return ''
    data = port.read(size)
    log.write(data); log.flush()
    return data.decode('ascii', errors='replace')


def wait_ready(port, mode, log, timeout):
    deadline = time.monotonic() + timeout
    text = ''
    while time.monotonic() < deadline:
        text = (text + uart_read(port, log))[-65536:]
        if 'HOPTEST_V1 BEGIN' in text or 'HOPTEST_V1 FAIL' in text:
            raise RuntimeError('Firmware already running or failed; reprogram fresh PL and diagnostic ELF')
        match = re.search(r'HOPTEST_V1 READY[^\r\n]*[\r\n]', text)
        if match:
            line = match.group().strip()
            fields = dict(re.findall(r'(\w+)=([0-9a-f]+)', line))
            lo, hi, dwell = MODES[mode]
            start, stop = lo * 2**28 // 200000000, hi * 2**28 // 200000000
            expected = dict(mode=str(mode), start_ftw=str(start), step_ftw=str((stop-start)//63),
                            period20=str((dwell+9)//10), epoch='1', session='0123456789abcdef')
            if any(fields.get(k) != v for k, v in expected.items()):
                raise RuntimeError('READY parameters do not match selected diagnostic mode: ' + line)
            return line
        time.sleep(0.005)
    raise TimeoutError('No diagnostic READY. Close PuTTY, freshly program PL, run hop_diagnostic.elf, then retry')


def stop_process(proc):
    if proc.poll() is not None: return
    if os.name == 'nt' and proc.pid:
        subprocess.run(['taskkill', '/PID', str(proc.pid), '/T', '/F'], capture_output=True, timeout=10)
    else:
        proc.terminate()
    proc.wait(timeout=5)


def collect(args, output, port, uart_log, popen):
    env = os.environ.copy()
    env.update(HOP_AUTO_RUN='1', HOP_AUTO_LTX=str(args.ltx.resolve()), HOP_AUTO_OUTPUT=str(output),
               HOP_AUTO_DDS=str(args.dds), HOP_AUTO_HW_URL=args.hw_url,
               HOP_AUTO_TARGET=args.target, HOP_AUTO_DEVICE=args.device)
    command = [str(args.vivado), '-mode', 'batch', '-notrace', '-nolog', '-nojournal',
               '-source', str(ROOT / 'scripts/capture_hop_auto.tcl')]
    flags = subprocess.CREATE_NO_WINDOW if os.name == 'nt' else 0
    proc = popen(command, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                 stdin=subprocess.DEVNULL, text=True, encoding='utf-8', errors='replace',
                 bufsize=1, creationflags=flags)
    events = queue.Queue()
    def reader():
        try:
            for line in proc.stdout: events.put(line)
        finally: events.put(None)
    worker = threading.Thread(target=reader, daemon=True); worker.start()
    armed = complete = eof = False
    uart = ''; deadline = time.monotonic() + args.timeout
    try:
        with (output / 'vivado_console.txt').open('w', encoding='utf-8') as console:
            while True:
                uart = (uart + uart_read(port, uart_log))[-65536:]
                if time.monotonic() >= deadline: raise TimeoutError('Vivado/capture deadline exceeded')
                try: line = events.get(timeout=0.02)
                except queue.Empty:
                    if eof and proc.poll() is not None: break
                    continue
                if line is None:
                    eof = True
                    if proc.poll() is not None: break
                    continue
                console.write(line); console.flush(); message = line.strip()
                if message == 'HOP_AUTO_ARMED':
                    if armed: raise RuntimeError('Duplicate ARMED marker')
                    port.write(b'G'); port.flush(); armed = True
                    print('[HOP] ILA armed; sent G.', flush=True)
                elif message == 'HOP_AUTO_COMPLETE': complete = True
                elif message.startswith('HOP_AUTO_ERROR='): raise RuntimeError(message)
        uart += uart_read(port, uart_log)
        if proc.wait(timeout=5) != 0: raise RuntimeError('Vivado failed; see vivado_console.txt')
        if not armed or not complete: raise RuntimeError('Missing ARMED/COMPLETE handshake')
        if not re.search(rf'HOPTEST_V1 BEGIN mode={args.mode}(?:\s|$)', uart):
            raise RuntimeError('Missing matching firmware BEGIN acknowledgement')
        if (output / 'capture_status.txt').read_text().strip() != 'COMPLETE':
            raise RuntimeError('Backend did not finish capture')
    finally:
        stop_process(proc)
        worker.join(timeout=1)
        if not worker.is_alive(): proc.stdout.close()


def preflight(args):
    for path in (args.vivado, args.ltx):
        if not path.is_file(): raise FileNotFoundError(f'{path}; stage the new build first')
    required = ['hop_ila_src', 'hop_ila_dst'] + (['system_ila_1'] if args.dds else [])
    text = args.ltx.read_text(encoding='utf-8')
    if any(name not in text for name in required): raise ValueError('Old/mismatched LTX: required ILAs missing')


def run_capture(args, serial_factory=serial.Serial, popen=subprocess.Popen):
    stamp = datetime.now().strftime('%Y%m%d_%H%M%S') + '_' + uuid.uuid4().hex[:8]
    output = (args.output_root / stamp).resolve(); output.mkdir(parents=True)
    report = dict(status='RUNNING', mode=args.mode, port=args.port, baud=args.baud,
                  run_dir=str(output), public_test_only=True, dds_requested=bool(args.dds),
                  scope='Digital PRF/CDC/DDS only; no DAC/LO/RF measurement')
    port = None
    try:
        preflight(args)
        report['ltx_sha256'] = hashlib.sha256(args.ltx.read_bytes()).hexdigest()
        with (output / 'uart.txt').open('wb') as log:
            port = serial_factory(port=args.port, baudrate=args.baud, timeout=0,
                                  write_timeout=2, rtscts=False, dsrdtr=False)
            port.write(str(args.mode).encode('ascii')); port.flush()
            report['ready'] = wait_ready(port, args.mode, log, args.ready_timeout)
            print('[HOP] Diagnostic READY; opening Hardware Manager.', flush=True)
            collect(args, output, port, log, popen)
        report['hopping'] = verify_hops(output / 'src.csv', output / 'dst.csv', args.mode)
        report['dds_attempt_errors'] = []
        for attempt in range(1, args.dds + 1):
            path = output / f'dds_{attempt}.csv'
            try:
                report['dds'] = dict(verify_dds(path), capture=path.name); break
            except (ValueError, OSError) as error:
                report['dds_attempt_errors'].append(str(error))
        if args.dds and 'dds' not in report: raise RuntimeError('All DDS captures failed verification')
        report['status'] = 'PASS'
    except (Exception, KeyboardInterrupt) as error:
        report.update(status='FAIL', error=f'{type(error).__name__}: {error}')
    finally:
        if port is not None: port.close()
    report['sha256'] = {p.name: hashlib.sha256(p.read_bytes()).hexdigest() for p in output.iterdir()
                        if p.suffix in ('.csv', '.ila') or p.name == 'uart.txt'}
    (output / 'result.json').write_text(json.dumps(report, indent=2), encoding='utf-8')
    return report


def parser():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--mode', type=int, choices=MODES, default=1)
    p.add_argument('--port', default='COM3'); p.add_argument('--baud', type=int, default=115200)
    p.add_argument('--ltx', type=Path, default=ROOT / 'build/security/hop_diagnostic/hop_test.ltx')
    p.add_argument('--vivado', type=Path, default=Path('D:/Xilinx/Vivado/2020.2/bin/vivado.bat'))
    p.add_argument('--output-root', type=Path, default=ROOT / 'build/security/hop_test_runs')
    p.add_argument('--hw-url', default='localhost:3121')
    p.add_argument('--target', default=''); p.add_argument('--device', default='')
    p.add_argument('--dds', type=int, choices=range(6), default=3, help='DDS snapshots, 0 disables')
    p.add_argument('--ready-timeout', type=float, default=15)
    p.add_argument('--timeout', type=float, default=120)
    p.add_argument('--dry-run', action='store_true', help='Print plan without UART/hardware access')
    return p


def main():
    args = parser().parse_args()
    if args.timeout <= 0 or args.ready_timeout <= 0: raise SystemExit('Timeouts must be positive')
    if args.dry_run:
        print(json.dumps(dict(mode=args.mode, port=args.port, baud=args.baud, ltx=str(args.ltx),
                              ltx_exists=args.ltx.is_file(), vivado=str(args.vivado),
                              dds_snapshots=args.dds, hardware_access=False), indent=2)); return
    report = run_capture(args)
    print(f"HOP_TEST_{report['status']}: {report['run_dir']}/result.json")
    if report['status'] != 'PASS': raise SystemExit(report.get('error', 'Capture failed'))


if __name__ == '__main__': main()
