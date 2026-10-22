`timescale 1ns/1ps
// Board data path including the real FIR model. Each transfer is drained before
// rekey, just like the SD firmware. No codec/FIR reset between transfers.
module tb_audio_rekey;
  localparam TOTAL=1120, CHUNK=256;
  reg clk=0; always #25 clk=~clk;
  reg rst=0;
  reg [31:0] samples[0:TOTAL-1];
  reg [31:0] input_data=0; reg input_valid=0; wire input_ready;
  wire [31:0] encoded,link_data,plain,decoded,filtered;
  wire encoded_valid,encoded_ready,link_valid,link_ready,link_last;
  wire plain_valid,plain_ready,decoded_valid,decoded_ready,decoded_last;
  wire filtered_valid,filtered_last; reg filtered_ready=0;
  reg [5:0] addr[0:2]; reg [31:0] data[0:2];
  reg [2:0] av=0,wv=0;
  wire [2:0] ar,wr,bv; wire [1:0] br[0:2];
  ADPCMEnco_ip encoder(
    .IPCORE_CLK(clk),.IPCORE_RESETN(rst),
    .AXI4_Stream_Slave_TDATA(input_data),.AXI4_Stream_Slave_TVALID(input_valid),.AXI4_Stream_Slave_TREADY(input_ready),
    .AXI4_Stream_Master_TDATA(encoded),.AXI4_Stream_Master_TVALID(encoded_valid),.AXI4_Stream_Master_TREADY(encoded_ready),
    .AXI4_Lite_ACLK(clk),.AXI4_Lite_ARESETN(rst),
    .AXI4_Lite_AWADDR(16'd0),.AXI4_Lite_AWVALID(1'b0),.AXI4_Lite_WDATA(32'd0),.AXI4_Lite_WSTRB(4'd0),
    .AXI4_Lite_WVALID(1'b0),.AXI4_Lite_BREADY(1'b1),.AXI4_Lite_ARADDR(16'd0),.AXI4_Lite_ARVALID(1'b0),.AXI4_Lite_RREADY(1'b1));
  aes_ccm_stream_wrapper tx(
    .aclk(clk),.aresetn(rst),.s_axi_lite_awaddr(addr[0]),.s_axi_lite_awvalid(av[0]),.s_axi_lite_awready(ar[0]),
    .s_axi_lite_wdata(data[0]),.s_axi_lite_wvalid(wv[0]),.s_axi_lite_wready(wr[0]),
    .s_axi_lite_bresp(br[0]),.s_axi_lite_bvalid(bv[0]),.s_axi_lite_bready(1'b1),
    .s_axis_tdata(encoded),.s_axis_tvalid(encoded_valid),.s_axis_tready(encoded_ready),
    .m_axis_tdata(link_data),.m_axis_tvalid(link_valid),.m_axis_tready(link_ready),.m_axis_tlast(link_last));
  loopback_rx_wrapper rx(
    .aclk(clk),.aresetn(rst),.s_axi_lite_awaddr(addr[1]),.s_axi_lite_awvalid(av[1]),.s_axi_lite_awready(ar[1]),
    .s_axi_lite_wdata(data[1]),.s_axi_lite_wvalid(wv[1]),.s_axi_lite_wready(wr[1]),
    .s_axi_lite_bresp(br[1]),.s_axi_lite_bvalid(bv[1]),.s_axi_lite_bready(1'b1),
    .s_axis_tdata(link_data),.s_axis_tvalid(link_valid),.s_axis_tready(link_ready),.s_axis_tlast(link_last),
    .m_axis_tdata(plain),.m_axis_tvalid(plain_valid),.m_axis_tready(plain_ready));
  ADPCMDeco_ip decoder(
    .IPCORE_CLK(clk),.IPCORE_RESETN(rst),
    .AXI4_Stream_Slave_TDATA(plain),.AXI4_Stream_Slave_TVALID(plain_valid),.AXI4_Stream_Slave_TREADY(plain_ready),
    .AXI4_Stream_Master_TDATA(decoded),.AXI4_Stream_Master_TVALID(decoded_valid),
    .AXI4_Stream_Master_TREADY(decoded_ready),.AXI4_Stream_Master_TLAST(decoded_last),
    .AXI4_Lite_ACLK(clk),.AXI4_Lite_ARESETN(rst),
    .AXI4_Lite_AWADDR({10'd0,addr[2]}),.AXI4_Lite_AWVALID(av[2]),.AXI4_Lite_AWREADY(ar[2]),
    .AXI4_Lite_WDATA(data[2]),.AXI4_Lite_WVALID(wv[2]),.AXI4_Lite_WREADY(wr[2]),.AXI4_Lite_WSTRB(4'hf),
    .AXI4_Lite_BVALID(bv[2]),.AXI4_Lite_BRESP(br[2]),.AXI4_Lite_BREADY(1'b1),
    .AXI4_Lite_ARADDR(16'd0),.AXI4_Lite_ARVALID(1'b0),.AXI4_Lite_RREADY(1'b1));
  design_1_fir_compiler_1_0 fir(
    .aclk(clk),.s_axis_data_tvalid(decoded_valid),.s_axis_data_tready(decoded_ready),
    .s_axis_data_tdata(decoded),.s_axis_data_tlast(decoded_last),
    .m_axis_data_tvalid(filtered_valid),.m_axis_data_tready(filtered_ready),
    .m_axis_data_tdata(filtered),.m_axis_data_tlast(filtered_last));
  task write_reg(input integer target,input [5:0] address,input [31:0] value);
    begin
      @(negedge clk); addr[target]=address; av[target]=1;
      do @(posedge clk); while(!ar[target]);
      @(negedge clk); av[target]=0;
      repeat(3) @(negedge clk); data[target]=value; wv[target]=1;
      do @(posedge clk); while(!wr[target]);
      @(negedge clk); wv[target]=0;
      wait(bv[target]); if(br[target]!=0) $fatal(1,"Register write failed target=%0d",target);
      @(negedge clk);
    end
  endtask
  task install(input integer bank);
    reg [127:0] hopkey,enckey; reg [63:0] session; integer i;
    begin
      hopkey=128'h000102030405060708090a0b0c0d0e0f+bank;
      enckey=128'h101112131415161718191a1b1c1d1e1f+bank;
      session=64'h0123456789abcdef+bank;
      for(i=0;i<4;i=i+1) begin
        write_reg(0,6'h10+4*i,hopkey>>(32*i));
        write_reg(0,6'h24+4*i,enckey>>(32*i));
        write_reg(1,6'h10+4*i,enckey>>(32*i));
      end
      write_reg(0,6'h34,session[31:0]); write_reg(0,6'h38,session[63:32]);
      write_reg(1,6'h24,session[31:0]); write_reg(1,6'h28,session[63:32]);
      write_reg(1,6'h20,2|(bank&1)); write_reg(0,6'h20,2|(bank&1));
      repeat(2000) @(negedge clk); // arbitrary long key/SD pause
    end
  endtask
  reg [3:0] symbol_queue[0:TOTAL-1];
  integer enc_count=0,plain_count=0,output_count=0,end_count=0,packets=0,cycle=0;
  integer output_file, base,n,i,bank=0; reg rekey=0;
  reg stalled=0,stalled_last; reg [31:0] stalled_data;
  always @(negedge clk) begin
    cycle=cycle+1;
    filtered_ready=!rekey || ((cycle%113)>70 && cycle%5!=0);
  end
  always @(posedge clk) if(rst) begin
    if(encoded_valid && encoded_ready) begin
      symbol_queue[enc_count]=encoded[3:0]; enc_count=enc_count+1;
    end
    if(plain_valid && plain_ready) begin
      if(plain_count>=enc_count || plain[3:0]!==symbol_queue[plain_count]) $fatal(1,"Lost/reordered authenticated ADPCM symbol");
      plain_count=plain_count+1;
    end
    if(stalled && (!filtered_valid || filtered!==stalled_data || filtered_last!==stalled_last)) $fatal(1,"FIR output unstable");
    stalled=filtered_valid && !filtered_ready; stalled_data=filtered; stalled_last=filtered_last;
    if(filtered_valid && filtered_ready) begin
      output_count=output_count+1;
      if(filtered_last!==(output_count==end_count)) $fatal(1,"FIR TLAST error count=%0d end=%0d",output_count,end_count);
      if(filtered_last) packets=packets+1;
      $fwrite(output_file,"%08x\n",filtered);
    end
  end
  initial begin
    rekey=$test$plusargs("rekey");
    output_file=$fopen(rekey?"rekey.hex":"baseline.hex","w");
    if(!output_file) $fatal(1,"Cannot create output trace");
    $readmemh("input.mem",samples);
    repeat(10) @(negedge clk); rst=1;
    repeat(20) @(negedge clk); install(0);
    for(base=0;base<TOTAL;base=base+n) begin
      n=TOTAL-base; if(n>CHUNK) n=CHUNK;
      end_count=base+n; write_reg(2,6'h08,n); repeat(20) @(negedge clk);
      for(i=base;i<base+n;i=i+1) begin
        if(rekey) repeat((i*7)%9) @(negedge clk);
        @(negedge clk); input_data=samples[i]; input_valid=1;
        do @(posedge clk); while(!input_ready);
        @(negedge clk); input_valid=0;
      end
      wait(output_count==end_count); repeat(10) @(negedge clk);
      if(rx.auth_error_cnt!=0 || plain_count!=end_count || enc_count!=end_count) $fatal(1,"Drain/auth count error");
      if(rekey && end_count<TOTAL) begin bank=bank+1; install(bank); end
    end
    repeat(100) @(negedge clk);
    if(output_count!=TOTAL || packets!=5 || rx.auth_ok_cnt!=TOTAL/32) $fatal(1,"Missing/extra samples or frames");
    $fclose(output_file);
    $display("AUDIO_REKEY_PASS samples=%0d packets=%0d rekeys=%0d auth_errors=%0d",output_count,packets,bank,rx.auth_error_cnt);
    $finish;
  end
  initial begin repeat(1000000) @(negedge clk); $fatal(1,"Audio pipeline timeout"); end
endmodule
