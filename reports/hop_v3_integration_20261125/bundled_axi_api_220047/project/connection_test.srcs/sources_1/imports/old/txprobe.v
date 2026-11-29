module txprobe(input wire aclk,input wire din,output wire dout,output wire [31:0] meta);assign dout=din;assign meta=32'd7;endmodule
