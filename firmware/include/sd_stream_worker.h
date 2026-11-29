#ifndef SD_STREAM_WORKER_H
#define SD_STREAM_WORKER_H

#include <stdint.h>
#include <stddef.h>
#include "sg_ownership.h"
#include "audio_ram_file.h"
#include "audio_sd_loopback.h"

#define SD_STREAM_DEFAULT_POOL 8u
#define SD_STREAM_TX_BASE 0x02000000u
#define SD_STREAM_RX_BASE 0x02800000u

typedef struct {
    sg_stream_ledger ledger;
    ar_stream_reader reader;
    ar_stream_writer writer;
    uint32_t pool_size;
    uintptr_t tx_base;
    uintptr_t rx_base;
    uint32_t total_samples;
    uint32_t sample_rate;
    uint32_t blocks_read;
    uint32_t blocks_written;
    uint32_t backpressure_events;
    int is_running;
    int abort_flag;
} sd_stream_worker;

int sd_stream_worker_init(sd_stream_worker *w, uint32_t pool_size, uintptr_t tx_base, uintptr_t rx_base);
int sd_stream_worker_open(sd_stream_worker *w, const char *input_path);
int sd_stream_step_sd_reader(sd_stream_worker *w);
int sd_stream_step_sd_writer(sd_stream_worker *w);
int sd_stream_worker_finish(sd_stream_worker *w, char published_name[24]);
void sd_stream_worker_abort(sd_stream_worker *w);

#if defined(__arm__) || defined(__aarch64__)
#include "rekey_v3_audio.h"
int sd_stream_audio_run(rv3_hw *h, uint32_t rekeys);
#endif

#endif /* SD_STREAM_WORKER_H */
