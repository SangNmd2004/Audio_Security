`timescale 1ns/1ps
module tb_rekey_v3_loopback;
reg clk=0;always #5 clk=~clk;
reg rstn=0;
reg [5:0] awaddr[0:1],araddr[0:1];
reg [31:0] wdata[0:1];
reg awvalid[0:1],wvalid[0:1],arvalid[0:1];
wire awready[0:1],wready[0:1],bvalid[0:1],arready[0:1],rvalid[0:1];
wire [31:0] rdata[0:1];wire [1:0] bresp[0:1],rresp[0:1];
reg [31:0] sample=0;reg valid=0;
wire iready,linkvalid,linkready,last,oval;
wire [31:0] cipher,plain;wire [5:0] hop;wire hopvalid;
integer cycles=0,accepted=0,released=0,packets=0,beat=0,k;
reg [31:0] readback,target,targets[1:4];
reg allow_output=1,check_stream=1;
wire gate=(cycles%7!=0),ready=allow_output&&(cycles%5!=0);
aes_ccm_stream_wrapper_v3 tx(
 .aclk(clk),.aresetn(rstn),.s_axi_lite_awaddr(awaddr[0]),.s_axi_lite_awvalid(awvalid[0]),
 .s_axi_lite_awready(awready[0]),.s_axi_lite_wdata(wdata[0]),.s_axi_lite_wstrb(4'hf),
 .s_axi_lite_wvalid(wvalid[0]),.s_axi_lite_wready(wready[0]),.s_axi_lite_bresp(bresp[0]),
 .s_axi_lite_bvalid(bvalid[0]),.s_axi_lite_bready(1'b1),.s_axi_lite_araddr(araddr[0]),
 .s_axi_lite_arvalid(arvalid[0]),.s_axi_lite_arready(arready[0]),.s_axi_lite_rdata(rdata[0]),
 .s_axi_lite_rresp(rresp[0]),.s_axi_lite_rvalid(rvalid[0]),.s_axi_lite_rready(1'b1),
 .s_axis_tdata(sample),.s_axis_tvalid(valid),.s_axis_tready(iready),
 .m_axis_tdata(cipher),.m_axis_tvalid(linkvalid),.m_axis_tready(linkready&&gate),.m_axis_tlast(last),
 .hop_index(hop),.hop_valid(hopvalid));
loopback_rx_wrapper_v3 rx(
 .aclk(clk),.aresetn(rstn),.s_axi_lite_awaddr(awaddr[1]),.s_axi_lite_awvalid(awvalid[1]),
 .s_axi_lite_awready(awready[1]),.s_axi_lite_wdata(wdata[1]),.s_axi_lite_wstrb(4'hf),
 .s_axi_lite_wvalid(wvalid[1]),.s_axi_lite_wready(wready[1]),.s_axi_lite_bresp(bresp[1]),
 .s_axi_lite_bvalid(bvalid[1]),.s_axi_lite_bready(1'b1),.s_axi_lite_araddr(araddr[1]),
 .s_axi_lite_arvalid(arvalid[1]),.s_axi_lite_arready(arready[1]),.s_axi_lite_rdata(rdata[1]),
 .s_axi_lite_rresp(rresp[1]),.s_axi_lite_rvalid(rvalid[1]),.s_axi_lite_rready(1'b1),
 .s_axis_tdata(cipher),.s_axis_tvalid(linkvalid&&gate),.s_axis_tready(linkready),.s_axis_tlast(last),
 .m_axis_tdata(plain),.m_axis_tvalid(oval),.m_axis_tready(ready));
task wr(input integer side,input [5:0] a,input [31:0] d);
begin
 @(negedge clk);awaddr[side]=a;wdata[side]=d;awvalid[side]=1;wvalid[side]=1;
 do @(posedge clk);while(!(awready[side]&&wready[side]));
 @(negedge clk);awvalid[side]=0;wvalid[side]=0;
 do @(posedge clk);while(!bvalid[side]);if(bresp[side]!=0)$fatal(1,"write failed");@(negedge clk);
end endtask
task rd(input integer side,input [5:0] a);
begin
 @(negedge clk);araddr[side]=a;arvalid[side]=1;do @(posedge clk);while(!arready[side]);
 @(negedge clk);arvalid[side]=0;do @(posedge clk);while(!rvalid[side]);
 if(rresp[side]!=0)$fatal(1,"read failed");readback=rdata[side];@(negedge clk);
end endtask
task stage(input integer bank,input [31:0] epoch,input [31:0] at_slot);
integer j,s;reg [127:0] enc,key;
begin
 key=128'h000102030405060708090a0b0c0d0e0f+bank*128'h20202020202020202020202020202020;
 enc=128'h101112131415161718191a1b1c1d1e1f+bank*128'h20202020202020202020202020202020;
 for(s=0;s<2;s=s+1)begin
  for(j=0;j<4;j=j+1)wr(s,6'h10+4*j,enc>>(32*j));
  if(s==0)for(j=0;j<4;j=j+1)wr(s,6'h20+4*j,key>>(32*j));
  wr(s,6'h30,32'h89abcdef);wr(s,6'h34,32'h01234567);wr(s,6'h38,epoch);wr(s,6'h3c,at_slot);
 end
end endtask
task rotate(input integer bank);
begin
 rd(0,6'h0c);target=readback+6;targets[bank+1]=target;
 stage(bank,bank+1,target);wr(1,4,2);wr(0,4,2);
 wait(tx.epoch==bank+1);if(tx.slot_now!=target)$fatal(1,"late switch");
 wait(rx.epoch==bank+1);
end endtask
always @(posedge clk)if(rstn)begin
 cycles=cycles+1;
 if(check_stream)begin
 if(valid&&iready)accepted=accepted+1;
 if(oval&&ready)begin
  if(released>=accepted || plain!==(released&15))$fatal(1,"sample lost/duplicated/reordered");
  released=released+1;
 end
 if(linkvalid&&linkready&&gate)begin
  if(beat==1 && cipher!==packets)$fatal(1,"seq_counter reset/gap at rekey");
  if(last)begin if(beat!=10)$fatal(1,"bad framing");beat=0;packets=packets+1;end
  else beat=beat+1;
 end
 end
end
initial begin
 for(k=0;k<2;k=k+1)begin awaddr[k]=0;araddr[k]=0;wdata[k]=0;awvalid[k]=0;wvalid[k]=0;arvalid[k]=0;end
 repeat(4)@(negedge clk);rstn=1;wr(0,12,255);wr(1,12,100000);
 stage(0,1,0);wr(1,4,1);wr(0,4,1);
 fork
  begin
   for(integer n=0;n<4096;n=n+1)begin
    @(negedge clk);sample=n&15;valid=1;do @(posedge clk);while(!iready);
    if(n%13==0)begin @(negedge clk);valid=0;repeat(3)@(negedge clk);end
   end
   @(negedge clk);valid=0;
  end
  begin
   wait(accepted>=64);rotate(1);
   wait(accepted>=1024);rotate(2);
   wait(accepted>=2048);rotate(3);
  end
 join
 wait(released==4096);repeat(10)@(negedge clk);
 if(accepted!=4096 || released!=4096 || packets!=128 || rx.auth_ok_cnt!=128 || rx.auth_error_cnt!=0)
  $fatal(1,"loopback counts/auth mismatch");
 if(tx.epoch!=4 || rx.epoch!=4 || tx.seq_counter!=128 || rx.last_seq!=127)$fatal(1,"epoch/seq mismatch");
 // Accelerate the initial epoch state only; verify the actual 255 -> 256 switch.
 check_stream=0;@(negedge clk);tx.epoch=255;rx.epoch=255;
 rd(0,12);stage(4,256,readback+8);wr(1,4,2);wr(0,4,2);wait(tx.epoch==256);
 for(integer n=0;n<32;n=n+1)begin
  @(negedge clk);sample=n&15;valid=1;do @(posedge clk);while(!iready);
 end
 @(negedge clk);valid=0;wait(rx.epoch==256);wait(rx.state==0);
 rd(0,8);if(readback!=256)$fatal(1,"TX epoch carry failed");
 rd(1,8);if(readback!=256)$fatal(1,"RX epoch carry failed");
 // Explicit abort must also work while both cores are busy and rekey is armed.
 allow_output=0;
 for(integer n=0;n<33;n=n+1)begin
  @(negedge clk);sample=n&15;valid=1;do @(posedge clk);while(!iready);
 end
 @(negedge clk);valid=0;wait(rx.state==8 && tx.state==1);
 rd(0,12);stage(5,257,readback+8);wr(1,4,2);wr(0,4,2);
 wr(0,4,4);wr(1,4,4);repeat(100)@(negedge clk);
 if(tx.keys_valid || tx.armed || rx.keys_valid || rx.pending_valid || linkvalid || oval)
  $fatal(1,"abort did not close busy/armed cores");
 if(tx.active_enc || tx.active_hop || tx.frame_key || tx.hop_key || tx.pending_enc ||
    tx.pending_hop || tx.payload || rx.active_key || rx.pending_key || rx.frame_key || rx.plaintext)
  $fatal(1,"abort retained key or plaintext");
 if(!tx.have_session || !rx.have_session)$fatal(1,"abort forgot used session");
 stage(0,1,0);
 if(tx.init_ok || rx.init_ok)$fatal(1,"abort permitted same-session nonce restart");
 $display("REKEY_V3_LOOPBACK_PASS symbols=4096 frames=128 rekeys=3");$finish;
end
initial begin #2000000;$fatal(1,"timeout");end
endmodule
