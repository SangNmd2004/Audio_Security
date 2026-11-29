import json,shutil,subprocess,wave
from pathlib import Path
root=Path('D:/XilinxProjects/project_3'); out=root/'reports/priority_validation_20261119'; test=out/'input_selector_host'; test.mkdir(exist_ok=False)
(test/'ff.h').write_text('typedef unsigned char BYTE; typedef char TCHAR; typedef int FRESULT; typedef struct {int unused;} FIL;\n#define FA_READ 1\n#define FR_OK 0\n',encoding='ascii')
(test/'test.c').write_text(r'''
#include "ff.h"
#include <assert.h>
#include <string.h>
static const char *seen; static BYTE seen_mode;
FRESULT __real_f_open(FIL *f,const TCHAR *p,BYTE m){(void)f;seen=p;seen_mode=m;return 73;}
FRESULT __wrap_f_open(FIL*,const TCHAR*,BYTE);
int main(void){FIL f={0};assert(__wrap_f_open(&f,"0:/input.wav",FA_READ)==73);assert(!strcmp(seen,"0:/PV4031.WAV")&&seen_mode==FA_READ);
assert(__wrap_f_open(&f,"0:/input.wav",2)==73);assert(!strcmp(seen,"0:/input.wav")&&seen_mode==2);
assert(__wrap_f_open(&f,"0:/AR0001.TMP",FA_READ)==73);assert(!strcmp(seen,"0:/AR0001.TMP"));return 0;}
''',encoding='ascii')
exe=test/'test.exe'
subprocess.run([shutil.which('gcc'),'-O2','-Wall','-Wextra','-Werror','-DPV_INPUT_PATH="0:/PV4031.WAV"','-I'+str(test),str(out/'input_select.c'),str(test/'test.c'),'-o',str(exe)],check=True)
subprocess.run([str(exe)],check=True)
(test/'results.json').write_text(json.dumps({'status':'HOST_SELECTOR_PASS','cases':['read input redirected','write input unchanged','other path unchanged'],'scope':'path selection only'}),encoding='utf-8')
fixtures=out/'fixtures'; fixtures.mkdir(exist_ok=True)
with wave.open(str(out/'original_input.wav'),'rb') as w: raw=w.readframes(4033)
for n in [4031,4032,4033]:
    with wave.open(str(fixtures/f'edge_{n}.wav'),'wb') as w:
        w.setnchannels(1);w.setsampwidth(2);w.setframerate(48000);w.writeframes(raw[:n*2])
for n in [4068,4095,4096,4097,8192]: shutil.copy2(root/f'build/security/streaming_next_fixtures_20261118/edge_{n}.wav',fixtures/f'edge_{n}.wav')
print('HOST_SELECTOR_PASS; eight EOF fixtures prepared without modifying production source')
