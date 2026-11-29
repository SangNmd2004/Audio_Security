`timescale 1ns / 1ps
// CCM: payload=16 bytes, AAD=4 bytes, nonce=12 bytes, tag=16 bytes, L=3.
// Nonce = session64 || header32. Header = sequence31 || epoch1.
module aes_ccm_stream_wrapper #(
    parameter DMA_DATA_WIDTH=32, INPUT_AUDIO_WIDTH=4, SAMPLES_PER_BLOCK=32,
    parameter HOP_TIMER_MAX=20000
)(
    input wire aclk, aresetn,
    input wire [5:0] s_axi_lite_awaddr,
    input wire s_axi_lite_awvalid, output wire s_axi_lite_awready,
    input wire [31:0] s_axi_lite_wdata,
    input wire s_axi_lite_wvalid, output wire s_axi_lite_wready,
    output wire [1:0] s_axi_lite_bresp, output reg s_axi_lite_bvalid,
    input wire s_axi_lite_bready,
    input wire [DMA_DATA_WIDTH-1:0] s_axis_tdata,
    input wire s_axis_tvalid, output wire s_axis_tready,
    output wire [DMA_DATA_WIDTH-1:0] m_axis_tdata,
    output wire m_axis_tvalid, input wire m_axis_tready, output wire m_axis_tlast,
    output reg [5:0] hop_index, output reg hop_valid
);
    localparam IDLE=0, PACK=1, PREP=2, LAUNCH=3, WAIT_AES=4, SEND=5, SETTLE=6;
    reg [3:0] state;
    reg [127:0] pending_hop, pending_enc, active_hop, active_enc;
    reg [63:0] pending_session, active_session;
    reg [9:0] written;
    reg keys_valid, current_epoch, exhausted, commit_pending, commit_epoch;
    reg [31:0] seq_counter, hop_slot_index, hop_timer, hop_period;
    reg [4:0] settle_count;
    reg [5:0] sample_count;
    reg [3:0] out_word;
    reg [31:0] frame_header;
    reg [127:0] data_buffer, ciphertext_buffer, mac_buffer;
    reg [2:0] operation;
    reg [127:0] aes_input;
    reg aes_start;
    wire [127:0] aes_output;
    wire aes_done;
    reg hop_start, hop_busy;
    reg [127:0] hop_input;
    wire [127:0] hop_output;
    wire hop_done;
    reg aw_hold, w_hold;
    reg [5:0] aw_addr;
    reg [31:0] w_data;
    reg [1:0] response;
    assign s_axi_lite_awready=!aw_hold && !s_axi_lite_bvalid;
    assign s_axi_lite_wready=!w_hold && !s_axi_lite_bvalid;
    assign s_axi_lite_bresp=response;
    // Independent engines keep key schedules stable across PRF and COMSEC.
    aes_top enc_core(aclk,aresetn,aes_start,aes_input,active_enc,aes_output,aes_done);
    aes_top hop_core(aclk,aresetn,hop_start,hop_input,active_hop,hop_output,hop_done);
    wire [95:0] nonce={active_session,frame_header};
    wire commit_write=aw_hold && w_hold && !s_axi_lite_bvalid && aw_addr==6'h20;
    wire commit_ok=!commit_pending && written==10'h3ff && w_data[1]
                   && (!keys_valid || pending_enc!=active_enc)
                   && (!keys_valid || pending_hop!=active_hop);
    assign s_axis_tready=(state==PACK) && keys_valid;
    assign m_axis_tvalid=(state==SEND);
    assign m_axis_tlast=(state==SEND && out_word==8);
    assign m_axis_tdata=(out_word==0) ? frame_header :
        (out_word<=4) ? (ciphertext_buffer >> ((4-out_word)*32)) :
                       (mac_buffer >> ((8-out_word)*32));
    always @(posedge aclk) begin
        if (!aresetn) begin
            aw_hold<=0; w_hold<=0; aw_addr<=0; w_data<=0;
            s_axi_lite_bvalid<=0; response<=0; written<=0;
            pending_hop<=0; pending_enc<=0; pending_session<=0;
            active_hop<=0; active_enc<=0; active_session<=0;
            keys_valid<=0; current_epoch<=0; exhausted<=0; commit_pending<=0; commit_epoch<=0;
            seq_counter<=0; hop_slot_index<=0; hop_timer<=0;
            hop_period<=HOP_TIMER_MAX; hop_busy<=0; hop_start<=0;
            hop_input<=0; hop_index<=0; hop_valid<=0;
            state<=IDLE; settle_count<=0; sample_count<=0; out_word<=0;
            frame_header<=0; data_buffer<=0; ciphertext_buffer<=0;
            mac_buffer<=0; operation<=0; aes_input<=0; aes_start<=0;
        end else begin
            aes_start<=0; hop_start<=0; hop_valid<=0;
            if (s_axi_lite_awvalid && s_axi_lite_awready) begin aw_hold<=1; aw_addr<=s_axi_lite_awaddr; end
            if (s_axi_lite_wvalid && s_axi_lite_wready) begin w_hold<=1; w_data<=s_axi_lite_wdata; end
            if (s_axi_lite_bvalid && s_axi_lite_bready) s_axi_lite_bvalid<=0;
            if (aw_hold && w_hold && !s_axi_lite_bvalid) begin
                aw_hold<=0; w_hold<=0; s_axi_lite_bvalid<=1; response<=0;
                if (commit_pending) response<=2'b10;
                else case (aw_addr)
                    6'h10: begin pending_hop[31:0]<=w_data; written[0]<=1; end
                    6'h14: begin pending_hop[63:32]<=w_data; written[1]<=1; end
                    6'h18: begin pending_hop[95:64]<=w_data; written[2]<=1; end
                    6'h1c: begin pending_hop[127:96]<=w_data; written[3]<=1; end
                    6'h24: begin pending_enc[31:0]<=w_data; written[4]<=1; end
                    6'h28: begin pending_enc[63:32]<=w_data; written[5]<=1; end
                    6'h2c: begin pending_enc[95:64]<=w_data; written[6]<=1; end
                    6'h30: begin pending_enc[127:96]<=w_data; written[7]<=1; end
                    6'h34: begin pending_session[31:0]<=w_data; written[8]<=1; end
                    6'h38: begin pending_session[63:32]<=w_data; written[9]<=1; end
                    6'h3c: if (w_data>=32) hop_period<=w_data; else response<=2'b10;
                    6'h20: if (!commit_ok) response<=2'b10;
                            else begin commit_pending<=1; commit_epoch<=w_data[0]; end
                    default: response<=2'b10;
                endcase
            end
            if (keys_valid && state!=SETTLE) begin
                if (hop_timer<hop_period) hop_timer<=hop_timer+1;
                if (hop_busy && hop_done) begin
                    hop_busy<=0; hop_index<=hop_output[5:0]; hop_valid<=1;
                end
                if (!hop_busy && !hop_done && hop_timer>=hop_period && !commit_write && !commit_pending
                    && hop_slot_index!=32'hffffffff) begin
                    // MSB=1 for PRF; CCM's B0/Ai formatting always has MSB=0.
                    hop_input<={8'h80,active_session,23'd0,current_epoch,hop_slot_index};
                    hop_start<=1; hop_busy<=1; hop_timer<=0;
                    hop_slot_index<=hop_slot_index+1;
                end
            end
            if (commit_pending && state==IDLE && !hop_busy) begin
                active_hop<=pending_hop; active_enc<=pending_enc;
                active_session<=pending_session; current_epoch<=commit_epoch; commit_pending<=0;
                written<=0; keys_valid<=1; exhausted<=0; seq_counter<=0;
                hop_slot_index<=0; hop_timer<=0; settle_count<=0; state<=SETTLE;
            end else case (state)
                IDLE: if (keys_valid && !exhausted && s_axis_tvalid && !commit_write && !commit_pending) begin
                    sample_count<=0; data_buffer<=0; state<=PACK;
                end
                SETTLE: if (settle_count==15) state<=IDLE; else settle_count<=settle_count+1;
                PACK: if (s_axis_tvalid && s_axis_tready) begin
                    data_buffer<={data_buffer[123:0],s_axis_tdata[3:0]};
                    if (sample_count==31) begin
                        frame_header<={seq_counter[30:0],current_epoch}; operation<=0; state<=PREP;
                    end else sample_count<=sample_count+1;
                end
                PREP: if (!aes_done) begin
                    case (operation)
                        0: aes_input<={8'h7a,nonce,24'd16};
                        1: aes_input<=mac_buffer ^ {16'h0004,frame_header,80'd0};
                        2: aes_input<=mac_buffer ^ data_buffer;
                        3: aes_input<={8'h02,nonce,24'd0};
                        4: aes_input<={8'h02,nonce,24'd1};
                    endcase
                    state<=LAUNCH;
                end
                LAUNCH: begin aes_start<=1; state<=WAIT_AES; end
                WAIT_AES: if (aes_done) begin
                    case (operation)
                        0,1,2: mac_buffer<=aes_output;
                        3: mac_buffer<=mac_buffer ^ aes_output;
                        4: ciphertext_buffer<=data_buffer ^ aes_output;
                    endcase
                    if (operation==4) begin state<=SEND; out_word<=0; end
                    else begin operation<=operation+1; state<=PREP; end
                end
                SEND: if (m_axis_tready) begin
                    if (out_word==8) begin
                        state<=IDLE; data_buffer<=0;
                        if (seq_counter==32'h7fffffff) exhausted<=1;
                        else seq_counter<=seq_counter+1;
                    end else out_word<=out_word+1;
                end
                default: state<=IDLE;
            endcase
        end
    end
endmodule
