#include "sd_latency_probe.h"
#include <string.h>

void sd_probe_init(sd_probe_stats *s) {
    if (!s) return;
    memset(s, 0, sizeof(*s));
    s->min_us = UINT64_MAX;
}

int sd_probe_bin_index(uint64_t elapsed_us) {
    if (elapsed_us < 5000u) return 0;
    if (elapsed_us < 15000u) return 1;
    if (elapsed_us < 30000u) return 2;
    if (elapsed_us < 60000u) return 3;
    if (elapsed_us <= SD_PROBE_BUDGET_US) return 4;
    if (elapsed_us < 150000u) return 5;
    if (elapsed_us < 250000u) return 6;
    return 7;
}

const char *sd_probe_bin_label(int bin_idx) {
    switch (bin_idx) {
        case 0: return "<5ms";
        case 1: return "5-15ms";
        case 2: return "15-30ms";
        case 3: return "30-60ms";
        case 4: return "60-85ms";
        case 5: return "85-150ms";
        case 6: return "150-250ms";
        case 7: return ">=250ms";
        default: return "unknown";
    }
}

void sd_probe_record(sd_probe_stats *s, uint32_t bytes, uint64_t elapsed_us, int err) {
    if (!s) return;
    s->total_ops++;
    s->total_bytes += bytes;
    s->total_us += elapsed_us;
    if (elapsed_us < s->min_us) s->min_us = elapsed_us;
    if (elapsed_us > s->max_us) s->max_us = elapsed_us;
    if (err) s->errors++;

    int bin = sd_probe_bin_index(elapsed_us);
    if (bin >= 0 && bin < SD_PROBE_NUM_BINS) {
        s->bins[bin]++;
    }

    if (elapsed_us > SD_PROBE_BUDGET_US) {
        s->stalls_over_budget++;
        s->current_consecutive_stalls++;
        if (s->current_consecutive_stalls > s->max_consecutive_stalls) {
            s->max_consecutive_stalls = s->current_consecutive_stalls;
        }
    } else {
        s->current_consecutive_stalls = 0;
    }
}

void sd_probe_calc_report(sd_probe_report *r) {
    if (!r) return;
    uint64_t m = (r->read_stats.total_ops > 0) ? r->read_stats.max_us : 0;
    if (r->write_stats.total_ops > 0 && r->write_stats.max_us > m) m = r->write_stats.max_us;
    if (r->sync_stats.total_ops > 0 && r->sync_stats.max_us > m) m = r->sync_stats.max_us;
    r->max_stall_us = m;
    uint64_t extra = 0;
    if (m > 0) {
        extra = (m + SD_PROBE_BUDGET_US - 1u) / SD_PROBE_BUDGET_US;
    }
    r->recommended_pool_n = 6u + (uint32_t)extra;
}

#if defined(__arm__) || defined(__aarch64__)
#include "ff.h"
#include "xtime_l.h"
#include <stdio.h>

static unsigned long elapsed_us(XTime t0, XTime t1) {
    return (unsigned long)((t1 - t0) * UINT64_C(1000000) / COUNTS_PER_SECOND);
}

int sd_probe_run_board(uint32_t num_blocks, sd_probe_report *report) {
    if (!report || num_blocks == 0) return -1;
    memset(report, 0, sizeof(*report));
    sd_probe_init(&report->read_stats);
    sd_probe_init(&report->write_stats);
    sd_probe_init(&report->sync_stats);

    static FATFS fs;
    static uint8_t buf[8192] __attribute__((aligned(32)));
    FRESULT fr = f_mount(&fs, "0:/", 1);
    if (fr != FR_OK && fr != FR_EXIST) {
        printf("[SD_PROBE] Mount failed: %d\r\n", (int)fr);
        return -1;
    }

    for (unsigned i = 0; i < sizeof(buf); i++) buf[i] = (uint8_t)(i & 0xFF);

    FIL f_out;
    const char *path_w = "0:/PROBE_W.TMP";
    fr = f_open(&f_out, path_w, FA_CREATE_ALWAYS | FA_WRITE);
    if (fr != FR_OK) {
        printf("[SD_PROBE] Open %s failed: %d\r\n", path_w, (int)fr);
        return -2;
    }

    printf("[SD_PROBE] Starting WRITE benchmark (%lu blocks of 8192 bytes)...\r\n", (unsigned long)num_blocks);
    for (uint32_t i = 0; i < num_blocks; i++) {
        XTime t0, t1;
        UINT bw = 0;
        XTime_GetTime(&t0);
        fr = f_write(&f_out, buf, sizeof(buf), &bw);
        XTime_GetTime(&t1);
        int err = (fr != FR_OK || bw != sizeof(buf)) ? 1 : 0;
        sd_probe_record(&report->write_stats, bw, elapsed_us(t0, t1), err);
        if (err) break;

        if ((i & 15u) == 15u || i == num_blocks - 1) {
            XTime s0, s1;
            XTime_GetTime(&s0);
            fr = f_sync(&f_out);
            XTime_GetTime(&s1);
            sd_probe_record(&report->sync_stats, 0, elapsed_us(s0, s1), (fr != FR_OK) ? 1 : 0);
        }
    }
    f_close(&f_out);

    FIL f_in;
    fr = f_open(&f_in, path_w, FA_READ);
    if (fr != FR_OK) {
        printf("[SD_PROBE] Open for read failed: %d\r\n", (int)fr);
        f_unlink(path_w);
        return -3;
    }

    printf("[SD_PROBE] Starting READ benchmark (%lu blocks of 8192 bytes)...\r\n", (unsigned long)num_blocks);
    for (uint32_t i = 0; i < num_blocks; i++) {
        XTime t0, t1;
        UINT br = 0;
        XTime_GetTime(&t0);
        fr = f_read(&f_in, buf, sizeof(buf), &br);
        XTime_GetTime(&t1);
        int err = (fr != FR_OK || br != sizeof(buf)) ? 1 : 0;
        sd_probe_record(&report->read_stats, br, elapsed_us(t0, t1), err);
        if (err) break;
        if (f_eof(&f_in)) {
            f_lseek(&f_in, 0);
        }
    }
    f_close(&f_in);
    f_unlink(path_w);

    sd_probe_calc_report(report);
    sd_probe_print_report(report);
    return (report->read_stats.errors == 0 && report->write_stats.errors == 0) ? 0 : -4;
}

void sd_probe_print_report(const sd_probe_report *r) {
    if (!r) return;
    const sd_probe_stats *rd = &r->read_stats;
    const sd_probe_stats *wr = &r->write_stats;
    const sd_probe_stats *sy = &r->sync_stats;

    uint64_t rd_avg = rd->total_ops ? (rd->total_us / rd->total_ops) : 0;
    uint64_t wr_avg = wr->total_ops ? (wr->total_us / wr->total_ops) : 0;
    uint64_t sy_avg = sy->total_ops ? (sy->total_us / sy->total_ops) : 0;

    printf("\r\n--- SD LATENCY PROBE REPORT ---\r\n");
    printf("[SD_PROBE] READ:  ops=%lu bytes=%lu min_us=%lu max_us=%lu avg_us=%lu stalls=%lu max_streak=%lu err=%lu\r\n",
           (unsigned long)rd->total_ops, (unsigned long)rd->total_bytes, (unsigned long)rd->min_us,
           (unsigned long)rd->max_us, (unsigned long)rd_avg, (unsigned long)rd->stalls_over_budget,
           (unsigned long)rd->max_consecutive_stalls, (unsigned long)rd->errors);
    printf("[SD_PROBE] WRITE: ops=%lu bytes=%lu min_us=%lu max_us=%lu avg_us=%lu stalls=%lu max_streak=%lu err=%lu\r\n",
           (unsigned long)wr->total_ops, (unsigned long)wr->total_bytes, (unsigned long)wr->min_us,
           (unsigned long)wr->max_us, (unsigned long)wr_avg, (unsigned long)wr->stalls_over_budget,
           (unsigned long)wr->max_consecutive_stalls, (unsigned long)wr->errors);
    printf("[SD_PROBE] SYNC:  ops=%lu min_us=%lu max_us=%lu avg_us=%lu stalls=%lu max_streak=%lu err=%lu\r\n",
           (unsigned long)sy->total_ops, (unsigned long)sy->min_us, (unsigned long)sy->max_us,
           (unsigned long)sy_avg, (unsigned long)sy->stalls_over_budget,
           (unsigned long)sy->max_consecutive_stalls, (unsigned long)sy->errors);

    printf("[SD_PROBE] HISTOGRAM READ: ");
    for (int i = 0; i < SD_PROBE_NUM_BINS; i++) {
        printf("%s:%lu ", sd_probe_bin_label(i), (unsigned long)rd->bins[i]);
    }
    printf("\r\n");

    printf("[SD_PROBE] HISTOGRAM WRITE: ");
    for (int i = 0; i < SD_PROBE_NUM_BINS; i++) {
        printf("%s:%lu ", sd_probe_bin_label(i), (unsigned long)wr->bins[i]);
    }
    printf("\r\n");

    printf("[SD_PROBE] MAX_STALL_US=%lu RECOMMENDED_N=%lu\r\n",
           (unsigned long)r->max_stall_us, (unsigned long)r->recommended_pool_n);
    if (rd->errors == 0 && wr->errors == 0 && sy->errors == 0) {
        printf("[SD_PROBE] RESULT=PASS\r\n");
    } else {
        printf("[SD_PROBE] RESULT=FAIL\r\n");
    }
    printf("-------------------------------\r\n");
}
#endif
