`timescale 1ns / 1ps

module key_expansion (
    input  wire         clk,     // ?� th�m xung nh?p
    input  wire         rst_n,   // ?� th�m reset
    input  wire [127:0] key_in,
    input  wire [3:0]   round_idx,
    output reg  [127:0] round_key_out
);
    // M?ng thanh ghi ch?a 44 word
    reg [31:0] w [0:43];
    wire [31:0] rcon [1:10];

    assign rcon[1] = 32'h01000000; assign rcon[2] = 32'h02000000;
    assign rcon[3] = 32'h04000000; assign rcon[4] = 32'h08000000;
    assign rcon[5] = 32'h10000000; assign rcon[6] = 32'h20000000;
    assign rcon[7] = 32'h40000000; assign rcon[8] = 32'h80000000;
    assign rcon[9] = 32'h1b000000; assign rcon[10]= 32'h36000000;

    // C�c bi?n ph?c v? FSM t? ??ng t�nh Key
    reg [127:0] prev_key;
    reg key_loaded;
    reg [3:0]   calc_round;
    reg         state;

    localparam IDLE = 1'b0;
    localparam CALC = 1'b1;

    // L?y word cu?i c�ng c?a v�ng tr??c ?? ??y v�o S-Box
    wire [31:0] temp_w = w[calc_round*4 - 1];

    // CH? C?N 4 S-BOX (D�ng chung cho c? 10 v�ng)
    wire [7:0] s0_out, s1_out, s2_out, s3_out;
    sbox u0(.in_byte(temp_w[23:16]), .out_byte(s0_out)); // D?ch v�ng (RotWord) t�ch h?p t?i ?�y
    sbox u1(.in_byte(temp_w[15:8]),  .out_byte(s1_out));
    sbox u2(.in_byte(temp_w[7:0]),   .out_byte(s2_out));
    sbox u3(.in_byte(temp_w[31:24]), .out_byte(s3_out));

    wire [31:0] sub_word = {s0_out, s1_out, s2_out, s3_out};

    // Logic XOR cho 1 v�ng (Round) duy nh?t
    wire [31:0] w_new_0 = w[calc_round*4 - 4] ^ sub_word ^ rcon[calc_round];
    wire [31:0] w_new_1 = w[calc_round*4 - 3] ^ w_new_0;
    wire [31:0] w_new_2 = w[calc_round*4 - 2] ^ w_new_1;
    wire [31:0] w_new_3 = w[calc_round*4 - 1] ^ w_new_2;

    // FSM: T? ??ng ch?y 10 xung nh?p khi ph�t hi?n c� Key m?i
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state      <= IDLE;
            key_loaded <= 0;
            prev_key   <= 128'hFFFFFFFF_FFFFFFFF_FFFFFFFF_FFFFFFFF; // �p kh�c bi?t l�c boot
            calc_round <= 4'd1;
        end else begin
            if (!key_loaded || key_in != prev_key) begin // So s�nh ph�t hi?n thay ??i Key
                prev_key <= key_in;
                key_loaded <= 1;
                w[0] <= key_in[127:96];
                w[1] <= key_in[95:64];
                w[2] <= key_in[63:32];
                w[3] <= key_in[31:0];
                calc_round <= 4'd1;
                state <= CALC; // B?t ??u t�nh to�n ng?m
            end else if (state == CALC) begin
                w[calc_round*4]     <= w_new_0;
                w[calc_round*4 + 1] <= w_new_1;
                w[calc_round*4 + 2] <= w_new_2;
                w[calc_round*4 + 3] <= w_new_3;

                if (calc_round == 4'd10) begin
                    state <= IDLE; // T�nh xong, ??a v? tr?ng th�i ch?
                end else begin
                    calc_round <= calc_round + 1'b1;
                end
            end
        end
    end

    // Xu?t kh�a v�ng theo y�u c?u c?a FSM AES Gi?i m� (Mux)
    always @(*) begin
        case(round_idx)
            4'd0:  round_key_out = {w[0], w[1], w[2], w[3]};
            4'd1:  round_key_out = {w[4], w[5], w[6], w[7]};
            4'd2:  round_key_out = {w[8], w[9], w[10], w[11]};
            4'd3:  round_key_out = {w[12], w[13], w[14], w[15]};
            4'd4:  round_key_out = {w[16], w[17], w[18], w[19]};
            4'd5:  round_key_out = {w[20], w[21], w[22], w[23]};
            4'd6:  round_key_out = {w[24], w[25], w[26], w[27]};
            4'd7:  round_key_out = {w[28], w[29], w[30], w[31]};
            4'd8:  round_key_out = {w[32], w[33], w[34], w[35]};
            4'd9:  round_key_out = {w[36], w[37], w[38], w[39]};
            4'd10: round_key_out = {w[40], w[41], w[42], w[43]};
            default: round_key_out = 128'd0;
        endcase
    end
endmodule