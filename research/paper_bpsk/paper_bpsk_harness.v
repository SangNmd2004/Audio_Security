`timescale 1ns/1ps
// Measurement fixture only. beritelli_bpsk.v remains unchanged.
// TW sweeps 0..1023, 64 sample clocks per word; SEL toggles every32.
// Capture every32 clocks; these rates are fixture choices, not paper claims.
module paper_bpsk_harness(
    input wire clk,
    input wire resetn,
    output wire [63:0] record,
    output wire tick
);
    (* ASYNC_REG="TRUE" *) reg [1:0] reset_sync=2'b0;
    always @(posedge clk or negedge resetn)
        if (!resetn) reset_sync<=2'b0;
        else reset_sync<={reset_sync[0],1'b1};
    wire rst=~reset_sync[1];
    reg [31:0] cycle=0;
    wire [9:0] tw=cycle[15:6];
    wire sel=cycle[5];
    wire [9:0] sample;
    beritelli_bpsk core(.clk(clk),.rst(rst),.tuning_word(tw),.sel(sel),.sample(sample));
    reg [31:0] sampled_cycle=0;
    reg [9:0] sampled_tw=0;
    reg sampled_sel=0;
    reg [2:0] valid_pipe=0;
    always @(posedge clk) begin
        if (rst) begin
            cycle<=0;sampled_cycle<=0;sampled_tw<=0;sampled_sel<=0;valid_pipe<=0;
        end else begin
            cycle<=cycle+1'b1;
            sampled_cycle<=cycle;sampled_tw<=tw;sampled_sel<=sel;
            valid_pipe<={valid_pipe[1:0],1'b1};
        end
    end
    // Metadata registers and ROM output sample the same rising edge.
    assign record={10'b0,valid_pipe[2],sampled_cycle,sampled_tw,sampled_sel,sample};
    assign tick=valid_pipe[2] && sampled_cycle[4:0]==5'd15;
endmodule
