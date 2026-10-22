#include "audio_sd_loopback.h"
#include "ff.h"
#include <stdlib.h>
#include <string.h>
#include <assert.h>
#include <sys/stat.h>

static int mode,blocks,rekeys;
static uint32_t tx[AUDIO_SD_BLOCK_SAMPLES],rx[AUDIO_SD_BLOCK_SAMPLES];
static uint32_t delay[AUDIO_SD_DELAY_SAMPLES],index_;
static const char *native(const char *p) { return !strncmp(p,"0:/",3)?p+3:p; }
FRESULT f_mount(FATFS *f,const char *p,int opt) { (void)f;(void)p;(void)opt;return FR_OK; }
FRESULT f_open(FIL *f,const char *path,int flags) {
    path=native(path);
    if(flags&FA_CREATE_NEW) { FILE *check=fopen(path,"rb"); if(check) { fclose(check);return FR_DISK_ERR; } }
    f->input=!strcmp(path,"input.wav");
    f->file=fopen(path,(flags&FA_WRITE)?"w+b":"rb"); return f->file?FR_OK:FR_NO_FILE;
}
FRESULT f_read(FIL *f,void *p,UINT n,UINT *got) {
    if(mode==1 && f->input && ftell(f->file)>=44 && n>16) n--;
    *got=(UINT)fread(p,1,n,f->file);
    if(mode==5 && !f->input && n>44 && *got) ((uint8_t *)p)[0]^=1;
    return ferror(f->file)?FR_DISK_ERR:FR_OK;
}
FRESULT f_write(FIL *f,const void *p,UINT n,UINT *wrote) {
    if(mode==2 && ftell(f->file)>=44 && n) n--;
    *wrote=(UINT)fwrite(p,1,n,f->file); return ferror(f->file)?FR_DISK_ERR:FR_OK;
}
FRESULT f_sync(FIL *f) { return mode==3 || fflush(f->file)?FR_DISK_ERR:FR_OK; }
FRESULT f_close(FIL *f) { return fclose(f->file)?FR_DISK_ERR:FR_OK; }
FRESULT f_lseek(FIL *f,FSIZE_t at) { return fseek(f->file,(long)at,SEEK_SET)?FR_DISK_ERR:FR_OK; }
FSIZE_t f_size(FIL *f) { long at=ftell(f->file); fseek(f->file,0,SEEK_END);long n=ftell(f->file);fseek(f->file,at,SEEK_SET);return (FSIZE_t)n; }
FRESULT f_stat(const char *p,FILINFO *info) { struct stat st;(void)info;return stat(native(p),&st)?FR_NO_FILE:FR_OK; }
FRESULT f_rename(const char *a,const char *b) { return mode==4 || rename(native(a),native(b))?FR_DISK_ERR:FR_OK; }
FRESULT f_unlink(const char *p) { return remove(native(p))?FR_DISK_ERR:FR_OK; }
static int transfer(void *unused,uint32_t n) {
    (void)unused; assert(n && !(n&31u) && n<=AUDIO_SD_BLOCK_SAMPLES);
    if(mode==6 && blocks==1) return -1;
    /* Delayed identity with the target FIR DC scaling, deliberately preserving
     * state across calls. Tests file accounting only, not ADPCM quality. */
    for(uint32_t i=0;i<n;i++) {
        rx[i]=delay[index_]; delay[index_]=(uint32_t)((int32_t)tx[i]/2);
        index_=(index_+1u)%AUDIO_SD_DELAY_SAMPLES;
    }
    blocks++; return 0;
}
static int rekey(void *unused) { (void)unused; assert(blocks>0);rekeys++;return mode==7?-1:0; }
int main(int argc,char **argv) {
    mode=argc>1?atoi(argv[1]):0;
    audio_sd_backend b={NULL,tx,rx,transfer,rekey};
    int result=audio_sd_loopback(&b,1);
    printf("SD_MOCK result=%d blocks=%d rekeys=%d\n",result,blocks,rekeys);
    return result?1:0;
}
