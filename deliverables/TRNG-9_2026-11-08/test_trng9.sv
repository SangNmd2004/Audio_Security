`timescale 1ns/1ps
module capture_case #(parameter N=8, WORDS=31250, FRAME=1024, DIV=1)(output reg done=0);
  reg clk=0; always #5 clk=~clk;
  reg rstn=0, awv=0,wv=0,arv=0,rr=1,ready=0;
  reg [5:0] aa=0,ra=0; reg [31:0] wd=0;
  wire awr,wr,bv,arr,rv,valid,last; wire [1:0] br,rp;
  wire [31:0] rd,data; wire [3:0] keep;
  trng9_capture #(.RO_COUNT(N),.SIM_MODE(1),.SAMPLE_DIV(DIV),
    .TARGET_WORDS(WORDS),.FRAME_WORDS(FRAME)) d(
    .s_axi_aclk(clk),.s_axi_aresetn(rstn),
    .s_axi_awaddr(aa),.s_axi_awprot(3'd0),.s_axi_awvalid(awv),.s_axi_awready(awr),
    .s_axi_wdata(wd),.s_axi_wstrb(4'hf),.s_axi_wvalid(wv),.s_axi_wready(wr),
    .s_axi_bresp(br),.s_axi_bvalid(bv),.s_axi_bready(1'b1),
    .s_axi_araddr(ra),.s_axi_arprot(3'd0),.s_axi_arvalid(arv),.s_axi_arready(arr),
    .s_axi_rdata(rd),.s_axi_rresp(rp),.s_axi_rvalid(rv),.s_axi_rready(rr),
    .m_axis_tdata(data),.m_axis_tkeep(keep),.m_axis_tlast(last),
    .m_axis_tvalid(valid),.m_axis_tready(ready));
  integer mode=0, ix=0, cycles=0, got=0, frames=0;
  reg raw=0, checking=0, stalled=0;
  reg [36:0] held;
  always @(negedge clk) begin
    cycles=cycles+1;
    if(d.divider==DIV-1 && d.run) begin
      ix=ix+1;
      case(mode)
        0: raw=~raw;
        1: raw=1;
        2: raw=(ix%9!=0);
      endcase
    end
    if(checking) ready=(cycles%17>=5);
  end
  always @(posedge clk) if(rstn) begin
    if(stalled && (!valid || {data,keep,last}!==held)) $fatal(1,"AXIS stall stability N=%0d",N);
    stalled=valid && !ready; held={data,keep,last};
    if(checking && valid && ready) begin
      if(data!==32'haaaaaaaa && data!==32'h55555555) $fatal(1,"packing N=%0d",N);
      if(keep!==4'hf || last!==((got%FRAME==FRAME-1)||(got==WORDS-1))) $fatal(1,"tail/TLAST N=%0d word=%0d",N,got);
      got=got+1; if(last) frames=frames+1;
    end
  end
  task control(input [31:0] value,input [1:0] expected);
    begin
      @(negedge clk);aa=4;awv=1;
      do @(posedge clk); while(!awr);
      @(negedge clk);awv=0;
      repeat(3) @(negedge clk);wd=value;wv=1;
      do @(posedge clk); while(!wr);
      @(negedge clk);wv=0;
      wait(bv);if(br!==expected)$fatal(1,"CONTROL response N=%0d",N);
      @(negedge clk);
    end
  endtask
  task readreg(input [5:0] addr,output [31:0] value);
    begin
      @(negedge clk);ra=addr;arv=1;rr=0;
      do @(posedge clk);while(!arr);
      @(negedge clk);arv=0;wait(rv);value=rd;
      repeat(3)begin @(negedge clk);if(rd!==value || !rv)$fatal(1,"AXIL stall");end
      rr=1;@(negedge clk);rr=0;
    end
  endtask
  task reset_case;
    begin
      @(negedge clk);rstn=0;checking=0;ready=0;mode=0;stalled=0;
      repeat(5)@(negedge clk);rstn=1;
    end
  endtask
  reg [31:0] v;
  reg [N-1:0] injected_cells;
  initial begin
    force d.source_ready=1'b1;
    force d.cell_bit=injected_cells;
    injected_cells=0;#1;if(d.raw_bit!==0)$fatal(1,"XOR zero");
    injected_cells=1;#1;if(d.raw_bit!==1)$fatal(1,"XOR one-hot");
    injected_cells={N{1'b1}};#1;if(d.raw_bit!==(N%2))$fatal(1,"XOR parity");
    release d.cell_bit;
    force d.raw_bit=raw;
    $display("XOR_CASE_PASS RO=%0d zero/onehot/parity",N);
    reset_case;
    readreg(0,v);if(v!==32'h54524e32)$fatal(1,"TRN2 ID");
    readreg(6'h1c,v);if(v!==N)$fatal(1,"RO_COUNT diagnostic");
    checking=1;control(3,0);
    control(3,2); // restarting an active capture must fail
    wait(got==WORDS);@(negedge clk);checking=0;ready=0;
    readreg(6'h20,v);if(v!==WORDS)$fatal(1,"produced count");
    readreg(6'h24,v);if(v!==WORDS)$fatal(1,"accepted count");
    readreg(8,v);if((v&32'h3c)!==32'h28)$fatal(1,"done/SIM/fault/run %h",v);
    if(frames!=(WORDS+FRAME-1)/FRAME)$fatal(1,"frame count");
    $display("STREAM_CASE_PASS RO=%0d DIV=%0d words=%0d bits=%0d frames=%0d synthetic only",N,DIV,got,got*32,frames);
    reset_case;mode=1;control(3,0);
    wait(d.faults!=0);if(d.faults!==1 || d.samples!==41)$fatal(1,"RCT41");
    reset_case;mode=2;control(3,0);
    wait(d.faults!=0);if(d.faults!==2)$fatal(1,"APT");
    reset_case;control(3,0); // no ready: source must report overflow, never overwrite
    wait(d.faults!=0);if(d.faults!==4)$fatal(1,"overflow");
    readreg(6'h24,v);if(v!==0)$fatal(1,"accepted without READY");
    control(3,2); // no silent fault clear/restart over queued data
    $display("FAULT_CASES_PASS RO=%0d RCT/APT/overflow/restart",N);
    done=1;
  end
endmodule
module test_trng9;
  wire a,b,c;
  capture_case #(.N(1),.WORDS(35),.FRAME(16),.DIV(2)) one(a);
  capture_case #(.N(4),.WORDS(65),.FRAME(32),.DIV(4)) four(b);
  capture_case #(.N(8),.WORDS(31250),.FRAME(1024),.DIV(1)) eight(c);
  initial begin wait(a&&b&&c);$display("TRNG9_RTL_PASS: synthetic logic only; no physical DMA/capture");$finish;end
  initial begin #30000000;$fatal(1,"watchdog");end
endmodule
