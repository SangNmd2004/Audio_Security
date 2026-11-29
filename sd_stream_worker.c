#include "sd_stream_worker.h"
#include <string.h>
static uint32_t stream_blocks(uint32_t samples) {
    return (uint32_t)(((uint64_t)samples + AUDIO_SD_TAIL_SAMPLES + AR_STREAM_BLOCK_SAMPLES - 1u) /
                      AR_STREAM_BLOCK_SAMPLES);
}
int sd_stream_worker_init(sd_stream_worker *w, uint32_t pool_size, uintptr_t tx_base, uintptr_t rx_base) {
    if (!w || pool_size < SG_DEPTH || pool_size > SG_MAX_POOL) return -1;
    memset(w, 0, sizeof(*w));
    w->pool_size = pool_size;
    w->tx_base = tx_base ? tx_base : SD_STREAM_TX_BASE;
    w->rx_base = rx_base ? rx_base : SD_STREAM_RX_BASE;
    return sg_stream_init(&w->ledger, w->tx_base, pool_size, w->rx_base, pool_size);
}
int sd_stream_worker_open(sd_stream_worker *w, const char *input_path) {
    if (!w || !input_path) return -1;
    if (ar_stream_reader_open(&w->reader, input_path, &w->sample_rate, &w->total_samples) != 0) return -1;
    if (ar_stream_writer_open(&w->writer, w->sample_rate, w->total_samples) != 0) {
        ar_stream_reader_close(&w->reader);
        return -1;
    }
    w->is_running = 1;
    return 0;
}
int sd_stream_step_sd_reader(sd_stream_worker *w) {
    if (!w || !w->is_running || w->abort_flag || w->blocks_read >= stream_blocks(w->total_samples)) return 0;
    sg_buf_item item;
    if (sg_stream_acquire_tx_for_read(&w->ledger, &item) <= 0) return 0;
    uint32_t samples = 0, *dst = (uint32_t*)(uintptr_t)item.address;
    if (ar_stream_reader_read_block(&w->reader, dst, AR_STREAM_BLOCK_SAMPLES, &samples) ||
        sg_stream_commit_tx_read(&w->ledger, item.buf_idx)) {
        w->abort_flag = 1;
        return -1;
    }
    w->blocks_read++;
    return 1;
}
int sd_stream_step_sd_writer(sd_stream_worker *w) {
    if (!w || !w->is_running || w->abort_flag) return 0;
    sg_buf_item item;
    if (sg_stream_acquire_rx_for_write(&w->ledger, &item) <= 0) return 0;
    const uint32_t *src = (const uint32_t*)(uintptr_t)item.address;
    if (ar_stream_writer_write_block(&w->writer, src, AR_STREAM_BLOCK_SAMPLES) ||
        sg_stream_complete_rx_write(&w->ledger, item.buf_idx)) {
        w->abort_flag = 1;
        return -1;
    }
    w->blocks_written++;
    return 1;
}
int sd_stream_worker_finish(sd_stream_worker *w, char published_name[24]) {
    if (!w) return -1;
    int input_error = ar_stream_reader_close(&w->reader);
    int res = ar_stream_writer_finish(&w->writer, w->abort_flag || input_error, published_name);
    w->is_running = 0;
    return res;
}
void sd_stream_worker_abort(sd_stream_worker *w) {
    if (w) w->abort_flag = 1;
}
#if defined(__arm__) || defined(__aarch64__)
#include "rekey_v3_audio.h"
#include "rekey_async.h"
#include "sg_xilinx.h"
#include "xil_io.h"
#include "xtime_l.h"
#include "sleep.h"
#include <stdio.h>
static uint64_t stream_micros(void) {
    XTime t;
    XTime_GetTime(&t);
    return t / COUNTS_PER_SECOND * 1000000u + (t % COUNTS_PER_SECOND) * UINT64_C(1000000) / COUNTS_PER_SECOND;
}
int sd_stream_audio_run(rv3_hw *h, uint32_t rekeys) {
    sd_stream_worker worker;
    sgx_metrics m = {0};
    ra_scheduler scheduler;
    char published[24] = {0};
    uint32_t tx_in_flight = 0, rx_in_flight = 0;
    uint64_t last_block_time_us = 0, max_block_gap_us = 0;
    int phase = 0;

    if (!h || !h->keys || !h->ready || h->failed || rekeys > RA_MAX_REKEYS) return -1;

    printf("[STREAM] BEGIN: Initializing pool N=8 (128KiB TX/RX), rekeys=%lu...\r\n", (unsigned long)rekeys);
    if (sd_stream_worker_init(&worker, 8, SD_STREAM_TX_BASE, SD_STREAM_RX_BASE) != 0) {
        printf("[STREAM] Worker init failed.\r\n");
        return -1;
    }
    phase = 1;

    static FATFS fs;
    FRESULT fr = f_mount(&fs, "0:/", 1);
    if (fr != FR_OK) {
        printf("[STREAM] FatFS mount failed: %d\r\n", (int)fr);
        goto failed;
    }

    if (sd_stream_worker_open(&worker, "0:/input.wav") != 0) {
        printf("[STREAM] Cannot open input.wav or setup output WAV.\r\n");
        goto failed;
    }
    phase = 2;

    uint32_t total_blocks = stream_blocks(worker.total_samples);
    uint32_t expected_epoch = h->read(h->context, h->tx, RV3_EPOCH) + rekeys;
    printf("[STREAM] File opened: %lu samples, rate=%lu, %lu blocks expected.\r\n",
           (unsigned long)worker.total_samples, (unsigned long)worker.sample_rate, (unsigned long)total_blocks);

    rv3_audio_configure_if(h->period);
    if (sgx_open() != 0) {
        printf("[STREAM] SG DMA open failed.\r\n");
        goto failed;
    }
    phase = 3;

    /* Prime TX pool from SD */
    while (worker.blocks_read < worker.pool_size && worker.blocks_read < total_blocks) {
        if (sd_stream_step_sd_reader(&worker) < 0) goto failed;
    }

    /* Prime RX DMA descriptors (up to SG_DEPTH = 4) */
    while (rx_in_flight < SG_DEPTH && (uint32_t)worker.ledger.blocks_streamed + rx_in_flight < total_blocks) {
        sg_buf_item rx_buf;
        sg_item rx_dma;
        if (sg_stream_queue_rx_dma(&worker.ledger, &rx_buf, &rx_dma) != 1) break;
        if (sgx_queue(1, &rx_dma) != 0) goto failed;
        rx_in_flight++;
    }

    /* Prime TX DMA descriptors (up to SG_DEPTH = 4) */
    while (tx_in_flight < SG_DEPTH) {
        sg_item tx_dma;
        int q = sg_stream_queue_next_tx_dma(&worker.ledger, &tx_dma);
        if (q <= 0) break;
        if (sgx_queue(0, &tx_dma) != 0) goto failed;
        tx_in_flight++;
    }

    if (sgx_start() != 0) {
        printf("[STREAM] SG DMA start failed.\r\n");
        goto failed;
    }
    phase = 4;

    uint64_t start_us = stream_micros();
    last_block_time_us = start_us;
    if (rekeys > 0) {
        if (ra_begin(&scheduler, h, 16, rekeys, start_us) != 0) {
            printf("[STREAM] ra_begin failed.\r\n");
            goto failed;
        }
    }

    printf("[STREAM] Streaming pipeline ACTIVE...\r\n");

    /* Main streaming loop until all blocks are written to SD */
    while (worker.blocks_written < total_blocks || tx_in_flight || rx_in_flight) {
        uint64_t now = stream_micros();
        if (now - start_us > UINT64_C(60000000)) {
            printf("[STREAM] Timeout waiting for stream completion.\r\n");
            goto failed;
        }

        /* 1. SD Step: Read next blocks into freed TX buffers */
        while (worker.blocks_read < total_blocks) {
            int r = sd_stream_step_sd_reader(&worker);
            if (r < 0) goto failed;
            if (r == 0) break;
        }

        /* 2. DMA Step: Reap completed descriptors */
        uint32_t tx_done_before = worker.ledger.lane[0].free_count;
        if (sgx_stream_reap(0, &worker.ledger) != 0) goto failed;
        int reaped_tx = (int)(worker.ledger.lane[0].free_count - tx_done_before);
        if (reaped_tx > 0) {
            tx_in_flight = (tx_in_flight >= (uint32_t)reaped_tx) ? (tx_in_flight - (uint32_t)reaped_tx) : 0;
        }

        uint32_t rx_streamed_before = (uint32_t)worker.ledger.blocks_streamed;
        if (sgx_stream_reap(1, &worker.ledger) != 0) goto failed;
        int reaped_rx = (int)((uint32_t)worker.ledger.blocks_streamed - rx_streamed_before);
        if (reaped_rx > 0) {
            rx_in_flight = (rx_in_flight >= (uint32_t)reaped_rx) ? (rx_in_flight - (uint32_t)reaped_rx) : 0;
            uint64_t gap = now - last_block_time_us;
            if (gap > max_block_gap_us) max_block_gap_us = gap;
            last_block_time_us = now;
        }

        /* Check hardware error flags & status */
        sgx_status(&m);
        if (m.errors) {
            printf("[STREAM] AxiDMA status error: 0x%lx\r\n", (unsigned long)m.errors);
            goto failed;
        }
        if (Xil_In32(h->rx + 0x24u)) {
            printf("[STREAM] Hardware MAC auth error detected.\r\n");
            goto failed;
        }

        /* In-flight rekey poll while DMA is active */
        if (rekeys > 0 && scheduler.running) {
            if (ra_poll(&scheduler, stream_micros(), m.busy) != 0) {
                printf("[STREAM] ra_poll failed.\r\n");
                goto failed;
            }
        }

        /* 3. DMA Step: Queue new RX BDs if ring has space */
        while (rx_in_flight < SG_DEPTH && (uint32_t)worker.ledger.blocks_streamed + rx_in_flight < total_blocks) {
            sg_buf_item rx_buf;
            sg_item rx_dma;
            if (sg_stream_queue_rx_dma(&worker.ledger, &rx_buf, &rx_dma) != 1) break;
            if (sgx_queue(1, &rx_dma) != 0) goto failed;
            rx_in_flight++;
        }

        /* 4. DMA Step: Queue new TX BDs if ring has space */
        while (tx_in_flight < SG_DEPTH) {
            sg_item tx_dma;
            int q = sg_stream_queue_next_tx_dma(&worker.ledger, &tx_dma);
            if (q < 0) goto failed;
            if (q == 0) break;
            if (sgx_queue(0, &tx_dma) != 0) goto failed;
            tx_in_flight++;
        }

        /* 5. SD Step: Write verified RX blocks to output file */
        while (worker.blocks_written < total_blocks) {
            int w = sd_stream_step_sd_writer(&worker);
            if (w < 0) goto failed;
            if (w == 0) break;
        }

        usleep(50);
    }

    uint64_t elapsed = stream_micros() - start_us;

    /* Verify in-flight rekeying */
    if (rekeys > 0) {
        if (ra_finish(&scheduler) != 0) {
            printf("[STREAM] ra_finish failed.\r\n");
            goto failed;
        }
        if (scheduler.armed != rekeys || scheduler.confirmed != rekeys ||
            scheduler.arm_inflight != rekeys || scheduler.switch_inflight != rekeys) {
            printf("[STREAM] Rekey stats mismatch: armed=%lu confirmed=%lu arm_inf=%lu sw_inf=%lu\r\n",
                   (unsigned long)scheduler.armed, (unsigned long)scheduler.confirmed,
                   (unsigned long)scheduler.arm_inflight, (unsigned long)scheduler.switch_inflight);
            goto failed;
        }
        for (unsigned i = 0; i < rekeys; i++) {
            const ra_record *r = &scheduler.records[i];
            printf("[STREAM] STREAM_V1 REKEY epoch=%lu target=%lu observed_slot=%lu arm_busy=%lu switch_busy=%lu wait_us=%lu\r\n",
                   (unsigned long)r->epoch, (unsigned long)r->target, (unsigned long)r->switch_slot,
                   (unsigned long)r->dma_at_arm, (unsigned long)r->dma_at_switch, (unsigned long)(r->switch_us - r->arm_us));
        }
    }

    uint32_t auth_ok = Xil_In32(h->rx + 0x20u), auth_err = Xil_In32(h->rx + 0x24u), last_seq = Xil_In32(h->rx + 0x28u);
    sgx_status(&m);
    uint32_t expected_frames = total_blocks * (AR_STREAM_BLOCK_SAMPLES / 32u);
    if (auth_err || auth_ok != expected_frames || last_seq != expected_frames - 1u || m.errors || m.busy ||
        worker.blocks_read != total_blocks || worker.blocks_written != total_blocks ||
        Xil_In32(h->tx + RV3_EPOCH) != expected_epoch || Xil_In32(h->rx + RV3_EPOCH) != expected_epoch ||
        (Xil_In32(h->tx + RV3_CONTROL) & 7u) != RV3_VALID ||
        (Xil_In32(h->rx + RV3_CONTROL) & 7u) != RV3_VALID) {
        printf("[STREAM] Auth failure: auth_ok=%lu, auth_err=%lu\r\n", (unsigned long)auth_ok, (unsigned long)auth_err);
        goto failed;
    }
    if (sgx_close() != 0 || sd_stream_worker_finish(&worker, published) != 0) goto failed;

    printf("[STREAM] STREAM_V1 COMPLETE samples=%lu rate=%lu blocks=%lu rekeys=%lu input_crc32=%08lx output_crc32=%08lx auth_ok=%lu auth_err=%lu last_seq=%lu elapsed_us=%lu max_gap_us=%lu file=%s\r\n",
           (unsigned long)worker.total_samples, (unsigned long)worker.sample_rate, (unsigned long)worker.blocks_written,
           (unsigned long)rekeys,
           (unsigned long)worker.reader.input_crc, (unsigned long)worker.writer.output_crc,
           (unsigned long)auth_ok, (unsigned long)auth_err, (unsigned long)last_seq,
           (unsigned long)elapsed, (unsigned long)max_block_gap_us, published);

    f_mount(NULL, "0:/", 0);
    return 0;

failed:
    sgx_status(&m);
    uint32_t failed_auth = Xil_In32(h->rx + 0x24u);
    sd_stream_worker_abort(&worker);
    if (!h->failed) rv3_hw_abort(h);
    int quiesced = sgx_close() == 0;
    int cleaned = quiesced && sd_stream_worker_finish(&worker, NULL) != 0 && !worker.writer.is_open &&
                  !worker.reader.is_open && !worker.reader.close_error && !worker.writer.close_error;
    f_mount(NULL, "0:/", 0);
    printf("[STREAM] STREAM_V1 FAIL phase=%d auth_err=%lu quiesced=%d files_closed=%d; no completed WAV published.\r\n",
           phase, (unsigned long)failed_auth, quiesced, cleaned);
    return -1;
}
#endif
