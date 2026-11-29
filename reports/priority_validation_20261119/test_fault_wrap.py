import json,shutil,subprocess
from pathlib import Path
root=Path('D:/XilinxProjects/project_3'); out=root/'reports/priority_validation_20261119'; test=out/'fault_wrapper_host'
test.mkdir(exist_ok=False)
harness=r'''
#include "ff.h"
#include "sg_xilinx.h"
#include <assert.h>
static unsigned r,w,s,c,d;
FRESULT __real_f_read(FIL*a,void*b,UINT n,UINT*g){(void)a;(void)b;r++;*g=n;return FR_OK;}
FRESULT __real_f_write(FIL*a,const void*b,UINT n,UINT*g){(void)a;(void)b;w++;*g=n;return FR_OK;}
FRESULT __real_f_sync(FIL*a){(void)a;s++;return FR_OK;}
FRESULT __real_f_close(FIL*a){(void)a;c++;return FR_OK;}
int __real_sgx_stream_reap(unsigned a,sg_stream_ledger*b){(void)a;(void)b;d++;return 0;}
FRESULT __wrap_f_read(FIL*,void*,UINT,UINT*);
FRESULT __wrap_f_write(FIL*,const void*,UINT,UINT*);
FRESULT __wrap_f_sync(FIL*);
FRESULT __wrap_f_close(FIL*);
int __wrap_sgx_stream_reap(unsigned,sg_stream_ledger*);
int main(void){FIL f={0};UINT n;char b=0;sg_stream_ledger l={0};
for(unsigned i=1;i<=85;i++)assert((__wrap_f_read(&f,&b,1,&n)!=FR_OK)==(PV_FAULT_KIND==1&&i==80));
for(unsigned i=1;i<=8;i++)assert((__wrap_f_write(&f,&b,1,&n)!=FR_OK)==(PV_FAULT_KIND==2&&i==3));
for(unsigned i=1;i<=3;i++)assert((__wrap_f_sync(&f)!=FR_OK)==(PV_FAULT_KIND==3&&i==1));
for(unsigned i=1;i<=4;i++)assert((__wrap_f_close(&f)!=FR_OK)==(PV_FAULT_KIND==4&&i==2));
for(unsigned i=1;i<=15;i++)assert((__wrap_sgx_stream_reap(0,&l)!=0)==(PV_FAULT_KIND==5&&i==10));
assert(r==85-(PV_FAULT_KIND==1));assert(w==8-(PV_FAULT_KIND==2));assert(s==3-(PV_FAULT_KIND==3));assert(c==4);assert(d==15-(PV_FAULT_KIND==5));return 0;}
'''
(test/'harness.c').write_text(harness,encoding='ascii')
for kind in range(6):
    exe=test/f'case{kind}.exe'
    subprocess.run([shutil.which('gcc'),'-O2','-Wall','-Wextra','-Werror',f'-DPV_FAULT_KIND={kind}','-I'+str(root/'tests/sd_stubs'),'-I'+str(root),str(out/'fault_wrap.c'),str(test/'harness.c'),'-o',str(exe)],check=True)
    result=subprocess.run([str(exe)],capture_output=True,text=True,check=True)
    assert result.stdout.count('[PV_FAULT]')==(0 if kind==0 else 1)
(test/'results.json').write_text(json.dumps({'status':'HOST_WRAPPER_PASS','cases':6,'scope':'injection timing, one-shot, and pass-through only; not physical SD failure'}),encoding='utf-8')
print('HOST_WRAPPER_PASS: six variants, exact one-shot injection and unaffected call-through')
