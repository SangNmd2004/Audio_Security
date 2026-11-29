`timescale 1ns/1ps
module tb_paper_bpsk;
reg clk=0;always #2.5 clk=~clk;
reg rst=1,sel=0;reg [9:0]tw=0;wire [9:0]sample;
reg [11:0]vectors[0:70570-1];integer i,f;
beritelli_bpsk dut(.clk(clk),.rst(rst),.tuning_word(tw),.sel(sel),.sample(sample));
initial begin
 $readmemh("vectors.mem",vectors);f=$fopen("samples.txt","w");
 repeat(2)@(negedge clk);
 for(i=0;i<70570;i=i+1)begin
  {rst,sel,tw}=vectors[i];@(posedge clk);#0.1;
  $fdisplay(f,"%0d",sample);@(negedge clk);
 end
 $fclose(f);$display("PAPER_BPSK_RTL_FINISHED");$finish;
end
initial begin #1411400;$fatal(1,"timeout");end
endmodule
