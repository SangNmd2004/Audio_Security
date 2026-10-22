/* Test-only deterministic provider. NEVER add this file to a Vitis project. */
#include "security_crypto.h"
static int fail;
static unsigned calls;
void test_entropy_mode(int value) { fail=value; calls=0; security_rng_forget(); }
void test_entropy_fail_without_reset(void) { fail=1; }
int security_entropy_get(uint8_t *out, size_t n) {
    if (fail) return -1;
    for (size_t i=0;i<n;i++) out[i]=(uint8_t)(i+calls*48);
    calls++;
    return 0;
}
