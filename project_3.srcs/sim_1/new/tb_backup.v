`timescale 1ns / 1ps

module adpcm_aes_tb;

    // --- Khai báo các tín hi?u Testbench ---
    reg clk;
    reg rst_n;
    
    // Tín hi?u AXI-Stream nh?i vào Encoder (Tx)
    reg  [31:0] tx_tdata;
    reg         tx_tvalid;
    wire        tx_tready;
    
    // Tín hi?u: ADPCM ENCODER -> AES ENCRYPTOR
    wire [31:0] mid_tdata;
    wire        mid_tvalid;
    wire        mid_tlast;
    wire        mid_tready;

    // Tín hi?u: AES ENCRYPTOR -> AES DECRYPTOR (Ciphertext - Log ra file)
    wire [31:0] cipher_tdata;
    wire        cipher_tvalid;
    wire        cipher_tlast;
    wire        cipher_tready;

    // Tín hi?u: AES DECRYPTOR -> ADPCM DECODER
    wire [3:0]  aes_de_tdata;
    wire        aes_de_tvalid;
    wire        aes_de_tlast;
    wire        aes_de_tready;
    
    // G?N CH?T TREADY = 1 ?? TESTBENCH HÚT C?N D? LI?U T? AES (TRÁNH NGH?N PIPELINE T? ??U ??N CU?I)
    assign aes_de_tready = 1'b1;
    
    // ??m m?ng 4-bit thành 32-bit cho Decoder (do Testbench t? nh?i sau)
    reg [31:0] decoder_tdata;
    reg        decoder_tvalid;
    wire       decoder_tready;

    // Tín hi?u: AXI-Stream xu?t ra t? Decoder (Rx)
    wire [31:0] rx_tdata;
    wire        rx_tvalid;
    wire        rx_tlast;
    reg         rx_tready;

    // M?ng b? nh? ?o ?? ch?a file Hex ??u vào
    reg [31:0] ram_input [0:999999]; 
    integer file_out;
    integer file_cipher;
    integer i;

    // --- T?o xung nh?p Clock (50MHz) ---
    initial clk = 0;
    always #10 clk = ~clk;

    // =========================================================
    // 1. G?I MODULE ADPCM ENCODER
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
    // 2. G?I MODULE AES ENCRYPTOR (EN)
    // =========================================================
    aes_ip_stream_wrapper #(
        .INPUT_AUDIO_WIDTH(4),
        .SAMPLES_PER_BLOCK(32),
        .DMA_DATA_WIDTH(32),
        .WORDS_PER_BLOCK(4)
    ) my_aes_en (
        .aclk(clk),
        .aresetn(rst_n),
        
        .s_axi_lite_wdata(32'd0),
        .s_axi_lite_wstrb(4'd0),
        .s_axi_lite_wvalid(1'b0),
        .s_axi_lite_awaddr(4'd0),
        .s_axi_lite_awready(),
        
        .s_axis_tdata(mid_tdata),
        .s_axis_tvalid(mid_tvalid),
        .s_axis_tready(mid_tready),
        
        .m_axis_tdata(cipher_tdata),
        .m_axis_tvalid(cipher_tvalid),
        .m_axis_tready(cipher_tready),
        .m_axis_tlast(cipher_tlast)
    );

    // =========================================================
    // 3. G?I MODULE AES DECRYPTOR (DE)
    // =========================================================
    aes_decrypt_stream_wrapper #(
        .INPUT_DMA_WIDTH(32),
        .OUTPUT_AUDIO_WIDTH(4),
        .WORDS_PER_BLOCK(4),
        .SAMPLES_PER_BLOCK(32)
    ) my_aes_de (
        .aclk(clk),
        .aresetn(rst_n),
        
        .s_axi_lite_wdata(32'd0),
        .s_axi_lite_awaddr(4'd0),
        .s_axi_lite_wvalid(1'b0),
        .s_axi_lite_awready(),

        .s_axis_tdata(cipher_tdata),
        .s_axis_tvalid(cipher_tvalid),
        .s_axis_tready(cipher_tready),

        .m_axis_tdata(aes_de_tdata),
        .m_axis_tvalid(aes_de_tvalid),
        .m_axis_tready(aes_de_tready),
        .m_axis_tlast(aes_de_tlast)
    );

    // =========================================================
    // 4. G?I MODULE ADPCM DECODER
    // =========================================================
    ADPCMDeco_ip my_decoder (
        .IPCORE_CLK                  (clk),
        .IPCORE_RESETN               (rst_n),
        
        // AXI4-Stream Slave (Testbench s? t? nh?i m??t mà vào ?ây sau khi có ?? d? li?u)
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
    // 5. K?CH B?N B?M VÀ ??C D? LI?U
    // =========================================================
    reg [3:0] ref_fifo [0:262143]; 
    integer wr_ptr = 0;
    
    // L?u l??ng AES_DE ??u ra
    reg [3:0] ref_fifo_out [0:262143];
    integer aes_de_total_samples = 0; // Theo dõi t?ng m?u d?n ???c

    initial begin
        rst_n = 0;
        tx_tvalid = 0;
        tx_tdata = 0;
        decoder_tvalid = 0;
        decoder_tdata = 0;
        rx_tready = 1; 
        
        // M? file
        $readmemh("D:/DownloadD/input_hex.txt", ram_input);
        file_out = $fopen("D:/DownloadD/output_hex.txt", "w"); 
        file_cipher = $fopen("D:/DownloadD/cipher_hex.txt", "w"); 
        
        // Kh?i ??ng
        #100;
        rst_n = 1;
        #20;

        // B?m Toàn b? m?u
        for (i = 0; i < 262094; i = i + 1) begin
            tx_tdata = ram_input[i];
            tx_tvalid = 1;
            
            wait (tx_tready == 1'b1);
            @(posedge clk);
            #1; 
        end

        tx_tvalid = 0;
        // ??i 100000 chu k? ?? AES x? lý Pipeline và x? h?t ph?n mã hóa cu?i cùng
        #100000; 

        // B?M TOÀN B? M?U AES DECRYPTED VÀO ADPCM DECODER M?T CÁCH LI?N M?CH, KHÔNG NG?T QUÃNG
        // ?i?u này giúp tránh l?i k?t tr?ng thái (State Hang) c?a kh?i ADPCMDeco khi TVALID b? ng?t nh?p do ?? tr? AES
        $display(">> KÍCH HO?T NH?I M??T MÀ VÀO DECODER...");
        for (i = 0; i < aes_de_total_samples; i = i + 1) begin
            // Sign-extension l?i 4-bit thành 32-bit nh? c?
            decoder_tdata = {{28{ref_fifo_out[i][3]}}, ref_fifo_out[i]};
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
        $display("K?T THÚC MÔ PH?NG AN TOÀN TUY?T ??I.");
        $display("=================================================");
        $finish;
    end

    // =========================================================
    // 6. GHI LOG D? LI?U
    // =========================================================
    always @(posedge clk) begin
        if (rst_n && rx_tvalid && rx_tready) begin
            $fdisplay(file_out, "%08X", rx_tdata);
        end
    end

    always @(posedge clk) begin
        // Ghi l?i Ciphertext 
        if (rst_n && cipher_tvalid && cipher_tready) begin
            $fdisplay(file_cipher, "%08X", cipher_tdata);
        end
    end

    // =========================================================
    // 7. KH?I THEO DÕI & L?U TR? TÁCH R?I AES_DE
    // =========================================================
    // ?i?p viên 1: ??ng ? c?ng vào c?a AES_EN
    always @(posedge clk) begin
        if (rst_n && mid_tvalid && mid_tready) begin
            ref_fifo[wr_ptr] <= mid_tdata[3:0]; 
            wr_ptr <= wr_ptr + 1;
        end
    end

    // ?i?p viên 2: N?m vùng ??u ra AES_DE ?? d?n vào m?ng ch? không ??y sang Decoder
    always @(posedge clk) begin
        if (rst_n && aes_de_tvalid && aes_de_tready) begin
            ref_fifo_out[aes_de_total_samples] <= aes_de_tdata;
            aes_de_total_samples <= aes_de_total_samples + 1;
        end
    end

endmodule

