#include "analog_board.h"
#include "security_board_profile.h"
#include "board_config.h"
#include "xparameters.h"
#include "xspi.h"
#include "xspips.h"
#include <string.h>

#if !SECURITY_CUSTOM_ANALOG_BOARD
#error "analog_board.c requires the separate custom-analog build profile"
#endif

static XSpi dac;
static XSpiPs pll[2];
static unsigned attempted, dac_ready, ps_ready[2];

static void cleanup(void) {
    for (unsigned i = 0; i < 2; i++) {
        if (ps_ready[i]) {
            XSpiPs_Abort(&pll[i]);
            (void)XSpiPs_SetSlaveSelect(&pll[i], 0x0f);
            XSpiPs_Disable(&pll[i]);
        }
    }
    if (dac_ready) {
        (void)XSpi_SetSlaveSelect(&dac, 0);
        XSpi_Stop(&dac);
        XSpi_Reset(&dac);
    }
}

int analog_board_init(void) {
    if (attempted) return -6;
    attempted = 1;
    XSpi_Config *dc = XSpi_LookupConfig(XPAR_SPI_0_DEVICE_ID);
    if (!dc || dc->BaseAddress != 0x41e00000u) return -1;
    XSpiPs_Config *pc[2];
    pc[0] = XSpiPs_LookupConfig(XPAR_PS7_SPI_0_DEVICE_ID);
    if (!pc[0] || pc[0]->BaseAddress != 0xe0006000u) return -1;
    pc[1] = XSpiPs_LookupConfig(XPAR_PS7_SPI_1_DEVICE_ID);
    if (!pc[1] || pc[1]->BaseAddress != 0xe0007000u) return -1;

    int result = -2;
    if (XSpi_CfgInitialize(&dac, dc, dc->BaseAddress) != XST_SUCCESS) goto failed;
    dac_ready = 1;
    XSpi_Reset(&dac);
    if (XSpi_SetOptions(&dac, XSP_MASTER_OPTION | XSP_MANUAL_SSELECT_OPTION) != XST_SUCCESS ||
        XSpi_SetSlaveSelect(&dac, 1) != XST_SUCCESS || XSpi_Start(&dac) != XST_SUCCESS) goto failed;
    XSpi_IntrGlobalDisable(&dac);
    if (XSpi_SetSlaveSelect(&dac, 0) != XST_SUCCESS) goto failed;
    /* Preserve legacy DAC defaults: no 0x46fc write and no ATT_Init. */
    for (unsigned i = 0; i < 2; i++) {
        result = i ? -4 : -3;
        if (XSpiPs_CfgInitialize(&pll[i], pc[i], pc[i]->BaseAddress) != XST_SUCCESS) goto failed;
        ps_ready[i] = 1;
        if (XSpiPs_SetClkPrescaler(&pll[i], XSPIPS_CLK_PRESCALE_16) != XST_SUCCESS ||
            XSpiPs_SetOptions(&pll[i], XSPIPS_MASTER_OPTION | XSPIPS_FORCE_SSELECT_OPTION) != XST_SUCCESS ||
            XSpiPs_SetSlaveSelect(&pll[i], 0x0f) != XST_SUCCESS) goto failed;
    }
    /* The old application sends this exact table on PS1, despite its header label.
     * A successful SPI transfer does not establish device identity or PLL lock. */
    result = -5;
    if (XSpiPs_SetSlaveSelect(&pll[1], 0) != XST_SUCCESS) goto failed;
    for (unsigned i = 0; i < 5; i++) {
        unsigned char bytes[4];
        memcpy(bytes, PLL1_2470MHz[i], sizeof bytes);
        if (XSpiPs_PolledTransfer(&pll[1], bytes, NULL, sizeof bytes) != XST_SUCCESS) goto failed;
    }
    if (XSpiPs_SetSlaveSelect(&pll[1], 0x0f) != XST_SUCCESS) goto failed;
    return 0;
failed:
    cleanup();
    return result;
}
