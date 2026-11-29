`timescale 1ns / 1ps

module tdp_bram #(
    parameter RAM_WIDTH = 224,
    parameter RAM_DEPTH = 256
)(
    input wire clk,
    input wire wea,
    input wire web,
    input wire [$clog2(RAM_DEPTH)-1:0] addra,
    input wire [$clog2(RAM_DEPTH)-1:0] addrb,
    input wire [RAM_WIDTH-1:0] dia,
    input wire [RAM_WIDTH-1:0] dib,
    output reg [RAM_WIDTH-1:0] doa,
    output reg [RAM_WIDTH-1:0] dob
);

    reg [RAM_WIDTH-1:0] ram [0:RAM_DEPTH-1];

    always @(posedge clk) begin
        if (wea) begin
            ram[addra] <= dia;
            doa <= dia;
        end else begin
            doa <= ram[addra];
        end
    end

    always @(posedge clk) begin
        if (web) begin
            ram[addrb] <= dib;
            dob <= dib;
        end else begin
            dob <= ram[addrb];
        end
    end

endmodule
