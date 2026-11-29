#ifndef AUDIO_RAM_FILE_H
#define AUDIO_RAM_FILE_H
#include <stdint.h>
#include "ff.h"

#define AR_CAPACITY_WORDS UINT32_C(2097152) /* 8 MiB, bounded before the next DMA region. */
#define AR_STREAM_BLOCK_SAMPLES 4096u

typedef struct {
    uint32_t samples, total, rate, input_crc32, output_crc32, clips;
} ar_image;

/* Finite RAM Replay: FATFS is mounted only during these finite calls. */
int ar_load(ar_image *image, uint32_t *tx, uint32_t capacity);
int ar_save(ar_image *image, const uint32_t *rx, uint32_t capacity, char name[24]);

/* Streaming WAV chunk reader (TASK-015 for FreeRTOS worker) */
typedef struct {
    FIL file;
    uint32_t total_samples;
    uint32_t samples_read;
    uint32_t sample_rate;
    uint32_t input_crc;
    int is_open;
    int eof_reached;
    int close_error;
} ar_stream_reader;

/* Streaming WAV chunk writer (TASK-015 for FreeRTOS worker) */
typedef struct {
    FIL file;
    uint32_t expected_samples;
    uint32_t samples_written;
    uint32_t sample_rate;
    uint32_t delay_skipped;
    uint32_t clips;
    uint32_t output_crc;
    char temp_name[24];
    char final_name[24];
    int is_open;
    int close_error;
} ar_stream_writer;

int ar_stream_reader_open(ar_stream_reader *r, const char *path, uint32_t *rate, uint32_t *samples);
int ar_stream_reader_read_block(ar_stream_reader *r, uint32_t *tx_buf, uint32_t buf_words, uint32_t *samples_in_block);
int ar_stream_reader_close(ar_stream_reader *r);

int ar_stream_writer_open(ar_stream_writer *w, uint32_t sample_rate, uint32_t expected_samples);
int ar_stream_writer_write_block(ar_stream_writer *w, const uint32_t *rx_buf, uint32_t buf_words);
int ar_stream_writer_finish(ar_stream_writer *w, int abort_flag, char published_name[24]);

#endif
