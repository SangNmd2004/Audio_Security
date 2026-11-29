"""Orchestration: no SD output may be published after an incomplete DMA/rekey."""
from pathlib import Path
import shutil,subprocess,tempfile,json
ROOT=Path(__file__).resolve().parents[1]
HARNESS=r'''
#include "rekey_async_dma.h"
#include "audio_ram_file.h"
#include <assert.h>
#include <stdlib.h>
#include <string.h>
static int fault,saved,aborted,configured;static rv3_session keys;
void rv3_audio_configure_if(uint32_t p){assert(p==199999);configured++;}
int ar_load(ar_image *i,uint32_t *p,uint32_t cap){assert(p==(uint32_t*)0x02000000&&cap==AR_CAPACITY_WORDS);i->samples=1248533;i->total=1248608;i->rate=48000;return fault==1?-1:0;}
int ar_save(ar_image *i,const uint32_t *p,uint32_t cap,char n[24]){(void)cap;assert(p==(uint32_t*)0x02800000);saved++;i->output_crc32=0x8c2eec53;strcpy(n,"0:/AR0001.WAV");return fault==3?-1:0;}
int ra_dma_replay(rv3_hw *h,uint32_t n,uint32_t count,ra_scheduler *s,ra_dma_stats *d){assert(n==1248608 && configured==1);memset(s,0,sizeof *s);memset(d,0,sizeof *d);s->goal=count;s->armed=count;s->confirmed=count;s->switched=count;s->arm_inflight=count;s->switch_inflight=fault==4?0:count;h->keys->epoch=1+count;d->auth_ok=39019;d->last_seq=39018;return fault==2?-1:0;}
void rv3_hw_abort(rv3_hw *h){h->failed=1;aborted++;}
int main(int argc,char **argv){fault=argc>1?atoi(argv[1]):0;keys.valid=1;keys.epoch=1;rv3_hw h={.keys=&keys,.ready=1,.period=199999};
 int r=ra_audio_run(&h,3);if(fault){assert(r!=0&&aborted==1);if(fault!=3)assert(saved==0);}else assert(r==0&&saved==1&&!aborted);return 0;}
'''
def main():
    assert (ROOT/'firmware/src/rekey_async_audio.c').exists(),'RED: RAM replay orchestrator missing'
    out=ROOT/'build/security/rekey_async_audio_tests';out.mkdir(parents=True,exist_ok=True)
    with tempfile.TemporaryDirectory(dir=out) as folder:
        p=Path(folder);(p/'test.c').write_text(HARNESS);exe=p/'test.exe'
        subprocess.run([shutil.which('gcc'),'-Wall','-Wextra','-Werror','-O2','-I'+str(ROOT), '-I'+str(ROOT/'tests/sd_stubs'), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),str(ROOT/'firmware/src/rekey_async_audio.c'),str(p/'test.c'),'-o',str(exe)],check=True)
        for case in range(5):subprocess.run([str(exe),str(case)],check=True,capture_output=True)
    (out/'results.json').write_text(json.dumps({'status':'ASYNC_AUDIO_HOST_PASS','cases':5,'board':False},indent=2))
    print('PASS: preload/replay/save ordering, no publication after DMA/in-flight/SD failure')
if __name__=='__main__':main()
