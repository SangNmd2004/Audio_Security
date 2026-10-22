`timescale 1ns/1ps
module tb_security;
reg clk=0; always #25 clk=~clk;
reg fast_clk=0; always #2.499 fast_clk=~fast_clk; // drifting relative phase for CDC
reg rst=0;
reg [5:0] ta=0,ra=0;
reg tav=0,twv=0,rav=0,rwv=0;
reg [31:0] tw=0,rw=0;
wire tar,twr,tbv,rar,rwr,rbv;
wire [1:0] tbr,rbr;
reg [31:0] tin=0,rin=0;
reg tiv=0,riv=0,ril=0;
wire tir,rir,tov,tol,rov;
wire [31:0] tout,rout;
reg tor=0,ror=0;
wire [5:0] hop; wire hv;
aes_ccm_stream_wrapper #(.HOP_TIMER_MAX(32)) tx(
 .aclk(clk),.aresetn(rst),.s_axi_lite_awaddr(ta),.s_axi_lite_awvalid(tav),.s_axi_lite_awready(tar),
 .s_axi_lite_wdata(tw),.s_axi_lite_wvalid(twv),.s_axi_lite_wready(twr),
 .s_axi_lite_bresp(tbr),.s_axi_lite_bvalid(tbv),.s_axi_lite_bready(1'b1),
 .s_axis_tdata(tin),.s_axis_tvalid(tiv),.s_axis_tready(tir),
 .m_axis_tdata(tout),.m_axis_tvalid(tov),.m_axis_tready(tor),.m_axis_tlast(tol),.hop_index(hop),.hop_valid(hv));
loopback_rx_wrapper #(.FRAME_TIMEOUT(100)) rx(
 .aclk(clk),.aresetn(rst),.s_axi_lite_awaddr(ra),.s_axi_lite_awvalid(rav),.s_axi_lite_awready(rar),
 .s_axi_lite_wdata(rw),.s_axi_lite_wvalid(rwv),.s_axi_lite_wready(rwr),
 .s_axi_lite_bresp(rbr),.s_axi_lite_bvalid(rbv),.s_axi_lite_bready(1'b1),
 .s_axis_tdata(rin),.s_axis_tvalid(riv),.s_axis_tready(rir),.s_axis_tlast(ril),
 .m_axis_tdata(rout),.m_axis_tvalid(rov),.m_axis_tready(ror));
reg mv=0; reg [31:0] md=0; wire mr,mo; wire signed [15:0] mout; reg mor=0;
bpsk_mapper mapper(clk,rst,mv,md,mr,mo,mout,mor);
reg kat_start=0; reg [127:0] kat_key=128'hffffffffffffffffffffffffffffffff;
wire [127:0] kat_out; wire kat_done;
aes_top kat_core(clk,rst,kat_start,128'd0,kat_key,kat_out,kat_done);
wire [31:0] center_bw; wire center_valid;
prf_hopper_top hopper(
 .S_AXI_ACLK(fast_clk),.S_AXI_ARESETN(rst),
 .S_AXI_AWADDR(6'd0),.S_AXI_AWPROT(3'd0),.S_AXI_AWVALID(1'b0),
 .S_AXI_WDATA(32'd0),.S_AXI_WSTRB(4'd0),.S_AXI_WVALID(1'b0),.S_AXI_BREADY(1'b1),
 .S_AXI_ARADDR(6'd0),.S_AXI_ARPROT(3'd0),.S_AXI_ARVALID(1'b0),.S_AXI_RREADY(1'b1),
 .hop_index(hop),.hop_valid(hv),.hop_src_clk(clk),.hop_src_aresetn(rst),
 .center_bw(center_bw),.valid(center_valid));
reg [5:0] cdc_expected[0:10001];
integer cdc_written=0,cdc_checked=0,cdc_outputs=0;
always @(posedge clk) if(rst && hv) begin
 cdc_expected[cdc_written]=hop; cdc_written=cdc_written+1;
 if(hopper.hop_transfer_busy) $fatal(1,"Hop CDC input overrun");
end
always @(posedge fast_clk) if(rst) begin
 if(hopper.hop_valid_edge) begin
   if(cdc_checked>=cdc_written || hopper.hop_index_dest!==cdc_expected[cdc_checked]) $fatal(1,"Hop CDC payload mismatch");
   cdc_checked=cdc_checked+1;
 end
 if(center_valid) begin
   if(center_bw!==100+7*cdc_expected[cdc_outputs]) $fatal(1,"Hopper frequency pipeline mismatch");
   cdc_outputs=cdc_outputs+1;
 end
end
reg [31:0] frames[0:179]; reg [5:0] hops[0:19999];
reg [127:0] keys[0:3]; reg [63:0] sessions[0:1];
integer cycles=0,txword=0,txframe=0,rxsamples=0,hopchecks=0;
integer expected_frame=0;
reg monitor_tx=0, allow_rx=0;
reg tstall=0,rstall=0; reg [31:0] tprev,rprev; reg lprev;
always @(negedge clk) begin
 cycles=cycles+1; tor=(cycles%7!=0); ror=(cycles%5!=0);
end
always @(posedge clk) if (rst) begin
 if (tstall && (!tov || tout!==tprev || tol!==lprev)) $fatal(1,"TX unstable under stall");
 if (rstall && (!rov || rout!==rprev)) $fatal(1,"RX unstable under stall");
 tstall=tov && !tor; tprev=tout; lprev=tol;
 rstall=rov && !ror; rprev=rout;
 if (monitor_tx && tov && tor) begin
   if (tout!==frames[txframe*9+txword]) $fatal(1,"CCM mismatch frame=%0d word=%0d got=%h ref=%h",txframe,txword,tout,frames[txframe*9+txword]);
   if (tol!==(txword==8)) $fatal(1,"TX TLAST mismatch");
   if (txword==8) begin txword=0; txframe=txframe+1; end else txword=txword+1;
 end
 if (rov) begin
   if (!allow_rx) $fatal(1,"Unauthenticated plaintext leaked");
   if (ror) begin
     if (rout!==((rxsamples%16)&15)) $fatal(1,"Plaintext nibble mismatch %0d: %h",rxsamples,rout);
     rxsamples=rxsamples+1;
   end
 end
 if (hv) begin
   if (hop!==hops[(tx.active_enc==keys[1]?0:10000)+tx.hop_slot_index-1]) $fatal(1,"PRF reference mismatch");
   hopchecks=hopchecks+1;
 end
 if (tx.hop_start && tx.hop_input[127]!==1) $fatal(1,"PRF missing domain prefix");
 if (tx.aes_start && (tx.operation==3 || tx.operation==4) && tx.aes_input[127]!==0) $fatal(1,"CTR domain mismatch");
end
task wr(input integer target,input [5:0] addr,input [31:0] value,input bit error_expected);
begin
 @(negedge clk);
 if (target==0) begin ta=addr; tav=1; end else begin ra=addr; rav=1; end
 do @(posedge clk); while (!(target==0?tar:rar));
 @(negedge clk); tav=0; rav=0;
 repeat(3) @(negedge clk); // deliberately separate AW and W
 if (target==0) begin tw=value; twv=1; end else begin rw=value; rwv=1; end
 do @(posedge clk); while (!(target==0?twr:rwr));
 @(negedge clk); twv=0; rwv=0;
 while (!(target==0?tbv:rbv)) @(negedge clk);
 if ((target==0?tbr:rbr)!==(error_expected?2'b10:2'b00)) $fatal(1,"AXI response %0d %h",target,addr);
 @(negedge clk);
end endtask
task install(input integer bank);
integer i;
begin
 for(i=0;i<4;i=i+1) begin
   wr(0,6'h10+4*i,keys[2*bank]>>(32*i),0);
   wr(0,6'h24+4*i,keys[2*bank+1]>>(32*i),0);
   wr(1,6'h10+4*i,keys[2*bank+1]>>(32*i),0);
 end
 wr(0,6'h34,sessions[bank][31:0],0); wr(0,6'h38,sessions[bank][63:32],0);
 wr(1,6'h24,sessions[bank][31:0],0); wr(1,6'h28,sessions[bank][63:32],0);
 wr(1,6'h20,bank==0?3:2,0); wr(0,6'h20,bank==0?3:2,0);
 repeat(30) @(negedge clk);
end endtask
task audio;
integer i;
begin
 for(i=0;i<32;i=i+1) begin
  @(negedge clk); tin=i%16; tiv=1;
  do @(posedge clk); while(!tir);
  @(negedge clk); tiv=0;
 end
 wait(tx.state==0); @(negedge clk);
end endtask
task rxword(input [31:0] value,input bit last);
begin
 @(negedge clk); rin=value; riv=1; ril=last;
 do @(posedge clk); while(!rir);
 @(negedge clk); riv=0; ril=0;
end endtask
task rxframe(input integer idx,input integer corrupt_word,input [31:0] mask,input bit accept);
integer i,before_count;
begin
 before_count=rxsamples;
 allow_rx=accept;
 for(i=0;i<9;i=i+1) rxword(frames[idx*9+i] ^ (i==corrupt_word?mask:0),i==8);
 repeat(250) @(negedge clk);
 if (rxsamples!=before_count+(accept?32:0)) $fatal(1,"Gate sample count mismatch");
 allow_rx=0;
end endtask
integer i,j,old_errors;
initial begin
 $readmemh("frames.mem",frames); $readmemh("hops.mem",hops);
 $readmemh("keys.mem",keys); $readmemh("sessions.mem",sessions);
 repeat(6) @(negedge clk); rst=1;
 force hopper.enable=1'b1;
 force hopper.ctr_start_bw=32'd100;
 force hopper.ctr_step_fc=32'd7;
 repeat(20) @(negedge clk); kat_start=1;
 @(negedge clk); kat_start=0; wait(kat_done); @(negedge clk);
 if(kat_out!==128'ha1f6258c877d5fcd8964484538bfc92c) $fatal(1,"AES all-ones reset key KAT failed");
 kat_key=0; repeat(20) @(negedge clk); kat_start=1;
 @(negedge clk); kat_start=0; wait(kat_done); @(negedge clk);
 if(kat_out!==128'h66e94bd4ef8a2c3b884cfa59ca342b2e) $fatal(1,"AES zero-key KAT failed");
 wr(0,6'h20,3,1); wr(1,6'h20,3,1); // incomplete staging cannot activate
 install(0); monitor_tx=1;
 audio(); audio(); audio();
 if(txframe!=3) $fatal(1,"Missing TX frames");
 rxframe(0,-1,0,1);
 rxframe(1,8,1,0); // tag
 rxframe(1,-1,0,1); // failed auth did not advance replay counter
 rxframe(1,-1,0,0); // replay
 rxframe(2,0,2,0); // sequence/AAD tampering
 rxframe(2,0,1,0); // epoch tampering
 rxframe(2,2,1,0); // ciphertext
 old_errors=rx.auth_error_cnt;
 for(i=0;i<4;i=i+1) rxword(frames[18+i],i==3);
 repeat(20) @(negedge clk);
 if(rx.auth_error_cnt!=old_errors+1) $fatal(1,"Truncation not counted");
 for(i=0;i<9;i=i+1) rxword(frames[18+i],0);
 rxword(32'hbad,1); repeat(20) @(negedge clk);
 rxword(frames[18],0); rxword(frames[19],0);
 repeat(120) @(negedge clk); rxword(0,1); repeat(10) @(negedge clk);
 rxframe(2,-1,0,1);
 rxframe(16,-1,0,0); // encrypted under another key/session
 // Full serializer with stalled output; idle output must be zero.
 @(negedge clk); mor=1; md=32'ha5368f01; mv=1;
 do @(posedge clk); while(!mr);
 @(negedge clk); mv=0;
 for(j=31;j>=0;j=j-1) begin
   mor=0;
   repeat(2) begin
     @(negedge clk);
     if(mout!== (md[j]?16'sd32767:-16'sd32767)) $fatal(1,"Mapper stalled bit %0d",j);
   end
   mor=1; @(posedge clk); @(negedge clk);
 end
 if(mout!==0) $fatal(1,"Idle mapper CW"); mor=0;
 // Unit TX commit while the old frame is being processed: that frame keeps
 // its original key. Operational firmware still quiesces both DMA directions.
 fork
   audio();
   install(1);
 join
 wait(tx.state==0);
 if(txframe!=4) $fatal(1,"Rekey changed an in-flight frame");
 txframe=16; audio();
 if(txframe!=17) $fatal(1,"Rekey TX mismatch");
 rxframe(16,-1,0,1);
 // Prove counter never wraps and keystream is not reused.
 @(negedge clk); tx.seq_counter=32'h7fffffff; txframe=19;
 audio();
 if(!tx.exhausted) $fatal(1,"Sequence wrap not stopped");
 tiv=1; repeat(30) @(negedge clk);
 if(tir || tov) $fatal(1,"Exhausted session still accepts audio"); tiv=0;
 wait(hopchecks>=10000);
 wait(cdc_checked==hopchecks && cdc_outputs==hopchecks);
 $display("SECURITY_RTL_PASS: CCM reference, tag/header/payload/wrong-key gating, replay, truncation, timeout, rekey, counter exhaustion, AXI stalls, serializer, PRF and XPM CDC (%0d)",hopchecks);
 $finish;
end
initial begin #30000000; $fatal(1,"Test timeout"); end
endmodule
