`timescale 1ns/1ps
// Matched10-bit phase/output; carrier-only SEL0. Never replaces production RTL.
module matched_harness(
    input wire clk,resetn,
    output wire [63:0] record_a,record_b,
    output wire tick,
    output wire [15:0] increment,
    output wire input_valid,
    input wire [15:0] dds_phase,dds_sample,
    input wire data_valid,phase_valid
);
    (* ASYNC_REG="TRUE" *) reg [1:0] reset_sync=0;
    always @(posedge clk or negedge resetn)
        if(!resetn)reset_sync<=0;
        else reset_sync<={reset_sync[0],1'b1};
    wire rst=~reset_sync[1];
    reg [31:0] cycle=0;
    wire [2:0] mode=cycle[19:17];
    wire [9:0] word=(mode==0)?10'd53:(mode==1)?10'd73:(mode==2)?10'd151:cycle[15:6];
    assign increment={6'b0,word};
    assign input_valid=~rst;
    wire [9:0] paper_sample;
    beritelli_bpsk paper(.clk(clk),.rst(rst),.tuning_word(word),.sel(1'b0),.sample(paper_sample));
    reg [31:0] tag_cycle=0;
    reg [9:0] tag_word=0;
    reg [2:0] valid_pipe=0;
    always @(posedge clk) begin
        if(rst)begin cycle<=0;tag_cycle<=0;tag_word<=0;valid_pipe<=0;end
        else begin
            cycle<=cycle+1'b1;tag_cycle<=cycle;tag_word<=word;
            valid_pipe<={valid_pipe[1:0],1'b1};
        end
    end
    assign record_a={10'b0,valid_pipe[2],tag_cycle,tag_word,1'b0,paper_sample};
    assign record_b={18'b0,phase_valid,data_valid,18'b0,dds_phase[9:0],dds_sample};
    assign tick=valid_pipe[2] && tag_cycle[4:0]==5'd15;
endmodule
