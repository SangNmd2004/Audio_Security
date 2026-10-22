"""Full packaged decoder AXI simulation; no synthesis or implementation."""
from pathlib import Path
import argparse
import json
import subprocess
import xml.etree.ElementTree as ET
ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser()
p.add_argument('--original',action='store_true',help='Reproduce the original finite-stream failure')
args=p.parse_args()
ip=Path('D:/DownloadD/New folder/adpcm_de/ipcore/ADPCMDeco_ip_v1_0') if args.original else ROOT/'ip_repo/ADPCMDeco_ip_v1_2'
out=ROOT/'build/security'/('adpcm_original_sim' if args.original else 'adpcm_stream_sim')
out.mkdir(parents=True,exist_ok=True)
bin=Path('D:/Xilinx/Vivado/2020.2/bin')
def run(exe,arguments):
    result=subprocess.run([str(bin/(exe+'.bat')),*arguments],cwd=out,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    (out/(exe+'.log')).write_text(result.stdout,encoding='utf-8')
    if result.returncode: raise RuntimeError(result.stdout)
    return result.stdout
ns={'s':'http://www.spiritconsortium.org/XMLSchema/SPIRIT/1685-2009'}
root=ET.parse(ip/'component.xml').getroot()
fileset=next(f for f in root.findall('s:fileSets/s:fileSet',ns) if f.findtext('s:name',namespaces=ns)=='xilinx_anylanguagebehavioralsimulation_view_fileset')
sources=[ip/f.findtext('s:name',namespaces=ns) for f in fileset.findall('s:file',ns)]
# Explicit package dependency appears after consumers in the MATLAB manifest.
sources.sort(key=lambda f: 0 if f.name.endswith('_pkg.vhd') else 1)
run('xvhdl',['--2008',*[str(s) for s in sources]])
run('xvlog',['--sv',str(ROOT/'tests/tb_adpcm_stream.sv')])
run('xelab',['tb_adpcm_stream','-s','adpcm_sim','-debug','typical'])
result=run('xsim',['adpcm_sim','-runall',*(['-testplusarg','original'] if args.original else [])])
passed='ADPCM_STREAM_PASS' in result and 'Fatal:' not in result
reproduced=args.original and 'Timeout: input=64 output=62 packets=0' in result
(out/'results.json').write_text(json.dumps({'status':'REPRODUCED' if reproduced else ('PASS' if passed else 'FAIL'),'ip':str(ip),'log':'xsim.log'},indent=2))
print(result)
if not passed and not reproduced: raise SystemExit(1)
