"""Bind an existing production bit to a checkpoint and summarize new reports."""
from pathlib import Path
import collections
import hashlib
import json
import re
import struct
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
OUT = (Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else
       ROOT / 'reports/final_validation_20261129/timing')
RUN = (Path(sys.argv[2]).resolve() if len(sys.argv) > 2 else
       Path('D:/PVHop/pvhop.runs/impl_1'))
ARCHIVE = (Path(sys.argv[3]).resolve() if len(sys.argv) > 3 else
           ROOT / 'reports/new_image_board_20261125_231625/rekey_v3.bit')


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def payload(data):
    pos = 2 + struct.unpack('>H', data[:2])[0]
    assert struct.unpack('>H', data[pos:pos + 2])[0] == 1
    pos += 2
    while pos < len(data):
        tag = data[pos:pos + 1]
        pos += 1
        width = 4 if tag == b'e' else 2
        size = int.from_bytes(data[pos:pos + width], 'big')
        pos += width
        value = data[pos:pos + size]
        assert len(value) == size
        pos += size
        if tag == b'e':
            assert pos == len(data)
            return value
    raise ValueError('Missing configuration payload')


def main():
    OUT.mkdir(parents=True, exist_ok=False)
    bit = RUN / 'design_1_wrapper.bit'
    dcp = RUN / 'design_1_wrapper_routed.dcp'
    assert sha(bit) == sha(ARCHIVE)
    before = {'archived_bit_sha256': sha(ARCHIVE), 'run_bit_sha256': sha(bit),
              'checkpoint_sha256': sha(dcp), 'checkpoint': str(dcp),
              'run_bit': str(bit), 'no_synthesis_or_implementation': True}
    (OUT / 'provenance.json').write_text(json.dumps(before, indent=2) + '\n')
    command = ['D:/Xilinx/Vivado/2020.2/bin/vivado.bat', '-mode', 'batch',
               '-source', str(ROOT / 'scripts/final_timing_audit.tcl'),
               '-log', str(OUT / 'vivado.log'), '-journal', str(OUT / 'vivado.jou'),
               '-tclargs', str(OUT), str(dcp)]
    p = subprocess.run(command, cwd=OUT, stdout=subprocess.PIPE,
                       stderr=subprocess.STDOUT, timeout=900)
    (OUT / 'console.txt').write_bytes(p.stdout)
    if p.returncode or not (OUT / 'complete.txt').exists():
        (OUT / 'failure.json').write_text(json.dumps({'exit': p.returncode,
                        'status': 'AUDIT_TOOL_FAILED_NO_BUILD_LAUNCHED'}, indent=2))
        raise SystemExit('Timing audit tool failed; inspect scripted summary')
    rows = [s.split('\t') for s in (OUT / 'metrics.tsv').read_text().splitlines()]
    slack = {r[0]: float(r[1]) for r in rows if r[0].startswith('slack_')}
    original = payload(ARCHIVE.read_bytes())
    exported = payload((OUT / 'checkpoint_reexport.bit').read_bytes())
    timing = (OUT / 'timing_summary.rpt').read_text(errors='replace')
    cdc = (OUT / 'cdc.rpt').read_text(errors='replace')
    checks = (OUT / 'check_timing.rpt').read_text(errors='replace')
    result = dict(before, **slack, status='EXISTING_CHECKPOINT_REPORTS_CAPTURED',
        payload_exact_match=original == exported,
        archived_payload_sha256=hashlib.sha256(original).hexdigest(),
        reexport_payload_sha256=hashlib.sha256(exported).hexdigest(),
        drc_severities=dict(collections.Counter(r[1] for r in rows if r[0] == 'drc')),
        cdc_rule_rows=[s.strip() for s in cdc.splitlines()
                       if re.match(r'^\s*CDC-\d+\s', s)],
        timing_check_counts=re.findall(r'checking\s+(\w+)\s+\((\d+)\)', checks),
        timing_summary_met='All user specified timing constraints are met' in timing,
        scope='Constrained paths only; CDC/unconstrained crossings require review.',
        source_artifacts_unchanged=sha(bit) == before['run_bit_sha256'] and
                                  sha(dcp) == before['checkpoint_sha256'])
    (OUT / 'summary.json').write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
