/* Portable controller + optional Xilinx SG adapter (not board validated).
 * Adapter requires verified XSA/BSP, TRN2 source and exclusive DMA ownership.
 * No MMIO addresses or IRQs are guessed here.
 * sink() is provisional storage: publish/rename only after report.valid == 1.
 */
#include <stdint.h>
#include <stddef.h>

struct trng9_ops {
    int (*submit)(void *,unsigned,uint32_t *,unsigned);
    int (*start)(void *,unsigned,unsigned);
    int (*poll)(void *,unsigned,unsigned *);
    unsigned (*fault)(void *);
    int (*finish)(void *,unsigned *,unsigned *);
    void (*abort_capture)(void *);
    int (*sink)(void *,const uint32_t *,unsigned);
};
struct trng9_report {
    unsigned submitted,completed,words_staged,source_produced,source_accepted;
    unsigned valid,fault,poll_attempts;
    int error;
};

/* submit: owns buffer until poll reports completion; may not reuse it early.
 * start: called after up to 2 receives armed; verify TRN2/config/SIM=0 in adapter.
 * poll: 0 busy, 1 complete + actual words, <0 error. Must invalidate RX cache
 * AFTER completion and BEFORE returning ownership; maintain BDs appropriately.
 * finish: require hardware done + healthy flags, return producer/accepted counts.
 * abort: stop source, halt/reset DMA and retain diagnostics; never blind-retry.
 * Return: -1 args, -2 submit, -3 start, -4 DMA, -5 timeout, -6 health,
 *         -7 length, -8 sink, -9 final status/counters.
 */
int trng9_collect(const struct trng9_ops *op,void *ctx,uint32_t *a,uint32_t *b,
                 unsigned capacity,unsigned total,unsigned budget,
                 struct trng9_report *r) {
    uint32_t *buffers[2]={a,b};
    unsigned expected[2]={0,0},active[2]={0,0};
    unsigned queued=0,slot=0;
    int rc=0;
    if(!r)return -1;
    *r=(struct trng9_report){0};
    if(!op || !a || !b || a==b || !capacity || !total || !budget ||
       !op->submit || !op->start || !op->poll || !op->fault || !op->finish ||
       !op->abort_capture || !op->sink) {r->error=-1;return -1;}
    for(unsigned s=0;s<2 && queued<total;s++) {
        unsigned n=total-queued;if(n>capacity)n=capacity;
        if(op->submit(ctx,s,buffers[s],n)) {rc=-2;goto fail;}
        active[s]=1;expected[s]=n;queued+=n;r->submitted++;
    }
    if(op->start(ctx,total,capacity)) {rc=-3;goto fail;}
    while(r->words_staged<total) {
        unsigned actual=0;
        if(r->poll_attempts++>=budget) {rc=-5;goto fail;}
        r->fault=op->fault(ctx);if(r->fault) {rc=-6;goto fail;}
        if(!active[slot]) {rc=-4;goto fail;}
        int status=op->poll(ctx,slot,&actual);
        if(status<0) {rc=-4;goto fail;}
        if(!status)continue;
        active[slot]=0;r->completed++;
        if(actual!=expected[slot]) {rc=-7;goto fail;}
        r->fault=op->fault(ctx);if(r->fault) {rc=-6;goto fail;}
        if(op->sink(ctx,buffers[slot],actual)) {rc=-8;goto fail;}
        r->words_staged+=actual;
        if(queued<total) {
            unsigned n=total-queued;if(n>capacity)n=capacity;
            if(op->submit(ctx,slot,buffers[slot],n)) {rc=-2;goto fail;}
            active[slot]=1;expected[slot]=n;queued+=n;r->submitted++;
        }
        slot^=1;
    }
    if(op->finish(ctx,&r->source_produced,&r->source_accepted) ||
       r->source_produced!=total || r->source_accepted!=total) {rc=-9;goto fail;}
    r->fault=op->fault(ctx);if(r->fault) {rc=-6;goto fail;}
    r->valid=1;return 0;
fail:
    r->error=rc;r->valid=0;op->abort_capture(ctx);return rc;
}

#ifdef TRNG9_ZYNQ_SG
#include "xaxidma.h"
#include "xil_cache.h"
#include "xil_io.h"
#include "xil_printf.h"
#include "xparameters.h"
#include <string.h>
#define T9_WORDS 31250u
#define T9_FRAME 1024u
struct board_ctx {
    XAxiDma dma;
    XAxiDma_BdRing *rx;
    UINTPTR base;
    unsigned stored,reset_timeout;
    uint32_t *buffers[2];
    unsigned lengths[2];
};
static u8 bd_space[2*XAXIDMA_BD_MINIMUM_ALIGNMENT]
    __attribute__((aligned(XAXIDMA_BD_MINIMUM_ALIGNMENT)));
static uint32_t rx_a[T9_FRAME] __attribute__((aligned(64)));
static uint32_t rx_b[T9_FRAME] __attribute__((aligned(64)));
static uint32_t capture[T9_WORDS] __attribute__((aligned(64)));
static uint32_t reg_read(struct board_ctx *c,unsigned off) {
    return Xil_In32(c->base+off);
}
static int sg_submit(void *p,unsigned slot,uint32_t *buf,unsigned n) {
    struct board_ctx *c=p;XAxiDma_Bd *bd;
    if(slot>=2 || !n || n>T9_FRAME)return -1;
    if(XAxiDma_BdRingAlloc(c->rx,1,&bd)!=XST_SUCCESS)return -1;
    if(XAxiDma_BdSetBufAddr(bd,(UINTPTR)buf)!=XST_SUCCESS ||
       XAxiDma_BdSetLength(bd,n*4,c->rx->MaxTransferLen)!=XST_SUCCESS) {
        XAxiDma_BdRingUnAlloc(c->rx,1,bd);return -1;
    }
    XAxiDma_BdSetCtrl(bd,0);XAxiDma_BdSetId(bd,slot);
    c->buffers[slot]=buf;c->lengths[slot]=n;
    Xil_DCacheFlushRange((UINTPTR)buf,n*4);
    Xil_DCacheInvalidateRange((UINTPTR)buf,n*4);
    return XAxiDma_BdRingToHw(c->rx,1,bd)==XST_SUCCESS?0:-1;
}
static int sg_start(void *p,unsigned total,unsigned frame) {
    struct board_ctx *c=p;
    if(reg_read(c,0)!=0x54524e32u || (reg_read(c,8)&0x1eu) || reg_read(c,0x14) ||
       reg_read(c,0x28)!=total || reg_read(c,0x2c)!=frame)return -1;
    if(XAxiDma_BdRingStart(c->rx)!=XST_SUCCESS)return -1;
    Xil_Out32(c->base+4,3);return 0;
}
static int sg_poll(void *p,unsigned slot,unsigned *words) {
    struct board_ctx *c=p;XAxiDma_Bd *bd;
    if(XAxiDma_BdRingGetSr(c->rx)&XAXIDMA_ERR_ALL_MASK)return -1;
    int count=XAxiDma_BdRingFromHw(c->rx,1,&bd);
    if(count<0)return -1;
    if(!count)return 0;
    u32 sts=XAxiDma_BdGetSts(bd);
    unsigned id=(unsigned)XAxiDma_BdGetId(bd);
    unsigned bytes=XAxiDma_BdGetActualLength(bd,c->rx->MaxTransferLen);
    if(id!=slot || (sts&XAXIDMA_BD_STS_ALL_ERR_MASK) || (bytes%4))return -1;
    Xil_DCacheInvalidateRange((UINTPTR)c->buffers[slot],c->lengths[slot]*4);
    if(XAxiDma_BdRingFree(c->rx,1,bd)!=XST_SUCCESS)return -1;
    *words=bytes/4;return 1;
}
static unsigned sg_fault(void *p) {
    struct board_ctx *c=p;unsigned status=reg_read(c,8);
    return reg_read(c,0x14)|((status&12u)?0x80000000u:0);
}
static int sg_finish(void *p,unsigned *made,unsigned *sent) {
    struct board_ctx *c=p;
    *made=reg_read(c,0x20);*sent=reg_read(c,0x24);
    return (reg_read(c,8)&0x3fu)==0x21u?0:-1;
}
static void sg_abort(void *p) {
    struct board_ctx *c=p;
    Xil_Out32(c->base+4,0);XAxiDma_Reset(&c->dma);
    for(unsigned i=0;i<1000000;i++)if(XAxiDma_ResetIsDone(&c->dma))return;
    c->reset_timeout=1;
}
static int board_sink(void *p,const uint32_t *v,unsigned n) {
    struct board_ctx *c=p;if(n>T9_WORDS-c->stored)return -1;
    memcpy(&capture[c->stored],v,n*4);c->stored+=n;return 0;
}
/* Call only after verified TRN2 bitstream/PS init, UART setup and exclusive DMA.
 * Select DMA device ID from the NEW BSP; caller supplies verified TRN2 base.
 * Output is a text word dump, not the unconfirmed TRNG-11 CRC16 protocol.
 */
int trng9_board_capture(UINTPTR verified_base,u16 dma_device_id) {
    struct board_ctx c;memset(&c,0,sizeof(c));c.base=verified_base;
    if(reg_read(&c,0)!=0x54524e32u)return -10;
    XAxiDma_Config *cfg=XAxiDma_LookupConfig(dma_device_id);
    if(!cfg || !cfg->HasSg || cfg->HasStsCntrlStrm)return -11;
    if(XAxiDma_CfgInitialize(&c.dma,cfg)!=XST_SUCCESS)return -12;
    c.rx=XAxiDma_GetRxRing(&c.dma);
    XAxiDma_BdRingIntDisable(c.rx,XAXIDMA_IRQ_ALL_MASK);
    if(XAxiDma_BdRingCreate(c.rx,(UINTPTR)bd_space,(UINTPTR)bd_space,
        XAXIDMA_BD_MINIMUM_ALIGNMENT,2)!=XST_SUCCESS)return -13;
    XAxiDma_Bd zero;XAxiDma_BdClear(&zero);
    if(XAxiDma_BdRingClone(c.rx,&zero)!=XST_SUCCESS)return -14;
    const struct trng9_ops ops={sg_submit,sg_start,sg_poll,sg_fault,sg_finish,sg_abort,board_sink};
    struct trng9_report r;
    int rc=trng9_collect(&ops,&c,rx_a,rx_b,T9_FRAME,T9_WORDS,100000000,&r);
    xil_printf("TRNG9 rc=%d valid=%u staged=%u produced=%u accepted=%u submitted=%u completed=%u fault=%08x reset_timeout=%u\r\n",
        rc,r.valid,r.words_staged,r.source_produced,r.source_accepted,r.submitted,r.completed,r.fault,c.reset_timeout);
    if(!rc && r.valid) {
        xil_printf("TRNG9_RAW_BEGIN words=%u RO=%u DIV=%u\r\n",T9_WORDS,reg_read(&c,0x1c),reg_read(&c,0x18));
        for(unsigned i=0;i<c.stored;i++)xil_printf("%08x\r\n",(unsigned)capture[i]);
        xil_printf("TRNG9_RAW_END words=%u\r\n",c.stored);
    }
    return rc;
}
#endif
