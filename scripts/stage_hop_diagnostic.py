"""After the user builds bit/LTX, stage and create a separate Vitis launch."""
from pathlib import Path
import argparse,hashlib,json,shutil,xml.etree.ElementTree as ET
ROOT=Path(__file__).resolve().parents[1]
RUN=ROOT/'build/security/zc702_trng/zc702_trng.runs/impl_1'
p=argparse.ArgumentParser()
p.add_argument('--bit',type=Path,default=RUN/'design_1_wrapper.bit')
p.add_argument('--ltx',type=Path,default=RUN/'debug_nets.ltx')
a=p.parse_args()
out=ROOT/'build/security/hop_diagnostic';elf=out/'hop_diagnostic.elf'
for f in [a.bit,a.ltx,elf]:
    if not f.is_file():raise FileNotFoundError(f)
text=a.ltx.read_text(encoding='utf-8')
if 'hop_ila_src' not in text or 'hop_ila_dst' not in text:
    raise ValueError('Old/mismatched LTX: both new hopping ILAs are required. Build bitstream first.')
for source,target in [(a.bit,out/'hop_test.bit'),(a.ltx,out/'hop_test.ltx')]:
    if source.resolve()!=target.resolve():shutil.copy2(source,target)
launch_dir=Path('D:/VitisFinal/final1_system/_ide/launch')
original=launch_dir/'SystemDebugger_final1_system.launch'
tree=ET.parse(original)
attributes={e.get('key'):e for e in tree.getroot()}
attributes['com.xilinx.sdk.tcf.debug.uiapplication.path'].set('value',elf.as_posix())
attributes['com.xilinx.sdk.tcf.debug.uihw.bit.file'].set('value',(out/'hop_test.bit').as_posix())
attributes['com.xilinx.sdk.tcf.debug.uiprogram.fpga'].set('value','true')
mapping=attributes['com.xilinx.sdk.tcf.debug.uiproc.appl.map']
proc=json.loads(mapping.get('value'))
proc['ps7_cortexa9_0']['xilinx.tcf.application']=elf.as_posix()
mapping.set('value',json.dumps(proc,separators=(',',':')))
new=launch_dir/'SystemDebugger_hop_diagnostic.launch'
tree.write(new,encoding='UTF-8',xml_declaration=True)
files=[out/'hop_test.bit',out/'hop_test.ltx',elf]
(out/'staged_build.json').write_text(json.dumps({'launch':str(new),
    'sha256':{f.name:hashlib.sha256(f.read_bytes()).hexdigest() for f in files},
    'public_test_only':True,'audio_launch_unchanged':True},indent=2))
print('HOP_DIAGNOSTIC_STAGED:',out)
print('VITIS_LAUNCH:',new)
