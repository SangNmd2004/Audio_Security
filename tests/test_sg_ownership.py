"""Compile/run the actual ownership ledger; no FPGA or vendor driver required."""
from pathlib import Path
import json, shutil, subprocess, tempfile

ROOT = Path(__file__).resolve().parents[1]

HARNESS = r'''
#include "sg_ownership.h"
#include <assert.h>
#include <string.h>
#include <stdio.h>

static void test_finite_transfer(unsigned blocks) {
    sg_ledger x;
    assert(!sg_init(&x, blocks * SG_WORDS));
    for (unsigned round = 0; !sg_done(&x); round++) {
        for (unsigned ch = 0; ch < 2; ch++) {
            sg_item p;
            while (sg_reserve(&x, ch, &p) == 1) {
                assert(p.id == x.lane[ch].submitted);
                assert(p.address == (ch ? 0x02800000u : 0x02000000u) + p.id * SG_BYTES);
                assert(p.slot == p.id % SG_DEPTH && p.bytes == SG_BYTES);
                assert(sg_commit(&x, ch, p.id) == 0);
            }
            unsigned pending = x.lane[ch].submitted - x.lane[ch].completed;
            unsigned n = (round + ch) % 4 + 1;
            if (n > pending) n = pending;
            for (unsigned j = 0; j < n; j++) {
                assert(!sg_complete(&x, ch, x.lane[ch].completed, SG_BYTES));
            }
        }
    }
    assert(sg_done(&x));
    assert(!x.failed);
}

static void test_finite_misuse(void) {
    sg_ledger x;
    sg_item p;
    assert(sg_init(&x, 0) < 0);
    assert(sg_init(&x, SG_WORDS - 1) < 0);
    assert(sg_init(&x, 2097152u + SG_WORDS) < 0);
    assert(!sg_init(&x, 8 * SG_WORDS));
    assert(sg_reserve(&x, 0, &p) == 1);
    assert(sg_reserve(&x, 0, &p) < 0);
    assert(x.failed);

    assert(!sg_init(&x, 8 * SG_WORDS));
    assert(sg_commit(&x, 0, 0) < 0);
    assert(!sg_init(&x, 8 * SG_WORDS));
    assert(sg_complete(&x, 0, 0, SG_BYTES) < 0);
    assert(!sg_init(&x, 8 * SG_WORDS));
    assert(sg_reserve(&x, 0, &p) == 1);
    assert(!sg_commit(&x, 0, 0));
    assert(sg_complete(&x, 0, 1, SG_BYTES) < 0);
    assert(!sg_done(&x));

    assert(!sg_init(&x, SG_WORDS));
    assert(sg_reserve(&x, 1, &p) == 1);
    assert(!sg_commit(&x, 1, 0));
    assert(sg_complete(&x, 1, 0, SG_BYTES - 4) < 0);

    assert(!sg_init(&x, SG_WORDS));
    assert(sg_reserve(&x, 2, &p) < 0);
    assert(!sg_init(&x, SG_WORDS));
    assert(sg_reserve(&x, 0, &p) == 1);
    assert(!sg_commit(&x, 0, 0));
    assert(!sg_complete(&x, 0, 0, SG_BYTES));
    assert(sg_complete(&x, 0, 0, SG_BYTES) < 0);
}

static void test_stream_pool_lifecycle(void) {
    sg_stream_ledger l;
    assert(sg_stream_init(&l, 0x02000000u, 8, 0x02800000u, 8) == 0);
    assert(sg_stream_free_count(&l, 0) == 8);
    assert(sg_stream_free_count(&l, 1) == 8);

    /* Stream 64 blocks through the pool */
    for (uint64_t b = 0; b < 64; b++) {
        sg_buf_item tx_buf, rx_buf;
        sg_item tx_dma, rx_dma;

        /* SD Reader acquires TX buffer and reads */
        assert(sg_stream_acquire_tx_for_read(&l, &tx_buf) == 1);
        assert(tx_buf.address == 0x02000000u + (tx_buf.buf_idx * SG_BYTES));
        assert(sg_stream_commit_tx_read(&l, tx_buf.buf_idx) == 0);

        /* Queue RX into DMA first (invariant) */
        assert(sg_stream_queue_rx_dma(&l, &rx_buf, &rx_dma) == 1);
        assert(rx_dma.address == 0x02800000u + (rx_buf.buf_idx * SG_BYTES));

        /* Queue TX into DMA */
        assert(sg_stream_queue_tx_dma(&l, tx_buf.buf_idx, &tx_dma) == 1);
        assert(tx_dma.address == tx_buf.address);

        /* Complete TX DMA -> returns buffer immediately to FREE */
        assert(sg_stream_complete_tx_dma(&l, tx_buf.buf_idx) == 0);

        /* Complete RX DMA -> moves to VERIFIED, NOT free yet! */
        assert(sg_stream_complete_rx_dma(&l, rx_buf.buf_idx, SG_BYTES) == 0);

        /* SD Writer acquires verified RX buffer, writes, and frees */
        sg_buf_item wr_buf;
        assert(sg_stream_acquire_rx_for_write(&l, &wr_buf) == 1);
        assert(wr_buf.buf_idx == rx_buf.buf_idx);
        assert(sg_stream_complete_rx_write(&l, wr_buf.buf_idx) == 0);
    }

    assert(l.blocks_streamed == 64);
    assert(sg_stream_free_count(&l, 0) == 8);
    assert(sg_stream_free_count(&l, 1) == 8);
    assert(!l.failed);
}

static void test_stream_backpressure(void) {
    sg_stream_ledger l;
    /* Pool size 6 for RX */
    assert(sg_stream_init(&l, 0x02000000u, 8, 0x02800000u, 6) == 0);

    /* Queue 5 RX buffers into DMA and complete them, but SD writer doesn't write (stall) */
    sg_buf_item rx_bufs[5];
    sg_item rx_dma;
    for (int i = 0; i < 5; i++) {
        assert(sg_stream_queue_rx_dma(&l, &rx_bufs[i], &rx_dma) == 1);
        assert(sg_stream_complete_rx_dma(&l, rx_bufs[i].buf_idx, SG_BYTES) == 0);
    }

    /* Only 1 RX buffer left (< 2 threshold) -> backpressure MUST trigger */
    assert(sg_stream_free_count(&l, 1) == 1);
    assert(sg_stream_backpressure_active(&l) == 1);

    /* Attempting to queue TX DMA must be refused due to backpressure */
    sg_buf_item tx_buf;
    sg_item tx_dma;
    assert(sg_stream_acquire_tx_for_read(&l, &tx_buf) == 1);
    assert(sg_stream_commit_tx_read(&l, tx_buf.buf_idx) == 0);
    assert(sg_stream_queue_tx_dma(&l, tx_buf.buf_idx, &tx_dma) == 0); /* 0 = backpressured */

    /* SD writer finishes 2 buffers -> frees them */
    sg_buf_item wr;
    assert(sg_stream_acquire_rx_for_write(&l, &wr) == 1);
    assert(sg_stream_complete_rx_write(&l, wr.buf_idx) == 0);
    assert(sg_stream_acquire_rx_for_write(&l, &wr) == 1);
    assert(sg_stream_complete_rx_write(&l, wr.buf_idx) == 0);

    /* Backpressure lifted (free >= 2) */
    assert(sg_stream_free_count(&l, 1) >= 2);
    assert(sg_stream_backpressure_active(&l) == 0);

    /* Now TX queue succeeds */
    assert(sg_stream_queue_tx_dma(&l, tx_buf.buf_idx, &tx_dma) == 1);
    assert(sg_stream_complete_tx_dma(&l, tx_buf.buf_idx) == 0);
}

int main(void) {
    test_finite_transfer(1);
    test_finite_transfer(4);
    test_finite_transfer(305);
    test_finite_transfer(512);
    test_finite_misuse();
    test_stream_pool_lifecycle();
    test_stream_backpressure();
    printf("SG_OWNERSHIP_ALL_PASS\n");
    return 0;
}
'''

def main():
    out = ROOT / 'build/security/sg_ownership_tests'
    out.mkdir(parents=True, exist_ok=True)
    gcc = shutil.which('gcc') or 'C:/msys64/mingw64/bin/gcc.exe'
    with tempfile.TemporaryDirectory() as d:
        c = Path(d) / 'test.c'
        exe = Path(d) / 'test.exe'
        c.write_text(HARNESS)
        subprocess.run([
            gcc, '-std=c99', '-Wall', '-Wextra', '-Werror',
            '-I' + str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),
            str(c),
            str(ROOT / 'firmware/src/sg_ownership.c'),
            '-o', str(exe)
        ], check=True)
        res = subprocess.run([str(exe)], check=True, capture_output=True, text=True)
        assert 'SG_OWNERSHIP_ALL_PASS' in res.stdout
    (out / 'result.json').write_text(json.dumps(dict(
        status='HOST_PASS', board=False,
        wrap_blocks=[1, 4, 305, 512],
        streaming_pool_tests=True,
        backpressure_tests=True
    ), indent=2))
    print('PASS: SG ownership: finite wrap, streaming multi-buffer pool, backpressure, fail-closed')

if __name__ == '__main__':
    main()
