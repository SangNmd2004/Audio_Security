`timescale 1ns / 1ps

module inv_subbytes (
    input  wire [127:0] state_in,
    output wire [127:0] state_out
);
    genvar i;
    generate
        for (i = 0; i < 16; i = i + 1) begin : inv_sb_gen
            inv_sbox u_inv_sbox (
                .in_byte(state_in[i*8+7:i*8]),
                .out_byte(state_out[i*8+7:i*8])
            );
        end
    endgenerate
endmodule
