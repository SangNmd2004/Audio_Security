`timescale 1ns/1ps
// V3 CCM gate. Pending key is promoted only by a verified new-epoch frame.
module loopback_rx_wrapper_v3 #(
 parameter DMA_DATA_WIDTH=32,FRAME_TIMEOUT=100000,PENDING_TIMEOUT=20000000
)(
 input wire aclk,aresetn,
 input wire [5:0] s_axi_lite_awaddr,input wire s_axi_lite_awvalid,output wire s_axi_lite_awready,
 input wire [31:0] s_axi_lite_wdata,input wire [3:0] s_axi_lite_wstrb,
 input wire s_axi_lite_wvalid,output wire s_axi_lite_wready,
 output wire [1:0] s_axi_lite_bresp,output wire s_axi_lite_bvalid,input wire s_axi_lite_bready,
 input wire [5:0] s_axi_lite_araddr,input wire s_axi_lite_arvalid,output wire s_axi_lite_arready,
 output wire [31:0] s_axi_lite_rdata,output wire [1:0] s_axi_lite_rresp,
 output wire s_axi_lite_rvalid,input wire s_axi_lite_rready,
 input wire [DMA_DATA_WIDTH-1:0] s_axis_tdata,input wire s_axis_tvalid,
 output wire s_axis_tready,input wire s_axis_tlast,
 output wire [DMA_DATA_WIDTH-1:0] m_axis_tdata,output wire m_axis_tvalid,input wire m_axis_tready
);
 localparam HEADER=0,SEQ=1,SLOT=2,RECEIVE=3,PREP=4,START=5,WAIT_AES=6,
            VERIFY=7,RELEASE=8,DROP=9;
 reg [3:0] state;
 reg [127:0] pending_key,active_key,frame_key;
 reg [63:0] pending_session,session;
 reg [31:0] pending_epoch,pending_target,epoch,last_seq,last_slot;
 reg [31:0] pending_age,pending_timeout,timeout_count;
 reg [31:0] frame_epoch,frame_seq,frame_slot;
 reg [7:0] written;
 reg keys_valid,pending_valid,have_seq,fatal,have_session,header_ok,using_pending;
 reg [3:0] word_count;
 reg [4:0] sample_count;
 reg [2:0] operation;
 reg [127:0] ciphertext,plaintext,received_tag,expected_tag,aes_input;
 reg aes_start;wire [127:0] aes_output;wire aes_done;
 (* mark_debug="true" *) reg [31:0] auth_ok_cnt,auth_error_cnt;
 wire wr_fire;wire [5:0] wa,ra;wire [31:0] wd;wire [3:0] ws;
 reg wr_error;reg [31:0] rd;
 wire full=(written==8'hff);
 wire init_ok=!keys_valid && !pending_valid && state==HEADER && full &&
              pending_epoch==1 && pending_target==0 && pending_session!=0 &&
              (!have_session || pending_session!=session);
 wire arm_ok=keys_valid && !pending_valid && !fatal && full && epoch!=32'hffffffff &&
             pending_epoch==epoch+1 && pending_session==session && pending_key!=active_key &&
             pending_target>last_slot;
 wire take=s_axis_tvalid && s_axis_tready;
 wire fragmented=(state==SEQ || state==SLOT || state==RECEIVE || state==DROP);
 wire pending_expired=pending_valid && pending_age>=pending_timeout;
 wire [95:0] nonce={session,frame_seq};
 rekey_v3_axi bus(aclk,aresetn,s_axi_lite_awaddr,s_axi_lite_awvalid,s_axi_lite_awready,
  s_axi_lite_wdata,s_axi_lite_wstrb,s_axi_lite_wvalid,s_axi_lite_wready,
  s_axi_lite_bresp,s_axi_lite_bvalid,s_axi_lite_bready,s_axi_lite_araddr,s_axi_lite_arvalid,
  s_axi_lite_arready,s_axi_lite_rdata,s_axi_lite_rresp,s_axi_lite_rvalid,s_axi_lite_rready,
  wr_fire,wa,wd,ws,wr_error,ra,rd,1'b0);
 aes_top enc_core(aclk,aresetn,aes_start,aes_input,frame_key,aes_output,aes_done);
 assign s_axis_tready=keys_valid && !pending_expired &&
   ((state==HEADER && !(wr_fire && wa==4)) || fragmented);
 assign m_axis_tvalid=(state==RELEASE);
 assign m_axis_tdata=(state==RELEASE)?{28'd0,plaintext[(127-sample_count*4)-:4]}:32'd0;
 always @* begin
  wr_error=pending_valid;
  if(!pending_valid)case(wa)
   6'h04:case(wd)
    1:wr_error=!init_ok;
    2:wr_error=!arm_ok;
    4:wr_error=0;
    default:wr_error=1;
   endcase
   6'h0c:wr_error=wd<256;
   6'h10,6'h14,6'h18,6'h1c,6'h30,6'h34,6'h38,6'h3c:wr_error=0;
   default:wr_error=1;
  endcase
  if(wa==4 && wd==4)wr_error=0;
  rd=0;
  case(ra)
   0:rd=32'h53454333;
   4:rd={27'd0,(state!=HEADER),have_seq,fatal,pending_valid,keys_valid};
   8:rd=epoch;
   12:rd=last_slot;
   32:rd=auth_ok_cnt;
   36:rd=auth_error_cnt;
   40:rd=last_seq;
   44:rd=pending_age;
   56:rd=pending_epoch;
   60:rd=pending_target;
  endcase
 end
 always @(posedge aclk)begin
  if(!aresetn)begin
   state<=HEADER;pending_key<=0;active_key<=0;frame_key<=0;pending_session<=0;session<=0;
   pending_epoch<=0;pending_target<=0;epoch<=0;last_seq<=0;last_slot<=0;
   pending_age<=0;pending_timeout<=PENDING_TIMEOUT;timeout_count<=0;written<=0;
   keys_valid<=0;pending_valid<=0;have_seq<=0;fatal<=0;have_session<=0;header_ok<=0;using_pending<=0;
   frame_epoch<=0;frame_seq<=0;frame_slot<=0;word_count<=0;sample_count<=0;operation<=0;
   ciphertext<=0;plaintext<=0;received_tag<=0;expected_tag<=0;aes_input<=0;aes_start<=0;
   auth_ok_cnt<=0;auth_error_cnt<=0;
  end else begin
   aes_start<=0;
   if(wr_fire && !wr_error)case(wa)
    6'h10,6'h14,6'h18,6'h1c:begin pending_key[wa[3:2]*32+:32]<=wd;written[wa[3:2]]<=1;end
    6'h30:begin pending_session[31:0]<=wd;written[4]<=1;end
    6'h34:begin pending_session[63:32]<=wd;written[5]<=1;end
    6'h38:begin pending_epoch<=wd;written[6]<=1;end
    6'h3c:begin pending_target<=wd;written[7]<=1;end
    6'h0c:pending_timeout<=wd;
    6'h04:case(wd)
     1:begin
      active_key<=pending_key;session<=pending_session;epoch<=1;keys_valid<=1;have_session<=1;
      written<=0;fatal<=0;have_seq<=0;last_seq<=0;last_slot<=0;pending_age<=0;
     end
     2:begin pending_valid<=1;pending_age<=0;end
    endcase
   endcase
   if(pending_valid)pending_age<=pending_age+1;
   if(pending_expired)begin
    keys_valid<=0;pending_valid<=0;fatal<=1;active_key<=0;pending_key<=0;frame_key<=0;
    ciphertext<=0;received_tag<=0;expected_tag<=0;written<=0;auth_error_cnt<=auth_error_cnt+1;
    // A frame authenticated BEFORE expiry must drain without corrupting its samples.
    if(state!=RELEASE)begin plaintext<=0;state<=HEADER;end
    else if(m_axis_tready)begin
     if(sample_count==31)begin state<=HEADER;plaintext<=0;end else sample_count<=sample_count+1;
    end
   end else if(fragmented && timeout_count>=FRAME_TIMEOUT && !take)begin
    plaintext<=0;ciphertext<=0;received_tag<=0;frame_key<=0;state<=DROP;timeout_count<=0;
    if(state!=DROP)auth_error_cnt<=auth_error_cnt+1;
   end else begin
    if(fragmented)timeout_count<=take?0:timeout_count+1;else timeout_count<=0;
    case(state)
     HEADER:if(take)begin
      frame_epoch<=s_axis_tdata;ciphertext<=0;plaintext<=0;received_tag<=0;
      using_pending<=pending_valid && s_axis_tdata==pending_epoch;
      frame_key<=(pending_valid && s_axis_tdata==pending_epoch)?pending_key:active_key;
      header_ok<=(s_axis_tdata==epoch || (pending_valid && s_axis_tdata==pending_epoch));
      if(s_axis_tlast)auth_error_cnt<=auth_error_cnt+1;else state<=SEQ;
     end
     SEQ:if(take)begin
      frame_seq<=s_axis_tdata;header_ok<=header_ok && (!have_seq || s_axis_tdata>last_seq);
      if(s_axis_tlast)begin state<=HEADER;auth_error_cnt<=auth_error_cnt+1;end else state<=SLOT;
     end
     SLOT:if(take)begin
      frame_slot<=s_axis_tdata;word_count<=0;
      header_ok<=header_ok && (!have_seq || s_axis_tdata>=last_slot) &&
        (!using_pending || s_axis_tdata>=pending_target) &&
        (!(pending_valid && !using_pending) || s_axis_tdata<pending_target);
      if(s_axis_tlast)begin state<=HEADER;auth_error_cnt<=auth_error_cnt+1;end else state<=RECEIVE;
     end
     RECEIVE:if(take)begin
      if(word_count<4)ciphertext<={ciphertext[95:0],s_axis_tdata};
      else received_tag<={received_tag[95:0],s_axis_tdata};
      if(s_axis_tlast && word_count!=7)begin state<=HEADER;auth_error_cnt<=auth_error_cnt+1;end
      else if(word_count==7)begin
       if(!s_axis_tlast)begin state<=DROP;auth_error_cnt<=auth_error_cnt+1;end
       else begin operation<=0;state<=PREP;end
      end else word_count<=word_count+1;
     end
     PREP:if(!aes_done)begin
      case(operation)
       0:aes_input<={8'h02,nonce,24'd1};
       1:aes_input<={8'h7a,nonce,24'd16};
       2:aes_input<=expected_tag^{16'h000c,frame_epoch,frame_seq,frame_slot,16'd0};
       3:aes_input<=expected_tag^plaintext;
       4:aes_input<={8'h02,nonce,24'd0};
      endcase
      state<=START;
     end
     START:begin aes_start<=1;state<=WAIT_AES;end
     WAIT_AES:if(aes_done)begin
      case(operation)
       0:plaintext<=ciphertext^aes_output;
       1,2,3:expected_tag<=aes_output;
       4:expected_tag<=expected_tag^aes_output;
      endcase
      if(operation==4)state<=VERIFY;else begin operation<=operation+1;state<=PREP;end
     end
     VERIFY:begin
      ciphertext<=0;received_tag<=0;expected_tag<=0;
      if(header_ok && !(|(received_tag^expected_tag)))begin
       state<=RELEASE;sample_count<=0;auth_ok_cnt<=auth_ok_cnt+1;
       have_seq<=1;last_seq<=frame_seq;last_slot<=frame_slot;
       if(using_pending)begin
        active_key<=pending_key;epoch<=pending_epoch;pending_key<=0;pending_valid<=0;
        written<=0;pending_age<=0;
       end
      end else begin plaintext<=0;frame_key<=0;state<=HEADER;auth_error_cnt<=auth_error_cnt+1;end
     end
     RELEASE:if(m_axis_tready)begin
      if(sample_count==31)begin state<=HEADER;plaintext<=0;frame_key<=0;end
      else sample_count<=sample_count+1;
     end
     DROP:if(take && s_axis_tlast)begin state<=HEADER;timeout_count<=0;end
     default:state<=HEADER;
    endcase
   end
   // Only explicit abort may discard an already authenticated stalled frame.
   if(wr_fire && !wr_error && wa==4 && wd==4)begin
    keys_valid<=0;pending_valid<=0;active_key<=0;frame_key<=0;pending_key<=0;
    pending_session<=0;written<=0;pending_age<=0;state<=HEADER;
    plaintext<=0;ciphertext<=0;received_tag<=0;expected_tag<=0;aes_input<=0;aes_start<=0;
   end
  end
 end
endmodule
