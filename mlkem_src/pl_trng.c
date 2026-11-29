#include "pl_trng.h"
#include "security_crypto.h"
#include "sha2.h"
#include "security_board_profile.h"
#include <string.h>
#if defined(__arm__) && SECURITY_PL_TRNG_PRESENT
#include "xil_io.h"
#include "sleep.h"
#define RD(o) Xil_In32(SECURITY_TRNG_BASE+(o))
#define WR(o,v) Xil_Out32(SECURITY_TRNG_BASE+(o),(v))
int security_pl_trng_start(void) {
    if (RD(0) != 0x54524e31u || RD(0x18) != 2000u || (RD(8)&8u)) return -1;
    WR(4,0); usleep(1000); /* Clear all RO enable chains before restart. */
    WR(4,3);
    return 0;
}
uint32_t security_pl_trng_status(void) { return RD(8); }
void security_pl_trng_stop(void) { WR(4,0); }
int security_pl_trng_word(uint32_t *word) {
    unsigned tries;
    if (!word) return -1;
    /* At 10 ksample/s startup takes 102.4 ms; bounded wait <= 1 s. */
    for (tries=0;tries<1000;tries++) {
        uint32_t status=RD(8);
        if (status&12u || !(status&16u)) return -1;
        if ((status&3u)==3u) {
            uint32_t value=RD(0x0c);
            if (RD(8)&12u) return -1;
            *word=value; return 0;
        }
        usleep(1000);
    }
    return -1;
}
#else
int security_pl_trng_start(void) { return -1; }
int security_pl_trng_word(uint32_t *word) { (void)word; return -1; }
uint32_t security_pl_trng_status(void) { return 0; }
void security_pl_trng_stop(void) { }
#endif

int security_pl_entropy_get(uint8_t *out, size_t n) {
    /* Per-block input: 8192 RAW samples. Required assessed H >= 0.5 bit/sample.
     * SHA-256 produces 256 bits; two disjoint blocks cover entropy+nonce48B.
     * This is an experimental conditioner, not a validated 90B entropy source.
     * Single caller only; raw diagnostics cannot run alongside this provider. */
#if defined(__arm__) && SECURITY_PL_TRNG_PRESENT && (SECURITY_PL_TRNG_ASSESSED || SECURITY_NOMINAL_LOOPBACK_TEST)
    uint8_t raw[1024], digest[32];
    size_t done=0;
    int result=-1, started=0;
    if (!out || n!=48 || security_pl_trng_start()) goto cleanup;
    started=1;
    while (done<n) {
        for (size_t i=0;i<sizeof raw;i+=4) {
            uint32_t w;
            if (security_pl_trng_word(&w)) goto cleanup;
            raw[i]=(uint8_t)(w>>24); raw[i+1]=(uint8_t)(w>>16);
            raw[i+2]=(uint8_t)(w>>8); raw[i+3]=(uint8_t)w;
        }
        sha256(digest,raw,sizeof raw);
        size_t take=n-done; if (take>32) take=32;
        memcpy(out+done,digest,take); done+=take;
        security_zero(raw,sizeof raw); security_zero(digest,sizeof digest);
    }
    if (!(security_pl_trng_status()&12u)) result=0;
cleanup:
    if (started) security_pl_trng_stop();
    security_zero(raw,sizeof raw); security_zero(digest,sizeof digest);
    if (result && out) security_zero(out,n);
    return result;
#else
    if (out) security_zero(out,n);
    return -1;
#endif
}
