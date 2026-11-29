"""Check actual C frequency functions using host MMIO/driver stubs."""
from pathlib import Path
import subprocess, json
ROOT=Path(__file__).resolve().parents[1]; OUT=ROOT/'build/security/frequency'; OUT.mkdir(parents=True,exist_ok=True)
s=(ROOT/'firmware/src/vitis_main_custom_board.c').read_text(encoding='utf-8')
start=s.index('uint32_t calc_ftw('); end=s.index('// ML-KEM-768 va HKDF',start)
# Extract production functions and capture their register writes.
c='''#include <stdint.h>
#include <stdio.h>
#define AES_EN_BASE_ADDR 0x40020000u
#define SEC_TX_HOP_PERIOD 0x3cu
#define SEC_CRYPTO_CLOCK_HZ 20000000u
#define SEC_DDS_CLOCK_HZ 200000000u
#define FREQ_SWEEPER_BASE_ADDR 0x43c00000u
static uint32_t regs[16], period;
static void wr(uint32_t a,uint32_t d) { if(a==AES_EN_BASE_ADDR+SEC_TX_HOP_PERIOD) period=d; else regs[(a-FREQ_SWEEPER_BASE_ADDR)/4]=d; }
#define HW_WRITE(a,d) wr(a,d)
static void usleep(unsigned x) {(void)x;}
'''+s[start:end]+'''
int main(void) {
 if(calc_ftw(56000000)!=0x047ae147u) return 1;
 const uint32_t bands[][3]={{10000000,30000000,2000000},{30000000,60000000,125000},{60000000,90000000,1000000},{10000000,90000000,20000},{10000000,90000000,2600},{20000000,80000000,125000}};
 for(unsigned i=0;i<6;i++) {
  configure_sweeper(bands[i][0],bands[i][1],bands[i][2]);
  uint32_t last=regs[2]+63*regs[5];
  if(last>regs[3] || regs[3]-last>=63 || regs[6]!=63 || period!=(bands[i][2]+9)/10) return 2;
  printf("band %u: FTW first=%u last=%u stop=%u step=%u period20=%u\\n",i,regs[2],last,regs[3],regs[5],period);
 }
 return 0;
}
'''
(OUT/'frequency_test.c').write_text(c)
subprocess.run(['gcc','-Wall','-Wextra','-Werror',str(OUT/'frequency_test.c'),'-o',str(OUT/'frequency_test.exe')],check=True)
p=subprocess.run([str(OUT/'frequency_test.exe')],text=True,capture_output=True,check=True)
(OUT/'results.txt').write_text(p.stdout)
print(p.stdout)
