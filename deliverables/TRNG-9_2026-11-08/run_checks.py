"""Offline reproducible checks. Never programs an FPGA or opens a COM port."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
VIVADO = Path('D:/Xilinx/Vivado/2020.2/bin')
GCC = Path('C:/msys64/mingw64/bin/gcc.exe')
HOST_TEST = r'''
#include <assert.h>
#include <stdio.h>
#include "trng9_pingpong.c"
struct fake { unsigned target,frame,queued,produced,accepted,calls,mode,aborts;
              uint32_t *buf[2]; unsigned size[2],owned[2]; };
static int submit(void *p,unsigned slot,uint32_t *buf,unsigned n) {
 struct fake *f=p; assert(slot<2 && !f->owned[slot] && n);
 if(f->mode==5)return -1;
 f->owned[slot]=1;f->buf[slot]=buf;f->size[slot]=n;
 for(unsigned i=0;i<n;i++)buf[i]=0xa5000000u+f->queued+i;
 f->queued+=n;return 0;
}
static int start(void *p,unsigned n,unsigned frame) {
 struct fake *f=p;assert(f->queued && frame);f->target=n;f->frame=frame;
 return f->mode==6?-1:0;
}
static int poll(void *p,unsigned slot,unsigned *words) {
 struct fake *f=p;assert(f->owned[slot]);f->calls++;
 if(f->mode==1)return 0;
 if(f->mode==2)return -1;
 if(f->calls%3)return 0;
 *words=f->size[slot]-(f->mode==3?1:0);f->owned[slot]=0;
 f->produced+=*words;f->accepted+=*words;return 1;
}
static unsigned fault(void *p) {struct fake *f=p;return f->mode==4 && f->produced?1:0;}
static int finish(void *p,unsigned *a,unsigned *b) {
 struct fake *f=p;*a=f->produced;*b=f->accepted+(f->mode==7?1:0);
 return f->mode==8?-1:0;
}
static void abort_capture(void *p) {((struct fake*)p)->aborts++;}
static int sink(void *p,const uint32_t *v,unsigned n) {
 struct fake *f=p;for(unsigned i=0;i<n;i++)assert(v[i]==0xa5000000u+f->accepted-n+i);
 return f->mode==9?-1:0;
}
int main(void) {
 struct trng9_ops ops={submit,start,poll,fault,finish,abort_capture,sink};
 static const char *names[]={"pattern_1Mbit_31_frames","timeout","DMA_error","short_buffer",
 "health_fault","submit_error","start_error","counter_mismatch","not_done","sink_error"};
 for(unsigned mode=0;mode<10;mode++) {
  struct fake f={0};f.mode=mode;struct trng9_report r;
  uint32_t a[1024],b[1024];int rc=trng9_collect(&ops,&f,a,b,1024,31250,20000,&r);
  if(!mode) {assert(rc==0 && r.valid && r.words_staged==31250 && r.completed==31 && r.submitted==31 && !f.aborts);}
  else assert(rc!=0 && !r.valid && f.aborts==1);
  printf("PINGPONG_CASE_PASS %s rc=%d valid=%u completed=%u\n",names[mode],rc,r.valid,r.completed);
 }
 puts("TRNG9_HOST_PASS: mock buffers only; not physical DMA");return 0;
}
'''


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--host-only',action='store_true',help='Reuse prior RTL result only if RTL/test hashes match')
    args=parser.parse_args()
    log_dir = HERE / 'logs'
    sim_dir = log_dir / 'sim_work'
    sim_dir.mkdir(parents=True, exist_ok=True)
    def run(command, name, cwd=HERE):
        p = subprocess.run(command, cwd=cwd, text=True, errors='replace',
                           stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=180)
        (log_dir / name).write_text(p.stdout, encoding='utf-8')
        if p.returncode:
            raise RuntimeError(f'{name} failed (exit {p.returncode}):\n{p.stdout[-3000:]}')
        return p.stdout
    with tempfile.TemporaryDirectory(prefix='trng9_host_') as folder:
        folder=Path(folder);c=folder/'host.c';exe=folder/'host.exe'
        c.write_text(HOST_TEST,encoding='utf-8')
        run([str(GCC),'-std=c11','-Wall','-Wextra','-Werror','-pedantic','-I',str(HERE),str(c),'-o',str(exe)],'host_build.txt')
        out=run([str(exe)],'host_tests.txt')
        assert 'TRNG9_HOST_PASS' in out
        print(out,flush=True)
    arm=Path('D:/Xilinx/Vitis/2020.2/gnu/aarch32/nt/gcc-arm-none-eabi/bin/arm-none-eabi-gcc.exe')
    bsp=ROOT/'build/security/vitis_sg_20261020_fixed/streaming_sg_platform/export/streaming_sg_platform/sw/streaming_sg_platform/standalone_domain/bspinclude/include'
    arm_status='NOT_RUN: compiler or BSP unavailable'
    if arm.exists() and (bsp/'xaxidma.h').exists():
        command=[str(arm),'-std=c11','-O2','-Wall','-Wextra','-Werror','-mcpu=cortex-a9',
                 '-mfpu=vfpv3','-mfloat-abi=hard','-DTRNG9_ZYNQ_SG','-I',str(bsp),
                 '-c',str(HERE/'trng9_pingpong.c'),'-o',str(log_dir/'trng9_sg_api_check.o')]
        run(command,'arm_api_compile.txt')
        arm_status='ARM_API_COMPILE_PASS: object only, legacy BSP API; not a linked firmware/new BSP'
        (log_dir/'arm_api_compile.txt').write_text('COMMAND: '+repr(command)+'\n'+arm_status+'\n',encoding='utf-8')
        print(arm_status,flush=True)
    dependency=HERE/'vendor/neoTRNG.vhd'
    if not dependency.exists():
        dependency=ROOT/'third_party/neoTRNG/neoTRNG.vhd'
    if args.host_only:
        previous=json.loads((HERE/'offline_results.json').read_text())
        for name in ['trng9_capture.sv','test_trng9.sv']:
            assert hashlib.sha256((HERE/name).read_bytes()).hexdigest()==previous['source_sha256'][name], 'RTL changed; run full checks'
        assert hashlib.sha256(dependency.read_bytes()).hexdigest()==previous['dependency_sha256']
        out=(log_dir/'rtl_tests.txt').read_text(encoding='utf-8')
    else:
        run([str(VIVADO/'xvhdl.bat'),'--2008',str(dependency)],'xvhdl.txt',sim_dir)
        run([str(VIVADO/'xvlog.bat'),'--sv',str(HERE/'trng9_capture.sv'),str(HERE/'test_trng9.sv')],'xvlog.txt',sim_dir)
        run([str(VIVADO/'xelab.bat'),'test_trng9','-s','trng9_sim','-debug','typical'],'xelab.txt',sim_dir)
        out=run([str(VIVADO/'xsim.bat'),'trng9_sim','-runall'],'rtl_tests.txt',sim_dir)
    assert 'TRNG9_RTL_PASS' in out and 'Fatal:' not in out
    print('Reused unchanged RTL evidence' if args.host_only else out,flush=True)
    sources=['trng9_capture.sv','test_trng9.sv','trng9_pingpong.c','run_checks.py']
    report={'offline_status':'PASS','physical_capture':'NOT_RUN','physical_DMA':'NOT_RUN',
            'synthetic_test_bits':1000000,'RO_counts_tested':[1,4,8],'ARM_SG_API_compile':arm_status,
            'dependency_sha256':hashlib.sha256(dependency.read_bytes()).hexdigest(),
            'source_sha256':{n:hashlib.sha256((HERE/n).read_bytes()).hexdigest() for n in sources}}
    (HERE/'offline_results.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8')
    print('OFFLINE_CHECKS_PASS; TRNG-9 remains incomplete without integration/board evidence')


if __name__=='__main__':
    main()
