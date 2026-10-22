"""Verify the real Vivado preparation receipt (not a source-text test)."""
from pathlib import Path
import json
ROOT=Path(__file__).resolve().parents[1]
def main():
    path=ROOT/'build/security/rekey_v3_prepare/result.json'
    assert path.exists(),'RED: V3 preparation receipt missing'
    r=json.loads(path.read_text())
    assert r['status']=='BD_VALIDATED' and not r['synthesis_launched'] and not r['board_programmed']
    assert r['baseline_sha256_before']==r['baseline_sha256_after']
    assert r['clock_mhz']==[20,200] and r['connections_preserved']>=12
    assert r['full_axi_cells']==2 and r['address_segments']==8
    assert Path(r['project']).name=='rekey_v3.xpr' and 'rekey_v3' in r['project']
    assert set(r['modules'])=={'aes_ccm_stream_wrapper_v3','loopback_rx_wrapper_v3'}
    print('PASS: real V3 BD validation, clocks, connections, full AXI, addresses and isolated project')
if __name__=='__main__':main()
