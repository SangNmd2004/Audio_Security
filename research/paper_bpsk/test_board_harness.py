"""Test the acquisition wrapper before any FPGA programming; no board access."""
import hashlib
import json
import math
import subprocess
from datetime import datetime
from pathlib import Path
import reference

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
OUT = ROOT/'reports/paper_bpsk_board_20261126'/('harness_sim_'+datetime.now().strftime('%H%M%S'))
OUT.mkdir(exist_ok=False)
reference.generate(OUT)
tb = '''`timescale 1ns/1ps
module tb_harness;
reg clk=0;always #2.5 clk=~clk;
reg resetn=0;wire [63:0] record;wire tick;
paper_bpsk_harness dut(.clk(clk),.resetn(resetn),.record(record),.tick(tick));
integer f,i;
initial begin
 f=$fopen("records.hex","w");repeat(8)@(negedge clk);resetn=1;
 repeat(70000)@(negedge clk);
 resetn=0;repeat(8)@(negedge clk);resetn=1;
 repeat(140000)@(negedge clk);
 $fclose(f);$display("HARNESS_SIM_COMPLETE");$finish;
end
always @(negedge clk)if(tick)$fdisplay(f,"%016h",record);
initial begin #2000000;$fatal(1,"timeout");end
endmodule
'''
(OUT/'tb_harness.sv').write_text(tb)
BIN=Path('D:/Xilinx/Vivado/2020.2/bin')
stages=[('compile',[str(BIN/'xvlog.bat'),'--sv',str(HERE/'beritelli_bpsk.v'),str(HERE/'paper_bpsk_harness.v'),str(OUT/'tb_harness.sv')]),
        ('elaborate',[str(BIN/'xelab.bat'),'tb_harness','-s','harness_sim']),
        ('simulate',[str(BIN/'xsim.bat'),'harness_sim','-runall'])]
for name,cmd in stages:
    p=subprocess.run(cmd,cwd=OUT,capture_output=True,text=True,errors='replace',timeout=150)
    (OUT/(name+'.log')).write_text(p.stdout+p.stderr,encoding='utf-8')
    assert p.returncode==0,name
    if name=='simulate':assert 'HARNESS_SIM_COMPLETE' in p.stdout

def decode(record):
    return {'sample':record&1023,'sel':(record>>10)&1,'tw':(record>>11)&1023,
            'cycle':(record>>21)&0xffffffff,'valid':(record>>53)&1,'reserved':record>>54}

def expected(n):
    w=(n>>6)&1023;r=n&63
    phase=(32*w*(w-1)+r*w)%1024
    return min(1023,max(0,math.floor(511.5*(1+math.sin(2*math.pi*((phase+512*((n>>5)&1))%1024)/1024))+.5)))

records=[decode(int(v,16)) for v in (OUT/'records.hex').read_text().split()]
assert len(records)>6000
seen=set();restarts=0;prev=None
for rec in records:
    n=rec['cycle']
    assert rec['valid'] and not rec['reserved'] and n%32==15
    assert rec['tw']==(n>>6)&1023 and rec['sel']==(n>>5)&1
    assert rec['sample']==expected(n),(n,rec,expected(n))
    seen.add((rec['tw'],rec['sel']))
    if prev is not None:
        if n<prev:restarts+=1
        else:assert n-prev==32
    prev=n
assert len(seen)==2048 and restarts==1
result={'status':'HARNESS_SIM_PASS','board':False,'records_checked':len(records),'mismatches':0,
        'TW_SEL_combinations':len(seen),'reset_restarts':restarts,
        'decimation_cycles':32,'hop_dwell_cycles':64,'symbol_cycles':32,
        'core_unchanged':True,'scope':'Deterministic measurement fixture, not paper hop generator'}
(OUT/'result.json').write_text(json.dumps(result,indent=2))
(OUT.parent/'latest_harness_sim.json').write_text(json.dumps({'directory':str(OUT)},indent=2))
print(json.dumps(result))

if __name__=='__main__':
    pass
