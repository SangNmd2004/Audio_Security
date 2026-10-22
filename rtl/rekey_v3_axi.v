`timescale 1ns/1ps
// Single-outstanding AXI4-Lite adapter: independent AW/W, stable B/R under stall.
module rekey_v3_axi(
 input wire clk,resetn,
 input wire [5:0] awaddr,input wire awvalid,output wire awready,
 input wire [31:0] wdata,input wire [3:0] wstrb,input wire wvalid,output wire wready,
 output reg [1:0] bresp,output reg bvalid,input wire bready,
 input wire [5:0] araddr,input wire arvalid,output wire arready,
 output reg [31:0] rdata,output reg [1:0] rresp,output reg rvalid,input wire rready,
 output wire wr_fire,output reg [5:0] wr_addr,output reg [31:0] wr_data,
 output reg [3:0] wr_strb,input wire wr_error,
 output wire [5:0] rd_addr,input wire [31:0] rd_data,input wire rd_error
);
 reg aw_hold,w_hold;
 wire do_write=aw_hold && w_hold && !bvalid;
 wire format_ok=(wr_strb==4'hf && wr_addr[1:0]==0);
 assign wr_fire=do_write && format_ok;
 assign awready=!aw_hold && !bvalid;
 assign wready=!w_hold && !bvalid;
 assign arready=!rvalid;
 assign rd_addr=araddr;
 always @(posedge clk) begin
  if(!resetn) begin
   aw_hold<=0;w_hold<=0;bvalid<=0;bresp<=0;
   wr_addr<=0;wr_data<=0;wr_strb<=0;rvalid<=0;rdata<=0;rresp<=0;
  end else begin
   if(awvalid && awready) begin aw_hold<=1;wr_addr<=awaddr;end
   if(wvalid && wready) begin w_hold<=1;wr_data<=wdata;wr_strb<=wstrb;end
   if(bvalid && bready) bvalid<=0;
   if(do_write) begin
    aw_hold<=0;w_hold<=0;bvalid<=1;bresp<=(wr_error || !format_ok)?2'b10:2'b00;
   end
   if(rvalid && rready) rvalid<=0;
   if(arvalid && arready) begin
    rvalid<=1;
    rresp<=(rd_error || araddr[1:0]!=0)?2'b10:2'b00;
    rdata<=(rd_error || araddr[1:0]!=0)?32'd0:rd_data;
   end
  end
 end
endmodule
