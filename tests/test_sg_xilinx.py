"""Exercise SDK adapter against a small driver/MMIO mock; ARM compile is separate."""
from pathlib import Path
import json, subprocess, tempfile, shutil

ROOT = Path(__file__).resolve().parents[1]

MOCK = r'''
#ifndef SG_MOCK_H
#define SG_MOCK_H
#include <stdint.h>
#include <string.h>
#include <assert.h>
typedef uintptr_t UINTPTR; typedef intptr_t INTPTR; typedef uint32_t u32;
typedef void (*Xil_ExceptionHandler)(void*);
typedef struct { unsigned id, addr, length, ctrl, status; } XAxiDma_Bd;
typedef struct { unsigned MaxTransferLen, channel, n, head; XAxiDma_Bd bd[4]; } XAxiDma_BdRing;
typedef struct { int HasSg; unsigned BaseAddr; int HasStsCntrlStrm; } XAxiDma_Config;
typedef struct { XAxiDma_BdRing ring[2]; } XAxiDma;
typedef struct { unsigned CpuBaseAddress; } XScuGic_Config;
typedef int XScuGic;
static int fault, initialized, reset_count, cache_flush, cache_invalidate, irq_ack, irq_disabled;
static unsigned decoder_packet;
static void (*handlers[2])(void*); static void *contexts[2];
static XAxiDma_Config dc = { 1, 0x40000000, 0 }; static XScuGic_Config gc = { 0 };
#define XPAR_AXIDMA_0_DEVICE_ID 0
#define XPAR_SCUGIC_SINGLE_DEVICE_ID 0
#define XPAR_FABRIC_AXI_DMA_0_MM2S_INTROUT_INTR 61
#define XPAR_FABRIC_AXI_DMA_0_S2MM_INTROUT_INTR 62
#define XIL_EXCEPTION_ID_INT 5
#define XAXIDMA_IRQ_ALL_MASK 0x7000u
#define XAXIDMA_IRQ_ERROR_MASK 0x4000u
#define XAXIDMA_BD_CTRL_TXSOF_MASK 0x08000000u
#define XAXIDMA_BD_CTRL_TXEOF_MASK 0x04000000u
#define XAXIDMA_BD_STS_COMPLETE_MASK 0x80000000u
#define XAXIDMA_BD_STS_ALL_ERR_MASK 0x70000000u
#define XAXIDMA_BD_STS_RXSOF_MASK 0x08000000u
#define XAXIDMA_BD_STS_RXEOF_MASK 0x04000000u
#define XAXIDMA_BD_MINIMUM_ALIGNMENT 64
#define XAXIDMA_BD_STS_OFFSET 0x1c
#define XAxiDma_GetTxRing(d) (&(d)->ring[0])
#define XAxiDma_GetRxRing(d) (&(d)->ring[1])
#define XAxiDma_HasSg(d) (dc.HasSg)
static XAxiDma_Config *XAxiDma_LookupConfig(unsigned id) { (void)id; return &dc; }
static int XAxiDma_CfgInitialize(XAxiDma* d, XAxiDma_Config* c) {
    (void)c; memset(d, 0, sizeof *d); d->ring[1].channel = 1; initialized++; return fault == 2;
}
static void XAxiDma_Reset(XAxiDma* d) { (void)d; reset_count++; }
static int XAxiDma_ResetIsDone(XAxiDma* d) { (void)d; return fault != 3; }
static int XAxiDma_BdRingCreate(XAxiDma_BdRing* r, UINTPTR p, UINTPTR v, unsigned a, unsigned n) {
    assert(p == v && a == 64 && n == 4); r->MaxTransferLen = 0x3ffffff; return fault == 4;
}
static int XAxiDma_BdRingClone(XAxiDma_BdRing* r, XAxiDma_Bd* b) { (void)r; (void)b; return 0; }
static int XAxiDma_BdRingSetCoalesce(XAxiDma_BdRing* r, unsigned n, unsigned t) {
    (void)r; assert(n == 1 && t == 0); return 0;
}
static void XAxiDma_BdRingIntDisable(XAxiDma_BdRing* r, unsigned m) { (void)r; (void)m; irq_disabled++; }
static void XAxiDma_BdRingIntEnable(XAxiDma_BdRing* r, unsigned m) { (void)r; (void)m; }
static unsigned XAxiDma_BdRingGetIrq(XAxiDma_BdRing* r) { (void)r; return fault == 5 ? 0x4000 : 0x1000; }
static void XAxiDma_BdRingAckIrq(XAxiDma_BdRing* r, unsigned m) { (void)r; (void)m; irq_ack++; }
static int XAxiDma_BdRingAlloc(XAxiDma_BdRing* r, int n, XAxiDma_Bd** b) {
    assert(n == 1); *b = &r->bd[(r->head + r->n) % 4]; return fault == 6;
}
static int XAxiDma_BdSetBufAddr(XAxiDma_Bd* b, UINTPTR a) { b->addr = (unsigned)a; return 0; }
#define XAxiDma_BdGetBufAddr(b) ((UINTPTR)((b)->addr))
static int XAxiDma_BdSetLength(XAxiDma_Bd* b, unsigned n, unsigned mask) { (void)mask; b->length = n; return 0; }
static void XAxiDma_BdSetCtrl(XAxiDma_Bd* b, unsigned n) { b->ctrl = n; }
static void XAxiDma_BdSetId(XAxiDma_Bd* b, unsigned n) { b->id = n; }
static void XAxiDma_BdWrite(XAxiDma_Bd* b, unsigned offset, unsigned n) {
    assert(offset == XAXIDMA_BD_STS_OFFSET); b->status = n;
}
static void XAxiDma_BdClear(XAxiDma_Bd* b) { memset(b, 0, sizeof *b); }
static int XAxiDma_BdRingToHw(XAxiDma_BdRing* r, int n, XAxiDma_Bd* b) {
    assert(n == 1); r->n++; b->status = 0x8c000000; return fault == 7;
}
static int XAxiDma_BdRingFromHw(XAxiDma_BdRing* r, int n, XAxiDma_Bd** b) {
    (void)n; if (!r->n) return 0; *b = &r->bd[r->head % 4]; return 1;
}
static unsigned XAxiDma_BdGetSts(XAxiDma_Bd* b) { return fault == 8 ? 0x90000000 : b->status; }
static unsigned XAxiDma_BdGetId(XAxiDma_Bd* b) { return b->id; }
static unsigned XAxiDma_BdGetActualLength(XAxiDma_Bd* b, unsigned mask) {
    (void)mask; return b->length - (fault == 9 ? 4 : 0);
}
static XAxiDma_Bd* XAxiDma_BdRingNext(XAxiDma_BdRing* r, XAxiDma_Bd* b) {
    return &r->bd[(b - r->bd + 1) % 4];
}
static int XAxiDma_BdRingFree(XAxiDma_BdRing* r, int n, XAxiDma_Bd* b) {
    (void)b; r->head += n; r->n -= n; return 0;
}
static int XAxiDma_BdRingStart(XAxiDma_BdRing* r) { (void)r; return fault == 10; }
static unsigned XAxiDma_Busy(XAxiDma* d, int ch) { return d->ring[ch].n != 0; }
static XScuGic_Config* XScuGic_LookupConfig(unsigned id) { (void)id; return &gc; }
static int XScuGic_CfgInitialize(XScuGic* g, XScuGic_Config* c, unsigned a) {
    (void)g; (void)c; (void)a; return 0;
}
static int XScuGic_Connect(XScuGic* g, unsigned id, void(*f)(void*), void* c) {
    (void)g; handlers[id - 61] = f; contexts[id - 61] = c; return fault == 11;
}
static void XScuGic_SetPriorityTriggerType(XScuGic* g, unsigned id, unsigned p, unsigned t) {
    (void)g; (void)id; assert(p == 0xa0 && t == 3);
}
static void XScuGic_Enable(XScuGic* g, unsigned id) { (void)g; (void)id; }
static void XScuGic_Disable(XScuGic* g, unsigned id) { (void)g; (void)id; }
static void XScuGic_Disconnect(XScuGic* g, unsigned id) { (void)g; (void)id; }
static void XScuGic_InterruptHandler(void* g) { (void)g; }
static void Xil_ExceptionRegisterHandler(unsigned id, Xil_ExceptionHandler f, void* c) { (void)id; (void)f; (void)c; }
static void Xil_ExceptionEnable(void) {}
static void Xil_ExceptionDisable(void) {}
static void Xil_DCacheFlushRange(INTPTR a, unsigned n) { (void)a; assert(n == 16384); cache_flush++; }
static void Xil_DCacheInvalidateRange(INTPTR a, unsigned n) { (void)a; assert(n == 16384); cache_invalidate++; }
static unsigned Xil_In32(unsigned a) {
    if (a == 0x4004000c) return 0x41443132;
    if (a == 0x40000004) return fault == 12 ? 0 : 8;
    return 0;
}
static void Xil_Out32(unsigned a, unsigned v) { if (a == 0x40040008) decoder_packet = v; }
static void usleep(unsigned n) { (void)n; }
#endif
'''

HARNESS = r'''
#include <stdio.h>
#include "mock.h"
#include "sg_xilinx.c"
static void test_finite_adapter(void) {
    sg_ledger ledger; sg_item p;
    assert(!sg_init(&ledger, 305 * SG_WORDS)); assert(!sgx_open());
    assert(decoder_packet == SG_WORDS);
    while (!sg_done(&ledger)) {
        for (unsigned ch = 0; ch < 2; ch++) {
            while (sg_reserve(&ledger, ch, &p) == 1) {
                assert(!sgx_queue(ch, &p)); assert(!sg_commit(&ledger, ch, p.id));
            }
        }
        assert(!sgx_start());
        for (unsigned ch = 0; ch < 2; ch++) { handlers[ch](contexts[ch]); assert(!sgx_reap(ch, &ledger)); }
    }
    sgx_metrics m; sgx_status(&m); assert(m.irq[0] && m.irq[1] && !m.errors);
    assert(cache_flush == 610 && cache_invalidate == 305 && irq_ack > 0); assert(!sgx_close());
}
static void test_streaming_pool_adapter(void) {
    sg_stream_ledger stream;
    assert(!sg_stream_init(&stream, 0x02000000u, 8, 0x02800000u, 8));
    assert(!sgx_open());
    int start_flush = cache_flush, start_inval = cache_invalidate;
    for (int b = 0; b < 32; b++) {
        sg_buf_item tx_buf, rx_buf, wr_buf; sg_item tx_dma, rx_dma;
        assert(sg_stream_acquire_tx_for_read(&stream, &tx_buf) == 1);
        assert(!sg_stream_commit_tx_read(&stream, tx_buf.buf_idx));
        assert(sg_stream_queue_rx_dma(&stream, &rx_buf, &rx_dma) == 1);
        assert(!sgx_queue(1, &rx_dma));
        assert(sg_stream_queue_tx_dma(&stream, tx_buf.buf_idx, &tx_dma) == 1);
        assert(!sgx_queue(0, &tx_dma));
        assert(!sgx_start());
        handlers[0](contexts[0]); assert(!sgx_stream_reap(0, &stream));
        handlers[1](contexts[1]); assert(!sgx_stream_reap(1, &stream));
        assert(sg_stream_acquire_rx_for_write(&stream, &wr_buf) == 1);
        assert(!sg_stream_complete_rx_write(&stream, wr_buf.buf_idx));
    }
    assert(stream.blocks_streamed == 32);
    assert(cache_flush == start_flush + 64 && cache_invalidate == start_inval + 32);
    assert(!sgx_close());
}
static void test_fault_injections(void) {
    sg_ledger ledger; sg_item p; sgx_metrics m;
    dc.HasSg = 0; int before = initialized; assert(sgx_open() < 0 && initialized == before); dc.HasSg = 1;
    dc.HasStsCntrlStrm = 1; before = initialized; assert(sgx_open() < 0 && initialized == before); dc.HasStsCntrlStrm = 0;
    for (fault = 2; fault <= 11; fault++) {
        int open = sgx_open();
        if (fault <= 4 || fault == 11) {
            assert(open < 0); int saved = fault; fault = 0; assert(!sgx_close()); fault = saved; continue;
        }
        assert(!open); assert(!sg_init(&ledger, SG_WORDS)); assert(sg_reserve(&ledger, 1, &p) == 1);
        int queued = sgx_queue(1, &p);
        if (fault == 6 || fault == 7) { assert(queued < 0); } else {
            assert(!queued); assert(!sg_commit(&ledger, 1, p.id));
            if (fault == 5) { handlers[1](contexts[1]); sgx_status(&m); assert(m.errors); }
            if (fault == 8 || fault == 9) assert(sgx_reap(1, &ledger) < 0);
            if (fault == 10) assert(sgx_start() < 0);
        }
        assert(!sgx_close());
    }
    fault = 12; before = initialized; assert(sgx_open() < 0 && initialized == before);
    fault = 0; assert(!sgx_open()); fault = 3; assert(sgx_close() < 0); fault = 0;
}
int main(void) {
    test_finite_adapter(); test_streaming_pool_adapter(); test_fault_injections();
    printf("SG_XILINX_ALL_PASS\n"); return 0;
}
'''

def main():
    gcc = shutil.which('gcc') or 'C:/msys64/mingw64/bin/gcc.exe'
    out = ROOT / 'build/security/sg_xilinx_tests'; out.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory() as d:
        p = Path(d); (p / 'mock.h').write_text(MOCK); (p / 'test.c').write_text(HARNESS)
        for name in ['xparameters.h', 'xaxidma.h', 'xscugic.h', 'xil_exception.h', 'xil_cache.h', 'xil_io.h', 'sleep.h']:
            (p / name).write_text('#include "mock.h"\n')
        exe = p / 'test.exe'
        subprocess.run([
            gcc, '-std=c99', '-Wall', '-Wextra', '-Werror', '-Wno-unused-function',
            '-I' + str(p), '-I' + str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'), str(p / 'test.c'), str(ROOT / 'firmware/src/sg_ownership.c'), '-o', str(exe)
        ], check=True)
        res = subprocess.run([str(exe)], check=True, capture_output=True, text=True)
        assert 'SG_XILINX_ALL_PASS' in res.stdout
    (out / 'result.json').write_text(json.dumps(dict(
        status='HOST_MOCK_PASS', board=False, blocks=305, streaming_pool_blocks=32, fault_checks=14
    ), indent=2))
    print('PASS: SG SDK adapter: finite replay, streaming pool reap, wrap/cache/IRQ, fault checks')

if __name__ == '__main__':
    main()
