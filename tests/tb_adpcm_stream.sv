`timescale 1ns/1ps
module tb_adpcm_stream;
  reg clk=0; always #25 clk=~clk;
  reg resetn=0;
  reg [31:0] din=0;
  reg vin=0, rout=0;
  wire rin, vout, last;
  wire [31:0] dout;
  reg [15:0] awaddr=0;
  reg [31:0] wdata=0;
  reg awvalid=0, wvalid=0, bready=1;
  wire awready, wready, bvalid;
  wire [1:0] bresp;
  reg arvalid=0;
  wire arready,rvalid;
  wire [31:0] rdata;
  ADPCMDeco_ip dut (
    .IPCORE_CLK(clk), .IPCORE_RESETN(resetn),
    .AXI4_Stream_Master_TREADY(rout), .AXI4_Stream_Slave_TDATA(din),
    .AXI4_Stream_Slave_TVALID(vin), .AXI4_Stream_Slave_TREADY(rin),
    .AXI4_Stream_Master_TDATA(dout), .AXI4_Stream_Master_TVALID(vout),
    .AXI4_Stream_Master_TLAST(last),
    .AXI4_Lite_ACLK(clk), .AXI4_Lite_ARESETN(resetn),
    .AXI4_Lite_AWADDR(awaddr), .AXI4_Lite_AWVALID(awvalid),
    .AXI4_Lite_AWREADY(awready), .AXI4_Lite_WDATA(wdata),
    .AXI4_Lite_WSTRB(4'hf), .AXI4_Lite_WVALID(wvalid),
    .AXI4_Lite_WREADY(wready), .AXI4_Lite_BREADY(bready),
    .AXI4_Lite_BVALID(bvalid), .AXI4_Lite_BRESP(bresp),
    .AXI4_Lite_ARADDR(16'hc), .AXI4_Lite_ARVALID(arvalid), .AXI4_Lite_ARREADY(arready),
    .AXI4_Lite_RVALID(rvalid), .AXI4_Lite_RDATA(rdata),
    .AXI4_Lite_RREADY(1'b1)
  );
  // Sample the unchanged adaptive arithmetic once per input handshake.
  // Compare it with the FIFO output despite arbitrary spacing/stalls.
  wire [31:0] reference_data;
  ADPCMDeco_ip_dut reference_math (
    .clk(clk), .reset(!resetn), .dut_enable(vin && rin),
    .In1(din), .valid_in(vin && rin), .Out1(reference_data)
  );
  reg [31:0] expected[0:4095];
  integer sent=0, received=0, packets=0, cycle=0, packet_size=0;
  reg stalled=0;
  reg [31:0] stalled_data;
  reg stalled_last;
  always @(posedge clk) if (resetn) begin
    cycle=cycle+1;
    if (vin && rin) begin expected[sent]=reference_data; sent=sent+1; end
    if (stalled && (!vout || dout!==stalled_data || last!==stalled_last))
      $fatal(1,"Output changed while stalled");
    stalled=vout && !rout; stalled_data=dout; stalled_last=last;
    if (vout && rout) begin
      if (received>=sent) $fatal(1,"Unexpected extra output");
      if (!$test$plusargs("original") && dout !== expected[received]) $fatal(1,"Arithmetic mismatch at sample %0d: %h != %h",received,dout,expected[received]);
      received=received+1;
      if (last !== ((received % packet_size)==0)) $fatal(1,"TLAST misplaced at %0d",received);
      if (last) packets=packets+1;
    end
  end
  task write_size(input integer n);
    begin
      @(negedge clk); awaddr=16'h8; wdata=n; awvalid=1; wvalid=1;
      fork
        begin do @(posedge clk); while (!awready); @(negedge clk); awvalid=0; end
        begin do @(posedge clk); while (!wready); @(negedge clk); wvalid=0; end
      join
      wait(bvalid); if (bresp!=0) $fatal(1,"AXI write error");
      repeat(20) @(negedge clk);
    end
  endtask
  task check_id;
    begin
      @(negedge clk); arvalid=1;
      do @(posedge clk); while(!arready);
      @(negedge clk); arvalid=0;
      wait(rvalid);
      if(!$test$plusargs("original") && rdata!==32'h41443132) $fatal(1,"Incorrect decoder hardware ID %h",rdata);
      @(negedge clk);
    end
  endtask
  task run_case(input integer n, input integer gaps, input integer stalls, input integer repeat_packets);
    integer i, wait_cycles;
    begin
      resetn=0; vin=0; rout=0; awvalid=0; wvalid=0;
      sent=0; received=0; packets=0; cycle=0; stalled=0; packet_size=n;
      repeat(10) @(negedge clk); resetn=1;
      repeat(20) @(negedge clk); check_id(); write_size(n);
      fork
        begin
          for(i=0;i<n*repeat_packets;i=i+1) begin
            if(gaps) repeat((i*7)%11) @(negedge clk);
            @(negedge clk); din=((i%9)<4)?32'hffffffff:((i%9)==4?0:1); vin=1;
            do @(posedge clk); while (!rin);
            @(negedge clk); vin=0;
          end
        end
        begin
          while(packets<repeat_packets) begin
            @(negedge clk);
            rout=!stalls || ((cycle%97)>70 && (cycle%5)!=0);
          end
          rout=1;
        end
        begin
          repeat(100000) @(negedge clk);
          $fatal(1,"Timeout: input=%0d output=%0d packets=%0d",sent,received,packets);
        end
      join_any
      // The sender can finish before the output drains. Wait explicitly.
      wait_cycles=0;
      while(received<n*repeat_packets && wait_cycles<100000) begin
        @(negedge clk); wait_cycles=wait_cycles+1;
      end
      if(received!=n*repeat_packets || packets!=repeat_packets) $fatal(1,"Count/TLAST mismatch");
      disable fork;
      rout=1; repeat(100) @(negedge clk);
      if(vout || received!=sent) $fatal(1,"Output remained after EOF");
      $display("ADPCM_CASE_PASS n=%0d gaps=%0d stalls=%0d packets=%0d",n,gaps,stalls,packets);
    end
  endtask
  initial begin
    if ($test$plusargs("original")) run_case(64,1,1,1);
    run_case(1,0,0,1);
    run_case(32,1,0,1);
    run_case(64,0,1,1);
    run_case(1024,1,1,3);
    $display("ADPCM_STREAM_PASS"); $finish;
  end
endmodule
