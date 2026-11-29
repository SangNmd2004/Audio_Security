`timescale 1ns/1ps
module tb_equal;
reg clk=0;always #2.5 clk=~clk;
reg resetn=0;wire[63:0]a,b;wire tick;integer f;
wire[15:0]inc,dp,dy;wire iv,dv,pv;
matched_harness dut(.clk(clk),.resetn(resetn),.record_a(a),.record_b(b),.tick(tick),
 .increment(inc),.input_valid(iv),.dds_phase(dp),.dds_sample(dy),.data_valid(dv),.phase_valid(pv));
matched_dds ip(.aclk(clk),.s_axis_phase_tvalid(iv),.s_axis_phase_tdata(inc),
 .m_axis_data_tvalid(dv),.m_axis_data_tdata(dy),.m_axis_phase_tvalid(pv),.m_axis_phase_tdata(dp));
initial begin
 f=$fopen("D:/XilinxProjects/project_3/reports/dds_matched_20261126/samples.hex","w");repeat(8)@(negedge clk);resetn=1;
 repeat(600000)@(negedge clk);$fclose(f);$display("MATCHED_SIM_COMPLETE");$finish;
end
always@(posedge clk)begin #0.2;if(a[53] && a[52:21]>=64)$fdisplay(f,"%016h %016h",a,b);end
initial begin #4000000;$fatal(1,"timeout");end
endmodule
