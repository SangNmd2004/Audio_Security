`timescale 1ns/1ps
module tb_trng;
  reg clk=0; always #5 clk=~clk;
  reg rstn=0;
  reg [5:0] awaddr=0,araddr=0;
  reg awvalid=0,wvalid=0,arvalid=0;
  reg [31:0] wdata=0;
  reg [3:0] wstrb=15;
  wire awready,wready,bvalid,arready,rvalid;
  wire [1:0] bresp,rresp;
  wire [31:0] rdata;
  reg bready=1,rready=0;
  security_trng_axi #(.SIM_MODE(1),.SAMPLE_DIV(4)) dut (
    .s_axi_aclk(clk),.s_axi_aresetn(rstn),
    .s_axi_awaddr(awaddr),.s_axi_awprot(3'd0),.s_axi_awvalid(awvalid),.s_axi_awready(awready),
    .s_axi_wdata(wdata),.s_axi_wstrb(wstrb),.s_axi_wvalid(wvalid),.s_axi_wready(wready),
    .s_axi_bresp(bresp),.s_axi_bvalid(bvalid),.s_axi_bready(bready),
    .s_axi_araddr(araddr),.s_axi_arprot(3'd0),.s_axi_arvalid(arvalid),.s_axi_arready(arready),
    .s_axi_rdata(rdata),.s_axi_rresp(rresp),.s_axi_rvalid(rvalid),.s_axi_rready(rready));
  reg raw=0;
  integer mode=0,index=0;
  // Digital stimuli validate health/AXI logic ONLY, never entropy quality.
  always @(negedge clk) begin
    if (dut.divider == 3) begin
      index=index+1;
      case(mode)
        0: raw=index%2;
        1: raw=1;
        2: raw=(index%9 != 0);
      endcase
    end
  end
  task write_control(input [31:0] v,input [3:0] strb);
    begin
      @(negedge clk);awaddr=4;awvalid=1;
      do @(posedge clk); while(!awready);
      @(negedge clk);awvalid=0;
      repeat(3) @(negedge clk); wdata=v;wstrb=strb;wvalid=1;
      do @(posedge clk); while(!wready);
      @(negedge clk);wvalid=0;
      wait(bvalid); if(bresp != 0) $fatal(1,"control write failed");
      @(negedge clk);
    end
  endtask
  task read_reg(input [5:0] addr,output [31:0] value,output [1:0] response);
    reg [31:0] held;
    begin
      @(negedge clk);araddr=addr;arvalid=1;
      do @(posedge clk); while(!arready);
      @(negedge clk);arvalid=0; wait(rvalid);held=rdata;
      repeat(4) begin @(negedge clk);if(rdata !== held || !rvalid) $fatal(1,"read changed under stall");end
      value=rdata;response=rresp;rready=1;
      @(negedge clk);rready=0;
    end
  endtask
  reg [31:0] v; reg [1:0] resp;
  initial begin
    force dut.raw_bit=raw; force dut.source_ready=1;
    repeat(8) @(negedge clk);rstn=1;
    read_reg(0,v,resp);if(v != 32'h54524e31 || resp) $fatal(1,"ID");
    write_control(3,0);if(dut.run) $fatal(1,"WSTRB ignored");
    write_control(3,15);
    read_reg(12,v,resp);if(resp || v) $fatal(1,"empty DATA must be zero/OKAY");
    wait(dut.samples == 1023);if(dut.startup) $fatal(1,"premature startup");
    wait(dut.count == 1);
    read_reg(8,v,resp);if((v&31) != 27) $fatal(1,"status including SIM bit %h",v);
    read_reg(12,v,resp);if(resp || !(v==32'haaaaaaaa || v==32'h55555555)) $fatal(1,"packing");
    read_reg(12,v,resp);if(resp || v) $fatal(1,"empty read after pop");
    mode=1;write_control(3,15);
    wait(dut.faults != 0);if(dut.faults != 1 || dut.samples != 41) $fatal(1,"RCT cutoff");
    read_reg(12,v,resp);if(resp || v) $fatal(1,"fault DATA gating without AXI abort");
    mode=2;write_control(3,15);
    wait(dut.faults != 0);if(dut.faults != 2) $fatal(1,"APT did not detect bias");
    mode=0;write_control(3,15);
    wait(dut.faults != 0);if(dut.faults != 4) $fatal(1,"FIFO overflow");
    write_control(0,15);if(dut.count || dut.run) $fatal(1,"stop/flush");
    $display("TRNG_LOGIC_PASS: AXI, stalls, startup, packing, RCT, APT, overflow; no entropy assessment");
    $finish;
  end
  initial begin #1000000;$fatal(1,"watchdog");end
endmodule
