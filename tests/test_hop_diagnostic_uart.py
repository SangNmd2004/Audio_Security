"""Exercise physical UART routing even when the BSP console selects DCC."""
from pathlib import Path
import json
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'build/security/hop_uart_tests'
PARAMS = '''
#define XPAR_PS7_UART_1_DEVICE_ID 0
#define XPAR_PS7_UART_1_BASEADDR 0xE0001000U
#define STDIN_BASEADDRESS 0xF8800000U
#define STDOUT_BASEADDRESS 0xF8800000U
'''
HEADER = '''
#include <stdint.h>
#include "xstatus.h"
typedef uint8_t u8;
typedef uint16_t u16;
typedef uint32_t u32;
typedef struct { u16 DeviceId; u32 BaseAddress; } XUartPs_Config;
typedef struct { XUartPs_Config Config; } XUartPs;
typedef struct { u32 BaudRate, DataBits, Parity, StopBits; } XUartPsFormat;
#define XUARTPS_FORMAT_8_BITS 0
#define XUARTPS_FORMAT_NO_PARITY 4
#define XUARTPS_FORMAT_1_STOP_BIT 0
#define XUARTPS_OPER_MODE_NORMAL 0
XUartPs_Config *XUartPs_LookupConfig(u16);
int XUartPs_CfgInitialize(XUartPs *, XUartPs_Config *, u32);
int XUartPs_SetDataFormat(XUartPs *, XUartPsFormat *);
void XUartPs_SetOptions(XUartPs *, u16);
void XUartPs_SetOperMode(XUartPs *, u8);
void XUartPs_SendByte(u32, u8);
u8 XUartPs_RecvByte(u32);
'''
HARNESS = '''
#include <assert.h>
#include <stdlib.h>
#include "xuartps.h"
#include "xparameters.h"
extern void outbyte(char);
extern char inbyte(void);
extern int hop_diagnostic_uart_init(void);
static int scenario, lookups, initialized, formatted, options, normal, tx, rx;
static XUartPs_Config config = {0, XPAR_PS7_UART_1_BASEADDR};
XUartPs_Config *XUartPs_LookupConfig(u16 id) {
    assert(id == XPAR_PS7_UART_1_DEVICE_ID); lookups++;
    if(scenario == 2) return 0;
    if(scenario == 5) config.BaseAddress = 0xF8800000U;
    return &config;
}
int XUartPs_CfgInitialize(XUartPs *p, XUartPs_Config *c, u32 base) {
    assert(base == XPAR_PS7_UART_1_BASEADDR); p->Config = *c; initialized++;
    return scenario == 3 ? XST_FAILURE : XST_SUCCESS;
}
int XUartPs_SetDataFormat(XUartPs *p, XUartPsFormat *f) {
    assert(p->Config.BaseAddress == XPAR_PS7_UART_1_BASEADDR);
    assert(f->BaudRate == 115200 && f->DataBits == XUARTPS_FORMAT_8_BITS);
    assert(f->Parity == XUARTPS_FORMAT_NO_PARITY);
    assert(f->StopBits == XUARTPS_FORMAT_1_STOP_BIT); formatted++;
    return scenario == 4 ? XST_FAILURE : XST_SUCCESS;
}
void XUartPs_SetOptions(XUartPs *p, u16 value) {
    assert(p->Config.BaseAddress == XPAR_PS7_UART_1_BASEADDR);
    assert(value == 0); options++;
}
void XUartPs_SetOperMode(XUartPs *p, u8 mode) {
    assert(p->Config.BaseAddress == XPAR_PS7_UART_1_BASEADDR);
    assert(mode == XUARTPS_OPER_MODE_NORMAL); normal++;
}
void XUartPs_SendByte(u32 base, u8 data) {
    assert(base == XPAR_PS7_UART_1_BASEADDR && data == 'A');
    assert(formatted == 1 && options == 1 && normal == 1); tx++;
}
u8 XUartPs_RecvByte(u32 base) {
    assert(base == XPAR_PS7_UART_1_BASEADDR);
    assert(formatted == 1 && options == 1 && normal == 1); rx++; return '1';
}
int main(int argc, char **argv) {
    assert(argc == 2); scenario = atoi(argv[1]);
    if(scenario >= 2) {
        assert(hop_diagnostic_uart_init() != XST_SUCCESS);
        outbyte('A'); assert(inbyte() == 0); assert(tx == 0 && rx == 0);
    } else if(scenario == 1) {
        assert(inbyte() == '1'); outbyte('A');
    } else { outbyte('A'); assert(inbyte() == '1'); }
    assert(lookups == 1);
    if(scenario < 2) {
        assert(hop_diagnostic_uart_init() == XST_SUCCESS);
        assert(initialized == 1 && tx == 1 && rx == 1);
    }
    return 0;
}
'''


def main():
    source = ROOT / 'firmware/src/hop_diagnostic_uart.c'
    if not source.is_file():
        raise SystemExit('FAIL: missing physical UART console implementation')
    cc = shutil.which('gcc')
    if not cc:
        raise SystemExit('Host GCC is required; no tests were run')
    OUT.mkdir(parents=True, exist_ok=True)
    cases = ['tx_first', 'rx_first', 'missing_config', 'init_failure',
             'format_failure', 'wrong_base']
    with tempfile.TemporaryDirectory(dir=OUT) as name:
        tmp = Path(name)
        (tmp / 'xparameters.h').write_text(PARAMS, encoding='ascii')
        (tmp / 'xstatus.h').write_text('#define XST_SUCCESS 0\n#define XST_FAILURE 1\n', encoding='ascii')
        (tmp / 'xuartps.h').write_text(HEADER, encoding='ascii')
        (tmp / 'main.c').write_text(HARNESS, encoding='ascii')
        exe = tmp / 'uart_test.exe'
        subprocess.run([cc, '-Wall', '-Wextra', '-Werror', '-I'+str(tmp),
                        str(source), str(tmp / 'main.c'), '-o', str(exe)], check=True)
        for index in range(len(cases)):
            subprocess.run([str(exe), str(index)], check=True)
    (OUT / 'results.json').write_text(json.dumps({
        'status': 'HOST_MOCK_PASS', 'cases': cases,
        'bsp_console': 'DCC', 'diagnostic_console': 'PS UART1 115200 8N1',
        'board_verified': False}, indent=2), encoding='utf-8')
    print('PASS: 6 UART routing/init/failure cases; DCC BSP; board pending')


if __name__ == '__main__':
    main()
