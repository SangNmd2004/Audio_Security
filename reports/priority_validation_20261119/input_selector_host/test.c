
#include "ff.h"
#include <assert.h>
#include <string.h>
static const char *seen; static BYTE seen_mode;
FRESULT __real_f_open(FIL *f,const TCHAR *p,BYTE m){(void)f;seen=p;seen_mode=m;return 73;}
FRESULT __wrap_f_open(FIL*,const TCHAR*,BYTE);
int main(void){FIL f={0};assert(__wrap_f_open(&f,"0:/input.wav",FA_READ)==73);assert(!strcmp(seen,"0:/PV4031.WAV")&&seen_mode==FA_READ);
assert(__wrap_f_open(&f,"0:/input.wav",2)==73);assert(!strcmp(seen,"0:/input.wav")&&seen_mode==2);
assert(__wrap_f_open(&f,"0:/AR0001.TMP",FA_READ)==73);assert(!strcmp(seen,"0:/AR0001.TMP"));return 0;}
