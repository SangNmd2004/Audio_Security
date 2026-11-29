`timescale 1ns/1ps
// Reconstruction of Fig.4, https://ceur-ws.org/Vol-3118/p06.pdf.
// Not author RTL. Numeric/reset/latency assumptions: reference.py contract.
module beritelli_bpsk #(
    parameter ROM_FILE = "sine10.mem"
)(
    input wire clk,
    input wire rst,
    input wire [9:0] tuning_word,
    input wire sel,
    output reg [9:0] sample
);
    reg [9:0] phase = 10'd0;
    wire [9:0] address = phase + {sel,9'b0};
    (* rom_style="block" *) reg [9:0] sine_rom [0:1023];
    initial $readmemh(ROM_FILE, sine_rom);

    always @(posedge clk) begin
        if (rst) phase <= 10'd0;
        else phase <= phase + tuning_word;
    end
    // This uses the pre-edge accumulator, preserving phase at tuning changes.
    // Resetting only phase keeps ROM implementation/pipeline assumptions explicit.
    always @(posedge clk) sample <= sine_rom[address];
endmodule
