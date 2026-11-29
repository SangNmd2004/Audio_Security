#include "rekey_async_dma.h"
#include "audio_ram_file.h"
#include "rekey_v3_audio.h"
#include <stdio.h>
#include "sg_ownership.h"
#ifndef SG_TX_BUFFER
#define SG_TX_BUFFER ((uint32_t*)0x02000000u)
#endif
int ra_audio_run(rv3_hw *h,uint32_t rekeys){
    ar_image image={0};ra_scheduler scheduler;ra_dma_stats stats;char name[24]={0};
    if(!h||!h->keys||!h->ready||h->failed)return -1;
    printf("ASYNCRAM_V1 PRELOAD rekeys=%lu\r\n",(unsigned long)rekeys);
    if(ar_load(&image,SG_TX_BUFFER,AR_CAPACITY_WORDS))goto failed;
    if(!image.samples||image.total<image.samples||image.total-image.samples<64u||
       image.total>AR_CAPACITY_WORDS||image.total%32u)goto failed;
    uint32_t total=(image.total+SG_WORDS-1u)/SG_WORDS*SG_WORDS;
    if(total>AR_CAPACITY_WORDS)goto failed;
    for(uint32_t n=image.total;n<total;n++)SG_TX_BUFFER[n]=0;
    image.total=total;
    printf("SGRAM_V1 BEGIN total=%lu packet_words=4096 ring_depth=4\r\n",(unsigned long)total);
    rv3_audio_configure_if(h->period);
    printf("ASYNCRAM_V1 BEGIN samples=%lu total=%lu rate=%lu rekeys=%lu\r\n",
           (unsigned long)image.samples,(unsigned long)image.total,(unsigned long)image.rate,(unsigned long)rekeys);
    if(ra_dma_replay(h,image.total,rekeys,&scheduler,&stats))goto failed;
    if(scheduler.armed!=rekeys||scheduler.confirmed!=rekeys||scheduler.arm_inflight!=rekeys||scheduler.switch_inflight!=rekeys)goto failed;
    for(unsigned i=0;i<rekeys;i++){
        const ra_record *r=&scheduler.records[i];
        printf("ASYNCRAM_V1 REKEY epoch=%lu target=%lu observed_slot=%lu arm_busy=%lu switch_busy=%lu wait_us=%lu\r\n",
               (unsigned long)r->epoch,(unsigned long)r->target,(unsigned long)r->switch_slot,
               (unsigned long)r->dma_at_arm,(unsigned long)r->dma_at_switch,(unsigned long)(r->switch_us-r->arm_us));
    }
    printf("ASYNCRAM_V1 DMA_DONE elapsed_us=%lu max_poll_gap_us=%lu max_step_us=%lu frames=%lu last_seq=%lu epoch=%lu\r\n",
           (unsigned long)stats.elapsed_us,(unsigned long)stats.max_poll_gap_us,(unsigned long)stats.max_step_us,
           (unsigned long)stats.auth_ok,(unsigned long)stats.last_seq,(unsigned long)h->keys->epoch);
    if(ar_save(&image,(uint32_t*)0x02800000u,AR_CAPACITY_WORDS,name))goto failed;
    printf("ASYNCRAM_V1 COMPLETE samples=%lu rate=%lu rekeys=%lu input_crc32=%08lx output_crc32=%08lx clips=%lu file=%s\r\n",
           (unsigned long)image.samples,(unsigned long)image.rate,(unsigned long)rekeys,
           (unsigned long)image.input_crc32,(unsigned long)image.output_crc32,(unsigned long)image.clips,name);
    return 0;
failed:
    if(!h->failed)rv3_hw_abort(h);
    printf("ASYNCRAM_V1 FAIL; no completed RAM-replay WAV published.\r\n");return -1;
}
