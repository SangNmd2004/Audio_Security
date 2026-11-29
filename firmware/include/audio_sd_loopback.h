#ifndef AUDIO_SD_LOOPBACK_H
#define AUDIO_SD_LOOPBACK_H
#include <stdint.h>
/* Finite file transfer. Pauses occur at drained CCM/DMA boundaries; codec
 * and FIR state must survive transfer(), rekey() and all SD writes. */
#define AUDIO_SD_BLOCK_SAMPLES 32768u
#define AUDIO_SD_TAIL_SAMPLES 64u
#define AUDIO_SD_DELAY_SAMPLES 28u /* generated decoder 3 + 51-tap FIR 25 */
#define AUDIO_SD_PCM_DIVISOR 16u /* current FIR: integer coeff*4, shift18 */
typedef struct {
    void *context;
    uint32_t *tx, *rx;
    int (*transfer)(void *, uint32_t samples);
    int (*rekey)(void *);
} audio_sd_backend;
/* PCM16 mono RIFF/WAV only; other formats are rejected without downmixing.
 * Writes an unused LBnnnn.TMP, verifies readback, then renames to .WAV.
 * A failure never publishes a completed WAV. Call on a fresh PL audio path. */
int audio_sd_loopback(const audio_sd_backend *backend, int with_rekey);
#endif
