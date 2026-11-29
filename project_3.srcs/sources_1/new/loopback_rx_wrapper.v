`timescale 1ns / 1ps
// CCM receive gate: authenticate complete frame before releasing any plaintext.
module loopback_rx_wrapper #(parameter DMA_DATA_WIDTH=32, FRAME_TIMEOUT=100000)(
    input wire aclk, aresetn,
    input wire [5:0] s_axi_lite_awaddr,
    input wire s_axi_lite_awvalid, output wire s_axi_lite_awready,
    input wire [31:0] s_axi_lite_wdata,
    input wire s_axi_lite_wvalid, output wire s_axi_lite_wready,
    output wire [1:0] s_axi_lite_bresp, output reg s_axi_lite_bvalid,
    input wire s_axi_lite_bready,
    input wire [DMA_DATA_WIDTH-1:0] s_axis_tdata,
    input wire s_axis_tvalid, output wire s_axis_tready, input wire s_axis_tlast,
    output wire [DMA_DATA_WIDTH-1:0] m_axis_tdata,
    output wire m_axis_tvalid, input wire m_axis_tready
);
    localparam HEADER=0, RECEIVE=1, PREP=2, LAUNCH=3, WAIT_AES=4,
               VERIFY=5, RELEASE=6, DROP=7, SETTLE=8;
    reg [3:0] state;
    reg [127:0] pending_key, active_key;
    reg [63:0] pending_session, active_session;
    reg [5:0] written;
    reg keys_valid, current_epoch;
    reg aw_hold, w_hold;
    reg [5:0] aw_addr;
    reg [31:0] w_data;
    reg [1:0] response;
    reg [31:0] frame_header, last_seq, timeout_count;
    reg have_seq, header_ok;
    reg [3:0] word_count;
    reg [4:0] sample_count, settle_count;
    reg [127:0] ciphertext_buffer, plaintext_buffer, received_tag, expected_tag;
    reg [127:0] aes_input;
    reg aes_start;
    wire [127:0] aes_output;
    wire aes_done;
    reg [2:0] operation;
    (* mark_debug="true" *) reg [31:0] auth_error_cnt;
    (* mark_debug="true" *) reg [31:0] auth_ok_cnt;
    wire [95:0] nonce={active_session,frame_header};
    wire commit_write=aw_hold && w_hold && !s_axi_lite_bvalid && aw_addr==6'h20;
    wire commit_ok=state==HEADER && written==6'h3f && w_data[1]
                   && (!keys_valid || pending_key!=active_key);
    assign s_axi_lite_awready=!aw_hold && !s_axi_lite_bvalid;
    assign s_axi_lite_wready=!w_hold && !s_axi_lite_bvalid;
    assign s_axi_lite_bresp=response;
    assign s_axis_tready=(state==HEADER && keys_valid && !commit_write) || state==RECEIVE || state==DROP;
    assign m_axis_tvalid=state==RELEASE;
    assign m_axis_tdata=(state==RELEASE) ? {28'd0,plaintext_buffer[(127-sample_count*4)-:4]} : 32'd0;
    aes_top enc_core(aclk,aresetn,aes_start,aes_input,active_key,aes_output,aes_done);
    always @(posedge aclk) begin
        if (!aresetn) begin
            state<=HEADER; pending_key<=0; active_key<=0;
            pending_session<=0; active_session<=0; written<=0;
            keys_valid<=0; current_epoch<=0; aw_hold<=0; w_hold<=0;
            aw_addr<=0; w_data<=0; response<=0; s_axi_lite_bvalid<=0;
            frame_header<=0; last_seq<=0; have_seq<=0; header_ok<=0;
            timeout_count<=0; word_count<=0; sample_count<=0; settle_count<=0;
            ciphertext_buffer<=0; plaintext_buffer<=0; received_tag<=0; expected_tag<=0;
            aes_input<=0; aes_start<=0; operation<=0; auth_error_cnt<=0; auth_ok_cnt<=0;
        end else begin
            aes_start<=0;
            if (s_axi_lite_awvalid && s_axi_lite_awready) begin aw_hold<=1; aw_addr<=s_axi_lite_awaddr; end
            if (s_axi_lite_wvalid && s_axi_lite_wready) begin w_hold<=1; w_data<=s_axi_lite_wdata; end
            if (s_axi_lite_bvalid && s_axi_lite_bready) s_axi_lite_bvalid<=0;
            if (aw_hold && w_hold && !s_axi_lite_bvalid) begin
                aw_hold<=0; w_hold<=0; s_axi_lite_bvalid<=1; response<=0;
                case (aw_addr)
                    6'h10: begin pending_key[31:0]<=w_data; written[0]<=1; end
                    6'h14: begin pending_key[63:32]<=w_data; written[1]<=1; end
                    6'h18: begin pending_key[95:64]<=w_data; written[2]<=1; end
                    6'h1c: begin pending_key[127:96]<=w_data; written[3]<=1; end
                    6'h24: begin pending_session[31:0]<=w_data; written[4]<=1; end
                    6'h28: begin pending_session[63:32]<=w_data; written[5]<=1; end
                    6'h20: if (!commit_ok) response<=2'b10;
                    default: response<=2'b10;
                endcase
            end
            if (commit_write && commit_ok) begin
                active_key<=pending_key; active_session<=pending_session;
                current_epoch<=w_data[0]; keys_valid<=1; written<=0;
                have_seq<=0; settle_count<=0; state<=SETTLE;
            end else if ((state==RECEIVE || state==DROP) && timeout_count>=FRAME_TIMEOUT
                         && !(s_axis_tvalid && s_axis_tready)) begin
                plaintext_buffer<=0; ciphertext_buffer<=0; received_tag<=0;
                if (state!=DROP) auth_error_cnt<=auth_error_cnt+1;
                state<=DROP; timeout_count<=0; // await an explicit TLAST to resync
            end else begin
                if (state==RECEIVE || state==DROP) timeout_count<=timeout_count+1;
                else timeout_count<=0;
                case (state)
                    SETTLE: if (settle_count==15) state<=HEADER; else settle_count<=settle_count+1;
                    HEADER: if (s_axis_tvalid && s_axis_tready) begin
                        frame_header<=s_axis_tdata; word_count<=0;
                        ciphertext_buffer<=0; received_tag<=0; plaintext_buffer<=0;
                        header_ok<=s_axis_tdata[0]==current_epoch &&
                            (!have_seq || {1'b0,s_axis_tdata[31:1]}>last_seq);
                        if (s_axis_tlast) auth_error_cnt<=auth_error_cnt+1;
                        else state<=RECEIVE;
                    end
                    RECEIVE: if (s_axis_tvalid && s_axis_tready) begin
                        timeout_count<=0;
                        if (word_count<4) ciphertext_buffer<={ciphertext_buffer[95:0],s_axis_tdata};
                        else received_tag<={received_tag[95:0],s_axis_tdata};
                        if (s_axis_tlast && word_count!=7) begin
                            state<=HEADER; plaintext_buffer<=0; auth_error_cnt<=auth_error_cnt+1;
                        end else if (word_count==7) begin
                            if (!s_axis_tlast) begin state<=DROP; auth_error_cnt<=auth_error_cnt+1; end
                            else begin operation<=0; state<=PREP; end
                        end else word_count<=word_count+1;
                    end
                    PREP: if (!aes_done) begin
                        case (operation)
                            0: aes_input<={8'h02,nonce,24'd1};
                            1: aes_input<={8'h7a,nonce,24'd16};
                            2: aes_input<=expected_tag ^ {16'h0004,frame_header,80'd0};
                            3: aes_input<=expected_tag ^ plaintext_buffer;
                            4: aes_input<={8'h02,nonce,24'd0};
                        endcase
                        state<=LAUNCH;
                    end
                    LAUNCH: begin aes_start<=1; state<=WAIT_AES; end
                    WAIT_AES: if (aes_done) begin
                        case (operation)
                            0: plaintext_buffer<=ciphertext_buffer ^ aes_output;
                            1,2,3: expected_tag<=aes_output;
                            4: expected_tag<=expected_tag ^ aes_output;
                        endcase
                        if (operation==4) state<=VERIFY;
                        else begin operation<=operation+1; state<=PREP; end
                    end
                    VERIFY: begin
                        ciphertext_buffer<=0; received_tag<=0; expected_tag<=0;
                        if (header_ok && !(|(received_tag ^ expected_tag))) begin
                            state<=RELEASE; sample_count<=0; auth_ok_cnt<=auth_ok_cnt+1;
                            last_seq<={1'b0,frame_header[31:1]}; have_seq<=1;
                        end else begin
                            plaintext_buffer<=0; state<=HEADER; auth_error_cnt<=auth_error_cnt+1;
                        end
                    end
                    RELEASE: if (m_axis_tready) begin
                        if (sample_count==31) begin state<=HEADER; plaintext_buffer<=0; end
                        else sample_count<=sample_count+1;
                    end
                    DROP: if (s_axis_tvalid && s_axis_tready && s_axis_tlast) begin state<=HEADER; timeout_count<=0; end
                    default: state<=HEADER;
                endcase
            end
        end
    end
endmodule
