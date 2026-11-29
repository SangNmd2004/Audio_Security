`timescale 1ns / 1ps

module freq_sweeper_top #(
    parameter integer C_S_AXI_DATA_WIDTH = 32,
    parameter integer C_S_AXI_ADDR_WIDTH = 6
)(
    // AXI4-Lite Clock and Reset
    input wire  S_AXI_ACLK,
    input wire  S_AXI_ARESETN,
    
    // AXI4-Lite Write Address Channel
    input wire [C_S_AXI_ADDR_WIDTH-1 : 0] S_AXI_AWADDR,
    input wire [2 : 0] S_AXI_AWPROT,
    input wire  S_AXI_AWVALID,
    output wire  S_AXI_AWREADY,
    
    // AXI4-Lite Write Data Channel
    input wire [C_S_AXI_DATA_WIDTH-1 : 0] S_AXI_WDATA,
    input wire [(C_S_AXI_DATA_WIDTH/8)-1 : 0] S_AXI_WSTRB,
    input wire  S_AXI_WVALID,
    output wire  S_AXI_WREADY,
    
    // AXI4-Lite Write Response Channel
    output wire [1 : 0] S_AXI_BRESP,
    output wire  S_AXI_BVALID,
    input wire  S_AXI_BREADY,
    
    // AXI4-Lite Read Address Channel
    input wire [C_S_AXI_ADDR_WIDTH-1 : 0] S_AXI_ARADDR,
    input wire [2 : 0] S_AXI_ARPROT,
    input wire  S_AXI_ARVALID,
    output wire  S_AXI_ARREADY,
    
    // AXI4-Lite Read Data Channel
    output wire [C_S_AXI_DATA_WIDTH-1 : 0] S_AXI_RDATA,
    output wire [1 : 0] S_AXI_RRESP,
    output wire  S_AXI_RVALID,
    input wire  S_AXI_RREADY,
    
    // Sweep Outputs to DDS
    output wire [31:0] center_bw,
    output wire [31:0] start_bw,
    output wire [31:0] stop_bw,
    output wire [31:0] length_bw,
    output wire        valid
);

    // Internal wires connecting CTR and SWEEP
    wire [0:0]  enable;
    wire [0:0]  start_trig;
    wire [31:0] ctr_center_bw;
    wire [31:0] ctr_length_bw;
    wire [7:0]  ctr_numb_step;
    wire [31:0] ctr_start_bw;
    wire [31:0] ctr_step_fc;
    wire [31:0] ctr_stop_bw;
    wire [31:0] ctr_time_bw;

    ctr #(
        .C_S_AXI_DATA_WIDTH(C_S_AXI_DATA_WIDTH),
        .C_S_AXI_ADDR_WIDTH(C_S_AXI_ADDR_WIDTH)
    ) ctr_inst (
        .S_AXI_ACLK(S_AXI_ACLK),
        .S_AXI_ARESETN(S_AXI_ARESETN),
        .S_AXI_AWADDR(S_AXI_AWADDR),
        .S_AXI_AWPROT(S_AXI_AWPROT),
        .S_AXI_AWVALID(S_AXI_AWVALID),
        .S_AXI_AWREADY(S_AXI_AWREADY),
        .S_AXI_WDATA(S_AXI_WDATA),
        .S_AXI_WSTRB(S_AXI_WSTRB),
        .S_AXI_WVALID(S_AXI_WVALID),
        .S_AXI_WREADY(S_AXI_WREADY),
        .S_AXI_BRESP(S_AXI_BRESP),
        .S_AXI_BVALID(S_AXI_BVALID),
        .S_AXI_BREADY(S_AXI_BREADY),
        .S_AXI_ARADDR(S_AXI_ARADDR),
        .S_AXI_ARPROT(S_AXI_ARPROT),
        .S_AXI_ARVALID(S_AXI_ARVALID),
        .S_AXI_ARREADY(S_AXI_ARREADY),
        .S_AXI_RDATA(S_AXI_RDATA),
        .S_AXI_RRESP(S_AXI_RRESP),
        .S_AXI_RVALID(S_AXI_RVALID),
        .S_AXI_RREADY(S_AXI_RREADY),
        
        .enable(enable),
        .start_trig(start_trig),
        .center_bw(ctr_center_bw),
        .length_bw(ctr_length_bw),
        .numb_step(ctr_numb_step),
        .start_bw(ctr_start_bw),
        .step_fc(ctr_step_fc),
        .stop_bw(ctr_stop_bw),
        .time_bw(ctr_time_bw)
    );

    // CONFIG LOADER FSM
    // Writes parameters to BRAM when start_trig is pulsed
    reg         wea;
    reg [7:0]   waddr;
    reg [223:0] wdata;
    reg         w_done;
    
    // Build the 224-bit word
    wire [223:0] packed_data = {
        ctr_start_bw,
        ctr_stop_bw,
        ctr_center_bw,
        ctr_length_bw,
        ctr_step_fc,
        {24'd0, ctr_numb_step},
        ctr_time_bw
    };

    reg [2:0] state;
    localparam IDLE = 0, WRITE = 1, DONE = 2;

    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) begin
            state <= IDLE;
            wea <= 0;
            w_done <= 0;
            waddr <= 0;
            wdata <= 0;
        end else begin
            case (state)
                IDLE: begin
                    wea <= 0;
                    if (start_trig && enable) begin
                        wdata <= packed_data;
                        waddr <= 8'd0;
                        wea <= 1;
                        w_done <= 0;
                        state <= WRITE;
                    end
                end
                WRITE: begin
                    wea <= 0;
                    w_done <= 1;
                    state <= DONE;
                end
                DONE: begin
                    if (!start_trig) begin
                        state <= IDLE;
                    end
                end
            endcase
        end
    end

    // Instance of Sweep Engine
    sweep sweep_inst (
        .clk(S_AXI_ACLK),
        .rstn(S_AXI_ARESETN),
        .wea(wea),
        .waddr(waddr),
        .wdata(wdata),
        .w_done(w_done),
        .w_numb(8'd1), // Only 1 active configuration for now
        
        .start_bw(start_bw),
        .stop_bw(stop_bw),
        .center_bw(center_bw),
        .length_bw(length_bw),
        .valid(valid)
    );

endmodule
