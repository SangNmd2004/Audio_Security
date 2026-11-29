"""Replay raw UART/programmer evidence without trusting runner PASS labels."""
from pathlib import Path
import csv
import hashlib
import json
import re
import serial

HERE = Path(__file__).parent
ROOT = HERE.parents[1]
RUNS = {
    'baseline': 'hardened_20261125_231633_a50cd50c',
    'rekey': 'hardened_20261125_231708_bff900cc',
    'negative': 'hardened_20261125_231738_108a39a7',
    'baseline_restored': 'hardened_20261125_231810_5d2b2240',
}
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
manifest = json.loads((HERE / 'manifest.json').read_text())
rows = []
receipts = []
for role, name in RUNS.items():
    folder = ROOT / 'build/security/rekey_v3_board_runs' / name
    raw = folder / 'uart.txt'
    text = raw.read_bytes().decode('utf-8', errors='replace')
    result_path = folder / 'result.json'
    result = json.loads(result_path.read_text())
    program = (folder / 'program.txt').read_text(errors='replace')
    assert 'V3_PROGRAM_PASS' in program and 'SG_HARDWARE_VERIFIED' in program
    assert 'V3_PROGRAM_ERROR=' not in program
    assert result['board_quiesced'] is True
    saved = json.loads((folder / 'manifest.json').read_text())
    assert saved['artifacts']['rekey_v3.bit']['sha256'] == manifest['artifacts']['rekey_v3.bit']['sha256']
    for item in saved['artifacts'].values():
        assert sha(Path(item['path'])) == item['sha256']
    assert len(re.findall(r'SESSION_READY SINGLE_NODE KEM_CALLS=1\b', text)) == 1
    if role == 'negative':
        matches = re.findall(r'STREAM_V1 FAIL phase=(\d+) auth_err=(\d+) quiesced=(\d+) files_closed=(\d+)', text)
        assert len(matches) == 1 and tuple(map(int, matches[0][2:])) == (1, 1)
        assert int(matches[0][1]) > 0 and 'STREAM_V1 COMPLETE' not in text
        row = dict(role=role, status='NEGATIVE_CONTROL_PASS', samples='', rekeys='',
                   auth_ok='', auth_err=int(matches[0][1]), elapsed_us='', crc='', file='')
    else:
        matches = re.findall(r'STREAM_V1 COMPLETE samples=(\d+) rate=(\d+) blocks=(\d+) (?:rekeys=(\d+) )?input_crc32=([0-9a-f]+) output_crc32=([0-9a-f]+) auth_ok=(\d+) auth_err=(\d+) last_seq=(\d+) elapsed_us=(\d+)(?: max_gap_us=(\d+))? file=(\S+)', text)
        assert len(matches) == 1 and 'STREAM_V1 FAIL' not in text
        n, rate, blocks, rekeys, ic, oc, ok, err, seq, elapsed, gap, filename = matches[0]
        assert (int(n), int(rate), int(blocks), ic, oc) == (1248533, 48000, 305, '91b24bc7', '8c2eec53')
        assert (int(ok), int(err), int(seq)) == (39040, 0, 39039)
        target = 3 if role == 'rekey' else 0
        assert int(rekeys or 0) == target
        events = re.findall(r'STREAM_V1 REKEY epoch=(\d+) target=(\d+) observed_slot=(\d+) arm_busy=(\d+) switch_busy=(\d+) wait_us=(\d+)', text)
        assert len(events) == target
        for i, event in enumerate(events):
            e, t, s, arm, switch, _ = map(int, event)
            assert e == i + 2 and s == t and arm == switch == 3
            if i: assert t - int(events[i-1][1]) == 16
        states = re.findall(r'KEM_CALLS=(\d+) SW_EPOCH=(\d+) TX_EPOCH=(\d+) RX_EPOCH=(\d+)', text)
        assert tuple(map(int, states[-1])) == (1, target+1, target+1, target+1)
        counters = re.findall(r'TX_STATUS=([0-9a-f]+) RX_STATUS=([0-9a-f]+)', text, re.I)
        assert all(int(v, 16) & 7 == 1 for v in counters[-1])
        row = dict(role=role, status='BOARD_STREAMING_PASS', samples=int(n), rekeys=target,
                   auth_ok=int(ok), auth_err=0, elapsed_us=int(elapsed), crc=oc, file=filename)
    rows.append(row)
    receipts.append(dict(role=role, result=str(result_path), result_sha256=sha(result_path),
                         uart=str(raw), uart_sha256=sha(raw), programmer_sha256=sha(folder/'program.txt')))
with serial.Serial('COM3', 115200, timeout=.1):
    pass
summary = dict(status='NEW_IMAGE_BOARD_REGRESSION_PASS', bit_sha256=manifest['artifacts']['rekey_v3.bit']['sha256'],
               rows=rows, receipts=receipts, raw_uart_replay='PASS', baseline_restored='new image in baseline mode, idle/quiesced',
               com3_reopen_verified=True, export_timing_recheck='SKIPPED_AT_USER_REQUEST',
               external_wav_sample_comparison=False, ila_capture_performed=False,
               scope='Single-board digital SD replay, independent model CRC; not live audio or RF')
(HERE / 'summary.json').write_text(json.dumps(summary, indent=2), encoding='utf-8')
with (HERE / 'runs.csv').open('w', newline='', encoding='utf-8-sig') as f:
    writer = csv.DictWriter(f, fieldnames=list(rows[0]))
    writer.writeheader();writer.writerows(rows)
print(json.dumps({'status': summary['status'], 'rows': rows, 'com3_reopen_verified': True}, indent=2))
