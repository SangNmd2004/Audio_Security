`timescale 1ns / 1ps

module adpcm_aes_tb;

    // --- Khai bao cac tin hieu Testbench ---
    reg clk;
    reg rst_n;
    
    // Key AES 128-bit (cung cap truc tiep cho ca hai module)
    localparam [127:0] AES_KEY = 128'h2b7e151628aed2a6abf7158809cf4f3c;
    
    // Tin hieu AXI-Stream nhai vao Encoder (Tx)
    reg  [31:0] tx_tdata;
    reg         tx_tvalid;
    wire        tx_tready;
    
    // Tin hieu: ADPCM ENCODER -> AES ENCRYPTOR
    wire [31:0] mid_tdata;
    wire        mid_tvalid;
    wire        mid_tlast;
    wire        mid_tready;

    // Tin hieu: AES ENCRYPTOR -> AES DECRYPTOR (Ciphertext - Log ra file)
    wire [31:0] cipher_tdata;
    wire        cipher_tvalid;
    wire        cipher_tlast;
    wire        cipher_tready;

    // Tin hieu: AES DECRYPTOR -> ADPCM DECODER
    wire [3:0]  aes_de_tdata;
    wire        aes_de_tvalid;
    wire        aes_de_tlast;
    wire        aes_de_tready;
    
    // GAN CHAT TREADY = 1 de TESTBENCH HUT CAN DU LIEU TU AES
    assign aes_de_tready = 1'b1;
    
    // Dem mang 4-bit thanh 32-bit cho Decoder (do Testbench tu nhai sau)
    reg [31:0] decoder_tdata;
    reg        decoder_tvalid;
    wire       decoder_tready;

    // Tin hieu: AXI-Stream xuat ra tu Decoder (Rx)
    wire [31:0] rx_tdata;
    wire        rx_tvalid;
    wire        rx_tlast;
    reg         rx_tready;

    // Mang bo nho ao de chua file Hex dau vao
    reg [31:0] ram_input [0:999999]; 
    integer file_out;
    integer file_cipher;
    integer i;

    // --- Tao xung nhap Clock (50MHz) ---
    initial clk = 0;
    always #10 clk = ~clk;

    // =========================================================
    // 1. GOI MODULE ADPCM ENCODER
    // =========================================================
    ADPCMEnco_ip my_encoder (
        .IPCORE_CLK                  (clk),
        .IPCORE_RESETN               (rst_n),
        .AXI4_Stream_Slave_TDATA     (tx_tdata),
        .AXI4_Stream_Slave_TVALID    (tx_tvalid),
        .AXI4_Stream_Slave_TREADY    (tx_tready),
        .AXI4_Stream_Master_TDATA    (mid_tdata),
        .AXI4_Stream_Master_TVALID   (mid_tvalid),
        .AXI4_Stream_Master_TLAST    (mid_tlast),
        .AXI4_Stream_Master_TREADY   (mid_tready),
        .AXI4_Lite_ACLK              (clk),
        .AXI4_Lite_ARESETN           (rst_n),
        .AXI4_Lite_AWADDR            (16'b0),
        .AXI4_Lite_AWVALID           (1'b0),
        .AXI4_Lite_WDATA             (32'b0),
        .AXI4_Lite_WSTRB             (4'b0),
        .AXI4_Lite_WVALID            (1'b0),
        .AXI4_Lite_BREADY            (),
        .AXI4_Lite_ARADDR            (16'b0),
        .AXI4_Lite_ARVALID           (1'b0),
        .AXI4_Lite_RREADY            ()
    );

    // =========================================================
    // 2. GOI MODULE AES ENCRYPTOR (EN)
    // Module dung 'current_aes_key [127:0]', KHONG co AXI-Lite
    // =========================================================
    aes_ip_stream_wrapper #(
        .INPUT_AUDIO_WIDTH(4),
        .SAMPLES_PER_BLOCK(32),
        .DMA_DATA_WIDTH(32),
        .WORDS_PER_BLOCK(4)
    ) my_aes_en (
        .aclk              (clk),
        .aresetn           (rst_n),
        .current_aes_key   (AES_KEY),
        .s_axis_tdata      (mid_tdata),
        .s_axis_tvalid     (mid_tvalid),
        .s_axis_tready     (mid_tready),
        .m_axis_tdata      (cipher_tdata),
        .m_axis_tvalid     (cipher_tvalid),
        .m_axis_tready     (cipher_tready),
        .m_axis_tlast      (cipher_tlast)
    );

    // =========================================================
    // 3. GOI MODULE AES DECRYPTOR (DE)
    // Module dung 'current_aes_key [127:0]', KHONG co AXI-Lite
    // =========================================================
    aes_decrypt_stream_wrapper #(
        .INPUT_DMA_WIDTH(32),
        .OUTPUT_AUDIO_WIDTH(4),
        .WORDS_PER_BLOCK(4),
        .SAMPLES_PER_BLOCK(32)
    ) my_aes_de (
        .aclk              (clk),
        .aresetn           (rst_n),
        .current_aes_key   (AES_KEY),
        .s_axis_tdata      (cipher_tdata),
        .s_axis_tvalid     (cipher_tvalid),
        .s_axis_tready     (cipher_tready),
        .m_axis_tdata      (aes_de_tdata),
        .m_axis_tvalid     (aes_de_tvalid),
        .m_axis_tready     (aes_de_tready),
        .m_axis_tlast      (aes_de_tlast)
    );

    // =========================================================
    // 4. GOI MODULE ADPCM DECODER
    // =========================================================
    ADPCMDeco_ip my_decoder (
        .IPCORE_CLK                  (clk),
        .IPCORE_RESETN               (rst_n),
        .AXI4_Stream_Slave_TDATA     (decoder_tdata),
        .AXI4_Stream_Slave_TVALID    (decoder_tvalid),
        .AXI4_Stream_Slave_TREADY    (decoder_tready),
        .AXI4_Stream_Master_TDATA    (rx_tdata),
        .AXI4_Stream_Master_TVALID   (rx_tvalid),
        .AXI4_Stream_Master_TLAST    (rx_tlast),
        .AXI4_Stream_Master_TREADY   (rx_tready),
        .AXI4_Lite_ACLK              (clk),
        .AXI4_Lite_ARESETN           (rst_n),
        .AXI4_Lite_AWADDR            (16'b0),
        .AXI4_Lite_AWVALID           (1'b0),
        .AXI4_Lite_WDATA             (32'b0),
        .AXI4_Lite_WSTRB             (4'b0),
        .AXI4_Lite_WVALID            (1'b0),
        .AXI4_Lite_BREADY            (),
        .AXI4_Lite_ARADDR            (16'b0),
        .AXI4_Lite_ARVALID           (1'b0),
        .AXI4_Lite_RREADY            ()
    );

    // =========================================================
    // 5. KICH BAN BOM VA DOC DU LIEU
    // =========================================================
    reg [3:0] ref_fifo     [0:262143]; 
    reg [3:0] ref_fifo_out [0:262143];
    integer wr_ptr = 0;
    integer aes_de_total_samples = 0;

    initial begin
        rst_n          = 0;
        tx_tvalid      = 0;
        tx_tdata       = 0;
        decoder_tvalid = 0;
        decoder_tdata  = 0;
        rx_tready      = 1; 
        
        $readmemh("D:/DownloadD/input_hex.txt", ram_input);
        file_out    = $fopen("D:/DownloadD/output_hex.txt", "w"); 
        file_cipher = $fopen("D:/DownloadD/cipher_hex.txt", "w"); 
        
        #100;
        rst_n = 1;
        #20;

        // Bom toan bo mau vao Encoder
        for (i = 0; i < 262094; i = i + 1) begin
            tx_tdata  = ram_input[i];
            tx_tvalid = 1;
            wait (tx_tready == 1'b1);
            @(posedge clk);
            #1; 
        end
        tx_tvalid = 0;

        // Doi AES xu ly xong toan bo pipeline
        #100000; 

        // Nhai mat ma da giai ma vao ADPCM Decoder mot cach lien mach
        $display(">> KICH HOAT NHAI MAT MA VAO DECODER...");
        for (i = 0; i < aes_de_total_samples; i = i + 1) begin
            decoder_tdata  = {{28{ref_fifo_out[i][3]}}, ref_fifo_out[i]};
            decoder_tvalid = 1;
            wait (decoder_tready == 1'b1);
            @(posedge clk);
            #1;
        end
        decoder_tvalid = 0;
        #1000;
        
        $fclose(file_out);
        $fclose(file_cipher);

        $display("=================================================");
        $display("KET THUC MO PHONG AN TOAN TUYET DOI.");
        $display("=================================================");
        $finish;
    end

    // =========================================================
    // 6. GHI LOG DU LIEU RA FILE
    // =========================================================
    always @(posedge clk) begin
        if (rst_n && rx_tvalid && rx_tready)
            $fdisplay(file_out, "%08X", rx_tdata);
    end

    always @(posedge clk) begin
        if (rst_n && cipher_tvalid && cipher_tready)
            $fdisplay(file_cipher, "%08X", cipher_tdata);
    end

    // =========================================================
    // 7. THEO DOI & LUU TRU AES_DE OUTPUT
    // =========================================================
    always @(posedge clk) begin
        if (rst_n && mid_tvalid && mid_tready) begin
            ref_fifo[wr_ptr] <= mid_tdata[3:0]; 
            wr_ptr           <= wr_ptr + 1;
        end
    end

    always @(posedge clk) begin
        if (rst_n && aes_de_tvalid && aes_de_tready) begin
            ref_fifo_out[aes_de_total_samples] <= aes_de_tdata;
            aes_de_total_samples               <= aes_de_total_samples + 1;
        end
    end

endmodule
