/* Public functional fixture only. Never deploy this as a secure link. */
#include <stdint.h>
#include <stdio.h>
#include "rekey_v3_audio.h"
#include "sd_stream_worker.h"
#include "mlkem_src/security_crypto.h"
#include "mlkem_src/randombytes.h"
#include "xil_io.h"
#include "sleep.h"
extern int hop_diagnostic_uart_init(void);
extern char inbyte(void);
static rv3_session keys;
static rv3_hw h;
static uint32_t rd(void *c,uint32_t b,uint32_t o){(void)c;return Xil_In32(b+o);}
static void wr(void *c,uint32_t b,uint32_t o,uint32_t v){(void)c;Xil_Out32(b+o,v);}
int main(void) {
    uint8_t master[32],id[8];
    if(hop_diagnostic_uart_init())return -1;
    setvbuf(stdout,NULL,_IONBF,0);usleep(500000);
    printf("PV_HOP_READY PUBLIC_FIXTURE KEM_CALLS=0; arm ILA then G\r\n");
    char c;do{c=inbyte();}while(c!='G');
    if(security_rng_ready())return -1; randombytes(id,sizeof id);
    for(unsigned i=0;i<32;i++)master[i]=(uint8_t)(0xa0u+i);
    h=(rv3_hw){.keys=&keys,.read=rd,.write=wr,.tx=0x40020000u,.rx=0x40030000u,
               .period=199999u,.rx_timeout=200000000u};
    if(rv3_session_begin(&keys,master,id,0))return -1;
    printf("PV_HOP_SESSION PUBLIC_MASTER=a0..bf SESSION=");
    for(unsigned i=0;i<8;i++)printf("%02x",id[i]);
    printf(" KEM_CALLS=0\r\n");
    if(rv3_hw_init(&h) || rv3_hw_prepare(&h))return -1;
    int result=sd_stream_audio_run(&h,3);
    printf("PV_HOP_DONE rc=%d epoch=%lu auth_ok=%lu auth_err=%lu\r\n",result,
           (unsigned long)Xil_In32(h.tx+8),(unsigned long)Xil_In32(h.rx+0x20),
           (unsigned long)Xil_In32(h.rx+0x24));
    for(;;)usleep(100000);
}

