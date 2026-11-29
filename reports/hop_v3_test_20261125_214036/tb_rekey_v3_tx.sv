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
wire [31:0] he,hs;wire [31:0] odata;wire [5:0] hop;
integer frames,hops,cycle,words,fp,hp;
reg [31:0] target,readback,previous_epoch=0;

wire [127:0] observed_record,unused_record;
wire observed_event,unused_event;wire [63:0] observed_metadata;
reg [31:0] expected_epoch=0,expected_slot=0;
reg [5:0] expected_index=0;
integer observed_count=0;
hop_test_observer observation(.src_clk(clk),.src_resetn(rstn),.src_index(hop),
 .src_valid(hvalid),.src_record(observed_record),.src_event(observed_event),
 .dst_clk(clk),.dst_resetn(rstn),.dst_ftw(32'd0),.dst_valid(1'b0),
 .phase_valid(1'b0),.phase_ready(1'b0),.dst_record(unused_record),.dst_event(unused_event),
 .src_epoch(he),.src_slot(hs),.src_metadata(observed_metadata));
always @(posedge clk) if(rstn)begin
 if(hvalid)begin
  expected_epoch<=he;expected_slot<=hs;expected_index<=hop;
 end
 if(observed_event)begin
  if(observed_metadata!=={expected_epoch,expected_slot} ||
     observed_record[5:0]!==expected_index || observed_record[95:64]!==observed_count)
   $fatal(1,"ILA metadata/source event misalignment");
  observed_count=observed_count+1;
 end
end

aes_ccm_stream_wrapper_v3 dut(
 .aclk(clk),.aresetn(rstn),.s_axi_lite_awaddr(awaddr),.s_axi_lite_awvalid(awvalid),
 .s_axi_lite_awready(awready),.s_axi_lite_wdata(wdata),.s_axi_lite_wstrb(4'hf),
 .s_axi_lite_wvalid(wvalid),.s_axi_lite_wready(wready),.s_axi_lite_bresp(bresp),
 .s_axi_lite_bvalid(bvalid),.s_axi_lite_bready(bready),.s_axi_lite_araddr(araddr),
 .s_axi_lite_arvalid(arvalid),.s_axi_lite_arready(arready),.s_axi_lite_rdata(rdata),
 .s_axi_lite_rresp(rresp),.s_axi_lite_rvalid(rvalid),.s_axi_lite_rready(rready),
 .s_axis_tdata(sample),.s_axis_tvalid(valid),.s_axis_tready(sample_ready),
 .m_axis_tdata(odata),.m_axis_tvalid(oval),.m_axis_tready(ready),.m_axis_tlast(last),
 .hop_index(hop),.hop_valid(hvalid),.hop_epoch_observed(he),.hop_slot_observed(hs));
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
  @(negedge clk);sample=i&15;valid=1;do @(posedge clk);while(!sample_ready);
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
   $fdisplay(hp,"%08x %08x %02x %0d",he,hs,hop,cycle);hops=hops+1;
  end
 end
end
always @(negedge clk) if(rstn) begin
 if(dut.epoch!=previous_epoch && previous_epoch!=0 && dut.keys_valid)
  if(dut.slot_now!=target)$fatal(1,"rekey missed scheduled slot");
 previous_epoch=dut.epoch;
end
initial begin
 fp=$fopen("frames_out.mem","w");hp=$fopen("hop_out.txt","w");frames=0;hops=0;cycle=0;words=0;
 repeat(4)@(negedge clk);if(he!==0 || hs!==0)$fatal(1,"metadata reset");rstn=1;rd(0);if(readback!=32'h53454333)$fatal(1,"bad ID");
 wr(6'h0c,255);wr(6'h04,1,2);stage(0,1,0);wr(6'h04,1);
 rd(6'h10);if(readback!=0)$fatal(1,"read leaked key");
 samples(0,32);wait(oval);rd(6'h0c);target=readback+4;
 stage(1,2,target);wr(6'h04,2);wr(6'h10,0,2);
 wait(dut.epoch==2);repeat(4)@(negedge clk);
 if(!oval || odata!=1 || dut.seq_counter!=0)$fatal(1,"inflight frame changed at rekey");
 ready=1;wait(frames==1);samples(0,32);wait(frames==2);
 samples(0,8);rd(6'h0c);target=readback+4;stage(2,3,target);wr(6'h04,2);
 wait(dut.epoch==3);samples(8,24);wait(frames==3);
 samples(0,32);wait(frames==4);
 repeat(256*128)@(negedge clk);
 dut.seq_counter=32'hffffffff;samples(0,32);wait(frames==5);
 repeat(10)@(negedge clk);rd(6'h04);if(!readback[2])$fatal(1,"seq_counter wrap not stopped");
 if(hops<128)$fatal(1,"insufficient PRF coverage");
 if(observed_count!=hops)$fatal(1,"lost ILA event");wr(6'h04,4);if(he!==0 || hs!==0 || hvalid)$fatal(1,"metadata abort");$fclose(fp);$fclose(hp);$display("REKEY_V3_TX_PASS");$finish;
end
initial begin #1000000;$fatal(1,"timeout");end
endmodule
