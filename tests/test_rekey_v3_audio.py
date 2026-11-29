"""Host MMIO/cache mock for SD V3 backend; no claim of PCM/board validation."""
from pathlib import Path
import subprocess,shutil,tempfile,json
ROOT=Path(__file__).resolve().parents[1]
HARNESS=r'''
#include "rekey_v3_audio.h"
#include "audio_sd_loopback.h"
#include <assert.h>
#include <stdint.h>
#include <stdlib.h>
#include "xtime_l.h"
static uint32_t len,epoch=1,start_ftw,stop_ftw,step_ftw,dwell;static int fault,flushes,invalidates,resets,arms,polls,prepares,clears;
uint32_t Xil_In32(uintptr_t a) {
 if(a==0x4004000c)return fault==1?0:0x41443132;
 if(a==0x40000000 || a==0x40000030)return 0;
 if(a==0x40000004 || a==0x40000034)return fault==2?0x10:0x1002;
 if(a==0x40000058)return fault==3?len-4:len;
 if(a==0x40030024)return 0;
 return 0;
}
void Xil_Out32(uintptr_t a,uint32_t v) {
 if(a==0x43c00004)start_ftw=v;
 if(a==0x43c0000c)stop_ftw=v;
 if(a==0x43c00014)step_ftw=v;
 if(a==0x43c0001c)dwell=v;
 if((a==0x40000000||a==0x40000030)&&v==4)resets++;
 if(a==0x40000058)len=v;
 if(a==0x40000028)assert(len==v && flushes>=2);
 assert(a!=0x40040000 && a!=0x40010000); /* Never reset codec. */
}
void Xil_DCacheFlushRange(intptr_t a,uint32_t n){(void)a;assert(n==128);flushes++;}
void Xil_DCacheInvalidateRange(intptr_t a,uint32_t n){(void)a;assert(n==128);invalidates++;}
void usleep(unsigned n){(void)n;}
void XTime_GetTime(XTime *t){static XTime n;*t=n++;}
int rv3_hw_arm(rv3_hw *h,uint32_t lead){assert(lead>=8);arms++;h->armed=1;return fault==4?-1:0;}
int rv3_hw_poll(rv3_hw *h){polls++;if(fault==5)return -1;if(h->armed){h->armed=0;h->keys->epoch=++epoch;return 1;}return 0;}
int rv3_hw_prepare(rv3_hw *h){(void)h;prepares++;return 0;}
void rv3_hw_abort(rv3_hw *h){h->failed=1;clears++;}
int audio_sd_loopback(const audio_sd_backend *b,int rekey) {
 assert(b->tx==(uint32_t*)0x02000000 && b->rx==(uint32_t*)0x02800000);
 if(b->transfer(b->context,32))return -1;
 if(rekey && b->rekey(b->context))return -1;
 return b->transfer(b->context,32);
}
int main(int argc,char **argv) {
 fault=argc>1?atoi(argv[1]):0;rv3_session s={0};s.valid=1;s.epoch=1;
 rv3_audio_configure_if(199999);
 assert(start_ftw==13421772 && stop_ftw==40265318 && step_ftw==(stop_ftw-start_ftw)/63 && dwell==2000000);
 rv3_hw h={0};h.keys=&s;h.ready=1;h.rx=0x40030000;
 int result=rv3_audio_run(&h,1);
 if(fault){assert(result!=0);if(fault!=1)assert(clears==1);}
 else {assert(result==0 && resets==2 && flushes==4 && invalidates==2 && arms==1 && prepares==1);
       assert(rv3_audio_run(&h,1)!=0 && resets==2);}
 return 0;
}
'''
def main():
    assert (ROOT/'firmware/src/rekey_v3_audio.c').exists(),'RED: V3 audio backend missing'
    out=ROOT/'build/security/rekey_v3_audio_tests';out.mkdir(parents=True,exist_ok=True)
    with tempfile.TemporaryDirectory(dir=out) as name:
        p=Path(name)
        (p/'xil_io.h').write_text('#include <stdint.h>\nuint32_t Xil_In32(uintptr_t);\nvoid Xil_Out32(uintptr_t,uint32_t);\n')
        (p/'xil_cache.h').write_text('#include <stdint.h>\ntypedef intptr_t INTPTR;\nvoid Xil_DCacheFlushRange(intptr_t,uint32_t);\nvoid Xil_DCacheInvalidateRange(intptr_t,uint32_t);\n')
        (p/'sleep.h').write_text('void usleep(unsigned);\n');(p/'test.c').write_text(HARNESS)
        (p/'xtime_l.h').write_text('#include <stdint.h>\ntypedef uint64_t XTime;\n#define COUNTS_PER_SECOND 333333333u\nvoid XTime_GetTime(XTime*);\n')
        exe=p/'test.exe';subprocess.run([shutil.which('gcc'),'-Wall','-Wextra','-Werror','-O2',
            '-I'+str(p),'-I'+str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),str(ROOT/'firmware/src/rekey_v3_audio.c'),str(p/'test.c'),'-o',str(exe)],check=True)
        for case in range(6):
            r=subprocess.run([str(exe),str(case)],check=True,capture_output=True,text=True)
            if case==0:assert 'WAIT_US=' in r.stdout and 'KDF_US=' in r.stdout
    (out/'results.json').write_text(json.dumps({'status':'BACKEND_MOCK_PASS','cases':6,'board':False},indent=2))
    print('PASS: SD V3 DMA/cache order, rekey, sticky audio path, error refusal (6 cases)')
if __name__=='__main__':main()
