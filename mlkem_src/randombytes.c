#include "randombytes.h"
#include <stdint.h>

#include "security_crypto.h"
#include "sha2.h"
#include <string.h>
#if defined(__arm__)
#include "pl_trng.h"
#endif
#ifdef _WIN32
#include <windows.h>
#include <bcrypt.h>
#endif

void security_zero(void *p, size_t n) {
    volatile uint8_t *v = (volatile uint8_t *)p;
    while (n--) *v++ = 0;
}

/* Bounded messages cover DRBG and HKDF; one-shot SHA avoids heap allocation. */
int security_hmac_sha256(uint8_t out[32], const uint8_t *key, size_t kn,
                         const uint8_t *msg, size_t mn) {
    uint8_t k[64] = {0}, b[320], digest[32]; size_t i;
    if (mn > 256 || (!key && kn) || (!msg && mn)) return -1;
    if (kn > 64) sha256(k, key, kn); else if (kn) memcpy(k, key, kn);
    for (i=0;i<64;i++) b[i] = k[i] ^ 0x36;
    if (mn) memcpy(b+64, msg, mn);
    sha256(digest, b, 64+mn);
    for (i=0;i<64;i++) b[i] = k[i] ^ 0x5c;
    memcpy(b+64, digest, 32); sha256(out, b, 96);
    security_zero(k,sizeof k); security_zero(b,sizeof b); security_zero(digest,32);
    return 0;
}

int security_hkdf(uint8_t *out, size_t n, const uint8_t *ikm, size_t in,
                  const uint8_t *salt, size_t sn, const uint8_t *info, size_t fn) {
    uint8_t prk[32], t[32], msg[256], zeros[32] = {0};
    size_t done=0, tn=0, take; unsigned counter=1;
    if (n>255*32 || fn>223 || (!out && n) || (!info && fn)) return -1;
    if (!salt) { salt=zeros; sn=32; }
    if (security_hmac_sha256(prk,salt,sn,ikm,in)) return -1;
    while (done<n) {
        memcpy(msg,t,tn); if (fn) memcpy(msg+tn,info,fn);
        msg[tn+fn]=(uint8_t)counter++;
        security_hmac_sha256(t,prk,32,msg,tn+fn+1);
        take=n-done; if (take>32) take=32;
        memcpy(out+done,t,take); done+=take; tn=32;
    }
    security_zero(prk,32); security_zero(t,32); security_zero(msg,sizeof msg);
    return 0;
}

__attribute__((weak)) int security_entropy_get(uint8_t *out, size_t n) {
#ifdef _WIN32
    if (n > 0xffffffffUL) return -1;
    return BCryptGenRandom(NULL,out,(ULONG)n,BCRYPT_USE_SYSTEM_PREFERRED_RNG)==0 ? 0 : -1;
#elif defined(__arm__)
    return security_pl_entropy_get(out,n);
#else
    (void)out; (void)n;
    return -1; /* Supply an assessed target entropy source before use. */
#endif
}

/* SP 800-90A HMAC-DRBG SHA-256, no additional input/personalization.
 * 48 entropy bytes cover 256-bit entropy plus 128-bit nonce requirements.
 * Single caller, no interrupt/thread use. */
static uint8_t rng_k[32], rng_v[32];
static uint32_t requests;
static int initialized;
void security_rng_forget(void) {
    security_zero(rng_k,32); security_zero(rng_v,32); initialized=0; requests=0;
}
static void update(const uint8_t *seed, size_t n) {
    uint8_t b[81];
    memcpy(b,rng_v,32); b[32]=0; if (n) memcpy(b+33,seed,n);
    security_hmac_sha256(rng_k,rng_k,32,b,33+n);
    security_hmac_sha256(rng_v,rng_k,32,rng_v,32);
    if (n) {
        memcpy(b,rng_v,32); b[32]=1; memcpy(b+33,seed,n);
        security_hmac_sha256(rng_k,rng_k,32,b,33+n);
        security_hmac_sha256(rng_v,rng_k,32,rng_v,32);
    }
    security_zero(b,sizeof b);
}
int security_rng_ready(void) {
    uint8_t seed[48];
    if (initialized && requests<65536) return 0;
    if (security_entropy_get(seed,sizeof seed)) {
        security_zero(seed,sizeof seed); security_rng_forget(); return -1;
    }
    if (!initialized) { memset(rng_k,0,32); memset(rng_v,1,32); }
    update(seed,sizeof seed); security_zero(seed,sizeof seed);
    initialized=1; requests=1; return 0;
}
int randombytes(uint8_t *buf, size_t n) {
    size_t done=0, take;
    if ((!buf && n) || n>65536) return -1;
    if (security_rng_ready()) { if (buf) security_zero(buf,n); return -1; }
    while (done<n) {
        security_hmac_sha256(rng_v,rng_k,32,rng_v,32);
        take=n-done; if (take>32) take=32;
        memcpy(buf+done,rng_v,take); done+=take;
    }
    update(NULL,0); requests++; return 0;
}
