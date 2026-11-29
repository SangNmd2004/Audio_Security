#ifndef SG_OWNERSHIP_H
#define SG_OWNERSHIP_H
#include <stdint.h>

#define SG_DEPTH 4u
#define SG_WORDS 4096u
#define SG_BYTES (SG_WORDS * 4u)
#define SG_MAX_POOL 32u
#define SG_BACKPRESSURE_THRESHOLD 2u

/* Finite RAM Replay Ledger (Backward compatible with V3/SG baseline) */
typedef struct { uint32_t id; uintptr_t address; uint32_t slot, bytes; } sg_item;
typedef struct { uint32_t submitted, completed; uint8_t state[SG_DEPTH]; } sg_lane;
typedef struct { sg_lane lane[2]; uint32_t blocks; int failed; } sg_ledger;

int sg_init(sg_ledger *s, uint32_t words);
int sg_reserve(sg_ledger *s, unsigned channel, sg_item *item);
int sg_commit(sg_ledger *s, unsigned channel, uint32_t id);
int sg_complete(sg_ledger *s, unsigned channel, uint32_t id, uint32_t actual_bytes);
int sg_done(const sg_ledger *s);

/* Streaming Multi-Buffer Pool Ledger (TASK-015 for FreeRTOS worker) */
typedef enum {
    SG_BUF_FREE = 0,
    SG_BUF_SD_READING,
    SG_BUF_TX_READY,
    SG_BUF_DMA_ACTIVE,
    SG_BUF_RX_VERIFIED,
    SG_BUF_SD_WRITING
} sg_buf_state;

typedef struct {
    uint32_t buf_idx;
    uintptr_t address;
    uint64_t block_id;
    uint32_t bytes;
} sg_buf_item;

typedef struct {
    uint32_t pool_size;
    uintptr_t base_address;
    uint8_t  state[SG_MAX_POOL];
    uint64_t generation[SG_MAX_POOL];
    uint32_t free_count;
} sg_pool_lane;

typedef struct {
    sg_pool_lane lane[2]; /* lane[0]=TX, lane[1]=RX */
    uint64_t blocks_streamed;
    int failed;
    uint8_t tx_ready_queue[SG_MAX_POOL];
    uint32_t tx_ready_head;
    uint32_t tx_ready_tail;
    uint32_t tx_ready_count;
    uint8_t rx_write_queue[SG_MAX_POOL];
    uint32_t rx_write_head;
    uint32_t rx_write_tail;
    uint32_t rx_write_count;
} sg_stream_ledger;

int sg_stream_init(sg_stream_ledger *l, uintptr_t tx_base, uint32_t tx_pool_size,
                   uintptr_t rx_base, uint32_t rx_pool_size);
uint32_t sg_stream_free_count(const sg_stream_ledger *l, unsigned channel);
int sg_stream_backpressure_active(const sg_stream_ledger *l);

int sg_stream_acquire_tx_for_read(sg_stream_ledger *l, sg_buf_item *item);
int sg_stream_commit_tx_read(sg_stream_ledger *l, uint32_t buf_idx);
int sg_stream_queue_tx_dma(sg_stream_ledger *l, uint32_t buf_idx, sg_item *dma_item);
int sg_stream_queue_next_tx_dma(sg_stream_ledger *l, sg_item *dma_item);
int sg_stream_complete_tx_dma(sg_stream_ledger *l, uint32_t buf_idx);

int sg_stream_queue_rx_dma(sg_stream_ledger *l, sg_buf_item *rx_buf, sg_item *dma_item);
int sg_stream_complete_rx_dma(sg_stream_ledger *l, uint32_t buf_idx, uint32_t actual_bytes);
int sg_stream_acquire_rx_for_write(sg_stream_ledger *l, sg_buf_item *item);
int sg_stream_complete_rx_write(sg_stream_ledger *l, uint32_t buf_idx);

#endif /* SG_OWNERSHIP_H */
