`timescale 1ns / 1ps

module aes_decrypt_stream_wrapper # (
    parameter INPUT_DMA_WIDTH   = 32,
    parameter OUTPUT_AUDIO_WIDTH = 4,
    parameter WORDS_PER_BLOCK    = 4,   // 128 / 32
    parameter SAMPLES_PER_BLOCK  = 32   // 128 / 4
)(
    // --- Xung nh?p & Reset ---
    input  wire aclk,
    input  wire aresetn,

    // --- 1. Nh?n Key Tr?c ti?p ---
    input  wire [127:0] current_aes_key,

    // --- 2. AXI4-Stream Slave (Nh?n 32-bit Ciphertext) ---
    input  wire [INPUT_DMA_WIDTH-1:0] s_axis_tdata,
    input  wire                       s_axis_tvalid,
    output wire                       s_axis_tready,

    // --- 3. AXI4-Stream Master (Xu?t 4-bit sau gi?i mã) ---
    output wire [OUTPUT_AUDIO_WIDTH-1:0] m_axis_tdata,
    output wire                          m_axis_tvalid,
    input  wire                          m_axis_tready,
    output wire                          m_axis_tlast,
    // Thêm các port này vào module aes_en c?a b?n
input  wire        s_axi_lite_awvalid,
output wire        s_axi_lite_wready,
output wire        s_axi_lite_bvalid,
input  wire        s_axi_lite_bready,

// Khuy?n ngh? thêm chân này ?? báo tr?ng thái ghi thành công (OKAY)
output wire [1:0]  s_axi_lite_bresp
);

    // --- Key ???c c?p t? giao di?n AXI-Lite bên ngoài ---

    // --- FSM ?I?U PH?I GI?I MÃ ---
    localparam STATE_IDLE        = 3'b000;
    localparam STATE_PACK_IN     = 3'b001; 
    localparam STATE_AES_DECRYPT = 3'b010; 
    localparam STATE_UNPACK_OUT  = 3'b011; 

    reg [2:0] current_state, next_state;
    reg [127:0] buffer_ciphertext;
    reg [127:0] buffer_plaintext;
    reg [2:0]   word_counter;   
    reg [5:0]   sample_counter; 

    wire aes_done;
    reg  aes_start;
    wire [127:0] aes_out;

    always @(posedge aclk or negedge aresetn) begin
        if (!aresetn) current_state <= STATE_IDLE;
        else current_state <= next_state;
    end

    always @(*) begin
        next_state = current_state;
        case (current_state)
            STATE_IDLE: 
                if (s_axis_tvalid) next_state = STATE_PACK_IN;
            STATE_PACK_IN: 
                if (word_counter == WORDS_PER_BLOCK-1 && s_axis_tvalid && s_axis_tready)
                    next_state = STATE_AES_DECRYPT;
            STATE_AES_DECRYPT: 
                if (aes_done) next_state = STATE_UNPACK_OUT;
            STATE_UNPACK_OUT: 
                if (sample_counter == SAMPLES_PER_BLOCK-1 && m_axis_tvalid && m_axis_tready)
                    next_state = STATE_IDLE;
        endcase
    end

    // --- LOGIC GOM D? LI?U VÀO (PACKETIZER) ---
    always @(posedge aclk) begin
        if (!aresetn) begin
            word_counter <= 0;
            buffer_ciphertext <= 0;
            aes_start <= 0;
        end else begin
            case (current_state)
                STATE_PACK_IN: begin
                    if (s_axis_tvalid && s_axis_tready) begin
                        buffer_ciphertext <= {buffer_ciphertext[95:0], s_axis_tdata};
                        if (word_counter == WORDS_PER_BLOCK-1) begin
                            word_counter <= 0;
                            aes_start <= 1'b1;
                        end else word_counter <= word_counter + 1;
                    end
                end
                STATE_AES_DECRYPT: aes_start <= 1'b0;
            endcase
        end
    end
    
    // KI?N TRÚC AXI CHU?N: Ch? ???c kéo c? TREADY khi ?ang chính th?c thu n?p d? li?u ? STATE_PACK_IN
    // Tránh vi?c Data ch?y qua r?i nh?ng ch?a k?p n?p vào buffer_ciphertext
    assign s_axis_tready = (current_state == STATE_PACK_IN);

    // --- INSTANTIATE LÕI AES DECRYPT ---
    aes_decrypt_top u_aes_decrypt (
        .clk        (aclk),
        .rst_n      (aresetn),
        .start      (aes_start),
        .ciphertext (buffer_ciphertext),
        .key        (current_aes_key),
        .plaintext  (aes_out),
        .done       (aes_done)
    );

    always @(posedge aclk) begin
        if (current_state == STATE_AES_DECRYPT && aes_done)
            buffer_plaintext <= aes_out;
    end

    // --- LOGIC TÁCH D? LI?U RA (DEPACKETIZER 4-BIT) ---
    always @(posedge aclk) begin
        if (!aresetn) sample_counter <= 0;
        else if (current_state == STATE_UNPACK_OUT && m_axis_tvalid && m_axis_tready) begin
            if (sample_counter == SAMPLES_PER_BLOCK-1) sample_counter <= 0;
            else sample_counter <= sample_counter + 1;
        end
    end

    assign m_axis_tvalid = (current_state == STATE_UNPACK_OUT);
    assign m_axis_tlast  = (current_state == STATE_UNPACK_OUT && sample_counter == SAMPLES_PER_BLOCK-1);
    
    assign m_axis_tdata = buffer_plaintext[(127 - sample_counter * 4) -: 4];
    // Logic b?t tay AXI-Lite c? b?n nh?t (ch? dùng ?? test nhanh)
// Th?c t? nên dùng State Machine n?u vi?c ghi AES key m?t nhi?u clock

assign s_axi_lite_wready = 1'b1;  // AES luôn s?n sàng nh?n d? li?u
assign s_axi_lite_bvalid = 1'b1;  // Luôn báo cáo ?ã x? lý xong (ph?n h?i)
assign s_axi_lite_bresp  = 2'b00; // 2'b00 có ngh?a là "OKAY" (Ghi thành công không có l?i)

// L?u ý: Tín hi?u s_axi_lite_awready c?a b?n ? code c? c?ng nên ???c assign = 1'b1 
// n?u b?n cho phép nh?n ??a ch? m?i lúc.

endmodule