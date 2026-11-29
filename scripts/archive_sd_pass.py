"""Freeze SD board PASS evidence without rebuilding or programming hardware."""
from pathlib import Path
from project_paths import project_file
from datetime import datetime, timezone, timedelta
import argparse, hashlib, json, shutil, subprocess, sys, zipfile
import xml.etree.ElementTree as ET

ROOT=Path(__file__).resolve().parents[1]
def sha(path):
    h=hashlib.sha256()
    with path.open('rb') as f:
        for block in iter(lambda:f.read(1024*1024),b''): h.update(block)
    return h.hexdigest()
def main():
    p=argparse.ArgumentParser()
    p.add_argument('--output',type=Path,default=Path('E:/LB0001.WAV'))
    p.add_argument('--baseline',type=Path,default=Path('E:/LB0002.WAV'))
    p.add_argument('--input',type=Path,default=ROOT/'Measure/input.wav')
    p.add_argument('--log',type=Path,default=ROOT/'docs/uart_sd.txt')
    p.add_argument('--xsa',type=Path,default=ROOT/'build/security/zc702_trng/design_1_wrapper.xsa')
    args=p.parse_args()
    launch=Path('D:/VitisFinal/final1_system/_ide/launch/SystemDebugger_final1_system.launch')
    attributes={e.get('key'):e.get('value') for e in ET.parse(launch).getroot()}
    bit=Path(attributes['com.xilinx.sdk.tcf.debug.uihw.bit.file'])
    elf=Path(attributes['com.xilinx.sdk.tcf.debug.uiapplication.path'])
    for f in [args.input,args.output,args.baseline,args.log,args.xsa,launch,bit,elf]:
        if not f.is_file(): raise FileNotFoundError(f)
    with zipfile.ZipFile(args.xsa) as z:
        bits=[n for n in z.namelist() if n.endswith('.bit')]
        if len(bits)!=1 or hashlib.sha256(z.read(bits[0])).hexdigest()!=sha(bit):
            raise ValueError('Launch bitstream does not match the selected XSA')
    now=datetime.now(timezone(timedelta(hours=7)))
    name='sd_loopback_'+now.strftime('%Y%m%d_%H%M%S_%f')
    dest=ROOT/'archive/validated_runs'/name
    dest.mkdir(parents=True,exist_ok=False)
    records=[]
    def copy(source,relative):
        source=Path(source); target=dest/relative
        target.parent.mkdir(parents=True,exist_ok=True)
        before=sha(source); shutil.copy2(source,target)
        if sha(target)!=before: raise ValueError(f'Copy checksum mismatch: {source}')
        records.append({'file':target.relative_to(dest).as_posix(),'source':str(source.resolve()),
                        'bytes':target.stat().st_size,'sha256':before})
    for f,relative in [(args.input,'audio/input.wav'),(args.output,'audio/LB0001.WAV'),
                       (args.baseline,'audio/LB0002.WAV'),(args.log,'evidence/uart_sd.txt'),
                       (args.xsa,'hardware/'+args.xsa.name),(bit,'hardware/'+bit.name),
                       (elf,'firmware/'+elf.name),(launch,'configuration/'+launch.name)]: copy(f,relative)
    # Recheck archived bytes, not files remaining on the removable SD card.
    command=[sys.executable,str(ROOT/'scripts/verify_sd_loopback.py'),
             '--input',str(dest/'audio/input.wav'),'--output',str(dest/'audio/LB0001.WAV'),
             '--baseline',str(dest/'audio/LB0002.WAV'),'--log',str(dest/'evidence/uart_sd.txt'),
             '--report',str(dest/'evidence/verification.json')]
    result=subprocess.run(command,cwd=ROOT,text=True,capture_output=True)
    (dest/'evidence/verification_stdout.txt').write_text(result.stdout+result.stderr,encoding='utf-8')
    if result.returncode: raise RuntimeError(result.stdout+result.stderr)
    report=json.loads((dest/'evidence/verification.json').read_text())
    if report['status']!='PASS' or not report['baseline_equal']: raise ValueError(report)
    for directory in ['mlkem_src','rtl','ip_repo/ADPCMDeco_ip_v1_2','project_3.srcs/sources_1/new']:
        for f in sorted((ROOT/directory).rglob('*')):
            if f.is_file() and f.suffix.lower() not in ('.o','.d','.dll','.exe','.zip'):
                copy(f,'source/'+f.relative_to(ROOT).as_posix())
    for name_ in ['vitis_main_custom_board.c','audio_sd_loopback.c','audio_sd_loopback.h',
                  'security_registers.h','security_board_profile.h','board_config.h','api.h','dac3171_constraints.xdc']:
        copy(project_file(name_),'source/'+name_)
    for directory in ['scripts','tests']:
        for f in sorted((ROOT/directory).rglob('*')):
            if f.is_file() and '__pycache__' not in f.parts and f.suffix.lower() in ('.py','.tcl','.c','.h','.v','.sv','.vhd'):
                copy(f,'source/'+f.relative_to(ROOT).as_posix())
    for f in [ROOT/'docs/SD_AUDIO_REKEY_TEST.md',ROOT/'docs/ADPCM_LOOPBACK_FIX.md',
              ROOT/'build/security/firmware_nominal/build_info.json',ROOT/'build/security/firmware_nominal/size.txt',
              ROOT/'build/security/zc702_trng/zc702_trng.srcs/sources_1/bd/design_1/design_1.bd']:
        copy(f,'configuration/'+f.name)
    for directory in ['audio_rekey_sim','adpcm_stream_sim','sd_audio_tests','audio_verifier_tests']:
        f=ROOT/'build/security'/directory/'results.json'
        if f.is_file(): copy(f,'evidence/host_tests/'+directory+'.json')
    manifest={'created':now.isoformat(),'milestone':'ZC702 SD audio loopback with ADPCM and drained-boundary rekeys',
              'verification':report,'launch_bit_matches_xsa':True,'user_reported_all_tasks_passed':True,
              'scope':'One nominal-board SD loopback run; source snapshot taken at archive time; no RF/production certification implied',
              'files':records}
    (dest/'manifest.json').write_text(json.dumps(manifest,indent=2,ensure_ascii=False),encoding='utf-8')
    (dest/'README.md').write_text(f'''# ZC702 SD audio PASS

Archived: {now.isoformat()}

- PCM16 mono, {report['samples']} samples, {report['sample_rate']} Hz.
- {report['rekeys']} rekeys; all output PCM samples equal independent codec/FIR model.
- SD baseline and rekey audio are equal. Output CRC32: {report['output_crc32']}.
- Archived files were reverified successfully; evidence/verification.json.
- Launch bitstream SHA256 matches the bitstream inside the archived XSA.
- Hardware and firmware paths come from the saved Vitis launch configuration.
- Source files are a snapshot at archive time, not a claim of reproducible bitstream rebuilding.
- No synthesis, implementation or programming was performed for this archive.

Audio files, UART evidence, hardware XSA/bit, ELF, launch configuration and source
snapshot are included. manifest.json records original paths and SHA256 hashes.
SHA256SUMS.txt covers every archived file except itself. Keep this directory
unchanged. A sibling ZIP contains the same snapshot.

Evidence scope: tested nominal ZC702 internal loopback, with pauses at drained
DMA/CCM boundaries. ADPCM remains lossy relative to source PCM. This milestone
does not certify arbitrary mid-frame rekeys, RF packet recovery or power-failure recovery.
''',encoding='utf-8')
    sums=''.join(f'{sha(f)}  {f.relative_to(dest).as_posix()}\n' for f in sorted(dest.rglob('*')) if f.is_file())
    (dest/'SHA256SUMS.txt').write_text(sums,encoding='utf-8')
    archive=dest.with_suffix('.zip')
    with zipfile.ZipFile(archive,'x',zipfile.ZIP_DEFLATED,compresslevel=6) as z:
        for f in sorted(dest.rglob('*')):
            if f.is_file(): z.write(f,f.relative_to(dest).as_posix())
    with zipfile.ZipFile(archive) as z:
        if z.testzip() is not None: raise ValueError('ZIP integrity failure')
    receipt={'archive_directory':str(dest),'zip':str(archive),'zip_sha256':sha(archive),
             'verification':report,'launch_bit_matches_xsa':True,'created':now.isoformat()}
    receipt_path=ROOT/'docs/results'/f'{dest.name}.json';receipt_path.parent.mkdir(parents=True,exist_ok=True)
    receipt_path.write_text(json.dumps(receipt,indent=2),encoding='utf-8')
    print(json.dumps(receipt,indent=2))
if __name__=='__main__': main()
