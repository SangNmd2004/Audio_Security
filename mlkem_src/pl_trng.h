#ifndef SECURITY_PL_TRNG_H
#define SECURITY_PL_TRNG_H
#include <stdint.h>
#include <stddef.h>
int security_pl_trng_start(void);
int security_pl_trng_word(uint32_t *word);
uint32_t security_pl_trng_status(void);
void security_pl_trng_stop(void);
int security_pl_entropy_get(uint8_t *out, size_t n);
#endif
