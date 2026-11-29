"""Build a separate public-key hopping diagnostic ELF; do not change audio ELF."""
from pathlib import Path
from project_paths import project_file
import subprocess,json,hashlib
import re
ROOT=Path(__file__).resolve().parents[1]
BSP=Path('D:/VitisFinal/final/export/final/sw/final/standalone_domain')
APP=Path('D:/VitisFinal/final1/src')
GCC=Path('D:/Xilinx/Vitis/2020.2/gnu/aarch32/nt/gcc-arm-none-eabi/bin/arm-none-eabi-gcc.exe')
OUT=ROOT/'build/security/hop_diagnostic';OUT.mkdir(parents=True,exist_ok=True)
elf=OUT/'hop_diagnostic.elf'
subprocess.run([str(GCC),'-Wall','-Wextra','-Werror','-O2','-g3','-mcpu=cortex-a9','-mfpu=vfpv3','-mfloat-abi=hard',
    '-I'+str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),'-I'+str(BSP/'bspinclude/include'),str(ROOT/'firmware/src/hop_diagnostic_main.c'),
    str(ROOT/'firmware/src/hop_diagnostic_uart.c'),
    '-specs='+str(APP/'Xilinx.spec'),'-Wl,-T,'+str(APP/'lscript.ld'),'-Wl,-build-id=none',
    '-L'+str(BSP/'bsplib/lib'),'-Wl,--start-group','-lxil','-lgcc','-lc','-Wl,--end-group','-o',str(elf)],check=True)
dump = subprocess.check_output([str(GCC.with_name('arm-none-eabi-objdump.exe')),
    '-d', str(elf)], text=True)
symbols = subprocess.check_output([str(GCC.with_name('arm-none-eabi-nm.exe')),
    '--defined-only', str(elf)], text=True)
for name, target in [('outbyte','XUartPs_SendByte'),('inbyte','XUartPs_RecvByte')]:
    block = re.search(r'<'+name+r'>:\n(.*?)(?=\n\n|\Z)', dump, re.S)
    if not block or target not in block.group(1):
        raise RuntimeError(f'{name} is not routed to physical UART: {target}')
if re.search(r'\bXCoresightPs_Dcc(?:Send|Recv)Byte\b', symbols):
    raise RuntimeError('DCC byte I/O still linked into diagnostic ELF')
(OUT/'build_info.json').write_text(json.dumps({'ELF':str(elf),'purpose':'PUBLIC TEST KEYS, NO AUDIO/SD',
    'sha256':hashlib.sha256(elf.read_bytes()).hexdigest(),'source':'hop_diagnostic_main.c',
    'console':'PS UART1 @ 0xE0001000, 115200 8N1, no flow control',
    'console_source':'hop_diagnostic_uart.c','console_link_check':'PASS',
    'source_sha256':{n:hashlib.sha256((project_file(n)).read_bytes()).hexdigest()
        for n in ('hop_diagnostic_main.c','hop_diagnostic_uart.c')}},indent=2))
print(elf)
print('CONSOLE_LINK_PASS: PS UART1 115200 8N1; DCC byte I/O absent')
