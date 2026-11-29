#include "rekey_async.h"
#include <stddef.h>
#include <string.h>
static uint32_t read_reg(ra_scheduler *s,uint32_t base,uint32_t off){
    return s->hw->read(s->hw->context,base,off);
}
static int fail(ra_scheduler *s){
    if(s){s->failed=1;s->running=0;if(s->hw&&!s->hw->failed)rv3_hw_abort(s->hw);}return -1;
}
int ra_begin(ra_scheduler *s,rv3_hw *h,uint32_t interval,uint32_t count,uint64_t now){
    if(!s||!h||!h->keys||!h->keys->valid||!h->read||!h->ready||h->failed||h->armed||
       interval<16||count>RA_MAX_REKEYS||count>UINT32_MAX-h->keys->epoch)return -1;
    memset(s,0,sizeof *s);s->hw=h;s->interval=interval;s->goal=count;s->last_us=now;
    s->initial_epoch=h->keys->epoch;
    uint32_t slot=read_reg(s,h->tx,RV3_SLOT);
    if(count && (UINT32_MAX-slot<interval || (uint64_t)interval*count>UINT32_MAX-slot))return fail(s);
    if(count && rv3_hw_prepare(h))return fail(s);
    s->next_target=slot+interval;s->running=1;return 0;
}
int ra_poll(ra_scheduler *s,uint64_t now,unsigned busy){
    if(!s||!s->running||s->failed||!s->hw)return -1;
    if(now<s->last_us || busy>3 || (s->armed>s->confirmed && now>s->deadline_us))return fail(s);
    s->last_us=now;
    int changed=rv3_hw_poll(s->hw);if(changed<0)return fail(s);
    if(changed){
        if(s->switched>=s->armed||busy!=3)return fail(s);
        ra_record *r=&s->records[s->switched];
        if(s->hw->keys->epoch!=r->epoch)return fail(s);
        r->switch_us=now;r->dma_at_switch=busy;r->switch_slot=read_reg(s,s->hw->tx,RV3_SLOT);
        if(r->switch_slot<r->target)return fail(s);
        s->switched++;s->switch_inflight++;
    }
    if(s->switched>s->confirmed){
        uint32_t status=read_reg(s,s->hw->rx,RV3_CONTROL),epoch=read_reg(s,s->hw->rx,RV3_EPOCH);
        if(!(status&RV3_VALID)||(status&RV3_FATAL))return fail(s);
        if(!(status&RV3_PENDING)){
            if(epoch!=s->hw->keys->epoch)return fail(s);
            s->records[s->confirmed].confirm_us=now;s->confirmed++;
            if(s->confirmed<s->goal){
                if(rv3_hw_prepare(s->hw))return fail(s);
                s->next_target+=s->interval;
            }
        }
    }
    if(s->confirmed<s->goal && s->armed==s->confirmed){
        if(busy!=3 || UINT64_MAX-now<UINT64_C(2000000))return fail(s);
        if(rv3_hw_arm_at(s->hw,s->next_target))return fail(s);
        ra_record *r=&s->records[s->armed];
        r->epoch=s->hw->keys->next_epoch;r->target=s->hw->target;r->arm_us=now;r->dma_at_arm=busy;
        s->armed++;s->arm_inflight++;s->deadline_us=now+UINT64_C(2000000);
    }
    return 0;
}
int ra_finish(ra_scheduler *s){
    if(!s||!s->running||s->failed||!s->hw)return -1;
    if(s->confirmed!=s->goal||s->switched!=s->goal||s->hw->armed)return fail(s);
    for(unsigned side=0;side<2;side++){
        uint32_t base=side?s->hw->rx:s->hw->tx;
        if((read_reg(s,base,RV3_CONTROL)&7)!=RV3_VALID ||
           read_reg(s,base,RV3_EPOCH)!=s->hw->keys->epoch)return fail(s);
    }
    s->running=0;return 0;
}
