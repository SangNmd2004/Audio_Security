#include "rekey_async_dma.h"
#include "audio_ram_file.h"
#include "xil_io.h"
#include "xil_cache.h"
#include "xtime_l.h"
#include "sleep.h"
#include <string.h>
#define DMA 0x40000000u
#define TXBUF 0x02000000u
#define RXBUF 0x02800000u
static uint64_t micros(void){XTime n;XTime_GetTime(&n);return n/COUNTS_PER_SECOND*1000000u+(n%COUNTS_PER_SECOND)*UINT64_C(1000000)/COUNTS_PER_SECOND;}
static uint32_t rd(unsigned off){return Xil_In32(DMA+off);}
static void wr(unsigned off,uint32_t v){Xil_Out32(DMA+off,v);}
static int abort_dma(rv3_hw *h){
    wr(0,0);wr(0x30,0);if(!h->failed)rv3_hw_abort(h);return -1;
}
int ra_dma_replay(rv3_hw *h,uint32_t samples,uint32_t rekeys,ra_scheduler *s,ra_dma_stats *stats){
    if(!h||!h->keys||!h->ready||h->failed||!s||!stats||!samples||(samples&31u)||
       samples>AR_CAPACITY_WORDS||rekeys>RA_MAX_REKEYS)return -1;
    memset(stats,0,sizeof *stats);
    if(Xil_In32(0x4004000cu)!=0x41443132u)return abort_dma(h);
    wr(0,4);wr(0x30,4);unsigned n;
    for(n=0;n<1000;n++){if(!((rd(0)|rd(0x30))&4))break;usleep(10);}
    if(n==1000)return abort_dma(h);
    wr(4,0x7000);wr(0x34,0x7000);wr(0,1);wr(0x30,1);
    uint32_t bytes=samples*4u;
    Xil_Out32(0x40040008u,samples);usleep(10);
    Xil_DCacheFlushRange((INTPTR)TXBUF,bytes);Xil_DCacheFlushRange((INTPTR)RXBUF,bytes);
    uint64_t start=micros(),last=start;
    wr(0x48,RXBUF);wr(0x58,bytes);wr(0x18,TXBUF);wr(0x28,bytes);
    if(ra_begin(s,h,16,rekeys,micros()))return abort_dma(h);
    for(;;){
        uint64_t now=micros();stats->elapsed_us=now-start;
        if(now-last>stats->max_poll_gap_us)stats->max_poll_gap_us=now-last;
        last=now;
        if(stats->elapsed_us>UINT64_C(30000000))return abort_dma(h);
        stats->mm2s=rd(4);stats->s2mm=rd(0x34);
        if((stats->mm2s|stats->s2mm)&0x770u)return abort_dma(h);
        unsigned busy=((stats->mm2s&2)?0u:1u)|((stats->s2mm&2)?0u:2u);
        int step=ra_poll(s,now,busy);uint64_t cost=micros()-now;
        if(cost>stats->max_step_us)stats->max_step_us=cost;
        if(step)return abort_dma(h);
        if(!busy){
            if((stats->mm2s&0x1002u)!=0x1002u||(stats->s2mm&0x1002u)!=0x1002u||
               rd(0x58)!=bytes||ra_finish(s))return abort_dma(h);
            stats->auth_ok=Xil_In32(h->rx+0x20);stats->last_seq=Xil_In32(h->rx+0x28);
            if(Xil_In32(h->rx+0x24)||stats->auth_ok!=samples/32u||stats->last_seq+1u!=stats->auth_ok)
                return abort_dma(h);
            Xil_DCacheInvalidateRange((INTPTR)RXBUF,bytes);return 0;
        }
        usleep(50); /* services DMA continuously; never sleeps until a rekey target */
    }
}
