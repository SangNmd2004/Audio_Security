"""Exercise the production streaming writer against FatFs failures."""
from pathlib import Path
import json
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
HARNESS = r'''
#define main legacy_mock_main
#define f_close mock_close
#define f_read mock_read
#include "tests/sd_file_mock.c"
#undef f_read
#undef f_close
#undef main
#include "audio_ram_file.h"
static int closes;
FRESULT f_close(FIL *f) {
    int output = !f->input;
    FRESULT res = mock_close(f);
    if (output) closes++;
    return (mode == 20 && closes == 1) || (mode == 21 && closes == 2) ? FR_DISK_ERR : res;
}
FRESULT f_read(FIL *f, void *p, UINT n, UINT *got) {
    FRESULT res = mock_read(f, p, n, got);
    if (mode == 22 && !f->input && n == 44 && *got) ((char *)p)[0] ^= 1;
    return res;
}
int audio_sd_loopback(const audio_sd_backend *b, int rekey_) { (void)b; (void)rekey_; return -1; }
int main(int argc, char **argv) {
    mode = argc > 1 ? atoi(argv[1]) : 0;
    ar_stream_writer w;
    char published[24] = "untrusted";
    uint32_t data[4096] = {0};
    assert(ar_stream_writer_open(&w, 48000, 100) == 0);
    assert(ar_stream_writer_write_block(&w, data, 4096) == 0);
    int res = ar_stream_writer_finish(&w, mode == 30, published);
    assert(!w.is_open);
    if (mode) { assert(res != 0); assert(!published[0]); }
    else { assert(res == 0); assert(!strcmp(published, "0:/AR0001.WAV")); }
    return 0;
}
'''


def main():
    out = ROOT / 'build/security/stream_file_faults'
    out.mkdir(parents=True, exist_ok=True)
    cases = [0, 3, 4, 5, 20, 21, 22, 30]
    with tempfile.TemporaryDirectory(dir=out) as folder:
        p = Path(folder)
        (p / 'test.c').write_text(HARNESS)
        exe = p / 'test.exe'
        subprocess.run([shutil.which('gcc'), '-O2', '-Wall', '-Wextra', '-Werror',
                        '-I' + str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'), '-I' + str(ROOT / 'tests/sd_stubs'),
                        str(ROOT / 'firmware/src/audio_ram_file.c'), str(p / 'test.c'), '-o', str(exe)], check=True)
        for mode in cases:
            case = p / str(mode)
            case.mkdir()
            result = subprocess.run([str(exe), str(mode)], cwd=case, capture_output=True)
            assert result.returncode == 0, (mode, result.stderr.decode(errors='replace'))
            assert (case / 'AR0001.WAV').exists() == (mode == 0)
            assert not list(case.glob('*.TMP')), mode
    (out / 'results.json').write_text(json.dumps({'status': 'HOST_PASS', 'cases': cases}))
    print('PASS: streaming writer sync/close/readback/header/rename/abort faults (8 cases)')


if __name__ == '__main__':
    main()
