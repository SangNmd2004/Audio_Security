#include "rekey_v3_audio.h"
#include "audio_sd_loopback.h"
#include "xil_io.h"
#include "xil_cache.h"
#include "sleep.h"
#include "xtime_l.h"
#include <stdio.h>
#define DMA UINT32_C(0x40000000)
#define DEC UINT32_C(0x40040000)
#define SWEEP UINT32_C(0x43c00000)
#define TXBUF UINT32_C(0x02000000)
#define RXBUF UINT32_C(0x02800000)
static int audio_used,dma_initialized;
static uint32_t read_dma(unsigned off){return Xil_In32(DMA+off);}
static void write_dma(unsigned off,uint32_t v){Xil_Out32(DMA+off,v);}
static int init_dma(void) {
    write_dma(0,4);write_dma(0x30,4);
    unsigned n;
    for(n=0;n<1000;n++){if(!((read_dma(0)|read_dma(0x30))&4))break;usleep(10);}
    if(n==1000)return -1;
    write_dma(4,0x7000);write_dma(0x34,0x7000);
    write_dma(0,1);write_dma(0x30,1);dma_initialized=1;return 0;
}
void rv3_audio_configure_if(uint32_t period) {
    uint32_t start=(uint32_t)((UINT64_C(10000000)<<28)/200000000u);
    uint32_t stop=(uint32_t)((UINT64_C(30000000)<<28)/200000000u);
    Xil_Out32(SWEEP+4,start);Xil_Out32(SWEEP+8,start);Xil_Out32(SWEEP+12,stop);
    Xil_Out32(SWEEP+16,stop-start);Xil_Out32(SWEEP+20,(stop-start)/63u);
    Xil_Out32(SWEEP+24,63);Xil_Out32(SWEEP+28,(period+1u)*10u);
    Xil_Out32(SWEEP,1);usleep(100);Xil_Out32(SWEEP,3);usleep(100);Xil_Out32(SWEEP,1);
}
static int transfer(void *context,uint32_t samples) {
    rv3_hw *h=context;
    if(!samples || samples>AUDIO_SD_BLOCK_SAMPLES || (samples&31u) || rv3_hw_poll(h)<0)return -1;
    if(!dma_initialized && init_dma())return -1;
    uint32_t bytes=samples*4u;
    write_dma(4,0x7000);write_dma(0x34,0x7000);
    Xil_Out32(DEC+8,samples);usleep(10);
    Xil_DCacheFlushRange((INTPTR)TXBUF,bytes);Xil_DCacheFlushRange((INTPTR)RXBUF,bytes);
    write_dma(0x48,RXBUF);write_dma(0x58,bytes);
    write_dma(0x18,TXBUF);write_dma(0x28,bytes);
    for(unsigned n=0;n<30000;n++) {
        uint32_t tx=read_dma(4),rx=read_dma(0x34);
        if((tx|rx)&0x770u || rv3_hw_poll(h)<0)break;
        if((tx&0x1002u)==0x1002u && (rx&0x1002u)==0x1002u) {
            if(read_dma(0x58)!=bytes || Xil_In32(h->rx+0x24)!=0)break;
            Xil_DCacheInvalidateRange((INTPTR)RXBUF,bytes);return 0;
        }
        usleep(1000);
    }
    printf("[V3] DMA failed tx=%08lx rx=%08lx length=%lu expected=%lu\r\n",
           (unsigned long)read_dma(4),(unsigned long)read_dma(0x34),
           (unsigned long)read_dma(0x58),(unsigned long)bytes);return -1;
}
static int rekey(void *context) {
    rv3_hw *h=context;XTime start,switched,prepared;
    XTime_GetTime(&start);
    if(rv3_hw_arm(h,8))return -1;
    for(unsigned n=0;n<25000;n++) {
        int state=rv3_hw_poll(h);
        if(state<0)return -1;
        if(state==1) {
            XTime_GetTime(&switched);int result=rv3_hw_prepare(h);XTime_GetTime(&prepared);
            printf("[V3] TX_EPOCH=%lu TARGET_SLOT=%lu WAIT_US=%lu KDF_US=%lu\r\n",
                   (unsigned long)h->keys->epoch,(unsigned long)h->target,
                   (unsigned long)((switched-start)*UINT64_C(1000000)/COUNTS_PER_SECOND),
                   (unsigned long)((prepared-switched)*UINT64_C(1000000)/COUNTS_PER_SECOND));
            return result;
        }
        usleep(100);
    }
    printf("[V3] Rekey timeout.\r\n");return -1;
}
int rv3_audio_run(rv3_hw *h,int with_rekey) {
    if(!h || !h->keys || !h->ready || h->failed || audio_used)return -1;
    if(Xil_In32(DEC+12)!=UINT32_C(0x41443132)) {
        printf("[V3] Decoder AD12 required. Reload matching PL.\r\n");return -1;
    }
    audio_used=1;dma_initialized=0;rv3_audio_configure_if(h->period);
    audio_sd_backend b={h,(uint32_t*)TXBUF,(uint32_t*)RXBUF,transfer,rekey};
    int result=audio_sd_loopback(&b,with_rekey);
    if(result)rv3_hw_abort(h);
    printf("[V3] SD_RESULT=%s TX_EPOCH=%lu RX_EPOCH=%lu AUTH_OK=%lu AUTH_ERR=%lu\r\n",
           result?"FAIL":"PASS",(unsigned long)h->keys->epoch,
           (unsigned long)Xil_In32(h->rx+RV3_EPOCH),(unsigned long)Xil_In32(h->rx+0x20),
           (unsigned long)Xil_In32(h->rx+0x24));
    return result;
}
