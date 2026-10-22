/* Deterministic MMIO model for host tests ONLY; never import into Vitis. */
#include <stdint.h>
#include <stddef.h>
#include "pl_trng.h"
static unsigned mode, running, words, waits, writes;
void mock_reset(unsigned selected) {mode=selected;running=0;words=0;waits=0;writes=0;}
unsigned mock_words(void) {return words;}
unsigned mock_waits(void) {return waits;}
unsigned mock_writes(void) {return writes;}
unsigned mock_running(void) {return running;}
void usleep(unsigned long usec) {(void)usec;waits++;}
void Xil_Out32(uint32_t address,uint32_t value) {
    if ((address&63)==4) {writes++;running=value&1; if(value&2)words=0;}
}
uint32_t Xil_In32(uint32_t address) {
    switch(address&63) {
    case 0:return mode==1 ? 0 : 0x54524e31u;
    case 0x18:return mode==2 ? 1999 : 2000;
    case 8:
        if(mode==3)return 8; /* simulated source */
        if(!running)return 0;
        if(mode==4 || (mode==5 && words>=300) || (mode==8 && words>=512))return 0x15;
        if(mode==6)return 0x10; /* no available data/startup */
        if(mode==7)return 3; /* peripheral stopped unexpectedly */
        return 0x13;
    case 12:return 0x01234567u ^ (words++ * 0x9e3779b9u);
    default:return 0;
    }
}
int security_entropy_get(uint8_t *out,size_t n) {return security_pl_entropy_get(out,n);}
