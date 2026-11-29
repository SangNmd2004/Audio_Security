#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include "security_registers.h"
#include "mlkem_src/security_crypto.h"
#include "mlkem_src/randombytes.h"
#include "mlkem_src/pl_trng.h"
#include "security_board_profile.h"
#include "audio_sd_loopback.h"
#include "xil_cache.h"
#include "xparameters.h"
#include "sleep.h"
#if SECURITY_CUSTOM_ANALOG_BOARD
#include "xspi.h"
#include "xspips.h" // Thư viện SPI cứng của PS (Zynq)
#include "board_config.h" // Chứa TOÀN BỘ cấu hình mã Hex của PLL1
#endif

// --- ML-KEM-768 (Kyber768) Headers ---
#include "api.h"

// Define Hardware Base Addresses
#define DMA_BASE_ADDR        0x40000000
#define ADPCM_EN_BASE_ADDR   0x40010000
#define AES_EN_BASE_ADDR     0x40020000
#define AES_DE_BASE_ADDR     0x40030000
#define ADPCM_DE_BASE_ADDR   0x40040000
#define FREQ_SWEEPER_BASE_ADDR 0x43C00000

#ifndef XPAR_SPI_0_DEVICE_ID
#define XPAR_SPI_0_DEVICE_ID 0
#endif

// Định nghĩa ID cho PS SPI
#define XPAR_PS7_SPI_0_DEVICE_ID 0
#define XPAR_PS7_SPI_1_DEVICE_ID 1

// DMA Register Offsets
#define MM2S_DMACR      (DMA_BASE_ADDR + 0x00)
#define MM2S_DMASR      (DMA_BASE_ADDR + 0x04)
#define MM2S_SA         (DMA_BASE_ADDR + 0x18)
#define MM2S_LENGTH     (DMA_BASE_ADDR + 0x28)

#define S2MM_DMACR      (DMA_BASE_ADDR + 0x30)
#define S2MM_DMASR      (DMA_BASE_ADDR + 0x34)
#define S2MM_DA         (DMA_BASE_ADDR + 0x48)
#define S2MM_LENGTH     (DMA_BASE_ADDR + 0x58)

#define HW_READ(addr)           (*((volatile uint32_t *)(addr)))
#define HW_WRITE(addr, data)    (*((volatile uint32_t *)(addr)) = (data))

#define TX_DMA_BUFFER_BASE  0x02000000
#define RX_DMA_BUFFER_BASE  0x02800000

uint32_t *TxDmaBuffer = (uint32_t *)TX_DMA_BUFFER_BASE;
uint32_t *RxDmaBuffer = (uint32_t *)RX_DMA_BUFFER_BASE;

extern char inbyte(void);

#if SECURITY_CUSTOM_ANALOG_BOARD
XSpi SpiInstance;   // Global SPI Instance cho DAC3171
XSpiPs XSpiPs0;     // SPI PS0 cho PLL 8V97051
XSpiPs XSpiPs1;     // SPI PS1 cho PLL MAX2871

//---------------------------------------------------------
// Trình điều khiển (Driver) cho PS SPI (XSpiPs) - Phục dựng từ ảnh
//---------------------------------------------------------
int XSpiPs_Init(XSpiPs* SpiInstance, u16 SPI_DEVICE_ID) {
    int status;
    XSpiPs_Config *SpiConfig;

    SpiConfig = XSpiPs_LookupConfig(SPI_DEVICE_ID);
    if (SpiConfig == NULL) return XST_FAILURE;

    status = XSpiPs_CfgInitialize(SpiInstance, SpiConfig, SpiConfig->BaseAddress);
    if (status != XST_SUCCESS) return XST_FAILURE;

    // Set clock prescaler to 16
    XSpiPs_SetClkPrescaler(SpiInstance, XSPIPS_CLK_PRESCALE_16);

    // Đặt cấu hình Master Mode và Ép Slave Select (Force SS)
    u32 spiOptions = XSPIPS_MASTER_OPTION | XSPIPS_FORCE_SSELECT_OPTION;
    XSpiPs_SetOptions(SpiInstance, spiOptions);

    return XST_SUCCESS;
}

int XSpiPs_DataTransfer(XSpiPs* SpiInstance, const uint8_t (*TxBuffer)[4], uint8_t* RxBuffer, u32 RegCount) {
    (void)RxBuffer;
    int status;
    
    // Bật tín hiệu CS chân số 0 (Slave 0)
    XSpiPs_SetSlaveSelect(SpiInstance, 0x00);
    
    for(u32 i = 0; i < RegCount; i++) {
        // Gửi 4 byte cho mỗi thanh ghi
        status = XSpiPs_PolledTransfer(SpiInstance, (u8*)TxBuffer[i], NULL, 4);
        int timeout = 0;
        
        while(SpiInstance->IsBusy) {
            timeout++;
            if(timeout > 100000) {
                printf("[XSpiPs] LOI: Truyen SPI bi timeout o thanh ghi %lu!\r\n", (unsigned long)i);
                return XST_FAILURE;
            }
        }
        if (status != XST_SUCCESS) return XST_FAILURE;
    }
    
    // Nhả tín hiệu CS
    XSpiPs_SetSlaveSelect(SpiInstance, 0x0F); 
    return XST_SUCCESS;
}

//---------------------------------------------------------
// SPI Driver cho DAC3171
//---------------------------------------------------------
int DAC3171_Init(XSpi *SpiInst, u16 SPI_DEVICE_ID) {
    int status;
    XSpi_Config *SpiConfig;
    SpiConfig = XSpi_LookupConfig(SPI_DEVICE_ID);
    if (SpiConfig == NULL) return XST_FAILURE;
    status = XSpi_CfgInitialize(SpiInst, SpiConfig, SpiConfig->BaseAddress);
    if (status != XST_SUCCESS) return XST_FAILURE;
    XSpi_Reset(SpiInst);
    XSpi_SetOptions(SpiInst, XSP_MASTER_OPTION | XSP_MANUAL_SSELECT_OPTION);
    XSpi_SetSlaveSelect(SpiInst, 0x01);
    XSpi_Start(SpiInst);
    XSpi_IntrGlobalDisable(SpiInst);
    return status;
}

void DAC3171_Write(XSpi *SpiInst, const u16 Data, u8 Address) {
    u8 TxBuffer[4];
    TxBuffer[0] = (0 << 7) | (Address & 0x7F);
    TxBuffer[1] = Data >> 8;
    TxBuffer[2] = Data & 0xFF;
    XSpi_SetSlaveSelect(SpiInst, 0x01);
    XSpi_Transfer(SpiInst, TxBuffer, NULL, 3);
}

//---------------------------------------------------------
// DMA Controller
//---------------------------------------------------------
#endif /* SECURITY_CUSTOM_ANALOG_BOARD: no analog SPI on a bare ZC702. */
int init_dma() {
    HW_WRITE(MM2S_DMACR, 0x00000004);
    HW_WRITE(S2MM_DMACR, 0x00000004);
    unsigned reset_wait;
    for(reset_wait=0;reset_wait<10000;reset_wait++) {
        if(!((HW_READ(MM2S_DMACR)|HW_READ(S2MM_DMACR))&4u)) break;
        usleep(100);
    }
    if(reset_wait==10000) { printf("[DMA] Reset timed out.\r\n"); return -1; }
    HW_WRITE(MM2S_DMASR, 0x00007000);
    HW_WRITE(S2MM_DMASR, 0x00007000);
    HW_WRITE(MM2S_DMACR, 0x00000001);
    HW_WRITE(S2MM_DMACR, 0x00000001);
    return 0;
}

//---------------------------------------------------------
// Sinh song Sine gia lap
//---------------------------------------------------------
const int16_t sine_lut[32] = {
    0, 6393, 12539, 18204, 23170, 27245, 30273, 32137, 
    32767, 32137, 30273, 27245, 23170, 18204, 12539, 6393, 
    0, -6393, -12539, -18204, -23170, -27245, -30273, -32137, 
    -32767, -32137, -30273, -27245, -23170, -18204, -12539, -6393
};

//---------------------------------------------------------
// Khoi chay he thong tao tin hieu va day ra DAC
//---------------------------------------------------------
static int session_ready;
static int dma_started;
static uint32_t rx_expected_bytes;
static int audio_path_used;
static int dma_busy(void) {
    if (!dma_started) return 0;
    return !(HW_READ(MM2S_DMASR) & 2u) || !(HW_READ(S2MM_DMASR) & 2u);
}
int run_audio_pipeline() {
    if (!session_ready) { printf("[SEC] No trusted session. Use menu 6 after installing entropy.\r\n"); return -1; }
    if (dma_busy()) { printf("[DMA] Transfer still active; retry after completion.\r\n"); return -1; }
    printf("\r\n--- Bt du sinh sA3ng vA `y d_ liu ra DAC (KhA'ng c n SD Card) ---\r\n");
    if (init_dma() != 0) { printf("L-i khYi to DMA!\r\n"); return -1; }

    // To 1 triu mu sA3ng (Khong 20 giAy phAt  liAn tc)
    uint32_t num_samples = 1000000;
    
    // Each CCM payload contains 32 ADPCM samples. Pipeline latency is time,
    // not extra samples: both DMA directions must cover the same sample count.
    uint32_t padded_samples = ((num_samples + 31u) / 32u) * 32u;
    uint32_t tx_dma_words = padded_samples;

    // ?i?n sA3ng vAo Tx DMA Buffer
    for (uint32_t i = 0; i < num_samples; i++) {
        int16_t sample = sine_lut[i % 32];
        TxDmaBuffer[i] = (uint32_t)(((int32_t)sample) * 32);
    }
    for (uint32_t i = num_samples; i < tx_dma_words; i++) TxDmaBuffer[i] = 0;

    uint32_t tx_transfer_bytes = tx_dma_words * 4;
    uint32_t rx_transfer_bytes = padded_samples * 4;
    rx_expected_bytes=rx_transfer_bytes;
    printf("[DMA] TX bytes=%lu RX capacity=%lu samples=%lu\r\n",
           (unsigned long)tx_transfer_bytes,(unsigned long)rx_transfer_bytes,
           (unsigned long)padded_samples);

    Xil_DCacheFlushRange((INTPTR)TxDmaBuffer, tx_transfer_bytes);
    /* Remove dirty cache lines before the device writes this receive region. */
    Xil_DCacheFlushRange((INTPTR)RxDmaBuffer, rx_transfer_bytes);

    printf("Np khoA AES vA khYi `Tng thu-t toAn mA hA3a...\r\n");
    HW_WRITE(ADPCM_DE_BASE_ADDR + 0x08, padded_samples);

    printf("KA-ch hot truy?n DMA ra DAC...\r\n");
    HW_WRITE(S2MM_DA, (uint32_t)RxDmaBuffer);
    HW_WRITE(S2MM_LENGTH, rx_transfer_bytes);
    HW_WRITE(MM2S_SA, (uint32_t)TxDmaBuffer);
    HW_WRITE(MM2S_LENGTH, tx_transfer_bytes);
    dma_started = 1;
    audio_path_used = 1;

    // ChY hoAn thAnh DMA S2MM (Nh-n li Audio) - cA3 th treo nu khA'ng lAp \o/ng loopback `y `, 
    // nAn chAng ta c> mc k khA'ng c n chY tt. PhAt TX lA `!
    
    printf("?ang phAt sA3ng Test... (Trong khong 20 giAy, bn hAy `o kt qu trAn Oscilloscope!)\r\n");
    return 0;
}

static void report_loopback_dma(void) {
    uint32_t tx=HW_READ(MM2S_DMASR),rx=HW_READ(S2MM_DMASR);
    printf("[DMA] MM2S=%08lx S2MM=%08lx\r\n",(unsigned long)tx,(unsigned long)rx);
    if (!dma_started) { printf("[LOOPBACK] No transfer has started.\r\n"); return; }
    if ((tx|rx)&0x770u) { printf("[LOOPBACK] DMA error; retain status for diagnosis.\r\n"); return; }
    if (!(rx&2u) || !(rx&0x1000u)) { printf("[LOOPBACK] RX pending; no RX data examined yet.\r\n"); return; }
    // S2MM length is a capacity at launch; DMA updates it to actual bytes on
    // completion. An early TLAST can complete a shorter packet successfully.
    uint32_t received_bytes=HW_READ(S2MM_LENGTH);
    printf("[LOOPBACK] RX_COMPLETE actual_bytes=%lu expected_bytes=%lu\r\n",
           (unsigned long)received_bytes,(unsigned long)rx_expected_bytes);
    if(!received_bytes || received_bytes>rx_expected_bytes || (received_bytes&3u)) {
        printf("[LOOPBACK] Invalid receive length; buffer not inspected.\r\n"); return;
    }
    Xil_DCacheInvalidateRange((INTPTR)RxDmaBuffer,received_bytes);
    uint32_t nonzero=0;
    for (uint32_t i=0;i<received_bytes/4;i++) if(RxDmaBuffer[i]) nonzero++;
    printf("[LOOPBACK] RX nonzero_words=%lu\r\n",(unsigned long)nonzero);
    if(received_bytes!=rx_expected_bytes) {
        printf("[LOOPBACK] Short RX packet: inspect decoder TLAST/count.\r\n"); return;
    }
    if(!(tx&2u) || !(tx&0x1000u)) {
        printf("[LOOPBACK] RX complete, TX pending: inspect trailing samples/backpressure.\r\n"); return;
    }
    printf("[LOOPBACK] DMA_COMPLETE bytes=%lu nonzero_words=%lu\r\n",
           (unsigned long)rx_expected_bytes,(unsigned long)nonzero);
    /* ADPCM is lossy: byte equality with original sine PCM is not expected. */
    if(!nonzero) printf("[LOOPBACK] RX all zero; investigate decoder/session/path.\r\n");
}

//---------------------------------------------------------
// HAm chuyn ` i T n s` (Hz) sang Tuning Word (FTW) cho DDS (200MHz Clock)
//---------------------------------------------------------
uint32_t calc_ftw(uint32_t freq_hz) {
    return (uint32_t)(((unsigned long long)freq_hz * 268435456ULL) / 200000000);
}

//---------------------------------------------------------
// HAm Cu hAnh T n S` Nhy
//---------------------------------------------------------
void configure_sweeper(uint32_t start_hz, uint32_t stop_hz, uint32_t dwell_time) {
    uint32_t start_ftw  = calc_ftw(start_hz);
    uint32_t stop_ftw   = calc_ftw(stop_hz);
    uint32_t step_ftw   = (stop_ftw - start_ftw) / 63u;
    uint32_t step_hz = (stop_hz - start_hz) / 63u;
    uint32_t length_ftw = stop_ftw - start_ftw;
    uint32_t numb       = 63u;

    printf("\r\n[FREQ] Cu hAnh quAct: %u Hz -> %u Hz (Buoc: %u Hz)\r\n",
           (unsigned int)start_hz, (unsigned int)stop_hz, (unsigned int)step_hz);

    HW_WRITE(AES_EN_BASE_ADDR + SEC_TX_HOP_PERIOD,
             (uint32_t)(((uint64_t)dwell_time * SEC_CRYPTO_CLOCK_HZ + SEC_DDS_CLOCK_HZ - 1u) / SEC_DDS_CLOCK_HZ));
    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x04, start_ftw);
    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x08, start_ftw);
    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x0C, stop_ftw);
    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x10, length_ftw);
    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x14, step_ftw);
    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x18, numb);
    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x1C, dwell_time);

    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x00, 0x01);
    usleep(100);
    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x00, 0x03);
    usleep(100);
    HW_WRITE(FREQ_SWEEPER_BASE_ADDR + 0x00, 0x01);
}

//---------------------------------------------------------
// ML-KEM-768 va HKDF Integration
//---------------------------------------------------------
static uint32_t current_epoch;
static uint32_t load_be32(const uint8_t *b) {
    return ((uint32_t)b[0]<<24) | ((uint32_t)b[1]<<16) | ((uint32_t)b[2]<<8) | b[3];
}
static int derive_key(const uint8_t ss[32], const char *label, uint8_t out[16]) {
    return security_hkdf(out,16,ss,32,NULL,0,(const uint8_t *)label,strlen(label));
}
int setup_mlkem_and_trigger_fpga(void) {
    static uint8_t pk[PQCLEAN_MLKEM768_CLEAN_CRYPTO_PUBLICKEYBYTES] __attribute__((aligned(32)));
    static uint8_t sk[PQCLEAN_MLKEM768_CLEAN_CRYPTO_SECRETKEYBYTES] __attribute__((aligned(32)));
    static uint8_t ct[PQCLEAN_MLKEM768_CLEAN_CRYPTO_CIPHERTEXTBYTES] __attribute__((aligned(32)));
    uint8_t ss_tx[32]={0}, ss_rx[32]={0}, k_hop[16]={0}, k_enc[16]={0}, session[8]={0};
    int result=-1;
    if (dma_busy()) { printf("[SEC] Rekey requires DMA idle.\r\n"); return -1; }
    if (security_rng_ready()) {
        printf("[SEC] Entropy unavailable. No keys generated or installed.\r\n"); return -1;
    }
    if (PQCLEAN_MLKEM768_CLEAN_crypto_kem_keypair(pk,sk) ||
        PQCLEAN_MLKEM768_CLEAN_crypto_kem_enc(ct,ss_tx,pk) ||
        PQCLEAN_MLKEM768_CLEAN_crypto_kem_dec(ss_rx,ct,sk) ||
        memcmp(ss_tx,ss_rx,32) ||
        derive_key(ss_tx,"TRANSEC_HOP_KEY/v2",k_hop) ||
        derive_key(ss_tx,"COMSEC_PAYLOAD_KEY/v2",k_enc) || randombytes(session,8)) {
        printf("[SEC] KEM/KDF/RNG failed; previous session retained.\r\n"); goto cleanup;
    }
    for (unsigned i=0;i<4;i++) {
        /* RTL concatenates word[3] first: write big-endian key chunks in reverse. */
        HW_WRITE(AES_EN_BASE_ADDR+SEC_TX_HOP_PENDING+4*i,load_be32(k_hop+12-4*i));
        HW_WRITE(AES_EN_BASE_ADDR+SEC_TX_ENC_PENDING+4*i,load_be32(k_enc+12-4*i));
        HW_WRITE(AES_DE_BASE_ADDR+SEC_RX_ENC_PENDING+4*i,load_be32(k_enc+12-4*i));
    }
    HW_WRITE(AES_EN_BASE_ADDR+SEC_TX_SESSION_LO,load_be32(session+4));
    HW_WRITE(AES_EN_BASE_ADDR+SEC_TX_SESSION_HI,load_be32(session));
    HW_WRITE(AES_DE_BASE_ADDR+SEC_RX_SESSION_LO,load_be32(session+4));
    HW_WRITE(AES_DE_BASE_ADDR+SEC_RX_SESSION_HI,load_be32(session));
    current_epoch ^= 1u;
    HW_WRITE(AES_DE_BASE_ADDR+SEC_CONTROL,SEC_COMMIT|current_epoch);
    HW_WRITE(AES_EN_BASE_ADDR+SEC_CONTROL,SEC_COMMIT|current_epoch);
    usleep(100); /* > key expansion + pending hop completion at 20 MHz */
    session_ready=1;
    printf("[SEC] Single-node ML-KEM loopback: separate keys and CCM v2 installed.\r\n");
    result=0;
cleanup:
    security_zero(sk,sizeof sk); security_zero(ss_tx,sizeof ss_tx); security_zero(ss_rx,sizeof ss_rx);
    security_zero(k_hop,sizeof k_hop); security_zero(k_enc,sizeof k_enc); security_zero(session,sizeof session);
    return result;
}

/* SD loopback changes keys only after an entire finite block has drained.
 * DMA reset does not reset the PL codec/FIR. In particular, never reset those
 * blocks between SD transfers or rekeys: their adaptive/history state is audio. */
static int sd_dma_initialized;
static int sd_transfer(void *context,uint32_t samples) {
    (void)context;
    if(!samples || samples>AUDIO_SD_BLOCK_SAMPLES || (samples&31u) || dma_busy()) return -1;
    if(!sd_dma_initialized) {
        if(init_dma()) return -1;
        sd_dma_initialized=1;
    }
    uint32_t bytes=samples*4u;
    HW_WRITE(MM2S_DMASR,0x7000u); HW_WRITE(S2MM_DMASR,0x7000u);
    HW_WRITE(ADPCM_DE_BASE_ADDR+0x08,samples);
    usleep(10); /* packet-size strobe must reach the AXIS TLAST counter */
    Xil_DCacheFlushRange((INTPTR)TxDmaBuffer,bytes);
    Xil_DCacheFlushRange((INTPTR)RxDmaBuffer,bytes);
    rx_expected_bytes=bytes;
    HW_WRITE(S2MM_DA,(uint32_t)RxDmaBuffer); HW_WRITE(S2MM_LENGTH,bytes);
    HW_WRITE(MM2S_SA,(uint32_t)TxDmaBuffer); HW_WRITE(MM2S_LENGTH,bytes);
    dma_started=1;
    for(unsigned polls=0;polls<30000;polls++) {
        uint32_t tx=HW_READ(MM2S_DMASR),rx=HW_READ(S2MM_DMASR);
        if((tx|rx)&0x770u) break;
        if((tx&0x1002u)==0x1002u && (rx&0x1002u)==0x1002u) {
            if(HW_READ(S2MM_LENGTH)!=bytes) break;
            Xil_DCacheInvalidateRange((INTPTR)RxDmaBuffer,bytes);
            return 0;
        }
        usleep(1000);
    }
    printf("[SD] DMA incomplete/error: MM2S=%08lx S2MM=%08lx length=%lu expected=%lu\r\n",
           (unsigned long)HW_READ(MM2S_DMASR),(unsigned long)HW_READ(S2MM_DMASR),
           (unsigned long)HW_READ(S2MM_LENGTH),(unsigned long)bytes);
    return -1;
}
static int sd_rekey(void *context) { (void)context; return setup_mlkem_and_trigger_fpga(); }
static void run_sd_audio(int rekey) {
    if(!session_ready) { printf("[SD] Install a trusted session with menu 6 first.\r\n"); return; }
    uint32_t decoder_id=HW_READ(ADPCM_DE_BASE_ADDR+SEC_ADPCM_ID_OFFSET);
    if(decoder_id!=SEC_ADPCM_STREAM_ID) {
        printf("[SD] Wrong decoder/old bitstream: ID=%08lx expected=41443132 (v1.2).\r\n",(unsigned long)decoder_id);
        return;
    }
    if(audio_path_used || dma_busy()) {
        printf("[SD] Reprogram PL/restart application, then 6 -> S (or B); codec/FIR must start clean.\r\n"); return;
    }
    /* Sticky even after failure: an incomplete audio path must not be reused. */
    audio_path_used=1; sd_dma_initialized=0;
    configure_sweeper(10000000,30000000,2000000);
    audio_sd_backend backend={NULL,TxDmaBuffer,RxDmaBuffer,sd_transfer,sd_rekey};
    (void)audio_sd_loopback(&backend,rekey);
}

//---------------------------------------------------------
// MAIN LOP - INTERACTIVE MENU
//---------------------------------------------------------
static void capture_trng_restart(void) {
    if (session_ready) { printf("[TRNG] Reboot before raw diagnostics.\r\n"); return; }
    printf("TRNGRESTART_V1 BEGIN 1000 1000 CAPTURE_BITS 1024\r\n");
    unsigned completed=0;
    for (unsigned row=0;row<1000;row++) {
        /* start() stops all RO enable chains for 1ms, then restarts source
         * and the normal 1024-sample startup health gate. This is a source
         * enable restart, not a board power cycle or PS/PL reset. */
        if (security_pl_trng_start()) break;
        printf("TRNGRESTART_V1 ROW %u\r\n",row);
        int ok=1;
        for (unsigned word_index=0;word_index<32;word_index++) {
            uint32_t word;
            if (security_pl_trng_word(&word)) { ok=0; break; }
            printf("%08lx\r\n",(unsigned long)word);
        }
        uint32_t status=security_pl_trng_status();
        security_pl_trng_stop();
        printf("TRNGRESTART_V1 ROW_STATUS %u %08lx\r\n",row,(unsigned long)status);
        if (!ok || (status&12u) || !(status&1u)) break;
        completed++;
    }
    printf("TRNGRESTART_V1 END %s ROWS %u\r\n",completed==1000 ? "PASS" : "FAIL",completed);
}
int main() {
    char user_input;
    usleep(500000);

    printf("\r\n==============================================\r\n");
    printf(" SECURITY V2 - CLOCKS 20/200 MHz \r\n");
#if SECURITY_NOMINAL_LOOPBACK_TEST
    printf("[LAB] Nominal-condition TRNG loopback; operating range not assessed.\r\n");
#endif
    printf("==============================================\r\n");

#if SECURITY_CUSTOM_ANALOG_BOARD
    printf("1. Khoi tao SPI va danh thuc DAC3171...\r\n");
    if (DAC3171_Init(&SpiInstance, XPAR_SPI_0_DEVICE_ID) == XST_SUCCESS) {
        printf(" -> Khoi tao SPI DAC thanh cong.\r\n");
        // DAC disable align and async (Comment out theo anh goc de DAC chay o che do Default)
        // DAC3171_Write(&SpiInstance, 0x46FC, 0x00);
        printf(" -> DAC3171 san sang nhan du lieu LVDS!\r\n");
    } else {
        printf(" -> LOI: Khong the khoi tao SPI DAC!\r\n");
    }

    printf("\r\n2. Khoi tao cac chip PLL/LO Analog (8V97051 & MAX2871)...\r\n");
    // Khởi tạo SPI cứng của Zynq PS
    if (XSpiPs_Init(&XSpiPs0, XPAR_PS7_SPI_0_DEVICE_ID) == XST_SUCCESS) {
        printf(" -> PS SPI 0 (8V97051) san sang.\r\n");
    }
    if (XSpiPs_Init(&XSpiPs1, XPAR_PS7_SPI_1_DEVICE_ID) == XST_SUCCESS) {
        printf(" -> PS SPI 1 (MAX2871) san sang.\r\n");
    }

    printf("\r\n3. Nạp cau hinh tan so ban dau 2470 MHz cho PLL1...\r\n");
    // Nạp mảng PLL1_2470MHz (5 thanh ghi) qua SPI
    int pll_status = XSpiPs_DataTransfer(&XSpiPs1, PLL1_2470MHz, NULL, 5);
    if (pll_status == XST_SUCCESS) {
        printf(" -> Nap tan so 2470 MHz THANH CONG! LO bat dau phat song mang.\r\n");
    } else {
        printf(" -> LOI: Loi truyen SPI toi PLL1!\r\n");
    }

#else
    printf("[BOARD] Bare ZC702: custom DAC/PLL SPI initialization skipped.\r\n");
    printf("[BOARD] DAC/PLL logic retained in PL; tests use internal loopback.\r\n");
#endif
    while(1) {
        printf("\r\n==============================================\r\n");
        printf(" MENU DIEU KHIEN CHINH (RF CLOCK 200MHz)\r\n");
        printf("==============================================\r\n");
        printf(" 1. Mo phong hop 100/s (10-30 MHz, 100 hops/s)\r\n");
        printf(" 2. Fast Hopping   (30-60 MHz, 1600 hops/s)\r\n");
        printf(" 3. Quan su VHF    (60-90 MHz, 200 hops/s)\r\n");
        printf(" 4. Radar Quet     (Toan bang 10-90 MHz, 10k hops/s)\r\n");
        printf(" 5. Test Audio Doc Lap (Khong nhay tan)\r\n");
        printf(" 6. Chay ML-KEM-768 va truyen Khoa xuong FPGA\r\n");
        printf(" 7. Mo phong hop nhanh (10-90 MHz, 76.9k hops/s)\r\n");
        printf(" 8. Mo phong Bluetooth (20-80 MHz, 1600 hops/s)\r\n");
        printf(" 9. Capture 1,000,000 raw PL-TRNG samples for assessment\r\n");
        printf(" R. Capture 1000 source restarts x 1000 samples (1024 bits/row on wire)\r\n");
        printf(" D. Show DMA status and completed loopback receive data summary\r\n");
        printf(" S. SD input.wav -> LBnnnn.WAV, rekey at drained block boundaries\r\n");
        printf(" B. SD input.wav -> LBnnnn.WAV, baseline without rekeys\r\n");
        printf("==============================================\r\n");
        printf(" Select (1-9/R/D/S/B): ");

        do {
            user_input = inbyte();
        } while (user_input == '\r' || user_input == '\n');

        printf("%c\r\n", user_input);

        if (user_input=='D' || user_input=='d') { report_loopback_dma(); continue; }
        if (dma_busy()) { printf("[DMA] Busy; configuration retained.\r\n"); continue; }
        if (user_input == 'S' || user_input == 's') {
            run_sd_audio(1);
        }
        else if (user_input == 'B' || user_input == 'b') {
            run_sd_audio(0);
        }
        else if (user_input == 'R' || user_input == 'r') {
            capture_trng_restart();
        }
        else if (user_input == '9') {
            /* Never export samples from an operational key-generating session. */
            if (session_ready) { printf("[TRNG] Reboot before raw diagnostics.\r\n"); continue; }
            if (security_pl_trng_start()) {
                printf("[TRNG] Unavailable or simulated. Check matching XSA/profile.\r\n");
                continue;
            }
            int ok=1;
            printf("TRNGRAW_V1 BEGIN 1000000\r\n");
            for (unsigned i=0;i<31250;i++) {
                uint32_t word;
                if (security_pl_trng_word(&word)) { ok=0; break; }
                printf("%08lx\r\n",(unsigned long)word);
            }
            uint32_t status=security_pl_trng_status();
            security_pl_trng_stop();
            printf("TRNGRAW_V1 END %s STATUS %08lx\r\n",
                   ok && !(status&12u) ? "PASS" : "FAIL",(unsigned long)status);
        }
        else if (user_input == '1') {
            configure_sweeper(10000000, 30000000, 2000000);
            run_audio_pipeline();
        }
        else if (user_input == '2') {
            configure_sweeper(30000000, 60000000, 125000);
            run_audio_pipeline();
        }
        else if (user_input == '3') {
            configure_sweeper(60000000, 90000000, 1000000);
            run_audio_pipeline();
        }
        else if (user_input == '4') {
            configure_sweeper(10000000, 90000000, 20000);
            run_audio_pipeline();
        }
        else if (user_input == '5') {
            run_audio_pipeline();
        }
        else if (user_input == '6') {
            if (setup_mlkem_and_trigger_fpga() == 0)
                printf("[SEC] Keys ready. Select an IF band to start audio DMA.\r\n");
        }
        else if (user_input == '7') {
            // Link-16: Nhảy tần siêu nhanh ~76,923 hops/s
            // Dwell Time = 200MHz / 76923 ~ 2600 chu kỳ clock
            configure_sweeper(10000000, 90000000, 2600);
            run_audio_pipeline();
        }
        else if (user_input == '8') {
            // Bluetooth: 1600 hops/s (Tương tự chuẩn 2 nhưng rải băng khác)
            // Dwell Time = 200MHz / 1600 = 125,000 chu kỳ clock
            configure_sweeper(20000000, 80000000, 125000);
            run_audio_pipeline();
        }
        else {
            printf(" -> Lua chon khong hop le!\r\n");
        }
    }
}
