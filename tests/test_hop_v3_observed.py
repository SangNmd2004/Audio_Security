"""Check integrated metadata against AES and the existing source ILA record."""
import argparse
import json
import subprocess
from datetime import datetime
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
p = argparse.ArgumentParser()
p.add_argument('--before', type=Path, help='Pre-change TX snapshot for equivalence')
a = p.parse_args()
OUT = ROOT / 'reports' / ('hop_v3_test_' + datetime.now().strftime('%Y%m%d_%H%M%S'))
OUT.mkdir(exist_ok=False)
MONITOR = r'''
wire [127:0] observed_record,unused_record;
wire observed_event,unused_event;wire [63:0] observed_metadata;
reg [31:0] expected_epoch=0,expected_slot=0;
reg [5:0] expected_index=0;
integer observed_count=0;
hop_test_observer observation(.src_clk(clk),.src_resetn(rstn),.src_index(hop),
 .src_valid(hvalid),.src_record(observed_record),.src_event(observed_event),
 .dst_clk(clk),.dst_resetn(rstn),.dst_ftw(32'd0),.dst_valid(1'b0),
 .phase_valid(1'b0),.phase_ready(1'b0),.dst_record(unused_record),.dst_event(unused_event),
 .src_epoch(he),.src_slot(hs),.src_metadata(observed_metadata));
always @(posedge clk) if(rstn)begin
 if(hvalid)begin
  expected_epoch<=he;expected_slot<=hs;expected_index<=hop;
 end
 if(observed_event)begin
  if(observed_metadata!=={expected_epoch,expected_slot} ||
     observed_record[5:0]!==expected_index || observed_record[95:64]!==observed_count)
   $fatal(1,"ILA metadata/source event misalignment");
  observed_count=observed_count+1;
 end
end
'''


def unit(label, observed=False, before=None):
    folder = OUT / label
    code = (ROOT / 'tests/run_rekey_v3.py').read_text(encoding='utf-8')
    code = code.replace('ROOT=Path(__file__).resolve().parents[1]', 'ROOT=Path(' + repr(str(ROOT)) + ')')
    code = code.replace("out=ROOT/'build/security/rekey_v3_sim'/a.unit", 'out=Path(' + repr(str(folder)) + ')')
    if before:
        code = code.replace("ROOT/'rtl'/('aes_ccm_stream_wrapper_v3.v' if a.unit=='tx' else 'loopback_rx_wrapper_v3.v')",
                            'Path(' + repr(str(before)) + ')')
    if observed:
        tb = (ROOT / 'tests/tb_rekey_v3_tx.sv').read_text(encoding='utf-8')
        tb = tb.replace('wire [31:0] odata;', 'wire [31:0] he,hs;wire [31:0] odata;')
        tb = tb.replace('aes_ccm_stream_wrapper_v3 dut(', MONITOR + '\naes_ccm_stream_wrapper_v3 dut(')
        tb = tb.replace('.hop_index(hop),.hop_valid(hvalid));',
                        '.hop_index(hop),.hop_valid(hvalid),.hop_epoch_observed(he),.hop_slot_observed(hs));')
        tb = tb.replace('dut.hop_input[95:64],dut.hop_input[63:32],hop,cycle', 'he,hs,hop,cycle')
        tb = tb.replace('repeat(4)@(negedge clk);rstn=1;',
                        'repeat(4)@(negedge clk);if(he!==0 || hs!==0)$fatal(1,"metadata reset");rstn=1;')
        tb = tb.replace('$fclose(fp);$fclose(hp);',
                        'if(observed_count!=hops)$fatal(1,"lost ILA event");wr(6\'h04,4);'
                        'if(he!==0 || hs!==0 || hvalid)$fatal(1,"metadata abort");$fclose(fp);$fclose(hp);')
        test = OUT / 'tb_rekey_v3_tx.sv';test.write_text(tb, encoding='utf-8')
        code = code.replace("ROOT/'tests'/f'{top}.sv'", 'Path(' + repr(str(test)) + ')')
        code = code.replace("if a.unit=='rx':", "sources.insert(-1,ROOT/'rtl/hop_test_observer.v')\n    if a.unit=='rx':", 1)
    launcher = OUT / (label + '_runner.py');launcher.write_text(code, encoding='utf-8')
    result = subprocess.run(['python', str(launcher), '--unit', 'tx'], cwd=ROOT,
                            capture_output=True, text=True, encoding='utf-8', errors='replace', timeout=300)
    (OUT / (label + '.txt')).write_text(result.stdout + result.stderr, encoding='utf-8')
    if result.returncode or 'REKEY_V3_TX_PASS' not in result.stdout:
        raise RuntimeError(label + ' failed: ' + result.stdout[-1500:])
    print(label + '_AES_REFERENCE_PASS', flush=True)
    return folder


base = unit('before', before=a.before.resolve()) if a.before else None
after = unit('integrated', observed=True)
if base:
    for name in ['frames_out.mem', 'hop_out.txt']:
        assert (base / name).read_bytes() == (after / name).read_bytes(), name
edge = OUT / 'edge';edge.mkdir()
tb = edge / 'tb_metadata_edge.sv'
tb.write_text(r'''
`timescale 1ns/1ps
module tb_metadata_edge;
reg clk=0,rst=0,valid=0;always #5 clk=~clk;
reg [31:0] epoch=0,slot=0;reg [5:0] index=0;
wire [63:0] meta;wire [127:0] record_,unused_;wire event_,unused_event;
hop_test_observer dut(.src_clk(clk),.src_resetn(rst),.src_index(index),.src_valid(valid),
 .src_record(record_),.src_event(event_),.src_epoch(epoch),.src_slot(slot),.src_metadata(meta),
 .dst_clk(clk),.dst_resetn(rst),.dst_ftw(32'd0),.dst_valid(1'b0),.phase_valid(1'b0),
 .phase_ready(1'b0),.dst_record(unused_),.dst_event(unused_event));
initial begin
 repeat(3)@(negedge clk);if(meta!==0)$fatal(1,"reset");rst=1;
 epoch=255;slot=32'hffffffff;index=63;valid=1;
 @(negedge clk);if(meta!=={32'd255,32'hffffffff} || !event_)$fatal(1,"full32");
 // The TX clears its metadata on this edge while ILA samples the prior record.
 epoch=0;slot=0;index=0;valid=0;
 @(negedge clk);if(meta!=={32'd255,32'hffffffff} || record_[5:0]!==63)$fatal(1,"abort alignment");
 epoch=256;slot=32'h80000000;index=17;valid=1;
 @(negedge clk);if(meta!=={32'd256,32'h80000000} || record_[5:0]!==17)$fatal(1,"epoch carry");
 epoch=32'hfffffffe;slot=32'habcdef01;index=32;
 @(negedge clk);if(meta!==64'hfffffffeabcdef01)$fatal(1,"epoch width");
 valid=0;rst=0;@(negedge clk);if(meta!==0 || event_)$fatal(1,"reset after events");
 $display("METADATA_EDGE_PASS");$finish;
end
initial begin #10000;$fatal(1,"timeout");end
endmodule
''', encoding='utf-8')
bin_ = Path('D:/Xilinx/Vivado/2020.2/bin')
for name, cmd in [('compile',[str(bin_/'xvlog.bat'),'--sv',str(ROOT/'rtl/hop_test_observer.v'),str(tb)]),
                  ('elaborate',[str(bin_/'xelab.bat'),'tb_metadata_edge','-s','metadata_edge']),
                  ('simulate',[str(bin_/'xsim.bat'),'metadata_edge','-runall'])]:
    r = subprocess.run(cmd,cwd=edge,capture_output=True,text=True,errors='replace',timeout=120)
    (edge/(name+'.log')).write_text(r.stdout+r.stderr,encoding='utf-8')
    assert r.returncode==0 and 'Fatal:' not in r.stdout
    if name=='simulate':assert 'METADATA_EDGE_PASS' in r.stdout
report = {'status': 'SIMULATION_PASS', 'board': False,
          'tx': json.loads((after / 'results.json').read_text()),
          'tests': ['metadata reset', 'metadata abort', 'existing ILA source-event alignment',
                    'no missing ILA events', 'PRF/CCM independent Python reference', 'rekey SEND/PACK stall',
                    'observer metadata epoch255/256/full32', 'metadata held across TX abort/reset'],
          'prechange_frames_and_hops_byte_identical': True if base else None}
(OUT / 'results.json').write_text(json.dumps(report, indent=2), encoding='utf-8')
(ROOT / 'reports/hop_v3_observer_latest.json').write_text(json.dumps({'report': str(OUT)}, indent=2))
print('HOP_V3_INTEGRATED_SIMULATION_PASS ' + str(OUT), flush=True)
