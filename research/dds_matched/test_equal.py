"""Matched P10/W10 comparison: real DDS Compiler IP, not a substitute stub."""
import argparse,json,math,sys,unittest
from pathlib import Path
import numpy as np

ROOT=Path(__file__).resolve().parents[2]
OUT=ROOT/'reports/dds_matched_20261126'
sys.path.insert(0,str(ROOT/'research/paper_bpsk'))
from reference import generate


def words(n):
    n=np.asarray(n,dtype=np.int64);mode=(n>>17)&7
    return np.where(mode==0,53,np.where(mode==1,73,np.where(mode==2,151,(n>>6)&1023)))


def phase(n):
    n=np.asarray(n,dtype=np.int64);w=(n>>6)&1023;r=n&63
    return np.where(((n>>17)&7)<3,(n&131071)*words(n),32*w*(w-1)+r*w)%1024


class ModelTests(unittest.TestCase):
    def test_full_period_and_wrap(self):
        n=np.arange(1<<20,dtype=np.int64);w=words(n)
        direct=np.concatenate(([0],np.cumsum(w[:-1])))%1024
        self.assertTrue(np.array_equal(phase(n),direct))
        self.assertEqual(int(w.sum()%1024),0)
        self.assertTrue(np.array_equal(phase(n[:1024]),phase(n[:1024]+(1<<32))))


def prepare():
    OUT.mkdir(exist_ok=False)
    generate(OUT)
    tb='''`timescale 1ns/1ps
module tb_equal;
reg clk=0;always #2.5 clk=~clk;
reg resetn=0;wire[63:0]a,b;wire tick;integer f;
wire[15:0]inc,dp,dy;wire iv,dv,pv;
matched_harness dut(.clk(clk),.resetn(resetn),.record_a(a),.record_b(b),.tick(tick),
 .increment(inc),.input_valid(iv),.dds_phase(dp),.dds_sample(dy),.data_valid(dv),.phase_valid(pv));
matched_dds ip(.aclk(clk),.s_axis_phase_tvalid(iv),.s_axis_phase_tdata(inc),
 .m_axis_data_tvalid(dv),.m_axis_data_tdata(dy),.m_axis_phase_tvalid(pv),.m_axis_phase_tdata(dp));
initial begin
 f=$fopen("OUTPUT","w");repeat(8)@(negedge clk);resetn=1;
 repeat(600000)@(negedge clk);$fclose(f);$display("MATCHED_SIM_COMPLETE");$finish;
end
always@(posedge clk)begin #0.2;if(a[53] && a[52:21]>=64)$fdisplay(f,"%016h %016h",a,b);end
initial begin #4000000;$fatal(1,"timeout");end
endmodule
'''.replace('OUTPUT',(OUT/'samples.hex').as_posix())
    (OUT/'tb_equal.sv').write_text(tb)
    contract={'phase_bits':10,'output_bits':10,'clock_Hz':200000000,'SEL':0,'Noise_Shaping':'None',
              'Amplitude_Mode':'Full_Range','Memory_Type':'Auto','Latency':'Auto',
              'representation':'Paper unsigned offset-binary; IP signed. Fit gain/DC, no bit-exact claim between architectures.',
              'waveform_RMS_tolerance':.006,'tones':[53,73,151],'FFT_samples':16384,
              'scope':'Normalized DDS-IP variant, not unchanged production P28/W12 or complete BPSK/FHSS'}
    (OUT/'contract.json').write_text(json.dumps(contract,indent=2))
    print('MATCHED_CONTRACT_AND_TESTBENCH_PREPARED')


def analyze():
    pairs=np.array([[int(v,16) for v in line.split()] for line in (OUT/'samples.hex').read_text().splitlines()],dtype=np.uint64)
    assert len(pairs)>590000,'Incomplete real-IP simulation'
    a,b=pairs[:,0],pairs[:,1];n=((a>>np.uint64(21))&np.uint64(0xffffffff)).astype(np.int64)
    assert np.all(np.diff(n)==1) and np.all(((a>>np.uint64(11))&1023)==words(n))
    assert np.all((a>>np.uint64(53))==1) and np.all(((a>>np.uint64(10))&1)==0)
    table=np.array([min(1023,max(0,math.floor(511.5*(1+math.sin(math.tau*i/1024))+.5))) for i in range(1024)])
    paper=(a&1023).astype(float);assert np.all(paper==table[phase(n)])
    assert np.all(((b>>np.uint64(44))&3)==3)
    ip_phase=((b>>np.uint64(16))&1023).astype(np.int64)
    lags=[lag for lag in range(-2,33) if np.all(ip_phase==phase(n-lag))]
    assert len(lags)==1,('Wrong/nonunique phase lag',lags)
    lag=lags[0];y=(b&1023).astype(np.int64);y=np.where(y>=512,y-1024,y).astype(float)
    model=np.column_stack([np.sin(math.tau*phase(n-lag)/1024),np.ones(len(n))])
    coef=np.linalg.lstsq(model,y,rcond=None)[0];error=float(np.sqrt(np.mean((y-model@coef)**2))/coef[0])
    assert 507<coef[0]<513 and abs(coef[1])<2 and error<.006,(lag,coef,error)
    tones=[]
    for mode,tw in enumerate([53,73,151]):
        mask=(n>=mode*131072+1024)&(n<mode*131072+1024+16384)
        def sfdr(data):
            s=np.abs(np.fft.rfft(data-data.mean()));carrier=16384*tw//1024
            assert np.argmax(s[1:])+1==carrier
            peak=s[carrier];s[[0,carrier]]=0
            return float(20*np.log10(peak/max(s)))
        tones.append({'TW':tw,'nominal_Hz':tw*200e6/1024,'paper_SFDR_dBc':sfdr(paper[mask]),'matched_IP_SFDR_dBc':sfdr(y[mask])})
    result={'status':'MATCHED_REAL_IP_SIM_PASS','board':False,'samples':len(n),'TW_covered':len(set(words(n).tolist())),
            'paper_bit_mismatches':0,'IP_phase_mismatches':0,'IP_phase_lag_tags':lag,'IP_gain':float(coef[0]),
            'IP_DC':float(coef[1]),'IP_fixed_phase_normalized_RMS':error,'tones':tones}
    (OUT/'simulation_result.json').write_text(json.dumps(result,indent=2));print(json.dumps(result,indent=2))


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--prepare',action='store_true');p.add_argument('--unit',action='store_true');a=p.parse_args()
    unittest.main(argv=[sys.argv[0]]) if a.unit else prepare() if a.prepare else analyze()
