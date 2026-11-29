#include "rekey_v3_session.h"
#include "mlkem_src/security_crypto.h"
#include <stddef.h>
#include <string.h>

static int derive(const rv3_session *s, uint32_t epoch, const char *role, uint8_t out[16]) {
    static const uint8_t salt[]="PQFHSS/v3/session";
    uint8_t info[40]={0};
    size_t n=strlen(role);
    int result;
    memcpy(info,role,n);
    info[n++]=s->direction;
    memcpy(info+n,s->session,8); n+=8;
    info[n++]=(uint8_t)(epoch>>24); info[n++]=(uint8_t)(epoch>>16);
    info[n++]=(uint8_t)(epoch>>8); info[n++]=(uint8_t)epoch;
    result=security_hkdf(out,16,s->master,32,salt,sizeof salt-1,info,n);
    security_zero(info,sizeof info);
    if (result) security_zero(out,16);
    return result ? -1 : 0;
}

void rv3_session_clear(rv3_session *s) {
    if (s) security_zero(s,sizeof *s);
}

int rv3_session_begin(rv3_session *s, const uint8_t ss[32],
                      const uint8_t session_id[8], uint8_t direction) {
    rv3_session next;
    uint8_t nonzero=0;
    int result=-1;
    if (!s || !ss || !session_id || direction>1 || s->valid) return -1;
    for (unsigned i=0;i<8;i++) nonzero|=session_id[i];
    if (!nonzero) return -1;
    memset(&next,0,sizeof next);
    memcpy(next.master,ss,32); memcpy(next.session,session_id,8);
    next.direction=direction; next.epoch=1;
    if (!derive(&next,1,"PQFHSS/v3/COMSEC",next.enc) &&
        !derive(&next,1,"PQFHSS/v3/TRANSEC",next.hop)) {
        next.valid=1; rv3_session_clear(s); *s=next; result=0;
    } else rv3_session_clear(s);
    rv3_session_clear(&next);
    return result;
}

int rv3_session_prepare(rv3_session *s) {
    uint8_t enc[16]={0}, hop[16]={0};
    int result=-1;
    if (!s || !s->valid || s->pending || s->epoch==UINT32_MAX) return -1;
    if (!derive(s,s->epoch+1,"PQFHSS/v3/COMSEC",enc) &&
        !derive(s,s->epoch+1,"PQFHSS/v3/TRANSEC",hop)) {
        memcpy(s->next_enc,enc,16); memcpy(s->next_hop,hop,16);
        s->next_epoch=s->epoch+1; s->pending=1; result=0;
    }
    security_zero(enc,sizeof enc); security_zero(hop,sizeof hop);
    return result;
}

int rv3_session_activate(rv3_session *s, uint32_t epoch) {
    if (!s || !s->valid || !s->pending || epoch!=s->next_epoch) return -1;
    memcpy(s->enc,s->next_enc,16); memcpy(s->hop,s->next_hop,16);
    s->epoch=epoch; s->next_epoch=0; s->pending=0;
    security_zero(s->next_enc,16); security_zero(s->next_hop,16);
    return 0;
}
