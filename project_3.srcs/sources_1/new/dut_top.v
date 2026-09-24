`timescale 1ns / 1ps

module dut_top (
    input wire clk,
    input wire rst_n,
    
    // Encoder Input
    input wire [31:0] tx_tdata,
    input wire        tx_tvalid,
    output wire       tx_tready,
    
    // Decoder Input
    input wire [31:0] decoder_tdata,
    input wire        decoder_tvalid,
    output wire       decoder_tready,
    
    // Decoder Output
    output wire [31:0] rx_tdata,
    output wire        rx_tvalid,
    output wire        rx_tlast,
    input wire         rx_tready,
    
    // Monitors
    output wire [31:0] mon_mid_tdata, output wire mon_mid_tvalid, output wire mon_mid_tready,
    output wire [31:0] mon_cipher_tdata, output wire mon_cipher_tvalid, output wire mon_cipher_tready,
    output wire [3:0]  mon_aes_de_tdata, output wire mon_aes_de_tvalid, output wire mon_aes_de_tready
);

    localparam [127:0] AES_KEY = 128'h2b7e151628aed2a6abf7158809cf4f3c;

    // Internal Wires
    wire [31:0] mid_tdata, cipher_tdata;
    wire mid_tvalid, mid_tlast, mid_tready;
    wire cipher_tvalid, cipher_tlast, cipher_tready;
    wire [3:0] aes_de_tdata;
    wire aes_de_tvalid, aes_de_tlast, aes_de_tready;

    assign aes_de_tready = 1'b1;

    // Monitors
    assign mon_mid_tdata = mid_tdata; assign mon_mid_tvalid = mid_tvalid; assign mon_mid_tready = mid_tready;
    assign mon_cipher_tdata = cipher_tdata; assign mon_cipher_tvalid = cipher_tvalid; assign mon_cipher_tready = cipher_tready;
    assign mon_aes_de_tdata = aes_de_tdata; assign mon_aes_de_tvalid = aes_de_tvalid; assign mon_aes_de_tready = aes_de_tready;

    // --- AXI-LITE MASTER GIA LAP (Dung de nap Key AES) ---
    wire [31:0] key_words [0:3];
    assign key_words[0] = AES_KEY[31:0];
    assign key_words[1] = AES_KEY[63:32];
    assign key_words[2] = AES_KEY[95:64];
    assign key_words[3] = AES_KEY[127:96];

    wire en_awready, en_wready, en_bvalid;
    wire de_awready, de_wready, de_bvalid;

    // FSM cho AES ENCRYPTOR
    reg [2:0] en_state = 0;
    reg [2:0] en_idx = 0;
    reg en_awvalid = 0, en_wvalid = 0;
    always @(posedge clk) begin
        if (!rst_n) begin
            en_state <= 0; en_idx <= 0;
            en_awvalid <= 0; en_wvalid <= 0;
        end else begin
            case (en_state)
                0: if (en_idx < 4) begin
                       en_awvalid <= 1; en_wvalid <= 1; en_state <= 1;
                   end
                1: begin
                       if (en_awready) en_awvalid <= 0;
                       if (en_wready) en_wvalid <= 0;
                       if ((!en_awvalid || en_awready) && (!en_wvalid || en_wready)) en_state <= 2;
                   end
                2: if (en_bvalid) begin en_idx <= en_idx + 1; en_state <= 0; end
            endcase
        end
    end

    // FSM cho AES DECRYPTOR
    reg [2:0] de_state = 0;
    reg [2:0] de_idx = 0;
    reg de_awvalid = 0, de_wvalid = 0;
    always @(posedge clk) begin
        if (!rst_n) begin
            de_state <= 0; de_idx <= 0;
            de_awvalid <= 0; de_wvalid <= 0;
        end else begin
            case (de_state)
                0: if (de_idx < 4) begin
                       de_awvalid <= 1; de_wvalid <= 1; de_state <= 1;
                   end
                1: begin
                       if (de_awready) de_awvalid <= 0;
                       if (de_wready) de_wvalid <= 0;
                       if ((!de_awvalid || de_awready) && (!de_wvalid || de_wready)) de_state <= 2;
                   end
                2: if (de_bvalid) begin de_idx <= de_idx + 1; de_state <= 0; end
            endcase
        end
    end

    // 1. ADPCM ENCODER
    ADPCMEnco_ip my_encoder (.IPCORE_CLK(clk), .IPCORE_RESETN(rst_n),
        .AXI4_Stream_Slave_TDATA(tx_tdata), .AXI4_Stream_Slave_TVALID(tx_tvalid), .AXI4_Stream_Slave_TREADY(tx_tready),
        .AXI4_Stream_Master_TDATA(mid_tdata), .AXI4_Stream_Master_TVALID(mid_tvalid), .AXI4_Stream_Master_TLAST(mid_tlast), .AXI4_Stream_Master_TREADY(mid_tready),
        .AXI4_Lite_ACLK(clk), .AXI4_Lite_ARESETN(rst_n), .AXI4_Lite_AWADDR(16'b0), .AXI4_Lite_AWVALID(1'b0), .AXI4_Lite_WDATA(32'b0), .AXI4_Lite_WSTRB(4'b0), .AXI4_Lite_WVALID(1'b0), .AXI4_Lite_BREADY(1'b1), .AXI4_Lite_ARADDR(16'b0), .AXI4_Lite_ARVALID(1'b0), .AXI4_Lite_RREADY(1'b1)
    );

    // 2. AES ENCRYPTOR
    aes_ip_stream_wrapper #(.INPUT_AUDIO_WIDTH(4), .SAMPLES_PER_BLOCK(32), .DMA_DATA_WIDTH(32), .WORDS_PER_BLOCK(4)) my_aes_en (
        .aclk(clk), .aresetn(rst_n),
        
        // AXI-Lite Ports
        .s_axi_lite_wdata(key_words[en_idx]), .s_axi_lite_wstrb(4'hf), .s_axi_lite_wvalid(en_wvalid),
        .s_axi_lite_awaddr(en_idx * 4), .s_axi_lite_awready(en_awready), .s_axi_lite_awvalid(en_awvalid),
        .s_axi_lite_wready(en_wready), .s_axi_lite_bvalid(en_bvalid), .s_axi_lite_bready(1'b1), .s_axi_lite_bresp(),
        
        .s_axis_tdata(mid_tdata), .s_axis_tvalid(mid_tvalid), .s_axis_tready(mid_tready),
        .m_axis_tdata(cipher_tdata), .m_axis_tvalid(cipher_tvalid), .m_axis_tready(cipher_tready), .m_axis_tlast(cipher_tlast)
    );

    // 3. AES DECRYPTOR
    aes_decrypt_stream_wrapper #(.INPUT_DMA_WIDTH(32), .OUTPUT_AUDIO_WIDTH(4), .WORDS_PER_BLOCK(4), .SAMPLES_PER_BLOCK(32)) my_aes_de (
        .aclk(clk), .aresetn(rst_n),
        
        // AXI-Lite Ports
        .s_axi_lite_wdata(key_words[de_idx]), .s_axi_lite_wstrb(4'hf), .s_axi_lite_wvalid(de_wvalid),
        .s_axi_lite_awaddr(de_idx * 4), .s_axi_lite_awready(de_awready), .s_axi_lite_awvalid(de_awvalid),
        .s_axi_lite_wready(de_wready), .s_axi_lite_bvalid(de_bvalid), .s_axi_lite_bready(1'b1), .s_axi_lite_bresp(),
        
        .s_axis_tdata(cipher_tdata), .s_axis_tvalid(cipher_tvalid), .s_axis_tready(cipher_tready),
        .m_axis_tdata(aes_de_tdata), .m_axis_tvalid(aes_de_tvalid), .m_axis_tready(aes_de_tready), .m_axis_tlast(aes_de_tlast)
    );

    // 4. ADPCM DECODER
    ADPCMDeco_ip my_decoder (.IPCORE_CLK(clk), .IPCORE_RESETN(rst_n),
        .AXI4_Stream_Slave_TDATA(decoder_tdata), .AXI4_Stream_Slave_TVALID(decoder_tvalid), .AXI4_Stream_Slave_TREADY(decoder_tready),
        .AXI4_Stream_Master_TDATA(rx_tdata), .AXI4_Stream_Master_TVALID(rx_tvalid), .AXI4_Stream_Master_TLAST(rx_tlast), .AXI4_Stream_Master_TREADY(rx_tready),
        .AXI4_Lite_ACLK(clk), .AXI4_Lite_ARESETN(rst_n), .AXI4_Lite_AWADDR(16'b0), .AXI4_Lite_AWVALID(1'b0), .AXI4_Lite_WDATA(32'b0), .AXI4_Lite_WSTRB(4'b0), .AXI4_Lite_WVALID(1'b0), .AXI4_Lite_BREADY(1'b1), .AXI4_Lite_ARADDR(16'b0), .AXI4_Lite_ARVALID(1'b0), .AXI4_Lite_RREADY(1'b1)
    );

endmodule
