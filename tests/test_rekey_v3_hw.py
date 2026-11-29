"""MMIO-order tests for V3 driver; crypto itself has independent KDF tests."""
from pathlib import Path
import json,shutil,subprocess,tempfile
ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/security/rekey_v3_hw_tests'
HARNESS=r'''
#include "rekey_v3_hw.h"
#include <assert.h>
#include <string.h>
typedef struct {uint32_t reg[2][16];unsigned prepared,activated,clears,rx_armed;int fault,advance_slot;} fake;
static fake f;
static rv3_session keys;
int rv3_session_prepare(rv3_session *s) {
 f.prepared++;s->next_epoch=s->epoch+1;s->pending=1;
 memset(s->next_enc,0x31,16);memset(s->next_hop,0x42,16);return 0;
}
int rv3_session_activate(rv3_session *s,uint32_t e) {
 assert(s->pending && e==s->next_epoch);f.activated++;s->epoch=e;s->pending=0;return 0;
}
static uint32_t read_reg(void *ctx,uint32_t base,uint32_t off) {
 fake *p=ctx;unsigned i=base==0x1000?0:1;
 if(off==RV3_ID)return p->fault==1 && i==0?0:RV3_MAGIC;
 return p->reg[i][off/4];
}
static void write_reg(void *ctx,uint32_t base,uint32_t off,uint32_t value) {
 fake *p=ctx;unsigned i=base==0x1000?0:1;
 if(i==0 && off==RV3_ENC && p->advance_slot){p->reg[0][RV3_SLOT/4]++;p->advance_slot=0;}
 if(off==RV3_CONTROL) {
  if(value==RV3_CLEAR) {p->clears++;p->reg[i][RV3_CONTROL/4]=0;return;}
  if(value==RV3_INIT) {
   assert(p->reg[i][RV3_EPOCH_PENDING/4]==1 && p->reg[i][RV3_TARGET/4]==0);
   if(i==0)assert(p->reg[1][RV3_CONTROL/4]&1);
   p->reg[i][RV3_CONTROL/4]=1;p->reg[i][RV3_EPOCH/4]=1;return;
  }
  assert(value==RV3_ARM && p->reg[i][RV3_EPOCH_PENDING/4]==2);
  assert(p->reg[i][RV3_TARGET/4]>=8);
  if(i==1)p->rx_armed=1;else assert(p->rx_armed);
  if(p->fault!=2)p->reg[i][RV3_CONTROL/4]|=RV3_PENDING;
  return;
 }
 p->reg[i][off/4]=value;
}
static rv3_hw make(void) {
 rv3_hw h;memset(&h,0,sizeof h);memset(&f,0,sizeof f);memset(&keys,0,sizeof keys);
 keys.valid=1;keys.epoch=1;for(unsigned i=0;i<8;i++)keys.session[i]=i+1;
 for(unsigned i=0;i<16;i++){keys.enc[i]=i;keys.hop[i]=i+16;}
 h.keys=&keys;h.context=&f;h.read=read_reg;h.write=write_reg;h.tx=0x1000;h.rx=0x2000;
 h.period=255;h.rx_timeout=100000;return h;
}
int main(void) {
 rv3_hw h=make();assert(rv3_hw_init(&h)==0);
 assert(f.reg[0][RV3_ENC/4]==0x0c0d0e0f && f.reg[0][RV3_HOP/4]==0x1c1d1e1f);
 assert(f.reg[0][RV3_SESSION_LO/4]==0x05060708 && f.reg[0][RV3_SESSION_HI/4]==0x01020304);
 assert(rv3_hw_prepare(&h)==0 && rv3_hw_prepare(&h)==0 && f.prepared==1);
 assert(rv3_hw_arm(&h,1)!=0 && !h.armed);
 assert(rv3_hw_arm(&h,8)==0 && h.armed && keys.epoch==1);
 assert(rv3_hw_poll(&h)==0 && keys.epoch==1 && keys.pending);
 f.reg[0][RV3_CONTROL/4]=1;f.reg[0][RV3_EPOCH/4]=2;
 assert(rv3_hw_poll(&h)==1 && keys.epoch==2 && f.activated==1 && !h.armed);
 assert(rv3_hw_prepare(&h)==0 && f.prepared==2);
 assert(rv3_hw_arm(&h,8)!=0); /* RX still pending old->new: do not overwrite. */
 rv3_hw_abort(&h);assert(h.failed && f.clears==2 && rv3_hw_prepare(&h)!=0);
 h=make();f.fault=1;assert(rv3_hw_init(&h)!=0);
 h=make();h.period=32;assert(rv3_hw_init(&h)!=0);
 h=make();f.reg[0][RV3_CONTROL/4]=1;assert(rv3_hw_init(&h)!=0);
 h=make();assert(rv3_hw_init(&h)==0);assert(rv3_hw_prepare(&h)==0);
 f.reg[0][RV3_SLOT/4]=0xfffffffc;assert(rv3_hw_arm(&h,8)!=0 && !h.armed);
 h=make();assert(rv3_hw_init(&h)==0);assert(rv3_hw_prepare(&h)==0);
 f.fault=2;assert(rv3_hw_arm(&h,8)!=0 && h.failed && f.clears==2);
 h=make();assert(rv3_hw_init(&h)==0);f.reg[1][RV3_CONTROL/4]|=RV3_FATAL;
 assert(rv3_hw_poll(&h)!=0 && h.failed);
 h=make();assert(rv3_hw_init(&h)==0 && rv3_hw_prepare(&h)==0);
 f.reg[0][RV3_SLOT/4]=50;f.advance_slot=1;
 assert(rv3_hw_arm_at(&h,75)==0 && h.target==75 && f.reg[1][RV3_TARGET/4]==75);
 h=make();assert(rv3_hw_init(&h)==0 && rv3_hw_prepare(&h)==0);
 f.reg[0][RV3_SLOT/4]=50;f.advance_slot=1;
 assert(rv3_hw_arm_at(&h,58)!=0 && !h.armed && !h.failed && !f.rx_armed);
 assert(rv3_hw_arm_at(0,50)!=0);
 assert(rv3_hw_init(0)!=0 && rv3_hw_prepare(0)!=0 && rv3_hw_arm(0,8)!=0 && rv3_hw_poll(0)!=0);
 return 0;
}
'''


def main():
    if not (ROOT/'firmware/src/rekey_v3_hw.c').exists():raise SystemExit('FAIL: V3 MMIO driver missing')
    cc=shutil.which('gcc');assert cc
    OUT.mkdir(parents=True,exist_ok=True)
    with tempfile.TemporaryDirectory(dir=OUT) as name:
        p=Path(name);(p/'test.c').write_text(HARNESS,encoding='ascii');exe=p/'test.exe'
        subprocess.run([cc,'-O2','-Wall','-Wextra','-Werror','-I'+str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),
                        str(ROOT/'firmware/src/rekey_v3_hw.c'),str(p/'test.c'),'-o',str(exe)],check=True)
        subprocess.run([str(exe)],check=True)
    (OUT/'results.json').write_text(json.dumps({'status':'MMIO_MOCK_PASS','board':False,
        'checks':['RX-first init/arm','word endian','prepare idempotent','TX acknowledgment',
                  'RX pending protected','overflow','ID/config/state refusal','abort on fault']},indent=2))
    print('PASS: V3 MMIO order, endian, future slot, acknowledgments, faults and abort')


if __name__=='__main__':main()
