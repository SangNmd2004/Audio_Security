"""Reject partial/incorrect streaming evidence before assigning board PASS."""
import importlib.util
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT/'scripts'))
spec = importlib.util.spec_from_file_location('stream_runner', ROOT/'scripts/run_streaming_hardened.py')
m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)


def main():
    report = dict(kem_calls=1, samples=1248533, sample_rate=48000, blocks=305,
                  rekeys=3, auth_ok=39040, auth_err=0, last_seq=39039,
                  input_crc32='91b24bc7', output_crc32='8c2eec53',
                  rekey_events=[dict(epoch=i+2,target=56+16*i,observed_slot=56+16*i,
                                     arm_busy=3,switch_busy=3) for i in range(3)])
    expected = dict(samples=1248533,sample_rate=48000,input_crc32='91b24bc7',output_crc32='8c2eec53')
    m.validate(report, expected, 3)
    for field, value in [('samples',1),('blocks',304),('rekeys',0),('auth_ok',1),
                         ('auth_err',1),('last_seq',1),('kem_calls',2),('output_crc32','00000000')]:
        bad = dict(report, **{field:value})
        try:
            m.validate(bad,expected,3)
        except ValueError:
            continue
        raise AssertionError(field)
    bad = dict(report,rekey_events=[dict(r,switch_busy=0) for r in report['rekey_events']])
    try:
        m.validate(bad,expected,3)
    except ValueError:
        pass
    else:
        raise AssertionError('inactive rekey accepted')
    failure = m.failure_details('FatFS mount failed: 3\nSTREAM_V1 FAIL phase=1 auth_err=0 quiesced=1 files_closed=1')
    assert failure['board_quiesced'] and failure['files_closed'] and failure['fatfs_mount_error'] == 3
    assert not m.failure_details('STREAM_V1 FAIL phase=4 auth_err=1 quiesced=0 files_closed=0')['board_quiesced']
    print('PASS: streaming evidence 10 acceptance/rejection cases')


if __name__ == '__main__':
    main()
