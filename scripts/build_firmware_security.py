"""Compile/link ARM firmware offline with existing BSP, into a separate directory.
Run again after platform/BSP regeneration to verify the exported hardware."""
from pathlib import Path
from project_paths import project_file
import subprocess, json, shutil
import re
import argparse
parser=argparse.ArgumentParser()
parser.add_argument('--nominal-lab',action='store_true',help='Separate ELF for nominal-board TRNG loopback; not full operating-range assessment')
args=parser.parse_args()
ROOT=Path(__file__).resolve().parents[1]
VITIS=Path('D:/Xilinx/Vitis/2020.2')
APP=Path('D:/VitisFinal/final1')
BSP=Path('D:/VitisFinal/final/export/final/sw/final/standalone_domain')
OUT=ROOT/('build/security/firmware_nominal' if args.nominal_lab else 'build/security/firmware'); OUT.mkdir(parents=True,exist_ok=True)
backup=ROOT/'archive/security_baseline/vitis_src'; backup.mkdir(parents=True,exist_ok=True)
metadata=APP/'.cproject'
config=metadata.read_text(encoding='utf-8')
config=re.sub(r'(<option\s+[^>]*superClass="xilinx.gnu.compiler.option.optimization.level"[^>]*)(/>)',
              lambda m: re.sub(r'\svalue="[^"]*"','',m[1])+' value="gnu.c.optimization.level.more"'+m[2],config)
metadata.write_text(config,encoding='utf-8')
# Keep IDE's existing source layout, but synchronize hardened copies.
for p in (ROOT/'mlkem_src').iterdir():
    if p.suffix not in ('.c','.h'): continue
    dest=APP/'src'/p.name
    if dest.exists() and not (backup/p.name).exists(): shutil.copy2(dest,backup/p.name)
    shutil.copy2(p,dest)
for name in ['security_board_profile.h','security_registers.h','audio_sd_loopback.h','audio_sd_loopback.c']:
    source=project_file(name);dest=APP/'src'/name
    if dest.exists() and not (backup/name).exists():shutil.copy2(dest,backup/name)
    shutil.copy2(source,dest)
gcc=VITIS/'gnu/aarch32/nt/gcc-arm-none-eabi/bin/arm-none-eabi-gcc.exe'
size=gcc.with_name('arm-none-eabi-size.exe')
flags=['-Wall','-Wextra','-O2','-g3','-mcpu=cortex-a9','-mfpu=vfpv3','-mfloat-abi=hard',
       '-I'+str(BSP/'bspinclude/include'),'-I'+str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),'-I'+str(ROOT/'mlkem_src')]
if args.nominal_lab: flags.append('-DSECURITY_NOMINAL_LOOPBACK_TEST=1')
objects=[]
for src in [ROOT/'firmware/src/vitis_main_custom_board.c',ROOT/'firmware/src/audio_sd_loopback.c',*(ROOT/'mlkem_src').glob('*.c')]:
    obj=OUT/(src.stem+'.o'); objects.append(str(obj))
    subprocess.run([str(gcc),*flags,'-c',str(src),'-o',str(obj)],check=True)
elf=OUT/('final1_nominal_loopback.elf' if args.nominal_lab else 'final1_security_v2.elf')
subprocess.run([str(gcc),*flags,'-Wl,-build-id=none','-specs='+str(APP/'src/Xilinx.spec'),
               '-Wl,-T,'+str(APP/'src/lscript.ld'),'-L'+str(BSP/'bsplib/lib'),'-o',str(elf),
               *objects,'-Wl,--start-group','-lxilffs','-lxil','-lgcc','-lc','-Wl,--end-group'],check=True)
result=subprocess.check_output([str(size),str(elf)],text=True)
(OUT/'size.txt').write_text(result)
(OUT/'build_info.json').write_text(json.dumps({'ELF':str(elf),'optimization':'O2',
    'BSP':str(BSP),'entropy':'nominal-board measured source; lab loopback only' if args.nominal_lab else 'unassessed target fails closed',
    'nominal_lab':args.nominal_lab,'hardware':'Use matching TRNG XSA/bitstream; no operating-range assertion',
    'sd_audio':{'decoder':'1.2 ID=41443132','commands':'6 then S, or fresh PL and 6 then B',
                'block_samples':32768,'tail_samples':64,'delay_samples':28,'PCM_divisor':16}},indent=2))
print(result)
