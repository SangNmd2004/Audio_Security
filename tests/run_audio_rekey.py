"""Real encoder/CCM gate/decoder/FIR, baseline vs pauses and four rekeys."""
from pathlib import Path
import json, shutil, subprocess, wave, struct, sys
import xml.etree.ElementTree as ET
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'scripts'))
from audio_reference import model_raw, COEFFICIENTS
OUT=ROOT/'build/security/audio_rekey_sim'; OUT.mkdir(parents=True,exist_ok=True)
BIN=Path('D:/Xilinx/Vivado/2020.2/bin')
def run(exe,args,log=None):
    result=subprocess.run([str(BIN/(exe+'.bat')),*args],cwd=OUT,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    (OUT/(log or exe+'.log')).write_text(result.stdout,encoding='utf-8')
    if result.returncode: raise RuntimeError(result.stdout)
    return result.stdout
def sources(ip):
    ns={'s':'http://www.spiritconsortium.org/XMLSchema/SPIRIT/1685-2009'}
    sets=ET.parse(ip/'component.xml').findall('s:fileSets/s:fileSet',ns)
    fs=next(f for f in sets if f.findtext('s:name',namespaces=ns)=='xilinx_anylanguagebehavioralsimulation_view_fileset')
    files=[ip/f.findtext('s:name',namespaces=ns) for f in fs.findall('s:file',ns)]
    return sorted(files,key=lambda f:0 if f.name.endswith('_pkg.vhd') else 1)
with wave.open(str(ROOT/'Measure/input.wav')) as wav:
    assert wav.getnchannels()==1 and wav.getsampwidth()==2
    pcm=struct.unpack('<1027h',wav.readframes(1027))
(OUT/'input.mem').write_text(''.join(f'{(s*32)&0xffffffff:08x}\n' for s in pcm)+('00000000\n'*(1120-len(pcm))))
enc=Path('D:/DownloadD/New folder/adpcm_en/ipcore/ADPCMEnco_ip_v1_0')
dec=ROOT/'ip_repo/ADPCMDeco_ip_v1_2'
fir=ROOT/'build/security/zc702_trng/zc702_trng.gen/sources_1/bd/design_1/ip/design_1_fir_compiler_1_0'
for mif in fir.rglob('*.mif'): shutil.copy2(mif,OUT/mif.name)
run('xvhdl',['--2008',*[str(f) for f in sources(enc)+sources(dec)],str(fir/'sim/design_1_fir_compiler_1_0.vhd')])
rtl=ROOT/'project_3.srcs/sources_1/new'
files=['sbox.v','subbytes.v','shiftrows_1.v','mixcolumns_1.v','addroundkey.v','key_expansion.v','aes_top_en.v','aes_ccm_stream_wrapper.v','loopback_rx_wrapper.v']
run('xvlog',['--sv',str(BIN.parent/'data/verilog/src/glbl.v'),*[str(rtl/f) for f in files],str(ROOT/'tests/tb_audio_rekey.sv')])
run('xelab',['tb_audio_rekey','glbl','-L','fir_compiler_v7_2_15','-s','audio_sim','-debug','typical'])
for mode in ['baseline','rekey']:
    result=run('xsim',['audio_sim','-runall',*(['-testplusarg','rekey'] if mode=='rekey' else [])],mode+'.log')
    assert 'AUDIO_REKEY_PASS' in result and 'Fatal:' not in result,result
    print(result[result.index('AUDIO_REKEY_PASS'):].splitlines()[0])
baseline=(OUT/'baseline.hex').read_bytes(); paused=(OUT/'rekey.hex').read_bytes()
assert baseline==paused,'Rekey or stalls changed recovered audio samples'
assert len(baseline.splitlines())==1120
raw=[int(x,16) for x in baseline.splitlines()]
raw=[x if x<2**31 else x-2**32 for x in raw]
assert raw==model_raw(pcm,total=1120).tolist(),'Vendor RTL differs from independent codec/FIR integer model'
assert min(raw)<0 and max(raw)>0,'Signed audio was not recovered'
recovered=[max(-32768,min(32767,x//16)) for x in raw[28:28+1027]]
with wave.open(str(OUT/'recovered.wav'),'wb') as wav:
    wav.setparams((1,2,48000,0,'NONE','not compressed'))
    wav.writeframes(struct.pack('<1027h',*recovered))
(OUT/'results.json').write_text(json.dumps({'status':'PASS','comparison':'all 1120 FIR words exactly equal with/without rekeys',
    'real_audio_samples':1027,'rekeys':4,'dma_packets':5,'auth_errors':0,'real_FIR':True,
    'independent_integer_model':'all 1120 raw words exactly equal'},indent=2))
print('AUDIO_REKEY_COMPARE_PASS: exact sample equality, real FIR, gaps/backpressure, four rekeys')
