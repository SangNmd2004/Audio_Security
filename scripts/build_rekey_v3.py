"""Compile V3 separately; never edits the IDE app, BSP, baseline bit or source copies."""
from pathlib import Path
from project_paths import project_file
import argparse,hashlib,json,subprocess
ROOT=Path(__file__).resolve().parents[1]
VITIS=Path('D:/Xilinx/Vitis/2020.2')
APP=Path('D:/VitisFinal/final1')
DEFAULT_BSP=Path('D:/VitisFinal/final/export/final/sw/final/standalone_domain')

def plan(args):
    bsp=args.bsp.resolve()
    sg=getattr(args,'sg',False);async_rekey=args.async_rekey or sg
    stream=getattr(args,'stream',False);analog=getattr(args,'custom_analog',False)
    if analog and not (sg and stream):raise ValueError('--custom-analog requires --sg --stream')
    variant='rekey_sg_firmware' if sg else 'rekey_async_firmware' if async_rekey else 'rekey_v3_firmware'
    if analog:variant='rekey_sg_analog_firmware'
    out=ROOT/'build/security'/(variant+('_nominal' if args.nominal_lab else '_default'))
    sources=[project_file(name) for name in ['rekey_v3_main.c','rekey_v3_session.c','rekey_v3_hw.c',
             'rekey_v3_audio.c','audio_sd_loopback.c','hop_diagnostic_uart.c']]
    if async_rekey:sources += [project_file(n) for n in ['audio_ram_file.c','rekey_async.c']]
    if sg:sources += [project_file(n) for n in ['sg_ownership.c','sg_xilinx.c','rekey_sg_dma.c','rekey_sg_audio.c']]
    elif async_rekey:sources += [project_file(n) for n in ['rekey_async_dma.c','rekey_async_audio.c']]
    # Compiler consumes the established crypto library; do not dump its contents.
    sources+=sorted((ROOT/'mlkem_src').glob('*.c'))
    flags=['-Wall','-Wextra','-O2','-g3','-mcpu=cortex-a9','-mfpu=vfpv3','-mfloat-abi=hard',
           '-I'+str(bsp/'bspinclude/include'),'-I'+str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),'-I'+str(ROOT/'mlkem_src')]
    if stream:sources += [project_file(n) for n in ['sd_stream_worker.c','sd_latency_probe.c']]
    if analog:sources += [ROOT/'firmware/src/analog_board.c'];flags+=['-DSECURITY_CUSTOM_ANALOG_BOARD=1']
    if args.nominal_lab:flags+=['-DSECURITY_NOMINAL_LOOPBACK_TEST=1']
    if async_rekey:flags+=['-DSECURITY_ASYNC_REPLAY=1']
    if sg:flags+=['-DSECURITY_SG_REPLAY=1']
    if stream:flags+=['-DSECURITY_STREAM_WORKER=1']
    return dict(elf=str(out/'rekey_v3.elf'),sources=list(map(str,sources)),flags=flags,
                bsp=str(bsp),workspace_mutation=False,hardware_id='53454333',
                bsp_pairing='compile-check; re-export V3 platform before board use',
                nominal_lab=args.nominal_lab,async_rekey=async_rekey,sg=sg,stream=stream,custom_analog=analog)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--nominal-lab',action='store_true')
    parser.add_argument('--async-rekey',action='store_true',help='Separate RAM replay/scheduler ELF; existing bit V3')
    parser.add_argument('--sg',action='store_true',help='Separate SG diagnostic; requires new SG XSA/BSP before board use')
    parser.add_argument('--stream',action='store_true',help='Include streaming multi-buffer worker modules')
    parser.add_argument('--custom-analog',action='store_true',help='Separate ELF for the confirmed legacy analog board; requires --sg --stream')
    parser.add_argument('--bsp',type=Path,default=DEFAULT_BSP)
    parser.add_argument('--plan',action='store_true')
    args=parser.parse_args();p=plan(args)
    if args.plan:print(json.dumps(p,indent=2));return
    gcc=VITIS/'gnu/aarch32/nt/gcc-arm-none-eabi/bin/arm-none-eabi-gcc.exe'
    elf=Path(p['elf']);out=elf.parent;out.mkdir(parents=True,exist_ok=True);objects=[]
    for source in map(Path,p['sources']):
        obj=out/((('crypto_' if source.parent.name=='mlkem_src' else '')+source.stem)+'.o')
        flags=p['flags']+(['-Werror'] if source.name.startswith(('rekey_v3_','rekey_async','audio_ram','sg_','rekey_sg','sd_','analog_')) else [])
        subprocess.run([str(gcc),*flags,'-c',str(source),'-o',str(obj)],check=True);objects.append(str(obj))
    subprocess.run([str(gcc),*p['flags'],'-Wl,-build-id=none','-specs='+str(APP/'src/Xilinx.spec'),
        '-Wl,-T,'+str(APP/'src/lscript.ld'),'-L'+str(args.bsp/'bsplib/lib'),'-o',str(elf),*objects,
        '-Wl,--start-group','-lxilffs','-lxil','-lgcc','-lc','-Wl,--end-group'],check=True)
    size=subprocess.check_output([str(gcc.with_name('arm-none-eabi-size.exe')),str(elf)],text=True)
    p.update(status='ARM_BUILD_PASS',board=False,sha256=hashlib.sha256(elf.read_bytes()).hexdigest())
    (out/'build_info.json').write_text(json.dumps(p,indent=2),encoding='utf-8')
    (out/'size.txt').write_text(size,encoding='ascii')
    print(size.strip());print('ARM_BUILD_PASS:',elf)
    print('V3 bit/XSA required. This command does not program the board.')
if __name__=='__main__':main()
