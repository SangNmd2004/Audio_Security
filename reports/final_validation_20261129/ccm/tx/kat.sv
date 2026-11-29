`timescale 1ns/1ps
module tb_rekey_v3_tx;
reg clk=0;always #5 clk=~clk;
reg rstn=0;
reg [5:0] awaddr=0,araddr=0;
reg awvalid=0,wvalid=0,bready=1,arvalid=0,rready=1;
reg [31:0] wdata=0;
wire awready,wready,bvalid,arready,rvalid;
wire [1:0] bresp,rresp;
wire [31:0] rdata;
reg [31:0] sample=0;reg valid=0,ready=0;
wire sample_ready,oval,last,hvalid;
wire [31:0] odata;wire [5:0] hop;
integer frames,hops,cycle,words,fp,hp; reg [127:0] kat_payload;
reg [31:0] target,readback,previous_epoch=0;
aes_ccm_stream_wrapper_v3 dut(
 .aclk(clk),.aresetn(rstn),.s_axi_lite_awaddr(awaddr),.s_axi_lite_awvalid(awvalid),
 .s_axi_lite_awready(awready),.s_axi_lite_wdata(wdata),.s_axi_lite_wstrb(4'hf),
 .s_axi_lite_wvalid(wvalid),.s_axi_lite_wready(wready),.s_axi_lite_bresp(bresp),
 .s_axi_lite_bvalid(bvalid),.s_axi_lite_bready(bready),.s_axi_lite_araddr(araddr),
 .s_axi_lite_arvalid(arvalid),.s_axi_lite_arready(arready),.s_axi_lite_rdata(rdata),
 .s_axi_lite_rresp(rresp),.s_axi_lite_rvalid(rvalid),.s_axi_lite_rready(rready),
 .s_axis_tdata(sample),.s_axis_tvalid(valid),.s_axis_tready(sample_ready),
 .m_axis_tdata(odata),.m_axis_tvalid(oval),.m_axis_tready(ready),.m_axis_tlast(last),
 .hop_index(hop),.hop_valid(hvalid));
task wr(input [5:0] a,input [31:0] d,input [1:0] expected=0);
begin
 @(negedge clk);awaddr=a;wdata=d;awvalid=1;wvalid=1;
 do @(posedge clk);while(!(awready&&wready));
 @(negedge clk);awvalid=0;wvalid=0;
 do @(posedge clk);while(!bvalid);
 if(bresp!==expected)$fatal(1,"write error addr=%h resp=%h",a,bresp);
 @(negedge clk);
end endtask
task rd(input [5:0] a);
begin
 @(negedge clk);araddr=a;arvalid=1;
 do @(posedge clk);while(!arready);@(negedge clk);arvalid=0;
 do @(posedge clk);while(!rvalid);
 if(rresp!=0)$fatal(1,"read error");readback=rdata;@(negedge clk);
end endtask
task stage(input integer bank,input [31:0] epoch,input [31:0] at_slot);
integer j;reg [127:0] enc,key;
begin
 key=128'h000102030405060708090a0b0c0d0e0f+bank*128'h20202020202020202020202020202020;
 enc=128'h101112131415161718191a1b1c1d1e1f+bank*128'h20202020202020202020202020202020;
 for(j=0;j<4;j=j+1) begin wr(6'h10+4*j,enc>>(32*j));wr(6'h20+4*j,key>>(32*j));end
 wr(6'h30,32'h89abcdef);wr(6'h34,32'h01234567);wr(6'h38,epoch);wr(6'h3c,at_slot);
end endtask
task samples(input integer first,input integer count);
integer i;
begin
 for(i=first;i<first+count;i=i+1)begin
  @(negedge clk);sample=kat_payload[(127-i*4)-:4];valid=1;do @(posedge clk);while(!sample_ready);
 end
 @(negedge clk);valid=0;
end endtask
always @(posedge clk) begin
 if(rstn)begin
  cycle=cycle+1;
  if(oval&&ready)begin
   $fdisplay(fp,"%08x",odata);words=words+1;
   if(last)begin if(words!=11)$fatal(1,"bad frame length");frames=frames+1;words=0;end
  end
  if(hvalid)begin
   $fdisplay(hp,"%08x %08x %02x %0d",dut.hop_input[95:64],dut.hop_input[63:32],hop,cycle);hops=hops+1;
  end
 end
end
always @(negedge clk) if(rstn) begin
 if(dut.epoch!=previous_epoch && previous_epoch!=0 && dut.keys_valid)
  if(dut.slot_now!=target)$fatal(1,"rekey missed scheduled slot");
 previous_epoch=dut.epoch;
end
initial begin
fp=$fopen("frames_out.mem","w"); hp=$fopen("hop_out.txt","w");
frames=0;hops=0;cycle=0;words=0;ready=1;
rstn=0;repeat(4)@(negedge clk);rstn=1;
wr(6'h0c,32'h7fffffff);stage(0,1,0);wr(6'h04,1);
@(negedge clk);dut.seq_counter=32'h00000000;
dut.slot_now=32'h00000000;
kat_payload=128'h0123456789abcdef0123456789abcdef;samples(0,32);wait(frames==1);
rstn=0;repeat(4)@(negedge clk);rstn=1;
wr(6'h0c,32'h7fffffff);stage(0,1,0);wr(6'h04,1);
@(negedge clk);dut.seq_counter=32'h00000001;
dut.slot_now=32'h00000100;
kat_payload=128'h00000000000000000000000000000000;samples(0,32);wait(frames==2);
rstn=0;repeat(4)@(negedge clk);rstn=1;
wr(6'h0c,32'h7fffffff);stage(0,1,0);wr(6'h04,1);
@(negedge clk);dut.seq_counter=32'h01020304;
dut.slot_now=32'h01020304;
kat_payload=128'h00112233445566778899aabbccddeeff;samples(0,32);wait(frames==3);
rstn=0;repeat(4)@(negedge clk);rstn=1;
wr(6'h0c,32'h7fffffff);stage(0,1,0);wr(6'h04,1);
@(negedge clk);dut.seq_counter=32'hfffffffe;
dut.slot_now=32'habcdef01;
kat_payload=128'hffeeddccbbaa99887766554433221100;samples(0,32);wait(frames==4);
$fclose(fp);$fclose(hp);$display("FINAL_CCM_TX_KAT_PASS");$finish;
end
initial begin #1000000;$fatal(1,"timeout");end
endmodule
