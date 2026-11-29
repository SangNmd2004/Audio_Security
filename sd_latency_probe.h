#ifndef SD_LATENCY_PROBE_H
#define SD_LATENCY_PROBE_H

#include <stdint.h>
#include <stddef.h>

#define SD_PROBE_BUDGET_US 85333u
#define SD_PROBE_NUM_BINS 8

typedef struct {
    uint64_t total_ops;
    uint64_t total_bytes;
    uint64_t total_us;
    uint64_t min_us;
    uint64_t max_us;
    uint32_t stalls_over_budget;
    uint32_t current_consecutive_stalls;
    uint32_t max_consecutive_stalls;
    uint32_t errors;
    uint32_t bins[SD_PROBE_NUM_BINS];
} sd_probe_stats;

typedef struct {
    sd_probe_stats read_stats;
    sd_probe_stats write_stats;
    sd_probe_stats sync_stats;
    uint64_t max_stall_us;
    uint32_t recommended_pool_n;
} sd_probe_report;

void sd_probe_init(sd_probe_stats *s);
void sd_probe_record(sd_probe_stats *s, uint32_t bytes, uint64_t elapsed_us, int err);
int sd_probe_bin_index(uint64_t elapsed_us);
const char *sd_probe_bin_label(int bin_idx);
void sd_probe_calc_report(sd_probe_report *r);

#if defined(__arm__) || defined(__aarch64__)
int sd_probe_run_board(uint32_t num_blocks, sd_probe_report *report);
void sd_probe_print_report(const sd_probe_report *report);
#endif

#endif /* SD_LATENCY_PROBE_H */
