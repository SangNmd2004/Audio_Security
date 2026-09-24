`timescale 1ns / 1ps

module aes_decrypt_top (
    input  wire         clk,
    input  wire         rst_n,
    input  wire         start,
    input  wire [127:0] ciphertext,
    input  wire [127:0] key,
    output reg  [127:0] plaintext,
    output reg          done
);
    // ??nh ngh?a các tr?ng thái c?a FSM
    localparam IDLE  = 2'b00;
    localparam ROUND = 2'b01;
    localparam FINAL = 2'b10;
    localparam DONE  = 2'b11;

    reg [1:0]  state;
    reg [3:0]  round_idx;
    reg [127:0] current_state_reg;

    // Các tín hi?u k?t n?i n?i b? gi?a các t?ng Datapath
    wire [127:0] inv_sub_out, inv_shift_out, inv_mix_out, add_out;
    wire [127:0] round_key_current;

    // Kh?i t?o module Key Expansion ?? trích xu?t khóa vòng
    key_expansion u_key_exp (
    .clk           (clk),              // THÊM DÒNG NÀY
        .rst_n         (rst_n),
        .key_in        (key),
        .round_idx     (round_idx),
        .round_key_out (round_key_current)
    );

    // --- DATAPATH GI?I MÃ ---
    // Th? t? gi?i mã: InvShiftRows -> InvSubBytes -> AddRoundKey -> InvMixColumns
    
    inv_shiftrows u_inv_shift (
        .state_in  (current_state_reg), 
        .state_out (inv_shift_out)
    );

    inv_subbytes u_inv_sub (
        .state_in  (inv_shift_out), 
        .state_out (inv_sub_out)
    );
    
    // Phép AddRoundKey trong gi?i mã v?n là phép XOR
    addroundkey u_add (
        .state_in  (inv_sub_out), 
        .round_key (round_key_current), 
        .state_out (add_out)
    );
    
    // InvMixColumns th?c hi?n SAU AddRoundKey trong các vòng l?p trung gian
    inv_mixcolumns u_inv_mix (
        .state_in  (add_out), 
        .state_out (inv_mix_out)
    );

    // --- LOGIC ?I?U KHI?N FSM ---
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state             <= IDLE;
            round_idx         <= 4'd10; // B?t ??u t? khóa vòng cu?i cùng
            done              <= 1'b0;
            plaintext         <= 128'd0;
            current_state_reg <= 128'd0;
        end else begin
            case (state)
                IDLE: begin
                    done <= 1'b0;
                    if (start) begin 
                        // B??c kh?i ??u: XOR Ciphertext v?i Round Key 10
                        current_state_reg <= ciphertext ^ round_key_current; 
                        round_idx         <= 4'd9; 
                        state             <= ROUND; 
                    end
                end

                ROUND: begin
                    // C?p nh?t tr?ng thái sau khi ?i qua InvMixColumns
                    current_state_reg <= inv_mix_out;
                    if (round_idx == 4'd1) begin
                        state <= FINAL;
                    end
                    round_idx <= round_idx - 1'b1;
                end

                FINAL: begin
                    // Vòng cu?i cùng (Round 0) không có InvMixColumns
                    plaintext <= add_out; 
                    done      <= 1'b1; 
                    state     <= DONE;
                end

                DONE: begin
                    // Ch? tín hi?u start h? xu?ng ?? quay v? IDLE
                    if (!start) begin 
                        state <= IDLE;
                        
                        // L?I CHÍ M?NG ? ?ÂY LÚC TR??C:
                        // Ph?i reset l?i round_idx v? 10 ?? ch?n b? cho block d? li?u ti?p theo!
                        // N?u không, round_key s? b? sai bét ? l?n gi?i mã sau!
                        round_idx <= 4'd10; 
                    end
                end

                default: state <= IDLE;
            endcase
        end
    end

endmodule