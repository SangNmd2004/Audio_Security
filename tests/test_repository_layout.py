"""Build-plan source closure and include resolution after the layout migration."""
from pathlib import Path
import json
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]


def main():
    profiles = [[], ['--async-rekey'], ['--sg'], ['--sg', '--stream'],
                ['--sg', '--stream', '--custom-analog']]
    with tempfile.TemporaryDirectory() as cwd:
        for profile in profiles:
            plan = json.loads(subprocess.check_output(
                [sys.executable, str(ROOT / 'scripts/build_rekey_v3.py'),
                 '--plan', '--nominal-lab', *profile], cwd=cwd, text=True))
            assert plan['workspace_mutation'] is False
            sources = list(map(Path, plan['sources']))
            assert sources and all(p.is_file() for p in sources)
            assert len(sources) == len(set(sources))
            assert all(p.parent in (ROOT / 'firmware/src', ROOT / 'mlkem_src')
                       for p in sources), 'Firmware still depends on flat root sources'
            for directory in ('firmware/include', 'firmware/src'):
                assert '-I' + str(ROOT / directory) in plan['flags']
    assert (ROOT / 'api.h').is_file() and (ROOT / 'board_config.h').is_file()
    print('PASS: five build profiles resolve sources/includes independently of cwd')


if __name__ == '__main__':
    main()
