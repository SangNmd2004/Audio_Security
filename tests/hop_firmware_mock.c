/* Host-only MMIO capture; the firmware's final idle loop validates then exits. */
#include <assert.h>
#include <stdlib.h>
#include <stdio.h>
#include <stdint.h>
#define main diagnostic_main
#include "hop_diagnostic_main.c"
#undef main
static unsigned selected,input_index,dma_resets;
static uint32_t txregs[16],hopregs[16];
char inbyte(void) { return input_index++==0 ? "123478"[selected]:'G'; }
void Xil_Out32(uint32_t address,uint32_t value) {
    if(address>=TX && address<TX+64) txregs[(address-TX)/4]=value;
    else if(address>=HOP && address<HOP+64) hopregs[(address-HOP)/4]=value;
    else { assert((address==DMA || address==DMA+0x30) && value==4);dma_resets++; }
}
uint32_t Xil_In32(uint32_t address) { assert(address==DMA || address==DMA+0x30);return 0; }
void usleep(unsigned microseconds) {
    if(microseconds!=100000) return;
    const uint32_t bands[][3]={{10000000,30000000,2000000},{30000000,60000000,125000},
        {60000000,90000000,1000000},{10000000,90000000,20000},{10000000,90000000,2600},{20000000,80000000,125000}};
    uint32_t first=(uint32_t)((uint64_t)bands[selected][0]*268435456u/200000000u);
    uint32_t last=(uint32_t)((uint64_t)bands[selected][1]*268435456u/200000000u);
    assert(dma_resets==2 && input_index==2);
    assert(hopregs[0]==1 && hopregs[1]==first && hopregs[2]==first && hopregs[3]==last);
    assert(hopregs[5]==(last-first)/63 && hopregs[6]==63 && hopregs[7]==bands[selected][2]);
    assert(txregs[SEC_TX_HOP_PERIOD/4]==(bands[selected][2]+9)/10);
    for(unsigned i=0;i<4;i++) {
        assert(txregs[SEC_TX_HOP_PENDING/4+i]==(0x0c0d0e0fu-i*0x04040404u));
        assert(txregs[SEC_TX_ENC_PENDING/4+i]==(0x1c1d1e1fu-i*0x04040404u));
    }
    assert(txregs[SEC_TX_SESSION_LO/4]==0x89abcdefu && txregs[SEC_TX_SESSION_HI/4]==0x01234567u);
    assert(txregs[SEC_CONTROL/4]==3);
    printf("HOP_FIRMWARE_PASS mode=%c\n","123478"[selected]);exit(0);
}
int main(int argc,char **argv) { assert(argc==2);selected=(unsigned)atoi(argv[1]);assert(selected<6);return diagnostic_main(); }
