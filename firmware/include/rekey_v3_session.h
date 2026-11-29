#ifndef REKEY_V3_SESSION_H
#define REKEY_V3_SESSION_H
#include <stdint.h>
/* Caller zero-initializes context. Begin requires fresh ML-KEM SS/session after
 * every boot; clearing/restarting a context is NOT a persistent nonce allocator. */
typedef struct {
    uint8_t master[32], session[8];
    uint8_t enc[16], hop[16], next_enc[16], next_hop[16];
    uint32_t epoch, next_epoch;
    uint8_t direction, valid, pending;
} rv3_session;
int rv3_session_begin(rv3_session *s, const uint8_t shared_secret[32],
                      const uint8_t session_id[8], uint8_t direction);
int rv3_session_prepare(rv3_session *s);
/* Call after matching TX epoch is observed; not a peer authentication API. */
int rv3_session_activate(rv3_session *s, uint32_t installed_epoch);
void rv3_session_clear(rv3_session *s);
#endif
