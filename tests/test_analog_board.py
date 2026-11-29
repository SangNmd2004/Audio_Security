"""Legacy analog profile: exact SPI routing/bytes and initialization failures."""
from pathlib import Path
import json
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
HARNESS = r'''
#include "analog_board.h"
#include "xspi.h"
#include "xspips.h"
#include <assert.h>
#include <stdlib.h>
#include <string.h>
static int fault,step,tx,ps_ready[2],dac_ready,cleanup;
static XSpi_Config dc={0x41e00000};
static XSpiPs_Config pc[2]={{0xe0006000},{0xe0007000}};
static int result(void){return ++step==fault?1:0;}
XSpi_Config *XSpi_LookupConfig(unsigned id){assert(id==0);return result()?0:&dc;}
XSpiPs_Config *XSpiPs_LookupConfig(unsigned id){assert(id<2);return result()?0:&pc[id];}
int XSpi_CfgInitialize(XSpi *p,XSpi_Config *c,unsigned base){assert(c==&dc&&base==dc.BaseAddress);if(result())return 1;dac_ready=1;p->ready=1;return 0;}
void XSpi_Reset(XSpi *p){assert(p->ready);}
int XSpi_SetOptions(XSpi *p,unsigned o){assert(p->ready&&o==3);return result();}
int XSpi_SetSlaveSelect(XSpi *p,unsigned s){assert(p->ready&&(s==0||s==1));return result();}
int XSpi_Start(XSpi *p){assert(p->ready);return result();}
void XSpi_IntrGlobalDisable(XSpi *p){assert(p->ready);}
void XSpi_Stop(XSpi *p){assert(p->ready);cleanup++;}
int XSpiPs_CfgInitialize(XSpiPs *p,XSpiPs_Config *c,unsigned base){assert(base==c->BaseAddress);if(result())return 1;p->id=c==pc?0:1;ps_ready[p->id]=1;return 0;}
int XSpiPs_SetClkPrescaler(const XSpiPs *p,unsigned d){assert(ps_ready[p->id]&&d==16);return result();}
int XSpiPs_SetOptions(const XSpiPs *p,unsigned o){assert(ps_ready[p->id]&&o==3);return result();}
int XSpiPs_SetSlaveSelect(XSpiPs *p,unsigned s){assert(ps_ready[p->id]&&(s==0||s==15));return result();}
void XSpiPs_Abort(XSpiPs *p){assert(ps_ready[p->id]);cleanup++;}
void test_disable(XSpiPs *p){assert(ps_ready[p->id]);}
int XSpiPs_PolledTransfer(XSpiPs *p,unsigned char *b,unsigned char *r,unsigned n){
 static const unsigned char expected[5][4]={{0,0x40,0,5},{0,0x87,0xb2,0xb4},{0x62,0,0x64,0x42},{0,0,0x7f,0x81},{0,0x14,0x19,0xb8}};
 assert(p->id==1&&r==0&&n==4&&tx<5&&!memcmp(b,expected[tx],4));tx++;return result();
}
int main(int argc,char **argv){fault=argc>1?atoi(argv[1]):0;if(fault==99)dc.BaseAddress++;
 int r=analog_board_init();
 if(fault){assert(r!=0);if(dac_ready)assert(cleanup);}
 else assert(r==0&&tx==5&&ps_ready[0]&&ps_ready[1]);
 int prior=step;assert(analog_board_init()!=0&&step==prior);
 return 0;}
'''


def main():
    assert (ROOT/'firmware/src/analog_board.c').exists(), 'RED: analog driver missing'
    with tempfile.TemporaryDirectory() as folder:
        p = Path(folder)
        (p/'test.c').write_text(HARNESS)
        (p/'xparameters.h').write_text('#define XPAR_SPI_0_DEVICE_ID 0\n#define XPAR_PS7_SPI_0_DEVICE_ID 0\n#define XPAR_PS7_SPI_1_DEVICE_ID 1\n')
        (p/'xspi.h').write_text('''#pragma once
typedef struct {unsigned BaseAddress;} XSpi_Config;
typedef struct {int ready;} XSpi;
#define XST_SUCCESS 0
#define XSP_MASTER_OPTION 1
#define XSP_MANUAL_SSELECT_OPTION 2
XSpi_Config *XSpi_LookupConfig(unsigned);
int XSpi_CfgInitialize(XSpi*,XSpi_Config*,unsigned);
void XSpi_Reset(XSpi*);void XSpi_Stop(XSpi*);void XSpi_IntrGlobalDisable(XSpi*);
int XSpi_SetOptions(XSpi*,unsigned);int XSpi_SetSlaveSelect(XSpi*,unsigned);int XSpi_Start(XSpi*);
''')
        (p/'xspips.h').write_text('''#pragma once
typedef struct {unsigned BaseAddress;} XSpiPs_Config;
typedef struct {unsigned id;} XSpiPs;
#define XSPIPS_CLK_PRESCALE_16 16
#define XSPIPS_MASTER_OPTION 1
#define XSPIPS_FORCE_SSELECT_OPTION 2
#define XSpiPs_Disable(p) test_disable(p)
XSpiPs_Config *XSpiPs_LookupConfig(unsigned);
int XSpiPs_CfgInitialize(XSpiPs*,XSpiPs_Config*,unsigned);
int XSpiPs_SetClkPrescaler(const XSpiPs*,unsigned);int XSpiPs_SetOptions(const XSpiPs*,unsigned);
int XSpiPs_SetSlaveSelect(XSpiPs*,unsigned);int XSpiPs_PolledTransfer(XSpiPs*,unsigned char*,unsigned char*,unsigned);
void XSpiPs_Abort(XSpiPs*);void test_disable(XSpiPs*);
''')
        exe = p/'test.exe'
        subprocess.run([shutil.which('gcc'), '-Wall', '-Wextra', '-Werror', '-O2',
                        '-DSECURITY_CUSTOM_ANALOG_BOARD=1', '-I'+str(p), '-I'+str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),
                        str(ROOT/'firmware/src/analog_board.c'), str(p/'test.c'), '-o', str(exe)], check=True)
        # 23 fallible calls on the successful path, plus a wrong base address.
        cases = [0, *range(1, 24), 99]
        for case in cases:
            run = subprocess.run([str(exe), str(case)], capture_output=True, text=True)
            assert run.returncode == 0, (case, run.stdout, run.stderr)
    out = ROOT/'build/security/analog_board_tests/result.json'
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(dict(status='HOST_ANALOG_PASS', cases=len(cases), board=False), indent=2)+'\n')
    print(f'PASS: analog legacy profile, {len(cases)} cases, routing/bytes/errors/cleanup')


if __name__ == '__main__':
    main()
