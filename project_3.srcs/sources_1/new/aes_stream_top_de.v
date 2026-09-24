`timescale 1ns / 1ps

module aes_decrypt_stream_wrapper # (
    parameter INPUT_DMA_WIDTH  = 32,
    parameter OUTPUT_AUDIO_WIDTH = 4,
    parameter WORDS_PER_BLOCK    = 4,   // 128 / 32
    parameter SAMPLES_PER_BLOCK  = 32   // 128 / 4
)(
    // --- Xung nh?p & Reset ---
    input  wire aclk,
    input  wire aresetn,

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

    // --- 2. AXI4-Stream Slave (Nh?n 32-bit Ciphertext t? DMA) ---
    input  wire [INPUT_DMA_WIDTH-1:0] s_axis_tdata,
    input  wire                       s_axis_tvalid,
    output wire                       s_axis_tready,

    // --- 3. AXI4-Stream Master (Xu?t 4-bit sau gi?i m� ra ADPCM Deco) ---
    output wire [31:0] m_axis_tdata,
    output wire                          m_axis_tvalid,
    input  wire                          m_axis_tready,
    output wire                          m_axis_tlast
);

    // =========================================================================
    // PH?N 1: LOGIC AXI-LITE - N?P KEY DECRYPT 128-BIT (CHU?N AXI)
    // =========================================================================
    reg [31:0] slv_reg0, slv_reg1, slv_reg2, slv_reg3;
    wire [127:0] current_aes_key = {slv_reg3, slv_reg2, slv_reg1, slv_reg0};

    reg axi_awready;
    reg axi_wready;
    reg axi_bvalid;

    assign s_axi_lite_awready = axi_awready;
    assign s_axi_lite_wready  = axi_wready;
    assign s_axi_lite_bvalid  = axi_bvalid;
    assign s_axi_lite_bresp   = 2'b00; // OKAY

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
    // PH?N 2: FSM ?I?U PH?I GI?I M� & LOGIC DATA PATH (T? code c? c?a b?n)
    // =========================================================================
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

    // --- LOGIC GOM D? LI?U V�O (PACKETIZER) ---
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
    
    assign s_axis_tready = (current_state == STATE_PACK_IN);

    // --- INSTANTIATE L�I AES DECRYPT C?A B?N ---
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

    // --- LOGIC T�CH D? LI?U RA (DEPACKETIZER 4-BIT) ---
    always @(posedge aclk) begin
        if (!aresetn) sample_counter <= 0;
        else if (current_state == STATE_UNPACK_OUT && m_axis_tvalid && m_axis_tready) begin
            if (sample_counter == SAMPLES_PER_BLOCK-1) sample_counter <= 0;
            else sample_counter <= sample_counter + 1;
        end
    end

    assign m_axis_tvalid = (current_state == STATE_UNPACK_OUT);
    assign m_axis_tlast  = (current_state == STATE_UNPACK_OUT && sample_counter == SAMPLES_PER_BLOCK-1);
    
   wire [3:0] extracted_4bit = buffer_plaintext[(127 - sample_counter * 4) -: 4];
    assign m_axis_tdata = {{28{extracted_4bit[3]}}, extracted_4bit};

endmodule
