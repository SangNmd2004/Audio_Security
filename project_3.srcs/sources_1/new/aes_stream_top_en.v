`timescale 1ns / 1ps

module aes_ip_stream_wrapper # (
    // Tham s? cho lu?ng âm thanh ??u vào (ví d? ADPCM 4-bit)
    parameter INPUT_AUDIO_WIDTH = 4,
    parameter SAMPLES_PER_BLOCK = 32, // = 128 / 4
    
    // Tham s? cho bus d? li?u ??u ra (b?n mã AES xu?t ra 32-bit)
    parameter DMA_DATA_WIDTH  = 32,
    parameter WORDS_PER_BLOCK = 4    // = 128 / 32
)(
    // --- Xung nh?p và Reset chung ---
    input wire aclk,
    input wire aresetn, // Reset tích c?c th?p

    // --- 1. Giao di?n AXI-Lite Slave (?? ARM n?p Key 128-bit) ---
    input wire [31:0]  s_axi_lite_wdata,
    input wire [3:0]   s_axi_lite_wstrb,
    input wire         s_axi_lite_wvalid,
    input wire [3:0]   s_axi_lite_awaddr,
    output wire        s_axi_lite_awready,
    input  wire        s_axi_lite_awvalid,
    output wire        s_axi_lite_wready,
    output wire        s_axi_lite_bvalid,
    input  wire        s_axi_lite_bready,
    output wire [1:0]  s_axi_lite_bresp,

    // --- 2. Giao di?n AXI4-Stream Slave (Nh?n âm thanh t? ADPCM Enco) ---
    // ?ã s?a thành 8-bit ?? kh?p bus và tuân th? Byte-aligned
    input wire [DMA_DATA_WIDTH-1:0] s_axis_tdata, 
    input wire         s_axis_tvalid,
    output wire        s_axis_tready,

    // --- 3. Giao di?n AXI4-Stream Master (Xu?t b?n mã ra kh?i Decrypt) ---
    // ??m b?o xu?t 32-bit
    output wire [DMA_DATA_WIDTH-1:0] m_axis_tdata,
    output wire                      m_axis_tvalid,
    input wire                       m_axis_tready,
    output wire                      m_axis_tlast // Báo gói cu?i c?a kh?i 128bit
);

    // =========================================================================
    // PH?N 1: LOGIC AXI-LITE - N?P KEY ENCRYPT 128-BIT (CHU?N AXI)
    // =========================================================================
    reg [31:0] slv_reg0, slv_reg1, slv_reg2, slv_reg3;
    wire [127:0] current_aes_key = {slv_reg3, slv_reg2, slv_reg1, slv_reg0};

    // Tín hi?u n?i b? cho Handshake
    reg axi_awready;
    reg axi_wready;
    reg axi_bvalid;

    assign s_axi_lite_awready = axi_awready;
    assign s_axi_lite_wready  = axi_wready;
    assign s_axi_lite_bvalid  = axi_bvalid;
    assign s_axi_lite_bresp   = 2'b00; // Ph?n h?i OKAY

    // Logic ?i?u khi?n AWREADY và WREADY 
    always @(posedge aclk) begin
        if (!aresetn) begin
            axi_awready <= 1'b0;
            axi_wready  <= 1'b0;
        end else begin
            if (~axi_awready && s_axi_lite_awvalid && s_axi_lite_wvalid && ~axi_bvalid) begin
                axi_awready <= 1'b1;
                axi_wready  <= 1'b1;
            end else begin
                axi_awready <= 1'b0;
                axi_wready  <= 1'b0;
            end
        end
    end

    // Logic Ghi d? li?u vào thanh ghi (N?p Key)
    wire slv_reg_wren = axi_wready && s_axi_lite_wvalid && axi_awready && s_axi_lite_awvalid;

    always @(posedge aclk) begin
        if (!aresetn) begin
            slv_reg0 <= 0; slv_reg1 <= 0; slv_reg2 <= 0; slv_reg3 <= 0;
        end else if (slv_reg_wren) begin
            case (s_axi_lite_awaddr[3:2])
                2'b00: slv_reg0 <= s_axi_lite_wdata;
                2'b01: slv_reg1 <= s_axi_lite_wdata;
                2'b10: slv_reg2 <= s_axi_lite_wdata;
                2'b11: slv_reg3 <= s_axi_lite_wdata;
            endcase
        end
    end

    // Logic ph?n h?i tr?ng thái ghi (BVALID)
    always @(posedge aclk) begin
        if (!aresetn) begin
            axi_bvalid <= 1'b0;
        end else begin
            if (axi_awready && s_axi_lite_awvalid && ~axi_bvalid && axi_wready && s_axi_lite_wvalid) begin
                axi_bvalid <= 1'b1;
            end 
            else if (s_axi_lite_bready && axi_bvalid) begin
                axi_bvalid <= 1'b0;
            end
        end
    end

    // =========================================================================
    // PH?N 2: STATE MACHINE (FSM) ?I?U PH?I LU?NG D? LI?U
    // =========================================================================
    localparam STATE_IDLE       = 3'b000;
    localparam STATE_PACK_IN    = 3'b001; 
    localparam STATE_AES_RUN    = 3'b010; 
    localparam STATE_UNPACK_OUT = 3'b011; 

    reg [2:0] current_state, next_state;

    reg [127:0] buffer_plaintext;  
    reg [127:0] buffer_ciphertext; 
    reg [7:0]   sample_counter;    
    reg [2:0]   word_counter;      

    reg         aes_core_start;
    wire        aes_core_done;
    wire [127:0] aes_core_ciphertext_out;

    always @(posedge aclk or negedge aresetn) begin
        if (!aresetn) begin
            current_state <= STATE_IDLE;
        end else begin
            current_state <= next_state;
        end
    end

    always @(*) begin
        next_state = current_state;
        case (current_state)
            STATE_IDLE: begin
                if (s_axis_tvalid) 
                    next_state = STATE_PACK_IN;
            end
            STATE_PACK_IN: begin 
                if (sample_counter == SAMPLES_PER_BLOCK-1 && s_axis_tvalid && s_axis_tready)
                    next_state = STATE_AES_RUN;
            end
            STATE_AES_RUN: begin
                if (aes_core_done)
                    next_state = STATE_UNPACK_OUT;
            end
            STATE_UNPACK_OUT: begin 
                if (word_counter == WORDS_PER_BLOCK-1 && m_axis_tvalid && m_axis_tready)
                    next_state = STATE_IDLE;
            end
        endcase
    end

    // =========================================================================
    // PH?N 3: LOGIC GOM D? LI?U ??U VÀO (PACKETIZER)
    // =========================================================================
    always @(posedge aclk) begin
        if (!aresetn) begin
            sample_counter <= 0;
            buffer_plaintext <= 0;
            aes_core_start <= 0;
        end else begin
            case (current_state)
                STATE_PACK_IN: begin
                    if (s_axis_tvalid && s_axis_tready) begin
                        // Ch? trích xu?t 4-bit th?t (LSB) t? bus 8-bit ?? ??a vào m?ng mã hóa
                        buffer_plaintext <= {buffer_plaintext[127-INPUT_AUDIO_WIDTH:0], s_axis_tdata[INPUT_AUDIO_WIDTH-1:0]};
                        
                        if (sample_counter == SAMPLES_PER_BLOCK-1) begin
                            sample_counter <= 0;
                            aes_core_start <= 1'b1; 
                        end else begin
                            sample_counter <= sample_counter + 1;
                        end
                    end
                end
                STATE_AES_RUN: begin
                    aes_core_start <= 1'b0; 
                end
            endcase
        end
    end

    assign s_axis_tready = (current_state == STATE_PACK_IN);

    // =========================================================================
    // PH?N 4: KH?I T?O LÕI AES ENCRYPT (INSTANTIATION)
    // =========================================================================
    aes_top u_aes_core_legcay (
        .clk        (aclk),             
        .rst_n      (aresetn),          
        .start      (aes_core_start),   
        .plaintext  (buffer_plaintext), 
        .key        (current_aes_key),  
        .ciphertext (aes_core_ciphertext_out), 
        .done       (aes_core_done)    
    );
    
    always @(posedge aclk) begin
        if (current_state == STATE_AES_RUN && aes_core_done)
            buffer_ciphertext <= aes_core_ciphertext_out;
    end

    // =========================================================================
    // PH?N 5: LOGIC TÁCH D? LI?U ??U RA (DEPACKETIZER)
    // =========================================================================
    always @(posedge aclk) begin
        if (!aresetn) begin
            word_counter <= 0;
        end else if (current_state == STATE_UNPACK_OUT && m_axis_tvalid && m_axis_tready) begin
            if (word_counter == WORDS_PER_BLOCK-1)
                word_counter <= 0;
            else
                word_counter <= word_counter + 1;
        end
    end

    assign m_axis_tvalid = (current_state == STATE_UNPACK_OUT);
    assign m_axis_tlast  = (current_state == STATE_UNPACK_OUT && word_counter == WORDS_PER_BLOCK-1);

    // Tách m?ng 128-bit thành các t? 32-bit ?? xu?t ra DMA/Decrypt
    assign m_axis_tdata  = (word_counter == 2'b00) ? buffer_ciphertext[127:96] : 
                           (word_counter == 2'b01) ? buffer_ciphertext[95:64]  :
                           (word_counter == 2'b10) ? buffer_ciphertext[63:32]  :
                                                     buffer_ciphertext[31:0];   

endmodule