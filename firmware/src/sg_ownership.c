#include "sg_ownership.h"
#include <string.h>

/* --- Finite RAM Replay Ledger (Original V3 SG) --- */
enum { FINITE_FREE, FINITE_PREPARED, FINITE_HARDWARE };
static int bad_finite(sg_ledger *s) { if (s) s->failed = 1; return -1; }

int sg_init(sg_ledger *s, uint32_t words) {
    if (!s) return -1;
    memset(s, 0, sizeof(*s));
    if (!words || words > 2097152u || words % SG_WORDS) return bad_finite(s);
    s->blocks = words / SG_WORDS;
    return 0;
}

int sg_reserve(sg_ledger *s, unsigned ch, sg_item *p) {
    if (!s || !p || s->failed || ch > 1 || !s->blocks) return bad_finite(s);
    sg_lane *l = &s->lane[ch];
    uint32_t id = l->submitted, slot = id % SG_DEPTH;
    if (id == s->blocks || id - l->completed == SG_DEPTH) return 0;
    if (l->state[slot] != FINITE_FREE) return bad_finite(s);
    l->state[slot] = FINITE_PREPARED;
    *p = (sg_item){ id, (ch ? 0x02800000u : 0x02000000u) + id * SG_BYTES, slot, SG_BYTES };
    return 1;
}

int sg_commit(sg_ledger *s, unsigned ch, uint32_t id) {
    if (!s || s->failed || ch > 1) return bad_finite(s);
    sg_lane *l = &s->lane[ch];
    uint32_t slot = id % SG_DEPTH;
    if (id != l->submitted || id >= s->blocks || l->state[slot] != FINITE_PREPARED) return bad_finite(s);
    l->state[slot] = FINITE_HARDWARE;
    l->submitted++;
    return 0;
}

int sg_complete(sg_ledger *s, unsigned ch, uint32_t id, uint32_t actual) {
    if (!s || s->failed || ch > 1) return bad_finite(s);
    sg_lane *l = &s->lane[ch];
    uint32_t slot = id % SG_DEPTH;
    if (id != l->completed || id >= l->submitted || l->state[slot] != FINITE_HARDWARE || actual != SG_BYTES) {
        return bad_finite(s);
    }
    l->state[slot] = FINITE_FREE;
    l->completed++;
    return 0;
}

int sg_done(const sg_ledger *s) {
    return s && !s->failed && s->blocks && s->lane[0].completed == s->blocks && s->lane[1].completed == s->blocks;
}

/* --- Streaming Multi-Buffer Pool Ledger (TASK-015) --- */
static int bad_stream(sg_stream_ledger *l) { if (l) l->failed = 1; return -1; }

int sg_stream_init(sg_stream_ledger *l, uintptr_t tx_base, uint32_t tx_pool_size,
                   uintptr_t rx_base, uint32_t rx_pool_size) {
    if (!l) return -1;
    memset(l, 0, sizeof(*l));
    if (tx_pool_size < SG_DEPTH || tx_pool_size > SG_MAX_POOL) return bad_stream(l);
    if (rx_pool_size < SG_DEPTH || rx_pool_size > SG_MAX_POOL) return bad_stream(l);

    l->lane[0].pool_size = tx_pool_size;
    l->lane[0].base_address = tx_base;
    l->lane[0].free_count = tx_pool_size;

    l->lane[1].pool_size = rx_pool_size;
    l->lane[1].base_address = rx_base;
    l->lane[1].free_count = rx_pool_size;
    return 0;
}

uint32_t sg_stream_free_count(const sg_stream_ledger *l, unsigned ch) {
    if (!l || ch > 1) return 0;
    return l->lane[ch].free_count;
}

int sg_stream_backpressure_active(const sg_stream_ledger *l) {
    if (!l || l->failed) return 1;
    return l->lane[1].free_count < SG_BACKPRESSURE_THRESHOLD ? 1 : 0;
}

int sg_stream_acquire_tx_for_read(sg_stream_ledger *l, sg_buf_item *item) {
    if (!l || !item || l->failed) return bad_stream(l);
    sg_pool_lane *lane = &l->lane[0];
    for (uint32_t i = 0; i < lane->pool_size; i++) {
        if (lane->state[i] == SG_BUF_FREE) {
            lane->state[i] = SG_BUF_SD_READING;
            lane->free_count--;
            *item = (sg_buf_item){ i, lane->base_address + i * SG_BYTES, l->blocks_streamed, SG_BYTES };
            return 1;
        }
    }
    return 0;
}

int sg_stream_commit_tx_read(sg_stream_ledger *l, uint32_t buf_idx) {
    if (!l || l->failed || buf_idx >= l->lane[0].pool_size) return bad_stream(l);
    if (l->lane[0].state[buf_idx] != SG_BUF_SD_READING) return bad_stream(l);
    l->lane[0].state[buf_idx] = SG_BUF_TX_READY;
    l->tx_ready_queue[l->tx_ready_tail] = (uint8_t)buf_idx;
    l->tx_ready_tail = (l->tx_ready_tail + 1u) % l->lane[0].pool_size;
    l->tx_ready_count++;
    return 0;
}

int sg_stream_queue_tx_dma(sg_stream_ledger *l, uint32_t buf_idx, sg_item *dma_item) {
    if (!l || !dma_item || l->failed || buf_idx >= l->lane[0].pool_size) return bad_stream(l);
    if (sg_stream_backpressure_active(l)) return 0; /* backpressured by RX pool */
    if (l->lane[0].state[buf_idx] != SG_BUF_TX_READY) return bad_stream(l);
    l->lane[0].state[buf_idx] = SG_BUF_DMA_ACTIVE;
    *dma_item = (sg_item){ buf_idx, l->lane[0].base_address + buf_idx * SG_BYTES, buf_idx % SG_DEPTH, SG_BYTES };
    return 1;
}

int sg_stream_queue_next_tx_dma(sg_stream_ledger *l, sg_item *dma_item) {
    if (!l || !dma_item || l->failed) return bad_stream(l);
    if (sg_stream_backpressure_active(l) || l->tx_ready_count == 0) return 0;
    uint32_t buf_idx = l->tx_ready_queue[l->tx_ready_head];
    l->tx_ready_head = (l->tx_ready_head + 1u) % l->lane[0].pool_size;
    l->tx_ready_count--;
    return sg_stream_queue_tx_dma(l, buf_idx, dma_item);
}

int sg_stream_complete_tx_dma(sg_stream_ledger *l, uint32_t buf_idx) {
    if (!l || l->failed || buf_idx >= l->lane[0].pool_size) return bad_stream(l);
    if (l->lane[0].state[buf_idx] != SG_BUF_DMA_ACTIVE) return bad_stream(l);
    l->lane[0].state[buf_idx] = SG_BUF_FREE;
    l->lane[0].free_count++;
    l->lane[0].generation[buf_idx]++;
    return 0;
}

int sg_stream_queue_rx_dma(sg_stream_ledger *l, sg_buf_item *rx_buf, sg_item *dma_item) {
    if (!l || !rx_buf || !dma_item || l->failed) return bad_stream(l);
    sg_pool_lane *lane = &l->lane[1];
    for (uint32_t i = 0; i < lane->pool_size; i++) {
        if (lane->state[i] == SG_BUF_FREE) {
            lane->state[i] = SG_BUF_DMA_ACTIVE;
            lane->free_count--;
            *rx_buf = (sg_buf_item){ i, lane->base_address + i * SG_BYTES, l->blocks_streamed, SG_BYTES };
            *dma_item = (sg_item){ i, rx_buf->address, i % SG_DEPTH, SG_BYTES };
            return 1;
        }
    }
    return 0;
}

int sg_stream_complete_rx_dma(sg_stream_ledger *l, uint32_t buf_idx, uint32_t actual_bytes) {
    if (!l || l->failed || buf_idx >= l->lane[1].pool_size || actual_bytes != SG_BYTES) return bad_stream(l);
    if (l->lane[1].state[buf_idx] != SG_BUF_DMA_ACTIVE) return bad_stream(l);
    l->lane[1].state[buf_idx] = SG_BUF_RX_VERIFIED;
    l->rx_write_queue[l->rx_write_tail] = (uint8_t)buf_idx;
    l->rx_write_tail = (l->rx_write_tail + 1u) % l->lane[1].pool_size;
    l->rx_write_count++;
    l->blocks_streamed++;
    return 0;
}

int sg_stream_acquire_rx_for_write(sg_stream_ledger *l, sg_buf_item *item) {
    if (!l || !item || l->failed) return bad_stream(l);
    if (l->rx_write_count == 0) return 0;
    uint32_t buf_idx = l->rx_write_queue[l->rx_write_head];
    l->rx_write_head = (l->rx_write_head + 1u) % l->lane[1].pool_size;
    l->rx_write_count--;
    sg_pool_lane *lane = &l->lane[1];
    if (lane->state[buf_idx] != SG_BUF_RX_VERIFIED) return bad_stream(l);
    lane->state[buf_idx] = SG_BUF_SD_WRITING;
    *item = (sg_buf_item){ buf_idx, lane->base_address + buf_idx * SG_BYTES, l->blocks_streamed, SG_BYTES };
    return 1;
}

int sg_stream_complete_rx_write(sg_stream_ledger *l, uint32_t buf_idx) {
    if (!l || l->failed || buf_idx >= l->lane[1].pool_size) return bad_stream(l);
    if (l->lane[1].state[buf_idx] != SG_BUF_SD_WRITING) return bad_stream(l);
    l->lane[1].state[buf_idx] = SG_BUF_FREE;
    l->lane[1].free_count++;
    l->lane[1].generation[buf_idx]++;
    return 0;
}
