/* Host-only FatFs shim. Never include this directory in a Vitis build. */
#ifndef SD_TEST_FF_H
#define SD_TEST_FF_H
#include <stdio.h>
#include <stdint.h>
typedef unsigned int UINT;
typedef uint64_t FSIZE_t;
typedef int FRESULT;
typedef struct { FILE *file; int input; } FIL;
typedef struct { int unused; } FATFS;
typedef struct { int unused; } FILINFO;
#define FR_OK 0
#define FR_DISK_ERR 1
#define FR_NO_FILE 4
#define FA_READ 1
#define FA_WRITE 2
#define FA_CREATE_NEW 4
FRESULT f_mount(FATFS *,const char *,int);
FRESULT f_open(FIL *,const char *,int);
FRESULT f_read(FIL *,void *,UINT,UINT *);
FRESULT f_write(FIL *,const void *,UINT,UINT *);
FRESULT f_sync(FIL *);
FRESULT f_close(FIL *);
FRESULT f_lseek(FIL *,FSIZE_t);
FRESULT f_stat(const char *,FILINFO *);
FRESULT f_rename(const char *,const char *);
FRESULT f_unlink(const char *);
FSIZE_t f_size(FIL *);
#define f_tell(f) ((FSIZE_t)ftell((f)->file))
#endif
