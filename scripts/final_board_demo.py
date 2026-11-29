"""Run the frozen final baseline/rekey/restoration demo; keep every attempt."""
from pathlib import Path
import hashlib
import json
import re
import shutil
import subprocess
import sys
import serial

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'reports/final_validation_20261129'
BUNDLE = ROOT / 'reports/new_image_board_20261125_231625/manifest.json'


def main():
    timing = json.loads((OUT/'timing_scope.json').read_text())
    ccm = json.loads((OUT/'ccm/summary.json').read_text())
    assert timing['payload_exact_match'] and timing['CDC_critical_rules'] == 0
    assert ccm['status'] == 'CCM_RTL_FIXED_VECTOR_PASS'
    protocol = json.loads((OUT/'demo_protocol.json').read_text())
    assert protocol['status'] == 'FROZEN_BEFORE_DEMO'
    attempt = sys.argv[1] if len(sys.argv) > 1 else 'demo'
    assert re.fullmatch(r'demo(?:_\d+)?', attempt), 'Invalid attempt name'
    folder = OUT / attempt
    folder.mkdir(exist_ok=False)
    results = []
    for item in protocol['order']:
        args = [sys.executable, str(ROOT/'scripts/run_streaming_hardened.py'),
                '--bundle', str(BUNDLE), '--input', str(ROOT/'Measure/input.wav'),
                '--rekeys', str(item['rekeys'])]
        p = subprocess.run(args, cwd=ROOT, stdout=subprocess.PIPE,
                           stderr=subprocess.STDOUT, timeout=240)
        log = folder / (item['role'] + '_console.txt')
        log.write_bytes(p.stdout)
        matches = re.findall(r'Receipt: (.+)', p.stdout.decode(errors='replace'))
        if not matches:
            raise RuntimeError('No receipt; stop without resetting an unknown state')
        receipt = Path(matches[-1].strip())
        result = json.loads(receipt.read_text())
        destination = folder / item['role']
        destination.mkdir()
        for name in ('result.json', 'uart.txt', 'program.txt', 'manifest.json', 'program_stream.tcl'):
            shutil.copy2(receipt.parent/name, destination/name)
        record = {'role': item['role'], 'receipt': str(receipt),
                  'exit': p.returncode, 'result': result,
                  'source_receipt_sha256': hashlib.sha256(receipt.read_bytes()).hexdigest()}
        results.append(record)
        (folder/'progress.json').write_text(json.dumps(results, indent=2)+'\n')
        print(item['role'] + ': ' + result['status'], flush=True)
        if p.returncode or result['status'] != 'BOARD_STREAMING_PASS':
            raise RuntimeError('Demo failed; keep receipt and stop. No automatic retry/reset.')
        assert result['board_quiesced'] and result['model_crc_match']
        assert result['rekeys'] == item['rekeys'] and result['auth_err'] == 0
    with serial.Serial('COM3', 115200, timeout=.1):
        pass
    summary = {'status': 'FINAL_DIGITAL_DEMO_PASS', 'board': True,
               'runs': len(results), 'total_authenticated_frames': sum(x['result']['auth_ok'] for x in results),
               'rekey_events': results[1]['result']['rekey_events'],
               'restored_baseline_file': results[-1]['result']['published_file'],
               'board_quiesced': True, 'COM3_reopened_and_released': True,
               'PC_WAV_sample_comparison_new_files': False,
               'scope': 'Single-kit file loopback and CRC/model verification; no RF/live audio. Not a new paired performance cohort.'}
    (folder/'summary.json').write_text(json.dumps(summary, indent=2)+'\n')
    print('FINAL_DIGITAL_DEMO_PASS', flush=True)


if __name__ == '__main__':
    main()
