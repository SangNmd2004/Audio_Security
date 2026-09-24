#include <stdio.h>
#include <stdint.h>
#include "ff.h"
#include "xil_cache.h"
#include "xparameters.h"
// Define Hardware Base Addresses (Phải khớp với cấu hình AXI Crossbar trong dut_top.v)
#define DMA_BASE_ADDR        0x40000000
#define ADPCM_EN_BASE_ADDR   0x40010000
#define AES_EN_BASE_ADDR     0x40020000
#define AES_DE_BASE_ADDR     0x40030000
#define ADPCM_DE_BASE_ADDR   0x40040000

// DMA Register Offsets (Tương thích với Xilinx AXI DMA Simple Mode)
#define MM2S_DMACR      (DMA_BASE_ADDR + 0x00)
#define MM2S_DMASR      (DMA_BASE_ADDR + 0x04)
#define MM2S_SA         (DMA_BASE_ADDR + 0x18)
#define MM2S_LENGTH     (DMA_BASE_ADDR + 0x28)

#define S2MM_DMACR      (DMA_BASE_ADDR + 0x30)
#define S2MM_DMASR      (DMA_BASE_ADDR + 0x34)
#define S2MM_DA         (DMA_BASE_ADDR + 0x48)
#define S2MM_LENGTH     (DMA_BASE_ADDR + 0x58)

// Hàm đọc/ghi thanh ghi phần cứng bằng Memory-Mapped I/O
#define HW_READ(addr)           (*((volatile uint32_t *)(addr)))
#define HW_WRITE(addr, data)    (*((volatile uint32_t *)(addr)) = (data))

// Memory buffers in DDR
#define TX_BUFFER_BASE      0x01000000
#define RX_BUFFER_BASE      0x01800000

// Thêm buffer trung gian cho DMA (32-bit)
#define TX_DMA_BUFFER_BASE  0x02000000
#define RX_DMA_BUFFER_BASE  0x02800000

uint8_t *TxBufferPtr = (uint8_t *)TX_BUFFER_BASE;
uint8_t *RxBufferPtr = (uint8_t *)RX_BUFFER_BASE;
uint32_t *TxDmaBuffer = (uint32_t *)TX_DMA_BUFFER_BASE;
uint32_t *RxDmaBuffer = (uint32_t *)RX_DMA_BUFFER_BASE;
#define MAX_FILE_SIZE       (16 * 1024 * 1024)

#define PIPELINE_LATENCY_BYTES 64 
#define AES_KEY_SIZE 16

static FATFS fatfs;

//---------------------------------------------------------
// DMA Controller (Bare-metal for Gowin/RISC-V)
//---------------------------------------------------------
int init_dma() {
    // Soft-Reset DMA channels
    HW_WRITE(MM2S_DMACR, 0x00000004); 
    HW_WRITE(S2MM_DMACR, 0x00000004); 

    // Wait for reset to finish (bit 2 clears to 0)
    while (HW_READ(MM2S_DMACR) & 0x00000004);
    while (HW_READ(S2MM_DMACR) & 0x00000004);

    // Xóa các cờ ngắt cũ (ghi 1 để xóa) trước khi bắt đầu
    HW_WRITE(MM2S_DMASR, 0x00007000); 
    HW_WRITE(S2MM_DMASR, 0x00007000);

    // Bật DMA (Run/Stop = 1), Tắt ngắt (Interrupts = 0)
    HW_WRITE(MM2S_DMACR, 0x00000001); 
    HW_WRITE(S2MM_DMACR, 0x00000001); 

    return 0;
}

int wait_for_dma_transfer(const char* name) {
    int timeout = 20000000;

    // Chờ cờ IOC_Irq (Interrupt on Complete) - Bit 12
    // Cờ này chỉ bật lên = 1 khi DMA đã THỰC SỰ CHUYỂN XONG DỮ LIỆU.
    // Điều này an toàn tuyệt đối so với việc check bit Idle.
    while (!(HW_READ(S2MM_DMASR) & 0x00001000) && timeout > 0) timeout--;

    if (timeout <= 0) {
        printf("LỖI: %s S2MM DMA Timeout / Bị treo!\r\n", name);
        printf("Trạng thái MM2S_SR: 0x%08x\r\n", HW_READ(MM2S_DMASR));
        printf("Trạng thái S2MM_SR: 0x%08x\r\n", HW_READ(S2MM_DMASR));
        printf("Số byte S2MM thực tế nhận được: %d bytes\r\n", HW_READ(S2MM_LENGTH));
        return -1;
    }
    return 0;
}

// Hàm parse WAV header động
int parse_wav_header(uint8_t *buffer, uint32_t max_size, uint32_t *data_offset, uint32_t *data_size) {
    if (buffer[0] != 'R' || buffer[1] != 'I' || buffer[2] != 'F' || buffer[3] != 'F') return -1;
    if (buffer[8] != 'W' || buffer[9] != 'A' || buffer[10] != 'V' || buffer[11] != 'E') return -1;

    uint32_t offset = 12;
    while (offset < max_size - 8) {
        uint32_t chunk_size = (buffer[offset+7] << 24) | (buffer[offset+6] << 16) | (buffer[offset+5] << 8) | buffer[offset+4];
        if (buffer[offset] == 'd' && buffer[offset+1] == 'a' && buffer[offset+2] == 't' && buffer[offset+3] == 'a') {
            *data_size = chunk_size;
            *data_offset = offset + 8;
            return 0;
        }
        offset += 8 + chunk_size;
    }
    return -1; 
}

// Hàm nạp AES key từ SD card
int load_aes_key_from_sd(uint32_t *key_buffer) {
    FIL fil;
    FRESULT f_res;
    UINT bytes_read;
    f_res = f_open(&fil, "aes_key.bin", FA_READ);
    if (f_res == FR_OK) {
        f_res = f_read(&fil, key_buffer, AES_KEY_SIZE, &bytes_read);
        f_close(&fil);
        if (f_res == FR_OK && bytes_read == AES_KEY_SIZE) {
            printf("Đã nạp khóa AES từ aes_key.bin thành công.\r\n");
            return 0;
        }
    }
    printf("CẢNH BÁO: Không thể đọc khóa. Sử dụng khóa mặc định!\r\n");
    key_buffer[0] = 0x12345678;
    key_buffer[1] = 0x12345678;
    key_buffer[2] = 0x12345678;
    key_buffer[3] = 0x12345678;
    return -1;
}

// Flush cache (Removed empty gowin_dcache_flush, using Xilinx API inline instead)

int main() {
    FIL fil_in;
    FRESULT f_res;
    UINT bytes_read;

    printf("\r\n--- Bắt đầu chạy Audio Pipeline trên Gowin RISC-V ---\r\n");

    if (init_dma() != 0) {
        printf("Lỗi: Không thể khởi tạo DMA\r\n");
        return -1;
    }
    printf("Khởi tạo DMA thành công!\r\n");

    f_res = f_mount(&fatfs, "0:/", 1);
    if (f_res != FR_OK) {
        printf("Lỗi: Không thể mount thẻ SD (Mã lỗi: %d)\r\n", f_res);
        return -1;
    }
    printf("Mount thẻ SD thành công!\r\n");

    f_res = f_open(&fil_in, "input.wav", FA_READ);
    if (f_res != FR_OK) {
        printf("Lỗi: Không thể mở file input.wav (Mã lỗi: %d)\r\n", f_res);
        return -1;
    }

    f_res = f_read(&fil_in, TxBufferPtr, MAX_FILE_SIZE, &bytes_read);
    if (f_res != FR_OK) {
        printf("Lỗi: Không thể đọc file input.wav\r\n");
        f_close(&fil_in);
        return -1;
    }
    printf("Đọc thành công %d bytes từ file input.wav\r\n", bytes_read);
    f_close(&fil_in);

    uint32_t wav_data_offset = 44;
    uint32_t wav_data_size = bytes_read > 44 ? bytes_read - 44 : 0;
    uint16_t num_channels = *(uint16_t *)(TxBufferPtr + 22); // Lấy số kênh từ header
    
    if (parse_wav_header(TxBufferPtr, bytes_read, &wav_data_offset, &wav_data_size) == 0) {
        printf("Tìm thấy Audio Data ở offset %d, kích thước %d bytes\r\n", wav_data_offset, wav_data_size);
    } else {
        printf("CẢNH BÁO: Không thể phân tích WAV header, dùng cấu hình mặc định (44 bytes).\r\n");
    }

    if (wav_data_offset + wav_data_size > bytes_read) {
         wav_data_size = bytes_read - wav_data_offset;
    }

    // TÍNH TOÁN LẠI SỐ MẪU VÀ CHUYỂN ĐỔI 16-BIT SANG 32-BIT CHO DMA
    uint32_t num_samples = wav_data_size / 2; // Số lượng mẫu 16-bit
    if (num_channels == 2) {
        num_samples = num_samples / 2; // Chỉ lấy số mẫu của kênh Left
    }
    
    // Padding để chia hết cho block AES (16 bytes = 4 words)
    uint32_t padded_samples = ((num_samples + 3) / 4) * 4;
    
    // Thêm các Word rỗng để đẩy hết dữ liệu còn kẹt trong Pipeline ra ngoài
    // Pipeline AES + ADPCM có độ trễ lớn, ta nhồi thêm 1024 words để chắc chắn đẩy hết data ra
    uint32_t latency_words = 1024; 
    uint32_t tx_dma_words = padded_samples + latency_words;
    
    int16_t *pcm_data = (int16_t *)(TxBufferPtr + wav_data_offset);

    for (uint32_t i = 0; i < num_samples; i++) {
        // Khối ADPCM Encoder (Matlab HDL Coder) khai báo đầu vào là sfix32_En20 ([-1.0, 1.0]).
        // 1.0 = 2^20 (1048576). Giá trị lớn nhất của 16-bit PCM là 32767.
        // Để 32767 map đúng thành 1.0 (1048576), ta phải nhân với 32 (dịch trái 5 bit).
        int16_t sample = (num_channels == 2) ? pcm_data[i * 2] : pcm_data[i];
        TxDmaBuffer[i] = (uint32_t)(((int32_t)sample) << 5); 
    }
    for (uint32_t i = num_samples; i < tx_dma_words; i++) {
        TxDmaBuffer[i] = 0;
    }

    uint32_t tx_transfer_bytes = tx_dma_words * 4; // Kích thước gửi qua DMA
    uint32_t rx_transfer_bytes = padded_samples * 4; // Kích thước nhận qua DMA

    // Đẩy dữ liệu âm thanh từ Cache xuống DDR RAM thực tế để DMA có thể đọc
    Xil_DCacheFlushRange((INTPTR)TxDmaBuffer, tx_transfer_bytes);

    printf("Khởi tạo cấu hình Hardware IPs...\r\n");
    // Nạp Khóa AES
    uint32_t aes_key[4];
    load_aes_key_from_sd(aes_key);
    for (int i = 0; i < 4; i++) {
        HW_WRITE(AES_EN_BASE_ADDR + (i * 4), aes_key[i]); // Encrypt
        HW_WRITE(AES_DE_BASE_ADDR + (i * 4), aes_key[i]); // Decrypt
    }

    // Cấu hình kích thước gói (Packet Size) cho khối ADPCM Decoder
    // Đơn vị đếm là WORD (32-bit), số word đầu ra của Decoder ta chỉ cần chính xác padded_samples
    HW_WRITE(ADPCM_DE_BASE_ADDR + 0x08, padded_samples);
    
    printf("Bắt đầu kích hoạt DMA...\r\n");
    // S2MM (Nhận - Địa chỉ đích)
    HW_WRITE(S2MM_DA, (uint32_t)RxDmaBuffer);
    HW_WRITE(S2MM_LENGTH, rx_transfer_bytes);

    // MM2S (Truyền - Địa chỉ nguồn)
    HW_WRITE(MM2S_SA, (uint32_t)TxDmaBuffer);
    HW_WRITE(MM2S_LENGTH, tx_transfer_bytes);

    if (wait_for_dma_transfer("Xử lý Audio") != 0) {
        return -1;
    }
    printf("DMA nhận dữ liệu hoàn tất!\r\n");

    // Hủy Cache cũ của vùng nhớ Rx
    Xil_DCacheInvalidateRange((INTPTR)RxDmaBuffer, rx_transfer_bytes);

    // CHUYỂN ĐỔI TỪ SFIX32_EN20 CỦA HARDWARE VỀ LẠI 16-BIT PCM
    int16_t *pcm_out = (int16_t *)(RxBufferPtr + wav_data_offset);
    
    printf("--- CHẨN ĐOÁN DỮ LIỆU DMA (10 mẫu đầu) ---\r\n");
    for (int k = 0; k < 10; k++) {
        printf("Mẫu %d: TX = 0x%08X, RX = 0x%08X\r\n", k, TxDmaBuffer[k], RxDmaBuffer[k]);
    }
    printf("-----------------------------------------\r\n");

    for (uint32_t i = 0; i < num_samples; i++) {
        // Hardware xuất ra định dạng sfix32_En20 mang biên độ [-1.0, 1.0] (tương đương [-2^20, 2^20])
        // Ta cần chia lại cho 32 (Dịch phải 5 bit) để đưa về scale của 16-bit PCM ([-32768, 32767])
        int32_t raw_val = (int32_t)RxDmaBuffer[i];
        int32_t pcm_val = raw_val >> 5;
        
        // Cắt giá trị (Clipping) để chống tràn số nếu có nhiễu vượt biên
        if (pcm_val > 32767) pcm_val = 32767;
        if (pcm_val < -32768) pcm_val = -32768;
        
        if (num_channels == 2) {
            pcm_out[i * 2] = (int16_t)pcm_val;      // Ghi Left
            pcm_out[i * 2 + 1] = (int16_t)pcm_val;  // Ghi Right (Mix mono vào cả 2 tai)
        } else {
            pcm_out[i] = (int16_t)pcm_val;
        }
    }
    
    // Copy lại WAV Header vì RxBufferPtr có thể bị ghi đè hoặc chưa có
    for (uint32_t i = 0; i < wav_data_offset; i++) {
        RxBufferPtr[i] = TxBufferPtr[i];
    }

    // Mở file output.wav để ghi
    FIL fil_out;
    f_res = f_open(&fil_out, "0:/output.wav", FA_WRITE | FA_CREATE_ALWAYS);
    if (f_res != FR_OK) {
        printf("LỖI: Không thể tạo file output.wav\r\n");
        return -1;
    }

    uint32_t out_size = wav_data_offset + (num_samples * (num_channels == 2 ? 4 : 2));

    // BẮT BUỘC: Flush vùng nhớ RxBufferPtr từ Cache xuống RAM
    // Vì thư viện xilffs trên Zynq sử dụng SDIO DMA để ghi thẻ SD!
    // Nếu không Flush, SD DMA sẽ đọc dữ liệu rác (toàn số 0) từ RAM vật lý thay vì Cache.
    Xil_DCacheFlushRange((INTPTR)RxBufferPtr, out_size);

    uint32_t bytes_written;
    f_res = f_write(&fil_out, RxBufferPtr, out_size, &bytes_written);
    if (f_res != FR_OK || bytes_written != out_size) {
        printf("Lỗi: Ghi file output.wav (Ghi được %d/%d bytes)\r\n", bytes_written, out_size);
    } else {
        printf("Ghi thành công %d bytes ra file output.wav\r\n", bytes_written);
    }
    f_close(&fil_out);

    printf("--- Hoàn thành chương trình ---\r\n");
    return 0;
}
