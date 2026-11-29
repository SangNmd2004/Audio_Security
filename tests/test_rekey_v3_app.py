"""Application sequencing test: KEM once, fresh entropy and no key disclosure."""
from pathlib import Path
import shutil,subprocess,tempfile,json
ROOT=Path(__file__).resolve().parents[1]
HARNESS=r'''
#include <setjmp.h>
#define setvbuf test_setvbuf
#ifndef SECURITY_ASYNC_REPLAY
#define SECURITY_ASYNC_REPLAY 0
#endif
#define main rv3_entry
#include "rekey_v3_main.c"
#undef main
#include <assert.h>
static int fault,gen,encaps,decaps,derived,prepared,installed,aborted;
static jmp_buf console_stop;static int check_console,unbuffered;
static int normal_audio_calls,ram_calls,input_index,analog_calls;
int test_setvbuf(FILE *stream,char *buffer,int mode,size_t size){(void)buffer;(void)size;assert(stream==stdout && mode==_IONBF);unbuffered=1;return 0;}
uint32_t Xil_In32(uintptr_t a){return a%0x10000==0?RV3_MAGIC:0;}
void Xil_Out32(uintptr_t a,uint32_t d){(void)a;(void)d;}
void XTime_GetTime(XTime *t){static XTime n;*t=n++;}
void usleep(unsigned n){(void)n;}
int hop_diagnostic_uart_init(void){return 0;}
int analog_board_init(void){analog_calls++;return fault==7?-1:0;}
char inbyte(void){if(check_console){assert(unbuffered);if(check_console==2){const char *steps=SECURITY_SG_REPLAY?"BSABR":SECURITY_ASYNC_REPLAY?"ABR":"SB";if(steps[input_index])return steps[input_index++];}longjmp(console_stop,1);}return 'D';}
int security_rng_ready(void){return fault==1?-1:0;}
int randombytes(uint8_t *p,size_t n){memset(p,0x55,n);return fault==2?-1:0;}
void security_zero(void *p,size_t n){memset(p,0,n);}
int PQCLEAN_MLKEM768_CLEAN_crypto_kem_keypair(uint8_t *p,uint8_t *s){gen++;memset(p,1,1184);memset(s,2,2400);return fault==3?-1:0;}
int PQCLEAN_MLKEM768_CLEAN_crypto_kem_enc(uint8_t *ct,uint8_t *ss,const uint8_t *pk){(void)pk;encaps++;memset(ct,3,1088);memset(ss,4,32);return 0;}
int PQCLEAN_MLKEM768_CLEAN_crypto_kem_dec(uint8_t *ss,const uint8_t *ct,const uint8_t *sk){(void)ct;(void)sk;decaps++;memset(ss,fault==4?9:4,32);return 0;}
int rv3_session_begin(rv3_session *s,const uint8_t ss[32],const uint8_t id[8],uint8_t dir){assert(ss[0]==4 && id[0]==0x55 && dir==0);derived++;s->valid=1;s->epoch=1;return 0;}
void rv3_session_clear(rv3_session *s){memset(s,0,sizeof *s);}
int rv3_hw_init(rv3_hw *h){installed++;h->ready=1;return fault==5?-1:0;}
int rv3_hw_prepare(rv3_hw *h){(void)h;prepared++;return fault==6?-1:0;}
void rv3_hw_abort(rv3_hw *h){h->failed=1;aborted++;}
int rv3_audio_run(rv3_hw *h,int rekey){(void)h;(void)rekey;normal_audio_calls++;return 0;}
int ra_audio_run(rv3_hw *h,uint32_t count){(void)h;assert(count==3);ram_calls++;return 0;}
int main(int argc,char **argv){fault=argc>1?atoi(argv[1]):0;
 if(fault==7){check_console=1;if(!setjmp(console_stop)){assert(rv3_entry()==-1);}
  else assert(0&&"analog failure reached menu");
  assert(analog_calls==1&&gen==0&&normal_audio_calls==0&&ram_calls==0);return 0;}
 int r=setup_session();
 if(fault){assert(r!=0 && !session_keys.valid);if(fault==1)assert(gen==0);}
 else{assert(r==0 && gen==1 && encaps==1 && decaps==1 && derived==1 && prepared==1 && installed==1);
      assert(setup_session()!=0 && gen==1);
      check_console=1;if(!setjmp(console_stop))(void)rv3_entry();assert(unbuffered);
      check_console=2;if(!setjmp(console_stop))(void)rv3_entry();
       assert(normal_audio_calls==(SECURITY_ASYNC_REPLAY?0:1) && ram_calls==(SECURITY_ASYNC_REPLAY?1:0));
       assert(analog_calls==(SECURITY_CUSTOM_ANALOG_BOARD?2:0));}
 return 0;}
'''
def main():
    assert (ROOT/'firmware/src/rekey_v3_main.c').exists(),'RED: V3 application missing'
    out=ROOT/'build/security/rekey_v3_app_tests';out.mkdir(parents=True,exist_ok=True)
    with tempfile.TemporaryDirectory(dir=out) as name:
        p=Path(name);(p/'xil_io.h').write_text('#include <stdint.h>\nuint32_t Xil_In32(uintptr_t);\nvoid Xil_Out32(uintptr_t,uint32_t);\n')
        (p/'sleep.h').write_text('void usleep(unsigned);\n')
        (p/'xtime_l.h').write_text('#include <stdint.h>\ntypedef uint64_t XTime;\n#define COUNTS_PER_SECOND 333333333u\nvoid XTime_GetTime(XTime*);\n')
        (p/'test.c').write_text('#include <stdlib.h>\n'+HARNESS)
        for variant in range(4):
            exe=p/f'test{variant}.exe';subprocess.run([shutil.which('gcc'),'-Wall','-Wextra','-Werror','-O2',
                f'-DSECURITY_ASYNC_REPLAY={int(variant>0)}',f'-DSECURITY_SG_REPLAY={int(variant>=2)}',f'-DSECURITY_CUSTOM_ANALOG_BOARD={int(variant==3)}','-I'+str(p),'-I'+str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),str(p/'test.c'),'-o',str(exe)],check=True)
            for case in range(8 if variant==3 else 7):subprocess.run([str(exe),str(case)],check=True,capture_output=True)
    (out/'results.json').write_text(json.dumps({'status':'APP_MOCK_PASS','cases':29,'board':False},indent=2))
    print('PASS: V3 app KEM/entropy/path guards and analog failure before menu/KEM/audio (29 cases)')
if __name__=='__main__':main()
