#ifndef SECURITY_REGISTERS_H
#define SECURITY_REGISTERS_H
/* Protocol v2. Write full staging banks, RX commit first, TX commit last.
 * Software must quiesce both DMA directions before rekey. */
#define SEC_TX_HOP_PENDING 0x10u
#define SEC_TX_ENC_PENDING 0x24u
#define SEC_TX_SESSION_LO  0x34u
#define SEC_TX_SESSION_HI  0x38u
#define SEC_TX_HOP_PERIOD  0x3cu
#define SEC_RX_ENC_PENDING 0x10u
#define SEC_RX_SESSION_LO  0x24u
#define SEC_RX_SESSION_HI  0x28u
#define SEC_CONTROL        0x20u
#define SEC_COMMIT         0x02u
#define SEC_ADPCM_ID_OFFSET 0x0cu
#define SEC_ADPCM_STREAM_ID 0x41443132u /* AD12: finite-stream + signed symbol fix */
/* Actual project_3 BD PS clock configuration: FCLK0=20 MHz, FCLK1=200 MHz. */
#define SEC_CRYPTO_CLOCK_HZ 20000000u
#define SEC_DDS_CLOCK_HZ    200000000u
#endif
