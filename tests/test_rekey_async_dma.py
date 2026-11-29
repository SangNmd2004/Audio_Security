"""MMIO/time model integrates real asynchronous scheduler and real V3 driver."""
from pathlib import Path
import shutil,subprocess,tempfile,json
ROOT=Path(__file__).resolve().parents[1]
HARNESS=r'''
#include "rekey_async_dma.h"
#include "xtime_l.h"
#include <assert.h>
#include <stdlib.h>
#include <string.h>
static uint32_t regs[2][16],bytes;static uint64_t now;static int started,fault;
static rv3_session keys;
static int finished(void){return started && now>=(fault==6?40000:800000);}
static void advance(void){if((regs[0][1]&2) && now>=(uint64_t)regs[0][15]*10000){regs[0][1]=1;regs[0][2]=regs[0][14];}
 if((regs[1][1]&2) && now>=(uint64_t)regs[1][15]*10000+500 && fault!=5){regs[1][1]=1;regs[1][2]=regs[1][14];}}
uint32_t Xil_In32(uintptr_t a){advance();if(a==0x4004000c)return fault==8?0:0x41443132;
 if(a==0x40000000||a==0x40000030)return 0;
 if(a==0x40000004||a==0x40000034){if(fault==1 && started)return 0x10;return !started||finished()?(fault==3?2:0x1002):0;}
 if(a==0x40000058)return bytes-(fault==2?4:0);
 if(a>=0x40020000&&a<0x40040000){unsigned side=a>=0x40030000,off=a&0xffff;
  if(off==0)return RV3_MAGIC;if(off==12)return side?0:(uint32_t)(now/10000);
  if(side&&off==32)return finished()?bytes/128:0;
  if(side&&off==36)return fault==4?1:0;
  if(side&&off==40)return bytes/128-1;
  return regs[side][off/4];}return 0;}
void Xil_Out32(uintptr_t a,uint32_t v){
 if(a==0x40000058)bytes=v;if(a==0x40000028)started=1;
 if(a>=0x40020000&&a<0x40040000){unsigned side=a>=0x40030000,off=a&0xffff;
  if(off==4){if(v==1){regs[side][1]=1;regs[side][2]=1;}else if(v==2)regs[side][1]=3;else regs[side][1]=0;}
  else regs[side][off/4]=v;}
 assert(a!=0x40040000 && a!=0x40010000);
}
void XTime_GetTime(XTime *t){now+=100;*t=now;}
void usleep(unsigned us){assert(us<1000);now+=us;}
void Xil_DCacheFlushRange(intptr_t a,uint32_t n){(void)a;assert(n==16384);}
void Xil_DCacheInvalidateRange(intptr_t a,uint32_t n){(void)a;assert(n==16384);}
static uint32_t rd(void *c,uint32_t b,uint32_t o){(void)c;return Xil_In32(b+o);}
static void wr(void *c,uint32_t b,uint32_t o,uint32_t v){(void)c;Xil_Out32(b+o,v);}
int rv3_session_prepare(rv3_session *s){s->pending=1;s->next_epoch=s->epoch+1;memset(s->next_enc,(int)s->next_epoch,16);memset(s->next_hop,(int)s->next_epoch+32,16);return 0;}
int rv3_session_activate(rv3_session *s,uint32_t e){assert(s->next_epoch==e);s->epoch=e;s->pending=0;return 0;}
int main(int argc,char **argv){fault=argc>1?atoi(argv[1]):0;keys.valid=1;keys.epoch=1;memset(keys.hop,0x22,16);keys.session[0]=1;
 rv3_hw h={.keys=&keys,.read=rd,.write=wr,.tx=0x40020000,.rx=0x40030000,.period=199999,.rx_timeout=200000000};
 assert(rv3_hw_init(&h)==0 && rv3_hw_prepare(&h)==0);
 ra_scheduler scheduler;ra_dma_stats stats;
 int r=ra_dma_replay(&h,4096,fault==7?0:3,&scheduler,&stats);
 if(fault && fault!=7)assert(r!=0);
 else {assert(r==0 && scheduler.confirmed==(fault==7?0:3));if(!fault)assert(scheduler.arm_inflight==3 && scheduler.switch_inflight==3);}
 return 0;}
'''
def main():
    assert (ROOT/'firmware/src/rekey_async_dma.c').exists(),'RED: asynchronous DMA module missing'
    out=ROOT/'build/security/rekey_async_dma_tests';out.mkdir(parents=True,exist_ok=True)
    with tempfile.TemporaryDirectory(dir=out) as folder:
        p=Path(folder);(p/'test.c').write_text(HARNESS)
        (p/'xil_io.h').write_text('#include <stdint.h>\nuint32_t Xil_In32(uintptr_t);void Xil_Out32(uintptr_t,uint32_t);\n')
        (p/'xil_cache.h').write_text('#include <stdint.h>\ntypedef intptr_t INTPTR;void Xil_DCacheFlushRange(intptr_t,uint32_t);void Xil_DCacheInvalidateRange(intptr_t,uint32_t);\n')
        (p/'sleep.h').write_text('void usleep(unsigned);\n')
        (p/'xtime_l.h').write_text('#include <stdint.h>\ntypedef uint64_t XTime;\n#define COUNTS_PER_SECOND 1000000u\nvoid XTime_GetTime(XTime*);\n')
        exe=p/'test.exe';subprocess.run([shutil.which('gcc'),'-O2','-Wall','-Wextra','-Werror','-Wno-misleading-indentation','-I'+str(ROOT), '-I'+str(ROOT/'tests/sd_stubs'), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),'-I'+str(p),
            *[str(ROOT/'firmware/src'/n) for n in ['rekey_async_dma.c','rekey_async.c','rekey_v3_hw.c']],str(p/'test.c'),'-o',str(exe)],check=True)
        for case in range(9):subprocess.run([str(exe),str(case)],check=True,capture_output=True)
    (out/'results.json').write_text(json.dumps({'status':'ASYNC_DMA_MODEL_PASS','cases':9,'board':False},indent=2))
    print('PASS: real driver/scheduler + DMA model (3 in-flight rekeys, baseline, 7 errors)')
if __name__=='__main__':main()
