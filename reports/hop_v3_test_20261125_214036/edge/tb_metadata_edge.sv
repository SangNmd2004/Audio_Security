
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
