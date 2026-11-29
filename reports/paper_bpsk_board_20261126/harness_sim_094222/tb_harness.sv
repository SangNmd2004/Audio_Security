`timescale 1ns/1ps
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
