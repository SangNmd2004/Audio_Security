"""Bounded public-fixture capture, then restore the same bit with operational ELF."""
import hashlib
import json
import os
import queue
import re
import subprocess
import sys
import threading
import time
from pathlib import Path
import serial

ROOT = Path('D:/XilinxProjects/project_3')
HERE = Path(__file__).parent
sys.path[:0] = [str(ROOT/'scripts'), str(ROOT/'reports/priority_validation_20261119'), str(HERE)]
from run_rekey_v3_board import Console, verify_artifacts
from run_streaming_board import loader, XSCT
from run_hop_capture import stop_process
from verify_v3_hop import verify as verify_hops
from verify_dds_ila import verify as verify_dds
from metadata_checker import verify as verify_metadata

bundle = verify_artifacts(HERE/'public_manifest.json')
result = {'status': 'FAIL', 'public_fixture': True, 'KEM_calls': 0,
          'scope': 'PRF/metadata/CDC/FTW; full 10.24s capture includes post-DMA hops; not RF/live audio'}
capture = None;program = None;armed = False;quiet = True;console = None
try:
    with serial.Serial('COM3', 115200, timeout=.1) as port, (HERE/'uart.txt').open('wb') as log, (HERE/'program.txt').open('w') as tool:
        console = Console(port, log)
        script = loader(HERE, bundle)
        text = script.read_text()
        start = 10000000*(1 << 28)//200000000
        stop = 30000000*(1 << 28)//200000000
        step = (stop-start)//63
        setup = '\nconfigparams force-mem-access 1\n'
        for address, value in [(0x43c00000, 0), (0x43c00008, start), (0x43c0000c, stop),
                               (0x43c00010, stop-start), (0x43c00014, step),
                               (0x43c00018, 63), (0x43c0001c, 2000000), (0x43c00000, 1)]:
            setup += f'mwr 0x{address:08x} 0x{value:08x}\n'
        setup += 'configparams force-mem-access 0\nputs "PUBLIC_HOP_FREQUENCY_CONFIGURED"\n'
        assert text.count('dow {') == 1
        script.write_text(text.replace('dow {', setup+'dow {'))
        program = subprocess.Popen([XSCT, str(script)], stdout=tool, stderr=subprocess.STDOUT, cwd=ROOT)
        console.wait('PV_HOP_READY', 0, 90)
        assert program.wait(timeout=20) == 0
        print('PUBLIC_FIXTURE_READY', flush=True)
        env = os.environ.copy()
        env.update(HOP_AUTO_RUN='1', HOP_AUTO_LTX=bundle['ltx'], HOP_AUTO_OUTPUT=str(HERE),
                   HOP_AUTO_DDS='3', HOP_AUTO_HW_URL='localhost:3121', HOP_AUTO_TARGET='', HOP_AUTO_DEVICE='')
        capture = subprocess.Popen(['D:/Xilinx/Vivado/2020.2/bin/vivado.bat', '-mode', 'batch',
                                    '-notrace', '-nolog', '-nojournal', '-source',
                                    str(ROOT/'scripts/capture_hop_auto.tcl')],
                                   stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True,
                                   encoding='utf-8', errors='replace', env=env, cwd=ROOT)
        messages = queue.Queue()
        def reader():
            for line in capture.stdout:
                messages.put(line)
            messages.put(None)
        threading.Thread(target=reader, daemon=True).start()
        complete = False;deadline = time.monotonic()+180
        with (HERE/'capture_console.txt').open('w', encoding='utf-8') as out:
            while True:
                console.pump()
                if time.monotonic() > deadline:
                    raise TimeoutError('Bounded ILA capture deadline')
                try:
                    line = messages.get(timeout=.02)
                except queue.Empty:
                    continue
                if line is None:
                    break
                out.write(line);out.flush();message = line.strip()
                if message == 'HOP_AUTO_ARMED':
                    assert not armed
                    port.write(b'G');port.flush();armed = True;quiet = False
                    print('ILA_ARMED_PUBLIC_STREAM_STARTED', flush=True)
                if message == 'HOP_AUTO_COMPLETE':
                    complete = True
                if message.startswith('HOP_AUTO_ERROR='):
                    raise RuntimeError(message)
        assert capture.wait(timeout=15) == 0 and armed and complete
        console.wait('PV_HOP_DONE', 0, 20);quiet = True
        text = console.text
        match = re.search(r'PV_HOP_SESSION PUBLIC_MASTER=a0\.\.bf SESSION=([0-9a-f]{16}) KEM_CALLS=0', text)
        assert match and 'STREAM_V1 FAIL' not in text
        assert re.search(r'PV_HOP_DONE rc=0 epoch=4 auth_ok=39040 auth_err=0', text)
        events = [tuple(map(int, v)) for v in re.findall(r'STREAM_V1 REKEY epoch=(\d+) target=(\d+) observed_slot=(\d+) arm_busy=(\d+) switch_busy=(\d+) wait_us=(\d+)', text)]
        assert len(events) == 3 and [e[0] for e in events] == [2, 3, 4]
        assert all(e[1] == e[2] and e[3] == e[4] == 3 for e in events)
        targets = [e[1] for e in events]
        result['metadata'] = verify_metadata(HERE/'src.csv', targets)
        result['hopping'] = verify_hops(HERE/'src.csv', HERE/'dst.csv', bytes.fromhex(match[1]), targets)
        result['dds_errors'] = []
        for i in range(1, 4):
            try:
                result['dds'] = verify_dds(HERE/f'dds_{i}.csv');break
            except Exception as exc:
                result['dds_errors'].append(repr(exc))
        assert 'dds' in result
        result.update(status='BOARD_V3_METADATA_PRF_CDC_FTW_PASS', session=match[1], rekeys=events)
except Exception as exc:
    result['error'] = repr(exc)
    print('CAPTURE_FAILED '+repr(exc), flush=True)
finally:
    # Streaming finishes in a few seconds, before the 1024-hop ILA window closes.
    # A failure after G must not cause a reset while SD/DMA may still be active.
    if not quiet and console is not None:
        text = (HERE/'uart.txt').read_bytes().decode(errors='replace')
        quiet = bool(re.search(r'PV_HOP_DONE rc=0 ', text))
    if capture and capture.poll() is None:
        stop_process(capture)
    if program and program.poll() is None:
        stop_process(program)
    result['stream_quiet_before_restore'] = quiet
    if quiet:
        cmd = ['python', 'scripts/run_streaming_hardened.py', '--bundle',
               'reports/new_image_board_20261125_231625/manifest.json', '--rekeys', '0']
        restore = subprocess.run(cmd, cwd=ROOT, capture_output=True, text=True, errors='replace', timeout=180)
        (HERE/'restore_console.txt').write_text(restore.stdout+restore.stderr, encoding='utf-8')
        found = re.search(r'Receipt: (.+result\.json)', restore.stdout)
        result['restore_return_code'] = restore.returncode
        if found:
            receipt = Path(found[1].strip());r = json.loads(receipt.read_text())
            result['restore_receipt'] = str(receipt)
            result['baseline_restored'] = r['status'] == 'BOARD_STREAMING_PASS' and r['board_quiesced']
        else:
            result['baseline_restored'] = False
    else:
        result['baseline_restored'] = False
    result['sha256'] = {p.name: hashlib.sha256(p.read_bytes()).hexdigest() for p in HERE.iterdir()
                        if p.suffix in ('.csv', '.ila') or p.name == 'uart.txt'}
    (HERE/'result.json').write_text(json.dumps(result, indent=2), encoding='utf-8')
    print('RESULT='+str(HERE/'result.json'), flush=True)
print(json.dumps({k: v for k, v in result.items() if k not in ['sha256', 'dds_errors']}, indent=2), flush=True)
