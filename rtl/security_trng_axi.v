`timescale 1ns/1ps
// Raw entropy acquisition peripheral. Health checks precede packing/FIFO.
// Experimental source: assessment on the final routed bitstream is required.
module security_trng_axi #(
    parameter integer SIM_MODE = 0,
    parameter integer SAMPLE_DIV = 2000 // 20 MHz / 2000 = 10k raw samples/s
) (
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 s_axi_aclk CLK",
       X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF s_axi, ASSOCIATED_RESET s_axi_aresetn" *)
    input wire s_axi_aclk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 s_axi_aresetn RST",
       X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
    input wire s_axi_aresetn,
    input wire [5:0] s_axi_awaddr, input wire [2:0] s_axi_awprot,
    input wire s_axi_awvalid, output wire s_axi_awready,
    input wire [31:0] s_axi_wdata, input wire [3:0] s_axi_wstrb,
    input wire s_axi_wvalid, output wire s_axi_wready,
    output reg [1:0] s_axi_bresp, output reg s_axi_bvalid, input wire s_axi_bready,
    input wire [5:0] s_axi_araddr, input wire [2:0] s_axi_arprot,
    input wire s_axi_arvalid, output wire s_axi_arready,
    output reg [31:0] s_axi_rdata, output reg [1:0] s_axi_rresp,
    output reg s_axi_rvalid, input wire s_axi_rready
);
    // ID 0x54524e31 ('TRN1'); CONTROL bit0 run, bit1 restart.
    // STATUS bit0 startup done, bit1 word available, bit2 sticky fault,
    // bit3 simulation, bit4 running; [23:16] FIFO word count.
    // 0x0c DATA (pop once at AR handshake), 0x10 sample count,
    // 0x14 fault bits (RCT=1, APT=2, FIFO overflow=4), 0x18 SAMPLE_DIV.
    reg run;
    wire raw_bit, source_ready;
    security_trng_raw #(.SIM_MODE(SIM_MODE != 0)) raw_source (
        .clk_i(s_axi_aclk), .rstn_i(s_axi_aresetn), .enable_i(run),
        .bit_o(raw_bit), .ready_o(source_ready));
    reg aw_pending, w_pending;
    reg [5:0] aw_addr;
    reg [31:0] w_data;
    reg [3:0] w_strb;
    assign s_axi_awready = !aw_pending && !s_axi_bvalid;
    assign s_axi_wready = !w_pending && !s_axi_bvalid;
    assign s_axi_arready = !s_axi_rvalid;
    wire do_write = aw_pending && w_pending && !s_axi_bvalid;
    wire restart = do_write && aw_addr == 6'h04 && w_strb[0] && w_data[1];
    wire stop = do_write && aw_addr == 6'h04 && w_strb[0] && !w_data[0];
    reg [31:0] divider, samples;
    reg [2:0] faults;
    reg startup;
    reg [10:0] startup_count, apt_count, apt_matches;
    reg [7:0] repetition;
    reg last_bit, apt_reference, seen;
    reg [31:0] packed_bits;
    reg [4:0] bit_count;
    reg [31:0] fifo [0:31];
    reg [4:0] rd_ptr, wr_ptr;
    reg [5:0] count;
    wire sample = run && source_ready && faults == 0 && divider == SAMPLE_DIV-1;
    // H=0.5, alpha=2^-20: RCT cutoff41; binary APT window1024 cutoff793.
    wire bad_rct = seen && raw_bit == last_bit && repetition >= 40;
    wire bad_apt = apt_count != 0 && raw_bit == apt_reference && apt_matches >= 792;
    wire pop = s_axi_arvalid && s_axi_arready && s_axi_araddr == 6'h0c
               && faults == 0 && startup && count != 0;
    wire push = sample && startup && !bad_rct && !bad_apt && bit_count == 31;
    always @(posedge s_axi_aclk) begin
        if (!s_axi_aresetn) begin
            aw_pending<=0; w_pending<=0; aw_addr<=0; w_data<=0; w_strb<=0;
            s_axi_bvalid<=0; s_axi_bresp<=0; s_axi_rvalid<=0;
            s_axi_rdata<=0; s_axi_rresp<=0; run<=0;
        end else begin
            if (s_axi_awvalid && s_axi_awready) begin aw_pending<=1; aw_addr<=s_axi_awaddr; end
            if (s_axi_wvalid && s_axi_wready) begin w_pending<=1; w_data<=s_axi_wdata; w_strb<=s_axi_wstrb; end
            if (s_axi_bvalid && s_axi_bready) s_axi_bvalid<=0;
            if (do_write) begin
                aw_pending<=0; w_pending<=0; s_axi_bvalid<=1;
                s_axi_bresp <= aw_addr == 6'h04 ? 2'b00 : 2'b10;
                if (aw_addr == 6'h04 && w_strb[0]) run<=w_data[0];
            end
            if (s_axi_rvalid && s_axi_rready) s_axi_rvalid<=0;
            if (s_axi_arvalid && s_axi_arready) begin
                s_axi_rvalid<=1; s_axi_rresp<=0;
                case (s_axi_araddr)
                    6'h00: s_axi_rdata<=32'h54524e31;
                    6'h04: s_axi_rdata<={31'd0,run};
                    6'h08: s_axi_rdata<={8'd0,2'd0,count,11'd0,run,(SIM_MODE != 0),
                                       (faults != 0),(count != 0 && faults == 0),startup};
                    // Empty/fault DATA is zero + OKAY. Firmware polls STATUS
                    // before and after reading. SLVERR here could data-abort the
                    // Cortex-A9 when a health fault races the status/data reads.
                    6'h0c: begin s_axi_rdata<=pop ? fifo[rd_ptr] : 0;
                                 s_axi_rresp<=2'b00; end
                    6'h10: s_axi_rdata<=samples;
                    6'h14: s_axi_rdata<={29'd0,faults};
                    6'h18: s_axi_rdata<=SAMPLE_DIV;
                    default: begin s_axi_rdata<=0; s_axi_rresp<=2'b10; end
                endcase
            end
        end
    end
    always @(posedge s_axi_aclk) begin
        if (!s_axi_aresetn || restart || stop) begin
            divider<=0; samples<=0; faults<=0; startup<=0; startup_count<=0;
            apt_count<=0; apt_matches<=0; apt_reference<=0; seen<=0;
            repetition<=0; last_bit<=0; packed_bits<=0; bit_count<=0;
            rd_ptr<=0; wr_ptr<=0; count<=0;
        end else begin
            if (!run || !source_ready || faults != 0) divider<=0;
            else if (sample) divider<=0;
            else divider<=divider+1;
            if (sample) begin
                samples<=samples+1; last_bit<=raw_bit; seen<=1;
                repetition <= (!seen || raw_bit != last_bit) ? 1 : repetition+1;
                if (apt_count == 0) begin apt_reference<=raw_bit; apt_matches<=1; end
                else if (raw_bit == apt_reference) apt_matches<=apt_matches+1;
                apt_count <= apt_count == 1023 ? 0 : apt_count+1;
                if (bad_rct) faults[0]<=1;
                if (bad_apt) faults[1]<=1;
                if (!startup) begin
                    if (startup_count == 1023 && !bad_rct && !bad_apt) startup<=1;
                    else startup_count<=startup_count+1;
                end else if (!bad_rct && !bad_apt) begin
                    packed_bits<={packed_bits[30:0],raw_bit}; bit_count<=bit_count+1;
                    if (push) begin
                        if (count == 32 && !pop) faults[2]<=1;
                        else begin fifo[wr_ptr]<={packed_bits[30:0],raw_bit}; wr_ptr<=wr_ptr+1; end
                    end
                end
            end
            if (pop) rd_ptr<=rd_ptr+1;
            case ({push && (count != 32 || pop),pop})
                2'b10: count<=count+1;
                2'b01: count<=count-1;
                default: count<=count;
            endcase
        end
    end
endmodule
