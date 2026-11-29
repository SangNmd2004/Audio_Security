/* Alternative implementation of ra_dma_replay, linked only in the SG diagnostic. */
#include "rekey_async_dma.h"
#include "sg_xilinx.h"
#include "xil_io.h"
#include "xtime_l.h"
#include "sleep.h"
#include <string.h>
#include <stdio.h>
static uint64_t micros(void){XTime t;XTime_GetTime(&t);return t/COUNTS_PER_SECOND*1000000u+(t%COUNTS_PER_SECOND)*UINT64_C(1000000)/COUNTS_PER_SECOND;}
static int fill(sg_ledger *l,unsigned ch){
    sg_item item;int n;
    while((n=sg_reserve(l,ch,&item))==1){
        if(sgx_queue(ch,&item)||sg_commit(l,ch,item.id))return -1;
    }
    return n;
}
int ra_dma_replay(rv3_hw *h,uint32_t words,uint32_t rekeys,ra_scheduler *s,ra_dma_stats *stats){
    sg_ledger ledger={0};sgx_metrics m={0};unsigned phase=0;
    if(!h||!h->keys||!h->ready||h->failed||!s||!stats||rekeys>RA_MAX_REKEYS)return -1;
    memset(stats,0,sizeof *stats);
    if(sg_init(&ledger,words)||sgx_open())goto failed;
    phase=1;
    if(fill(&ledger,1)||fill(&ledger,0)||sgx_start())goto failed;
    phase=2;
    uint64_t start=micros(),last=start;
    if(ra_begin(s,h,16,rekeys,start))goto failed;
    phase=3;
    for(;;){
        uint64_t now=micros();stats->elapsed_us=now-start;
        if(now-last>stats->max_poll_gap_us)stats->max_poll_gap_us=now-last;
        last=now;
        if(stats->elapsed_us>UINT64_C(30000000))goto failed;
        if(sgx_reap(1,&ledger)||sgx_reap(0,&ledger)||fill(&ledger,1)||fill(&ledger,0))goto failed;
        sgx_status(&m);if(m.errors)goto failed;
        uint64_t begin=micros();
        int rc=ra_poll(s,begin,m.busy);uint64_t cost=micros()-begin;
        if(cost>stats->max_step_us)stats->max_step_us=cost;
        if(rc)goto failed;
        if(sg_done(&ledger)){
            if(m.busy||!m.irq[0]||!m.irq[1]||ra_finish(s))goto failed;
            stats->auth_ok=Xil_In32(h->rx+0x20);stats->last_seq=Xil_In32(h->rx+0x28);
            stats->mm2s=Xil_In32(0x40000004u);stats->s2mm=Xil_In32(0x40000034u);
            if(Xil_In32(h->rx+0x24)||stats->auth_ok!=words/32u||stats->last_seq+1u!=stats->auth_ok)goto failed;
            if(sgx_close())goto failed;
            printf("SGRAM_V1 DONE blocks=%lu tx_bd=%lu rx_bd=%lu tx_irq=%lu rx_irq=%lu ring_depth=4 packet_words=4096\r\n",
                (unsigned long)ledger.blocks,(unsigned long)ledger.lane[0].completed,(unsigned long)ledger.lane[1].completed,
                (unsigned long)m.irq[0],(unsigned long)m.irq[1]);return 0;
        }
        usleep(50);
    }
failed:
    /* Halt/reset DMA before invalidating keys. No partial WAV publication. */
    sgx_status(&m);
    stats->mm2s=Xil_In32(0x40000004u);stats->s2mm=Xil_In32(0x40000034u);
    (void)sgx_close();if(!h->failed)rv3_hw_abort(h);
    printf("SGRAM_V1 FAIL phase=%u elapsed_us=%lu tx_submit=%lu rx_submit=%lu tx_done=%lu rx_done=%lu tx_sr=%08lx rx_sr=%08lx tx_irq=%lu rx_irq=%lu errors=%lu\r\n",
      phase,(unsigned long)stats->elapsed_us,(unsigned long)ledger.lane[0].submitted,(unsigned long)ledger.lane[1].submitted,
      (unsigned long)ledger.lane[0].completed,(unsigned long)ledger.lane[1].completed,
      (unsigned long)stats->mm2s,(unsigned long)stats->s2mm,(unsigned long)m.irq[0],(unsigned long)m.irq[1],(unsigned long)m.errors);
    return -1;
}
