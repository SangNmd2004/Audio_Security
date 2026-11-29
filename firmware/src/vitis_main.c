#include <stdio.h>
#include <stdint.h>
#include "ff.h"
#include "xil_cache.h"
#include "xparameters.h"
#include "sleep.h"
#include "api.h"

// Define Hardware Base Addresses (Phải khớp với cấu hình AXI Crossbar trong dut_top.v)
#define DMA_BASE_ADDR        0x40000000
#define ADPCM_EN_BASE_ADDR   0x40010000
#define AES_EN_BASE_ADDR     0x40020000
#define AES_DE_BASE_ADDR     0x40030000
#define ADPCM_DE_BASE_ADDR   0x40040000

// ĐỊA CHỈ AXI CỦA FREQ_SWEEPER (Bạn hãy kiểm tra trong file xparameters.h
// của Vitis xem Vivado đã cấp địa chỉ nào cho nó. Thường là 0x43C00000)
#define FREQ_SWEEPER_BASE_ADDR 0x43C00000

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

// Prototypes
int init_dma(void);
uint32_t calc_ftw(uint32_t freq_hz);

// Hàm tính FTW
uint32_t calc_ftw(uint32_t freq_hz) {
    return (uint32_t)(((unsigned long long)freq_hz * 4294967296ULL) / 200000000);
}

// --- DỮ LIỆU ẢO ĐỂ LỪA BỘ MIXER ---
#define FAKE_SAMPLES 1024
int32_t fake_audio[FAKE_SAMPLES];

void pump_fake_audio_for_ila() {
    printf(">> Dang bom am thanh ao bang DMA de soi ILA (Khoang vai giay)...\r\n");
    for(int i = 0; i < FAKE_SAMPLES; i++) {
        fake_audio[i] = 10000; 
    }
    Xil_DCacheFlushRange((UINTPTR)fake_audio, FAKE_SAMPLES * sizeof(int32_t));

    for(int k = 0; k < 1000; k++) {
        init_dma();
        
        // Cấu hình AES và ADPCM (Bắt buộc để thông đường ống)
        for (int i = 0; i < 4; i++) {
            HW_WRITE(AES_EN_BASE_ADDR + (i * 4), 0x12345678);
            HW_WRITE(AES_DE_BASE_ADDR + (i * 4), 0x12345678);
        }
        HW_WRITE(ADPCM_DE_BASE_ADDR + 0x08, FAKE_SAMPLES);
        
        // Mở van cống xả (S2MM) để dữ liệu có chỗ thoát, không bị kẹt
        HW_WRITE(S2MM_DA, (uint32_t)RxDmaBuffer);
        HW_WRITE(S2MM_LENGTH, FAKE_SAMPLES * sizeof(int32_t));
        
        // Bơm nước vào (MM2S)
        HW_WRITE(MM2S_SA, (uint32_t)fake_audio);
        HW_WRITE(MM2S_LENGTH, FAKE_SAMPLES * sizeof(int32_t));
        
        int timeout = 2000000;
        while (!(HW_READ(MM2S_DMASR) & 0x00000002) && timeout > 0) { timeout--; }
        if (timeout <= 0) {
            printf(">> [CANH BAO]: Cap AXI-Stream bi ket (Khong co TREADY)!\r\n");
            break;
        }
    }
    printf(">> Da bom xong! Moi ban chon chuc nang tiep theo.\r\n");
}
#define MAX_FILE_SIZE       (16 * 1024 * 1024)

#define PIPELINE_LATENCY_BYTES 64
#define AES_KEY_SIZE 16

static FATFS fatfs;
extern char inbyte(void); // Hàm chặn lấy ký tự từ bàn phím qua UART

//---------------------------------------------------------
// DMA Controller
//---------------------------------------------------------
int init_dma() {
    HW_WRITE(MM2S_DMACR, 0x00000004);
    HW_WRITE(S2MM_DMACR, 0x00000004);
    while (HW_READ(MM2S_DMACR) & 0x00000004);
    while (HW_READ(S2MM_DMACR) & 0x00000004);
    HW_WRITE(MM2S_DMASR, 0x00007000);
    HW_WRITE(S2MM_DMASR, 0x00007000);
    HW_WRITE(MM2S_DMACR, 0x00000001);
    HW_WRITE(S2MM_DMACR, 0x00000001);
    return 0;
}

int wait_for_dma_transfer(const char* name) {
    int timeout = 20000000;
    while (!(HW_READ(S2MM_DMASR) & 0x00001000) && timeout > 0) timeout--;
    if (timeout <= 0) {
        printf("LỖI: %s S2MM DMA Timeout!\r\n", name);
        printf("Trạng thái MM2S_SR: 0x%08x\r\n", HW_READ(MM2S_DMASR));
        printf("Trạng thái S2MM_SR: 0x%08x\r\n", HW_READ(S2MM_DMASR));
        printf("S2MM yêu cầu nhận: %d bytes\r\n", HW_READ(DMA_BASE_ADDR + 0x58)); // S2MM_LENGTH
        return -1;
    }
    return 0;
}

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

//---------------------------------------------------------
// ML-KEM-768 & HITLESS REKEYING LOGIC
//---------------------------------------------------------
uint32_t current_epoch = 0;

void setup_mlkem_and_trigger_fpga() {
    static uint8_t pk[PQCLEAN_MLKEM768_CLEAN_CRYPTO_PUBLICKEYBYTES] __attribute__((aligned(32)));
    static uint8_t sk[PQCLEAN_MLKEM768_CLEAN_CRYPTO_SECRETKEYBYTES] __attribute__((aligned(32)));
    static uint8_t ct[PQCLEAN_MLKEM768_CLEAN_CRYPTO_CIPHERTEXTBYTES] __attribute__((aligned(32)));
    static uint8_t shared_secret_tx[PQCLEAN_MLKEM768_CLEAN_CRYPTO_BYTES] __attribute__((aligned(32)));
    static uint8_t shared_secret_rx[PQCLEAN_MLKEM768_CLEAN_CRYPTO_BYTES] __attribute__((aligned(32)));
    uint32_t k_hop[4];
    uint32_t k_enc[4];
    
    printf("\r\n[ML-KEM] Sinh khoa va dong goi Shared Secret...\r\n");
    PQCLEAN_MLKEM768_CLEAN_crypto_kem_keypair(pk, sk);
    PQCLEAN_MLKEM768_CLEAN_crypto_kem_enc(ct, shared_secret_tx, pk);
    PQCLEAN_MLKEM768_CLEAN_crypto_kem_dec(shared_secret_rx, ct, sk);
    
    // KDF Đơn giản
    memcpy((uint8_t*)k_hop, shared_secret_tx, 16);
    memcpy((uint8_t*)k_enc, shared_secret_tx + 16, 16);
    
    // Ghi khóa vào PENDING_KEY (AES TX và RX)
    for (int i = 0; i < 4; i++) {
        HW_WRITE(AES_EN_BASE_ADDR + 0x10 + (i * 4), k_hop[i]);
        HW_WRITE(AES_DE_BASE_ADDR + 0x10 + (i * 4), k_hop[i]);
    }
    
    // Đảo Epoch
    current_epoch = (current_epoch == 0) ? 1 : 0;
    HW_WRITE(AES_EN_BASE_ADDR + 0x20, current_epoch);
    HW_WRITE(AES_DE_BASE_ADDR + 0x20, current_epoch);
    
    printf("[AXI] Pushed new key. Epoch = %d.\r\n", (int)current_epoch);
}

//---------------------------------------------------------
// Khối xử lý thẻ SD cũ của bạn (Gói gọn vào 1 hàm)
//---------------------------------------------------------
int run_audio_pipeline() {
    FIL fil_in; FRESULT f_res; UINT bytes_read;
    printf("\r\n--- Bắt đầu chạy Audio Pipeline (AES + ADPCM) ---\r\n");

    if (init_dma() != 0) return -1;
    f_res = f_mount(&fatfs, "0:/", 1);
    if (f_res != FR_OK) { printf("Lỗi mount SD\r\n"); return -1; }
    f_res = f_open(&fil_in, "input.wav", FA_READ);
    if (f_res != FR_OK) { printf("Lỗi mở input.wav\r\n"); return -1; }

    f_read(&fil_in, TxBufferPtr, MAX_FILE_SIZE, &bytes_read);
    f_close(&fil_in);

    uint32_t wav_data_offset = 44;
    uint32_t wav_data_size = bytes_read > 44 ? bytes_read - 44 : 0;
    uint16_t num_channels = *(uint16_t *)(TxBufferPtr + 22);

    parse_wav_header(TxBufferPtr, bytes_read, &wav_data_offset, &wav_data_size);
    if (wav_data_offset + wav_data_size > bytes_read) wav_data_size = bytes_read - wav_data_offset;

    uint32_t num_samples = wav_data_size / 2;
    if (num_channels == 2) num_samples = num_samples / 2;
    
    // Sửa lỗi TIMEOUT triệt để:
    // ADPCM Encoder nén 8 mẫu thành 1 word.
    // Lõi AES cần ĐÚNG 32 words để đóng thành 1 block.
    // Vậy đầu vào của ADPCM phải là bội số của 8 * 32 = 256 mẫu!
    // Nếu không, AES sẽ bị lẻ block và giữ lại không xuất ra -> S2MM chờ mãi mãi -> TIMEOUT.
    uint32_t padded_samples = ((num_samples + 255) / 256) * 256;
    uint32_t tx_dma_words = padded_samples + 1024; // 1024 là latency
    // rx_transfer_bytes là tổng số byte S2MM cần nhận (1 word PCM = 4 byte)
    // Kích thước này phải bằng đúng kích thước dữ liệu giải nén từ ADPCM Decoder
    uint32_t rx_transfer_bytes = padded_samples * 4;

    int16_t *pcm_data = (int16_t *)(TxBufferPtr + wav_data_offset);

    for (uint32_t i = 0; i < num_samples; i++) {
        int16_t sample = (num_channels == 2) ? pcm_data[i * 2] : pcm_data[i];
        // Bắt buộc phải có << 5 ở đây! 
        // Vì khối ADPCM (Matlab HDL Coder) khai báo là sfix32_En20, nó cần << 5 để chuẩn hóa.
        TxDmaBuffer[i] = (uint32_t)(((int32_t)sample) << 5);
    }
    for (uint32_t i = num_samples; i < tx_dma_words; i++) TxDmaBuffer[i] = 0;

    uint32_t tx_transfer_bytes = tx_dma_words * 4;

    Xil_DCacheFlushRange((INTPTR)TxDmaBuffer, tx_transfer_bytes);

    // KỊCH BẢN 1: Nạp khóa Lượng tử lần đầu tiên trước khi truyền Audio
    printf(">> Khoi tao ML-KEM va nap khoa lan 1...\r\n");
    setup_mlkem_and_trigger_fpga();
    
    // Nạp số mẫu cho ADPCM Decoder
    HW_WRITE(ADPCM_DE_BASE_ADDR + 0x08, padded_samples);

    HW_WRITE(S2MM_DA, (uint32_t)RxDmaBuffer);
    HW_WRITE(S2MM_LENGTH, rx_transfer_bytes);
    HW_WRITE(MM2S_SA, (uint32_t)TxDmaBuffer);
    HW_WRITE(MM2S_LENGTH, tx_transfer_bytes);

    // --- TEST SEAMLESS REKEYING ---
    // MÌNH TẠM TẮT ĐỔI KHÓA GIỮA CHỪNG ĐỂ CHỨNG MINH 1 ĐIỀU QUAN TRỌNG:
    // Nếu chạy qua đoạn này mà KHÔNG LỖI, tức là lõi ADPCM của Simulink đã làm rơi (drop)
    // dữ liệu khi AES tạm dừng 13 chu kỳ để đổi khóa!
    printf("\r\n=========================================\r\n");
    printf(">> TEST DMA TRUYỀN THẲNG (KHÔNG ĐỔI KHÓA GIỮA CHỪNG)\r\n");
    printf(">> DMA dang truyen Audio toc do cao...\r\n");
    // setup_mlkem_and_trigger_fpga(); // Đổi khóa giữa chừng! TẠM TẮT
    printf("=========================================\r\n\r\n");

    // Bây giờ mới đứng chờ DMA xong nốt
    if (wait_for_dma_transfer("Xử lý Audio") != 0) return -1;

    Xil_DCacheInvalidateRange((INTPTR)RxDmaBuffer, rx_transfer_bytes);

    int16_t *pcm_out = (int16_t *)(RxBufferPtr + wav_data_offset);
    for (uint32_t i = 0; i < num_samples; i++) {
        int32_t raw_val = (int32_t)RxDmaBuffer[i];
        // Bộ lọc FIR mới (Thiết kế bởi MATLAB) có tổng hệ số 32767.
        // Tỷ lệ suy hao của khối FIR là: 32767 / 262144 = 1/8. 
        // Để trả về biên độ gốc, ta chỉ việc nhân 8 (cực kỳ tròn và hoàn hảo!)
        int32_t pcm_val = raw_val * 8;
        if (pcm_val > 32767) pcm_val = 32767;
        if (pcm_val < -32768) pcm_val = -32768;

        if (num_channels == 2) {
            pcm_out[i * 2] = (int16_t)pcm_val;
            pcm_out[i * 2 + 1] = (int16_t)pcm_val;
        } else {
            pcm_out[i] = (int16_t)pcm_val;
        }
    }

    for (uint32_t i = 0; i < wav_data_offset; i++) RxBufferPtr[i] = TxBufferPtr[i];

    FIL fil_out;
    f_res = f_open(&fil_out, "0:/output.wav", FA_WRITE | FA_CREATE_ALWAYS);
    if (f_res != FR_OK) return -1;
    uint32_t out_size = wav_data_offset + (num_samples * (num_channels == 2 ? 4 : 2));
    Xil_DCacheFlushRange((INTPTR)RxBufferPtr, out_size);

    uint32_t bytes_written;
    f_write(&fil_out, RxBufferPtr, out_size, &bytes_written);
    f_close(&fil_out);
    printf("Hoàn thành! Ghi file output.wav thành công.\r\n");
    return 0;
}

//---------------------------------------------------------
// Hàm Cấu hình Tần Số Nhảy (Từ Menu UART)
//---------------------------------------------------------
void configure_sweeper(uint32_t start_hz, uint32_t stop_hz, uint32_t step_hz, uint32_t dwell_time) {
    // CHUYỂN ĐỔI HERTZ SANG TUNING WORD (FTW) CHO DDS
    uint32_t start_ftw = calc_ftw(start_hz);
    uint32_t stop_ftw = calc_ftw(stop_hz);
    uint32_t step_ftw = calc_ftw(step_hz);

    uint32_t length_ftw = stop_ftw - start_ftw;
    uint32_t numb = length_ftw / step_ftw;

    printf("\r\n[FREQ] Cấu hình quét: %u Hz -> %u Hz (Buoc: %u Hz)\r\n", start_hz, stop_hz, step_hz);

    // Bắn lệnh Tuning Word xuống thanh ghi AXI
    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x04, start_ftw);   // slv_reg1: Center init
    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x08, start_ftw);   // slv_reg2: Start
    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x0C, stop_ftw);    // slv_reg3: Stop
    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x10, length_ftw);  // slv_reg4: Length
    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x14, step_ftw);    // slv_reg5: Step
    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x18, numb);        // slv_reg6: Numb_step
    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x1C, dwell_time);  // slv_reg7: Time Dwell

    // Bật mạch (Enable = 1, Start = 0)
    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x00, 0x01);
    usleep(100);
    // Kích hoạt FSM đẩy cấu hình vào BRAM (Start = 1)
    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x00, 0x03);
    usleep(100);
    // Nhả chốt (Start = 0), Sweep Engine dưới FPGA tự động chạy vòng lặp
    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x00, 0x01);

    printf("=> Mạch phần cứng đã bắt đầu nhảy tần tự động!\r\n");
}

//---------------------------------------------------------
// MAIN LOP - INTERACTIVE MENU
//---------------------------------------------------------
int main() {
    char user_input;

    // Tạm dừng 1 chút để Terminal kịp kết nối
    usleep(500000);

    while(1) {
        printf("\r\n==============================================\r\n");
        printf(" HỆ THỐNG TRUYỀN TIN BẢO MẬT & NHẢY TẦN (DUC)\r\n");
        printf("==============================================\r\n");
        printf(" 1. Quet Bang Hep      (10MHz - 30MHz)\r\n");
        printf(" 2. Quet Bang Trung    (30MHz - 80MHz)\r\n");
        printf(" 3. Quet Bang Rong     (80MHz - 120MHz)\r\n");
        printf(" 4. Quet Toan Bang     (10MHz - 150MHz)\r\n");
        printf(" 5. Ma Hoa Audio Tu The SD (AES+ADPCM)\r\n");
        printf("==============================================\r\n");
        printf(" Mời bạn bấm phím (1-5) tren ban phim: ");

        // Đọc 1 ký tự từ JTAG Terminal (Bỏ qua Enter/Xuống dòng)
        do {
            user_input = inbyte();
        } while (user_input == '\r' || user_input == '\n');

        printf("%c\r\n", user_input); // Echo lại cho người dùng thấy

        // Tham số dwell_time = 50,000 (tức là nán lại 1ms ở mỗi tần số với clock 50MHz)
        if (user_input == '1') {
            configure_sweeper(10000000, 30000000, 1000000, 50000);
        }
        else if (user_input == '2') {
            configure_sweeper(30000000, 80000000, 2000000, 50000);
        }
        else if (user_input == '3') {
            configure_sweeper(80000000, 120000000, 2000000, 50000);
        }
        else if (user_input == '4') {
            configure_sweeper(10000000, 150000000, 5000000, 10000);
        }
        else if (user_input == '5') {
            run_audio_pipeline();
        }
        else {
            printf("Lua chon khong hop le. Vui long bam tu 1 den 5!\r\n");
        }
    }

    return 0;
}
