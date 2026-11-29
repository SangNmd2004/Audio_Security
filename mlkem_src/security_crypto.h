#ifndef SECURITY_CRYPTO_H
#define SECURITY_CRYPTO_H
#include <stddef.h>
#include <stdint.h>
/* Provider: conditioned entropy, 256 entropy bits plus an independent 128-bit
 * nonce in 48 bytes (384 source entropy bits is a sufficient stronger policy),
 * startup/continuous source health tests. Default target fails closed. */
int security_entropy_get(uint8_t *out, size_t n);
int security_rng_ready(void);
void security_rng_forget(void);
void security_zero(void *p, size_t n);
int security_hmac_sha256(uint8_t out[32], const uint8_t *key, size_t kn,
                         const uint8_t *msg, size_t mn);
int security_hkdf(uint8_t *out, size_t n, const uint8_t *ikm, size_t in,
                  const uint8_t *salt, size_t sn, const uint8_t *info, size_t fn);
#endif
