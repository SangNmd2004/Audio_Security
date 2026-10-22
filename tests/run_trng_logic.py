"""Behavioral simulation only: no FPGA synthesis, implementation or app build."""
from pathlib import Path
import subprocess
ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/security/trng_sim';OUT.mkdir(parents=True,exist_ok=True)
BIN=Path('D:/Xilinx/Vivado/2020.2/bin')
def run(exe,args):
    p=subprocess.run([str(BIN/(exe+'.bat')),*args],cwd=OUT,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    (OUT/(exe+'.log')).write_text(p.stdout)
    if p.returncode: raise RuntimeError(p.stdout)
    return p.stdout
run('xvhdl',['--2008',str(ROOT/'third_party/neoTRNG/neoTRNG.vhd'),str(ROOT/'rtl/security_trng_raw.vhd')])
run('xvlog',['--sv',str(ROOT/'rtl/security_trng_axi.v'),str(ROOT/'tests/tb_trng.sv')])
run('xelab',['tb_trng','-s','trng_sim','-debug','typical'])
result=run('xsim',['trng_sim','-runall'])
assert 'TRNG_LOGIC_PASS' in result and 'Fatal:' not in result, result
print(result)
