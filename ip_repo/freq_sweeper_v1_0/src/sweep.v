`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/02/2025 08:17:39 AM
// Design Name: 
// Module Name: 
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module sweep(
    input wire         clk,
    input wire         rstn,
    input wire         wea, // enable writing configuration
    input wire [7:0]   waddr, // configuration address
    input wire [223:0] wdata, // configuration data
    input wire         w_done, // configuration finished flag
    input wire [7:0]   w_numb, // number of configuration

    output wire [31:0] start_bw,
    output wire [31:0] stop_bw,
    output wire [31:0] center_bw,
    output wire [31:0] length_bw,
    output wire        valid
    );
    
    reg  [7:0]   raddr;
    wire [223:0] rdata;
    
    reg        f_mode; // 0: decrease, 1: increase
    
    reg  [31:0]  start_init, stop_init, center_init, length_init, step_init, numb_init, time_init;

  
    tdp_bram #(
        .RAM_WIDTH (224),
        .RAM_DEPTH (2**8)
    )
    bram (
        .clk (clk),
        .wea (wea),
        .web (1'b0),
        .addra (waddr),
        .addrb (raddr),
        .dia (wdata),
        .dib (0),
        .doa (),
        .dob (rdata)
    );
    
    reg rvalid, rvalid_d, rvalid_2d;    // RAM read enable flag
    always @(posedge clk) begin
        if (!rstn || !w_done)
            rvalid <= 1'b0;
        else
            rvalid <= 1'b1;
    end
    
    always @(posedge clk) begin
        rvalid_d <= rvalid; // Signal is used for start systick and synchronize data out
        rvalid_2d <= rvalid_d; // Signal is used for start systick and synchronize data out
    end
    
    // Parser configuration parameter from RAM data output
    always @(posedge clk) begin
        if (!rstn || !w_done) begin
            start_init  <= 32'h0;
            stop_init   <= 32'h0;
            center_init <= 32'h0;
            length_init <= 32'h0;
            step_init   <= 32'h0;
            numb_init   <= 32'h0;
            time_init   <= 32'h0;
        end else begin
            start_init  <= rdata [192 +: 32];
            stop_init   <= rdata [160 +: 32];
            center_init <= rdata [128 +: 32];
            length_init <= rdata [96 +: 32];
            step_init   <= rdata [64 +: 32];
            numb_init   <= rdata [32 +: 32];
            time_init   <= rdata [0 +: 32];
        end
    end
    
    reg  [31:0] start_reg, stop_reg, center_reg, length_reg, step_reg; // Register use for reduce timming
    always @(posedge clk)
        step_reg <= step_init;
        
    // Calculation step_def, t_def and n_def
    reg  [31:0] t_def;
    reg  [7:0]  n_def, w_def;
    always @(posedge clk) begin
        if (rvalid) begin
            // Kiểm tra biên để tránh tràn số (Underflow)
            t_def <= (time_init < 2) ? 32'd0 : (time_init - 2);
            n_def <= (numb_init < 1) ? 8'd0 : (numb_init - 1);
            w_def <= (w_numb < 1)    ? 8'd0 : (w_numb - 1);
        end
    end
    
    // System Tick Timer (32 bit Timer, use for count time_freq)
    reg  [31:0] systick;
    reg         w_ena1, w_ena2, w_ena3, w_ena4;
    
    always @(posedge clk) begin
        if (!rstn || !w_done)
            systick <= 32'd0;
        else if (rvalid_d)
            if (w_ena1)
                systick <= 32'd0;
            else
                systick <= systick + 1;
    end
    
    // Spot sweep step by step of NUMB_FREQ
    reg  [31:0] step;
    always @(posedge clk) begin
        if (!rstn || !w_done)
            step <= 32'h0;
        else if (w_ena1)
            if (w_ena2)
                step <= 32'h0;
            else
                step <= step + 1;
    end
    
    always @(posedge clk) begin
        w_ena1 <= (systick == t_def);
        w_ena2 <= (step == n_def);
        w_ena3 <= (raddr == w_def);
    end
    
    // raddr processor
    always @(posedge clk) begin
        if (!rstn || !w_done)
            raddr   <= 8'd0;
        else
            if (w_ena1 && w_ena2)
                if (w_ena3)
                    raddr   <= 8'd0;
                else
                    raddr   <= raddr + 1;
    end
    
    reg  [31:0] r_out;
    reg  [31:0] start_next, stop_next, center_next;
    
    always @(posedge clk) begin
        w_ena4 <= (rvalid && !rvalid_d) || w_ena1;
    end
    // Register for frequency out
    always @(posedge clk) begin
        if (!rstn || !w_done) begin
            start_reg   <= 32'h0;
            stop_reg    <= 32'h0;
            center_reg  <= 32'h0;
        end else if (w_ena4 && !step) begin
            start_reg   <= start_init;
            stop_reg    <= stop_init;
            center_reg  <= center_init;
        end else if (w_ena4 && step) begin
            start_reg   <= start_next;
            stop_reg    <= stop_next;
            center_reg  <= center_next;
        end
        start_next <= start_reg + step_reg;
        stop_next <= stop_reg + step_reg;
        center_next <= center_reg + step_reg;
    end
    
    always @(posedge clk) begin
        if (!rstn || !w_done)
            length_reg <= 32'h0;
        else
            length_reg <= length_init;
    end
    
    // Register for frequency deviation
    reg valid_o;
    reg [31:0] start_o, stop_o, center_o, length_o;
    
    always @(posedge clk) begin
        if (!rstn || !w_done) begin
            start_o <= 32'h0;
            stop_o <= 32'h0;
            center_o <= 32'h0;
            length_o <= 32'h0;
        end else begin
            if (rvalid_d) begin
                start_o <= start_reg;
                stop_o <= stop_reg;
                center_o <= center_reg;
                length_o <= length_reg;
            end
        end
    end
    
    always @(posedge clk) begin
        if (!rstn || !w_done)
            valid_o <= 1'b0;
        else
            valid_o <= rvalid_2d;
    end
    
    assign valid = valid_o;
    assign start_bw = start_o;
    assign stop_bw = stop_o;
    assign center_bw = center_o;
    assign length_bw = length_o;

endmodule
