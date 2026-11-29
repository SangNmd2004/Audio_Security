`timescale 1ns/1ps
// Passive probes only. No path from this module back into the radio pipeline.
module hop_test_observer (
    (* X_INTERFACE_INFO="xilinx.com:signal:clock:1.0 src_clk CLK", X_INTERFACE_PARAMETER="XIL_INTERFACENAME src_clk, ASSOCIATED_RESET src_resetn" *)
    input wire src_clk,
    (* X_INTERFACE_INFO="xilinx.com:signal:reset:1.0 src_resetn RST", X_INTERFACE_PARAMETER="XIL_INTERFACENAME src_resetn, POLARITY ACTIVE_LOW" *)
    input wire src_resetn,
    input wire [5:0] src_index,
    input wire src_valid,
    (* mark_debug="true", keep="true", dont_touch="true" *) output reg [127:0] src_record,
    (* mark_debug="true", keep="true" *) output reg src_event,
    (* X_INTERFACE_INFO="xilinx.com:signal:clock:1.0 dst_clk CLK", X_INTERFACE_PARAMETER="XIL_INTERFACENAME dst_clk, ASSOCIATED_RESET dst_resetn" *)
    input wire dst_clk,
    (* X_INTERFACE_INFO="xilinx.com:signal:reset:1.0 dst_resetn RST", X_INTERFACE_PARAMETER="XIL_INTERFACENAME dst_resetn, POLARITY ACTIVE_LOW" *)
    input wire dst_resetn,
    input wire [31:0] dst_ftw,
    input wire dst_valid, phase_valid, phase_ready,
    (* mark_debug="true", keep="true", dont_touch="true" *) output reg [127:0] dst_record,
    (* mark_debug="true", keep="true" *) output reg dst_event,
    input wire [31:0] src_epoch,src_slot,
    (* mark_debug="true", keep="true", dont_touch="true" *) output reg [63:0] src_metadata
);
    reg [31:0] src_cycle,src_count,dst_cycle,dst_count;
    always @(posedge src_clk) begin
        if(!src_resetn) begin src_cycle<=0;src_count<=0;src_record<=0;src_event<=0;src_metadata<=0;end
        else begin
            src_cycle<=src_cycle+1;src_event<=src_valid;
            if(src_valid) begin
                src_record<={32'h48535231,src_count,src_cycle,26'd0,src_index};
                src_metadata<={src_epoch,src_slot};
                src_count<=src_count+1;
            end
        end
    end
    always @(posedge dst_clk) begin
        if(!dst_resetn) begin dst_cycle<=0;dst_count<=0;dst_record<=0;dst_event<=0;end
        else begin
            dst_cycle<=dst_cycle+1;dst_event<=dst_valid;
            if(dst_valid) begin
                // HDX1 marks an update which the DDS did not accept.
                dst_record<={(phase_valid && phase_ready)?32'h48445231:32'h48445831,dst_count,dst_cycle,dst_ftw};
                dst_count<=dst_count+1;
            end
        end
    end
    // Preserve packed debug bus names and register data/qualifier together.
    // Timestamp values refer to the actual update, not the later ILA sample.
endmodule
