"""Bit-exact HDL test against independent numerical equations; no board access."""
import csv
import hashlib
import json
import math
import random
import subprocess
from datetime import datetime
from pathlib import Path
import numpy as np
import reference

HERE = Path(__file__).parent
ROOT = HERE.parents[1]
BIN = Path('D:/Xilinx/Vivado/2020.2/bin')
OUT = ROOT/'reports/paper_bpsk_reconstruction_20261125'/('simulation_'+datetime.now().strftime('%H%M%S'))
OUT.mkdir(exist_ok=False)
reference.generate(OUT)
vectors = []
labels = []
def add(tw, sel, rst, label):
    vectors.append((tw, sel, rst));labels.append(label)
for word in [0, 1, 73, 256, 511, 512, 513, 1023]:
    for bit in [0, 1]:
        add(word, bit, 1, 'reset');add(word, bit, 1, 'reset')
        for _ in range(1024):add(word, bit, 0, 'full_phase_sweep')
# All tuning words, changed without resetting phase between hops.
for word in range(1024):
    for i in range(32):add(word, (i//3)&1, 0, 'all_tuning_words_continuous_phase')
rng = random.Random(3118)
for i in range(5000):
    add(rng.randrange(1024), rng.randrange(2), int(i in [1500, 3000]), 'random_reset_and_hopping')
add(73, 0, 1, 'fft_reset');add(73, 0, 1, 'fft_reset')
fft_start = len(vectors)
for _ in range(16384):add(73, 0, 0, 'coherent_fft')
(OUT/'vectors.mem').write_text('\n'.join(f'{(rst<<11)|(sel<<10)|tw:03x}' for tw,sel,rst in vectors)+'\n')
tb = '''`timescale 1ns/1ps
module tb_paper_bpsk;
reg clk=0;always #2.5 clk=~clk;
reg rst=1,sel=0;reg [9:0]tw=0;wire [9:0]sample;
reg [11:0]vectors[0:COUNT-1];integer i,f;
beritelli_bpsk dut(.clk(clk),.rst(rst),.tuning_word(tw),.sel(sel),.sample(sample));
initial begin
 $readmemh("vectors.mem",vectors);f=$fopen("samples.txt","w");
 repeat(2)@(negedge clk);
 for(i=0;i<COUNT;i=i+1)begin
  {rst,sel,tw}=vectors[i];@(posedge clk);#0.1;
  $fdisplay(f,"%0d",sample);@(negedge clk);
 end
 $fclose(f);$display("PAPER_BPSK_RTL_FINISHED");$finish;
end
initial begin #TIMEOUT;$fatal(1,"timeout");end
endmodule
'''.replace('COUNT', str(len(vectors))).replace('TIMEOUT', str(20*len(vectors)))
(OUT/'tb_paper_bpsk.sv').write_text(tb)
commands = [('compile',[str(BIN/'xvlog.bat'),'--sv',str(HERE/'beritelli_bpsk.v'),str(OUT/'tb_paper_bpsk.sv')]),
            ('elaborate',[str(BIN/'xelab.bat'),'tb_paper_bpsk','-s','paper_bpsk_sim']),
            ('simulate',[str(BIN/'xsim.bat'),'paper_bpsk_sim','-runall'])]
for stage, cmd in commands:
    p = subprocess.run(cmd, cwd=OUT, capture_output=True, text=True, errors='replace', timeout=150)
    (OUT/(stage+'.log')).write_text(p.stdout+p.stderr, encoding='utf-8')
    assert p.returncode == 0 and 'Fatal:' not in p.stdout, stage
    if stage == 'simulate':assert 'PAPER_BPSK_RTL_FINISHED' in p.stdout
actual = [int(v) for v in (OUT/'samples.txt').read_text().split()]
assert len(actual) == len(vectors)
phase = 0;expected = [];addresses = set();words = set()
for word, bit, reset in vectors:
    address = (phase + (512 if bit else 0)) % 1024
    # Direct sine equation, not the generated ROM table or its helper function.
    value = math.floor(511.5 * (1.0 + math.sin(2.0*math.pi*address/1024)) + .5)
    expected.append(min(1023, max(0, value)))
    addresses.add(address);words.add(word)
    phase = 0 if reset else (phase+word) % 1024
bad = [i for i,(a,b) in enumerate(zip(actual,expected)) if a != b]
assert not bad, ('HDL/model mismatch',bad[:8])
assert len(addresses) == len(words) == 1024
# Independent anchors and coherent FFT check actual RTL samples.
table = [int(v,16) for v in (OUT/'sine10.mem').read_text().split()]
assert [table[i] for i in [0,256,512,768]] == [512,1023,512,0]
signal = np.array(actual[fft_start:], dtype=float)
signal -= signal.mean();spectrum = np.abs(np.fft.rfft(signal))
carrier_bin = 16384*73//1024
assert np.argmax(spectrum[1:])+1 == carrier_bin
spur = spectrum.copy();spur[0] = spur[carrier_bin] = 0
sfdr = 20*np.log10(spectrum[carrier_bin]/max(spur))
result = {'status':'RTL_MODEL_PASS','board':False,'author_RTL':False,
          'samples_checked':len(actual),'sample_mismatches':len(bad),'rom_addresses_covered':len(addresses),
          'tuning_words_covered':len(words),'reference':'Direct offset-binary sine equation + independent FFT frequency bin',
          'fft':{'samples':16384,'tuning_word':73,'carrier_bin':carrier_bin,
                 'nominal_frequency_at_200MHz_Hz':200000000*73/1024,
                 'digital_quantization_SFDR_dBc':float(sfdr),'scope':'Simulation spectrum, not RF measurement'},
          'rtl_sha256':hashlib.sha256((HERE/'beritelli_bpsk.v').read_bytes()).hexdigest(),
          'rom_sha256':hashlib.sha256((OUT/'sine10.mem').read_bytes()).hexdigest(),
          'tests':sorted(set(labels))}
(OUT/'results.json').write_text(json.dumps(result,indent=2),encoding='utf-8')
(ROOT/'reports/paper_bpsk_reconstruction_20261125/latest_simulation.json').write_text(json.dumps({'directory':str(OUT)},indent=2))
print(json.dumps(result,indent=2))
