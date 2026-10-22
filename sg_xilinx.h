#ifndef SG_XILINX_H
#define SG_XILINX_H
#include "sg_ownership.h"

typedef struct { uint32_t irq[2], errors, busy; } sgx_metrics;

/* Owns GIC/IRQ exception for this standalone diagnostic only; not a shared driver. */
int sgx_open(void);
int sgx_queue(unsigned channel, const sg_item *item);
int sgx_start(void);
int sgx_reap(unsigned channel, sg_ledger *ledger);
int sgx_stream_reap(unsigned channel, sg_stream_ledger *stream_ledger);
void sgx_status(sgx_metrics *metrics);
/* Bounded DMA reset before returning ownership; failure forbids reusing DDR. */
int sgx_close(void);

#endif /* SG_XILINX_H */
