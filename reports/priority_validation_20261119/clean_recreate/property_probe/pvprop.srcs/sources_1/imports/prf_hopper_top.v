`timescale 1ns / 1ps

module prf_hopper_top #(
    parameter integer C_S_AXI_DATA_WIDTH = 32,
    parameter integer C_S_AXI_ADDR_WIDTH = 6
)(
    // --- AXI4-Lite Clock and Reset ---
    input wire  S_AXI_ACLK,
    input wire  S_AXI_ARESETN,
    
    // --- AXI4-Lite Interface ---
    input wire [C_S_AXI_ADDR_WIDTH-1 : 0] S_AXI_AWADDR,
    input wire [2 : 0] S_AXI_AWPROT,
    input wire  S_AXI_AWVALID,
    output wire  S_AXI_AWREADY,
    input wire [C_S_AXI_DATA_WIDTH-1 : 0] S_AXI_WDATA,
    input wire [(C_S_AXI_DATA_WIDTH/8)-1 : 0] S_AXI_WSTRB,
    input wire  S_AXI_WVALID,
    output wire  S_AXI_WREADY,
    output wire [1 : 0] S_AXI_BRESP,
    output wire  S_AXI_BVALID,
    input wire  S_AXI_BREADY,
    input wire [C_S_AXI_ADDR_WIDTH-1 : 0] S_AXI_ARADDR,
    input wire [2 : 0] S_AXI_ARPROT,
    input wire  S_AXI_ARVALID,
    output wire  S_AXI_ARREADY,
    output wire [C_S_AXI_DATA_WIDTH-1 : 0] S_AXI_RDATA,
    output wire [1 : 0] S_AXI_RRESP,
    output wire  S_AXI_RVALID,
    input wire  S_AXI_RREADY,
    
    // --- Giao tiếp với Lõi AES (PRF TRANSEC) ---
    input wire [5:0] hop_index,
    input wire       hop_valid,
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 hop_src_clk CLK",
       X_INTERFACE_PARAMETER = "XIL_INTERFACENAME hop_src_clk, ASSOCIATED_RESET hop_src_aresetn" *)
    input wire       hop_src_clk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 hop_src_aresetn RST",
       X_INTERFACE_PARAMETER = "XIL_INTERFACENAME hop_src_aresetn, POLARITY ACTIVE_LOW" *)
    input wire       hop_src_aresetn,
    
    // --- Sweep Outputs ra DDS ---
    output reg [31:0] center_bw,
    output reg [31:0] start_bw,
    output reg [31:0] stop_bw,
    output reg [31:0] length_bw,
    output reg        valid
);

    // Dây nối nội bộ với khối CTR (Chứa thanh ghi cấu hình từ C Code)
    wire [0:0]  enable;
    wire [0:0]  start_trig;
    wire [31:0] ctr_center_bw;
    wire [31:0] ctr_length_bw;
    wire [7:0]  ctr_numb_step;
    wire [31:0] ctr_start_bw;
    wire [31:0] ctr_step_fc;
    wire [31:0] ctr_stop_bw;
    wire [31:0] ctr_time_bw;

    // Giữ nguyên khối chứa thanh ghi để code C không cần sửa địa chỉ
    ctr #(
        .C_S_AXI_DATA_WIDTH(C_S_AXI_DATA_WIDTH),
        .C_S_AXI_ADDR_WIDTH(C_S_AXI_ADDR_WIDTH)
    ) ctr_inst (
        .S_AXI_ACLK(S_AXI_ACLK),
        .S_AXI_ARESETN(S_AXI_ARESETN),
        .S_AXI_AWADDR(S_AXI_AWADDR),
        .S_AXI_AWPROT(S_AXI_AWPROT),
        .S_AXI_AWVALID(S_AXI_AWVALID),
        .S_AXI_AWREADY(S_AXI_AWREADY),
        .S_AXI_WDATA(S_AXI_WDATA),
        .S_AXI_WSTRB(S_AXI_WSTRB),
        .S_AXI_WVALID(S_AXI_WVALID),
        .S_AXI_WREADY(S_AXI_WREADY),
        .S_AXI_BRESP(S_AXI_BRESP),
        .S_AXI_BVALID(S_AXI_BVALID),
        .S_AXI_BREADY(S_AXI_BREADY),
        .S_AXI_ARADDR(S_AXI_ARADDR),
        .S_AXI_ARPROT(S_AXI_ARPROT),
        .S_AXI_ARVALID(S_AXI_ARVALID),
        .S_AXI_ARREADY(S_AXI_ARREADY),
        .S_AXI_RDATA(S_AXI_RDATA),
        .S_AXI_RRESP(S_AXI_RRESP),
        .S_AXI_RVALID(S_AXI_RVALID),
        .S_AXI_RREADY(S_AXI_RREADY),
        
        .enable(enable),
        .start_trig(start_trig),
        .center_bw(ctr_center_bw),
        .length_bw(ctr_length_bw),
        .numb_step(ctr_numb_step),
        .start_bw(ctr_start_bw),
        .step_fc(ctr_step_fc),
        .stop_bw(ctr_stop_bw),
        .time_bw(ctr_time_bw)
    );

    // =========================================================================
    // LÕI PRF HOPPING (Thay thế hoàn toàn bộ quét tuyến tính sweep.v)
    // =========================================================================
    
    // --- Mạch đồng bộ (CDC) qua miền xung nhịp ---
    // hop_valid từ miền chậm (20MHz) kéo dài khoảng 10 chu kỳ của miền nhanh (200MHz)
    // Bundled transfer with request/acknowledge: source payload remains stable
    // until the destination has captured it. Min source period is 32 clocks;
    // this handshake completes within that interval at 20 -> 200 MHz.
    reg [5:0] hop_payload_src;
    reg hop_send, hop_transfer_busy;
    wire hop_ack_src;
    wire [5:0] hop_index_dest;
    wire hop_valid_edge;
    always @(posedge hop_src_clk) begin
        if (!hop_src_aresetn) begin
            hop_payload_src<=0; hop_send<=0; hop_transfer_busy<=0;
        end else begin
            if (!hop_transfer_busy && hop_valid) begin
                hop_payload_src<=hop_index; hop_send<=1; hop_transfer_busy<=1;
            end else if (hop_send && hop_ack_src) hop_send<=0;
            else if (hop_transfer_busy && !hop_send && !hop_ack_src) hop_transfer_busy<=0;
        end
    end
    xpm_cdc_handshake #(
        .DEST_EXT_HSK(0), .DEST_SYNC_FF(4), .SRC_SYNC_FF(4),
        .INIT_SYNC_FF(1), .SIM_ASSERT_CHK(1), .WIDTH(6)
    ) u_hop_cdc (
        .src_clk(hop_src_clk), .src_in(hop_payload_src), .src_send(hop_send),
        .src_rcv(hop_ack_src), .dest_clk(S_AXI_ACLK), .dest_out(hop_index_dest),
        .dest_req(hop_valid_edge), .dest_ack(1'b0)
    );

        reg [5:0]  hop_index_pipe0;
    reg [15:0] step_fc_lo_pipe0;
    reg [15:0] step_fc_hi_pipe0;
    reg [31:0] ctr_start_bw_pipe0;
    reg        valid_pipe0;

    // Stage 1: Partial Products
    reg [31:0] mult_lo_pipe1;
    reg [31:0] mult_hi_pipe1;
    reg [31:0] start_bw_pipe1;
    reg        valid_pipe1;

    // Stage 2: Combine Partial Products
    reg [31:0] mult_full_pipe2;
    reg [31:0] start_bw_pipe2;
    reg        valid_pipe2;

    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) begin
            center_bw <= 32'd0;
            start_bw  <= 32'd0;
            stop_bw   <= 32'd0;
            length_bw <= 32'd0;
            valid     <= 1'b0;
            
            hop_index_pipe0    <= 6'd0;
            step_fc_lo_pipe0   <= 16'd0;
            step_fc_hi_pipe0   <= 16'd0;
            ctr_start_bw_pipe0 <= 32'd0;
            valid_pipe0        <= 1'b0;

            mult_lo_pipe1      <= 32'd0;
            mult_hi_pipe1      <= 32'd0;
            start_bw_pipe1     <= 32'd0;
            valid_pipe1        <= 1'b0;

            mult_full_pipe2    <= 32'd0;
            start_bw_pipe2     <= 32'd0;
            valid_pipe2        <= 1'b0;
        end else begin
            if (enable) begin
                // Pipeline Stage 0: Latch Inputs and split 32-bit into 2x 16-bit
                if (hop_valid_edge) begin
                    hop_index_pipe0    <= hop_index_dest;
                    step_fc_lo_pipe0   <= ctr_step_fc[15:0];
                    step_fc_hi_pipe0   <= ctr_step_fc[31:16];
                    ctr_start_bw_pipe0 <= ctr_start_bw;
                    valid_pipe0        <= 1'b1;
                end else begin
                    valid_pipe0        <= 1'b0;
                end

                // Pipeline Stage 1: 16-bit x 6-bit multiplies (Fits perfectly in 1 DSP each, NO CASCADING!)
                if (valid_pipe0) begin
                    mult_lo_pipe1  <= hop_index_pipe0 * step_fc_lo_pipe0;
                    mult_hi_pipe1  <= hop_index_pipe0 * step_fc_hi_pipe0;
                    start_bw_pipe1 <= ctr_start_bw_pipe0;
                    valid_pipe1    <= 1'b1;
                end else begin
                    valid_pipe1    <= 1'b0;
                end

                // Pipeline Stage 2: Combine the partial products
                if (valid_pipe1) begin
                    mult_full_pipe2 <= (mult_hi_pipe1 << 16) + mult_lo_pipe1;
                    start_bw_pipe2  <= start_bw_pipe1;
                    valid_pipe2     <= 1'b1;
                end else begin
                    valid_pipe2     <= 1'b0;
                end

                // Pipeline Stage 3: Add start_bw
                if (valid_pipe2) begin
                    center_bw <= start_bw_pipe2 + mult_full_pipe2;
                    
                    // Forward static config
                    start_bw  <= ctr_start_bw;
                    stop_bw   <= ctr_stop_bw;
                    length_bw <= ctr_length_bw;
                    
                    valid <= 1'b1;
                end else begin
                    valid <= 1'b0;
                end
            end else begin
                valid <= 1'b0;
                valid_pipe0 <= 1'b0;
                valid_pipe1 <= 1'b0;
                valid_pipe2 <= 1'b0;
            end
        end
    end

endmodule






