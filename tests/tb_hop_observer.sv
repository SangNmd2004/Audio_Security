`timescale 1ns/1ps
module tb_hop_observer;
  reg clk=0,fast=0,rst=0;
  always #25 clk=~clk;
  always #2.5 fast=~fast;
  reg [5:0] addr=0;reg [31:0] data=0;reg av=0,wv=0;
  wire ar,wr,bv;wire [1:0] br;
  wire [5:0] index;wire event_;wire [31:0] ftw;wire valid;
  aes_ccm_stream_wrapper #(.HOP_TIMER_MAX(260)) tx(
    .aclk(clk),.aresetn(rst),.s_axi_lite_awaddr(addr),.s_axi_lite_awvalid(av),.s_axi_lite_awready(ar),
    .s_axi_lite_wdata(data),.s_axi_lite_wvalid(wv),.s_axi_lite_wready(wr),
    .s_axi_lite_bresp(br),.s_axi_lite_bvalid(bv),.s_axi_lite_bready(1'b1),
    .s_axis_tdata(32'd0),.s_axis_tvalid(1'b0),.m_axis_tready(1'b1),.hop_index(index),.hop_valid(event_));
  prf_hopper_top hopper(
    .S_AXI_ACLK(fast),.S_AXI_ARESETN(rst),.S_AXI_AWADDR(6'd0),.S_AXI_AWPROT(3'd0),.S_AXI_AWVALID(1'b0),
    .S_AXI_WDATA(32'd0),.S_AXI_WSTRB(4'd0),.S_AXI_WVALID(1'b0),.S_AXI_BREADY(1'b1),
    .S_AXI_ARADDR(6'd0),.S_AXI_ARPROT(3'd0),.S_AXI_ARVALID(1'b0),.S_AXI_RREADY(1'b1),
    .hop_index(index),.hop_valid(event_),.hop_src_clk(clk),.hop_src_aresetn(rst),.center_bw(ftw),.valid(valid));
  wire [127:0] src_record,dst_record;wire src_event,dst_event;
  hop_test_observer observer(clk,rst,index,event_,src_record,src_event,
    fast,rst,ftw,valid,1'b1,1'b1,dst_record,dst_event,32'd0,32'd0,);
  integer sf,df,ns=0,nd=0;
  always @(posedge clk) begin
    if(event_ && hopper.hop_transfer_busy) $fatal(1,"CDC source overrun");
    if(src_event) begin $fwrite(sf,"%0d,%032x,1\n",ns,src_record);ns=ns+1;end
  end
  always @(posedge fast) if(dst_event) begin
    $fwrite(df,"%0d,%032x,1\n",nd,dst_record);nd=nd+1;
  end
  task write_tx(input [5:0] a,input [31:0] v);
    begin
      @(negedge clk);addr=a;av=1;
      do @(posedge clk);while(!ar);
      @(negedge clk);av=0;data=v;wv=1;
      do @(posedge clk);while(!wr);
      @(negedge clk);wv=0;wait(bv);
      if(br!=0) $fatal(1,"TX staging/commit failed");
      @(negedge clk);
    end
  endtask
  reg [127:0] hk=128'h000102030405060708090a0b0c0d0e0f;
  reg [127:0] ek=128'h101112131415161718191a1b1c1d1e1f;
  integer i;
  initial begin
    sf=$fopen("src.csv","w");df=$fopen("dst.csv","w");
    $fwrite(sf,"Sample in Buffer,src_record[127:0],src_event\nRadix - UNSIGNED,HEX,HEX\n");
    $fwrite(df,"Sample in Buffer,dst_record[127:0],dst_event\nRadix - UNSIGNED,HEX,HEX\n");
    // Register mapping is independently checked by the C frequency tests.
    // Here force only static register outputs, exercise the real PRF/CDC pipeline.
    force hopper.enable=1'b1;
    force hopper.ctr_start_bw=32'd13421772;
    force hopper.ctr_step_fc=32'd1704352;
    repeat(10) @(negedge clk);rst=1;
    for(i=0;i<4;i=i+1) begin write_tx(6'h10+4*i,hk>>(32*i));write_tx(6'h24+4*i,ek>>(32*i));end
    write_tx(6'h34,32'h89abcdef);write_tx(6'h38,32'h01234567);write_tx(6'h20,3);
    wait(nd==128);@(negedge fast);
    if(ns!=128) $fatal(1,"Source/destination count mismatch");
    $fclose(sf);$fclose(df);$display("HOP_OBSERVER_RTL_PASS events=128");$finish;
  end
  initial begin #10000000;$fatal(1,"Hop observer timeout");end
endmodule
