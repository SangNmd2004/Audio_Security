"""Native firmware tests with simulated MMIO; never touches COM/JTAG."""
from pathlib import Path
import subprocess
import tempfile

HERE=Path(__file__).resolve().parent
HARNESS=r'''
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#define TEST_PROBE
typedef uint64_t XTime;
#define COUNTS_PER_SECOND 1000u
static unsigned mode, words, ticks, started, stopped;
static uint32_t Xil_In32(uintptr_t a) {
 unsigned off=(unsigned)(a-0x40050000u);
 if(off==0)return mode==1?0:0x54524e31;
 if(off==0x18)return 2000;
 if(off==0x14)return mode==3 && words>4?1:0;
 if(off==0x10)return 1024+words*32;
 if(off==8)return mode==2?0x1b:mode==4?0x10:0x13;
 if(off==12){words++;return 0xaaaaaaaa;}
 return 0;
}
static void Xil_Out32(uintptr_t a,uint32_t v) {
 if(a!=0x40050004u)abort();
 if(v==3)started++;if(v==0)stopped++;
}
static void XTime_GetTime(XTime *v){*v=ticks++;}
#define xil_printf printf
#define main firmware_main
#include "capture_main.c"
#undef main
int main(int argc,char **argv){
 (void)argc;mode=(unsigned)atoi(argv[1]);int rc=firmware_main();
 if(mode==0 && (rc || words!=31250 || started!=1 || stopped!=1))return 99;
 if(mode!=0 && !rc)return 98;
 return 0;
}
'''
def main():
    log=[]
    with tempfile.TemporaryDirectory(dir=HERE,prefix='mock_') as tmp:
        p=Path(tmp);(p/'test.c').write_text(HARNESS,encoding='ascii')
        cmd=['C:/msys64/mingw64/bin/gcc.exe','-std=c11','-Wall','-Wextra','-Werror',
             '-Wno-misleading-indentation','-I',str(HERE),str(p/'test.c'),'-o',str(p/'test.exe')]
        subprocess.run(cmd,check=True,capture_output=True)
        for mode,name in enumerate(['full_word_count','bad_ID','SIM_rejected','late_fault_no_publish','timeout_no_publish']):
            r=subprocess.run([str(p/'test.exe'),str(mode)],capture_output=True,text=True,check=True)
            assert ('CAPTURE_V1 BEGIN' in r.stdout)==(mode==0)
            if mode==0:assert r.stdout.count('aaaaaaaa')==31250
            line=f'HOST_TEST_PASS {name} (mock only)';log.append(line);print(line)
    (HERE/'host_tests.txt').write_text('\n'.join(log)+'\n',encoding='utf-8')
if __name__=='__main__':main()
