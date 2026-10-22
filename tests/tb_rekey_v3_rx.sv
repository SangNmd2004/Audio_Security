`timescale 1ns/1ps
module tb_rekey_v3_rx;
reg clk=0;always #5 clk=~clk;
reg rstn=0;
reg [5:0] awaddr=0,araddr=0;
reg awvalid=0,wvalid=0,bready=1,arvalid=0,rready=1;
reg [31:0] wdata=0,idata=0;reg valid=0,last=0,ready=1;
wire awready,wready,bvalid,arready,rvalid,iready,oval;
wire [1:0] bresp,rresp;wire [31:0] rdata,odata;
reg [31:0] frames_mem[0:109];
integer released=0,expected=0,errors=0,j,k;
reg [31:0] readback;
loopback_rx_wrapper_v3 #(.FRAME_TIMEOUT(128)) dut(
 .aclk(clk),.aresetn(rstn),.s_axi_lite_awaddr(awaddr),.s_axi_lite_awvalid(awvalid),
 .s_axi_lite_awready(awready),.s_axi_lite_wdata(wdata),.s_axi_lite_wstrb(4'hf),
 .s_axi_lite_wvalid(wvalid),.s_axi_lite_wready(wready),.s_axi_lite_bresp(bresp),
 .s_axi_lite_bvalid(bvalid),.s_axi_lite_bready(bready),.s_axi_lite_araddr(araddr),
 .s_axi_lite_arvalid(arvalid),.s_axi_lite_arready(arready),.s_axi_lite_rdata(rdata),
 .s_axi_lite_rresp(rresp),.s_axi_lite_rvalid(rvalid),.s_axi_lite_rready(rready),
 .s_axis_tdata(idata),.s_axis_tvalid(valid),.s_axis_tready(iready),.s_axis_tlast(last),
 .m_axis_tdata(odata),.m_axis_tvalid(oval),.m_axis_tready(ready));
task wr(input [5:0] a,input [31:0] d,input [1:0] response=0);
begin
 @(negedge clk);awaddr=a;wdata=d;awvalid=1;wvalid=1;
 do @(posedge clk);while(!(awready&&wready));@(negedge clk);awvalid=0;wvalid=0;
 do @(posedge clk);while(!bvalid);if(bresp!==response)$fatal(1,"write resp");@(negedge clk);
end endtask
task rd(input [5:0] a);
begin
 @(negedge clk);araddr=a;arvalid=1;do @(posedge clk);while(!arready);
 @(negedge clk);arvalid=0;do @(posedge clk);while(!rvalid);
 if(rresp!=0)$fatal(1,"read resp");readback=rdata;@(negedge clk);
end endtask
task stage(input integer bank,input [31:0] epoch,input [31:0] target);
integer n;reg [127:0] key;
begin
 key=128'h101112131415161718191a1b1c1d1e1f+bank*128'h20202020202020202020202020202020;
 for(n=0;n<4;n=n+1)wr(6'h10+4*n,key>>(n*32));
 wr(6'h30,32'h89abcdef);wr(6'h34,32'h01234567);wr(6'h38,epoch);wr(6'h3c,target);
end endtask
task word(input [31:0] data,input bit ending);
begin
 @(negedge clk);idata=data;last=ending;valid=1;do @(posedge clk);while(!iready);
 @(negedge clk);valid=0;last=0;
end endtask
task frame(input integer number,input bit good);
integer n,prior_count;
begin
 prior_count=released;
 for(n=0;n<11;n=n+1)word(frames_mem[number*11+n],n==10);
 repeat(180)@(negedge clk);
 if(good)begin
  wait(released==prior_count+32);if(released!=prior_count+32)$fatal(1,"wrong release length");
 end else if(released!=prior_count)$fatal(1,"unauthenticated plaintext escaped");
end endtask
always @(posedge clk) if(rstn && oval && ready)begin
 if(odata!==((released%32)&15))$fatal(1,"wrong plaintext/order");released=released+1;
end
initial begin
 $readmemh("rx_frames.mem",frames_mem);
 repeat(4)@(negedge clk);rstn=1;wr(6'h0c,4096);wr(6'h04,1,2);stage(0,1,0);wr(6'h04,1);
 rd(0);if(readback!=32'h53454333)$fatal(1,"bad ID");
 frame(0,1);frame(1,0);frame(2,0);frame(3,0);frame(4,0);
 stage(1,2,4);wr(6'h04,2);wr(6'h10,0,2);
 frame(5,0);rd(8);if(readback!=1)$fatal(1,"early epoch promoted");
 frame(6,0);rd(8);if(readback!=1)$fatal(1,"bad tag promoted epoch");
 ready=0;
 for(j=0;j<11;j=j+1)word(frames_mem[7*11+j],j==10);
 wait(oval);repeat(20)begin @(negedge clk);if(!oval || odata!=0)$fatal(1,"release stall unstable");end
 rd(8);if(readback!=2)$fatal(1,"new epoch not promoted");
 ready=1;wait(released==64);frame(7,0);frame(8,0);
 word(2,0);word(3,1);repeat(20)@(negedge clk);
 for(j=0;j<11;j=j+1)word(frames_mem[7*11+j],0);
 repeat(180)@(negedge clk);word(0,1);
 word(2,0);repeat(160)@(negedge clk);word(0,1);
 if(released!=64)$fatal(1,"truncation/timeout leaked data");
 wr(6'h0c,256);stage(2,3,8);wr(6'h04,2);
 ready=0;for(j=0;j<11;j=j+1)word(frames_mem[9*11+j],j==10);
 wait(oval);wait(dut.pending_age>=250);@(negedge clk);ready=1;
 wait(released==96);repeat(3)@(negedge clk);
 if(released!=96)$fatal(1,"expiry corrupted authenticated release");
 rd(4);if(readback[0] || !readback[2])$fatal(1,"pending timeout not fail closed");
 if(dut.active_key!=0 || dut.pending_key!=0 || oval)$fatal(1,"timeout retained key/plaintext");
 stage(0,1,0);wr(6'h04,1,2);
 wr(6'h30,32'h01020304);wr(6'h34,32'h05060708);wr(6'h04,1);
 stage(1,2,4);wr(6'h30,32'h01020304);wr(6'h34,32'h05060708);wr(6'h04,2);
 repeat(300)@(negedge clk);rd(4);
 if(readback[0] || !readback[2] || oval)$fatal(1,"unauthenticated expiry not closed");
 $display("REKEY_V3_RX_PASS");$finish;
end
initial begin #500000;$fatal(1,"timeout");end
endmodule
