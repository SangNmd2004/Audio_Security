"""SG loop + real ledger/scheduler/key driver, simulated completion and MMIO/time."""
from pathlib import Path
import shutil,subprocess,tempfile,json
from test_rekey_async_dma import HARNESS as BASE
ROOT=Path(__file__).resolve().parents[1]
MOCK=r'''
static unsigned queued[2],completed[2];
int sgx_open(void){bytes=305*SG_BYTES;return Xil_In32(0x4004000c)==0x41443132?0:-1;}
int sgx_queue(unsigned ch,const sg_item *p){assert(p->id==queued[ch]++);return fault==10?-1:0;}
int sgx_start(void){started=1;return 0;}
int sgx_close(void){return fault==9?-1:0;}
int sgx_reap(unsigned ch,sg_ledger *s){
 if(completed[ch]<queued[ch] && now>=(uint64_t)(completed[ch]+1)*(fault==6?10:3000)){
  if(sg_complete(s,ch,completed[ch]++,SG_BYTES-(fault==2?4:0)))return -1;
 }return 0;
}
void sgx_status(sgx_metrics *m){
 m->busy=(queued[0]>completed[0]?1:0)|(queued[1]>completed[1]?2:0);
 m->errors=fault==1?1:0;m->irq[0]=m->irq[1]=fault==3?0:completed[0]+1;
}
'''
def harness():
    s=BASE.replace('#include "xtime_l.h"','#include "xtime_l.h"\n#include "sg_xilinx.h"')
    s=s.replace('ra_dma_replay(&h,4096,','ra_dma_replay(&h,305*SG_WORDS,')
    return s.replace('int main(int argc,char **argv)',MOCK+'\nint main(int argc,char **argv)')
def main():
    out=ROOT/'build/security/rekey_sg_dma_tests';out.mkdir(parents=True,exist_ok=True)
    with tempfile.TemporaryDirectory() as d:
        p=Path(d);(p/'test.c').write_text(harness())
        (p/'xil_io.h').write_text('#include <stdint.h>\nuint32_t Xil_In32(uintptr_t);void Xil_Out32(uintptr_t,uint32_t);\n')
        (p/'xtime_l.h').write_text('#include <stdint.h>\ntypedef uint64_t XTime;\n#define COUNTS_PER_SECOND 1000000u\nvoid XTime_GetTime(XTime*);\n')
        (p/'sleep.h').write_text('void usleep(unsigned);\n')
        exe=p/'test.exe'
        subprocess.run([shutil.which('gcc'),'-O2','-Wall','-Wextra','-Werror','-Wno-misleading-indentation','-I'+str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),'-I'+str(p),
          *[str(ROOT/'firmware/src'/n) for n in ['rekey_sg_dma.c','sg_ownership.c','rekey_async.c','rekey_v3_hw.c']],str(p/'test.c'),'-o',str(exe)],check=True)
        for case in range(11):
            r=subprocess.run([str(exe),str(case)],capture_output=True,text=True)
            if r.returncode:raise AssertionError(f'case {case}: {r.stdout} {r.stderr}')
            if case not in (0,7):assert 'SGRAM_V1 FAIL' in r.stdout,f'No failure accounting in case {case}'
    (out/'result.json').write_text(json.dumps(dict(status='SG_DMA_MODEL_PASS',board=False,cases=11,blocks=305),indent=2))
    print('PASS: SG DMA model, 305-block wrap + real scheduler/driver, baseline/3 rekeys and 9 faults')
if __name__=='__main__':main()
