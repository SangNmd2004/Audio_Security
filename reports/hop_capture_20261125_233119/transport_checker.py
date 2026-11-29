"""Check observed index->FTW without reading/deriving the live secret hop key."""
import sys
from pathlib import Path
ROOT = Path('D:/XilinxProjects/project_3')
sys.path.insert(0, str(ROOT/'scripts'))
from verify_hop_ila import load_csv


def verify(source, destination, count=1024):
    a = load_csv(Path(source), 0x48535231, count)
    b = load_csv(Path(destination), 0x48445231, count)
    low = 10000000*(1 << 28)//200000000
    high = 30000000*(1 << 28)//200000000
    step = (high-low)//63
    assert all(0 <= s[2] < 64 and d[2] == low+step*s[2] for s, d in zip(a, b))
    for i in range(2, count):
        assert (a[i][1]-a[i-1][1]) & 0xffffffff == 200000
        assert abs(((b[i][1]-b[i-1][1]) & 0xffffffff)-2000000) <= 2
    skew = [((d[1]-b[1][1]) & 0xffffffff)-10*((s[1]-a[1][1]) & 0xffffffff)
            for s, d in zip(a[1:], b[1:])]
    assert max(map(abs, skew)) <= 2
    return {'status': 'OBSERVED_INDEX_CDC_FTW_PASS', 'events': count,
            'channels_seen': len(set(s[2] for s in a)), 'source_period_cycles': 200000,
            'max_relative_cdc_skew_cycles': max(map(abs, skew)),
            'secret_PRF_recomputed': False, 'scope': 'Clock ratio20/200MHz; no absolute CDC latency claim'}
