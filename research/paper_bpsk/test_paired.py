"""Prepare/check a real-vendor-IP simulation; never substitute a DDS stub."""
import argparse
import json
import math
from pathlib import Path
import numpy as np
import reference

ROOT=Path(__file__).resolve().parents[2]
OUT=ROOT/'reports/dds_paired_20261126'


def phase(n):
    n=np.asarray(n,dtype=np.int64);w=(n>>6)&1023;r=n&63
    return np.where((n>>17)&1,32*w*(w-1)+r*w,(n&131071)*73)%1024


def prepare():
    reference.generate(OUT)
    tb='''`timescale 1ns/1ps
module tb_paired;
reg clk=0;always #2.5 clk=~clk;
reg resetn=0;wire [63:0] a,b;wire tick;integer f;
wire [31:0] increment,dds_phase;wire [15:0] dds_sample;wire input_valid,data_valid,phase_valid;
paired_harness dut(.clk(clk),.resetn(resetn),.record_a(a),.record_b(b),.tick(tick),
 .increment(increment),.input_valid(input_valid),.dds_phase(dds_phase),.dds_sample(dds_sample),
 .data_valid(data_valid),.phase_valid(phase_valid));
design_1_dds_compiler_0_0 production(.aclk(clk),.s_axis_phase_tvalid(input_valid),.s_axis_phase_tdata(increment),
 .m_axis_data_tvalid(data_valid),.m_axis_data_tdata(dds_sample),.m_axis_phase_tvalid(phase_valid),.m_axis_phase_tdata(dds_phase));
initial begin
 f=$fopen("OUTPUT","w");repeat(8)@(negedge clk);resetn=1;
 repeat(245000)@(negedge clk);
 $fclose(f);$display("PAIRED_SIM_COMPLETE");$finish;
end
always @(posedge clk)begin #0.2;if(a[53] && a[52:21]>=64)$fdisplay(f,"%016h %016h",a,b);end
initial begin #2000000;$fatal(1,"timeout");end
endmodule
'''.replace('OUTPUT',str(OUT/'simulation_samples.hex').replace('\\','/'))
    (OUT/'tb_paired.sv').write_text(tb)
    # Independent scalar anchors for the fixture's closed-form phase.
    p=0
    for n in range(262144):
        assert int(phase(n))==p
        w=((n>>6)&1023) if (n>>17)&1 else 73
        p=(p+w)%1024
    print('PAIRED_FIXTURE_MODEL_PASS; testbench prepared')


def analyze():
    lines=(OUT/'simulation_samples.hex').read_text().splitlines()
    assert len(lines)>200000,'Incomplete real-IP simulation'
    pairs=np.array([[int(v,16) for v in row.split()] for row in lines],dtype=np.uint64)
    a,b=pairs[:,0],pairs[:,1]
    n=((a>>np.uint64(21))&np.uint64(0xffffffff)).astype(np.int64)
    assert np.all(np.diff(n)==1)
    w=np.where((n>>17)&1,(n>>6)&1023,73)
    assert np.all(((a>>np.uint64(11))&np.uint64(1023)).astype(np.int64)==w)
    assert np.all(((a>>np.uint64(10))&1)==0),'DDS-only comparison requires SEL0'
    p=phase(n);paper=(a&np.uint64(1023)).astype(float)
    expected=np.clip(np.floor(511.5*(1+np.sin(2*np.pi*p/1024))+.5),0,1023)
    # Scalar math library defines ROM ties; normalize only floating-point half ties.
    table=np.array([min(1023,max(0,math.floor(511.5*(1+math.sin(math.tau*i/1024))+.5))) for i in range(1024)])
    assert np.all(paper==table[p]),'Paper RTL mismatch'
    assert np.all(((b>>np.uint64(44))&3)==3),'DDS output invalid'
    actual_phase=((b>>np.uint64(16))&np.uint64((1<<28)-1)).astype(np.int64)
    phase_lags=[lag for lag in range(-2,21) if np.all(actual_phase==(phase(n-lag)<<18))]
    assert len(phase_lags)==1,('Nonunique/wrong DDS phase lag',phase_lags)
    y=(b&np.uint64(4095)).astype(np.int64);y=np.where(y>=2048,y-4096,y).astype(float)
    fits=[]
    for lag in range(-2,21):
        target=np.sin(2*np.pi*phase(n-lag)/1024)
        basis=np.column_stack([target,np.ones(len(n))])
        coef=np.linalg.lstsq(basis,y,rcond=None)[0]
        error=np.sqrt(np.mean((y-basis@coef)**2))
        fits.append((float(error),lag,float(coef[0]),float(coef[1])))
    error,lag,gain,dc=min(fits)
    assert 2040<gain<2050 and abs(dc)<2 and error/gain<.002,(error,lag,gain,dc)
    paper_basis=np.column_stack([np.sin(2*np.pi*p/1024),np.ones(len(n))])
    paper_coef=np.linalg.lstsq(paper_basis,paper,rcond=None)[0]
    paper_error=np.sqrt(np.mean((paper-paper_basis@paper_coef)**2))/paper_coef[0]
    fft_mask=(n>=1024)&(n<1024+16384)
    def sfdr(data):
        spectrum=np.abs(np.fft.rfft(data-data.mean()));carrier=16384*73//1024
        assert np.argmax(spectrum[1:])+1==carrier
        signal=spectrum[carrier];spectrum[[0,carrier]]=0
        return float(20*np.log10(signal/max(spectrum)))
    r={'status':'REAL_IP_PAIRED_SIM_PASS','board':False,'samples':len(n),'common_clock_Hz':200000000,
       'common_input':'SEL0; TW28=TW10<<18; same stimulus each sample clock',
       'TW_covered':len(set(w.tolist())),'paper_sample_mismatches':0,
       'DDS_phase_lag_samples':phase_lags[0],'DDS_sine_lag_samples':lag,
       'lag_definition':'Output tagged n compared with closed-form phase(n-lag); simulation, not full-link latency',
       'DDS_gain':gain,'DDS_DC':dc,'DDS_normalized_RMS_error':error/gain,
       'paper_normalized_RMS_error':float(paper_error),
       'FFT_samples':16384,'FFT_TW10':73,'paper_digital_SFDR_dBc':sfdr(paper[fft_mask]),
       'DDS_digital_SFDR_dBc':sfdr(y[fft_mask]),'scope':'DDS component only; real vendor IP simulation, not physical RF/SFDR'}
    (OUT/'simulation_result.json').write_text(json.dumps(r,indent=2))
    print(json.dumps(r,indent=2))


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--prepare',action='store_true');a=p.parse_args()
    prepare() if a.prepare else analyze()
