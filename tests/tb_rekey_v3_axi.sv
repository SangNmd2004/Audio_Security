`timescale 1ns/1ps
module tb_rekey_v3_axi;
reg clk=0; always #5 clk=~clk;
reg rstn=0;
reg [5:0] awaddr=0,araddr=0;
reg awvalid=0,wvalid=0,bready=0,arvalid=0,rready=0;
reg [31:0] wdata=0;
reg [3:0] wstrb=15;
wire awready,wready,bvalid,arready,rvalid,fire;
wire [1:0] bresp,rresp;
wire [31:0] rdata,wd;
wire [5:0] wa,ra;
wire [3:0] ws;
reg [31:0] value=0;
wire we=(wa!=6'h10);
wire re=(ra!=6'h10);
wire [31:0] rd=value;
rekey_v3_axi dut(clk,rstn,awaddr,awvalid,awready,wdata,wstrb,wvalid,wready,
 bresp,bvalid,bready,araddr,arvalid,arready,rdata,rresp,rvalid,rready,
 fire,wa,wd,ws,we,ra,rd,re);
always @(posedge clk) if(rstn && fire && !we) value<=wd;
task write(input [5:0] addr,input [31:0] data,input [3:0] strobe,
           input integer order,input [1:0] expected);
begin
 @(negedge clk);awaddr=addr;wdata=data;wstrb=strobe;bready=0;
 if(order==0) begin
  awvalid=1;do @(posedge clk);while(!awready);
  @(negedge clk);awvalid=0;repeat(3) @(negedge clk);
  wvalid=1;do @(posedge clk);while(!wready);@(negedge clk);wvalid=0;
 end else begin
  wvalid=1;do @(posedge clk);while(!wready);
  @(negedge clk);wvalid=0;repeat(3) @(negedge clk);
  awvalid=1;do @(posedge clk);while(!awready);@(negedge clk);awvalid=0;
 end
 wait(bvalid);repeat(4) begin
  @(negedge clk);if(!bvalid || bresp!==expected) $fatal(1,"B unstable/incorrect");
 end
 bready=1;@(posedge clk);@(negedge clk);bready=0;
end endtask
task read(input [5:0] addr,input [31:0] expected,input [1:0] response);
begin
 @(negedge clk);araddr=addr;arvalid=1;rready=0;
 do @(posedge clk);while(!arready);
 @(negedge clk);arvalid=0;wait(rvalid);
 repeat(4) begin
  @(negedge clk);if(!rvalid || rdata!==expected || rresp!==response) $fatal(1,"R unstable/incorrect");
 end
 rready=1;@(posedge clk);@(negedge clk);rready=0;
end endtask
initial begin
 repeat(3) @(negedge clk);rstn=1;
 write(6'h10,32'h12345678,15,0,0);read(6'h10,32'h12345678,0);
 write(6'h10,32'habcdef01,15,1,0);read(6'h10,32'habcdef01,0);
 write(6'h10,32'hffffffff,1,0,2);read(6'h10,32'habcdef01,0);
 write(6'h11,32'hffffffff,15,1,2);read(6'h10,32'habcdef01,0);
 write(6'h14,32'hffffffff,15,0,2);read(6'h14,0,2);read(6'h11,0,2);
 @(negedge clk);rstn=0;repeat(2) @(negedge clk);
 if(bvalid || rvalid || fire) $fatal(1,"Reset did not clear bus state");
 $display("REKEY_V3_AXI_PASS");$finish;
end
initial begin #100000;$fatal(1,"timeout");end
endmodule
