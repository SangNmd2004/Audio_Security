// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Tue Sep 22 18:45:24 2026
// Host        : Admin-PC running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top design_1_aes_decrypt_stream_w_0_0 -prefix
//               design_1_aes_decrypt_stream_w_0_0_ design_1_aes_decrypt_stream_w_0_0_stub.v
// Design      : design_1_aes_decrypt_stream_w_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "aes_decrypt_stream_wrapper,Vivado 2020.2" *)
module design_1_aes_decrypt_stream_w_0_0(aclk, aresetn, s_axi_lite_wdata, 
  s_axi_lite_wstrb, s_axi_lite_wvalid, s_axi_lite_awaddr, s_axi_lite_awready, 
  s_axi_lite_awvalid, s_axi_lite_wready, s_axi_lite_bvalid, s_axi_lite_bready, 
  s_axi_lite_bresp, s_axis_tdata, s_axis_tvalid, s_axis_tready, m_axis_tdata, m_axis_tvalid, 
  m_axis_tready, m_axis_tlast)
/* synthesis syn_black_box black_box_pad_pin="aclk,aresetn,s_axi_lite_wdata[31:0],s_axi_lite_wstrb[3:0],s_axi_lite_wvalid,s_axi_lite_awaddr[3:0],s_axi_lite_awready,s_axi_lite_awvalid,s_axi_lite_wready,s_axi_lite_bvalid,s_axi_lite_bready,s_axi_lite_bresp[1:0],s_axis_tdata[31:0],s_axis_tvalid,s_axis_tready,m_axis_tdata[31:0],m_axis_tvalid,m_axis_tready,m_axis_tlast" */;
  input aclk;
  input aresetn;
  input [31:0]s_axi_lite_wdata;
  input [3:0]s_axi_lite_wstrb;
  input s_axi_lite_wvalid;
  input [3:0]s_axi_lite_awaddr;
  output s_axi_lite_awready;
  input s_axi_lite_awvalid;
  output s_axi_lite_wready;
  output s_axi_lite_bvalid;
  input s_axi_lite_bready;
  output [1:0]s_axi_lite_bresp;
  input [31:0]s_axis_tdata;
  input s_axis_tvalid;
  output s_axis_tready;
  output [31:0]m_axis_tdata;
  output m_axis_tvalid;
  input m_axis_tready;
  output m_axis_tlast;
endmodule
