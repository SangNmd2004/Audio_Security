"""Compile the production ARM orchestration on host with DMA/MMIO fault stubs."""
from pathlib import Path
import json
import shutil
import subprocess
import tempfile
import wave

ROOT = Path(__file__).resolve().parents[1]
HARNESS = r'''
#define main legacy_mock_main
#define f_mount mock_mount
#define f_close mock_close
#include "tests/sd_file_mock.c"
#undef f_mount
#undef f_close
#undef main
#include "sd_stream_worker.h"
#include "sg_xilinx.h"
#include "rekey_async.h"
__declspec(dllimport) void * __stdcall VirtualAlloc(void *, size_t, unsigned long, unsigned long);
static int fault, cleared, started, close_calls;
static sg_item queued[2][SG_DEPTH];
static unsigned queued_count[2];
FRESULT f_close(FIL *f) {
    int input = f->input;
    FRESULT result = mock_close(f);
    return fault == 16 && input ? FR_DISK_ERR : result;
}
FRESULT f_mount(FATFS *fs, const char *path, int opt) {
    if (fault == 5 && fs) return 3;
    return mock_mount(fs, path, opt);
}
static uint32_t read_hw(void *ctx, uint32_t base, uint32_t off) {
    (void)ctx; (void)base; return off == RV3_EPOCH ? 1u : 0u;
}
uint32_t Xil_In32(uintptr_t addr) {
    if (addr == 0x40030024u) return fault == 3 && started && !cleared ? 33u : 0u;
    if (fault >= 6) {
        if (addr == 0x40030020u) return fault == 7 ? 1u : 256u;
        if (addr == 0x40030028u) return fault == 8 ? 0u : 255u;
        if (addr == 0x40020008u || addr == 0x40030008u) return fault == 9 ? 2u : 1u;
        if (addr == 0x40020004u || addr == 0x40030004u) return fault == 10 ? 3u : fault == 13 ? 0u : 1u;
    }
    return 0;
}
int sgx_open(void) { return fault == 0 ? -1 : 0; }
int sgx_start(void) { started = 1; return fault == 1 ? -1 : 0; }
int sgx_close(void) { close_calls++; return fault == 4 ? -1 : 0; }
int sgx_queue(unsigned ch, const sg_item *p) {
    assert(queued_count[ch] < SG_DEPTH); queued[ch][queued_count[ch]++] = *p; return 0;
}
int sgx_stream_reap(unsigned ch, sg_stream_ledger *l) {
    if (fault >= 6) {
        for (unsigned i=0; i<queued_count[ch]; i++) {
            sg_item *p = &queued[ch][i];
            if (ch) {
                memset((void *)p->address, 0, p->bytes);
                assert(sg_stream_complete_rx_dma(l,p->id,p->bytes) == 0);
            } else assert(sg_stream_complete_tx_dma(l,p->id) == 0);
        }
        queued_count[ch] = 0;
    }
    return fault == 2 || fault == 4 ? -1 : 0;
}
void sgx_status(sgx_metrics *m) {
    memset(m, 0, sizeof(*m)); m->errors = fault == 11; m->busy = fault == 12;
}
void rv3_hw_abort(rv3_hw *h) { h->failed = 1; cleared = 1; }
void rv3_audio_configure_if(uint32_t period) { (void)period; }
int ra_begin(ra_scheduler *s, rv3_hw *h, uint32_t a, uint32_t b, uint64_t t) {
    (void)s; (void)h; (void)a; (void)b; (void)t; return -1;
}
int ra_poll(ra_scheduler *s, uint64_t t, unsigned busy) { (void)s; (void)t; (void)busy; return -1; }
int ra_finish(ra_scheduler *s) { (void)s; return -1; }
int audio_sd_loopback(const audio_sd_backend *b, int rk) { (void)b; (void)rk; return -1; }
int main(int argc, char **argv) {
    assert(argc == 2); fault = atoi(argv[1]);
    mode = fault == 14 ? 1 : fault == 15 ? 2 : 0;
    assert(VirtualAlloc((void *)(uintptr_t)SD_STREAM_TX_BASE, 0x800000,
                       0x2000u | 0x1000u, 4u));
    assert(VirtualAlloc((void *)(uintptr_t)SD_STREAM_RX_BASE, 0x800000, 0x3000u, 4u));
    rv3_session keys = {0};
    rv3_hw h = {.keys=&keys, .read=read_hw, .ready=1, .tx=0x40020000u, .rx=0x40030000u};
    int res = sd_stream_audio_run(&h, 0);
    assert((res == 0) == (fault == 6));
    assert((h.failed == 0) == (fault == 6));
    assert(close_calls);
    FILINFO info;
    assert((f_stat("0:/AR0001.WAV", &info) == FR_OK) == (fault == 6));
    assert((f_stat("0:/AR0001.TMP", &info) == FR_OK) == (fault == 4));
    return 0;
}
'''


def main():
    out = ROOT / 'build/security/stream_arm_faults'
    out.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=out) as folder:
        p = Path(folder)
        (p / 'harness.c').write_text(HARNESS)
        (p / 'xil_io.h').write_text('#include <stdint.h>\nuint32_t Xil_In32(uintptr_t);\n')
        (p / 'xtime_l.h').write_text('#include <stdint.h>\ntypedef uint64_t XTime;\n'
                                   '#define COUNTS_PER_SECOND 1000000u\n'
                                   'static inline void XTime_GetTime(XTime *t) {static XTime n; *t=++n;}\n')
        (p / 'sleep.h').write_text('static inline void usleep(unsigned n) {(void)n;}\n')
        (p / 'ff.h').write_text('#include "' + (ROOT/'tests/sd_stubs/ff.h').as_posix() +
                               '"\n#define FR_EXIST 8\n')
        exe = p / 'test.exe'
        subprocess.run([shutil.which('gcc'), '-D__arm__', '-O2', '-Wall', '-Wextra', '-Werror',
                        '-I'+str(p), '-I'+str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'), str(ROOT/'firmware/src/sd_stream_worker.c'),
                        str(ROOT/'firmware/src/sg_ownership.c'), str(ROOT/'firmware/src/audio_ram_file.c'),
                        str(p/'harness.c'), '-o', str(exe)], check=True)
        for fault in range(17):
            case = p / str(fault)
            case.mkdir()
            with wave.open(str(case/'input.wav'), 'wb') as w:
                w.setnchannels(1); w.setsampwidth(2); w.setframerate(48000)
                w.writeframes(bytes(8192))
            r = subprocess.run([str(exe), str(fault)], cwd=case, capture_output=True, text=True, timeout=10)
            assert r.returncode == 0, (fault, r.stdout, r.stderr)
            if fault != 6:
                assert 'quiesced=0' in r.stdout if fault == 4 else ('files_closed=0' if fault == 16 else 'files_closed=1') in r.stdout
            if fault == 3:
                assert 'auth_err=33' in r.stdout, r.stdout
    (out/'results.json').write_text(json.dumps({'status':'HOST_PASS','cases':17,'real_arm_branch':True}))
    print('PASS: real ARM worker success, SD faults, abort and final guards (17 cases)')


if __name__ == '__main__':
    main()
