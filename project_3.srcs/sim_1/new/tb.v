`timescale 1ns / 1ps

module adpcm_aes_tb;

    // --- Khai bao cac tin hieu Testbench ---
    reg clk;
    reg rst_n;
    
    // Tin hieu AXI-Stream nhai vao Encoder (Tx)
    reg  [31:0] tx_tdata;
    reg         tx_tvalid;
    wire        tx_tready;
    
    // Tin hieu: ADPCM ENCODER -> AES ENCRYPTOR
    wire [31:0] mid_tdata;
    wire        mid_tvalid;
    wire        mid_tready;

    // Tin hieu: AES ENCRYPTOR -> AES DECRYPTOR (Ciphertext - Log ra file)
    wire [31:0] cipher_tdata;
    wire        cipher_tvalid;
    wire        cipher_tready;

    // Tin hieu: AES DECRYPTOR -> ADPCM DECODER
    wire [3:0]  aes_de_tdata;
    wire        aes_de_tvalid;
    wire        aes_de_tready;
    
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
    reg [31:0] ram_input [0:1248543]; 
    integer file_out;
    integer file_cipher;
    integer i;

    // --- Tao xung nhap Clock (50MHz) ---
    initial clk = 0;
    always #10 clk = ~clk;

    // =========================================================
    // INSTANTIATE DUT TOP (Khoi thuc thi vat ly)
    // =========================================================
    dut_top uut (
        .clk                 (clk),
        .rst_n               (rst_n),
        
        .tx_tdata            (tx_tdata),
        .tx_tvalid           (tx_tvalid),
        .tx_tready           (tx_tready),
        
        .decoder_tdata       (aes_de_tdata_32),
        .decoder_tvalid      (aes_de_tvalid),
        .decoder_tready      (aes_de_tready),
        
        .rx_tdata            (rx_tdata),
        .rx_tvalid           (rx_tvalid),
        .rx_tlast            (rx_tlast),
        .rx_tready           (rx_tready),
        
        // Monitors
        .mon_mid_tdata       (mid_tdata),
        .mon_mid_tvalid      (mid_tvalid),
        .mon_mid_tready      (mid_tready),
        
        .mon_cipher_tdata    (cipher_tdata),
        .mon_cipher_tvalid   (cipher_tvalid),
        .mon_cipher_tready   (cipher_tready),
        
        .mon_aes_de_tdata    (aes_de_tdata),
        .mon_aes_de_tvalid   (aes_de_tvalid),
        .mon_aes_de_tready   (aes_de_tready)
    );

    // =========================================================
    // KICH BAN BOM VA DOC DU LIEU
    // =========================================================
    reg [3:0] ref_fifo     [0:1248543]; 
    reg [3:0] ref_fifo_out [0:1248543];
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
        for (i = 0; i < 1248544; i = i + 1) begin
            tx_tdata  = ram_input[i];
            tx_tvalid = 1;
            wait (tx_tready == 1'b1);
            @(posedge clk);
            #1; 
        end
        tx_tvalid = 0;

        // Doi AES xu ly xong toan bo pipeline
        #100000; 

        // Da noi thang AES vao ADPCM Decoder, khong can nhai bang tay nua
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
    // GHI LOG DU LIEU RA FILE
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
    // THEO DOI & LUU TRU AES_DE OUTPUT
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
