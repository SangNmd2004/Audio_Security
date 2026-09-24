`timescale 1ns / 1ps

module inv_mixcolumns (
    input  wire [127:0] state_in,
    output wire [127:0] state_out
);
    function [7:0] xtime;
        input [7:0] in;
        xtime = (in[7]) ? ((in << 1) ^ 8'h1b) : (in << 1);
    endfunction

    // C?c h?m nh?n v?i h? s? trong GF(2^8)
    function [7:0] mul_09(input [7:0] x); mul_09 = xtime(xtime(xtime(x))) ^ x; endfunction
    function [7:0] mul_0b(input [7:0] x); mul_0b = xtime(xtime(xtime(x))) ^ xtime(x) ^ x; endfunction
    function [7:0] mul_0d(input [7:0] x); mul_0d = xtime(xtime(xtime(x))) ^ xtime(xtime(x)) ^ x; endfunction
    function [7:0] mul_0e(input [7:0] x); mul_0e = xtime(xtime(xtime(x))) ^ xtime(xtime(x)) ^ xtime(x); endfunction

    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin : inv_mix_col
            wire [7:0] s0 = state_in[127-i*32 -: 8];
            wire [7:0] s1 = state_in[119-i*32 -: 8];
            wire [7:0] s2 = state_in[111-i*32 -: 8];
            wire [7:0] s3 = state_in[103-i*32 -: 8];

            assign state_out[127-i*32 -: 8] = mul_0e(s0) ^ mul_0b(s1) ^ mul_0d(s2) ^ mul_09(s3);
            assign state_out[119-i*32 -: 8] = mul_09(s0) ^ mul_0e(s1) ^ mul_0b(s2) ^ mul_0d(s3);
            assign state_out[111-i*32 -: 8] = mul_0d(s0) ^ mul_09(s1) ^ mul_0e(s2) ^ mul_0b(s3);
            assign state_out[103-i*32 -: 8] = mul_0b(s0) ^ mul_0d(s1) ^ mul_09(s2) ^ mul_0e(s3);
        end
    endgenerate
endmodule