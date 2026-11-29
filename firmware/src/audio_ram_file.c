#include "audio_ram_file.h"
#include "audio_sd_loopback.h"
#include "ff.h"
#include <stdio.h>
#include <string.h>

static FATFS filesystem;
static uint8_t scratch[4096] __attribute__((aligned(32)));

static uint32_t le32(const uint8_t *p) { return p[0] | (uint32_t)p[1]<<8 | (uint32_t)p[2]<<16 | (uint32_t)p[3]<<24; }
static uint16_t le16(const uint8_t *p) { return (uint16_t)(p[0] | (uint16_t)p[1]<<8); }
static void put32(uint8_t *p, uint32_t v) { for (unsigned i = 0; i < 4; i++) p[i] = (uint8_t)(v >> (8 * i)); }

static uint32_t crc_update(uint32_t c, const uint8_t *p, uint32_t n) {
    while (n--) {
        c ^= *p++;
        for (unsigned b = 0; b < 8; b++) c = (c >> 1) ^ ((0u - (c & 1u)) & 0xedb88320u);
    }
    return c;
}

static int read_exact(FIL *f, void *p, UINT n) {
    UINT got = 0;
    return f_read(f, p, n, &got) == FR_OK && got == n ? 0 : -1;
}

static int write_exact(FIL *f, const void *p, UINT n) {
    UINT got = 0;
    return f_write(f, p, n, &got) == FR_OK && got == n ? 0 : -1;
}

static void header(uint8_t h[44], uint32_t rate, uint32_t bytes) {
    memset(h, 0, 44); memcpy(h, "RIFF", 4); put32(h + 4, bytes + 36); memcpy(h + 8, "WAVEfmt ", 8);
    put32(h + 16, 16); h[20] = 1; h[22] = 1; put32(h + 24, rate); put32(h + 28, rate * 2); h[32] = 2; h[34] = 16;
    memcpy(h + 36, "data", 4); put32(h + 40, bytes);
}

static int parse(FIL *f, ar_image *i, uint32_t capacity) {
    uint8_t h[24]; uint32_t data = 0, bytes = 0, pos = 12; int fmt = 0;
    if (read_exact(f, h, 12) || memcmp(h, "RIFF", 4) || memcmp(h + 8, "WAVE", 4)) return -1;
    uint64_t end = (uint64_t)le32(h + 4) + 8;
    if (end > f_size(f) || end < 12 || end > UINT32_MAX) return -1;
    while ((uint64_t)pos + 8 <= end) {
        if (f_lseek(f, pos) != FR_OK || read_exact(f, h, 8)) return -1;
        uint32_t n = le32(h + 4); uint64_t next = (uint64_t)pos + 8 + n + (n & 1u);
        if (next > end) return -1;
        if (!memcmp(h, "fmt ", 4)) {
            if (fmt || n < 16 || read_exact(f, h, 16)) return -1;
            i->rate = le32(h + 4);
            if (le16(h) != 1 || le16(h + 2) != 1 || le16(h + 12) != 2 || le16(h + 14) != 16 ||
                !i->rate || i->rate > 384000 || le32(h + 8) != i->rate * 2) return -1;
            fmt = 1;
        } else if (!memcmp(h, "data", 4)) {
            if (data || !n || (n & 1u)) return -1;
            data = pos + 8; bytes = n;
        }
        pos = (uint32_t)next;
    }
    if (!fmt || !data || pos != end) return -1;
    i->samples = bytes / 2u;
    if (capacity && (capacity < 96 || i->samples > capacity - 95u)) return -1;
    i->total = (i->samples + AUDIO_SD_TAIL_SAMPLES + 31u) & ~31u;
    return (!capacity || i->total <= capacity) && f_lseek(f, data) == FR_OK ? 0 : -1;
}

int ar_load(ar_image *image, uint32_t *tx, uint32_t capacity) {
    FIL f; int opened = 0, result = -1; ar_image next = {0}; uint32_t crc = ~0u;
    if (!image || !tx || capacity > AR_CAPACITY_WORDS || f_mount(&filesystem, "0:/", 1) != FR_OK) return -1;
    if (f_open(&f, "0:/input.wav", FA_READ) != FR_OK) goto done;
    opened = 1; if (parse(&f, &next, capacity)) goto done;
    for (uint32_t base = 0; base < next.samples;) {
        uint32_t n = next.samples - base; if (n > sizeof scratch / 2) n = sizeof scratch / 2;
        if (read_exact(&f, scratch, (UINT)(n * 2))) goto done;
        crc = crc_update(crc, scratch, n * 2);
        for (uint32_t k = 0; k < n; k++) tx[base + k] = (uint32_t)((int32_t)(int16_t)le16(scratch + 2 * k) * 32);
        base += n;
    }
    for (uint32_t k = next.samples; k < next.total; k++) tx[k] = 0;
    if (f_close(&f) != FR_OK) { opened = 0; goto done; } opened = 0;
    next.input_crc32 = ~crc; *image = next; result = 0;
done:
    if (opened) (void)f_close(&f);
    (void)f_mount(NULL, "0:/", 0); return result;
}

int ar_save(ar_image *i, const uint32_t *rx, uint32_t capacity, char name[24]) {
    FIL f; FILINFO info; int opened = 0, result = -1; uint8_t h[44], actual[44];
    char temp[24] = {0}, final[24] = {0}; uint32_t crc = ~0u, verify = ~0u, clips = 0;
    if (!i || !rx || !name || !i->samples || i->total > capacity || capacity > AR_CAPACITY_WORDS ||
       (uint64_t)i->samples + AUDIO_SD_DELAY_SAMPLES > i->total) return -1;
    name[0] = 0; if (f_mount(&filesystem, "0:/", 1) != FR_OK) return -1;
    for (unsigned id = 1; id <= 9999; id++) {
        snprintf(temp, sizeof temp, "0:/AR%04u.TMP", id); snprintf(final, sizeof final, "0:/AR%04u.WAV", id);
        FRESULT a = f_stat(temp, &info), b = f_stat(final, &info);
        if (a == FR_NO_FILE && b == FR_NO_FILE) break;
        if ((a != FR_OK && a != FR_NO_FILE) || (b != FR_OK && b != FR_NO_FILE) || id == 9999) goto done;
    }
    if (f_open(&f, temp, FA_WRITE | FA_CREATE_NEW) != FR_OK) goto done;
    opened = 1; header(h, i->rate, i->samples * 2);
    if (write_exact(&f, h, 44)) goto done;
    for (uint32_t base = 0; base < i->samples;) {
        uint32_t n = i->samples - base; if (n > sizeof scratch / 2) n = sizeof scratch / 2;
        for (uint32_t k = 0; k < n; k++) {
            int64_t raw = (int32_t)rx[AUDIO_SD_DELAY_SAMPLES + base + k];
            int64_t v = raw >= 0 ? raw / AUDIO_SD_PCM_DIVISOR : -((-raw + AUDIO_SD_PCM_DIVISOR - 1u) / AUDIO_SD_PCM_DIVISOR);
            if (v > 32767) { v = 32767; clips++; } if (v < -32768) { v = -32768; clips++; }
            uint16_t s = (uint16_t)(int16_t)v; scratch[2 * k] = (uint8_t)s; scratch[2 * k + 1] = (uint8_t)(s >> 8);
        }
        crc = crc_update(crc, scratch, n * 2);
        if (write_exact(&f, scratch, (UINT)(n * 2))) goto done;
        base += n;
    }
    if (f_sync(&f) != FR_OK) goto done;
    if (f_close(&f) != FR_OK) { opened = 0; goto done; } opened = 0;
    if (f_open(&f, temp, FA_READ) != FR_OK) goto done;
    opened = 1;
    if (f_size(&f) != (uint64_t)i->samples * 2 + 44 || read_exact(&f, actual, 44) || memcmp(h, actual, 44)) goto done;
    for (uint32_t left = i->samples * 2; left;) {
        UINT n = left > sizeof scratch ? sizeof scratch : left;
        if (read_exact(&f, scratch, n)) goto done;
        verify = crc_update(verify, scratch, n); left -= n;
    }
    if (f_close(&f) != FR_OK) { opened = 0; goto done; } opened = 0;
    if (crc != verify || f_rename(temp, final) != FR_OK) goto done;
    i->output_crc32 = ~crc; i->clips = clips; memcpy(name, final, sizeof final); result = 0;
done:
    if (opened) (void)f_close(&f);
    (void)f_mount(NULL, "0:/", 0); return result;
}

/* --- Streaming WAV Chunk Reader / Writer (TASK-015) --- */

int ar_stream_reader_open(ar_stream_reader *r, const char *path, uint32_t *rate, uint32_t *samples) {
    if (!r || !path) return -1;
    memset(r, 0, sizeof(*r));
    if (f_open(&r->file, path, FA_READ) != FR_OK) return -1;
    ar_image img = {0};
    if (parse(&r->file, &img, 0)) { (void)f_close(&r->file); return -1; }
    r->total_samples = img.samples;
    r->sample_rate = img.rate;
    r->is_open = 1;
    r->input_crc = ~0u;
    if (rate) *rate = r->sample_rate;
    if (samples) *samples = r->total_samples;
    return 0;
}

int ar_stream_reader_read_block(ar_stream_reader *r, uint32_t *tx_buf, uint32_t buf_words, uint32_t *samples_in_block) {
    if (!r || !r->is_open || !tx_buf || !buf_words) return -1;
    if (r->eof_reached) {
        memset(tx_buf, 0, buf_words * 4);
        if (samples_in_block) *samples_in_block = 0;
        return 0;
    }
    uint32_t left = r->total_samples - r->samples_read;
    uint32_t n = left > buf_words ? buf_words : left;
    for (uint32_t base = 0; base < n;) {
        uint32_t chunk = n - base;
        if (chunk > sizeof scratch / 2) chunk = sizeof scratch / 2;
        if (read_exact(&r->file, scratch, (UINT)(chunk * 2))) return -1;
        r->input_crc = crc_update(r->input_crc, scratch, chunk * 2);
        for (uint32_t k = 0; k < chunk; k++) {
            tx_buf[base + k] = (uint32_t)((int32_t)(int16_t)le16(scratch + 2 * k) * 32);
        }
        base += chunk;
    }
    for (uint32_t k = n; k < buf_words; k++) tx_buf[k] = 0;
    r->samples_read += n;
    if (r->samples_read >= r->total_samples) r->eof_reached = 1;
    if (samples_in_block) *samples_in_block = n;
    return 0;
}

int ar_stream_reader_close(ar_stream_reader *r) {
    if (r && r->is_open) {
        FRESULT result = f_close(&r->file);
        r->close_error = result != FR_OK;
        r->is_open = 0;
        r->input_crc = ~r->input_crc;
        return result == FR_OK ? 0 : -1;
    }
    return 0;
}

int ar_stream_writer_open(ar_stream_writer *w, uint32_t sample_rate, uint32_t expected_samples) {
    if (!w || !expected_samples) return -1;
    FILINFO info;
    memset(w, 0, sizeof(*w));
    for (unsigned id = 1; id <= 9999; id++) {
        snprintf(w->temp_name, sizeof w->temp_name, "0:/AR%04u.TMP", id);
        snprintf(w->final_name, sizeof w->final_name, "0:/AR%04u.WAV", id);
        FRESULT a = f_stat(w->temp_name, &info), b = f_stat(w->final_name, &info);
        if (a == FR_NO_FILE && b == FR_NO_FILE) break;
        if ((a != FR_OK && a != FR_NO_FILE) || (b != FR_OK && b != FR_NO_FILE) || id == 9999) return -1;
    }
    if (f_open(&w->file, w->temp_name, FA_WRITE | FA_CREATE_NEW) != FR_OK) return -1;
    w->is_open = 1;
    w->sample_rate = sample_rate;
    w->expected_samples = expected_samples;
    w->output_crc = ~0u;
    uint8_t h[44];
    header(h, sample_rate, expected_samples * 2);
    if (write_exact(&w->file, h, 44)) {
        (void)f_close(&w->file);
        w->is_open = 0;
        (void)f_unlink(w->temp_name);
        return -1;
    }
    return 0;
}

int ar_stream_writer_write_block(ar_stream_writer *w, const uint32_t *rx_buf, uint32_t buf_words) {
    if (!w || !w->is_open || !rx_buf || !buf_words) return -1;
    uint32_t scratch_idx = 0;
    for (uint32_t k = 0; k < buf_words; k++) {
        if (w->delay_skipped < AUDIO_SD_DELAY_SAMPLES) {
            w->delay_skipped++;
            continue;
        }
        if (w->samples_written >= w->expected_samples) break;
        int64_t raw = (int32_t)rx_buf[k];
        int64_t v = raw >= 0 ? raw / AUDIO_SD_PCM_DIVISOR : -((-raw + AUDIO_SD_PCM_DIVISOR - 1u) / AUDIO_SD_PCM_DIVISOR);
        if (v > 32767) { v = 32767; w->clips++; }
        if (v < -32768) { v = -32768; w->clips++; }
        uint16_t s = (uint16_t)(int16_t)v;
        scratch[scratch_idx++] = (uint8_t)s;
        scratch[scratch_idx++] = (uint8_t)(s >> 8);
        if (scratch_idx >= sizeof scratch) {
            w->output_crc = crc_update(w->output_crc, scratch, scratch_idx);
            if (write_exact(&w->file, scratch, scratch_idx)) return -1;
            scratch_idx = 0;
        }
        w->samples_written++;
    }
    if (scratch_idx > 0) {
        w->output_crc = crc_update(w->output_crc, scratch, scratch_idx);
        if (write_exact(&w->file, scratch, scratch_idx)) return -1;
    }
    return 0;
}

int ar_stream_writer_finish(ar_stream_writer *w, int abort_flag, char published_name[24]) {
    if (published_name) published_name[0] = 0;
    if (!w || !w->is_open) return -1;
    FRESULT synced = f_sync(&w->file), closed = f_close(&w->file);
    w->close_error = closed != FR_OK;
    w->is_open = 0;
    if (abort_flag || synced != FR_OK || closed != FR_OK || w->samples_written != w->expected_samples) {
        (void)f_unlink(w->temp_name);
        return -1;
    }
    FIL vf;
    if (f_open(&vf, w->temp_name, FA_READ) != FR_OK) {
        (void)f_unlink(w->temp_name);
        return -1;
    }
    uint8_t actual_h[44], expected_h[44];
    header(expected_h, w->sample_rate, w->expected_samples * 2);
    if (f_size(&vf) != (uint64_t)w->expected_samples * 2 + 44 || read_exact(&vf, actual_h, 44) ||
        memcmp(actual_h, expected_h, sizeof actual_h)) {
        (void)f_close(&vf);
        (void)f_unlink(w->temp_name);
        return -1;
    }
    uint32_t verify = ~0u;
    for (uint32_t left = w->expected_samples * 2; left;) {
        UINT n = left > sizeof scratch ? sizeof scratch : left;
        if (read_exact(&vf, scratch, n)) {
            (void)f_close(&vf);
            (void)f_unlink(w->temp_name);
            return -1;
        }
        verify = crc_update(verify, scratch, n);
        left -= n;
    }
    closed = f_close(&vf);
    w->close_error |= closed != FR_OK;
    if (closed != FR_OK || verify != w->output_crc || f_rename(w->temp_name, w->final_name) != FR_OK) {
        (void)f_unlink(w->temp_name);
        return -1;
    }
    w->output_crc = ~w->output_crc;
    if (published_name) memcpy(published_name, w->final_name, 24);
    return 0;
}
