#ifndef REKEY_ASYNC_H
#define REKEY_ASYNC_H
#include "rekey_v3_hw.h"
#define RA_MAX_REKEYS 16u
typedef struct {
    uint32_t epoch,target,switch_slot,dma_at_arm,dma_at_switch;
    uint64_t arm_us,switch_us,confirm_us;
} ra_record;
typedef struct {
    rv3_hw *hw;
    uint32_t interval,goal,next_target,initial_epoch;
    uint32_t armed,switched,confirmed,arm_inflight,switch_inflight;
    uint64_t last_us,deadline_us;
    uint8_t running,failed;
    ra_record records[RA_MAX_REKEYS];
} ra_scheduler;
/* Caller starts DMA first. dma_busy bits: MM2S=1, S2MM=2. No sleeps in these calls. */
int ra_begin(ra_scheduler *s,rv3_hw *hw,uint32_t interval_slots,uint32_t count,uint64_t now_us);
int ra_poll(ra_scheduler *s,uint64_t now_us,unsigned dma_busy);
/* Completion is valid only if every requested epoch was switched/promoted in time. */
int ra_finish(ra_scheduler *s);
#endif
