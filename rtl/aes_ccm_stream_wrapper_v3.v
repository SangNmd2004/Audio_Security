`timescale 1ns/1ps
// V3: authenticated epoch/seq_counter/slot; nonce=session64||sequence32.
module aes_ccm_stream_wrapper_v3 #(
 parameter DMA_DATA_WIDTH=32, INPUT_AUDIO_WIDTH=4, SAMPLES_PER_BLOCK=32,
 parameter HOP_TIMER_MAX=20000
)(
 input wire aclk,aresetn,
 input wire [5:0] s_axi_lite_awaddr,input wire s_axi_lite_awvalid,output wire s_axi_lite_awready,
 input wire [31:0] s_axi_lite_wdata,input wire [3:0] s_axi_lite_wstrb,
 input wire s_axi_lite_wvalid,output wire s_axi_lite_wready,
 output wire [1:0] s_axi_lite_bresp,output wire s_axi_lite_bvalid,input wire s_axi_lite_bready,
 input wire [5:0] s_axi_lite_araddr,input wire s_axi_lite_arvalid,output wire s_axi_lite_arready,
 output wire [31:0] s_axi_lite_rdata,output wire [1:0] s_axi_lite_rresp,
 output wire s_axi_lite_rvalid,input wire s_axi_lite_rready,
 input wire [DMA_DATA_WIDTH-1:0] s_axis_tdata,input wire s_axis_tvalid,output wire s_axis_tready,
 output wire [DMA_DATA_WIDTH-1:0] m_axis_tdata,output wire m_axis_tvalid,
 input wire m_axis_tready,output wire m_axis_tlast,
 output reg [5:0] hop_index,output reg hop_valid,
 // Passive metadata: the epoch/slot latched for this completed PRF request.
 output reg [31:0] hop_epoch_observed,hop_slot_observed
);
 localparam IDLE=0,PACK=1,PREP=2,START=3,WAIT_AES=4,SEND=5;
 reg [2:0] state,operation;
 reg [127:0] pending_enc,pending_hop,active_enc,active_hop,frame_key;
 reg [63:0] pending_session,session;
 reg [31:0] pending_epoch,pending_target,epoch,slot_now,timer,period,seq_counter;
 reg [31:0] frame_epoch,frame_seq,frame_slot;
 reg [11:0] written;
 reg keys_valid,armed,exhausted,fatal,have_session;
 reg [5:0] count;
 reg [3:0] out_word;
 reg [127:0] payload,ciphertext,tag,aes_input;
 reg aes_start;
 wire [127:0] aes_output;wire aes_done;
 reg [1:0] hop_state;
 reg [4:0] hop_delay;
 reg [127:0] hop_key,hop_input;
 reg hop_start;
 wire [127:0] hop_output;wire hop_done;
 wire wr_fire;wire [5:0] wa,ra;wire [31:0] wd;wire [3:0] ws;
 reg wr_error;reg [31:0] rd;
 wire full=(written==12'hfff);
 wire distinct=(pending_enc!=pending_hop);
 wire init_ok=!keys_valid && !armed && state==IDLE && full && distinct &&
              pending_epoch==1 && pending_target==0 && pending_session!=0 &&
              (!have_session || pending_session!=session);
 wire arm_ok=keys_valid && !armed && !exhausted && !fatal && full && distinct &&
             epoch!=32'hffffffff && pending_epoch==epoch+1 && pending_session==session &&
             pending_enc!=active_enc && pending_hop!=active_hop &&
             slot_now<32'hfffffffe && pending_target>slot_now && pending_target-slot_now>=2;
 wire tick=keys_valid && !fatal && timer>=period;
 wire switching=tick && armed && slot_now+1==pending_target;
 wire [95:0] nonce={session,frame_seq};
 rekey_v3_axi bus(aclk,aresetn,s_axi_lite_awaddr,s_axi_lite_awvalid,s_axi_lite_awready,
  s_axi_lite_wdata,s_axi_lite_wstrb,s_axi_lite_wvalid,s_axi_lite_wready,
  s_axi_lite_bresp,s_axi_lite_bvalid,s_axi_lite_bready,s_axi_lite_araddr,s_axi_lite_arvalid,
  s_axi_lite_arready,s_axi_lite_rdata,s_axi_lite_rresp,s_axi_lite_rvalid,s_axi_lite_rready,
  wr_fire,wa,wd,ws,wr_error,ra,rd,1'b0);
 aes_top enc_core(aclk,aresetn,aes_start,aes_input,frame_key,aes_output,aes_done);
 aes_top hop_core(aclk,aresetn,hop_start,hop_input,hop_key,hop_output,hop_done);
 assign s_axis_tready=(state==PACK) && keys_valid && !fatal;
 assign m_axis_tvalid=(state==SEND);
 assign m_axis_tlast=(state==SEND && out_word==10);
 assign m_axis_tdata=out_word==0?frame_epoch:out_word==1?frame_seq:out_word==2?frame_slot:
     out_word<=6?(ciphertext>>((6-out_word)*32)):(tag>>((10-out_word)*32));
 always @* begin
  wr_error=armed;
  if(!armed)case(wa)
   6'h04:case(wd)
    1:wr_error=!init_ok;
    2:wr_error=!arm_ok;
    4:wr_error=0;
    default:wr_error=1;
   endcase
   6'h0c:wr_error=keys_valid || wd<64;
   6'h10,6'h14,6'h18,6'h1c,6'h20,6'h24,6'h28,6'h2c,6'h30,6'h34,6'h38,6'h3c:wr_error=0;
   default:wr_error=1;
  endcase
  if(wa==4 && wd==4)wr_error=0;
  rd=0;
  case(ra)
   0:rd=32'h53454333;
   4:rd={27'd0,(state!=IDLE),1'b0,(exhausted||fatal),armed,keys_valid};
   8:rd=epoch;
   12:rd=slot_now;
   56:rd=pending_epoch;
   60:rd=pending_target;
  endcase
 end
 always @(posedge aclk) begin
  if(!aresetn)begin
   pending_enc<=0;pending_hop<=0;active_enc<=0;active_hop<=0;frame_key<=0;
   pending_session<=0;session<=0;pending_epoch<=0;pending_target<=0;epoch<=0;
   slot_now<=0;timer<=0;period<=HOP_TIMER_MAX;seq_counter<=0;written<=0;
   keys_valid<=0;armed<=0;exhausted<=0;fatal<=0;have_session<=0;
   state<=IDLE;operation<=0;count<=0;out_word<=0;
   frame_epoch<=0;frame_seq<=0;frame_slot<=0;payload<=0;ciphertext<=0;tag<=0;
   aes_input<=0;aes_start<=0;hop_state<=0;hop_delay<=0;hop_key<=0;hop_input<=0;
   hop_start<=0;hop_index<=0;hop_valid<=0;
   hop_epoch_observed<=0;hop_slot_observed<=0;
  end else begin
   aes_start<=0;hop_start<=0;hop_valid<=0;
   if(wr_fire && !wr_error)begin
    case(wa)
     6'h10,6'h14,6'h18,6'h1c:begin pending_enc[wa[3:2]*32+:32]<=wd;written[wa[3:2]]<=1;end
     6'h20,6'h24,6'h28,6'h2c:begin pending_hop[wa[3:2]*32+:32]<=wd;written[4+wa[3:2]]<=1;end
     6'h30:begin pending_session[31:0]<=wd;written[8]<=1;end
     6'h34:begin pending_session[63:32]<=wd;written[9]<=1;end
     6'h38:begin pending_epoch<=wd;written[10]<=1;end
     6'h3c:begin pending_target<=wd;written[11]<=1;end
     6'h0c:period<=wd;
     6'h04:case(wd)
      1:begin
       active_enc<=pending_enc;active_hop<=pending_hop;session<=pending_session;
       epoch<=1;keys_valid<=1;have_session<=1;seq_counter<=0;slot_now<=0;timer<=0;
       exhausted<=0;fatal<=0;written<=0;
       hop_key<=pending_hop;hop_input<={8'h80,24'd0,32'd1,64'd0};hop_state<=1;hop_delay<=0;
      end
      2:armed<=1;
     endcase
    endcase
   end
   if(keys_valid && !fatal && !(wr_fire && wa==4 && wd==4 && !wr_error))begin
    if(tick)begin
     timer<=0;
     if(slot_now==32'hffffffff || hop_state!=0)fatal<=1;
     else begin
      slot_now<=slot_now+1;hop_delay<=0;hop_state<=1;
      hop_key<=switching?pending_hop:active_hop;
      hop_input<={8'h80,24'd0,(switching?pending_epoch:epoch),(slot_now+32'd1),32'd0};
      if(switching)begin
       active_enc<=pending_enc;active_hop<=pending_hop;epoch<=pending_epoch;armed<=0;written<=0;
      end
     end
    end else timer<=timer+1;
   end
   case(hop_state)
    1:if(hop_delay==15)begin hop_state<=2;hop_start<=1;end else hop_delay<=hop_delay+1;
    2:if(hop_done)begin
     hop_index<=hop_output[5:0];hop_valid<=1;hop_state<=0;
     hop_epoch_observed<=hop_input[95:64];hop_slot_observed<=hop_input[63:32];
    end
   endcase
   case(state)
    IDLE:if(keys_valid && !fatal && !exhausted && s_axis_tvalid && !(wr_fire && wa==4))begin
     frame_key<=active_enc;frame_epoch<=epoch;frame_seq<=seq_counter;frame_slot<=slot_now;
     count<=0;payload<=0;state<=PACK;
    end
    PACK:if(s_axis_tvalid && s_axis_tready)begin
     payload<={payload[123:0],s_axis_tdata[3:0]};
     if(count==31)begin operation<=0;state<=PREP;end else count<=count+1;
    end
    PREP:if(!aes_done)begin
     case(operation)
      0:aes_input<={8'h7a,nonce,24'd16};
      1:aes_input<=tag^{16'h000c,frame_epoch,frame_seq,frame_slot,16'd0};
      2:aes_input<=tag^payload;
      3:aes_input<={8'h02,nonce,24'd0};
      4:aes_input<={8'h02,nonce,24'd1};
     endcase
     state<=START;
    end
    START:begin aes_start<=1;state<=WAIT_AES;end
    WAIT_AES:if(aes_done)begin
     case(operation)
      0,1,2:tag<=aes_output;
      3:tag<=tag^aes_output;
      4:ciphertext<=payload^aes_output;
     endcase
     if(operation==4)begin out_word<=0;state<=SEND;end
     else begin operation<=operation+1;state<=PREP;end
    end
    SEND:if(m_axis_tready)begin
     if(out_word==10)begin
      state<=IDLE;payload<=0;frame_key<=0;
      if(seq_counter==32'hffffffff)exhausted<=1;else seq_counter<=seq_counter+1;
     end else out_word<=out_word+1;
    end
    default:state<=IDLE;
   endcase
   // Explicit abort has final priority over timer, AES completion and AXIS FSM.
   // Keep last session/sequence: CLEAR cannot reopen a nonce namespace.
   if(wr_fire && !wr_error && wa==4 && wd==4)begin
    keys_valid<=0;armed<=0;active_enc<=0;active_hop<=0;frame_key<=0;hop_key<=0;
    pending_enc<=0;pending_hop<=0;pending_session<=0;written<=0;
    payload<=0;ciphertext<=0;tag<=0;aes_input<=0;hop_input<=0;
    state<=IDLE;hop_state<=0;aes_start<=0;hop_start<=0;hop_valid<=0;hop_index<=0;
    hop_epoch_observed<=0;hop_slot_observed<=0;
   end
  end
 end
endmodule
