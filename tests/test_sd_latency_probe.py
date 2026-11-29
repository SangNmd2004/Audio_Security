"""Host tests for SD latency probe accounting, histogram binning, and stall tracking."""
from pathlib import Path
import shutil, subprocess, tempfile

ROOT = Path(__file__).resolve().parents[1]

HARNESS = r'''
#include "sd_latency_probe.h"
#include <stdio.h>
#include <assert.h>
#include <string.h>

static void test_basic_accounting(void) {
    sd_probe_stats s;
    sd_probe_init(&s);
    assert(s.total_ops == 0);
    assert(s.min_us == UINT64_MAX);
    assert(s.max_us == 0);
    assert(s.errors == 0);

    /* Record 4 operations: 2ms, 10ms, 90ms (stall), 100ms (stall) */
    sd_probe_record(&s, 2048, 2000, 0);   /* 2ms - bin 0 */
    sd_probe_record(&s, 2048, 10000, 0);  /* 10ms - bin 1 */
    sd_probe_record(&s, 2048, 90000, 0);  /* 90ms - bin 5 (stall) */
    sd_probe_record(&s, 2048, 100000, 0); /* 100ms - bin 5 (stall streak 2) */

    assert(s.total_ops == 4);
    assert(s.total_bytes == 8192);
    assert(s.min_us == 2000);
    assert(s.max_us == 100000);
    assert(s.total_us == 202000);
    assert(s.stalls_over_budget == 2);
    assert(s.max_consecutive_stalls == 2);
    assert(s.bins[0] == 1);
    assert(s.bins[1] == 1);
    assert(s.bins[5] == 2);

    /* Reset stall streak with a fast op */
    sd_probe_record(&s, 2048, 1000, 0);
    assert(s.max_consecutive_stalls == 2);
    assert(s.current_consecutive_stalls == 0);
}

static void test_histogram_bins(void) {
    sd_probe_stats s;
    sd_probe_init(&s);

    sd_probe_record(&s, 100, 4999, 0);    /* Bin 0: < 5ms */
    sd_probe_record(&s, 100, 5000, 0);    /* Bin 1: 5-15ms */
    sd_probe_record(&s, 100, 15000, 0);   /* Bin 2: 15-30ms */
    sd_probe_record(&s, 100, 30000, 0);   /* Bin 3: 30-60ms */
    sd_probe_record(&s, 100, 60000, 0);   /* Bin 4: 60-85.333ms */
    sd_probe_record(&s, 100, 85334, 0);   /* Bin 5: 85.333-150ms (stall) */
    sd_probe_record(&s, 100, 150000, 0);  /* Bin 6: 150-250ms (stall) */
    sd_probe_record(&s, 100, 300000, 0);  /* Bin 7: > 250ms (stall) */

    for (int i = 0; i < SD_PROBE_NUM_BINS; i++) {
        assert(s.bins[i] == 1);
    }
    assert(s.stalls_over_budget == 3);
}

static void test_error_latching(void) {
    sd_probe_stats s;
    sd_probe_init(&s);

    sd_probe_record(&s, 4096, 5000, 0);
    sd_probe_record(&s, 4096, 5000, -1); /* error */
    sd_probe_record(&s, 2000, 5000, 1);  /* short I/O */

    assert(s.total_ops == 3);
    assert(s.errors == 2);
}

static void test_calc_report(void) {
    sd_probe_report r;
    memset(&r, 0, sizeof(r));
    sd_probe_init(&r.read_stats);
    sd_probe_init(&r.write_stats);
    sd_probe_init(&r.sync_stats);

    /* Case 1: no ops -> stall 0 -> N=6 */
    sd_probe_calc_report(&r);
    assert(r.max_stall_us == 0);
    assert(r.recommended_pool_n == 6);

    /* Case 2: 50ms stall -> N = 6 + ceil(50000/85333) = 6 + 1 = 7 */
    sd_probe_record(&r.read_stats, 8192, 50000, 0);
    sd_probe_calc_report(&r);
    assert(r.max_stall_us == 50000);
    assert(r.recommended_pool_n == 7);

    /* Case 3: 200ms write stall -> N = 6 + ceil(200000/85333) = 6 + 3 = 9 */
    sd_probe_record(&r.write_stats, 8192, 200000, 0);
    sd_probe_calc_report(&r);
    assert(r.max_stall_us == 200000);
    assert(r.recommended_pool_n == 9);

    /* Case 4: 350ms sync stall -> N = 6 + ceil(350000/85333) = 6 + 5 = 11 */
    sd_probe_record(&r.sync_stats, 0, 350000, 0);
    sd_probe_calc_report(&r);
    assert(r.max_stall_us == 350000);
    assert(r.recommended_pool_n == 11);
}

int main(void) {
    test_basic_accounting();
    test_histogram_bins();
    test_error_latching();
    test_calc_report();
    printf("SD_LATENCY_PROBE_HOST_PASS\n");
    return 0;
}
'''

def test_probe():
    assert (ROOT / 'firmware/src/sd_latency_probe.c').exists(), 'sd_latency_probe.c missing'
    assert (ROOT / 'firmware/include/sd_latency_probe.h').exists(), 'sd_latency_probe.h missing'
    out = ROOT / 'build/security/sd_latency_probe_tests'
    out.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=out) as folder:
        p = Path(folder)
        (p / 'harness.c').write_text(HARNESS)
        exe = p / 'test_probe.exe'
        subprocess.run([
            shutil.which('gcc'), '-O2', '-Wall', '-Wextra', '-Werror',
            '-I' + str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),
            str(ROOT / 'firmware/src/sd_latency_probe.c'),
            str(p / 'harness.c'),
            '-o', str(exe)
        ], check=True)
        res = subprocess.run([str(exe)], check=True, capture_output=True, text=True)
        assert 'SD_LATENCY_PROBE_HOST_PASS' in res.stdout

if __name__ == '__main__':
    test_probe()
    print('PASS: test_sd_latency_probe')
