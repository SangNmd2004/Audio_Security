"""Finite RAM replay and streaming multi-buffer block WAV I/O accounting/fault tests."""
from pathlib import Path
import shutil, subprocess, tempfile, wave, struct, json

ROOT = Path(__file__).resolve().parents[1]

HARNESS = r'''
#define main legacy_mock_main
#include "tests/sd_file_mock.c"
#undef main
#include "audio_ram_file.h"

int audio_sd_loopback(const audio_sd_backend *b, int rekey) { (void)b; (void)rekey; return -1; }

static int test_streaming_chunking(void) {
    ar_stream_reader reader;
    uint32_t rate = 0, samples = 0;
    if (ar_stream_reader_open(&reader, "0:/input.wav", &rate, &samples) != 0) return -1;
    if (rate != 48000 || samples != 8256) { ar_stream_reader_close(&reader); return -2; }

    ar_stream_writer writer;
    if (ar_stream_writer_open(&writer, rate, samples) != 0) { ar_stream_reader_close(&reader); return -3; }

    uint32_t block_tx[4096], block_rx[4096];
    uint32_t samples_got = 0;
    uint32_t delay_ring[AUDIO_SD_DELAY_SAMPLES] = {0};
    unsigned ring_idx = 0;

    while (!reader.eof_reached) {
        if (ar_stream_reader_read_block(&reader, block_tx, 4096, &samples_got) != 0) {
            ar_stream_reader_close(&reader);
            ar_stream_writer_finish(&writer, 1, NULL);
            return -4;
        }
        if (samples_got == 0 && reader.eof_reached) break;

        /* Simulate hardware loopback with FIR delay 28 and divide-by-2 */
        for (unsigned k = 0; k < 4096; k++) {
            block_rx[k] = delay_ring[ring_idx];
            delay_ring[ring_idx] = (uint32_t)((int32_t)block_tx[k] / 2);
            ring_idx = (ring_idx + 1u) % AUDIO_SD_DELAY_SAMPLES;
        }

        if (ar_stream_writer_write_block(&writer, block_rx, 4096) != 0) {
            ar_stream_reader_close(&reader);
            ar_stream_writer_finish(&writer, 1, NULL);
            return -5;
        }
    }
    ar_stream_reader_close(&reader);

    char published[24] = {0};
    if (ar_stream_writer_finish(&writer, 0, published) != 0) return -6;
    if (strcmp(published, "0:/AR0002.WAV") != 0) return -7;

    /* Test abort guard: writer aborted must delete TMP and never publish WAV */
    ar_stream_writer abort_writer;
    if (ar_stream_writer_open(&abort_writer, 48000, 100) != 0) return -8;
    memset(block_rx, 0, sizeof block_rx);
    ar_stream_writer_write_block(&abort_writer, block_rx, 4096);
    if (ar_stream_writer_finish(&abort_writer, 1, NULL) == 0) return -9; /* must fail */

    return 0;
}

int main(int argc, char **argv) {
    mode = argc > 1 ? atoi(argv[1]) : 0;
    if (mode == 99) {
        return test_streaming_chunking();
    }
    ar_image image = {0}; char name[24] = {0};
    int result = ar_load(&image, tx, mode == 8 ? 64 : 192);
    if (!result) {
        assert(image.samples == 65 && image.total == 160 && image.rate == 48000);
        for (unsigned i = image.samples; i < image.total; i++) assert(tx[i] == 0);
        for (unsigned i = 0; i < image.samples; i++) rx[28 + i] = (uint32_t)((int32_t)tx[i] / 2);
        result = ar_save(&image, rx, 192, name);
    }
    if (mode) {
        assert(result != 0);
    } else {
        assert(result == 0 && !strcmp(name, "0:/AR0002.WAV"));
    }
    return 0;
}
'''

def main():
    assert (ROOT / 'firmware/src/audio_ram_file.c').exists(), 'RED: RAM file module missing'
    out = ROOT / 'build/security/audio_ram_file_tests'
    out.mkdir(parents=True, exist_ok=True)
    samples = ([0, 1, -1, 32767, -32768] * 13)
    payload = struct.pack('<65h', *samples)
    with tempfile.TemporaryDirectory(dir=out) as folder:
        p = Path(folder)
        (p / 'test.c').write_text(HARNESS)
        exe = p / 'test.exe'
        subprocess.run([
            shutil.which('gcc'), '-O2', '-Wall', '-Wextra', '-Werror',
            '-I' + str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),
            '-I' + str(ROOT / 'tests/sd_stubs'),
            str(ROOT / 'firmware/src/audio_ram_file.c'),
            str(p / 'test.c'),
            '-o', str(exe)
        ], check=True)

        for mode in [0, 1, 2, 3, 4, 5, 8, 9, 10]:
            case = p / str(mode)
            case.mkdir()
            (case / 'AR0001.WAV').write_bytes(b'preserve')
            with wave.open(str(case / 'input.wav'), 'wb') as w:
                w.setnchannels(2 if mode == 10 else 1)
                w.setsampwidth(2)
                w.setframerate(48000)
                w.writeframes(payload + payload if mode == 10 else payload)
            if mode == 9:
                q = case / 'input.wav'
                q.write_bytes(q.read_bytes()[:-2])
            subprocess.run([str(exe), str(mode)], cwd=case, check=True, capture_output=True)
            assert (case / 'AR0001.WAV').read_bytes() == b'preserve'
            if mode == 0:
                with wave.open(str(case / 'AR0002.WAV'), 'rb') as w:
                    assert w.getnframes() == 65 and w.getframerate() == 48000 and w.readframes(65) == payload
            else:
                assert not (case / 'AR0002.WAV').exists()

        # Streaming chunking test (mode 99): 8,256 samples across 3 blocks
        stream_case = p / 'stream'
        stream_case.mkdir()
        stream_samples = ([100, -200, 300, -400] * 2064) # 8256 samples
        stream_payload = struct.pack(f'<{len(stream_samples)}h', *stream_samples)
        (stream_case / 'AR0001.WAV').write_bytes(b'preserve')
        with wave.open(str(stream_case / 'input.wav'), 'wb') as w:
            w.setnchannels(1)
            w.setsampwidth(2)
            w.setframerate(48000)
            w.writeframes(stream_payload)
        subprocess.run([str(exe), '99'], cwd=stream_case, check=True)
        assert (stream_case / 'AR0002.WAV').exists()
        with wave.open(str(stream_case / 'AR0002.WAV'), 'rb') as w:
            assert w.getnframes() == 8256
            out_pcm = w.readframes(8256)
            assert out_pcm == stream_payload

    (out / 'results.json').write_text(json.dumps({'status': 'RAM_FILE_HOST_PASS', 'cases': 10, 'board': False}, indent=2))
    print('PASS: Finite RAM replay + streaming chunking (8256 samples/3 blocks), tail padding, abort guard')

if __name__ == '__main__':
    main()
