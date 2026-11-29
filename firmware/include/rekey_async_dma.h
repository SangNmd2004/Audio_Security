#ifndef REKEY_ASYNC_DMA_H
#define REKEY_ASYNC_DMA_H
#include "rekey_async.h"
typedef struct {
    uint64_t elapsed_us,max_poll_gap_us,max_step_us;
    uint32_t mm2s,s2mm,auth_ok,last_seq;
} ra_dma_stats;
int ra_dma_replay(rv3_hw *hw,uint32_t samples,uint32_t rekeys,ra_scheduler *scheduler,ra_dma_stats *stats);
int ra_audio_run(rv3_hw *hw,uint32_t rekeys);
#endif
