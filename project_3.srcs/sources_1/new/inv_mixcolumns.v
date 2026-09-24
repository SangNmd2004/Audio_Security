`timescale 1ns / 1ps

module inv_mix_col (
    input  wire [31:0] col_in,
    output wire [31:0] col_out
);
    wire [7:0] s0 = col_in[31:24];
    wire [7:0] s1 = col_in[23:16];
    wire [7:0] s2 = col_in[15:8];
    wire [7:0] s3 = col_in[7:0];

    // PH?I dùng "automatic" ?? tránh l?i Race Condition (treo màn hình Vivado) do dùng chung m?t thanh ghi t?nh gi?a các assign!
    function automatic [7:0] mul2; 
        input [7:0] x; 
        mul2 = (x[7]) ? ((x << 1) ^ 8'h1b) : (x << 1); 
    endfunction
    
    function automatic [7:0] mul4; 
        input [7:0] x; 
        mul4 = mul2(mul2(x)); 
    endfunction
    
    function automatic [7:0] mul8; 
        input [7:0] x; 
        mul8 = mul2(mul4(x)); 
    endfunction
    
    function automatic [7:0] mul9; 
        input [7:0] x; 
        mul9 = mul8(x) ^ x; 
    endfunction
    
    function automatic [7:0] mulb; 
        input [7:0] x; 
        mulb = mul8(x) ^ mul2(x) ^ x; 
    endfunction
    
    function automatic [7:0] muld; 
        input [7:0] x; 
        muld = mul8(x) ^ mul4(x) ^ x; 
    endfunction
    
    function automatic [7:0] mule; 
        input [7:0] x; 
        mule = mul8(x) ^ mul4(x) ^ mul2(x); 
    endfunction

    // Phép nhân ma tr?n GF(2^8) chu?n AES
    assign col_out[31:24] = mule(s0) ^ mulb(s1) ^ muld(s2) ^ mul9(s3);
    assign col_out[23:16] = mul9(s0) ^ mule(s1) ^ mulb(s2) ^ muld(s3);
    assign col_out[15:8]  = muld(s0) ^ mul9(s1) ^ mule(s2) ^ mulb(s3);
    assign col_out[7:0]   = mulb(s0) ^ muld(s1) ^ mul9(s2) ^ mule(s3);
endmodule

module inv_mixcolumns (
    input  wire [127:0] state_in,
    output wire [127:0] state_out
);
    // X? lý song song 4 c?t (M?i c?t 32bit)
    inv_mix_col c0(.col_in(state_in[127:96]), .col_out(state_out[127:96]));
    inv_mix_col c1(.col_in(state_in[95:64]),  .col_out(state_out[95:64]));
    inv_mix_col c2(.col_in(state_in[63:32]),  .col_out(state_out[63:32]));
    inv_mix_col c3(.col_in(state_in[31:0]),   .col_out(state_out[31:0]));

endmodule
