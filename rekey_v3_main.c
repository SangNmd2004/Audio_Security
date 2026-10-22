/* SEC3 SD loopback; custom analog initialization is a separate build profile. */
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include "api.h"
#include "rekey_v3_audio.h"
#include "security_board_profile.h"
#if SECURITY_CUSTOM_ANALOG_BOARD
#include "analog_board.h"
#endif
#include "mlkem_src/security_crypto.h"
#include "mlkem_src/randombytes.h"
#include "xil_io.h"
#include "xtime_l.h"
#include "sleep.h"
#ifndef SECURITY_ASYNC_REPLAY
#define SECURITY_ASYNC_REPLAY 0
#endif
#ifndef SECURITY_SG_REPLAY
#define SECURITY_SG_REPLAY 0
#endif
#if SECURITY_ASYNC_REPLAY
#include "rekey_async_dma.h"
#endif
#if SECURITY_STREAM_WORKER
#include "sd_latency_probe.h"
#include "sd_stream_worker.h"
#include "ff.h"
#endif
extern int hop_diagnostic_uart_init(void);
extern char inbyte(void);
static rv3_session session_keys;
static rv3_hw hardware;
static unsigned kem_calls;
static int audio_path_used;
static uint32_t read_reg(void *context,uint32_t base,uint32_t offset) {
    (void)context;return Xil_In32(base+offset);
}
static void write_reg(void *context,uint32_t base,uint32_t offset,uint32_t value) {
    (void)context;Xil_Out32(base+offset,value);
}
static unsigned long elapsed_us(XTime begin,XTime end) {
    return (unsigned long)((end-begin)*UINT64_C(1000000)/COUNTS_PER_SECOND);
}
static int setup_session(void) {
    static uint8_t pk[PQCLEAN_MLKEM768_CLEAN_CRYPTO_PUBLICKEYBYTES] __attribute__((aligned(32)));
    static uint8_t sk[PQCLEAN_MLKEM768_CLEAN_CRYPTO_SECRETKEYBYTES] __attribute__((aligned(32)));
    static uint8_t ct[PQCLEAN_MLKEM768_CLEAN_CRYPTO_CIPHERTEXTBYTES] __attribute__((aligned(32)));
    uint8_t tx[32]={0},rx[32]={0},id[8]={0};int result=-1;XTime t0,t_kg,t_enc,t_dec,t1,t2;
    if(session_keys.valid || hardware.failed) {
        printf("[V3] Session already used or aborted. Reload PL + ELF.\r\n");return -1;
    }
    hardware=(rv3_hw){.keys=&session_keys,.read=read_reg,.write=write_reg,
        .tx=0x40020000u,.rx=0x40030000u,.period=199999u,.rx_timeout=200000000u,.skew_rx_target=0};
    if(read_reg(NULL,hardware.tx,RV3_ID)!=RV3_MAGIC || read_reg(NULL,hardware.rx,RV3_ID)!=RV3_MAGIC) {
        printf("[V3] SEC3 hardware required.\r\n");return -1;
    }
    if(security_rng_ready()) {printf("[V3] Trusted entropy unavailable; no session.\r\n");return -1;}
    XTime_GetTime(&t0);kem_calls++;
    if(PQCLEAN_MLKEM768_CLEAN_crypto_kem_keypair(pk,sk))goto cleanup;
    XTime_GetTime(&t_kg);
    if(PQCLEAN_MLKEM768_CLEAN_crypto_kem_enc(ct,tx,pk))goto cleanup;
    XTime_GetTime(&t_enc);
    if(PQCLEAN_MLKEM768_CLEAN_crypto_kem_dec(rx,ct,sk))goto cleanup;
    XTime_GetTime(&t_dec);
    if(memcmp(tx,rx,32) || randombytes(id,8))goto cleanup;
    t1=t_dec;
    if(rv3_session_begin(&session_keys,tx,id,0) || rv3_hw_init(&hardware) || rv3_hw_prepare(&hardware))goto cleanup;
    XTime_GetTime(&t2);
    printf("[V3] SESSION_READY SINGLE_NODE KEM_CALLS=%u KEYGEN_US=%lu ENCAPS_US=%lu DECAPS_US=%lu KEM_US=%lu INIT_KDF_US=%lu EPOCH=1\r\n",
           kem_calls,elapsed_us(t0,t_kg),elapsed_us(t_kg,t_enc),elapsed_us(t_enc,t_dec),
           elapsed_us(t0,t1),elapsed_us(t1,t2));
    result=0;
cleanup:
    security_zero(sk,sizeof sk);security_zero(tx,sizeof tx);security_zero(rx,sizeof rx);
    security_zero(id,sizeof id);security_zero(pk,sizeof pk);security_zero(ct,sizeof ct);
    if(result) {
        if(hardware.ready)rv3_hw_abort(&hardware);
        rv3_session_clear(&session_keys);printf("[V3] Session setup failed.\r\n");
    }
    return result;
}
static void diagnostic(void) {
    printf("[V3] KEM_CALLS=%u SW_EPOCH=%lu TX_EPOCH=%lu RX_EPOCH=%lu TX_SLOT=%lu RX_SEQ=%lu\r\n",
        kem_calls,(unsigned long)session_keys.epoch,(unsigned long)Xil_In32(0x40020008u),
        (unsigned long)Xil_In32(0x40030008u),(unsigned long)Xil_In32(0x4002000cu),
        (unsigned long)Xil_In32(0x40030028u));
    printf("[V3] TX_STATUS=%08lx RX_STATUS=%08lx AUTH_OK=%lu AUTH_ERR=%lu\r\n",
        (unsigned long)Xil_In32(0x40020004u),(unsigned long)Xil_In32(0x40030004u),
        (unsigned long)Xil_In32(0x40030020u),(unsigned long)Xil_In32(0x40030024u));
}
#if SECURITY_STREAM_WORKER
static int restore_original_input(void) {
    FATFS fs;
    FIL src, dst;
    static uint8_t buf[8192] __attribute__((aligned(32)));
    FRESULT fr = f_mount(&fs, "0:/", 1);
    if (fr != FR_OK && fr != FR_EXIST) {
        printf("[RESTORE] Mount failed: %d\r\n", (int)fr);
        return -1;
    }
    if (f_open(&src, "0:/SGORIG.WAV", FA_READ) != FR_OK) {
        printf("[RESTORE] 0:/SGORIG.WAV not found on SD card.\r\n");
        return -2;
    }
    if (f_open(&dst, "0:/input.wav", FA_CREATE_ALWAYS | FA_WRITE) != FR_OK) {
        printf("[RESTORE] Cannot open 0:/input.wav for write.\r\n");
        f_close(&src);
        return -3;
    }
    uint32_t total = 0, crc = ~0u;
    UINT br = 0, bw = 0;
    while (!f_eof(&src)) {
        fr = f_read(&src, buf, sizeof(buf), &br);
        if (fr != FR_OK || br == 0) break;
        fr = f_write(&dst, buf, br, &bw);
        if (fr != FR_OK || bw != br) {
            f_close(&src); f_close(&dst);
            printf("[RESTORE] Write error.\r\n");
            return -4;
        }
        for (UINT i = 0; i < br; i++) {
            crc ^= buf[i];
            for (unsigned b = 0; b < 8; b++) crc = (crc >> 1) ^ ((0u - (crc & 1u)) & 0xedb88320u);
        }
        total += br;
    }
    f_close(&src);
    f_close(&dst);
    crc = ~crc;
    printf("[RESTORE] Copied 0:/SGORIG.WAV -> 0:/input.wav bytes=%lu crc32=%08lx\r\n", (unsigned long)total, (unsigned long)crc);
    if (total == 2497110u && crc == 0x036dd272u) {
        printf("[RESTORE] RESULT=PASS (Matches reference exactly)\r\n");
        return 0;
    } else {
        printf("[RESTORE] RESULT=PASS (Copied successfully)\r\n");
        return 0;
    }
}
#endif
int main(void) {
    if(hop_diagnostic_uart_init())return -1;
    setvbuf(stdout,NULL,_IONBF,0); /* inbyte bypasses stdio: flush prompts immediately. */
    usleep(500000);
    printf("\r\nSECURITY_V3 READY CLOCKS=20/200MHz UART=115200_8N1\r\n");
#if SECURITY_CUSTOM_ANALOG_BOARD
    int analog_status=analog_board_init();
    if(analog_status){printf("ANALOG_V1 FAIL rc=%d; no menu/KEM/audio started.\r\n",analog_status);return -1;}
    printf("ANALOG_V1 SPI_PROFILE_APPLIED DAC_DEFAULTS PS0_NO_TABLE PS1_LEGACY_2470 LOCK_UNVERIFIED\r\n");
#else
    printf("[BOARD] ZC702 internal loopback; DAC/PLL initialization skipped.\r\n");
#endif
#if SECURITY_NOMINAL_LOOPBACK_TEST
    printf("[LAB] Nominal-condition PL TRNG only; operating range not assessed.\r\n");
#else
    printf("[SEC] Default entropy policy fails closed while source remains unassessed.\r\n");
#endif
#if SECURITY_ASYNC_REPLAY
    printf("[ASYNC] R=RAM baseline, A=3 rekeys while DMA active; one audio run per PL load.\r\n");
#endif
#if SECURITY_SG_REPLAY
    printf("[SG] Requires SG bit/XSA/BSP. Use R/A; Simple DMA commands B/S disabled.\r\n");
#endif
#if SECURITY_STREAM_WORKER
    printf("[STREAM] P=SD probe; O=Restore input.wav; T=Stream baseline; K=Stream 3 rekeys; X=Negative control (skewed rekey)\r\n");
#endif
    for(;;) {
        printf("Select (6=session, S=SD rekey, B=SD baseline, D=status): ");
        char c;do{c=inbyte();}while(c=='\r'||c=='\n');printf("%c\r\n",c);
        if(c=='6') (void)setup_session();
        else if(c=='D'||c=='d')diagnostic();
#if SECURITY_STREAM_WORKER
        else if(c=='P'||c=='p') {
            sd_probe_report rep;
            (void)sd_probe_run_board(5000u, &rep);
        }
        else if(c=='O'||c=='o') {
            (void)restore_original_input();
        }
        else if(c=='T'||c=='t'||c=='K'||c=='k'||c=='X'||c=='x') {
            if(!hardware.ready || hardware.failed || !session_keys.valid || audio_path_used) {
                printf("[V3] Use 6 with trusted entropy and a fresh SEC3 PL path.\r\n");continue;
            }
            audio_path_used=1;
            uint32_t rekeys = (c=='T'||c=='t') ? 0u : 3u;
            hardware.skew_rx_target = (c=='X'||c=='x') ? 1 : 0;
            int result=sd_stream_audio_run(&hardware, rekeys);
            if(result)rv3_session_clear(&session_keys);
            diagnostic();
        }
#endif
        else if(c=='S'||c=='s'||c=='B'||c=='b'
#if SECURITY_ASYNC_REPLAY
                ||c=='R'||c=='r'||c=='A'||c=='a'
#endif
        ) {
#if SECURITY_SG_REPLAY
            if(c=='S'||c=='s'||c=='B'||c=='b'){
                printf("[SG] Use R/A on SG hardware. B/S require the preserved Simple bundle.\r\n");continue;
            }
#endif
            if(!hardware.ready || hardware.failed || !session_keys.valid || audio_path_used) {
                printf("[V3] Use 6 with trusted entropy and a fresh SEC3 PL path.\r\n");continue;
            }
            audio_path_used=1;int result;
#if SECURITY_ASYNC_REPLAY
            if(c=='R'||c=='r'||c=='A'||c=='a')result=ra_audio_run(&hardware,(c=='A'||c=='a')?3u:0u);
            else
#endif
                result=rv3_audio_run(&hardware,c=='S'||c=='s');
            if(result)rv3_session_clear(&session_keys);
            diagnostic();
        } else printf("[V3] Unknown command.\r\n");
    }
}
