#ifndef REKEY_V3_HW_H
#define REKEY_V3_HW_H
#include "rekey_v3_session.h"
enum {
    RV3_ID=0, RV3_CONTROL=4, RV3_EPOCH=8, RV3_SLOT=12,
    RV3_ENC=16, RV3_HOP=32, RV3_SESSION_LO=48, RV3_SESSION_HI=52,
    RV3_EPOCH_PENDING=56, RV3_TARGET=60,
    RV3_INIT=1, RV3_ARM=2, RV3_CLEAR=4,
    RV3_VALID=1, RV3_PENDING=2, RV3_FATAL=4, RV3_BUSY=16
};
#define RV3_MAGIC UINT32_C(0x53454333)
typedef struct {
    rv3_session *keys;
    void *context;
    uint32_t (*read)(void *, uint32_t base, uint32_t offset);
    void (*write)(void *, uint32_t base, uint32_t offset, uint32_t value);
    uint32_t tx, rx, period, rx_timeout, target;
    int skew_rx_target;
    uint8_t ready, armed, failed;
} rv3_hw;
int rv3_hw_init(rv3_hw *h);
int rv3_hw_prepare(rv3_hw *h);
int rv3_hw_arm(rv3_hw *h, uint32_t lead_slots);
/* Absolute slot: recheck >=8-slot margin AFTER staging; never silently move target. */
int rv3_hw_arm_at(rv3_hw *h,uint32_t target_slot);
/* 1 = TX switched (not peer acknowledgment), 0 = pending/idle, -1 = fatal. */
int rv3_hw_poll(rv3_hw *h);
/* Abort discards the in-flight crypto frame. Caller must fail the audio file. */
void rv3_hw_abort(rv3_hw *h);
#endif
