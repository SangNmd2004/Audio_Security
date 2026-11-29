/* Diagnostic-only console: bypass BSP stdin/stdout (which may select DCC).
 * PS UART1 must already be routed by the matching PS initialization/XSA.
 * No pinmux, clocks, audio firmware or production-key paths are changed here. */
#include <stddef.h>
#include "xparameters.h"
#include "xstatus.h"
#include "xuartps.h"

#if !defined(XPAR_PS7_UART_1_DEVICE_ID) || !defined(XPAR_PS7_UART_1_BASEADDR)
#error "Hop diagnostic requires PS UART1 enabled in the platform"
#endif
#if XPAR_PS7_UART_1_BASEADDR != 0xE0001000U
#error "Unexpected PS UART1 address; review the board/platform configuration"
#endif

static XUartPs console;
static int console_status; /* 0=not initialized, 1=ready, -1=failed. */

int hop_diagnostic_uart_init(void) {
    XUartPs_Config *cfg;
    XUartPsFormat format = {115200U, XUARTPS_FORMAT_8_BITS,
                           XUARTPS_FORMAT_NO_PARITY, XUARTPS_FORMAT_1_STOP_BIT};
    if (console_status != 0)
        return console_status > 0 ? XST_SUCCESS : XST_FAILURE;
    console_status = -1;
    cfg = XUartPs_LookupConfig(XPAR_PS7_UART_1_DEVICE_ID);
    if (cfg == NULL || cfg->BaseAddress != XPAR_PS7_UART_1_BASEADDR)
        return XST_FAILURE;
    if (XUartPs_CfgInitialize(&console, cfg, cfg->BaseAddress) != XST_SUCCESS)
        return XST_FAILURE;
    if (XUartPs_SetDataFormat(&console, &format) != XST_SUCCESS)
        return XST_FAILURE;
    XUartPs_SetOptions(&console, 0U); /* No hardware flow control. */
    XUartPs_SetOperMode(&console, XUARTPS_OPER_MODE_NORMAL);
    console_status = 1;
    return XST_SUCCESS;
}

/* Linked before libxil: newlib printf/_read use these instead of BSP DCC. */
void outbyte(char byte) {
    if (hop_diagnostic_uart_init() == XST_SUCCESS)
        XUartPs_SendByte(XPAR_PS7_UART_1_BASEADDR, (u8)byte);
}

char inbyte(void) {
    if (hop_diagnostic_uart_init() != XST_SUCCESS)
        return '\0';
    return (char)XUartPs_RecvByte(XPAR_PS7_UART_1_BASEADDR);
}
