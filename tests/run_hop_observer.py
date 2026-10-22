"""PRF, XPM handshake, FTW pipeline and passive records vs independent checker."""
from pathlib import Path
import json,subprocess,sys
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'scripts'))
from verify_hop_ila import verify
OUT=ROOT/'build/security/hop_observer_sim';OUT.mkdir(parents=True,exist_ok=True)
BIN=Path('D:/Xilinx/Vivado/2020.2/bin');RTL=ROOT/'project_3.srcs/sources_1/new'
def run(exe,args):
    p=subprocess.run([str(BIN/(exe+'.bat')),*args],cwd=OUT,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    (OUT/(exe+'.log')).write_text(p.stdout,encoding='utf-8')
    if p.returncode: raise RuntimeError(p.stdout)
    return p.stdout
files=['sbox.v','subbytes.v','shiftrows_1.v','mixcolumns_1.v','addroundkey.v','key_expansion.v','aes_top_en.v','aes_ccm_stream_wrapper.v','ctr.v','prf_hopper_top.v']
run('xvlog',['--sv',str(BIN.parent/'data/verilog/src/glbl.v'),str(BIN.parent/'data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv'),
    *[str(RTL/f) for f in files],str(ROOT/'rtl/hop_test_observer.v'),str(ROOT/'tests/tb_hop_observer.sv')])
run('xelab',['tb_hop_observer','glbl','-s','hop_observer_sim','-debug','typical'])
s=run('xsim',['hop_observer_sim','-runall']);assert 'HOP_OBSERVER_RTL_PASS' in s and 'Fatal:' not in s,s
report=verify(OUT/'src.csv',OUT/'dst.csv',7,count=128)
report['scope']='Behavioral RTL, not board measurement';(OUT/'results.json').write_text(json.dumps(report,indent=2))
print(json.dumps(report,indent=2))
