`timescale 1ns/1ps
// Isolated TRNG-9 candidate. NOT integrated into a routed bitstream.
// TRN2 is intentionally incompatible with the production TRN1 MMIO DATA pop.
module trng9_capture #(
    parameter integer RO_COUNT=8, SIM_MODE=0, SAMPLE_DIV=2000,
    parameter integer TARGET_WORDS=31250, FRAME_WORDS=1024
)(
    input wire s_axi_aclk, s_axi_aresetn,
    input wire [5:0] s_axi_awaddr, input wire [2:0] s_axi_awprot,
    input wire s_axi_awvalid, output wire s_axi_awready,
    input wire [31:0] s_axi_wdata, input wire [3:0] s_axi_wstrb,
    input wire s_axi_wvalid, output wire s_axi_wready,
    output reg [1:0] s_axi_bresp, output reg s_axi_bvalid, input wire s_axi_bready,
    input wire [5:0] s_axi_araddr, input wire [2:0] s_axi_arprot,
    input wire s_axi_arvalid, output wire s_axi_arready,
    output reg [31:0] s_axi_rdata, output reg [1:0] s_axi_rresp,
    output reg s_axi_rvalid, input wire s_axi_rready,
    output wire [31:0] m_axis_tdata, output wire [3:0] m_axis_tkeep,
    output wire m_axis_tlast,m_axis_tvalid,input wire m_axis_tready
);
    initial begin
        if(RO_COUNT<1 || RO_COUNT>8 || SAMPLE_DIV<1 || TARGET_WORDS<1 || FRAME_WORDS<1)
            $error("Invalid TRNG9 build parameters");
    end
    reg run;
    wire [RO_COUNT-1:0] cell_en,cell_bit;
    genvar i;
    generate for(i=0;i<RO_COUNT;i=i+1) begin: ro_cells
        wire en;
        if(i==0) assign en=run;
        else assign en=cell_en[i-1];
        // neoTRNG_cell is the existing BSD-3-Clause VHDL entity.
        // Physical preservation/loop constraints MUST be reviewed for this hierarchy.
        (* KEEP_HIERARCHY="yes" *) neoTRNG_cell #(
            .NUM_INV(5+2*i),.SIM_MODE(SIM_MODE!=0)) source_cell(
            .clk_i(s_axi_aclk),.rstn_i(s_axi_aresetn),.en_i(en),
            .en_o(cell_en[i]),.rnd_o(cell_bit[i]));
    end endgenerate
    wire raw_bit=^cell_bit;
    wire source_ready=cell_en[RO_COUNT-1];
    reg aw_pending,w_pending;
    reg [5:0] aw_addr;
    reg [31:0] w_data;
    reg [3:0] w_strb;
    assign s_axi_awready=!aw_pending && !s_axi_bvalid;
    assign s_axi_wready=!w_pending && !s_axi_bvalid;
    assign s_axi_arready=!s_axi_rvalid;
    wire do_write=aw_pending && w_pending && !s_axi_bvalid;
    reg [31:0] divider,samples,produced,accepted,frame_pos;
    reg [2:0] faults;
    reg startup,done,seen,last_bit,apt_reference;
    reg [10:0] startup_count,apt_matches;
    reg [9:0] apt_count;
    reg [7:0] repetition;
    reg [31:0] packed_bits;
    reg [4:0] bit_count,rd_ptr,wr_ptr;
    reg [5:0] count;
    reg [31:0] fifo[0:31];
    wire valid_control=aw_addr==4 && w_strb[0] &&
        ((w_data==0) || (w_data==3 && !run && count==0 && faults==0));
    wire start_capture=do_write && valid_control && w_data==3;
    wire sample=run && source_ready && faults==0 && produced<TARGET_WORDS && divider==SAMPLE_DIV-1;
    // Same candidate health thresholds as the existing TRN1 RTL; not source qualification.
    wire bad_rct=seen && raw_bit==last_bit && repetition>=40;
    wire bad_apt=apt_count!=0 && raw_bit==apt_reference && apt_matches>=792;
    wire push=sample && startup && !bad_rct && !bad_apt && bit_count==31;
    wire pop=m_axis_tvalid && m_axis_tready;
    // Never retract a valid stalled beat on a source fault: receiver must reject
    // the entire session on fault/timeout, not publish a partial capture.
    assign m_axis_tvalid=count!=0;
    assign m_axis_tdata=fifo[rd_ptr];
    assign m_axis_tkeep=4'hf;
    assign m_axis_tlast=frame_pos==FRAME_WORDS-1 || accepted==TARGET_WORDS-1;
    always @(posedge s_axi_aclk) begin
        if(!s_axi_aresetn) begin
            aw_pending<=0;w_pending<=0;aw_addr<=0;w_data<=0;w_strb<=0;
            s_axi_bvalid<=0;s_axi_bresp<=0;s_axi_rvalid<=0;
            s_axi_rdata<=0;s_axi_rresp<=0;run<=0;
        end else begin
            if(s_axi_awvalid && s_axi_awready) begin aw_pending<=1;aw_addr<=s_axi_awaddr;end
            if(s_axi_wvalid && s_axi_wready) begin w_pending<=1;w_data<=s_axi_wdata;w_strb<=s_axi_wstrb;end
            if(s_axi_bvalid && s_axi_bready)s_axi_bvalid<=0;
            if(pop && accepted==TARGET_WORDS-1)run<=0;
            if(do_write) begin
                aw_pending<=0;w_pending<=0;s_axi_bvalid<=1;
                s_axi_bresp<=valid_control?2'b00:2'b10;
                if(valid_control)run<=w_data[0];
            end
            if(s_axi_rvalid && s_axi_rready)s_axi_rvalid<=0;
            if(s_axi_arvalid && s_axi_arready) begin
                s_axi_rvalid<=1;s_axi_rresp<=0;
                case(s_axi_araddr)
                    6'h00:s_axi_rdata<=32'h54524e32;
                    6'h04:s_axi_rdata<={31'd0,run};
                    6'h08:s_axi_rdata<={8'd0,2'd0,count,10'd0,done,run,(SIM_MODE!=0),
                                        (faults!=0),(count!=0),startup};
                    6'h10:s_axi_rdata<=samples;
                    6'h14:s_axi_rdata<={29'd0,faults};
                    6'h18:s_axi_rdata<=SAMPLE_DIV;
                    6'h1c:s_axi_rdata<=RO_COUNT;
                    6'h20:s_axi_rdata<=produced;
                    6'h24:s_axi_rdata<=accepted;
                    6'h28:s_axi_rdata<=TARGET_WORDS;
                    6'h2c:s_axi_rdata<=FRAME_WORDS;
                    default:begin s_axi_rdata<=0;s_axi_rresp<=2'b10;end
                endcase
            end
        end
    end
    always @(posedge s_axi_aclk) begin
        if(!s_axi_aresetn || start_capture) begin
            divider<=0;samples<=0;produced<=0;accepted<=0;frame_pos<=0;
            faults<=0;startup<=0;done<=0;seen<=0;last_bit<=0;apt_reference<=0;
            startup_count<=0;apt_matches<=0;apt_count<=0;repetition<=0;
            packed_bits<=0;bit_count<=0;rd_ptr<=0;wr_ptr<=0;count<=0;
        end else begin
            if(!run || !source_ready || faults!=0 || produced==TARGET_WORDS)divider<=0;
            else if(sample)divider<=0;
            else divider<=divider+1;
            if(sample) begin
                samples<=samples+1;last_bit<=raw_bit;seen<=1;
                repetition<=(!seen || raw_bit!=last_bit)?1:repetition+1;
                if(apt_count==0)begin apt_reference<=raw_bit;apt_matches<=1;end
                else if(raw_bit==apt_reference)apt_matches<=apt_matches+1;
                apt_count<=apt_count+1;
                if(bad_rct)faults[0]<=1;
                if(bad_apt)faults[1]<=1;
                if(!startup)begin
                    if(startup_count==1023 && !bad_rct && !bad_apt)startup<=1;
                    else startup_count<=startup_count+1;
                end else if(!bad_rct && !bad_apt)begin
                    packed_bits<={packed_bits[30:0],raw_bit};bit_count<=bit_count+1;
                    if(push)begin
                        if(count==32 && !pop)faults[2]<=1;
                        else begin
                            fifo[wr_ptr]<={packed_bits[30:0],raw_bit};
                            wr_ptr<=wr_ptr+1;produced<=produced+1;
                        end
                    end
                end
            end
            if(pop)begin
                rd_ptr<=rd_ptr+1;accepted<=accepted+1;
                if(m_axis_tlast)frame_pos<=0;else frame_pos<=frame_pos+1;
                if(accepted==TARGET_WORDS-1)done<=1;
            end
            case({push && (count!=32 || pop),pop})
                2'b10:count<=count+1;
                2'b01:count<=count-1;
                default:count<=count;
            endcase
        end
    end
endmodule
