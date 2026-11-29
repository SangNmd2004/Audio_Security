`timescale 1ns / 1ps
// Serialize 32-bit words MSB first. Valid idle zeros flush FIR/CIC tails.
module bpsk_mapper #(parameter OUT_WIDTH=16)(
    input wire aclk, aresetn,
    input wire s_axis_tvalid, input wire [31:0] s_axis_tdata,
    output wire s_axis_tready,
    output wire m_axis_tvalid,
    output wire signed [OUT_WIDTH-1:0] m_axis_tdata,
    input wire m_axis_tready
);
    reg [31:0] word_buffer;
    reg [5:0] bits_left;
    assign s_axis_tready=aresetn && bits_left==0 && m_axis_tready;
    assign m_axis_tvalid=aresetn;
    assign m_axis_tdata=(bits_left==0) ? 0 :
        (word_buffer[31] ? 16'sd32767 : -16'sd32767);
    always @(posedge aclk) begin
        if (!aresetn) begin word_buffer<=0; bits_left<=0; end
        else if (bits_left==0) begin
            if (s_axis_tvalid && s_axis_tready) begin word_buffer<=s_axis_tdata; bits_left<=32; end
        end else if (m_axis_tvalid && m_axis_tready) begin
            word_buffer<={word_buffer[30:0],1'b0}; bits_left<=bits_left-1;
        end
    end
endmodule
