#include "sg_xilinx.h"
#include "xparameters.h"
#include "xaxidma.h"
#include "xscugic.h"
#include "xil_exception.h"
#include "xil_cache.h"
#include "xil_io.h"
#include "sleep.h"
#include <string.h>
#include <stdio.h>

static XAxiDma dma;
static XScuGic gic;
static XAxiDma_BdRing *rings[2];
static uint8_t descriptors[2][SG_DEPTH * 64u] __attribute__((aligned(64)));
static volatile uint32_t irq_count[2], irq_errors;
static unsigned opened, gic_ready, started;
static const unsigned irq_ids[2] = {
    XPAR_FABRIC_AXI_DMA_0_MM2S_INTROUT_INTR,
    XPAR_FABRIC_AXI_DMA_0_S2MM_INTROUT_INTR
};

static void interrupt(void *context) {
    unsigned ch = (unsigned)(UINTPTR)context;
    uint32_t bits = XAxiDma_BdRingGetIrq(rings[ch]);
    XAxiDma_BdRingAckIrq(rings[ch], bits);
    if (bits) {
        irq_count[ch]++;
        if (bits & XAXIDMA_IRQ_ERROR_MASK) irq_errors |= (1u << ch);
    }
    /* No ring mutation, cache work, KDF, SD access or UART inside ISR. */
}

int sgx_close(void) {
    if (!opened) return 0;
    Xil_ExceptionDisable();
    for (unsigned ch = 0; ch < 2; ch++) {
        XAxiDma_BdRingIntDisable(rings[ch], XAXIDMA_IRQ_ALL_MASK);
        if (gic_ready) {
            XScuGic_Disable(&gic, irq_ids[ch]);
            XScuGic_Disconnect(&gic, irq_ids[ch]);
        }
    }
    XAxiDma_Reset(&dma);
    for (unsigned n = 0; n < 1000; n++) {
        if (XAxiDma_ResetIsDone(&dma)) {
            opened = 0; gic_ready = 0; started = 0;
            return 0;
        }
        usleep(10);
    }
    return -1;
}

int sgx_open(void) {
    if (opened) return -1;
    XAxiDma_Config *cfg = XAxiDma_LookupConfig(XPAR_AXIDMA_0_DEVICE_ID);
    if (!cfg || !cfg->HasSg || cfg->HasStsCntrlStrm || cfg->BaseAddr != 0x40000000u ||
        Xil_In32(0x4004000cu) != 0x41443132u || !(Xil_In32(0x40000004u) & 8u)) {
        return -1;
    }
    if (XAxiDma_CfgInitialize(&dma, cfg)) return -1;
    rings[0] = XAxiDma_GetTxRing(&dma);
    rings[1] = XAxiDma_GetRxRing(&dma);
    opened = 1;

    unsigned n;
    for (n = 0; n < 1000; n++) {
        if (XAxiDma_ResetIsDone(&dma)) break;
        usleep(10);
    }
    if (n == 1000) goto failed;

    irq_count[0] = irq_count[1] = irq_errors = 0;
    started = gic_ready = 0;

    for (unsigned ch = 0; ch < 2; ch++) {
        XAxiDma_Bd blank;
        XAxiDma_BdClear(&blank);
        XAxiDma_BdRingIntDisable(rings[ch], XAXIDMA_IRQ_ALL_MASK);
        UINTPTR address = (UINTPTR)descriptors[ch];
        if (XAxiDma_BdRingCreate(rings[ch], address, address, 64, SG_DEPTH) ||
            XAxiDma_BdRingClone(rings[ch], &blank) ||
            XAxiDma_BdRingSetCoalesce(rings[ch], 1, 0)) {
            goto failed;
        }
    }

    XScuGic_Config *gc = XScuGic_LookupConfig(XPAR_SCUGIC_SINGLE_DEVICE_ID);
    if (!gc || XScuGic_CfgInitialize(&gic, gc, gc->CpuBaseAddress)) goto failed;
    gic_ready = 1;

    for (unsigned ch = 0; ch < 2; ch++) {
        if (XScuGic_Connect(&gic, irq_ids[ch], interrupt, (void*)(UINTPTR)ch)) goto failed;
        XScuGic_SetPriorityTriggerType(&gic, irq_ids[ch], 0xa0, 3);
        XScuGic_Enable(&gic, irq_ids[ch]);
        XAxiDma_BdRingAckIrq(rings[ch], XAXIDMA_IRQ_ALL_MASK);
        XAxiDma_BdRingIntEnable(rings[ch], XAXIDMA_IRQ_ALL_MASK);
    }

    Xil_ExceptionRegisterHandler(XIL_EXCEPTION_ID_INT, (Xil_ExceptionHandler)XScuGic_InterruptHandler, &gic);
    Xil_Out32(0x40040008u, SG_WORDS);
    usleep(10);
    Xil_ExceptionEnable();
    return 0;

failed:
    (void)sgx_close();
    return -1;
}

int sgx_queue(unsigned ch, const sg_item *p) {
    if (!opened || ch > 1 || !p || p->bytes != SG_BYTES || p->slot != p->id % SG_DEPTH || irq_errors) {
        return -1;
    }
    XAxiDma_Bd *bd;
    if (XAxiDma_BdRingAlloc(rings[ch], 1, &bd)) return -1;
    if (XAxiDma_BdSetBufAddr(bd, p->address) || XAxiDma_BdSetLength(bd, p->bytes, rings[ch]->MaxTransferLen)) {
        return -1;
    }
    XAxiDma_BdSetCtrl(bd, ch ? 0u : XAXIDMA_BD_CTRL_TXSOF_MASK | XAXIDMA_BD_CTRL_TXEOF_MASK);
    XAxiDma_BdSetId(bd, p->id);
    XAxiDma_BdWrite(bd, XAXIDMA_BD_STS_OFFSET, 0);
    Xil_DCacheFlushRange((INTPTR)p->address, p->bytes);
    return XAxiDma_BdRingToHw(rings[ch], 1, bd) ? -1 : 0;
}

int sgx_start(void) {
    if (!opened || irq_errors) return -1;
    if (started) return 0;
    if (XAxiDma_BdRingStart(rings[1]) || XAxiDma_BdRingStart(rings[0])) return -1;
    started = 1;
    return 0;
}

int sgx_reap(unsigned ch, sg_ledger *s) {
    if (!opened || ch > 1 || !s || irq_errors) return -1;
    XAxiDma_Bd *first;
    int count = XAxiDma_BdRingFromHw(rings[ch], SG_DEPTH, &first);
    if (count < 0) return -1;
    XAxiDma_Bd *bd = first;
    for (int i = 0; i < count; i++) {
        uint32_t status = XAxiDma_BdGetSts(bd), id = (uint32_t)XAxiDma_BdGetId(bd);
        uint32_t actual = XAxiDma_BdGetActualLength(bd, rings[ch]->MaxTransferLen);
        uint32_t packet = XAXIDMA_BD_STS_RXSOF_MASK | XAXIDMA_BD_STS_RXEOF_MASK;
        UINTPTR addr = XAxiDma_BdGetBufAddr(bd);
        if (!(status & XAXIDMA_BD_STS_COMPLETE_MASK) || (status & XAXIDMA_BD_STS_ALL_ERR_MASK) ||
            (ch && (status & packet) != packet) || sg_complete(s, ch, id, actual)) {
            return -1;
        }
        if (ch) Xil_DCacheInvalidateRange((INTPTR)addr, actual);
        bd = (XAxiDma_Bd*)XAxiDma_BdRingNext(rings[ch], bd);
    }
    return count && XAxiDma_BdRingFree(rings[ch], count, first) ? -1 : 0;
}

int sgx_stream_reap(unsigned ch, sg_stream_ledger *l) {
    if (!opened || ch > 1 || !l || irq_errors) return -1;
    XAxiDma_Bd *first;
    int count = XAxiDma_BdRingFromHw(rings[ch], SG_DEPTH, &first);
    if (count < 0) return -1;
    XAxiDma_Bd *bd = first;
    for (int i = 0; i < count; i++) {
        uint32_t status = XAxiDma_BdGetSts(bd), id = (uint32_t)XAxiDma_BdGetId(bd);
        uint32_t actual = XAxiDma_BdGetActualLength(bd, rings[ch]->MaxTransferLen);
        uint32_t packet = XAXIDMA_BD_STS_RXSOF_MASK | XAXIDMA_BD_STS_RXEOF_MASK;
        UINTPTR addr = XAxiDma_BdGetBufAddr(bd);
        if (!(status & XAXIDMA_BD_STS_COMPLETE_MASK) || (status & XAXIDMA_BD_STS_ALL_ERR_MASK) ||
            (ch && (status & packet) != packet)) {
            return -1;
        }
        if (ch) {
            Xil_DCacheInvalidateRange((INTPTR)addr, actual);
            if (sg_stream_complete_rx_dma(l, id, actual)) return -1;
        } else {
            if (sg_stream_complete_tx_dma(l, id)) return -1;
        }
        bd = (XAxiDma_Bd*)XAxiDma_BdRingNext(rings[ch], bd);
    }
    return count && XAxiDma_BdRingFree(rings[ch], count, first) ? -1 : 0;
}

void sgx_status(sgx_metrics *m) {
    if (!m) return;
    m->irq[0] = irq_count[0];
    m->irq[1] = irq_count[1];
    m->errors = irq_errors;
    m->busy = opened ? (XAxiDma_Busy(&dma, 0) ? 1u : 0u) | (XAxiDma_Busy(&dma, 1) ? 2u : 0u) : 0;
    if (opened && ((Xil_In32(0x40000004u) | Xil_In32(0x40000034u)) & 0x770u)) m->errors |= 4u;
}
