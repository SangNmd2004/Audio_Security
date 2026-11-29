/* Diagnostic-only linker wrappers; production objects remain unchanged. */
#include "ff.h"
#include "sg_xilinx.h"
#include <stdio.h>
#ifndef PV_FAULT_KIND
#define PV_FAULT_KIND 0
#endif
static unsigned reads, writes, syncs, closes, reaps, fired;
static int inject(unsigned kind, unsigned count, unsigned at, const char *op) {
    if (PV_FAULT_KIND != kind || fired || count != at) return 0;
    fired = 1;
    printf("[PV_FAULT] KIND=%u OP=%s CALL=%u\r\n", kind, op, count);
    return 1;
}
FRESULT __real_f_read(FIL *, void *, UINT, UINT *);
FRESULT __real_f_write(FIL *, const void *, UINT, UINT *);
FRESULT __real_f_sync(FIL *);
FRESULT __real_f_close(FIL *);
int __real_sgx_stream_reap(unsigned, sg_stream_ledger *);
FRESULT __wrap_f_read(FIL *f, void *p, UINT n, UINT *got) {
    if (inject(1, ++reads, 80, "read")) { *got=0; return FR_DISK_ERR; }
    return __real_f_read(f,p,n,got);
}
FRESULT __wrap_f_write(FIL *f, const void *p, UINT n, UINT *got) {
    if (inject(2, ++writes, 3, "write")) { *got=0; return FR_DISK_ERR; }
    return __real_f_write(f,p,n,got);
}
FRESULT __wrap_f_sync(FIL *f) {
    if (inject(3, ++syncs, 1, "sync")) return FR_DISK_ERR;
    return __real_f_sync(f);
}
FRESULT __wrap_f_close(FIL *f) {
    FRESULT result=__real_f_close(f);
    if (inject(4, ++closes, 2, "close_after_real_close")) return FR_DISK_ERR;
    return result;
}
int __wrap_sgx_stream_reap(unsigned ch, sg_stream_ledger *l) {
    if (inject(5, ++reaps, 10, "dma_reap")) return -1;
    return __real_sgx_stream_reap(ch,l);
}
