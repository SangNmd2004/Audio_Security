/* Public deterministic test keys. Standalone diagnostic ELF; no audio DMA,
 * SD, entropy or production-key installation entry points are provided. */
#include <stdint.h>
#include <stdio.h>
#include "sleep.h"
#include "xil_io.h"
#include "security_registers.h"
extern char inbyte(void);
#define TX 0x40020000u
#define HOP 0x43c00000u
#define DMA 0x40000000u
static uint32_t ftw(uint32_t f) { return (uint32_t)(((uint64_t)f*(1u<<28))/200000000u); }
static const struct {char mode;uint32_t first,last,dwell;} modes[]={
    {'1',10000000,30000000,2000000},{'2',30000000,60000000,125000},
    {'3',60000000,90000000,1000000},{'4',10000000,90000000,20000},
    {'7',10000000,90000000,2600},{'8',20000000,80000000,125000}};
int main(void) {
    usleep(500000);
    printf("\r\n[LAB] HOP DIAGNOSTIC ONLY: PUBLIC TEST KEYS, NO AUDIO/SD.\r\n");
    Xil_Out32(DMA,4);Xil_Out32(DMA+0x30,4);
    unsigned wait;
    for(wait=0;wait<10000;wait++) {
        if(!((Xil_In32(DMA)|Xil_In32(DMA+0x30))&4u)) break;
        usleep(100);
    }
    if(wait==10000) { printf("HOPTEST_V1 FAIL DMA reset\r\n"); return -1; }
    printf("Freshly program PL first. Select mode 1/2/3/4/7/8: ");
    unsigned mode_index;
    for(;;) {
        char c=inbyte();
        for(mode_index=0;mode_index<6;mode_index++) if(c==modes[mode_index].mode) break;
        if(mode_index<6) break;
    }
    uint32_t start=ftw(modes[mode_index].first),stop=ftw(modes[mode_index].last),step=(stop-start)/63u;
    uint32_t period=(modes[mode_index].dwell+9u)/10u;
    Xil_Out32(TX+SEC_TX_HOP_PERIOD,period);
    Xil_Out32(HOP+4,start);Xil_Out32(HOP+8,start);Xil_Out32(HOP+12,stop);
    Xil_Out32(HOP+16,stop-start);Xil_Out32(HOP+20,step);Xil_Out32(HOP+24,63);
    Xil_Out32(HOP+28,modes[mode_index].dwell);
    Xil_Out32(HOP,1);usleep(100);Xil_Out32(HOP,3);usleep(100);Xil_Out32(HOP,1);
    printf("\r\nHOPTEST_V1 READY mode=%c start_ftw=%lu step_ftw=%lu period20=%lu epoch=1 session=0123456789abcdef\r\n",
           modes[mode_index].mode,(unsigned long)start,(unsigned long)step,(unsigned long)period);
    printf("Arm BOTH hop ILAs now; then press G. Do not select menu6 or audio.\r\n");
    char c;
    do { c=inbyte(); } while(c!='G' && c!='g');
    /* RTL concatenates staging word3 first. Keys are fixed public test vectors. */
    const uint32_t hop_key[4]={0x0c0d0e0fu,0x08090a0bu,0x04050607u,0x00010203u};
    const uint32_t enc_key[4]={0x1c1d1e1fu,0x18191a1bu,0x14151617u,0x10111213u};
    for(unsigned i=0;i<4;i++) {Xil_Out32(TX+SEC_TX_HOP_PENDING+4*i,hop_key[i]);Xil_Out32(TX+SEC_TX_ENC_PENDING+4*i,enc_key[i]);}
    Xil_Out32(TX+SEC_TX_SESSION_LO,0x89abcdefu);Xil_Out32(TX+SEC_TX_SESSION_HI,0x01234567u);
    Xil_Out32(TX+SEC_CONTROL,SEC_COMMIT|1u);
    printf("HOPTEST_V1 BEGIN mode=%c public_key=000102030405060708090a0b0c0d0e0f\r\n",modes[mode_index].mode);
    printf("Export both ILA CSV files after 1024 events. Reprogram PL for another mode.\r\n");
    for(;;) usleep(100000);
}
