`timescale 1ns/1ps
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
 f=$fopen("D:/XilinxProjects/project_3/reports/dds_paired_20261126/simulation_samples.hex","w");repeat(8)@(negedge clk);resetn=1;
 repeat(245000)@(negedge clk);
 $fclose(f);$display("PAIRED_SIM_COMPLETE");$finish;
end
always @(posedge clk)begin #0.2;if(a[53] && a[52:21]>=64)$fdisplay(f,"%016h %016h",a,b);end
initial begin #2000000;$fatal(1,"timeout");end
endmodule
