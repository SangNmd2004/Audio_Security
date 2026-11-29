/* Dedicated TRN1 MMIO acquisition. No audio/DMA/KEM code is run.
 * Base and divider checked against the paired XSA by run_capture.py.
 */
#include <stdint.h>
#ifndef TEST_PROBE
#include "xil_io.h"
#include "xil_printf.h"
#include "xtime_l.h"
#endif
#define BASE 0x40050000u
#define WORDS 31250u
static uint32_t capture_words[WORDS];
static uint32_t rd(unsigned off){return Xil_In32(BASE+off);}
int main(void) {
    XTime begin,now,end;
    unsigned got=0,polls=0,rc=0;
    uint32_t id=rd(0),status=rd(8),fault=rd(0x14),samples=0;
    xil_printf("TRNG_CHECK id=%08x status=%08x fault=%08x div=%u\r\n",
               (unsigned)id,(unsigned)status,(unsigned)fault,(unsigned)rd(0x18));
    if(id!=0x54524e31u || (status&12u) || fault || rd(0x18)!=2000) {
        xil_printf("TRNG_PRECHECK_FAIL no source start\r\n");return 1;
    }
    /* One explicit acquisition start after fresh programming/reset, no retries. */
    XTime_GetTime(&begin);
    Xil_Out32(BASE+4,3);
    while(got<WORDS) {
        status=rd(8);fault=rd(0x14);polls++;
        if((status&12u)||fault){rc=2;break;}
        XTime_GetTime(&now);
        if(now-begin>(XTime)COUNTS_PER_SECOND*180u){rc=3;break;}
        if((status&3u)!=3u)continue;
        uint32_t word=rd(12);
        status=rd(8);fault=rd(0x14);
        if((status&12u)||fault){rc=2;break;}
        capture_words[got++]=word;
    }
    XTime_GetTime(&end);
    samples=rd(0x10);status=rd(8);fault=rd(0x14);
    if((status&12u)||fault)rc=2;
    /* Stop before lengthy UART dump; preserve the pre-stop diagnostics above. */
    Xil_Out32(BASE+4,0);
    unsigned ms=(unsigned)(((end-begin)*1000u)/COUNTS_PER_SECOND);
    xil_printf("TRNG_RESULT rc=%u words=%u samples=%u status=%08x fault=%08x elapsed_ms=%u polls=%u\r\n",
        rc,got,(unsigned)samples,(unsigned)status,(unsigned)fault,ms,polls);
    if(rc || got!=WORDS)return 1; /* never output partial/failed plaintext data */
    xil_printf("CAPTURE_V1 BEGIN bits=1000000 words=31250 order=MSB_FIRST\r\n");
    for(unsigned i=0;i<WORDS;i++)xil_printf("%08x\r\n",(unsigned)capture_words[i]);
    xil_printf("CAPTURE_V1 END PASS\r\n");
    return 0;
}
