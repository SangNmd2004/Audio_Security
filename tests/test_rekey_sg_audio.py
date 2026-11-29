"""SG orchestrator pads whole packets; data is published only after validated replay."""
from pathlib import Path
import subprocess,shutil,tempfile,json
from test_rekey_async_audio import HARNESS as BASE
ROOT=Path(__file__).resolve().parents[1]
def main():
    s=BASE.replace('static int fault,','uint32_t sg_test_tx[AR_CAPACITY_WORDS];\nstatic int fault,')
    s=s.replace('p==(uint32_t*)0x02000000','p==sg_test_tx')
    s=s.replace('i->total=1248608;','i->total=fault==5?AR_CAPACITY_WORDS+1:1248608;')
    s=s.replace('assert(n==1248608 && configured==1);','assert(n==1249280 && configured==1);for(unsigned k=1248608;k<n;k++)assert(sg_test_tx[k]==0);assert(sg_test_tx[1248607]==0x55555555);')
    s=s.replace('int r=ra_audio_run(&h,3);','memset(sg_test_tx,0x55,sizeof sg_test_tx);int r=ra_audio_run(&h,3);')
    out=ROOT/'build/security/rekey_sg_audio_tests';out.mkdir(parents=True,exist_ok=True)
    with tempfile.TemporaryDirectory() as d:
        p=Path(d);(p/'test.c').write_text(s)
        header=p/'memory.h';header.write_text('#include <stdint.h>\nextern uint32_t sg_test_tx[2097152];\n')
        exe=p/'test.exe'
        subprocess.run([shutil.which('gcc'),'-Wall','-Wextra','-Werror','-O2','-I'+str(ROOT), '-I'+str(ROOT/'tests/sd_stubs'), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),'-include',str(header),'-DSG_TX_BUFFER=sg_test_tx',str(ROOT/'firmware/src/rekey_sg_audio.c'),str(p/'test.c'),'-o',str(exe)],check=True)
        for case in range(6):subprocess.run([str(exe),str(case)],check=True,capture_output=True)
    (out/'result.json').write_text(json.dumps(dict(status='HOST_PASS',board=False,cases=6,total=1249280),indent=2))
    print('PASS: SG full-packet padding, original-data preservation and no publication after failure')
if __name__=='__main__':main()
