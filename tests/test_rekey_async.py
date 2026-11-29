"""Deterministic nonblocking scheduler tests; MMIO driver has separate tests."""
from pathlib import Path
import subprocess,shutil,tempfile,json
ROOT=Path(__file__).resolve().parents[1]
HARNESS=r'''
#include "rekey_async.h"
#include <assert.h>
#include <string.h>
static struct {uint32_t slot,rx_epoch;int pending,prepares,fault,aborts;} f;
static rv3_session keys;static rv3_hw hw;
static uint32_t rd(void *c,uint32_t b,uint32_t o){(void)c;if(b==1 && o==RV3_SLOT)return f.slot;if(o==RV3_EPOCH)return b==2?f.rx_epoch:keys.epoch;if(o==RV3_CONTROL)return RV3_VALID|(b==2&&f.pending?RV3_PENDING:0);return 0;}
int rv3_hw_prepare(rv3_hw *h){if(f.fault==1)return -1;if(!h->keys->pending){f.prepares++;h->keys->pending=1;h->keys->next_epoch=h->keys->epoch+1;}return 0;}
int rv3_hw_arm_at(rv3_hw *h,uint32_t s){if(f.fault==2||s<=f.slot||s-f.slot<8)return -1;assert(!f.pending && h->keys->pending);h->target=s;h->armed=1;f.pending=1;return 0;}
int rv3_hw_poll(rv3_hw *h){if(f.fault==3)return -1;if(h->armed && f.slot>=h->target){h->armed=0;h->keys->epoch++;h->keys->pending=0;return 1;}return 0;}
void rv3_hw_abort(rv3_hw *h){h->failed=1;h->ready=0;h->armed=0;f.aborts++;}
static void fresh(void){memset(&f,0,sizeof f);memset(&keys,0,sizeof keys);memset(&hw,0,sizeof hw);keys.valid=1;keys.epoch=1;f.rx_epoch=1;hw.keys=&keys;hw.read=rd;hw.tx=1;hw.rx=2;hw.ready=1;}
int main(void){
 ra_scheduler s;fresh();assert(ra_begin(&s,&hw,16,3,0)==0);
 for(unsigned tick=0;tick<=49;tick++){
  f.slot=tick;if(tick && tick%16==1 && f.pending && !hw.armed){f.pending=0;f.rx_epoch=keys.epoch;}
  assert(ra_poll(&s,tick*10000u,3)==0);
 }
 assert(s.armed==3 && s.switched==3 && s.confirmed==3 && s.arm_inflight==3 && s.switch_inflight==3);
 assert(s.records[0].target==16 && s.records[1].target==32 && s.records[2].target==48);
 assert(f.prepares==3 && keys.epoch==4 && ra_finish(&s)==0);
 fresh();assert(ra_begin(&s,&hw,16,3,0)==0);assert(ra_poll(&s,0,0)!=0 && hw.failed);
 fresh();assert(ra_begin(&s,&hw,16,3,0)==0);assert(ra_poll(&s,0,3)==0);f.slot=16;
 assert(ra_poll(&s,160000,2)!=0 && hw.failed);
 fresh();assert(ra_begin(&s,&hw,16,3,0)==0);assert(ra_poll(&s,0,3)==0);assert(ra_poll(&s,2000001,3)!=0);
 fresh();assert(ra_begin(&s,&hw,16,3,0)==0);assert(ra_poll(&s,0,3)==0);f.slot=16;assert(ra_poll(&s,160000,3)==0);
 f.slot=26;f.pending=0;f.rx_epoch=2;assert(ra_poll(&s,260000,3)!=0); /* missed next arm margin */
 fresh();f.slot=0xfffffff5;assert(ra_begin(&s,&hw,16,3,0)!=0);
 fresh();f.fault=1;assert(ra_begin(&s,&hw,16,3,0)!=0);
 fresh();assert(ra_begin(&s,&hw,16,3,0)==0);assert(ra_poll(&s,0,3)==0);assert(ra_finish(&s)!=0 && hw.failed);
 fresh();assert(ra_begin(&s,&hw,16,0,0)==0 && ra_finish(&s)==0);
 fresh();assert(ra_begin(&s,&hw,8,3,0)!=0 && ra_begin(&s,&hw,16,17,0)!=0);
 fresh();assert(ra_begin(&s,&hw,16,3,100)==0);assert(ra_poll(&s,99,3)!=0);
 assert(ra_begin(0,&hw,16,3,0)!=0 && ra_poll(0,0,3)!=0 && ra_finish(0)!=0);
 return 0;
}
'''
def main():
    assert (ROOT/'firmware/src/rekey_async.c').exists(),'RED: asynchronous scheduler missing'
    out=ROOT/'build/security/rekey_async_tests';out.mkdir(parents=True,exist_ok=True)
    with tempfile.TemporaryDirectory(dir=out) as folder:
        p=Path(folder);(p/'test.c').write_text(HARNESS);exe=p/'test.exe'
        subprocess.run([shutil.which('gcc'),'-Wall','-Wextra','-Werror','-O2','-I'+str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),
            str(ROOT/'firmware/src/rekey_async.c'),str(p/'test.c'),'-o',str(exe)],check=True)
        subprocess.run([str(exe)],check=True)
    (out/'results.json').write_text(json.dumps({'status':'SCHEDULER_HOST_PASS','board':False,'rekeys':3},indent=2))
    print('PASS: nonblocking slot scheduler, in-flight evidence, RX promotion, deadline/overflow/refusal')
if __name__=='__main__':main()
