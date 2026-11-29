/* Diagnostic-only input selector; all streaming/crypto code stays unchanged. */
#include "ff.h"
#include <string.h>
#ifndef PV_INPUT_PATH
#error PV_INPUT_PATH must name an explicitly staged test fixture
#endif
FRESULT __real_f_open(FIL *, const TCHAR *, BYTE);
FRESULT __wrap_f_open(FIL *f, const TCHAR *path, BYTE mode) {
    if (mode == FA_READ && strcmp(path,"0:/input.wav")==0)
        return __real_f_open(f,PV_INPUT_PATH,mode);
    return __real_f_open(f,path,mode);
}
