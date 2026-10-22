#include "rekey_v3_hw.h"
#include <stddef.h>
static int usable(const rv3_hw *h) {
    return h && h->keys && h->keys->valid && h->read && h->write && !h->failed;
}
static uint32_t rd(rv3_hw *h,uint32_t base,uint32_t off) {
    return h->read(h->context,base,off);
}
static void wr(rv3_hw *h,uint32_t base,uint32_t off,uint32_t value) {
    h->write(h->context,base,off,value);
}
static uint32_t be32(const uint8_t *p) {
    return (uint32_t)p[0]<<24 | (uint32_t)p[1]<<16 | (uint32_t)p[2]<<8 | p[3];
}
static void stage(rv3_hw *h,int next) {
    rv3_session *s=h->keys;
    const uint8_t *enc=next?s->next_enc:s->enc, *hop=next?s->next_hop:s->hop;
    for (unsigned i=0;i<4;i++) {
        uint32_t e=be32(enc+12-4*i);
        wr(h,h->tx,RV3_ENC+4*i,e); wr(h,h->rx,RV3_ENC+4*i,e);
        wr(h,h->tx,RV3_HOP+4*i,be32(hop+12-4*i));
    }
    uint32_t bases[2]={h->rx,h->tx};
    for (unsigned i=0;i<2;i++) {
        wr(h,bases[i],RV3_SESSION_LO,be32(s->session+4));
        wr(h,bases[i],RV3_SESSION_HI,be32(s->session));
        wr(h,bases[i],RV3_EPOCH_PENDING,next?s->next_epoch:s->epoch);
        wr(h,bases[i],RV3_TARGET,0);
    }
}
void rv3_hw_abort(rv3_hw *h) {
    if (!h) return;
    if (h->write) { wr(h,h->tx,RV3_CONTROL,RV3_CLEAR);wr(h,h->rx,RV3_CONTROL,RV3_CLEAR); }
    h->failed=1;h->ready=0;h->armed=0;
}
int rv3_hw_init(rv3_hw *h) {
    if (!usable(h) || h->ready || h->keys->epoch!=1 || h->keys->pending ||
        h->period<64 || h->rx_timeout<256) return -1;
    if (rd(h,h->tx,RV3_ID)!=RV3_MAGIC || rd(h,h->rx,RV3_ID)!=RV3_MAGIC ||
        rd(h,h->tx,RV3_CONTROL) || rd(h,h->rx,RV3_CONTROL)) return -1;
    stage(h,0);wr(h,h->tx,RV3_SLOT,h->period);wr(h,h->rx,RV3_SLOT,h->rx_timeout);
    wr(h,h->rx,RV3_CONTROL,RV3_INIT);wr(h,h->tx,RV3_CONTROL,RV3_INIT);
    if (!(rd(h,h->tx,RV3_CONTROL)&RV3_VALID) || !(rd(h,h->rx,RV3_CONTROL)&RV3_VALID) ||
        rd(h,h->tx,RV3_EPOCH)!=1 || rd(h,h->rx,RV3_EPOCH)!=1) {
        rv3_hw_abort(h);return -1;
    }
    h->ready=1;return 0;
}
int rv3_hw_prepare(rv3_hw *h) {
    if (!usable(h) || !h->ready || h->armed) return -1;
    return h->keys->pending?0:rv3_session_prepare(h->keys);
}
static int arm(rv3_hw *h,uint32_t value,int absolute) {
    if (!usable(h) || !h->ready || h->armed || !h->keys->pending || (!absolute && value<8)) return -1;
    uint32_t tx=rd(h,h->tx,RV3_CONTROL),rx=rd(h,h->rx,RV3_CONTROL);
    if ((tx|rx)&RV3_FATAL) {rv3_hw_abort(h);return -1;}
    if (!(tx&RV3_VALID) || !(rx&RV3_VALID) || (tx|rx)&RV3_PENDING ||
        rd(h,h->tx,RV3_EPOCH)!=h->keys->epoch || rd(h,h->rx,RV3_EPOCH)!=h->keys->epoch)
        return -1;
    stage(h,1);
    uint32_t slot=rd(h,h->tx,RV3_SLOT);
    if (absolute) {
        if (value<=slot || value-slot<8) return -1;
        h->target=value;
    } else {
        if (UINT32_MAX-slot<value) return -1;
        h->target=slot+value;
    }
    wr(h,h->rx,RV3_TARGET,h->target + (uint32_t)h->skew_rx_target);wr(h,h->tx,RV3_TARGET,h->target);
    wr(h,h->rx,RV3_CONTROL,RV3_ARM);
    if (!(rd(h,h->rx,RV3_CONTROL)&RV3_PENDING)) {rv3_hw_abort(h);return -1;}
    wr(h,h->tx,RV3_CONTROL,RV3_ARM);
    tx=rd(h,h->tx,RV3_CONTROL);
    if (!(tx&RV3_PENDING) && rd(h,h->tx,RV3_EPOCH)!=h->keys->next_epoch) {
        rv3_hw_abort(h);return -1;
    }
    h->armed=1;return 0;
}
int rv3_hw_arm(rv3_hw *h,uint32_t lead){return arm(h,lead,0);}
int rv3_hw_arm_at(rv3_hw *h,uint32_t target){return arm(h,target,1);}
int rv3_hw_poll(rv3_hw *h) {
    if (!usable(h) || !h->ready) return -1;
    uint32_t tx=rd(h,h->tx,RV3_CONTROL),rx=rd(h,h->rx,RV3_CONTROL);
    if ((tx|rx)&RV3_FATAL || !(tx&RV3_VALID) || !(rx&RV3_VALID)) {
        rv3_hw_abort(h);return -1;
    }
    if (!h->armed) return 0;
    if (!(tx&RV3_PENDING) && rd(h,h->tx,RV3_EPOCH)==h->keys->next_epoch) {
        if (rv3_session_activate(h->keys,h->keys->next_epoch)) {rv3_hw_abort(h);return -1;}
        h->armed=0;return 1;
    }
    return 0;
}
