#include "audio_sd_loopback.h"
#include "ff.h"
#include <stdio.h>
#include <string.h>
#include <limits.h>

static FATFS filesystem;
static uint8_t pcm[AUDIO_SD_BLOCK_SAMPLES*2u] __attribute__((aligned(32)));
static uint32_t le32(const uint8_t *p) {
    return (uint32_t)p[0]|((uint32_t)p[1]<<8)|((uint32_t)p[2]<<16)|((uint32_t)p[3]<<24);
}
static uint16_t le16(const uint8_t *p) { return (uint16_t)(p[0]|((uint16_t)p[1]<<8)); }
static void put32(uint8_t *p,uint32_t n) { for(unsigned i=0;i<4;i++) p[i]=(uint8_t)(n>>(8*i)); }
static uint32_t crc_update(uint32_t crc,const uint8_t *p,uint32_t n) {
    while(n--) { crc^=*p++; for(unsigned i=0;i<8;i++) crc=(crc>>1)^((0u-(crc&1u))&0xedb88320u); }
    return crc;
}
static int read_exact(FIL *f,void *p,UINT n) {
    UINT got=0; return f_read(f,p,n,&got)==FR_OK && got==n ? 0:-1;
}
static int write_exact(FIL *f,const void *p,UINT n) {
    UINT wrote=0; return f_write(f,p,n,&wrote)==FR_OK && wrote==n ? 0:-1;
}
static void wav_header(uint8_t h[44],uint32_t rate,uint32_t bytes) {
    memset(h,0,44); memcpy(h,"RIFF",4); put32(h+4,bytes+36); memcpy(h+8,"WAVEfmt ",8);
    put32(h+16,16); h[20]=1; h[22]=1; put32(h+24,rate); put32(h+28,rate*2);
    h[32]=2; h[34]=16; memcpy(h+36,"data",4); put32(h+40,bytes);
}
static int parse_wav(FIL *f,uint32_t *offset,uint32_t *bytes,uint32_t *rate) {
    uint8_t h[24]; uint32_t pos=12, data=0, size=0, sample_rate=0; int fmt=0;
    if(read_exact(f,h,12) || memcmp(h,"RIFF",4) || memcmp(h+8,"WAVE",4)) return -1;
    uint64_t end=(uint64_t)le32(h+4)+8u;
    if(end>f_size(f) || end<12 || end>UINT32_MAX) return -1;
    while((uint64_t)pos+8<=end) {
        if(f_lseek(f,pos)!=FR_OK || read_exact(f,h,8)) return -1;
        uint32_t n=le32(h+4); uint64_t next=(uint64_t)pos+8+n+(n&1u);
        if(next>end) return -1;
        if(!memcmp(h,"fmt ",4)) {
            if(fmt || n<16 || read_exact(f,h,16)) return -1;
            sample_rate=le32(h+4);
            if(le16(h)!=1 || le16(h+2)!=1 || le16(h+12)!=2 || le16(h+14)!=16 ||
               !sample_rate || sample_rate>384000 || le32(h+8)!=sample_rate*2) return -1;
            fmt=1;
        } else if(!memcmp(h,"data",4)) {
            if(data || !n || (n&1u)) return -1;
            data=pos+8; size=n;
        }
        pos=(uint32_t)next;
    }
    if(!fmt || !data || pos!=end || size>UINT32_MAX-36u) return -1;
    *offset=data; *bytes=size; *rate=sample_rate;
    return f_lseek(f,data)==FR_OK ? 0:-1;
}

int audio_sd_loopback(const audio_sd_backend *b,int with_rekey) {
    FIL input,output,verify; FILINFO info;
    int in_open=0,out_open=0,verify_open=0,ok=0;
    uint32_t offset=0,bytes=0,rate=0,emitted=0,stored=0,rekeys=0,clips=0;
    uint32_t source_crc=~0u,output_crc=~0u,readback_crc=~0u;
    char temp[24]={0},final[24]={0}; uint8_t header[44];
    if(!b || !b->tx || !b->rx || !b->transfer || (with_rekey && !b->rekey)) return -1;
    if(f_mount(&filesystem,"0:/",1)!=FR_OK) { printf("[SD] Mount failed.\r\n"); return -1; }
    if(f_open(&input,"0:/input.wav",FA_READ)!=FR_OK) goto cleanup;
    in_open=1;
    if(parse_wav(&input,&offset,&bytes,&rate)) { printf("[SD] Require complete PCM16 mono WAV.\r\n"); goto cleanup; }
    for(unsigned id=1;id<=9999;id++) {
        snprintf(final,sizeof final,"0:/LB%04u.WAV",id);
        snprintf(temp,sizeof temp,"0:/LB%04u.TMP",id);
        FRESULT a=f_stat(final,&info), c=f_stat(temp,&info);
        if(a==FR_NO_FILE && c==FR_NO_FILE) break;
        if((a!=FR_OK && a!=FR_NO_FILE) || (c!=FR_OK && c!=FR_NO_FILE) || id==9999) goto cleanup;
    }
    if(f_open(&output,temp,FA_WRITE|FA_CREATE_NEW)!=FR_OK) goto cleanup;
    out_open=1; wav_header(header,rate,0);
    if(write_exact(&output,header,sizeof header) || f_sync(&output)!=FR_OK) goto cleanup;
    uint32_t samples=bytes/2u;
    uint32_t total=(samples+AUDIO_SD_TAIL_SAMPLES+31u)&~31u;
    printf("SDLOOP_V1 BEGIN samples=%lu rate=%lu rekey=%d delay=%u divisor=%u file=%s\r\n",
           (unsigned long)samples,(unsigned long)rate,with_rekey,AUDIO_SD_DELAY_SAMPLES,AUDIO_SD_PCM_DIVISOR,final);
    for(uint32_t base=0;base<total;) {
        uint32_t n=total-base; if(n>AUDIO_SD_BLOCK_SAMPLES) n=AUDIO_SD_BLOCK_SAMPLES;
        uint32_t real=base<samples ? samples-base:0; if(real>n) real=n;
        if(real && read_exact(&input,pcm,(UINT)(real*2u))) goto cleanup;
        source_crc=crc_update(source_crc,pcm,real*2u);
        for(uint32_t i=0;i<real;i++) b->tx[i]=(uint32_t)((int32_t)(int16_t)le16(pcm+2*i)*32);
        for(uint32_t i=real;i<n;i++) b->tx[i]=0;
        /* Only complete CCM blocks are ever submitted. No padding at rekeys. */
        if(b->transfer(b->context,n)) goto cleanup;
        uint32_t out_bytes=0;
        for(uint32_t i=0;i<n;i++) {
            uint32_t index=base+i;
            if(index<AUDIO_SD_DELAY_SAMPLES || index-AUDIO_SD_DELAY_SAMPLES>=samples) continue;
            int64_t raw=(int32_t)b->rx[i];
            int64_t value=raw>=0 ? raw/AUDIO_SD_PCM_DIVISOR:
                -((-raw+AUDIO_SD_PCM_DIVISOR-1u)/AUDIO_SD_PCM_DIVISOR);
            if(value>32767) { value=32767; clips++; }
            if(value< -32768) { value= -32768; clips++; }
            uint16_t sample=(uint16_t)(int16_t)value;
            pcm[out_bytes++]=(uint8_t)sample; pcm[out_bytes++]=(uint8_t)(sample>>8);
            emitted++;
        }
        output_crc=crc_update(output_crc,pcm,out_bytes);
        if(write_exact(&output,pcm,(UINT)out_bytes) || f_sync(&output)!=FR_OK) goto cleanup;
        stored+=out_bytes/2u;
        base+=n;
        printf("SDLOOP_V1 BLOCK end=%lu saved=%lu\r\n",(unsigned long)base,(unsigned long)emitted);
        if(with_rekey && base<total && base<samples) {
            /* transfer() has proved both DMA completions and exact RX count.
             * SD and KEM may stall arbitrarily here; no audio sample advances. */
            if(b->rekey(b->context)) goto cleanup;
            rekeys++;
        }
    }
    if(emitted!=samples || stored!=samples || f_tell(&input)!=(FSIZE_t)offset+bytes) goto cleanup;
    wav_header(header,rate,bytes);
    if(f_lseek(&output,0)!=FR_OK || write_exact(&output,header,44) || f_sync(&output)!=FR_OK) goto cleanup;
    FRESULT closed=f_close(&output); out_open=0; if(closed!=FR_OK) goto cleanup;
    closed=f_close(&input); in_open=0; if(closed!=FR_OK) goto cleanup;
    if(f_open(&verify,temp,FA_READ)!=FR_OK) goto cleanup;
    verify_open=1;
    uint8_t actual_header[44];
    if(f_size(&verify)!=(FSIZE_t)bytes+44 || read_exact(&verify,actual_header,44) || memcmp(header,actual_header,44)) goto cleanup;
    for(uint32_t left=bytes;left;) {
        UINT n=left>sizeof pcm ? (UINT)sizeof pcm:(UINT)left;
        if(read_exact(&verify,pcm,n)) goto cleanup;
        readback_crc=crc_update(readback_crc,pcm,n); left-=n;
    }
    closed=f_close(&verify); verify_open=0; if(closed!=FR_OK || readback_crc!=output_crc) goto cleanup;
    if(f_rename(temp,final)!=FR_OK) goto cleanup;
    printf("SDLOOP_V1 COMPLETE samples=%lu rate=%lu rekeys=%lu input_crc32=%08lx output_crc32=%08lx clips=%lu file=%s\r\n",
           (unsigned long)emitted,(unsigned long)rate,(unsigned long)rekeys,
           (unsigned long)~source_crc,(unsigned long)~output_crc,(unsigned long)clips,final);
    ok=1;
cleanup:
    if(verify_open) (void)f_close(&verify);
    if(out_open) (void)f_close(&output);
    if(in_open) (void)f_close(&input);
    if(!ok) printf("SDLOOP_V1 FAIL saved=%lu rekeys=%lu partial=%s; no completed WAV published.\r\n",
                   (unsigned long)stored,(unsigned long)rekeys,temp);
    (void)f_mount(NULL,"0:/",0);
    return ok?0:-1;
}
