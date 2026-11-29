"""Host test for SD streaming worker orchestration, queues, and backpressure handling."""
from pathlib import Path
import json, shutil, subprocess, tempfile, wave, struct

ROOT = Path(__file__).resolve().parents[1]

HARNESS = r'''
#define main legacy_mock_main
#include "tests/sd_file_mock.c"
#undef main
#include "sd_stream_worker.h"
#include <stdio.h>
#include <assert.h>
#include <string.h>

int audio_sd_loopback(const audio_sd_backend *b, int rekey) { (void)b; (void)rekey; return -1; }

static uint32_t fake_ddr[2][8][AR_STREAM_BLOCK_SAMPLES];

int main(int argc, char **argv) {
    uint32_t expected = argc > 1 ? (uint32_t)atoi(argv[1]) : 8256;
    sd_stream_worker worker;
    assert(sd_stream_worker_init(&worker, 8, (uintptr_t)fake_ddr[0], (uintptr_t)fake_ddr[1]) == 0);
    assert(worker.pool_size == 8);
    assert(worker.is_running == 0);
    assert(worker.abort_flag == 0);

    /* Test initialization failure on invalid pool size */
    sd_stream_worker bad_worker;
    assert(sd_stream_worker_init(&bad_worker, 2, 0, 0) != 0);
    assert(sd_stream_worker_init(&bad_worker, 64, 0, 0) != 0);

    assert(sd_stream_worker_open(&worker, "0:/input.wav") == 0);
    assert(worker.is_running == 1);
    assert(worker.total_samples == expected);

    uint32_t delay_ring[AUDIO_SD_DELAY_SAMPLES] = {0};
    unsigned ring_idx = 0;

    /* Loop until all blocks are written */
    uint32_t blocks = (expected + 64u + 4095u) / 4096u;
    while (worker.blocks_written < blocks) {
        /* 1. SD Reader step */
        assert(sd_stream_step_sd_reader(&worker) == 1);

        /* 2. DMA Scheduler step */
        sg_buf_item rx_buf;
        sg_item tx_dma, rx_dma;
        if (sg_stream_queue_rx_dma(&worker.ledger, &rx_buf, &rx_dma) == 1) {
            /* Find a prepared TX buffer */
            for (uint32_t i = 0; i < worker.pool_size; i++) {
                if (worker.ledger.lane[0].state[i] == SG_BUF_TX_READY) {
                    if (sg_stream_queue_tx_dma(&worker.ledger, i, &tx_dma) == 1) {
                        /* Simulate DMA transfer through FIR delay */
                        const uint32_t *tx_ptr = (const uint32_t*)(uintptr_t)tx_dma.address;
                        uint32_t *rx_ptr = (uint32_t*)(uintptr_t)rx_dma.address;
                        for (unsigned k = 0; k < AR_STREAM_BLOCK_SAMPLES; k++) {
                            rx_ptr[k] = delay_ring[ring_idx];
                            delay_ring[ring_idx] = (uint32_t)((int32_t)tx_ptr[k] / 2);
                            ring_idx = (ring_idx + 1u) % AUDIO_SD_DELAY_SAMPLES;
                        }
                        /* DMA complete */
                        assert(sg_stream_complete_tx_dma(&worker.ledger, tx_dma.id) == 0);
                        assert(sg_stream_complete_rx_dma(&worker.ledger, rx_dma.id, SG_BYTES) == 0);
                        break;
                    }
                }
            }
        }

        /* 3. SD Writer step */
        sd_stream_step_sd_writer(&worker);
    }

    assert(worker.blocks_read == blocks);
    assert(sd_stream_step_sd_reader(&worker) == 0);
    char published[24] = {0};
    assert(sd_stream_worker_finish(&worker, published) == 0);
    assert(strcmp(published, "0:/AR0002.WAV") == 0);

    printf("SD_STREAM_WORKER_HOST_PASS\n");
    return 0;
}
'''

def test_worker():
    assert (ROOT / 'firmware/include/sd_stream_worker.h').exists(), 'sd_stream_worker.h missing'
    assert (ROOT / 'firmware/src/sd_stream_worker.c').exists(), 'sd_stream_worker.c missing'
    out = ROOT / 'build/security/sd_stream_worker_tests'
    out.mkdir(parents=True, exist_ok=True)
    stream_samples = ([100, -200, 300, -400] * 2064)  # 8256 samples
    payload = struct.pack(f'<{len(stream_samples)}h', *stream_samples)

    with tempfile.TemporaryDirectory(dir=out) as folder:
        p = Path(folder)
        (p / 'harness.c').write_text(HARNESS)
        exe = p / 'test_worker.exe'
        subprocess.run([
            shutil.which('gcc'), '-O2', '-Wall', '-Wextra', '-Werror',
            '-I' + str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),
            '-I' + str(ROOT / 'tests/sd_stubs'),
            str(ROOT / 'firmware/src/sd_stream_worker.c'),
            str(ROOT / 'firmware/src/sg_ownership.c'),
            str(ROOT / 'firmware/src/audio_ram_file.c'),
            str(p / 'harness.c'),
            '-o', str(exe)
        ], check=True)
        lengths = [1, 8256] + [4096 * k + d for k in (1, 2, 8)
                               for d in (-65, -64, -29, -28, -27, -1, 0, 1, 27, 28, 29)]
        for count in lengths:
            case = p / str(count)
            case.mkdir()
            (case / 'AR0001.WAV').write_bytes(b'preserve')
            payload = struct.pack(f'<{count}h', *([100, -200, 300, -400] * ((count + 3)//4))[:count])
            with wave.open(str(case / 'input.wav'), 'wb') as w:
                w.setnchannels(1); w.setsampwidth(2); w.setframerate(48000); w.writeframes(payload)
            res = subprocess.run([str(exe), str(count)], cwd=case, capture_output=True, text=True, timeout=10)
            assert res.returncode == 0, (count, res.stderr)
            with wave.open(str(case / 'AR0002.WAV'), 'rb') as w:
                assert w.getnframes() == count
                assert w.readframes(count) == payload, count

    print('PASS: streaming worker C lifecycle and 35 EOF/tail cases, exact PCM accounting')

if __name__ == '__main__':
    test_worker()
