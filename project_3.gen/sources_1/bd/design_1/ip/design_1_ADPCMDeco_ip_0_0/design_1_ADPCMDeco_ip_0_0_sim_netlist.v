// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Tue Sep 22 19:45:55 2026
// Host        : Admin-PC running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/XilinxProjects/project_3/project_3.gen/sources_1/bd/design_1/ip/design_1_ADPCMDeco_ip_0_0/design_1_ADPCMDeco_ip_0_0_sim_netlist.v
// Design      : design_1_ADPCMDeco_ip_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_ADPCMDeco_ip_0_0,ADPCMDeco_ip,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "package_project" *) 
(* x_core_info = "ADPCMDeco_ip,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module design_1_ADPCMDeco_ip_0_0
   (IPCORE_CLK,
    IPCORE_RESETN,
    AXI4_Stream_Master_TREADY,
    AXI4_Stream_Slave_TDATA,
    AXI4_Stream_Slave_TVALID,
    AXI4_Lite_ACLK,
    AXI4_Lite_ARESETN,
    AXI4_Lite_AWADDR,
    AXI4_Lite_AWVALID,
    AXI4_Lite_WDATA,
    AXI4_Lite_WSTRB,
    AXI4_Lite_WVALID,
    AXI4_Lite_BREADY,
    AXI4_Lite_ARADDR,
    AXI4_Lite_ARVALID,
    AXI4_Lite_RREADY,
    AXI4_Stream_Master_TDATA,
    AXI4_Stream_Master_TVALID,
    AXI4_Stream_Master_TLAST,
    AXI4_Stream_Slave_TREADY,
    AXI4_Lite_AWREADY,
    AXI4_Lite_WREADY,
    AXI4_Lite_BRESP,
    AXI4_Lite_BVALID,
    AXI4_Lite_ARREADY,
    AXI4_Lite_RDATA,
    AXI4_Lite_RRESP,
    AXI4_Lite_RVALID);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 IPCORE_CLK CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME IPCORE_CLK, ASSOCIATED_RESET IPCORE_RESETN, ASSOCIATED_BUSIF AXI4_Stream_Master:AXI4_Stream_Slave, FREQ_HZ 20000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input IPCORE_CLK;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 IPCORE_RESETN RST" *) (* x_interface_parameter = "XIL_INTERFACENAME IPCORE_RESETN, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input IPCORE_RESETN;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 AXI4_Stream_Master TREADY" *) (* x_interface_parameter = "XIL_INTERFACENAME AXI4_Stream_Master, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 20000000, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0" *) input AXI4_Stream_Master_TREADY;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 AXI4_Stream_Slave TDATA" *) (* x_interface_parameter = "XIL_INTERFACENAME AXI4_Stream_Slave, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 20000000, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0" *) input [31:0]AXI4_Stream_Slave_TDATA;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 AXI4_Stream_Slave TVALID" *) input AXI4_Stream_Slave_TVALID;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 AXI4_Lite_signal_clock CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME AXI4_Lite_signal_clock, ASSOCIATED_BUSIF AXI4_Lite, ASSOCIATED_RESET AXI4_Lite_ARESETN:AXI4_Lite_signal_reset, FREQ_HZ 20000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input AXI4_Lite_ACLK;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 AXI4_Lite_signal_reset RST" *) (* x_interface_parameter = "XIL_INTERFACENAME AXI4_Lite_signal_reset, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input AXI4_Lite_ARESETN;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 AXI4_Lite AWADDR" *) (* x_interface_parameter = "XIL_INTERFACENAME AXI4_Lite, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 20000000, ID_WIDTH 0, ADDR_WIDTH 16, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [15:0]AXI4_Lite_AWADDR;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 AXI4_Lite AWVALID" *) input AXI4_Lite_AWVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 AXI4_Lite WDATA" *) input [31:0]AXI4_Lite_WDATA;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 AXI4_Lite WSTRB" *) input [3:0]AXI4_Lite_WSTRB;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 AXI4_Lite WVALID" *) input AXI4_Lite_WVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 AXI4_Lite BREADY" *) input AXI4_Lite_BREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 AXI4_Lite ARADDR" *) input [15:0]AXI4_Lite_ARADDR;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 AXI4_Lite ARVALID" *) input AXI4_Lite_ARVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 AXI4_Lite RREADY" *) input AXI4_Lite_RREADY;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 AXI4_Stream_Master TDATA" *) output [31:0]AXI4_Stream_Master_TDATA;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 AXI4_Stream_Master TVALID" *) output AXI4_Stream_Master_TVALID;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 AXI4_Stream_Master TLAST" *) output AXI4_Stream_Master_TLAST;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 AXI4_Stream_Slave TREADY" *) output AXI4_Stream_Slave_TREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 AXI4_Lite AWREADY" *) output AXI4_Lite_AWREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 AXI4_Lite WREADY" *) output AXI4_Lite_WREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 AXI4_Lite BRESP" *) output [1:0]AXI4_Lite_BRESP;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 AXI4_Lite BVALID" *) output AXI4_Lite_BVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 AXI4_Lite ARREADY" *) output AXI4_Lite_ARREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 AXI4_Lite RDATA" *) output [31:0]AXI4_Lite_RDATA;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 AXI4_Lite RRESP" *) output [1:0]AXI4_Lite_RRESP;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 AXI4_Lite RVALID" *) output AXI4_Lite_RVALID;

  wire \<const0> ;
  wire AXI4_Lite_ACLK;
  wire [15:0]AXI4_Lite_ARADDR;
  wire AXI4_Lite_ARESETN;
  wire AXI4_Lite_ARREADY;
  wire AXI4_Lite_ARVALID;
  wire [15:0]AXI4_Lite_AWADDR;
  wire AXI4_Lite_AWREADY;
  wire AXI4_Lite_AWVALID;
  wire AXI4_Lite_BREADY;
  wire AXI4_Lite_BVALID;
  wire [31:0]AXI4_Lite_RDATA;
  wire AXI4_Lite_RREADY;
  wire AXI4_Lite_RVALID;
  wire [31:0]AXI4_Lite_WDATA;
  wire AXI4_Lite_WREADY;
  wire [3:0]AXI4_Lite_WSTRB;
  wire AXI4_Lite_WVALID;
  wire [31:0]AXI4_Stream_Master_TDATA;
  wire AXI4_Stream_Master_TLAST;
  wire AXI4_Stream_Master_TREADY;
  wire AXI4_Stream_Master_TVALID;
  wire [31:0]AXI4_Stream_Slave_TDATA;
  wire AXI4_Stream_Slave_TREADY;
  wire AXI4_Stream_Slave_TVALID;
  wire IPCORE_CLK;
  wire IPCORE_RESETN;
  wire \delayMatch_reg_reg[1]_i_1_n_0 ;
  wire dut_enable;
  wire reset;

  assign AXI4_Lite_BRESP[1] = \<const0> ;
  assign AXI4_Lite_BRESP[0] = \<const0> ;
  assign AXI4_Lite_RRESP[1] = \<const0> ;
  assign AXI4_Lite_RRESP[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip U0
       (.AXI4_Lite_ACLK(AXI4_Lite_ACLK),
        .AXI4_Lite_ARADDR(AXI4_Lite_ARADDR[8:2]),
        .AXI4_Lite_ARESETN(AXI4_Lite_ARESETN),
        .AXI4_Lite_ARREADY(AXI4_Lite_ARREADY),
        .AXI4_Lite_ARVALID(AXI4_Lite_ARVALID),
        .AXI4_Lite_AWADDR(AXI4_Lite_AWADDR[15:2]),
        .AXI4_Lite_AWREADY(AXI4_Lite_AWREADY),
        .AXI4_Lite_AWVALID(AXI4_Lite_AWVALID),
        .AXI4_Lite_BREADY(AXI4_Lite_BREADY),
        .AXI4_Lite_BVALID(AXI4_Lite_BVALID),
        .AXI4_Lite_RDATA(AXI4_Lite_RDATA),
        .AXI4_Lite_RREADY(AXI4_Lite_RREADY),
        .AXI4_Lite_RVALID(AXI4_Lite_RVALID),
        .AXI4_Lite_WDATA(AXI4_Lite_WDATA),
        .AXI4_Lite_WREADY(AXI4_Lite_WREADY),
        .AXI4_Lite_WSTRB(AXI4_Lite_WSTRB),
        .AXI4_Lite_WVALID(AXI4_Lite_WVALID),
        .AXI4_Stream_Master_TDATA(AXI4_Stream_Master_TDATA),
        .AXI4_Stream_Master_TLAST(AXI4_Stream_Master_TLAST),
        .AXI4_Stream_Master_TREADY(AXI4_Stream_Master_TREADY),
        .AXI4_Stream_Slave_TDATA(AXI4_Stream_Slave_TDATA[11:0]),
        .AXI4_Stream_Slave_TREADY(AXI4_Stream_Slave_TREADY),
        .AXI4_Stream_Slave_TVALID(AXI4_Stream_Slave_TVALID),
        .IPCORE_CLK(IPCORE_CLK),
        .IPCORE_RESETN(IPCORE_RESETN),
        .\delayMatch_reg_reg[1] (\delayMatch_reg_reg[1]_i_1_n_0 ),
        .dut_enable(dut_enable),
        .out_valid_reg(AXI4_Stream_Master_TVALID),
        .reset(reset));
  FDCE \delayMatch_reg_reg[1]_i_1 
       (.C(IPCORE_CLK),
        .CE(dut_enable),
        .CLR(reset),
        .D(1'b1),
        .Q(\delayMatch_reg_reg[1]_i_1_n_0 ));
endmodule

(* ORIG_REF_NAME = "ADPCMDeco_ip" *) 
module design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip
   (AXI4_Lite_ARREADY,
    AXI4_Lite_RVALID,
    AXI4_Lite_AWREADY,
    AXI4_Lite_BVALID,
    AXI4_Lite_WREADY,
    reset,
    dut_enable,
    AXI4_Lite_RDATA,
    out_valid_reg,
    AXI4_Stream_Master_TDATA,
    AXI4_Stream_Slave_TREADY,
    AXI4_Stream_Master_TLAST,
    AXI4_Stream_Master_TREADY,
    AXI4_Lite_AWVALID,
    \delayMatch_reg_reg[1] ,
    AXI4_Stream_Slave_TVALID,
    AXI4_Lite_ACLK,
    IPCORE_CLK,
    AXI4_Lite_AWADDR,
    AXI4_Lite_WDATA,
    AXI4_Stream_Slave_TDATA,
    AXI4_Lite_ARADDR,
    AXI4_Lite_WVALID,
    AXI4_Lite_BREADY,
    AXI4_Lite_WSTRB,
    AXI4_Lite_ARVALID,
    AXI4_Lite_RREADY,
    AXI4_Lite_ARESETN,
    IPCORE_RESETN);
  output AXI4_Lite_ARREADY;
  output AXI4_Lite_RVALID;
  output AXI4_Lite_AWREADY;
  output AXI4_Lite_BVALID;
  output AXI4_Lite_WREADY;
  output reset;
  output dut_enable;
  output [31:0]AXI4_Lite_RDATA;
  output out_valid_reg;
  output [31:0]AXI4_Stream_Master_TDATA;
  output AXI4_Stream_Slave_TREADY;
  output AXI4_Stream_Master_TLAST;
  input AXI4_Stream_Master_TREADY;
  input AXI4_Lite_AWVALID;
  input \delayMatch_reg_reg[1] ;
  input AXI4_Stream_Slave_TVALID;
  input AXI4_Lite_ACLK;
  input IPCORE_CLK;
  input [13:0]AXI4_Lite_AWADDR;
  input [31:0]AXI4_Lite_WDATA;
  input [11:0]AXI4_Stream_Slave_TDATA;
  input [6:0]AXI4_Lite_ARADDR;
  input AXI4_Lite_WVALID;
  input AXI4_Lite_BREADY;
  input [3:0]AXI4_Lite_WSTRB;
  input AXI4_Lite_ARVALID;
  input AXI4_Lite_RREADY;
  input AXI4_Lite_ARESETN;
  input IPCORE_RESETN;

  wire AXI4_Lite_ACLK;
  wire [6:0]AXI4_Lite_ARADDR;
  wire AXI4_Lite_ARESETN;
  wire AXI4_Lite_ARREADY;
  wire AXI4_Lite_ARVALID;
  wire [13:0]AXI4_Lite_AWADDR;
  wire AXI4_Lite_AWREADY;
  wire AXI4_Lite_AWVALID;
  wire AXI4_Lite_BREADY;
  wire AXI4_Lite_BVALID;
  wire [31:0]AXI4_Lite_RDATA;
  wire AXI4_Lite_RREADY;
  wire AXI4_Lite_RVALID;
  wire [31:0]AXI4_Lite_WDATA;
  wire AXI4_Lite_WREADY;
  wire [3:0]AXI4_Lite_WSTRB;
  wire AXI4_Lite_WVALID;
  wire [31:0]AXI4_Stream_Master_TDATA;
  wire AXI4_Stream_Master_TLAST;
  wire AXI4_Stream_Master_TREADY;
  wire [11:0]AXI4_Stream_Slave_TDATA;
  wire AXI4_Stream_Slave_TREADY;
  wire AXI4_Stream_Slave_TVALID;
  wire IPCORE_CLK;
  wire IPCORE_RESETN;
  wire In_rsvd;
  wire Push;
  wire [31:0]RESIZE0_in;
  wire [19:19]Switch_out1;
  wire auto_ready;
  wire [30:0]data_reg_packet_size_axi4_stream_master_1_1;
  wire \delayMatch_reg_reg[1] ;
  wire dut_enable;
  wire [31:20]in_rsvd;
  wire [31:20]in_rsvd_1;
  wire out_valid_reg;
  wire reset;
  wire reset_in;
  wire tlast_rel_out;
  wire u_ADPCMDeco_ip_axi4_stream_slave_inst_n_0;
  wire u_ADPCMDeco_ip_axi4_stream_slave_inst_n_1;
  wire u_ADPCMDeco_ip_axi4_stream_slave_inst_n_16;
  wire u_ADPCMDeco_ip_axi4_stream_slave_inst_n_17;
  wire u_ADPCMDeco_ip_axi4_stream_slave_inst_n_18;
  wire u_ADPCMDeco_ip_axi4_stream_slave_inst_n_19;
  wire u_ADPCMDeco_ip_axi4_stream_slave_inst_n_2;
  wire u_ADPCMDeco_ip_axi4_stream_slave_inst_n_20;
  wire u_ADPCMDeco_ip_axi4_stream_slave_inst_n_21;
  wire u_ADPCMDeco_ip_axi4_stream_slave_inst_n_22;
  wire u_ADPCMDeco_ip_axi4_stream_slave_inst_n_23;
  wire u_ADPCMDeco_ip_axi4_stream_slave_inst_n_3;
  wire u_ADPCMDeco_ip_axi4_stream_slave_inst_n_31;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_38;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_39;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_4;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_40;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_41;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_42;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_43;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_44;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_45;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_46;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_47;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_48;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_49;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_5;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_50;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_51;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_52;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_53;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_54;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_55;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_56;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_57;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_58;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_59;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_6;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_60;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_61;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_62;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_63;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_64;
  wire u_ADPCMDeco_ip_axi_lite_inst_n_65;
  wire u_ADPCMDeco_ip_dut_inst_n_45;
  wire u_ADPCMDeco_ip_dut_inst_n_47;
  wire u_ADPCMDeco_ip_dut_inst_n_48;
  wire u_ADPCMDeco_ip_dut_inst_n_49;
  wire \u_ADPCMDeco_ip_src_ADPCM_Decoder/Delay_out1 ;
  wire [52:52]\u_ADPCMDeco_ip_src_ADPCM_Decoder/Gain1_out1_1__1 ;
  wire \u_ADPCMDeco_ip_src_ADPCM_Decoder/stateControl_2 ;
  wire \u_ADPCMDeco_ip_src_ADPCM_Decoder/u_Step_Size_Adaptor1/Relational_Operator5_relop ;
  wire \u_ADPCMDeco_ip_src_ADPCM_Decoder/u_Step_Size_Adaptor1/p_0_in ;
  wire [30:0]wr_din;
  wire write_axi_enable;

  design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi4_stream_master u_ADPCMDeco_ip_axi4_stream_master_inst
       (.AXI4_Stream_Master_TDATA(AXI4_Stream_Master_TDATA),
        .AXI4_Stream_Master_TLAST(AXI4_Stream_Master_TLAST),
        .AXI4_Stream_Master_TREADY(AXI4_Stream_Master_TREADY),
        .CO(tlast_rel_out),
        .E(u_ADPCMDeco_ip_axi4_stream_slave_inst_n_31),
        .IPCORE_CLK(IPCORE_CLK),
        .In_rsvd(In_rsvd),
        .Push(Push),
        .Q(data_reg_packet_size_axi4_stream_master_1_1),
        .S({u_ADPCMDeco_ip_axi_lite_inst_n_62,u_ADPCMDeco_ip_axi_lite_inst_n_63,u_ADPCMDeco_ip_axi_lite_inst_n_64,u_ADPCMDeco_ip_axi_lite_inst_n_65}),
        .auto_ready(auto_ready),
        .auto_tlast0_carry__0_i_1_0({u_ADPCMDeco_ip_axi_lite_inst_n_42,u_ADPCMDeco_ip_axi_lite_inst_n_43,u_ADPCMDeco_ip_axi_lite_inst_n_44,u_ADPCMDeco_ip_axi_lite_inst_n_45}),
        .auto_tlast0_carry__0_i_3_0({u_ADPCMDeco_ip_axi_lite_inst_n_46,u_ADPCMDeco_ip_axi_lite_inst_n_47,u_ADPCMDeco_ip_axi_lite_inst_n_48,u_ADPCMDeco_ip_axi_lite_inst_n_49}),
        .auto_tlast0_carry__0_i_4_0({u_ADPCMDeco_ip_axi_lite_inst_n_50,u_ADPCMDeco_ip_axi_lite_inst_n_51,u_ADPCMDeco_ip_axi_lite_inst_n_52,u_ADPCMDeco_ip_axi_lite_inst_n_53}),
        .auto_tlast0_carry__1_i_2({u_ADPCMDeco_ip_axi_lite_inst_n_4,u_ADPCMDeco_ip_axi_lite_inst_n_5,u_ADPCMDeco_ip_axi_lite_inst_n_6}),
        .auto_tlast0_carry__1_i_3({u_ADPCMDeco_ip_axi_lite_inst_n_38,u_ADPCMDeco_ip_axi_lite_inst_n_39,u_ADPCMDeco_ip_axi_lite_inst_n_40,u_ADPCMDeco_ip_axi_lite_inst_n_41}),
        .auto_tlast0_carry_i_1_0({u_ADPCMDeco_ip_axi_lite_inst_n_54,u_ADPCMDeco_ip_axi_lite_inst_n_55,u_ADPCMDeco_ip_axi_lite_inst_n_56,u_ADPCMDeco_ip_axi_lite_inst_n_57}),
        .auto_tlast0_carry_i_3_0({u_ADPCMDeco_ip_axi_lite_inst_n_58,u_ADPCMDeco_ip_axi_lite_inst_n_59,u_ADPCMDeco_ip_axi_lite_inst_n_60,u_ADPCMDeco_ip_axi_lite_inst_n_61}),
        .\fifo_sample_count_reg[2] (reset),
        .out_valid_reg(out_valid_reg),
        .wr_din({\u_ADPCMDeco_ip_src_ADPCM_Decoder/Gain1_out1_1__1 ,wr_din}));
  design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi4_stream_slave u_ADPCMDeco_ip_axi4_stream_slave_inst
       (.A({\u_ADPCMDeco_ip_src_ADPCM_Decoder/u_Step_Size_Adaptor1/Relational_Operator5_relop ,Switch_out1}),
        .AXI4_Stream_Slave_TDATA(AXI4_Stream_Slave_TDATA),
        .AXI4_Stream_Slave_TREADY(AXI4_Stream_Slave_TREADY),
        .AXI4_Stream_Slave_TVALID(AXI4_Stream_Slave_TVALID),
        .CO(tlast_rel_out),
        .E(\u_ADPCMDeco_ip_src_ADPCM_Decoder/Delay_out1 ),
        .IPCORE_CLK(IPCORE_CLK),
        .In_rsvd(In_rsvd),
        .O({\u_ADPCMDeco_ip_src_ADPCM_Decoder/u_Step_Size_Adaptor1/p_0_in ,u_ADPCMDeco_ip_dut_inst_n_47}),
        .\Out_tmp_reg[3] ({u_ADPCMDeco_ip_axi4_stream_slave_inst_n_20,u_ADPCMDeco_ip_axi4_stream_slave_inst_n_21,u_ADPCMDeco_ip_axi4_stream_slave_inst_n_22,u_ADPCMDeco_ip_axi4_stream_slave_inst_n_23}),
        .\Out_tmp_reg[7] ({u_ADPCMDeco_ip_axi4_stream_slave_inst_n_16,u_ADPCMDeco_ip_axi4_stream_slave_inst_n_17,u_ADPCMDeco_ip_axi4_stream_slave_inst_n_18,u_ADPCMDeco_ip_axi4_stream_slave_inst_n_19}),
        .Product1_out1(u_ADPCMDeco_ip_dut_inst_n_49),
        .Product1_out1_0(u_ADPCMDeco_ip_dut_inst_n_48),
        .Product1_out1_1(u_ADPCMDeco_ip_dut_inst_n_45),
        .Push(Push),
        .Q(in_rsvd),
        .S({u_ADPCMDeco_ip_axi4_stream_slave_inst_n_0,u_ADPCMDeco_ip_axi4_stream_slave_inst_n_1,u_ADPCMDeco_ip_axi4_stream_slave_inst_n_2,u_ADPCMDeco_ip_axi4_stream_slave_inst_n_3}),
        .Sum1_out1_carry__1(in_rsvd_1),
        .auto_ready(auto_ready),
        .data_reg_axi_enable_1_1_reg(dut_enable),
        .\delayMatch_reg_reg[1] (u_ADPCMDeco_ip_axi4_stream_slave_inst_n_31),
        .out_valid_reg(reset),
        .stateControl_2(\u_ADPCMDeco_ip_src_ADPCM_Decoder/stateControl_2 ),
        .write_axi_enable(write_axi_enable));
  design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi_lite u_ADPCMDeco_ip_axi_lite_inst
       (.AXI4_Lite_ACLK(AXI4_Lite_ACLK),
        .AXI4_Lite_ARADDR(AXI4_Lite_ARADDR),
        .AXI4_Lite_ARESETN(AXI4_Lite_ARESETN),
        .AXI4_Lite_ARREADY(AXI4_Lite_ARREADY),
        .AXI4_Lite_ARVALID(AXI4_Lite_ARVALID),
        .AXI4_Lite_AWADDR(AXI4_Lite_AWADDR),
        .AXI4_Lite_AWREADY(AXI4_Lite_AWREADY),
        .AXI4_Lite_AWVALID(AXI4_Lite_AWVALID),
        .AXI4_Lite_BREADY(AXI4_Lite_BREADY),
        .AXI4_Lite_RDATA(AXI4_Lite_RDATA),
        .AXI4_Lite_RREADY(AXI4_Lite_RREADY),
        .AXI4_Lite_WDATA(AXI4_Lite_WDATA),
        .AXI4_Lite_WSTRB(AXI4_Lite_WSTRB),
        .AXI4_Lite_WVALID(AXI4_Lite_WVALID),
        .D(RESIZE0_in),
        .\FSM_onehot_axi_lite_wstate_reg[2] ({AXI4_Lite_BVALID,AXI4_Lite_WREADY}),
        .FSM_sequential_axi_lite_rstate_reg(AXI4_Lite_RVALID),
        .IPCORE_RESETN(IPCORE_RESETN),
        .Q(data_reg_packet_size_axi4_stream_master_1_1),
        .S({u_ADPCMDeco_ip_axi_lite_inst_n_62,u_ADPCMDeco_ip_axi_lite_inst_n_63,u_ADPCMDeco_ip_axi_lite_inst_n_64,u_ADPCMDeco_ip_axi_lite_inst_n_65}),
        .data_reg_axi_enable_1_1_reg(reset),
        .\data_reg_packet_size_axi4_stream_master_1_1_reg[12] ({u_ADPCMDeco_ip_axi_lite_inst_n_54,u_ADPCMDeco_ip_axi_lite_inst_n_55,u_ADPCMDeco_ip_axi_lite_inst_n_56,u_ADPCMDeco_ip_axi_lite_inst_n_57}),
        .\data_reg_packet_size_axi4_stream_master_1_1_reg[16] ({u_ADPCMDeco_ip_axi_lite_inst_n_50,u_ADPCMDeco_ip_axi_lite_inst_n_51,u_ADPCMDeco_ip_axi_lite_inst_n_52,u_ADPCMDeco_ip_axi_lite_inst_n_53}),
        .\data_reg_packet_size_axi4_stream_master_1_1_reg[20] ({u_ADPCMDeco_ip_axi_lite_inst_n_46,u_ADPCMDeco_ip_axi_lite_inst_n_47,u_ADPCMDeco_ip_axi_lite_inst_n_48,u_ADPCMDeco_ip_axi_lite_inst_n_49}),
        .\data_reg_packet_size_axi4_stream_master_1_1_reg[24] ({u_ADPCMDeco_ip_axi_lite_inst_n_42,u_ADPCMDeco_ip_axi_lite_inst_n_43,u_ADPCMDeco_ip_axi_lite_inst_n_44,u_ADPCMDeco_ip_axi_lite_inst_n_45}),
        .\data_reg_packet_size_axi4_stream_master_1_1_reg[28] ({u_ADPCMDeco_ip_axi_lite_inst_n_38,u_ADPCMDeco_ip_axi_lite_inst_n_39,u_ADPCMDeco_ip_axi_lite_inst_n_40,u_ADPCMDeco_ip_axi_lite_inst_n_41}),
        .\data_reg_packet_size_axi4_stream_master_1_1_reg[31] ({u_ADPCMDeco_ip_axi_lite_inst_n_4,u_ADPCMDeco_ip_axi_lite_inst_n_5,u_ADPCMDeco_ip_axi_lite_inst_n_6}),
        .\data_reg_packet_size_axi4_stream_master_1_1_reg[8] ({u_ADPCMDeco_ip_axi_lite_inst_n_58,u_ADPCMDeco_ip_axi_lite_inst_n_59,u_ADPCMDeco_ip_axi_lite_inst_n_60,u_ADPCMDeco_ip_axi_lite_inst_n_61}),
        .reset_in(reset_in),
        .write_axi_enable(write_axi_enable));
  design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_dut u_ADPCMDeco_ip_dut_inst
       (.A({\u_ADPCMDeco_ip_src_ADPCM_Decoder/u_Step_Size_Adaptor1/Relational_Operator5_relop ,Switch_out1}),
        .D(in_rsvd),
        .\Delay_out1_reg[0] (\u_ADPCMDeco_ip_src_ADPCM_Decoder/Delay_out1 ),
        .E(dut_enable),
        .IPCORE_CLK(IPCORE_CLK),
        .O({\u_ADPCMDeco_ip_src_ADPCM_Decoder/u_Step_Size_Adaptor1/p_0_in ,u_ADPCMDeco_ip_dut_inst_n_47}),
        .\Out_tmp_reg[0] (u_ADPCMDeco_ip_dut_inst_n_48),
        .\Out_tmp_reg[7] (u_ADPCMDeco_ip_dut_inst_n_49),
        .Product1_out1_i_20({u_ADPCMDeco_ip_axi4_stream_slave_inst_n_20,u_ADPCMDeco_ip_axi4_stream_slave_inst_n_21,u_ADPCMDeco_ip_axi4_stream_slave_inst_n_22,u_ADPCMDeco_ip_axi4_stream_slave_inst_n_23}),
        .Product1_out1_i_21({u_ADPCMDeco_ip_axi4_stream_slave_inst_n_16,u_ADPCMDeco_ip_axi4_stream_slave_inst_n_17,u_ADPCMDeco_ip_axi4_stream_slave_inst_n_18,u_ADPCMDeco_ip_axi4_stream_slave_inst_n_19}),
        .\Product_out1_1_reg[0]__1 (reset),
        .Q(in_rsvd_1),
        .S({u_ADPCMDeco_ip_axi4_stream_slave_inst_n_0,u_ADPCMDeco_ip_axi4_stream_slave_inst_n_1,u_ADPCMDeco_ip_axi4_stream_slave_inst_n_2,u_ADPCMDeco_ip_axi4_stream_slave_inst_n_3}),
        .\delayMatch_reg_reg[1] (\delayMatch_reg_reg[1] ),
        .\in_rsvd_1_reg[31] (u_ADPCMDeco_ip_dut_inst_n_45),
        .\read_reg_Out2[31]_i_4 (RESIZE0_in),
        .stateControl_2(\u_ADPCMDeco_ip_src_ADPCM_Decoder/stateControl_2 ),
        .wr_din({\u_ADPCMDeco_ip_src_ADPCM_Decoder/Gain1_out1_1__1 ,wr_din}));
  design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_reset_sync u_ADPCMDeco_ip_reset_sync_inst
       (.IPCORE_CLK(IPCORE_CLK),
        .reset_in(reset_in),
        .reset_out_reg_0(reset));
endmodule

(* ORIG_REF_NAME = "ADPCMDeco_ip_SimpleDualPortRAM_generic" *) 
module design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_generic
   (D,
    \data_int_reg[11]_0 ,
    \data_int_reg[11]_1 ,
    Q,
    \Out_tmp_reg[11] ,
    w_d1,
    cache_valid,
    AXI4_Stream_Slave_TVALID,
    \data_int_reg[1]_0 ,
    \data_int_reg[1]_1 ,
    \data_int_reg[1]_2 ,
    IPCORE_CLK,
    AXI4_Stream_Slave_TDATA,
    ADDRA,
    wr_addr);
  output [11:0]D;
  output [11:0]\data_int_reg[11]_0 ;
  output [11:0]\data_int_reg[11]_1 ;
  input [11:0]Q;
  input [11:0]\Out_tmp_reg[11] ;
  input w_d1;
  input cache_valid;
  input AXI4_Stream_Slave_TVALID;
  input \data_int_reg[1]_0 ;
  input \data_int_reg[1]_1 ;
  input \data_int_reg[1]_2 ;
  input IPCORE_CLK;
  input [11:0]AXI4_Stream_Slave_TDATA;
  input [1:0]ADDRA;
  input [1:0]wr_addr;

  wire [1:0]ADDRA;
  wire [11:0]AXI4_Stream_Slave_TDATA;
  wire AXI4_Stream_Slave_TVALID;
  wire [11:0]D;
  wire IPCORE_CLK;
  wire [11:0]\Out_tmp_reg[11] ;
  wire [11:0]Q;
  wire cache_valid;
  wire [11:0]\data_int_reg[11]_0 ;
  wire [11:0]\data_int_reg[11]_1 ;
  wire \data_int_reg[1]_0 ;
  wire \data_int_reg[1]_1 ;
  wire \data_int_reg[1]_2 ;
  wire [11:0]p_1_out;
  wire w_d1;
  wire [1:0]wr_addr;
  wire wr_en;
  wire [1:0]NLW_ram_reg_0_3_0_5_DOD_UNCONNECTED;
  wire [1:0]NLW_ram_reg_0_3_6_11_DOD_UNCONNECTED;

  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[0]_i_1 
       (.I0(Q[0]),
        .I1(\data_int_reg[11]_0 [0]),
        .I2(\Out_tmp_reg[11] [0]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[10]_i_1 
       (.I0(Q[10]),
        .I1(\data_int_reg[11]_0 [10]),
        .I2(\Out_tmp_reg[11] [10]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[10]));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[11]_i_2 
       (.I0(Q[11]),
        .I1(\data_int_reg[11]_0 [11]),
        .I2(\Out_tmp_reg[11] [11]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[11]));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[1]_i_1 
       (.I0(Q[1]),
        .I1(\data_int_reg[11]_0 [1]),
        .I2(\Out_tmp_reg[11] [1]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[2]_i_1 
       (.I0(Q[2]),
        .I1(\data_int_reg[11]_0 [2]),
        .I2(\Out_tmp_reg[11] [2]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[3]_i_1 
       (.I0(Q[3]),
        .I1(\data_int_reg[11]_0 [3]),
        .I2(\Out_tmp_reg[11] [3]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[4]_i_1 
       (.I0(Q[4]),
        .I1(\data_int_reg[11]_0 [4]),
        .I2(\Out_tmp_reg[11] [4]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[5]_i_1 
       (.I0(Q[5]),
        .I1(\data_int_reg[11]_0 [5]),
        .I2(\Out_tmp_reg[11] [5]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[6]_i_1 
       (.I0(Q[6]),
        .I1(\data_int_reg[11]_0 [6]),
        .I2(\Out_tmp_reg[11] [6]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[7]_i_1 
       (.I0(Q[7]),
        .I1(\data_int_reg[11]_0 [7]),
        .I2(\Out_tmp_reg[11] [7]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[8]_i_1 
       (.I0(Q[8]),
        .I1(\data_int_reg[11]_0 [8]),
        .I2(\Out_tmp_reg[11] [8]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[8]));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[9]_i_1 
       (.I0(Q[9]),
        .I1(\data_int_reg[11]_0 [9]),
        .I2(\Out_tmp_reg[11] [9]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[9]));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[0]_i_1 
       (.I0(\data_int_reg[11]_0 [0]),
        .I1(\Out_tmp_reg[11] [0]),
        .I2(w_d1),
        .O(\data_int_reg[11]_1 [0]));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[10]_i_1 
       (.I0(\data_int_reg[11]_0 [10]),
        .I1(\Out_tmp_reg[11] [10]),
        .I2(w_d1),
        .O(\data_int_reg[11]_1 [10]));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[11]_i_2 
       (.I0(\data_int_reg[11]_0 [11]),
        .I1(\Out_tmp_reg[11] [11]),
        .I2(w_d1),
        .O(\data_int_reg[11]_1 [11]));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[1]_i_1 
       (.I0(\data_int_reg[11]_0 [1]),
        .I1(\Out_tmp_reg[11] [1]),
        .I2(w_d1),
        .O(\data_int_reg[11]_1 [1]));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[2]_i_1 
       (.I0(\data_int_reg[11]_0 [2]),
        .I1(\Out_tmp_reg[11] [2]),
        .I2(w_d1),
        .O(\data_int_reg[11]_1 [2]));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[3]_i_1 
       (.I0(\data_int_reg[11]_0 [3]),
        .I1(\Out_tmp_reg[11] [3]),
        .I2(w_d1),
        .O(\data_int_reg[11]_1 [3]));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[4]_i_1 
       (.I0(\data_int_reg[11]_0 [4]),
        .I1(\Out_tmp_reg[11] [4]),
        .I2(w_d1),
        .O(\data_int_reg[11]_1 [4]));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[5]_i_1 
       (.I0(\data_int_reg[11]_0 [5]),
        .I1(\Out_tmp_reg[11] [5]),
        .I2(w_d1),
        .O(\data_int_reg[11]_1 [5]));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[6]_i_1 
       (.I0(\data_int_reg[11]_0 [6]),
        .I1(\Out_tmp_reg[11] [6]),
        .I2(w_d1),
        .O(\data_int_reg[11]_1 [6]));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[7]_i_1 
       (.I0(\data_int_reg[11]_0 [7]),
        .I1(\Out_tmp_reg[11] [7]),
        .I2(w_d1),
        .O(\data_int_reg[11]_1 [7]));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[8]_i_1 
       (.I0(\data_int_reg[11]_0 [8]),
        .I1(\Out_tmp_reg[11] [8]),
        .I2(w_d1),
        .O(\data_int_reg[11]_1 [8]));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[9]_i_1 
       (.I0(\data_int_reg[11]_0 [9]),
        .I1(\Out_tmp_reg[11] [9]),
        .I2(w_d1),
        .O(\data_int_reg[11]_1 [9]));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[0] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out[0]),
        .Q(\data_int_reg[11]_0 [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[10] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out[10]),
        .Q(\data_int_reg[11]_0 [10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[11] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out[11]),
        .Q(\data_int_reg[11]_0 [11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[1] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out[1]),
        .Q(\data_int_reg[11]_0 [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[2] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out[2]),
        .Q(\data_int_reg[11]_0 [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[3] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out[3]),
        .Q(\data_int_reg[11]_0 [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[4] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out[4]),
        .Q(\data_int_reg[11]_0 [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[5] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out[5]),
        .Q(\data_int_reg[11]_0 [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[6] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out[6]),
        .Q(\data_int_reg[11]_0 [6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[7] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out[7]),
        .Q(\data_int_reg[11]_0 [7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[8] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out[8]),
        .Q(\data_int_reg[11]_0 [8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[9] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out[9]),
        .Q(\data_int_reg[11]_0 [9]),
        .R(1'b0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "128" *) 
  (* RTL_RAM_NAME = "U0/u_ADPCMDeco_ip_axi4_stream_slave_inst/u_ADPCMDeco_ip_fifo_data_inst/u_ADPCMDeco_ip_fifo_data_classic_ram/ram" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "3" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "5" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    ram_reg_0_3_0_5
       (.ADDRA({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRB({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRC({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRD({1'b0,1'b0,1'b0,wr_addr}),
        .DIA(AXI4_Stream_Slave_TDATA[1:0]),
        .DIB(AXI4_Stream_Slave_TDATA[3:2]),
        .DIC(AXI4_Stream_Slave_TDATA[5:4]),
        .DID({1'b0,1'b0}),
        .DOA(p_1_out[1:0]),
        .DOB(p_1_out[3:2]),
        .DOC(p_1_out[5:4]),
        .DOD(NLW_ram_reg_0_3_0_5_DOD_UNCONNECTED[1:0]),
        .WCLK(IPCORE_CLK),
        .WE(wr_en));
  LUT4 #(
    .INIT(16'hAA8A)) 
    ram_reg_0_3_0_5_i_1__0
       (.I0(AXI4_Stream_Slave_TVALID),
        .I1(\data_int_reg[1]_0 ),
        .I2(\data_int_reg[1]_1 ),
        .I3(\data_int_reg[1]_2 ),
        .O(wr_en));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "128" *) 
  (* RTL_RAM_NAME = "U0/u_ADPCMDeco_ip_axi4_stream_slave_inst/u_ADPCMDeco_ip_fifo_data_inst/u_ADPCMDeco_ip_fifo_data_classic_ram/ram" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "3" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "11" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    ram_reg_0_3_6_11
       (.ADDRA({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRB({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRC({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRD({1'b0,1'b0,1'b0,wr_addr}),
        .DIA(AXI4_Stream_Slave_TDATA[7:6]),
        .DIB(AXI4_Stream_Slave_TDATA[9:8]),
        .DIC(AXI4_Stream_Slave_TDATA[11:10]),
        .DID({1'b0,1'b0}),
        .DOA(p_1_out[7:6]),
        .DOB(p_1_out[9:8]),
        .DOC(p_1_out[11:10]),
        .DOD(NLW_ram_reg_0_3_6_11_DOD_UNCONNECTED[1:0]),
        .WCLK(IPCORE_CLK),
        .WE(wr_en));
endmodule

(* ORIG_REF_NAME = "ADPCMDeco_ip_SimpleDualPortRAM_generic" *) 
module design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_generic_0
   (D,
    \data_int_reg[31]_0 ,
    \data_int_reg[31]_1 ,
    Q,
    \Out_tmp_reg[31] ,
    w_d1,
    cache_valid,
    Push,
    \data_int_reg[1]_0 ,
    \data_int_reg[1]_1 ,
    \data_int_reg[1]_2 ,
    IPCORE_CLK,
    wr_din,
    ADDRA,
    ADDRD);
  output [31:0]D;
  output [31:0]\data_int_reg[31]_0 ;
  output [31:0]\data_int_reg[31]_1 ;
  input [31:0]Q;
  input [31:0]\Out_tmp_reg[31] ;
  input w_d1;
  input cache_valid;
  input Push;
  input \data_int_reg[1]_0 ;
  input \data_int_reg[1]_1 ;
  input \data_int_reg[1]_2 ;
  input IPCORE_CLK;
  input [31:0]wr_din;
  input [1:0]ADDRA;
  input [1:0]ADDRD;

  wire [1:0]ADDRA;
  wire [1:0]ADDRD;
  wire [31:0]D;
  wire IPCORE_CLK;
  wire [31:0]\Out_tmp_reg[31] ;
  wire Push;
  wire [31:0]Q;
  wire cache_valid;
  wire \data_int_reg[1]_0 ;
  wire \data_int_reg[1]_1 ;
  wire \data_int_reg[1]_2 ;
  wire [31:0]\data_int_reg[31]_0 ;
  wire [31:0]\data_int_reg[31]_1 ;
  wire [31:0]p_1_out__0;
  wire w_d1;
  wire [31:0]wr_din;
  wire wr_en;
  wire [1:0]NLW_ram_reg_0_3_0_5_DOD_UNCONNECTED;
  wire [1:0]NLW_ram_reg_0_3_12_17_DOD_UNCONNECTED;
  wire [1:0]NLW_ram_reg_0_3_18_23_DOD_UNCONNECTED;
  wire [1:0]NLW_ram_reg_0_3_24_29_DOD_UNCONNECTED;
  wire [1:0]NLW_ram_reg_0_3_30_31_DOB_UNCONNECTED;
  wire [1:0]NLW_ram_reg_0_3_30_31_DOC_UNCONNECTED;
  wire [1:0]NLW_ram_reg_0_3_30_31_DOD_UNCONNECTED;
  wire [1:0]NLW_ram_reg_0_3_6_11_DOD_UNCONNECTED;

  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[0]_i_1__0 
       (.I0(Q[0]),
        .I1(\data_int_reg[31]_0 [0]),
        .I2(\Out_tmp_reg[31] [0]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[10]_i_1__0 
       (.I0(Q[10]),
        .I1(\data_int_reg[31]_0 [10]),
        .I2(\Out_tmp_reg[31] [10]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[10]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[11]_i_1__0 
       (.I0(Q[11]),
        .I1(\data_int_reg[31]_0 [11]),
        .I2(\Out_tmp_reg[31] [11]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[11]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[12]_i_1 
       (.I0(Q[12]),
        .I1(\data_int_reg[31]_0 [12]),
        .I2(\Out_tmp_reg[31] [12]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[12]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[13]_i_1 
       (.I0(Q[13]),
        .I1(\data_int_reg[31]_0 [13]),
        .I2(\Out_tmp_reg[31] [13]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[13]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[14]_i_1 
       (.I0(Q[14]),
        .I1(\data_int_reg[31]_0 [14]),
        .I2(\Out_tmp_reg[31] [14]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[14]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[15]_i_1 
       (.I0(Q[15]),
        .I1(\data_int_reg[31]_0 [15]),
        .I2(\Out_tmp_reg[31] [15]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[15]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[16]_i_1 
       (.I0(Q[16]),
        .I1(\data_int_reg[31]_0 [16]),
        .I2(\Out_tmp_reg[31] [16]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[16]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[17]_i_1 
       (.I0(Q[17]),
        .I1(\data_int_reg[31]_0 [17]),
        .I2(\Out_tmp_reg[31] [17]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[17]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[18]_i_1 
       (.I0(Q[18]),
        .I1(\data_int_reg[31]_0 [18]),
        .I2(\Out_tmp_reg[31] [18]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[18]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[19]_i_1 
       (.I0(Q[19]),
        .I1(\data_int_reg[31]_0 [19]),
        .I2(\Out_tmp_reg[31] [19]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[19]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[1]_i_1__0 
       (.I0(Q[1]),
        .I1(\data_int_reg[31]_0 [1]),
        .I2(\Out_tmp_reg[31] [1]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[20]_i_1 
       (.I0(Q[20]),
        .I1(\data_int_reg[31]_0 [20]),
        .I2(\Out_tmp_reg[31] [20]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[20]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[21]_i_1 
       (.I0(Q[21]),
        .I1(\data_int_reg[31]_0 [21]),
        .I2(\Out_tmp_reg[31] [21]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[21]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[22]_i_1 
       (.I0(Q[22]),
        .I1(\data_int_reg[31]_0 [22]),
        .I2(\Out_tmp_reg[31] [22]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[22]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[23]_i_1 
       (.I0(Q[23]),
        .I1(\data_int_reg[31]_0 [23]),
        .I2(\Out_tmp_reg[31] [23]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[23]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[24]_i_1 
       (.I0(Q[24]),
        .I1(\data_int_reg[31]_0 [24]),
        .I2(\Out_tmp_reg[31] [24]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[24]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[25]_i_1 
       (.I0(Q[25]),
        .I1(\data_int_reg[31]_0 [25]),
        .I2(\Out_tmp_reg[31] [25]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[25]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[26]_i_1 
       (.I0(Q[26]),
        .I1(\data_int_reg[31]_0 [26]),
        .I2(\Out_tmp_reg[31] [26]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[26]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[27]_i_1 
       (.I0(Q[27]),
        .I1(\data_int_reg[31]_0 [27]),
        .I2(\Out_tmp_reg[31] [27]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[27]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[28]_i_1 
       (.I0(Q[28]),
        .I1(\data_int_reg[31]_0 [28]),
        .I2(\Out_tmp_reg[31] [28]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[28]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[29]_i_1 
       (.I0(Q[29]),
        .I1(\data_int_reg[31]_0 [29]),
        .I2(\Out_tmp_reg[31] [29]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[29]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[2]_i_1__0 
       (.I0(Q[2]),
        .I1(\data_int_reg[31]_0 [2]),
        .I2(\Out_tmp_reg[31] [2]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[30]_i_1 
       (.I0(Q[30]),
        .I1(\data_int_reg[31]_0 [30]),
        .I2(\Out_tmp_reg[31] [30]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[30]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[31]_i_2 
       (.I0(Q[31]),
        .I1(\data_int_reg[31]_0 [31]),
        .I2(\Out_tmp_reg[31] [31]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[31]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[3]_i_1__0 
       (.I0(Q[3]),
        .I1(\data_int_reg[31]_0 [3]),
        .I2(\Out_tmp_reg[31] [3]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[4]_i_1__0 
       (.I0(Q[4]),
        .I1(\data_int_reg[31]_0 [4]),
        .I2(\Out_tmp_reg[31] [4]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[5]_i_1__0 
       (.I0(Q[5]),
        .I1(\data_int_reg[31]_0 [5]),
        .I2(\Out_tmp_reg[31] [5]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[6]_i_1__0 
       (.I0(Q[6]),
        .I1(\data_int_reg[31]_0 [6]),
        .I2(\Out_tmp_reg[31] [6]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[7]_i_1__0 
       (.I0(Q[7]),
        .I1(\data_int_reg[31]_0 [7]),
        .I2(\Out_tmp_reg[31] [7]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[8]_i_1__0 
       (.I0(Q[8]),
        .I1(\data_int_reg[31]_0 [8]),
        .I2(\Out_tmp_reg[31] [8]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[8]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'hAAAACCF0)) 
    \Out_tmp[9]_i_1__0 
       (.I0(Q[9]),
        .I1(\data_int_reg[31]_0 [9]),
        .I2(\Out_tmp_reg[31] [9]),
        .I3(w_d1),
        .I4(cache_valid),
        .O(D[9]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[0]_i_1__0 
       (.I0(\data_int_reg[31]_0 [0]),
        .I1(\Out_tmp_reg[31] [0]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [0]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[10]_i_1__0 
       (.I0(\data_int_reg[31]_0 [10]),
        .I1(\Out_tmp_reg[31] [10]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [10]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[11]_i_1__0 
       (.I0(\data_int_reg[31]_0 [11]),
        .I1(\Out_tmp_reg[31] [11]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [11]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[12]_i_1 
       (.I0(\data_int_reg[31]_0 [12]),
        .I1(\Out_tmp_reg[31] [12]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [12]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[13]_i_1 
       (.I0(\data_int_reg[31]_0 [13]),
        .I1(\Out_tmp_reg[31] [13]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [13]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[14]_i_1 
       (.I0(\data_int_reg[31]_0 [14]),
        .I1(\Out_tmp_reg[31] [14]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [14]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[15]_i_1 
       (.I0(\data_int_reg[31]_0 [15]),
        .I1(\Out_tmp_reg[31] [15]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [15]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[16]_i_1 
       (.I0(\data_int_reg[31]_0 [16]),
        .I1(\Out_tmp_reg[31] [16]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [16]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[17]_i_1 
       (.I0(\data_int_reg[31]_0 [17]),
        .I1(\Out_tmp_reg[31] [17]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [17]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[18]_i_1 
       (.I0(\data_int_reg[31]_0 [18]),
        .I1(\Out_tmp_reg[31] [18]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [18]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[19]_i_1 
       (.I0(\data_int_reg[31]_0 [19]),
        .I1(\Out_tmp_reg[31] [19]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [19]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[1]_i_1__0 
       (.I0(\data_int_reg[31]_0 [1]),
        .I1(\Out_tmp_reg[31] [1]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [1]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[20]_i_1 
       (.I0(\data_int_reg[31]_0 [20]),
        .I1(\Out_tmp_reg[31] [20]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [20]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[21]_i_1 
       (.I0(\data_int_reg[31]_0 [21]),
        .I1(\Out_tmp_reg[31] [21]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [21]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[22]_i_1 
       (.I0(\data_int_reg[31]_0 [22]),
        .I1(\Out_tmp_reg[31] [22]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [22]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[23]_i_1 
       (.I0(\data_int_reg[31]_0 [23]),
        .I1(\Out_tmp_reg[31] [23]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [23]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[24]_i_1 
       (.I0(\data_int_reg[31]_0 [24]),
        .I1(\Out_tmp_reg[31] [24]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [24]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[25]_i_1 
       (.I0(\data_int_reg[31]_0 [25]),
        .I1(\Out_tmp_reg[31] [25]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [25]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[26]_i_1 
       (.I0(\data_int_reg[31]_0 [26]),
        .I1(\Out_tmp_reg[31] [26]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [26]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[27]_i_1 
       (.I0(\data_int_reg[31]_0 [27]),
        .I1(\Out_tmp_reg[31] [27]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [27]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[28]_i_1 
       (.I0(\data_int_reg[31]_0 [28]),
        .I1(\Out_tmp_reg[31] [28]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [28]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[29]_i_1 
       (.I0(\data_int_reg[31]_0 [29]),
        .I1(\Out_tmp_reg[31] [29]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [29]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[2]_i_1__0 
       (.I0(\data_int_reg[31]_0 [2]),
        .I1(\Out_tmp_reg[31] [2]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [2]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[30]_i_1 
       (.I0(\data_int_reg[31]_0 [30]),
        .I1(\Out_tmp_reg[31] [30]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [30]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[31]_i_2 
       (.I0(\data_int_reg[31]_0 [31]),
        .I1(\Out_tmp_reg[31] [31]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [31]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[3]_i_1__0 
       (.I0(\data_int_reg[31]_0 [3]),
        .I1(\Out_tmp_reg[31] [3]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [3]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[4]_i_1__0 
       (.I0(\data_int_reg[31]_0 [4]),
        .I1(\Out_tmp_reg[31] [4]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [4]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[5]_i_1__0 
       (.I0(\data_int_reg[31]_0 [5]),
        .I1(\Out_tmp_reg[31] [5]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [5]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[6]_i_1__0 
       (.I0(\data_int_reg[31]_0 [6]),
        .I1(\Out_tmp_reg[31] [6]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [6]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[7]_i_1__0 
       (.I0(\data_int_reg[31]_0 [7]),
        .I1(\Out_tmp_reg[31] [7]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [7]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[8]_i_1__0 
       (.I0(\data_int_reg[31]_0 [8]),
        .I1(\Out_tmp_reg[31] [8]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [8]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \cache_data[9]_i_1__0 
       (.I0(\data_int_reg[31]_0 [9]),
        .I1(\Out_tmp_reg[31] [9]),
        .I2(w_d1),
        .O(\data_int_reg[31]_1 [9]));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[0] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[0]),
        .Q(\data_int_reg[31]_0 [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[10] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[10]),
        .Q(\data_int_reg[31]_0 [10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[11] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[11]),
        .Q(\data_int_reg[31]_0 [11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[12] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[12]),
        .Q(\data_int_reg[31]_0 [12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[13] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[13]),
        .Q(\data_int_reg[31]_0 [13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[14] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[14]),
        .Q(\data_int_reg[31]_0 [14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[15] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[15]),
        .Q(\data_int_reg[31]_0 [15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[16] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[16]),
        .Q(\data_int_reg[31]_0 [16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[17] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[17]),
        .Q(\data_int_reg[31]_0 [17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[18] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[18]),
        .Q(\data_int_reg[31]_0 [18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[19] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[19]),
        .Q(\data_int_reg[31]_0 [19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[1] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[1]),
        .Q(\data_int_reg[31]_0 [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[20] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[20]),
        .Q(\data_int_reg[31]_0 [20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[21] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[21]),
        .Q(\data_int_reg[31]_0 [21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[22] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[22]),
        .Q(\data_int_reg[31]_0 [22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[23] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[23]),
        .Q(\data_int_reg[31]_0 [23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[24] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[24]),
        .Q(\data_int_reg[31]_0 [24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[25] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[25]),
        .Q(\data_int_reg[31]_0 [25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[26] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[26]),
        .Q(\data_int_reg[31]_0 [26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[27] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[27]),
        .Q(\data_int_reg[31]_0 [27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[28] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[28]),
        .Q(\data_int_reg[31]_0 [28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[29] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[29]),
        .Q(\data_int_reg[31]_0 [29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[2] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[2]),
        .Q(\data_int_reg[31]_0 [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[30] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[30]),
        .Q(\data_int_reg[31]_0 [30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[31] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[31]),
        .Q(\data_int_reg[31]_0 [31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[3] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[3]),
        .Q(\data_int_reg[31]_0 [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[4] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[4]),
        .Q(\data_int_reg[31]_0 [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[5] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[5]),
        .Q(\data_int_reg[31]_0 [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[6] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[6]),
        .Q(\data_int_reg[31]_0 [6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[7] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[7]),
        .Q(\data_int_reg[31]_0 [7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[8] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[8]),
        .Q(\data_int_reg[31]_0 [8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_int_reg[9] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__0[9]),
        .Q(\data_int_reg[31]_0 [9]),
        .R(1'b0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "128" *) 
  (* RTL_RAM_NAME = "U0/u_ADPCMDeco_ip_axi4_stream_master_inst/u_ADPCMDeco_ip_fifo_data_OUT_inst/u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic/ram" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "3" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "5" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    ram_reg_0_3_0_5
       (.ADDRA({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRB({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRC({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRD({1'b0,1'b0,1'b0,ADDRD}),
        .DIA(wr_din[1:0]),
        .DIB(wr_din[3:2]),
        .DIC(wr_din[5:4]),
        .DID({1'b0,1'b0}),
        .DOA(p_1_out__0[1:0]),
        .DOB(p_1_out__0[3:2]),
        .DOC(p_1_out__0[5:4]),
        .DOD(NLW_ram_reg_0_3_0_5_DOD_UNCONNECTED[1:0]),
        .WCLK(IPCORE_CLK),
        .WE(wr_en));
  LUT4 #(
    .INIT(16'hAA8A)) 
    ram_reg_0_3_0_5_i_1
       (.I0(Push),
        .I1(\data_int_reg[1]_0 ),
        .I2(\data_int_reg[1]_1 ),
        .I3(\data_int_reg[1]_2 ),
        .O(wr_en));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "128" *) 
  (* RTL_RAM_NAME = "U0/u_ADPCMDeco_ip_axi4_stream_master_inst/u_ADPCMDeco_ip_fifo_data_OUT_inst/u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic/ram" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "3" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "17" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    ram_reg_0_3_12_17
       (.ADDRA({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRB({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRC({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRD({1'b0,1'b0,1'b0,ADDRD}),
        .DIA(wr_din[13:12]),
        .DIB(wr_din[15:14]),
        .DIC(wr_din[17:16]),
        .DID({1'b0,1'b0}),
        .DOA(p_1_out__0[13:12]),
        .DOB(p_1_out__0[15:14]),
        .DOC(p_1_out__0[17:16]),
        .DOD(NLW_ram_reg_0_3_12_17_DOD_UNCONNECTED[1:0]),
        .WCLK(IPCORE_CLK),
        .WE(wr_en));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "128" *) 
  (* RTL_RAM_NAME = "U0/u_ADPCMDeco_ip_axi4_stream_master_inst/u_ADPCMDeco_ip_fifo_data_OUT_inst/u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic/ram" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "3" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "23" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    ram_reg_0_3_18_23
       (.ADDRA({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRB({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRC({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRD({1'b0,1'b0,1'b0,ADDRD}),
        .DIA(wr_din[19:18]),
        .DIB(wr_din[21:20]),
        .DIC(wr_din[23:22]),
        .DID({1'b0,1'b0}),
        .DOA(p_1_out__0[19:18]),
        .DOB(p_1_out__0[21:20]),
        .DOC(p_1_out__0[23:22]),
        .DOD(NLW_ram_reg_0_3_18_23_DOD_UNCONNECTED[1:0]),
        .WCLK(IPCORE_CLK),
        .WE(wr_en));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "128" *) 
  (* RTL_RAM_NAME = "U0/u_ADPCMDeco_ip_axi4_stream_master_inst/u_ADPCMDeco_ip_fifo_data_OUT_inst/u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic/ram" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "3" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "29" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    ram_reg_0_3_24_29
       (.ADDRA({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRB({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRC({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRD({1'b0,1'b0,1'b0,ADDRD}),
        .DIA(wr_din[25:24]),
        .DIB(wr_din[27:26]),
        .DIC(wr_din[29:28]),
        .DID({1'b0,1'b0}),
        .DOA(p_1_out__0[25:24]),
        .DOB(p_1_out__0[27:26]),
        .DOC(p_1_out__0[29:28]),
        .DOD(NLW_ram_reg_0_3_24_29_DOD_UNCONNECTED[1:0]),
        .WCLK(IPCORE_CLK),
        .WE(wr_en));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "128" *) 
  (* RTL_RAM_NAME = "U0/u_ADPCMDeco_ip_axi4_stream_master_inst/u_ADPCMDeco_ip_fifo_data_OUT_inst/u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic/ram" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "3" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "31" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    ram_reg_0_3_30_31
       (.ADDRA({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRB({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRC({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRD({1'b0,1'b0,1'b0,ADDRD}),
        .DIA(wr_din[31:30]),
        .DIB({1'b0,1'b0}),
        .DIC({1'b0,1'b0}),
        .DID({1'b0,1'b0}),
        .DOA(p_1_out__0[31:30]),
        .DOB(NLW_ram_reg_0_3_30_31_DOB_UNCONNECTED[1:0]),
        .DOC(NLW_ram_reg_0_3_30_31_DOC_UNCONNECTED[1:0]),
        .DOD(NLW_ram_reg_0_3_30_31_DOD_UNCONNECTED[1:0]),
        .WCLK(IPCORE_CLK),
        .WE(wr_en));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "128" *) 
  (* RTL_RAM_NAME = "U0/u_ADPCMDeco_ip_axi4_stream_master_inst/u_ADPCMDeco_ip_fifo_data_OUT_inst/u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic/ram" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "3" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "11" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    ram_reg_0_3_6_11
       (.ADDRA({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRB({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRC({1'b0,1'b0,1'b0,ADDRA}),
        .ADDRD({1'b0,1'b0,1'b0,ADDRD}),
        .DIA(wr_din[7:6]),
        .DIB(wr_din[9:8]),
        .DIC(wr_din[11:10]),
        .DID({1'b0,1'b0}),
        .DOA(p_1_out__0[7:6]),
        .DOB(p_1_out__0[9:8]),
        .DOC(p_1_out__0[11:10]),
        .DOD(NLW_ram_reg_0_3_6_11_DOD_UNCONNECTED[1:0]),
        .WCLK(IPCORE_CLK),
        .WE(wr_en));
endmodule

(* ORIG_REF_NAME = "ADPCMDeco_ip_SimpleDualPortRAM_singlebit" *) 
module design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_singlebit
   (S,
    data_int_reg_0,
    cache_data_reg,
    w_out,
    Q,
    tlast_size_value,
    Push,
    data_int_reg_1,
    data_int_reg_2,
    data_int_reg_3,
    w_d1,
    w_d2,
    cache_wr_en,
    cache_data_reg_0,
    cache_valid,
    out_wr_en,
    AXI4_Stream_Master_TLAST,
    IPCORE_CLK,
    In_rsvd,
    wr_addr,
    rd_addr);
  output [2:0]S;
  output data_int_reg_0;
  output cache_data_reg;
  output w_out;
  input [7:0]Q;
  input [7:0]tlast_size_value;
  input Push;
  input data_int_reg_1;
  input data_int_reg_2;
  input data_int_reg_3;
  input w_d1;
  input w_d2;
  input cache_wr_en;
  input cache_data_reg_0;
  input cache_valid;
  input out_wr_en;
  input AXI4_Stream_Master_TLAST;
  input IPCORE_CLK;
  input In_rsvd;
  input [1:0]wr_addr;
  input [1:0]rd_addr;

  wire AXI4_Stream_Master_TLAST;
  wire IPCORE_CLK;
  wire In_rsvd;
  wire Push;
  wire [7:0]Q;
  wire [2:0]S;
  wire cache_data_reg;
  wire cache_data_reg_0;
  wire cache_valid;
  wire cache_wr_en;
  wire data_int_reg_0;
  wire data_int_reg_1;
  wire data_int_reg_2;
  wire data_int_reg_3;
  wire out_wr_en;
  wire p_1_out__1;
  wire [1:0]rd_addr;
  wire [7:0]tlast_size_value;
  wire w_d1;
  wire w_d2;
  wire w_out;
  wire w_waddr_1;
  wire [1:0]wr_addr;
  wire wr_en;
  wire NLW_ram_reg_0_3_0_0_SPO_UNCONNECTED;

  LUT5 #(
    .INIT(32'hACFFAC00)) 
    Out_rsvd_i_1
       (.I0(cache_data_reg_0),
        .I1(w_out),
        .I2(cache_valid),
        .I3(out_wr_en),
        .I4(AXI4_Stream_Master_TLAST),
        .O(cache_data_reg));
  LUT4 #(
    .INIT(16'h9009)) 
    auto_tlast0_carry__1_i_1
       (.I0(Q[6]),
        .I1(tlast_size_value[6]),
        .I2(Q[7]),
        .I3(tlast_size_value[7]),
        .O(S[2]));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    auto_tlast0_carry__1_i_2
       (.I0(Q[3]),
        .I1(tlast_size_value[3]),
        .I2(tlast_size_value[5]),
        .I3(Q[5]),
        .I4(tlast_size_value[4]),
        .I5(Q[4]),
        .O(S[1]));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    auto_tlast0_carry__1_i_3
       (.I0(Q[0]),
        .I1(tlast_size_value[0]),
        .I2(tlast_size_value[2]),
        .I3(Q[2]),
        .I4(tlast_size_value[1]),
        .I5(Q[1]),
        .O(S[0]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    cache_data_i_1
       (.I0(w_waddr_1),
        .I1(w_d1),
        .I2(w_d2),
        .I3(cache_wr_en),
        .I4(cache_data_reg_0),
        .O(data_int_reg_0));
  FDRE #(
    .INIT(1'b0)) 
    data_int_reg
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(p_1_out__1),
        .Q(w_waddr_1),
        .R(1'b0));
  (* RTL_RAM_BITS = "4" *) 
  (* RTL_RAM_NAME = "U0/u_ADPCMDeco_ip_axi4_stream_master_inst/u_ADPCMDeco_ip_fifo_TLAST_OUT_inst/u_ADPCMDeco_ip_fifo_TLAST_OUT_classic_ram_singlebit/ram" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1D" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "3" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "0" *) 
  RAM32X1D #(
    .INIT(32'h00000000)) 
    ram_reg_0_3_0_0
       (.A0(wr_addr[0]),
        .A1(wr_addr[1]),
        .A2(1'b0),
        .A3(1'b0),
        .A4(1'b0),
        .D(In_rsvd),
        .DPO(p_1_out__1),
        .DPRA0(rd_addr[0]),
        .DPRA1(rd_addr[1]),
        .DPRA2(1'b0),
        .DPRA3(1'b0),
        .DPRA4(1'b0),
        .SPO(NLW_ram_reg_0_3_0_0_SPO_UNCONNECTED),
        .WCLK(IPCORE_CLK),
        .WE(wr_en));
  LUT4 #(
    .INIT(16'hAA8A)) 
    ram_reg_0_3_0_0_i_2
       (.I0(Push),
        .I1(data_int_reg_1),
        .I2(data_int_reg_2),
        .I3(data_int_reg_3),
        .O(wr_en));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    w_d2_i_1
       (.I0(w_waddr_1),
        .I1(w_d1),
        .I2(w_d2),
        .O(w_out));
endmodule

(* ORIG_REF_NAME = "ADPCMDeco_ip_addr_decoder" *) 
module design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_addr_decoder
   (write_axi_enable,
    \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_0 ,
    Q,
    \data_reg_packet_size_axi4_stream_master_1_1_reg[28]_0 ,
    \data_reg_packet_size_axi4_stream_master_1_1_reg[24]_0 ,
    \data_reg_packet_size_axi4_stream_master_1_1_reg[20]_0 ,
    \data_reg_packet_size_axi4_stream_master_1_1_reg[16]_0 ,
    \data_reg_packet_size_axi4_stream_master_1_1_reg[12]_0 ,
    \data_reg_packet_size_axi4_stream_master_1_1_reg[8]_0 ,
    S,
    \read_reg_Out2_reg[31]_0 ,
    AXI4_Lite_ACLK,
    data_reg_axi_enable_1_1_reg_0,
    data_reg_axi_enable_1_1_reg_1,
    D,
    AXI4_Lite_ARADDR,
    E,
    \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 );
  output write_axi_enable;
  output [2:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_0 ;
  output [30:0]Q;
  output [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[28]_0 ;
  output [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[24]_0 ;
  output [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[20]_0 ;
  output [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[16]_0 ;
  output [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[12]_0 ;
  output [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[8]_0 ;
  output [3:0]S;
  output [31:0]\read_reg_Out2_reg[31]_0 ;
  input AXI4_Lite_ACLK;
  input data_reg_axi_enable_1_1_reg_0;
  input data_reg_axi_enable_1_1_reg_1;
  input [31:0]D;
  input [6:0]AXI4_Lite_ARADDR;
  input [0:0]E;
  input [31:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 ;

  wire AXI4_Lite_ACLK;
  wire [6:0]AXI4_Lite_ARADDR;
  wire \AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ;
  wire [31:0]D;
  wire [0:0]E;
  wire [30:0]Q;
  wire [3:0]S;
  wire data_reg_axi_enable_1_1_reg_0;
  wire data_reg_axi_enable_1_1_reg_1;
  wire [31:31]data_reg_packet_size_axi4_stream_master_1_1;
  wire [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[12]_0 ;
  wire [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[16]_0 ;
  wire [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[20]_0 ;
  wire [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[24]_0 ;
  wire [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[28]_0 ;
  wire [2:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_0 ;
  wire [31:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 ;
  wire [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[8]_0 ;
  wire [31:0]read_reg_Out2;
  wire [31:0]\read_reg_Out2_reg[31]_0 ;
  wire [31:31]read_reg_ip_timestamp;
  wire write_axi_enable;

  LUT5 #(
    .INIT(32'h0A800080)) 
    \AXI4_Lite_RDATA_tmp[0]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(read_reg_Out2[0]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(AXI4_Lite_ARADDR[0]),
        .I4(read_reg_ip_timestamp),
        .O(\read_reg_Out2_reg[31]_0 [0]));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT4 #(
    .INIT(16'h2000)) 
    \AXI4_Lite_RDATA_tmp[10]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(AXI4_Lite_ARADDR[0]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(read_reg_Out2[10]),
        .O(\read_reg_Out2_reg[31]_0 [10]));
  LUT5 #(
    .INIT(32'h0A800080)) 
    \AXI4_Lite_RDATA_tmp[11]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(read_reg_Out2[11]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(AXI4_Lite_ARADDR[0]),
        .I4(read_reg_ip_timestamp),
        .O(\read_reg_Out2_reg[31]_0 [11]));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT4 #(
    .INIT(16'h2000)) 
    \AXI4_Lite_RDATA_tmp[12]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(AXI4_Lite_ARADDR[0]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(read_reg_Out2[12]),
        .O(\read_reg_Out2_reg[31]_0 [12]));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT4 #(
    .INIT(16'h2000)) 
    \AXI4_Lite_RDATA_tmp[13]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(AXI4_Lite_ARADDR[0]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(read_reg_Out2[13]),
        .O(\read_reg_Out2_reg[31]_0 [13]));
  LUT5 #(
    .INIT(32'h0A800080)) 
    \AXI4_Lite_RDATA_tmp[14]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(read_reg_Out2[14]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(AXI4_Lite_ARADDR[0]),
        .I4(read_reg_ip_timestamp),
        .O(\read_reg_Out2_reg[31]_0 [14]));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT4 #(
    .INIT(16'h2000)) 
    \AXI4_Lite_RDATA_tmp[15]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(AXI4_Lite_ARADDR[0]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(read_reg_Out2[15]),
        .O(\read_reg_Out2_reg[31]_0 [15]));
  LUT5 #(
    .INIT(32'h0A800080)) 
    \AXI4_Lite_RDATA_tmp[16]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(read_reg_Out2[16]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(AXI4_Lite_ARADDR[0]),
        .I4(read_reg_ip_timestamp),
        .O(\read_reg_Out2_reg[31]_0 [16]));
  LUT5 #(
    .INIT(32'h0A800080)) 
    \AXI4_Lite_RDATA_tmp[17]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(read_reg_Out2[17]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(AXI4_Lite_ARADDR[0]),
        .I4(read_reg_ip_timestamp),
        .O(\read_reg_Out2_reg[31]_0 [17]));
  LUT5 #(
    .INIT(32'h0A800080)) 
    \AXI4_Lite_RDATA_tmp[18]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(read_reg_Out2[18]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(AXI4_Lite_ARADDR[0]),
        .I4(read_reg_ip_timestamp),
        .O(\read_reg_Out2_reg[31]_0 [18]));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT4 #(
    .INIT(16'h2000)) 
    \AXI4_Lite_RDATA_tmp[19]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(AXI4_Lite_ARADDR[0]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(read_reg_Out2[19]),
        .O(\read_reg_Out2_reg[31]_0 [19]));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT4 #(
    .INIT(16'h2000)) 
    \AXI4_Lite_RDATA_tmp[1]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(AXI4_Lite_ARADDR[0]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(read_reg_Out2[1]),
        .O(\read_reg_Out2_reg[31]_0 [1]));
  LUT5 #(
    .INIT(32'h0A800080)) 
    \AXI4_Lite_RDATA_tmp[20]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(read_reg_Out2[20]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(AXI4_Lite_ARADDR[0]),
        .I4(read_reg_ip_timestamp),
        .O(\read_reg_Out2_reg[31]_0 [20]));
  LUT5 #(
    .INIT(32'h0A800080)) 
    \AXI4_Lite_RDATA_tmp[21]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(read_reg_Out2[21]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(AXI4_Lite_ARADDR[0]),
        .I4(read_reg_ip_timestamp),
        .O(\read_reg_Out2_reg[31]_0 [21]));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT4 #(
    .INIT(16'h2000)) 
    \AXI4_Lite_RDATA_tmp[22]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(AXI4_Lite_ARADDR[0]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(read_reg_Out2[22]),
        .O(\read_reg_Out2_reg[31]_0 [22]));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT4 #(
    .INIT(16'h2000)) 
    \AXI4_Lite_RDATA_tmp[23]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(AXI4_Lite_ARADDR[0]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(read_reg_Out2[23]),
        .O(\read_reg_Out2_reg[31]_0 [23]));
  LUT5 #(
    .INIT(32'h0A800080)) 
    \AXI4_Lite_RDATA_tmp[24]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(read_reg_Out2[24]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(AXI4_Lite_ARADDR[0]),
        .I4(read_reg_ip_timestamp),
        .O(\read_reg_Out2_reg[31]_0 [24]));
  LUT5 #(
    .INIT(32'h0A800080)) 
    \AXI4_Lite_RDATA_tmp[25]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(read_reg_Out2[25]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(AXI4_Lite_ARADDR[0]),
        .I4(read_reg_ip_timestamp),
        .O(\read_reg_Out2_reg[31]_0 [25]));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT4 #(
    .INIT(16'h2000)) 
    \AXI4_Lite_RDATA_tmp[26]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(AXI4_Lite_ARADDR[0]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(read_reg_Out2[26]),
        .O(\read_reg_Out2_reg[31]_0 [26]));
  LUT5 #(
    .INIT(32'h0A800080)) 
    \AXI4_Lite_RDATA_tmp[27]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(read_reg_Out2[27]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(AXI4_Lite_ARADDR[0]),
        .I4(read_reg_ip_timestamp),
        .O(\read_reg_Out2_reg[31]_0 [27]));
  LUT5 #(
    .INIT(32'h0A800080)) 
    \AXI4_Lite_RDATA_tmp[28]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(read_reg_Out2[28]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(AXI4_Lite_ARADDR[0]),
        .I4(read_reg_ip_timestamp),
        .O(\read_reg_Out2_reg[31]_0 [28]));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT4 #(
    .INIT(16'h2000)) 
    \AXI4_Lite_RDATA_tmp[29]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(AXI4_Lite_ARADDR[0]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(read_reg_Out2[29]),
        .O(\read_reg_Out2_reg[31]_0 [29]));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT4 #(
    .INIT(16'h2000)) 
    \AXI4_Lite_RDATA_tmp[2]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(AXI4_Lite_ARADDR[0]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(read_reg_Out2[2]),
        .O(\read_reg_Out2_reg[31]_0 [2]));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT4 #(
    .INIT(16'h2000)) 
    \AXI4_Lite_RDATA_tmp[30]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(AXI4_Lite_ARADDR[0]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(read_reg_Out2[30]),
        .O(\read_reg_Out2_reg[31]_0 [30]));
  LUT5 #(
    .INIT(32'h0A800080)) 
    \AXI4_Lite_RDATA_tmp[31]_i_2 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(read_reg_Out2[31]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(AXI4_Lite_ARADDR[0]),
        .I4(read_reg_ip_timestamp),
        .O(\read_reg_Out2_reg[31]_0 [31]));
  LUT5 #(
    .INIT(32'h00000002)) 
    \AXI4_Lite_RDATA_tmp[31]_i_3 
       (.I0(AXI4_Lite_ARADDR[1]),
        .I1(AXI4_Lite_ARADDR[3]),
        .I2(AXI4_Lite_ARADDR[2]),
        .I3(AXI4_Lite_ARADDR[4]),
        .I4(AXI4_Lite_ARADDR[5]),
        .O(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h0A800080)) 
    \AXI4_Lite_RDATA_tmp[3]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(read_reg_Out2[3]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(AXI4_Lite_ARADDR[0]),
        .I4(read_reg_ip_timestamp),
        .O(\read_reg_Out2_reg[31]_0 [3]));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT4 #(
    .INIT(16'h2000)) 
    \AXI4_Lite_RDATA_tmp[4]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(AXI4_Lite_ARADDR[0]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(read_reg_Out2[4]),
        .O(\read_reg_Out2_reg[31]_0 [4]));
  LUT5 #(
    .INIT(32'h0A800080)) 
    \AXI4_Lite_RDATA_tmp[5]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(read_reg_Out2[5]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(AXI4_Lite_ARADDR[0]),
        .I4(read_reg_ip_timestamp),
        .O(\read_reg_Out2_reg[31]_0 [5]));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT4 #(
    .INIT(16'h2000)) 
    \AXI4_Lite_RDATA_tmp[6]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(AXI4_Lite_ARADDR[0]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(read_reg_Out2[6]),
        .O(\read_reg_Out2_reg[31]_0 [6]));
  LUT5 #(
    .INIT(32'h0A800080)) 
    \AXI4_Lite_RDATA_tmp[7]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(read_reg_Out2[7]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(AXI4_Lite_ARADDR[0]),
        .I4(read_reg_ip_timestamp),
        .O(\read_reg_Out2_reg[31]_0 [7]));
  LUT5 #(
    .INIT(32'h0A800080)) 
    \AXI4_Lite_RDATA_tmp[8]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(read_reg_Out2[8]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(AXI4_Lite_ARADDR[0]),
        .I4(read_reg_ip_timestamp),
        .O(\read_reg_Out2_reg[31]_0 [8]));
  LUT5 #(
    .INIT(32'h0A800080)) 
    \AXI4_Lite_RDATA_tmp[9]_i_1 
       (.I0(\AXI4_Lite_RDATA_tmp[31]_i_3_n_0 ),
        .I1(read_reg_Out2[9]),
        .I2(AXI4_Lite_ARADDR[6]),
        .I3(AXI4_Lite_ARADDR[0]),
        .I4(read_reg_ip_timestamp),
        .O(\read_reg_Out2_reg[31]_0 [9]));
  FDPE data_reg_axi_enable_1_1_reg
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .D(data_reg_axi_enable_1_1_reg_1),
        .PRE(data_reg_axi_enable_1_1_reg_0),
        .Q(write_axi_enable));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[0] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [0]),
        .Q(Q[0]));
  FDPE \data_reg_packet_size_axi4_stream_master_1_1_reg[10] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [10]),
        .PRE(data_reg_axi_enable_1_1_reg_0),
        .Q(Q[10]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[11] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [11]),
        .Q(Q[11]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[12] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [12]),
        .Q(Q[12]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[13] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [13]),
        .Q(Q[13]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[14] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [14]),
        .Q(Q[14]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[15] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [15]),
        .Q(Q[15]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[16] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [16]),
        .Q(Q[16]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[17] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [17]),
        .Q(Q[17]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[18] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [18]),
        .Q(Q[18]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[19] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [19]),
        .Q(Q[19]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[1] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [1]),
        .Q(Q[1]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[20] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [20]),
        .Q(Q[20]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[21] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [21]),
        .Q(Q[21]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[22] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [22]),
        .Q(Q[22]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[23] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [23]),
        .Q(Q[23]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[24] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [24]),
        .Q(Q[24]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[25] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [25]),
        .Q(Q[25]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[26] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [26]),
        .Q(Q[26]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[27] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [27]),
        .Q(Q[27]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[28] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [28]),
        .Q(Q[28]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[29] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [29]),
        .Q(Q[29]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[2] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [2]),
        .Q(Q[2]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[30] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [30]),
        .Q(Q[30]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[31] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [31]),
        .Q(data_reg_packet_size_axi4_stream_master_1_1));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[3] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [3]),
        .Q(Q[3]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[4] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [4]),
        .Q(Q[4]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[5] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [5]),
        .Q(Q[5]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[6] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [6]),
        .Q(Q[6]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[7] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [7]),
        .Q(Q[7]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[8] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [8]),
        .Q(Q[8]));
  FDCE \data_reg_packet_size_axi4_stream_master_1_1_reg[9] 
       (.C(AXI4_Lite_ACLK),
        .CE(E),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 [9]),
        .Q(Q[9]));
  FDCE \read_reg_Out2_reg[0] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[0]),
        .Q(read_reg_Out2[0]));
  FDCE \read_reg_Out2_reg[10] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[10]),
        .Q(read_reg_Out2[10]));
  FDCE \read_reg_Out2_reg[11] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[11]),
        .Q(read_reg_Out2[11]));
  FDCE \read_reg_Out2_reg[12] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[12]),
        .Q(read_reg_Out2[12]));
  FDCE \read_reg_Out2_reg[13] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[13]),
        .Q(read_reg_Out2[13]));
  FDCE \read_reg_Out2_reg[14] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[14]),
        .Q(read_reg_Out2[14]));
  FDCE \read_reg_Out2_reg[15] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[15]),
        .Q(read_reg_Out2[15]));
  FDCE \read_reg_Out2_reg[16] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[16]),
        .Q(read_reg_Out2[16]));
  FDCE \read_reg_Out2_reg[17] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[17]),
        .Q(read_reg_Out2[17]));
  FDCE \read_reg_Out2_reg[18] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[18]),
        .Q(read_reg_Out2[18]));
  FDCE \read_reg_Out2_reg[19] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[19]),
        .Q(read_reg_Out2[19]));
  FDCE \read_reg_Out2_reg[1] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[1]),
        .Q(read_reg_Out2[1]));
  FDCE \read_reg_Out2_reg[20] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[20]),
        .Q(read_reg_Out2[20]));
  FDCE \read_reg_Out2_reg[21] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[21]),
        .Q(read_reg_Out2[21]));
  FDCE \read_reg_Out2_reg[22] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[22]),
        .Q(read_reg_Out2[22]));
  FDCE \read_reg_Out2_reg[23] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[23]),
        .Q(read_reg_Out2[23]));
  FDCE \read_reg_Out2_reg[24] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[24]),
        .Q(read_reg_Out2[24]));
  FDCE \read_reg_Out2_reg[25] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[25]),
        .Q(read_reg_Out2[25]));
  FDCE \read_reg_Out2_reg[26] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[26]),
        .Q(read_reg_Out2[26]));
  FDCE \read_reg_Out2_reg[27] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[27]),
        .Q(read_reg_Out2[27]));
  FDCE \read_reg_Out2_reg[28] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[28]),
        .Q(read_reg_Out2[28]));
  FDCE \read_reg_Out2_reg[29] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[29]),
        .Q(read_reg_Out2[29]));
  FDCE \read_reg_Out2_reg[2] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[2]),
        .Q(read_reg_Out2[2]));
  FDCE \read_reg_Out2_reg[30] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[30]),
        .Q(read_reg_Out2[30]));
  FDCE \read_reg_Out2_reg[31] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[31]),
        .Q(read_reg_Out2[31]));
  FDCE \read_reg_Out2_reg[3] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[3]),
        .Q(read_reg_Out2[3]));
  FDCE \read_reg_Out2_reg[4] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[4]),
        .Q(read_reg_Out2[4]));
  FDCE \read_reg_Out2_reg[5] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[5]),
        .Q(read_reg_Out2[5]));
  FDCE \read_reg_Out2_reg[6] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[6]),
        .Q(read_reg_Out2[6]));
  FDCE \read_reg_Out2_reg[7] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[7]),
        .Q(read_reg_Out2[7]));
  FDCE \read_reg_Out2_reg[8] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[8]),
        .Q(read_reg_Out2[8]));
  FDCE \read_reg_Out2_reg[9] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(D[9]),
        .Q(read_reg_Out2[9]));
  FDCE \read_reg_ip_timestamp_reg[31] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(data_reg_axi_enable_1_1_reg_0),
        .D(1'b1),
        .Q(read_reg_ip_timestamp));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__0_i_1
       (.I0(Q[8]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[8]_0 [3]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__0_i_2
       (.I0(Q[7]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[8]_0 [2]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__0_i_3
       (.I0(Q[6]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[8]_0 [1]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__0_i_4
       (.I0(Q[5]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[8]_0 [0]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__1_i_1
       (.I0(Q[12]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[12]_0 [3]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__1_i_2
       (.I0(Q[11]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[12]_0 [2]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__1_i_3
       (.I0(Q[10]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[12]_0 [1]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__1_i_4
       (.I0(Q[9]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[12]_0 [0]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__2_i_1
       (.I0(Q[16]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[16]_0 [3]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__2_i_2
       (.I0(Q[15]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[16]_0 [2]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__2_i_3
       (.I0(Q[14]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[16]_0 [1]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__2_i_4
       (.I0(Q[13]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[16]_0 [0]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__3_i_1
       (.I0(Q[20]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[20]_0 [3]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__3_i_2
       (.I0(Q[19]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[20]_0 [2]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__3_i_3
       (.I0(Q[18]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[20]_0 [1]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__3_i_4
       (.I0(Q[17]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[20]_0 [0]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__4_i_1
       (.I0(Q[24]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[24]_0 [3]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__4_i_2
       (.I0(Q[23]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[24]_0 [2]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__4_i_3
       (.I0(Q[22]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[24]_0 [1]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__4_i_4
       (.I0(Q[21]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[24]_0 [0]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__5_i_1
       (.I0(Q[28]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[28]_0 [3]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__5_i_2
       (.I0(Q[27]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[28]_0 [2]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__5_i_3
       (.I0(Q[26]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[28]_0 [1]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__5_i_4
       (.I0(Q[25]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[28]_0 [0]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__6_i_1
       (.I0(data_reg_packet_size_axi4_stream_master_1_1),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_0 [2]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__6_i_2
       (.I0(Q[30]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_0 [1]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry__6_i_3
       (.I0(Q[29]),
        .O(\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_0 [0]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry_i_1
       (.I0(Q[4]),
        .O(S[3]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry_i_2
       (.I0(Q[3]),
        .O(S[2]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry_i_3
       (.I0(Q[2]),
        .O(S[1]));
  LUT1 #(
    .INIT(2'h1)) 
    tlast_size_value_carry_i_4
       (.I0(Q[1]),
        .O(S[0]));
endmodule

(* ORIG_REF_NAME = "ADPCMDeco_ip_axi4_stream_master" *) 
module design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi4_stream_master
   (out_valid_reg,
    CO,
    AXI4_Stream_Master_TLAST,
    auto_ready,
    AXI4_Stream_Master_TDATA,
    IPCORE_CLK,
    \fifo_sample_count_reg[2] ,
    Q,
    S,
    auto_tlast0_carry_i_3_0,
    auto_tlast0_carry_i_1_0,
    auto_tlast0_carry__0_i_4_0,
    auto_tlast0_carry__0_i_3_0,
    auto_tlast0_carry__0_i_1_0,
    auto_tlast0_carry__1_i_3,
    auto_tlast0_carry__1_i_2,
    AXI4_Stream_Master_TREADY,
    Push,
    wr_din,
    In_rsvd,
    E);
  output out_valid_reg;
  output [0:0]CO;
  output AXI4_Stream_Master_TLAST;
  output auto_ready;
  output [31:0]AXI4_Stream_Master_TDATA;
  input IPCORE_CLK;
  input \fifo_sample_count_reg[2] ;
  input [30:0]Q;
  input [3:0]S;
  input [3:0]auto_tlast0_carry_i_3_0;
  input [3:0]auto_tlast0_carry_i_1_0;
  input [3:0]auto_tlast0_carry__0_i_4_0;
  input [3:0]auto_tlast0_carry__0_i_3_0;
  input [3:0]auto_tlast0_carry__0_i_1_0;
  input [3:0]auto_tlast0_carry__1_i_3;
  input [2:0]auto_tlast0_carry__1_i_2;
  input AXI4_Stream_Master_TREADY;
  input Push;
  input [31:0]wr_din;
  input In_rsvd;
  input [0:0]E;

  wire [31:0]AXI4_Stream_Master_TDATA;
  wire AXI4_Stream_Master_TLAST;
  wire AXI4_Stream_Master_TREADY;
  wire [0:0]CO;
  wire [0:0]E;
  wire IPCORE_CLK;
  wire In_rsvd;
  wire Push;
  wire [30:0]Q;
  wire [3:0]S;
  wire auto_ready;
  wire [3:0]auto_tlast0_carry__0_i_1_0;
  wire auto_tlast0_carry__0_i_1_n_0;
  wire auto_tlast0_carry__0_i_2_n_0;
  wire [3:0]auto_tlast0_carry__0_i_3_0;
  wire auto_tlast0_carry__0_i_3_n_0;
  wire [3:0]auto_tlast0_carry__0_i_4_0;
  wire auto_tlast0_carry__0_i_4_n_0;
  wire auto_tlast0_carry__0_n_0;
  wire auto_tlast0_carry__0_n_1;
  wire auto_tlast0_carry__0_n_2;
  wire auto_tlast0_carry__0_n_3;
  wire [2:0]auto_tlast0_carry__1_i_2;
  wire [3:0]auto_tlast0_carry__1_i_3;
  wire auto_tlast0_carry__1_n_2;
  wire auto_tlast0_carry__1_n_3;
  wire [3:0]auto_tlast0_carry_i_1_0;
  wire auto_tlast0_carry_i_1_n_0;
  wire auto_tlast0_carry_i_2_n_0;
  wire [3:0]auto_tlast0_carry_i_3_0;
  wire auto_tlast0_carry_i_3_n_0;
  wire auto_tlast0_carry_i_4_n_0;
  wire auto_tlast0_carry_n_0;
  wire auto_tlast0_carry_n_1;
  wire auto_tlast0_carry_n_2;
  wire auto_tlast0_carry_n_3;
  wire \fifo_sample_count_reg[2] ;
  wire out_valid_reg;
  wire [31:0]tlast_counter_out;
  wire [31:1]tlast_counter_out0;
  wire tlast_counter_out0_carry__0_n_0;
  wire tlast_counter_out0_carry__0_n_1;
  wire tlast_counter_out0_carry__0_n_2;
  wire tlast_counter_out0_carry__0_n_3;
  wire tlast_counter_out0_carry__1_n_0;
  wire tlast_counter_out0_carry__1_n_1;
  wire tlast_counter_out0_carry__1_n_2;
  wire tlast_counter_out0_carry__1_n_3;
  wire tlast_counter_out0_carry__2_n_0;
  wire tlast_counter_out0_carry__2_n_1;
  wire tlast_counter_out0_carry__2_n_2;
  wire tlast_counter_out0_carry__2_n_3;
  wire tlast_counter_out0_carry__3_n_0;
  wire tlast_counter_out0_carry__3_n_1;
  wire tlast_counter_out0_carry__3_n_2;
  wire tlast_counter_out0_carry__3_n_3;
  wire tlast_counter_out0_carry__4_n_0;
  wire tlast_counter_out0_carry__4_n_1;
  wire tlast_counter_out0_carry__4_n_2;
  wire tlast_counter_out0_carry__4_n_3;
  wire tlast_counter_out0_carry__5_n_0;
  wire tlast_counter_out0_carry__5_n_1;
  wire tlast_counter_out0_carry__5_n_2;
  wire tlast_counter_out0_carry__5_n_3;
  wire tlast_counter_out0_carry__6_n_2;
  wire tlast_counter_out0_carry__6_n_3;
  wire tlast_counter_out0_carry_n_0;
  wire tlast_counter_out0_carry_n_1;
  wire tlast_counter_out0_carry_n_2;
  wire tlast_counter_out0_carry_n_3;
  wire \tlast_counter_out[0]_i_1_n_0 ;
  wire \tlast_counter_out[10]_i_1_n_0 ;
  wire \tlast_counter_out[11]_i_1_n_0 ;
  wire \tlast_counter_out[12]_i_1_n_0 ;
  wire \tlast_counter_out[13]_i_1_n_0 ;
  wire \tlast_counter_out[14]_i_1_n_0 ;
  wire \tlast_counter_out[15]_i_1_n_0 ;
  wire \tlast_counter_out[16]_i_1_n_0 ;
  wire \tlast_counter_out[17]_i_1_n_0 ;
  wire \tlast_counter_out[18]_i_1_n_0 ;
  wire \tlast_counter_out[19]_i_1_n_0 ;
  wire \tlast_counter_out[1]_i_1_n_0 ;
  wire \tlast_counter_out[20]_i_1_n_0 ;
  wire \tlast_counter_out[21]_i_1_n_0 ;
  wire \tlast_counter_out[22]_i_1_n_0 ;
  wire \tlast_counter_out[23]_i_1_n_0 ;
  wire \tlast_counter_out[24]_i_1_n_0 ;
  wire \tlast_counter_out[25]_i_1_n_0 ;
  wire \tlast_counter_out[26]_i_1_n_0 ;
  wire \tlast_counter_out[27]_i_1_n_0 ;
  wire \tlast_counter_out[28]_i_1_n_0 ;
  wire \tlast_counter_out[29]_i_1_n_0 ;
  wire \tlast_counter_out[2]_i_1_n_0 ;
  wire \tlast_counter_out[30]_i_1_n_0 ;
  wire \tlast_counter_out[31]_i_2_n_0 ;
  wire \tlast_counter_out[3]_i_1_n_0 ;
  wire \tlast_counter_out[4]_i_1_n_0 ;
  wire \tlast_counter_out[5]_i_1_n_0 ;
  wire \tlast_counter_out[6]_i_1_n_0 ;
  wire \tlast_counter_out[7]_i_1_n_0 ;
  wire \tlast_counter_out[8]_i_1_n_0 ;
  wire \tlast_counter_out[9]_i_1_n_0 ;
  wire [31:1]tlast_size_value;
  wire tlast_size_value_carry__0_n_0;
  wire tlast_size_value_carry__0_n_1;
  wire tlast_size_value_carry__0_n_2;
  wire tlast_size_value_carry__0_n_3;
  wire tlast_size_value_carry__1_n_0;
  wire tlast_size_value_carry__1_n_1;
  wire tlast_size_value_carry__1_n_2;
  wire tlast_size_value_carry__1_n_3;
  wire tlast_size_value_carry__2_n_0;
  wire tlast_size_value_carry__2_n_1;
  wire tlast_size_value_carry__2_n_2;
  wire tlast_size_value_carry__2_n_3;
  wire tlast_size_value_carry__3_n_0;
  wire tlast_size_value_carry__3_n_1;
  wire tlast_size_value_carry__3_n_2;
  wire tlast_size_value_carry__3_n_3;
  wire tlast_size_value_carry__4_n_0;
  wire tlast_size_value_carry__4_n_1;
  wire tlast_size_value_carry__4_n_2;
  wire tlast_size_value_carry__4_n_3;
  wire tlast_size_value_carry__5_n_0;
  wire tlast_size_value_carry__5_n_1;
  wire tlast_size_value_carry__5_n_2;
  wire tlast_size_value_carry__5_n_3;
  wire tlast_size_value_carry__6_n_2;
  wire tlast_size_value_carry__6_n_3;
  wire tlast_size_value_carry_n_0;
  wire tlast_size_value_carry_n_1;
  wire tlast_size_value_carry_n_2;
  wire tlast_size_value_carry_n_3;
  wire u_ADPCMDeco_ip_fifo_TLAST_OUT_inst_n_1;
  wire u_ADPCMDeco_ip_fifo_TLAST_OUT_inst_n_2;
  wire u_ADPCMDeco_ip_fifo_TLAST_OUT_inst_n_3;
  wire [31:0]wr_din;
  wire [3:0]NLW_auto_tlast0_carry_O_UNCONNECTED;
  wire [3:0]NLW_auto_tlast0_carry__0_O_UNCONNECTED;
  wire [3:3]NLW_auto_tlast0_carry__1_CO_UNCONNECTED;
  wire [3:0]NLW_auto_tlast0_carry__1_O_UNCONNECTED;
  wire [3:2]NLW_tlast_counter_out0_carry__6_CO_UNCONNECTED;
  wire [3:3]NLW_tlast_counter_out0_carry__6_O_UNCONNECTED;
  wire [3:2]NLW_tlast_size_value_carry__6_CO_UNCONNECTED;
  wire [3:3]NLW_tlast_size_value_carry__6_O_UNCONNECTED;

  CARRY4 auto_tlast0_carry
       (.CI(1'b0),
        .CO({auto_tlast0_carry_n_0,auto_tlast0_carry_n_1,auto_tlast0_carry_n_2,auto_tlast0_carry_n_3}),
        .CYINIT(1'b1),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_auto_tlast0_carry_O_UNCONNECTED[3:0]),
        .S({auto_tlast0_carry_i_1_n_0,auto_tlast0_carry_i_2_n_0,auto_tlast0_carry_i_3_n_0,auto_tlast0_carry_i_4_n_0}));
  CARRY4 auto_tlast0_carry__0
       (.CI(auto_tlast0_carry_n_0),
        .CO({auto_tlast0_carry__0_n_0,auto_tlast0_carry__0_n_1,auto_tlast0_carry__0_n_2,auto_tlast0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_auto_tlast0_carry__0_O_UNCONNECTED[3:0]),
        .S({auto_tlast0_carry__0_i_1_n_0,auto_tlast0_carry__0_i_2_n_0,auto_tlast0_carry__0_i_3_n_0,auto_tlast0_carry__0_i_4_n_0}));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    auto_tlast0_carry__0_i_1
       (.I0(tlast_counter_out[21]),
        .I1(tlast_size_value[21]),
        .I2(tlast_size_value[23]),
        .I3(tlast_counter_out[23]),
        .I4(tlast_size_value[22]),
        .I5(tlast_counter_out[22]),
        .O(auto_tlast0_carry__0_i_1_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    auto_tlast0_carry__0_i_2
       (.I0(tlast_counter_out[18]),
        .I1(tlast_size_value[18]),
        .I2(tlast_size_value[20]),
        .I3(tlast_counter_out[20]),
        .I4(tlast_size_value[19]),
        .I5(tlast_counter_out[19]),
        .O(auto_tlast0_carry__0_i_2_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    auto_tlast0_carry__0_i_3
       (.I0(tlast_counter_out[15]),
        .I1(tlast_size_value[15]),
        .I2(tlast_size_value[17]),
        .I3(tlast_counter_out[17]),
        .I4(tlast_size_value[16]),
        .I5(tlast_counter_out[16]),
        .O(auto_tlast0_carry__0_i_3_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    auto_tlast0_carry__0_i_4
       (.I0(tlast_counter_out[12]),
        .I1(tlast_size_value[12]),
        .I2(tlast_size_value[14]),
        .I3(tlast_counter_out[14]),
        .I4(tlast_size_value[13]),
        .I5(tlast_counter_out[13]),
        .O(auto_tlast0_carry__0_i_4_n_0));
  CARRY4 auto_tlast0_carry__1
       (.CI(auto_tlast0_carry__0_n_0),
        .CO({NLW_auto_tlast0_carry__1_CO_UNCONNECTED[3],CO,auto_tlast0_carry__1_n_2,auto_tlast0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_auto_tlast0_carry__1_O_UNCONNECTED[3:0]),
        .S({1'b0,u_ADPCMDeco_ip_fifo_TLAST_OUT_inst_n_1,u_ADPCMDeco_ip_fifo_TLAST_OUT_inst_n_2,u_ADPCMDeco_ip_fifo_TLAST_OUT_inst_n_3}));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    auto_tlast0_carry_i_1
       (.I0(tlast_counter_out[9]),
        .I1(tlast_size_value[9]),
        .I2(tlast_size_value[11]),
        .I3(tlast_counter_out[11]),
        .I4(tlast_size_value[10]),
        .I5(tlast_counter_out[10]),
        .O(auto_tlast0_carry_i_1_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    auto_tlast0_carry_i_2
       (.I0(tlast_counter_out[6]),
        .I1(tlast_size_value[6]),
        .I2(tlast_size_value[8]),
        .I3(tlast_counter_out[8]),
        .I4(tlast_size_value[7]),
        .I5(tlast_counter_out[7]),
        .O(auto_tlast0_carry_i_2_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    auto_tlast0_carry_i_3
       (.I0(tlast_counter_out[3]),
        .I1(tlast_size_value[3]),
        .I2(tlast_size_value[5]),
        .I3(tlast_counter_out[5]),
        .I4(tlast_size_value[4]),
        .I5(tlast_counter_out[4]),
        .O(auto_tlast0_carry_i_3_n_0));
  LUT6 #(
    .INIT(64'h6006000000006006)) 
    auto_tlast0_carry_i_4
       (.I0(tlast_counter_out[0]),
        .I1(Q[0]),
        .I2(tlast_size_value[2]),
        .I3(tlast_counter_out[2]),
        .I4(tlast_size_value[1]),
        .I5(tlast_counter_out[1]),
        .O(auto_tlast0_carry_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tlast_counter_out0_carry
       (.CI(1'b0),
        .CO({tlast_counter_out0_carry_n_0,tlast_counter_out0_carry_n_1,tlast_counter_out0_carry_n_2,tlast_counter_out0_carry_n_3}),
        .CYINIT(tlast_counter_out[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(tlast_counter_out0[4:1]),
        .S(tlast_counter_out[4:1]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tlast_counter_out0_carry__0
       (.CI(tlast_counter_out0_carry_n_0),
        .CO({tlast_counter_out0_carry__0_n_0,tlast_counter_out0_carry__0_n_1,tlast_counter_out0_carry__0_n_2,tlast_counter_out0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(tlast_counter_out0[8:5]),
        .S(tlast_counter_out[8:5]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tlast_counter_out0_carry__1
       (.CI(tlast_counter_out0_carry__0_n_0),
        .CO({tlast_counter_out0_carry__1_n_0,tlast_counter_out0_carry__1_n_1,tlast_counter_out0_carry__1_n_2,tlast_counter_out0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(tlast_counter_out0[12:9]),
        .S(tlast_counter_out[12:9]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tlast_counter_out0_carry__2
       (.CI(tlast_counter_out0_carry__1_n_0),
        .CO({tlast_counter_out0_carry__2_n_0,tlast_counter_out0_carry__2_n_1,tlast_counter_out0_carry__2_n_2,tlast_counter_out0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(tlast_counter_out0[16:13]),
        .S(tlast_counter_out[16:13]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tlast_counter_out0_carry__3
       (.CI(tlast_counter_out0_carry__2_n_0),
        .CO({tlast_counter_out0_carry__3_n_0,tlast_counter_out0_carry__3_n_1,tlast_counter_out0_carry__3_n_2,tlast_counter_out0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(tlast_counter_out0[20:17]),
        .S(tlast_counter_out[20:17]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tlast_counter_out0_carry__4
       (.CI(tlast_counter_out0_carry__3_n_0),
        .CO({tlast_counter_out0_carry__4_n_0,tlast_counter_out0_carry__4_n_1,tlast_counter_out0_carry__4_n_2,tlast_counter_out0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(tlast_counter_out0[24:21]),
        .S(tlast_counter_out[24:21]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tlast_counter_out0_carry__5
       (.CI(tlast_counter_out0_carry__4_n_0),
        .CO({tlast_counter_out0_carry__5_n_0,tlast_counter_out0_carry__5_n_1,tlast_counter_out0_carry__5_n_2,tlast_counter_out0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(tlast_counter_out0[28:25]),
        .S(tlast_counter_out[28:25]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tlast_counter_out0_carry__6
       (.CI(tlast_counter_out0_carry__5_n_0),
        .CO({NLW_tlast_counter_out0_carry__6_CO_UNCONNECTED[3:2],tlast_counter_out0_carry__6_n_2,tlast_counter_out0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_tlast_counter_out0_carry__6_O_UNCONNECTED[3],tlast_counter_out0[31:29]}),
        .S({1'b0,tlast_counter_out[31:29]}));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \tlast_counter_out[0]_i_1 
       (.I0(tlast_counter_out[0]),
        .I1(CO),
        .O(\tlast_counter_out[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[10]_i_1 
       (.I0(tlast_counter_out0[10]),
        .I1(CO),
        .O(\tlast_counter_out[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[11]_i_1 
       (.I0(tlast_counter_out0[11]),
        .I1(CO),
        .O(\tlast_counter_out[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[12]_i_1 
       (.I0(tlast_counter_out0[12]),
        .I1(CO),
        .O(\tlast_counter_out[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[13]_i_1 
       (.I0(tlast_counter_out0[13]),
        .I1(CO),
        .O(\tlast_counter_out[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[14]_i_1 
       (.I0(tlast_counter_out0[14]),
        .I1(CO),
        .O(\tlast_counter_out[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[15]_i_1 
       (.I0(tlast_counter_out0[15]),
        .I1(CO),
        .O(\tlast_counter_out[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[16]_i_1 
       (.I0(tlast_counter_out0[16]),
        .I1(CO),
        .O(\tlast_counter_out[16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[17]_i_1 
       (.I0(tlast_counter_out0[17]),
        .I1(CO),
        .O(\tlast_counter_out[17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[18]_i_1 
       (.I0(tlast_counter_out0[18]),
        .I1(CO),
        .O(\tlast_counter_out[18]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[19]_i_1 
       (.I0(tlast_counter_out0[19]),
        .I1(CO),
        .O(\tlast_counter_out[19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[1]_i_1 
       (.I0(tlast_counter_out0[1]),
        .I1(CO),
        .O(\tlast_counter_out[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[20]_i_1 
       (.I0(tlast_counter_out0[20]),
        .I1(CO),
        .O(\tlast_counter_out[20]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[21]_i_1 
       (.I0(tlast_counter_out0[21]),
        .I1(CO),
        .O(\tlast_counter_out[21]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[22]_i_1 
       (.I0(tlast_counter_out0[22]),
        .I1(CO),
        .O(\tlast_counter_out[22]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[23]_i_1 
       (.I0(tlast_counter_out0[23]),
        .I1(CO),
        .O(\tlast_counter_out[23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[24]_i_1 
       (.I0(tlast_counter_out0[24]),
        .I1(CO),
        .O(\tlast_counter_out[24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[25]_i_1 
       (.I0(tlast_counter_out0[25]),
        .I1(CO),
        .O(\tlast_counter_out[25]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[26]_i_1 
       (.I0(tlast_counter_out0[26]),
        .I1(CO),
        .O(\tlast_counter_out[26]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[27]_i_1 
       (.I0(tlast_counter_out0[27]),
        .I1(CO),
        .O(\tlast_counter_out[27]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[28]_i_1 
       (.I0(tlast_counter_out0[28]),
        .I1(CO),
        .O(\tlast_counter_out[28]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[29]_i_1 
       (.I0(tlast_counter_out0[29]),
        .I1(CO),
        .O(\tlast_counter_out[29]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[2]_i_1 
       (.I0(tlast_counter_out0[2]),
        .I1(CO),
        .O(\tlast_counter_out[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[30]_i_1 
       (.I0(tlast_counter_out0[30]),
        .I1(CO),
        .O(\tlast_counter_out[30]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[31]_i_2 
       (.I0(tlast_counter_out0[31]),
        .I1(CO),
        .O(\tlast_counter_out[31]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[3]_i_1 
       (.I0(tlast_counter_out0[3]),
        .I1(CO),
        .O(\tlast_counter_out[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[4]_i_1 
       (.I0(tlast_counter_out0[4]),
        .I1(CO),
        .O(\tlast_counter_out[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[5]_i_1 
       (.I0(tlast_counter_out0[5]),
        .I1(CO),
        .O(\tlast_counter_out[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[6]_i_1 
       (.I0(tlast_counter_out0[6]),
        .I1(CO),
        .O(\tlast_counter_out[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[7]_i_1 
       (.I0(tlast_counter_out0[7]),
        .I1(CO),
        .O(\tlast_counter_out[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[8]_i_1 
       (.I0(tlast_counter_out0[8]),
        .I1(CO),
        .O(\tlast_counter_out[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tlast_counter_out[9]_i_1 
       (.I0(tlast_counter_out0[9]),
        .I1(CO),
        .O(\tlast_counter_out[9]_i_1_n_0 ));
  FDCE \tlast_counter_out_reg[0] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[0]_i_1_n_0 ),
        .Q(tlast_counter_out[0]));
  FDCE \tlast_counter_out_reg[10] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[10]_i_1_n_0 ),
        .Q(tlast_counter_out[10]));
  FDCE \tlast_counter_out_reg[11] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[11]_i_1_n_0 ),
        .Q(tlast_counter_out[11]));
  FDCE \tlast_counter_out_reg[12] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[12]_i_1_n_0 ),
        .Q(tlast_counter_out[12]));
  FDCE \tlast_counter_out_reg[13] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[13]_i_1_n_0 ),
        .Q(tlast_counter_out[13]));
  FDCE \tlast_counter_out_reg[14] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[14]_i_1_n_0 ),
        .Q(tlast_counter_out[14]));
  FDCE \tlast_counter_out_reg[15] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[15]_i_1_n_0 ),
        .Q(tlast_counter_out[15]));
  FDCE \tlast_counter_out_reg[16] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[16]_i_1_n_0 ),
        .Q(tlast_counter_out[16]));
  FDCE \tlast_counter_out_reg[17] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[17]_i_1_n_0 ),
        .Q(tlast_counter_out[17]));
  FDCE \tlast_counter_out_reg[18] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[18]_i_1_n_0 ),
        .Q(tlast_counter_out[18]));
  FDCE \tlast_counter_out_reg[19] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[19]_i_1_n_0 ),
        .Q(tlast_counter_out[19]));
  FDCE \tlast_counter_out_reg[1] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[1]_i_1_n_0 ),
        .Q(tlast_counter_out[1]));
  FDCE \tlast_counter_out_reg[20] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[20]_i_1_n_0 ),
        .Q(tlast_counter_out[20]));
  FDCE \tlast_counter_out_reg[21] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[21]_i_1_n_0 ),
        .Q(tlast_counter_out[21]));
  FDCE \tlast_counter_out_reg[22] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[22]_i_1_n_0 ),
        .Q(tlast_counter_out[22]));
  FDCE \tlast_counter_out_reg[23] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[23]_i_1_n_0 ),
        .Q(tlast_counter_out[23]));
  FDCE \tlast_counter_out_reg[24] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[24]_i_1_n_0 ),
        .Q(tlast_counter_out[24]));
  FDCE \tlast_counter_out_reg[25] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[25]_i_1_n_0 ),
        .Q(tlast_counter_out[25]));
  FDCE \tlast_counter_out_reg[26] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[26]_i_1_n_0 ),
        .Q(tlast_counter_out[26]));
  FDCE \tlast_counter_out_reg[27] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[27]_i_1_n_0 ),
        .Q(tlast_counter_out[27]));
  FDCE \tlast_counter_out_reg[28] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[28]_i_1_n_0 ),
        .Q(tlast_counter_out[28]));
  FDCE \tlast_counter_out_reg[29] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[29]_i_1_n_0 ),
        .Q(tlast_counter_out[29]));
  FDCE \tlast_counter_out_reg[2] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[2]_i_1_n_0 ),
        .Q(tlast_counter_out[2]));
  FDCE \tlast_counter_out_reg[30] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[30]_i_1_n_0 ),
        .Q(tlast_counter_out[30]));
  FDCE \tlast_counter_out_reg[31] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[31]_i_2_n_0 ),
        .Q(tlast_counter_out[31]));
  FDCE \tlast_counter_out_reg[3] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[3]_i_1_n_0 ),
        .Q(tlast_counter_out[3]));
  FDCE \tlast_counter_out_reg[4] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[4]_i_1_n_0 ),
        .Q(tlast_counter_out[4]));
  FDCE \tlast_counter_out_reg[5] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[5]_i_1_n_0 ),
        .Q(tlast_counter_out[5]));
  FDCE \tlast_counter_out_reg[6] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[6]_i_1_n_0 ),
        .Q(tlast_counter_out[6]));
  FDCE \tlast_counter_out_reg[7] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[7]_i_1_n_0 ),
        .Q(tlast_counter_out[7]));
  FDCE \tlast_counter_out_reg[8] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[8]_i_1_n_0 ),
        .Q(tlast_counter_out[8]));
  FDCE \tlast_counter_out_reg[9] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\fifo_sample_count_reg[2] ),
        .D(\tlast_counter_out[9]_i_1_n_0 ),
        .Q(tlast_counter_out[9]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tlast_size_value_carry
       (.CI(1'b0),
        .CO({tlast_size_value_carry_n_0,tlast_size_value_carry_n_1,tlast_size_value_carry_n_2,tlast_size_value_carry_n_3}),
        .CYINIT(Q[0]),
        .DI(Q[4:1]),
        .O(tlast_size_value[4:1]),
        .S(S));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tlast_size_value_carry__0
       (.CI(tlast_size_value_carry_n_0),
        .CO({tlast_size_value_carry__0_n_0,tlast_size_value_carry__0_n_1,tlast_size_value_carry__0_n_2,tlast_size_value_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(Q[8:5]),
        .O(tlast_size_value[8:5]),
        .S(auto_tlast0_carry_i_3_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tlast_size_value_carry__1
       (.CI(tlast_size_value_carry__0_n_0),
        .CO({tlast_size_value_carry__1_n_0,tlast_size_value_carry__1_n_1,tlast_size_value_carry__1_n_2,tlast_size_value_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(Q[12:9]),
        .O(tlast_size_value[12:9]),
        .S(auto_tlast0_carry_i_1_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tlast_size_value_carry__2
       (.CI(tlast_size_value_carry__1_n_0),
        .CO({tlast_size_value_carry__2_n_0,tlast_size_value_carry__2_n_1,tlast_size_value_carry__2_n_2,tlast_size_value_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(Q[16:13]),
        .O(tlast_size_value[16:13]),
        .S(auto_tlast0_carry__0_i_4_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tlast_size_value_carry__3
       (.CI(tlast_size_value_carry__2_n_0),
        .CO({tlast_size_value_carry__3_n_0,tlast_size_value_carry__3_n_1,tlast_size_value_carry__3_n_2,tlast_size_value_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(Q[20:17]),
        .O(tlast_size_value[20:17]),
        .S(auto_tlast0_carry__0_i_3_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tlast_size_value_carry__4
       (.CI(tlast_size_value_carry__3_n_0),
        .CO({tlast_size_value_carry__4_n_0,tlast_size_value_carry__4_n_1,tlast_size_value_carry__4_n_2,tlast_size_value_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(Q[24:21]),
        .O(tlast_size_value[24:21]),
        .S(auto_tlast0_carry__0_i_1_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tlast_size_value_carry__5
       (.CI(tlast_size_value_carry__4_n_0),
        .CO({tlast_size_value_carry__5_n_0,tlast_size_value_carry__5_n_1,tlast_size_value_carry__5_n_2,tlast_size_value_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI(Q[28:25]),
        .O(tlast_size_value[28:25]),
        .S(auto_tlast0_carry__1_i_3));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tlast_size_value_carry__6
       (.CI(tlast_size_value_carry__5_n_0),
        .CO({NLW_tlast_size_value_carry__6_CO_UNCONNECTED[3:2],tlast_size_value_carry__6_n_2,tlast_size_value_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,Q[30:29]}),
        .O({NLW_tlast_size_value_carry__6_O_UNCONNECTED[3],tlast_size_value[31:29]}),
        .S({1'b0,auto_tlast0_carry__1_i_2}));
  design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_TLAST_OUT u_ADPCMDeco_ip_fifo_TLAST_OUT_inst
       (.AXI4_Stream_Master_TLAST(AXI4_Stream_Master_TLAST),
        .AXI4_Stream_Master_TREADY(AXI4_Stream_Master_TREADY),
        .IPCORE_CLK(IPCORE_CLK),
        .In_rsvd(In_rsvd),
        .Push(Push),
        .Q(tlast_counter_out[31:24]),
        .S({u_ADPCMDeco_ip_fifo_TLAST_OUT_inst_n_1,u_ADPCMDeco_ip_fifo_TLAST_OUT_inst_n_2,u_ADPCMDeco_ip_fifo_TLAST_OUT_inst_n_3}),
        .out_valid_reg_0(\fifo_sample_count_reg[2] ),
        .tlast_size_value(tlast_size_value[31:24]));
  design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_data_OUT u_ADPCMDeco_ip_fifo_data_OUT_inst
       (.AXI4_Stream_Master_TDATA(AXI4_Stream_Master_TDATA),
        .AXI4_Stream_Master_TREADY(AXI4_Stream_Master_TREADY),
        .IPCORE_CLK(IPCORE_CLK),
        .Push(Push),
        .auto_ready(auto_ready),
        .\fifo_sample_count_reg[2]_0 (\fifo_sample_count_reg[2] ),
        .out_valid_reg_0(out_valid_reg),
        .wr_din(wr_din));
endmodule

(* ORIG_REF_NAME = "ADPCMDeco_ip_axi4_stream_slave" *) 
module design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi4_stream_slave
   (S,
    Q,
    \Out_tmp_reg[7] ,
    \Out_tmp_reg[3] ,
    A,
    E,
    In_rsvd,
    Push,
    AXI4_Stream_Slave_TREADY,
    data_reg_axi_enable_1_1_reg,
    \delayMatch_reg_reg[1] ,
    IPCORE_CLK,
    out_valid_reg,
    auto_ready,
    Sum1_out1_carry__1,
    AXI4_Stream_Slave_TVALID,
    Product1_out1,
    Product1_out1_0,
    O,
    write_axi_enable,
    stateControl_2,
    CO,
    Product1_out1_1,
    AXI4_Stream_Slave_TDATA);
  output [3:0]S;
  output [11:0]Q;
  output [3:0]\Out_tmp_reg[7] ;
  output [3:0]\Out_tmp_reg[3] ;
  output [1:0]A;
  output [0:0]E;
  output In_rsvd;
  output Push;
  output AXI4_Stream_Slave_TREADY;
  output [0:0]data_reg_axi_enable_1_1_reg;
  output [0:0]\delayMatch_reg_reg[1] ;
  input IPCORE_CLK;
  input out_valid_reg;
  input auto_ready;
  input [11:0]Sum1_out1_carry__1;
  input AXI4_Stream_Slave_TVALID;
  input Product1_out1;
  input Product1_out1_0;
  input [1:0]O;
  input write_axi_enable;
  input stateControl_2;
  input [0:0]CO;
  input [0:0]Product1_out1_1;
  input [11:0]AXI4_Stream_Slave_TDATA;

  wire [1:0]A;
  wire [11:0]AXI4_Stream_Slave_TDATA;
  wire AXI4_Stream_Slave_TREADY;
  wire AXI4_Stream_Slave_TVALID;
  wire [0:0]CO;
  wire [0:0]E;
  wire IPCORE_CLK;
  wire In_rsvd;
  wire [1:0]O;
  wire [3:0]\Out_tmp_reg[3] ;
  wire [3:0]\Out_tmp_reg[7] ;
  wire Product1_out1;
  wire Product1_out1_0;
  wire [0:0]Product1_out1_1;
  wire Push;
  wire [11:0]Q;
  wire [3:0]S;
  wire [11:0]Sum1_out1_carry__1;
  wire auto_ready;
  wire auto_ready_dut_enb;
  wire [0:0]data_reg_axi_enable_1_1_reg;
  wire [0:0]\delayMatch_reg_reg[1] ;
  wire out_valid_reg;
  wire stateControl_2;
  wire write_axi_enable;

  FDCE fifo_rd_ack_reg
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg),
        .D(auto_ready),
        .Q(auto_ready_dut_enb));
  design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_data u_ADPCMDeco_ip_fifo_data_inst
       (.A(A),
        .AXI4_Stream_Slave_TDATA(AXI4_Stream_Slave_TDATA),
        .AXI4_Stream_Slave_TREADY(AXI4_Stream_Slave_TREADY),
        .AXI4_Stream_Slave_TVALID(AXI4_Stream_Slave_TVALID),
        .CO(CO),
        .E(E),
        .IPCORE_CLK(IPCORE_CLK),
        .In_rsvd(In_rsvd),
        .O(O),
        .\Out_tmp_reg[3]_0 (\Out_tmp_reg[3] ),
        .\Out_tmp_reg[7]_0 (\Out_tmp_reg[7] ),
        .Product1_out1(Product1_out1),
        .Product1_out1_0(Product1_out1_0),
        .Product1_out1_1(Product1_out1_1),
        .Push(Push),
        .Q(Q),
        .S(S),
        .Sum1_out1_carry__1(Sum1_out1_carry__1),
        .auto_ready_dut_enb(auto_ready_dut_enb),
        .data_reg_axi_enable_1_1_reg(data_reg_axi_enable_1_1_reg),
        .\delayMatch_reg_reg[1] (\delayMatch_reg_reg[1] ),
        .out_valid_reg_0(out_valid_reg),
        .stateControl_2(stateControl_2),
        .write_axi_enable(write_axi_enable));
endmodule

(* ORIG_REF_NAME = "ADPCMDeco_ip_axi_lite" *) 
module design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi_lite
   (FSM_sequential_axi_lite_rstate_reg,
    write_axi_enable,
    AXI4_Lite_ARREADY,
    AXI4_Lite_AWREADY,
    \data_reg_packet_size_axi4_stream_master_1_1_reg[31] ,
    Q,
    \data_reg_packet_size_axi4_stream_master_1_1_reg[28] ,
    \data_reg_packet_size_axi4_stream_master_1_1_reg[24] ,
    \data_reg_packet_size_axi4_stream_master_1_1_reg[20] ,
    \data_reg_packet_size_axi4_stream_master_1_1_reg[16] ,
    \data_reg_packet_size_axi4_stream_master_1_1_reg[12] ,
    \data_reg_packet_size_axi4_stream_master_1_1_reg[8] ,
    S,
    \FSM_onehot_axi_lite_wstate_reg[2] ,
    AXI4_Lite_RDATA,
    reset_in,
    AXI4_Lite_ACLK,
    data_reg_axi_enable_1_1_reg,
    AXI4_Lite_AWVALID,
    AXI4_Lite_AWADDR,
    AXI4_Lite_WDATA,
    D,
    AXI4_Lite_ARADDR,
    AXI4_Lite_WVALID,
    AXI4_Lite_BREADY,
    AXI4_Lite_WSTRB,
    AXI4_Lite_ARVALID,
    AXI4_Lite_RREADY,
    AXI4_Lite_ARESETN,
    IPCORE_RESETN);
  output FSM_sequential_axi_lite_rstate_reg;
  output write_axi_enable;
  output AXI4_Lite_ARREADY;
  output AXI4_Lite_AWREADY;
  output [2:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[31] ;
  output [30:0]Q;
  output [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[28] ;
  output [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[24] ;
  output [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[20] ;
  output [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[16] ;
  output [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[12] ;
  output [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[8] ;
  output [3:0]S;
  output [1:0]\FSM_onehot_axi_lite_wstate_reg[2] ;
  output [31:0]AXI4_Lite_RDATA;
  output reset_in;
  input AXI4_Lite_ACLK;
  input data_reg_axi_enable_1_1_reg;
  input AXI4_Lite_AWVALID;
  input [13:0]AXI4_Lite_AWADDR;
  input [31:0]AXI4_Lite_WDATA;
  input [31:0]D;
  input [6:0]AXI4_Lite_ARADDR;
  input AXI4_Lite_WVALID;
  input AXI4_Lite_BREADY;
  input [3:0]AXI4_Lite_WSTRB;
  input AXI4_Lite_ARVALID;
  input AXI4_Lite_RREADY;
  input AXI4_Lite_ARESETN;
  input IPCORE_RESETN;

  wire AXI4_Lite_ACLK;
  wire [6:0]AXI4_Lite_ARADDR;
  wire AXI4_Lite_ARESETN;
  wire AXI4_Lite_ARREADY;
  wire AXI4_Lite_ARVALID;
  wire [13:0]AXI4_Lite_AWADDR;
  wire AXI4_Lite_AWREADY;
  wire AXI4_Lite_AWVALID;
  wire AXI4_Lite_BREADY;
  wire [31:0]AXI4_Lite_RDATA;
  wire AXI4_Lite_RREADY;
  wire [31:0]AXI4_Lite_WDATA;
  wire [3:0]AXI4_Lite_WSTRB;
  wire AXI4_Lite_WVALID;
  wire [31:0]D;
  wire [1:0]\FSM_onehot_axi_lite_wstate_reg[2] ;
  wire FSM_sequential_axi_lite_rstate_reg;
  wire IPCORE_RESETN;
  wire [30:0]Q;
  wire [3:0]S;
  wire data_reg_axi_enable_1_1_reg;
  wire [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[12] ;
  wire [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[16] ;
  wire [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[20] ;
  wire [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[24] ;
  wire [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[28] ;
  wire [2:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[31] ;
  wire [3:0]\data_reg_packet_size_axi4_stream_master_1_1_reg[8] ;
  wire [31:0]mux_out0_level1;
  wire reg_enb_packet_size_axi4_stream_master_1_1;
  wire reset_in;
  wire [0:0]top_data_write;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_10;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_11;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_12;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_13;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_14;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_15;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_16;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_17;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_18;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_19;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_20;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_21;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_22;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_23;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_24;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_25;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_26;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_27;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_28;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_29;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_3;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_30;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_31;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_32;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_33;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_34;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_4;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_5;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_6;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_7;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_8;
  wire u_ADPCMDeco_ip_axi_lite_module_inst_n_9;
  wire write_axi_enable;

  design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_addr_decoder u_ADPCMDeco_ip_addr_decoder_inst
       (.AXI4_Lite_ACLK(AXI4_Lite_ACLK),
        .AXI4_Lite_ARADDR(AXI4_Lite_ARADDR),
        .D(D),
        .E(reg_enb_packet_size_axi4_stream_master_1_1),
        .Q(Q),
        .S(S),
        .data_reg_axi_enable_1_1_reg_0(data_reg_axi_enable_1_1_reg),
        .data_reg_axi_enable_1_1_reg_1(u_ADPCMDeco_ip_axi_lite_module_inst_n_3),
        .\data_reg_packet_size_axi4_stream_master_1_1_reg[12]_0 (\data_reg_packet_size_axi4_stream_master_1_1_reg[12] ),
        .\data_reg_packet_size_axi4_stream_master_1_1_reg[16]_0 (\data_reg_packet_size_axi4_stream_master_1_1_reg[16] ),
        .\data_reg_packet_size_axi4_stream_master_1_1_reg[20]_0 (\data_reg_packet_size_axi4_stream_master_1_1_reg[20] ),
        .\data_reg_packet_size_axi4_stream_master_1_1_reg[24]_0 (\data_reg_packet_size_axi4_stream_master_1_1_reg[24] ),
        .\data_reg_packet_size_axi4_stream_master_1_1_reg[28]_0 (\data_reg_packet_size_axi4_stream_master_1_1_reg[28] ),
        .\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_0 (\data_reg_packet_size_axi4_stream_master_1_1_reg[31] ),
        .\data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1 ({u_ADPCMDeco_ip_axi_lite_module_inst_n_4,u_ADPCMDeco_ip_axi_lite_module_inst_n_5,u_ADPCMDeco_ip_axi_lite_module_inst_n_6,u_ADPCMDeco_ip_axi_lite_module_inst_n_7,u_ADPCMDeco_ip_axi_lite_module_inst_n_8,u_ADPCMDeco_ip_axi_lite_module_inst_n_9,u_ADPCMDeco_ip_axi_lite_module_inst_n_10,u_ADPCMDeco_ip_axi_lite_module_inst_n_11,u_ADPCMDeco_ip_axi_lite_module_inst_n_12,u_ADPCMDeco_ip_axi_lite_module_inst_n_13,u_ADPCMDeco_ip_axi_lite_module_inst_n_14,u_ADPCMDeco_ip_axi_lite_module_inst_n_15,u_ADPCMDeco_ip_axi_lite_module_inst_n_16,u_ADPCMDeco_ip_axi_lite_module_inst_n_17,u_ADPCMDeco_ip_axi_lite_module_inst_n_18,u_ADPCMDeco_ip_axi_lite_module_inst_n_19,u_ADPCMDeco_ip_axi_lite_module_inst_n_20,u_ADPCMDeco_ip_axi_lite_module_inst_n_21,u_ADPCMDeco_ip_axi_lite_module_inst_n_22,u_ADPCMDeco_ip_axi_lite_module_inst_n_23,u_ADPCMDeco_ip_axi_lite_module_inst_n_24,u_ADPCMDeco_ip_axi_lite_module_inst_n_25,u_ADPCMDeco_ip_axi_lite_module_inst_n_26,u_ADPCMDeco_ip_axi_lite_module_inst_n_27,u_ADPCMDeco_ip_axi_lite_module_inst_n_28,u_ADPCMDeco_ip_axi_lite_module_inst_n_29,u_ADPCMDeco_ip_axi_lite_module_inst_n_30,u_ADPCMDeco_ip_axi_lite_module_inst_n_31,u_ADPCMDeco_ip_axi_lite_module_inst_n_32,u_ADPCMDeco_ip_axi_lite_module_inst_n_33,u_ADPCMDeco_ip_axi_lite_module_inst_n_34,top_data_write}),
        .\data_reg_packet_size_axi4_stream_master_1_1_reg[8]_0 (\data_reg_packet_size_axi4_stream_master_1_1_reg[8] ),
        .\read_reg_Out2_reg[31]_0 (mux_out0_level1),
        .write_axi_enable(write_axi_enable));
  design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi_lite_module u_ADPCMDeco_ip_axi_lite_module_inst
       (.AXI4_Lite_ACLK(AXI4_Lite_ACLK),
        .AXI4_Lite_ARESETN(AXI4_Lite_ARESETN),
        .AXI4_Lite_ARREADY(AXI4_Lite_ARREADY),
        .AXI4_Lite_ARVALID(AXI4_Lite_ARVALID),
        .AXI4_Lite_AWADDR(AXI4_Lite_AWADDR),
        .AXI4_Lite_AWREADY(AXI4_Lite_AWREADY),
        .AXI4_Lite_AWVALID(AXI4_Lite_AWVALID),
        .AXI4_Lite_BREADY(AXI4_Lite_BREADY),
        .AXI4_Lite_RDATA(AXI4_Lite_RDATA),
        .AXI4_Lite_RREADY(AXI4_Lite_RREADY),
        .AXI4_Lite_WDATA(AXI4_Lite_WDATA),
        .AXI4_Lite_WSTRB(AXI4_Lite_WSTRB),
        .AXI4_Lite_WVALID(AXI4_Lite_WVALID),
        .D(mux_out0_level1),
        .E(reg_enb_packet_size_axi4_stream_master_1_1),
        .\FSM_onehot_axi_lite_wstate_reg[2]_0 (\FSM_onehot_axi_lite_wstate_reg[2] ),
        .FSM_sequential_axi_lite_rstate_reg_0(FSM_sequential_axi_lite_rstate_reg),
        .IPCORE_RESETN(IPCORE_RESETN),
        .Q({u_ADPCMDeco_ip_axi_lite_module_inst_n_4,u_ADPCMDeco_ip_axi_lite_module_inst_n_5,u_ADPCMDeco_ip_axi_lite_module_inst_n_6,u_ADPCMDeco_ip_axi_lite_module_inst_n_7,u_ADPCMDeco_ip_axi_lite_module_inst_n_8,u_ADPCMDeco_ip_axi_lite_module_inst_n_9,u_ADPCMDeco_ip_axi_lite_module_inst_n_10,u_ADPCMDeco_ip_axi_lite_module_inst_n_11,u_ADPCMDeco_ip_axi_lite_module_inst_n_12,u_ADPCMDeco_ip_axi_lite_module_inst_n_13,u_ADPCMDeco_ip_axi_lite_module_inst_n_14,u_ADPCMDeco_ip_axi_lite_module_inst_n_15,u_ADPCMDeco_ip_axi_lite_module_inst_n_16,u_ADPCMDeco_ip_axi_lite_module_inst_n_17,u_ADPCMDeco_ip_axi_lite_module_inst_n_18,u_ADPCMDeco_ip_axi_lite_module_inst_n_19,u_ADPCMDeco_ip_axi_lite_module_inst_n_20,u_ADPCMDeco_ip_axi_lite_module_inst_n_21,u_ADPCMDeco_ip_axi_lite_module_inst_n_22,u_ADPCMDeco_ip_axi_lite_module_inst_n_23,u_ADPCMDeco_ip_axi_lite_module_inst_n_24,u_ADPCMDeco_ip_axi_lite_module_inst_n_25,u_ADPCMDeco_ip_axi_lite_module_inst_n_26,u_ADPCMDeco_ip_axi_lite_module_inst_n_27,u_ADPCMDeco_ip_axi_lite_module_inst_n_28,u_ADPCMDeco_ip_axi_lite_module_inst_n_29,u_ADPCMDeco_ip_axi_lite_module_inst_n_30,u_ADPCMDeco_ip_axi_lite_module_inst_n_31,u_ADPCMDeco_ip_axi_lite_module_inst_n_32,u_ADPCMDeco_ip_axi_lite_module_inst_n_33,u_ADPCMDeco_ip_axi_lite_module_inst_n_34,top_data_write}),
        .reset_in(reset_in),
        .\wdata_reg[0]_0 (u_ADPCMDeco_ip_axi_lite_module_inst_n_3),
        .write_axi_enable(write_axi_enable));
endmodule

(* ORIG_REF_NAME = "ADPCMDeco_ip_axi_lite_module" *) 
module design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi_lite_module
   (FSM_sequential_axi_lite_rstate_reg_0,
    AXI4_Lite_ARREADY,
    AXI4_Lite_AWREADY,
    \wdata_reg[0]_0 ,
    Q,
    \FSM_onehot_axi_lite_wstate_reg[2]_0 ,
    AXI4_Lite_RDATA,
    E,
    reset_in,
    AXI4_Lite_ACLK,
    AXI4_Lite_AWVALID,
    write_axi_enable,
    AXI4_Lite_AWADDR,
    AXI4_Lite_WDATA,
    D,
    AXI4_Lite_WVALID,
    AXI4_Lite_BREADY,
    AXI4_Lite_WSTRB,
    AXI4_Lite_ARVALID,
    AXI4_Lite_RREADY,
    AXI4_Lite_ARESETN,
    IPCORE_RESETN);
  output FSM_sequential_axi_lite_rstate_reg_0;
  output AXI4_Lite_ARREADY;
  output AXI4_Lite_AWREADY;
  output \wdata_reg[0]_0 ;
  output [31:0]Q;
  output [1:0]\FSM_onehot_axi_lite_wstate_reg[2]_0 ;
  output [31:0]AXI4_Lite_RDATA;
  output [0:0]E;
  output reset_in;
  input AXI4_Lite_ACLK;
  input AXI4_Lite_AWVALID;
  input write_axi_enable;
  input [13:0]AXI4_Lite_AWADDR;
  input [31:0]AXI4_Lite_WDATA;
  input [31:0]D;
  input AXI4_Lite_WVALID;
  input AXI4_Lite_BREADY;
  input [3:0]AXI4_Lite_WSTRB;
  input AXI4_Lite_ARVALID;
  input AXI4_Lite_RREADY;
  input AXI4_Lite_ARESETN;
  input IPCORE_RESETN;

  wire AXI4_Lite_ACLK;
  wire AXI4_Lite_ARESETN;
  wire AXI4_Lite_ARREADY;
  wire AXI4_Lite_ARVALID;
  wire [13:0]AXI4_Lite_AWADDR;
  wire AXI4_Lite_AWREADY;
  wire AXI4_Lite_AWVALID;
  wire AXI4_Lite_BREADY;
  wire [31:0]AXI4_Lite_RDATA;
  wire AXI4_Lite_RREADY;
  wire [31:0]AXI4_Lite_WDATA;
  wire [3:0]AXI4_Lite_WSTRB;
  wire AXI4_Lite_WVALID;
  wire [31:0]D;
  wire [0:0]E;
  wire [1:0]\FSM_onehot_axi_lite_wstate_reg[2]_0 ;
  wire \FSM_onehot_axi_lite_wstate_reg_n_0_[0] ;
  wire FSM_sequential_axi_lite_rstate_reg_0;
  wire IPCORE_RESETN;
  wire [31:0]Q;
  wire aw_transfer;
  wire axi_lite_rstate_next;
  wire [2:0]axi_lite_wstate_next;
  wire data_reg_axi_enable_1_1_i_2_n_0;
  wire reset;
  wire reset_in;
  wire [13:0]sel0;
  wire soft_reset;
  wire soft_reset_i_2_n_0;
  wire soft_reset_i_3_n_0;
  wire strobe_sw;
  wire top_rd_enb;
  wire top_wr_enb;
  wire w_transfer;
  wire w_transfer_and_wstrb__0;
  wire \wdata_reg[0]_0 ;
  wire write_axi_enable;

  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT3 #(
    .INIT(8'h04)) 
    AXI4_Lite_ARREADY_INST_0
       (.I0(AXI4_Lite_AWVALID),
        .I1(\FSM_onehot_axi_lite_wstate_reg_n_0_[0] ),
        .I2(FSM_sequential_axi_lite_rstate_reg_0),
        .O(AXI4_Lite_ARREADY));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT2 #(
    .INIT(4'h2)) 
    AXI4_Lite_AWREADY_INST_0
       (.I0(\FSM_onehot_axi_lite_wstate_reg_n_0_[0] ),
        .I1(FSM_sequential_axi_lite_rstate_reg_0),
        .O(AXI4_Lite_AWREADY));
  LUT4 #(
    .INIT(16'h0020)) 
    \AXI4_Lite_RDATA_tmp[31]_i_1 
       (.I0(AXI4_Lite_ARVALID),
        .I1(FSM_sequential_axi_lite_rstate_reg_0),
        .I2(\FSM_onehot_axi_lite_wstate_reg_n_0_[0] ),
        .I3(AXI4_Lite_AWVALID),
        .O(top_rd_enb));
  FDCE \AXI4_Lite_RDATA_tmp_reg[0] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[0]),
        .Q(AXI4_Lite_RDATA[0]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[10] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[10]),
        .Q(AXI4_Lite_RDATA[10]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[11] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[11]),
        .Q(AXI4_Lite_RDATA[11]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[12] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[12]),
        .Q(AXI4_Lite_RDATA[12]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[13] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[13]),
        .Q(AXI4_Lite_RDATA[13]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[14] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[14]),
        .Q(AXI4_Lite_RDATA[14]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[15] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[15]),
        .Q(AXI4_Lite_RDATA[15]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[16] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[16]),
        .Q(AXI4_Lite_RDATA[16]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[17] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[17]),
        .Q(AXI4_Lite_RDATA[17]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[18] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[18]),
        .Q(AXI4_Lite_RDATA[18]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[19] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[19]),
        .Q(AXI4_Lite_RDATA[19]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[1] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[1]),
        .Q(AXI4_Lite_RDATA[1]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[20] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[20]),
        .Q(AXI4_Lite_RDATA[20]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[21] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[21]),
        .Q(AXI4_Lite_RDATA[21]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[22] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[22]),
        .Q(AXI4_Lite_RDATA[22]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[23] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[23]),
        .Q(AXI4_Lite_RDATA[23]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[24] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[24]),
        .Q(AXI4_Lite_RDATA[24]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[25] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[25]),
        .Q(AXI4_Lite_RDATA[25]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[26] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[26]),
        .Q(AXI4_Lite_RDATA[26]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[27] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[27]),
        .Q(AXI4_Lite_RDATA[27]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[28] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[28]),
        .Q(AXI4_Lite_RDATA[28]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[29] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[29]),
        .Q(AXI4_Lite_RDATA[29]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[2] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[2]),
        .Q(AXI4_Lite_RDATA[2]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[30] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[30]),
        .Q(AXI4_Lite_RDATA[30]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[31] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[31]),
        .Q(AXI4_Lite_RDATA[31]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[3] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[3]),
        .Q(AXI4_Lite_RDATA[3]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[4] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[4]),
        .Q(AXI4_Lite_RDATA[4]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[5] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[5]),
        .Q(AXI4_Lite_RDATA[5]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[6] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[6]),
        .Q(AXI4_Lite_RDATA[6]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[7] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[7]),
        .Q(AXI4_Lite_RDATA[7]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[8] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[8]),
        .Q(AXI4_Lite_RDATA[8]));
  FDCE \AXI4_Lite_RDATA_tmp_reg[9] 
       (.C(AXI4_Lite_ACLK),
        .CE(top_rd_enb),
        .CLR(reset),
        .D(D[9]),
        .Q(AXI4_Lite_RDATA[9]));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT5 #(
    .INIT(32'hFFD0D0D0)) 
    \FSM_onehot_axi_lite_wstate[0]_i_1 
       (.I0(AXI4_Lite_AWVALID),
        .I1(FSM_sequential_axi_lite_rstate_reg_0),
        .I2(\FSM_onehot_axi_lite_wstate_reg_n_0_[0] ),
        .I3(AXI4_Lite_BREADY),
        .I4(\FSM_onehot_axi_lite_wstate_reg[2]_0 [1]),
        .O(axi_lite_wstate_next[0]));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT5 #(
    .INIT(32'h20FF2020)) 
    \FSM_onehot_axi_lite_wstate[1]_i_1 
       (.I0(AXI4_Lite_AWVALID),
        .I1(FSM_sequential_axi_lite_rstate_reg_0),
        .I2(\FSM_onehot_axi_lite_wstate_reg_n_0_[0] ),
        .I3(AXI4_Lite_WVALID),
        .I4(\FSM_onehot_axi_lite_wstate_reg[2]_0 [0]),
        .O(axi_lite_wstate_next[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \FSM_onehot_axi_lite_wstate[1]_i_2 
       (.I0(AXI4_Lite_ARESETN),
        .O(reset));
  LUT4 #(
    .INIT(16'h8F88)) 
    \FSM_onehot_axi_lite_wstate[2]_i_1 
       (.I0(AXI4_Lite_WVALID),
        .I1(\FSM_onehot_axi_lite_wstate_reg[2]_0 [0]),
        .I2(AXI4_Lite_BREADY),
        .I3(\FSM_onehot_axi_lite_wstate_reg[2]_0 [1]),
        .O(axi_lite_wstate_next[2]));
  (* FSM_ENCODED_STATES = "iSTATE:010,iSTATE0:100,iSTATE1:001" *) 
  FDPE #(
    .INIT(1'b1)) 
    \FSM_onehot_axi_lite_wstate_reg[0] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .D(axi_lite_wstate_next[0]),
        .PRE(reset),
        .Q(\FSM_onehot_axi_lite_wstate_reg_n_0_[0] ));
  (* FSM_ENCODED_STATES = "iSTATE:010,iSTATE0:100,iSTATE1:001" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_axi_lite_wstate_reg[1] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(reset),
        .D(axi_lite_wstate_next[1]),
        .Q(\FSM_onehot_axi_lite_wstate_reg[2]_0 [0]));
  (* FSM_ENCODED_STATES = "iSTATE:010,iSTATE0:100,iSTATE1:001" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_axi_lite_wstate_reg[2] 
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(reset),
        .D(axi_lite_wstate_next[2]),
        .Q(\FSM_onehot_axi_lite_wstate_reg[2]_0 [1]));
  LUT5 #(
    .INIT(32'h47444444)) 
    FSM_sequential_axi_lite_rstate_i_1
       (.I0(AXI4_Lite_RREADY),
        .I1(FSM_sequential_axi_lite_rstate_reg_0),
        .I2(AXI4_Lite_AWVALID),
        .I3(\FSM_onehot_axi_lite_wstate_reg_n_0_[0] ),
        .I4(AXI4_Lite_ARVALID),
        .O(axi_lite_rstate_next));
  (* FSM_ENCODED_STATES = "iSTATE:0,iSTATE0:1" *) 
  FDCE FSM_sequential_axi_lite_rstate_reg
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(reset),
        .D(axi_lite_rstate_next),
        .Q(FSM_sequential_axi_lite_rstate_reg_0));
  LUT6 #(
    .INIT(64'hBFFFFFFF80000000)) 
    data_reg_axi_enable_1_1_i_1
       (.I0(Q[0]),
        .I1(soft_reset_i_2_n_0),
        .I2(data_reg_axi_enable_1_1_i_2_n_0),
        .I3(sel0[0]),
        .I4(soft_reset_i_3_n_0),
        .I5(write_axi_enable),
        .O(\wdata_reg[0]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT2 #(
    .INIT(4'h1)) 
    data_reg_axi_enable_1_1_i_2
       (.I0(sel0[1]),
        .I1(sel0[2]),
        .O(data_reg_axi_enable_1_1_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT5 #(
    .INIT(32'h00200000)) 
    \data_reg_packet_size_axi4_stream_master_1_1[31]_i_1 
       (.I0(soft_reset_i_2_n_0),
        .I1(sel0[2]),
        .I2(sel0[1]),
        .I3(sel0[0]),
        .I4(soft_reset_i_3_n_0),
        .O(E));
  LUT3 #(
    .INIT(8'hDF)) 
    reset_pipe_i_1
       (.I0(AXI4_Lite_ARESETN),
        .I1(soft_reset),
        .I2(IPCORE_RESETN),
        .O(reset_in));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    soft_reset_i_1
       (.I0(soft_reset_i_2_n_0),
        .I1(sel0[0]),
        .I2(Q[0]),
        .I3(sel0[2]),
        .I4(sel0[1]),
        .I5(soft_reset_i_3_n_0),
        .O(strobe_sw));
  LUT6 #(
    .INIT(64'h0000000100000000)) 
    soft_reset_i_2
       (.I0(sel0[11]),
        .I1(sel0[12]),
        .I2(sel0[9]),
        .I3(sel0[10]),
        .I4(sel0[13]),
        .I5(top_wr_enb),
        .O(soft_reset_i_2_n_0));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    soft_reset_i_3
       (.I0(sel0[5]),
        .I1(sel0[6]),
        .I2(sel0[3]),
        .I3(sel0[4]),
        .I4(sel0[8]),
        .I5(sel0[7]),
        .O(soft_reset_i_3_n_0));
  FDCE soft_reset_reg
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(reset),
        .D(strobe_sw),
        .Q(soft_reset));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    w_transfer_and_wstrb
       (.I0(AXI4_Lite_WSTRB[3]),
        .I1(AXI4_Lite_WSTRB[1]),
        .I2(AXI4_Lite_WSTRB[2]),
        .I3(AXI4_Lite_WVALID),
        .I4(\FSM_onehot_axi_lite_wstate_reg[2]_0 [0]),
        .I5(AXI4_Lite_WSTRB[0]),
        .O(w_transfer_and_wstrb__0));
  LUT3 #(
    .INIT(8'h40)) 
    \waddr[15]_i_1 
       (.I0(FSM_sequential_axi_lite_rstate_reg_0),
        .I1(\FSM_onehot_axi_lite_wstate_reg_n_0_[0] ),
        .I2(AXI4_Lite_AWVALID),
        .O(aw_transfer));
  FDCE \waddr_reg[10] 
       (.C(AXI4_Lite_ACLK),
        .CE(aw_transfer),
        .CLR(reset),
        .D(AXI4_Lite_AWADDR[8]),
        .Q(sel0[8]));
  FDCE \waddr_reg[11] 
       (.C(AXI4_Lite_ACLK),
        .CE(aw_transfer),
        .CLR(reset),
        .D(AXI4_Lite_AWADDR[9]),
        .Q(sel0[9]));
  FDCE \waddr_reg[12] 
       (.C(AXI4_Lite_ACLK),
        .CE(aw_transfer),
        .CLR(reset),
        .D(AXI4_Lite_AWADDR[10]),
        .Q(sel0[10]));
  FDCE \waddr_reg[13] 
       (.C(AXI4_Lite_ACLK),
        .CE(aw_transfer),
        .CLR(reset),
        .D(AXI4_Lite_AWADDR[11]),
        .Q(sel0[11]));
  FDCE \waddr_reg[14] 
       (.C(AXI4_Lite_ACLK),
        .CE(aw_transfer),
        .CLR(reset),
        .D(AXI4_Lite_AWADDR[12]),
        .Q(sel0[12]));
  FDCE \waddr_reg[15] 
       (.C(AXI4_Lite_ACLK),
        .CE(aw_transfer),
        .CLR(reset),
        .D(AXI4_Lite_AWADDR[13]),
        .Q(sel0[13]));
  FDCE \waddr_reg[2] 
       (.C(AXI4_Lite_ACLK),
        .CE(aw_transfer),
        .CLR(reset),
        .D(AXI4_Lite_AWADDR[0]),
        .Q(sel0[0]));
  FDCE \waddr_reg[3] 
       (.C(AXI4_Lite_ACLK),
        .CE(aw_transfer),
        .CLR(reset),
        .D(AXI4_Lite_AWADDR[1]),
        .Q(sel0[1]));
  FDCE \waddr_reg[4] 
       (.C(AXI4_Lite_ACLK),
        .CE(aw_transfer),
        .CLR(reset),
        .D(AXI4_Lite_AWADDR[2]),
        .Q(sel0[2]));
  FDCE \waddr_reg[5] 
       (.C(AXI4_Lite_ACLK),
        .CE(aw_transfer),
        .CLR(reset),
        .D(AXI4_Lite_AWADDR[3]),
        .Q(sel0[3]));
  FDCE \waddr_reg[6] 
       (.C(AXI4_Lite_ACLK),
        .CE(aw_transfer),
        .CLR(reset),
        .D(AXI4_Lite_AWADDR[4]),
        .Q(sel0[4]));
  FDCE \waddr_reg[7] 
       (.C(AXI4_Lite_ACLK),
        .CE(aw_transfer),
        .CLR(reset),
        .D(AXI4_Lite_AWADDR[5]),
        .Q(sel0[5]));
  FDCE \waddr_reg[8] 
       (.C(AXI4_Lite_ACLK),
        .CE(aw_transfer),
        .CLR(reset),
        .D(AXI4_Lite_AWADDR[6]),
        .Q(sel0[6]));
  FDCE \waddr_reg[9] 
       (.C(AXI4_Lite_ACLK),
        .CE(aw_transfer),
        .CLR(reset),
        .D(AXI4_Lite_AWADDR[7]),
        .Q(sel0[7]));
  LUT2 #(
    .INIT(4'h8)) 
    \wdata[31]_i_1 
       (.I0(\FSM_onehot_axi_lite_wstate_reg[2]_0 [0]),
        .I1(AXI4_Lite_WVALID),
        .O(w_transfer));
  FDCE \wdata_reg[0] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[0]),
        .Q(Q[0]));
  FDCE \wdata_reg[10] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[10]),
        .Q(Q[10]));
  FDCE \wdata_reg[11] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[11]),
        .Q(Q[11]));
  FDCE \wdata_reg[12] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[12]),
        .Q(Q[12]));
  FDCE \wdata_reg[13] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[13]),
        .Q(Q[13]));
  FDCE \wdata_reg[14] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[14]),
        .Q(Q[14]));
  FDCE \wdata_reg[15] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[15]),
        .Q(Q[15]));
  FDCE \wdata_reg[16] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[16]),
        .Q(Q[16]));
  FDCE \wdata_reg[17] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[17]),
        .Q(Q[17]));
  FDCE \wdata_reg[18] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[18]),
        .Q(Q[18]));
  FDCE \wdata_reg[19] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[19]),
        .Q(Q[19]));
  FDCE \wdata_reg[1] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[1]),
        .Q(Q[1]));
  FDCE \wdata_reg[20] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[20]),
        .Q(Q[20]));
  FDCE \wdata_reg[21] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[21]),
        .Q(Q[21]));
  FDCE \wdata_reg[22] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[22]),
        .Q(Q[22]));
  FDCE \wdata_reg[23] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[23]),
        .Q(Q[23]));
  FDCE \wdata_reg[24] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[24]),
        .Q(Q[24]));
  FDCE \wdata_reg[25] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[25]),
        .Q(Q[25]));
  FDCE \wdata_reg[26] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[26]),
        .Q(Q[26]));
  FDCE \wdata_reg[27] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[27]),
        .Q(Q[27]));
  FDCE \wdata_reg[28] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[28]),
        .Q(Q[28]));
  FDCE \wdata_reg[29] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[29]),
        .Q(Q[29]));
  FDCE \wdata_reg[2] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[2]),
        .Q(Q[2]));
  FDCE \wdata_reg[30] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[30]),
        .Q(Q[30]));
  FDCE \wdata_reg[31] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[31]),
        .Q(Q[31]));
  FDCE \wdata_reg[3] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[3]),
        .Q(Q[3]));
  FDCE \wdata_reg[4] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[4]),
        .Q(Q[4]));
  FDCE \wdata_reg[5] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[5]),
        .Q(Q[5]));
  FDCE \wdata_reg[6] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[6]),
        .Q(Q[6]));
  FDCE \wdata_reg[7] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[7]),
        .Q(Q[7]));
  FDCE \wdata_reg[8] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[8]),
        .Q(Q[8]));
  FDCE \wdata_reg[9] 
       (.C(AXI4_Lite_ACLK),
        .CE(w_transfer),
        .CLR(reset),
        .D(AXI4_Lite_WDATA[9]),
        .Q(Q[9]));
  FDCE wr_enb_1_reg
       (.C(AXI4_Lite_ACLK),
        .CE(1'b1),
        .CLR(reset),
        .D(w_transfer_and_wstrb__0),
        .Q(top_wr_enb));
endmodule

(* ORIG_REF_NAME = "ADPCMDeco_ip_dut" *) 
module design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_dut
   (Q,
    stateControl_2,
    wr_din,
    \in_rsvd_1_reg[31] ,
    O,
    \Out_tmp_reg[0] ,
    \Out_tmp_reg[7] ,
    \read_reg_Out2[31]_i_4 ,
    E,
    IPCORE_CLK,
    \Product_out1_1_reg[0]__1 ,
    A,
    \delayMatch_reg_reg[1] ,
    D,
    Product1_out1_i_20,
    Product1_out1_i_21,
    S,
    \Delay_out1_reg[0] );
  output [11:0]Q;
  output stateControl_2;
  output [31:0]wr_din;
  output [0:0]\in_rsvd_1_reg[31] ;
  output [1:0]O;
  output \Out_tmp_reg[0] ;
  output \Out_tmp_reg[7] ;
  output [31:0]\read_reg_Out2[31]_i_4 ;
  input [0:0]E;
  input IPCORE_CLK;
  input \Product_out1_1_reg[0]__1 ;
  input [1:0]A;
  input \delayMatch_reg_reg[1] ;
  input [11:0]D;
  input [3:0]Product1_out1_i_20;
  input [3:0]Product1_out1_i_21;
  input [3:0]S;
  input [0:0]\Delay_out1_reg[0] ;

  wire [1:0]A;
  wire [11:0]D;
  wire [0:0]\Delay_out1_reg[0] ;
  wire [0:0]E;
  wire IPCORE_CLK;
  wire [1:0]O;
  wire \Out_tmp_reg[0] ;
  wire \Out_tmp_reg[7] ;
  wire [3:0]Product1_out1_i_20;
  wire [3:0]Product1_out1_i_21;
  wire \Product_out1_1_reg[0]__1 ;
  wire [11:0]Q;
  wire [3:0]S;
  wire \delayMatch_reg_reg[1] ;
  wire [0:0]\in_rsvd_1_reg[31] ;
  wire [31:0]\read_reg_Out2[31]_i_4 ;
  wire stateControl_2;
  wire [31:0]wr_din;

  design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_src_ADPCM_Decoder u_ADPCMDeco_ip_src_ADPCM_Decoder
       (.A(A),
        .D(D),
        .\Delay_out1_reg[0]_0 (\Delay_out1_reg[0] ),
        .E(E),
        .IPCORE_CLK(IPCORE_CLK),
        .O(O),
        .\Out_tmp_reg[0] (\Out_tmp_reg[0] ),
        .\Out_tmp_reg[7] (\Out_tmp_reg[7] ),
        .P(wr_din[31]),
        .Product1_out1_i_20(Product1_out1_i_20),
        .Product1_out1_i_21(Product1_out1_i_21),
        .\Product_out1_1_reg[0]__1 (\Product_out1_1_reg[0]__1 ),
        .Q(Q),
        .S(S),
        .\delayMatch_reg_reg[1]_0 (\delayMatch_reg_reg[1] ),
        .\in_rsvd_1_reg[31] (\in_rsvd_1_reg[31] ),
        .\read_reg_Out2[31]_i_4 (\read_reg_Out2[31]_i_4 ),
        .stateControl_2(stateControl_2),
        .wr_din(wr_din[30:0]));
endmodule

(* ORIG_REF_NAME = "ADPCMDeco_ip_fifo_TLAST_OUT" *) 
module design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_TLAST_OUT
   (AXI4_Stream_Master_TLAST,
    S,
    IPCORE_CLK,
    out_valid_reg_0,
    AXI4_Stream_Master_TREADY,
    Push,
    Q,
    tlast_size_value,
    In_rsvd);
  output AXI4_Stream_Master_TLAST;
  output [2:0]S;
  input IPCORE_CLK;
  input out_valid_reg_0;
  input AXI4_Stream_Master_TREADY;
  input Push;
  input [7:0]Q;
  input [7:0]tlast_size_value;
  input In_rsvd;

  wire AXI4_Stream_Master_TLAST;
  wire AXI4_Stream_Master_TREADY;
  wire IPCORE_CLK;
  wire In_rsvd;
  wire Push;
  wire [7:0]Q;
  wire Q_next;
  wire Q_next_1;
  wire [2:0]S;
  wire cache_data_reg_n_0;
  wire cache_valid;
  wire cache_wr_en;
  wire \fifo_back_indx[0]_i_1_n_0 ;
  wire \fifo_back_indx[1]_i_1_n_0 ;
  wire \fifo_back_indx_reg_n_0_[0] ;
  wire \fifo_back_indx_reg_n_0_[1] ;
  wire \fifo_front_indx[0]_i_1_n_0 ;
  wire \fifo_front_indx[1]_i_1_n_0 ;
  wire \fifo_front_indx_reg_n_0_[0] ;
  wire \fifo_front_indx_reg_n_0_[1] ;
  wire fifo_pop__2;
  wire fifo_read_enable;
  wire \fifo_sample_count[0]_i_1_n_0 ;
  wire \fifo_sample_count[1]_i_1_n_0 ;
  wire \fifo_sample_count[2]_i_1_n_0 ;
  wire \fifo_sample_count_reg_n_0_[0] ;
  wire \fifo_sample_count_reg_n_0_[1] ;
  wire \fifo_sample_count_reg_n_0_[2] ;
  wire fifo_valid;
  wire out_valid;
  wire out_valid_i_1__1_n_0;
  wire out_valid_reg_0;
  wire out_wr_en;
  wire [7:0]tlast_size_value;
  wire u_ADPCMDeco_ip_fifo_TLAST_OUT_classic_ram_singlebit_n_3;
  wire u_ADPCMDeco_ip_fifo_TLAST_OUT_classic_ram_singlebit_n_4;
  wire w_d1;
  wire w_d2;
  wire w_mux1;
  wire w_out;

  LUT4 #(
    .INIT(16'hDDD0)) 
    Out_rsvd_i_2
       (.I0(out_valid),
        .I1(AXI4_Stream_Master_TREADY),
        .I2(cache_valid),
        .I3(fifo_valid),
        .O(out_wr_en));
  FDCE Out_rsvd_reg
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(u_ADPCMDeco_ip_fifo_TLAST_OUT_classic_ram_singlebit_n_4),
        .Q(AXI4_Stream_Master_TLAST));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hA600)) 
    cache_data_i_2
       (.I0(cache_valid),
        .I1(out_valid),
        .I2(AXI4_Stream_Master_TREADY),
        .I3(fifo_valid),
        .O(cache_wr_en));
  FDCE cache_data_reg
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(u_ADPCMDeco_ip_fifo_TLAST_OUT_classic_ram_singlebit_n_3),
        .Q(cache_data_reg_n_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hF220)) 
    cache_valid_i_1__1
       (.I0(out_valid),
        .I1(AXI4_Stream_Master_TREADY),
        .I2(cache_valid),
        .I3(fifo_valid),
        .O(Q_next));
  FDCE cache_valid_reg
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(Q_next),
        .Q(cache_valid));
  LUT5 #(
    .INIT(32'h5575AA8A)) 
    \fifo_back_indx[0]_i_1 
       (.I0(Push),
        .I1(\fifo_sample_count_reg_n_0_[0] ),
        .I2(\fifo_sample_count_reg_n_0_[2] ),
        .I3(\fifo_sample_count_reg_n_0_[1] ),
        .I4(\fifo_back_indx_reg_n_0_[0] ),
        .O(\fifo_back_indx[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5575FFFFAA8A0000)) 
    \fifo_back_indx[1]_i_1 
       (.I0(Push),
        .I1(\fifo_sample_count_reg_n_0_[0] ),
        .I2(\fifo_sample_count_reg_n_0_[2] ),
        .I3(\fifo_sample_count_reg_n_0_[1] ),
        .I4(\fifo_back_indx_reg_n_0_[0] ),
        .I5(\fifo_back_indx_reg_n_0_[1] ),
        .O(\fifo_back_indx[1]_i_1_n_0 ));
  FDCE \fifo_back_indx_reg[0] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\fifo_back_indx[0]_i_1_n_0 ),
        .Q(\fifo_back_indx_reg_n_0_[0] ));
  FDCE \fifo_back_indx_reg[1] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\fifo_back_indx[1]_i_1_n_0 ),
        .Q(\fifo_back_indx_reg_n_0_[1] ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_front_indx[0]_i_1 
       (.I0(fifo_read_enable),
        .I1(\fifo_front_indx_reg_n_0_[0] ),
        .O(\fifo_front_indx[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \fifo_front_indx[1]_i_1 
       (.I0(\fifo_front_indx_reg_n_0_[0] ),
        .I1(fifo_read_enable),
        .I2(\fifo_front_indx_reg_n_0_[1] ),
        .O(\fifo_front_indx[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7F7F7F7F7F7F7F00)) 
    \fifo_front_indx[1]_i_2__0 
       (.I0(cache_valid),
        .I1(out_valid),
        .I2(fifo_valid),
        .I3(\fifo_sample_count_reg_n_0_[1] ),
        .I4(\fifo_sample_count_reg_n_0_[0] ),
        .I5(\fifo_sample_count_reg_n_0_[2] ),
        .O(fifo_read_enable));
  FDCE \fifo_front_indx_reg[0] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\fifo_front_indx[0]_i_1_n_0 ),
        .Q(\fifo_front_indx_reg_n_0_[0] ));
  FDCE \fifo_front_indx_reg[1] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\fifo_front_indx[1]_i_1_n_0 ),
        .Q(\fifo_front_indx_reg_n_0_[1] ));
  LUT5 #(
    .INIT(32'hAA5567A8)) 
    \fifo_sample_count[0]_i_1 
       (.I0(fifo_pop__2),
        .I1(\fifo_sample_count_reg_n_0_[1] ),
        .I2(\fifo_sample_count_reg_n_0_[2] ),
        .I3(Push),
        .I4(\fifo_sample_count_reg_n_0_[0] ),
        .O(\fifo_sample_count[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hEE307788)) 
    \fifo_sample_count[1]_i_1 
       (.I0(Push),
        .I1(\fifo_sample_count_reg_n_0_[0] ),
        .I2(\fifo_sample_count_reg_n_0_[2] ),
        .I3(\fifo_sample_count_reg_n_0_[1] ),
        .I4(fifo_pop__2),
        .O(\fifo_sample_count[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hF0C078F0)) 
    \fifo_sample_count[2]_i_1 
       (.I0(Push),
        .I1(\fifo_sample_count_reg_n_0_[0] ),
        .I2(\fifo_sample_count_reg_n_0_[2] ),
        .I3(\fifo_sample_count_reg_n_0_[1] ),
        .I4(fifo_pop__2),
        .O(\fifo_sample_count[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00FEFEFEFEFEFEFE)) 
    \fifo_sample_count[2]_i_2__1 
       (.I0(\fifo_sample_count_reg_n_0_[1] ),
        .I1(\fifo_sample_count_reg_n_0_[0] ),
        .I2(\fifo_sample_count_reg_n_0_[2] ),
        .I3(fifo_valid),
        .I4(out_valid),
        .I5(cache_valid),
        .O(fifo_pop__2));
  FDCE \fifo_sample_count_reg[0] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\fifo_sample_count[0]_i_1_n_0 ),
        .Q(\fifo_sample_count_reg_n_0_[0] ));
  FDCE \fifo_sample_count_reg[1] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\fifo_sample_count[1]_i_1_n_0 ),
        .Q(\fifo_sample_count_reg_n_0_[1] ));
  FDCE \fifo_sample_count_reg[2] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\fifo_sample_count[2]_i_1_n_0 ),
        .Q(\fifo_sample_count_reg_n_0_[2] ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hAAEAAAAA)) 
    fifo_valid_i_1__1
       (.I0(fifo_pop__2),
        .I1(fifo_valid),
        .I2(cache_valid),
        .I3(AXI4_Stream_Master_TREADY),
        .I4(out_valid),
        .O(Q_next_1));
  FDCE fifo_valid_reg
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(Q_next_1),
        .Q(fifo_valid));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hEEFE)) 
    out_valid_i_1__1
       (.I0(fifo_valid),
        .I1(cache_valid),
        .I2(out_valid),
        .I3(AXI4_Stream_Master_TREADY),
        .O(out_valid_i_1__1_n_0));
  FDCE out_valid_reg
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(out_valid_i_1__1_n_0),
        .Q(out_valid));
  design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_singlebit u_ADPCMDeco_ip_fifo_TLAST_OUT_classic_ram_singlebit
       (.AXI4_Stream_Master_TLAST(AXI4_Stream_Master_TLAST),
        .IPCORE_CLK(IPCORE_CLK),
        .In_rsvd(In_rsvd),
        .Push(Push),
        .Q(Q),
        .S(S),
        .cache_data_reg(u_ADPCMDeco_ip_fifo_TLAST_OUT_classic_ram_singlebit_n_4),
        .cache_data_reg_0(cache_data_reg_n_0),
        .cache_valid(cache_valid),
        .cache_wr_en(cache_wr_en),
        .data_int_reg_0(u_ADPCMDeco_ip_fifo_TLAST_OUT_classic_ram_singlebit_n_3),
        .data_int_reg_1(\fifo_sample_count_reg_n_0_[0] ),
        .data_int_reg_2(\fifo_sample_count_reg_n_0_[2] ),
        .data_int_reg_3(\fifo_sample_count_reg_n_0_[1] ),
        .out_wr_en(out_wr_en),
        .rd_addr({\fifo_front_indx_reg_n_0_[1] ,\fifo_front_indx_reg_n_0_[0] }),
        .tlast_size_value(tlast_size_value),
        .w_d1(w_d1),
        .w_d2(w_d2),
        .w_out(w_out),
        .wr_addr({\fifo_back_indx_reg_n_0_[1] ,\fifo_back_indx_reg_n_0_[0] }));
  LUT6 #(
    .INIT(64'h7F7F7F7F7F7F7F00)) 
    w_d1_i_1__1
       (.I0(cache_valid),
        .I1(out_valid),
        .I2(fifo_valid),
        .I3(\fifo_sample_count_reg_n_0_[2] ),
        .I4(\fifo_sample_count_reg_n_0_[0] ),
        .I5(\fifo_sample_count_reg_n_0_[1] ),
        .O(w_mux1));
  FDCE w_d1_reg
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(w_mux1),
        .Q(w_d1));
  FDCE w_d2_reg
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(w_out),
        .Q(w_d2));
endmodule

(* ORIG_REF_NAME = "ADPCMDeco_ip_fifo_data" *) 
module design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_data
   (S,
    Q,
    \Out_tmp_reg[7]_0 ,
    \Out_tmp_reg[3]_0 ,
    A,
    E,
    In_rsvd,
    Push,
    AXI4_Stream_Slave_TREADY,
    data_reg_axi_enable_1_1_reg,
    \delayMatch_reg_reg[1] ,
    IPCORE_CLK,
    out_valid_reg_0,
    Sum1_out1_carry__1,
    AXI4_Stream_Slave_TVALID,
    Product1_out1,
    Product1_out1_0,
    O,
    auto_ready_dut_enb,
    write_axi_enable,
    stateControl_2,
    CO,
    Product1_out1_1,
    AXI4_Stream_Slave_TDATA);
  output [3:0]S;
  output [11:0]Q;
  output [3:0]\Out_tmp_reg[7]_0 ;
  output [3:0]\Out_tmp_reg[3]_0 ;
  output [1:0]A;
  output [0:0]E;
  output In_rsvd;
  output Push;
  output AXI4_Stream_Slave_TREADY;
  output [0:0]data_reg_axi_enable_1_1_reg;
  output [0:0]\delayMatch_reg_reg[1] ;
  input IPCORE_CLK;
  input out_valid_reg_0;
  input [11:0]Sum1_out1_carry__1;
  input AXI4_Stream_Slave_TVALID;
  input Product1_out1;
  input Product1_out1_0;
  input [1:0]O;
  input auto_ready_dut_enb;
  input write_axi_enable;
  input stateControl_2;
  input [0:0]CO;
  input [0:0]Product1_out1_1;
  input [11:0]AXI4_Stream_Slave_TDATA;

  wire [1:0]A;
  wire [11:0]AXI4_Stream_Slave_TDATA;
  wire AXI4_Stream_Slave_TREADY;
  wire AXI4_Stream_Slave_TVALID;
  wire [0:0]CO;
  wire [0:0]E;
  wire IPCORE_CLK;
  wire In_rsvd;
  wire [1:0]O;
  wire [3:0]\Out_tmp_reg[3]_0 ;
  wire [3:0]\Out_tmp_reg[7]_0 ;
  wire Product1_out1;
  wire Product1_out1_0;
  wire [0:0]Product1_out1_1;
  wire Product1_out1_i_22_n_3;
  wire Push;
  wire [11:0]Q;
  wire Q_next;
  wire Q_next_1;
  wire Q_next_2;
  wire [3:0]S;
  wire [11:0]Sum1_out1_carry__1;
  wire auto_ready_dut_enb;
  wire [11:0]cache_data;
  wire cache_valid;
  wire cache_wr_en;
  wire [11:0]data_int;
  wire [11:0]data_out_next;
  wire [0:0]data_reg_axi_enable_1_1_reg;
  wire [0:0]\delayMatch_reg_reg[1] ;
  wire \fifo_back_indx[0]_i_1__1_n_0 ;
  wire \fifo_back_indx[1]_i_1__1_n_0 ;
  wire \fifo_front_indx[0]_i_1_n_0 ;
  wire \fifo_front_indx[1]_i_1_n_0 ;
  wire fifo_pop__2;
  wire fifo_read_enable;
  wire \fifo_sample_count[0]_i_1_n_0 ;
  wire \fifo_sample_count[1]_i_1_n_0 ;
  wire \fifo_sample_count[2]_i_1_n_0 ;
  wire \fifo_sample_count_reg_n_0_[0] ;
  wire \fifo_sample_count_reg_n_0_[1] ;
  wire \fifo_sample_count_reg_n_0_[2] ;
  wire fifo_valid;
  wire out_valid;
  wire out_valid_reg_0;
  wire out_wr_en;
  wire [1:0]rd_addr;
  wire stateControl_2;
  wire w_d1;
  wire [11:0]w_d2;
  wire w_mux1;
  wire [11:0]w_out;
  wire [1:0]wr_addr;
  wire write_axi_enable;
  wire [3:1]NLW_Product1_out1_i_22_CO_UNCONNECTED;
  wire [3:0]NLW_Product1_out1_i_22_O_UNCONNECTED;

  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT3 #(
    .INIT(8'hFB)) 
    AXI4_Stream_Slave_TREADY_INST_0
       (.I0(\fifo_sample_count_reg_n_0_[1] ),
        .I1(\fifo_sample_count_reg_n_0_[2] ),
        .I2(\fifo_sample_count_reg_n_0_[0] ),
        .O(AXI4_Stream_Slave_TREADY));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \Delay_out1[31]_i_1 
       (.I0(out_valid),
        .I1(auto_ready_dut_enb),
        .I2(write_axi_enable),
        .I3(stateControl_2),
        .O(E));
  LUT4 #(
    .INIT(16'hDDD0)) 
    \Out_tmp[11]_i_1 
       (.I0(out_valid),
        .I1(auto_ready_dut_enb),
        .I2(cache_valid),
        .I3(fifo_valid),
        .O(out_wr_en));
  FDCE \Out_tmp_reg[0] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(out_valid_reg_0),
        .D(data_out_next[0]),
        .Q(Q[0]));
  FDCE \Out_tmp_reg[10] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(out_valid_reg_0),
        .D(data_out_next[10]),
        .Q(Q[10]));
  FDCE \Out_tmp_reg[11] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(out_valid_reg_0),
        .D(data_out_next[11]),
        .Q(Q[11]));
  FDCE \Out_tmp_reg[1] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(out_valid_reg_0),
        .D(data_out_next[1]),
        .Q(Q[1]));
  FDCE \Out_tmp_reg[2] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(out_valid_reg_0),
        .D(data_out_next[2]),
        .Q(Q[2]));
  FDCE \Out_tmp_reg[3] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(out_valid_reg_0),
        .D(data_out_next[3]),
        .Q(Q[3]));
  FDCE \Out_tmp_reg[4] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(out_valid_reg_0),
        .D(data_out_next[4]),
        .Q(Q[4]));
  FDCE \Out_tmp_reg[5] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(out_valid_reg_0),
        .D(data_out_next[5]),
        .Q(Q[5]));
  FDCE \Out_tmp_reg[6] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(out_valid_reg_0),
        .D(data_out_next[6]),
        .Q(Q[6]));
  FDCE \Out_tmp_reg[7] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(out_valid_reg_0),
        .D(data_out_next[7]),
        .Q(Q[7]));
  FDCE \Out_tmp_reg[8] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(out_valid_reg_0),
        .D(data_out_next[8]),
        .Q(Q[8]));
  FDCE \Out_tmp_reg[9] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(out_valid_reg_0),
        .D(data_out_next[9]),
        .Q(Q[9]));
  LUT5 #(
    .INIT(32'h00000020)) 
    Product1_out1_i_18
       (.I0(Product1_out1),
        .I1(Product1_out1_0),
        .I2(Product1_out1_i_22_n_3),
        .I3(O[0]),
        .I4(O[1]),
        .O(A[1]));
  LUT5 #(
    .INIT(32'hFFFFFFDF)) 
    Product1_out1_i_19
       (.I0(Product1_out1),
        .I1(Product1_out1_0),
        .I2(Product1_out1_i_22_n_3),
        .I3(O[0]),
        .I4(O[1]),
        .O(A[0]));
  CARRY4 Product1_out1_i_22
       (.CI(Product1_out1_1),
        .CO({NLW_Product1_out1_i_22_CO_UNCONNECTED[3:1],Product1_out1_i_22_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_Product1_out1_i_22_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
  LUT2 #(
    .INIT(4'h9)) 
    Sum1_out1_carry__0_i_1
       (.I0(Q[7]),
        .I1(Sum1_out1_carry__1[7]),
        .O(\Out_tmp_reg[7]_0 [3]));
  LUT2 #(
    .INIT(4'h9)) 
    Sum1_out1_carry__0_i_2
       (.I0(Q[6]),
        .I1(Sum1_out1_carry__1[6]),
        .O(\Out_tmp_reg[7]_0 [2]));
  LUT2 #(
    .INIT(4'h9)) 
    Sum1_out1_carry__0_i_3
       (.I0(Q[5]),
        .I1(Sum1_out1_carry__1[5]),
        .O(\Out_tmp_reg[7]_0 [1]));
  LUT2 #(
    .INIT(4'h9)) 
    Sum1_out1_carry__0_i_4
       (.I0(Q[4]),
        .I1(Sum1_out1_carry__1[4]),
        .O(\Out_tmp_reg[7]_0 [0]));
  LUT2 #(
    .INIT(4'h9)) 
    Sum1_out1_carry__1_i_1
       (.I0(Q[11]),
        .I1(Sum1_out1_carry__1[11]),
        .O(S[3]));
  LUT2 #(
    .INIT(4'h9)) 
    Sum1_out1_carry__1_i_2
       (.I0(Q[10]),
        .I1(Sum1_out1_carry__1[10]),
        .O(S[2]));
  LUT2 #(
    .INIT(4'h9)) 
    Sum1_out1_carry__1_i_3
       (.I0(Q[9]),
        .I1(Sum1_out1_carry__1[9]),
        .O(S[1]));
  LUT2 #(
    .INIT(4'h9)) 
    Sum1_out1_carry__1_i_4
       (.I0(Q[8]),
        .I1(Sum1_out1_carry__1[8]),
        .O(S[0]));
  LUT2 #(
    .INIT(4'h9)) 
    Sum1_out1_carry_i_1
       (.I0(Q[3]),
        .I1(Sum1_out1_carry__1[3]),
        .O(\Out_tmp_reg[3]_0 [3]));
  LUT2 #(
    .INIT(4'h9)) 
    Sum1_out1_carry_i_2
       (.I0(Q[2]),
        .I1(Sum1_out1_carry__1[2]),
        .O(\Out_tmp_reg[3]_0 [2]));
  LUT2 #(
    .INIT(4'h9)) 
    Sum1_out1_carry_i_3
       (.I0(Q[1]),
        .I1(Sum1_out1_carry__1[1]),
        .O(\Out_tmp_reg[3]_0 [1]));
  LUT2 #(
    .INIT(4'h9)) 
    Sum1_out1_carry_i_4
       (.I0(Q[0]),
        .I1(Sum1_out1_carry__1[0]),
        .O(\Out_tmp_reg[3]_0 [0]));
  LUT4 #(
    .INIT(16'hA600)) 
    \cache_data[11]_i_1 
       (.I0(cache_valid),
        .I1(out_valid),
        .I2(auto_ready_dut_enb),
        .I3(fifo_valid),
        .O(cache_wr_en));
  FDCE \cache_data_reg[0] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(out_valid_reg_0),
        .D(w_out[0]),
        .Q(cache_data[0]));
  FDCE \cache_data_reg[10] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(out_valid_reg_0),
        .D(w_out[10]),
        .Q(cache_data[10]));
  FDCE \cache_data_reg[11] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(out_valid_reg_0),
        .D(w_out[11]),
        .Q(cache_data[11]));
  FDCE \cache_data_reg[1] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(out_valid_reg_0),
        .D(w_out[1]),
        .Q(cache_data[1]));
  FDCE \cache_data_reg[2] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(out_valid_reg_0),
        .D(w_out[2]),
        .Q(cache_data[2]));
  FDCE \cache_data_reg[3] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(out_valid_reg_0),
        .D(w_out[3]),
        .Q(cache_data[3]));
  FDCE \cache_data_reg[4] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(out_valid_reg_0),
        .D(w_out[4]),
        .Q(cache_data[4]));
  FDCE \cache_data_reg[5] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(out_valid_reg_0),
        .D(w_out[5]),
        .Q(cache_data[5]));
  FDCE \cache_data_reg[6] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(out_valid_reg_0),
        .D(w_out[6]),
        .Q(cache_data[6]));
  FDCE \cache_data_reg[7] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(out_valid_reg_0),
        .D(w_out[7]),
        .Q(cache_data[7]));
  FDCE \cache_data_reg[8] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(out_valid_reg_0),
        .D(w_out[8]),
        .Q(cache_data[8]));
  FDCE \cache_data_reg[9] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(out_valid_reg_0),
        .D(w_out[9]),
        .Q(cache_data[9]));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT4 #(
    .INIT(16'hF220)) 
    cache_valid_i_1
       (.I0(out_valid),
        .I1(auto_ready_dut_enb),
        .I2(cache_valid),
        .I3(fifo_valid),
        .O(Q_next));
  FDCE cache_valid_reg
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(Q_next),
        .Q(cache_valid));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT5 #(
    .INIT(32'h5575AA8A)) 
    \fifo_back_indx[0]_i_1__1 
       (.I0(AXI4_Stream_Slave_TVALID),
        .I1(\fifo_sample_count_reg_n_0_[0] ),
        .I2(\fifo_sample_count_reg_n_0_[2] ),
        .I3(\fifo_sample_count_reg_n_0_[1] ),
        .I4(wr_addr[0]),
        .O(\fifo_back_indx[0]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'h5575FFFFAA8A0000)) 
    \fifo_back_indx[1]_i_1__1 
       (.I0(AXI4_Stream_Slave_TVALID),
        .I1(\fifo_sample_count_reg_n_0_[0] ),
        .I2(\fifo_sample_count_reg_n_0_[2] ),
        .I3(\fifo_sample_count_reg_n_0_[1] ),
        .I4(wr_addr[0]),
        .I5(wr_addr[1]),
        .O(\fifo_back_indx[1]_i_1__1_n_0 ));
  FDCE \fifo_back_indx_reg[0] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\fifo_back_indx[0]_i_1__1_n_0 ),
        .Q(wr_addr[0]));
  FDCE \fifo_back_indx_reg[1] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\fifo_back_indx[1]_i_1__1_n_0 ),
        .Q(wr_addr[1]));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_front_indx[0]_i_1 
       (.I0(fifo_read_enable),
        .I1(rd_addr[0]),
        .O(\fifo_front_indx[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \fifo_front_indx[1]_i_1 
       (.I0(rd_addr[0]),
        .I1(fifo_read_enable),
        .I2(rd_addr[1]),
        .O(\fifo_front_indx[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7F7F7F7F7F7F7F00)) 
    \fifo_front_indx[1]_i_2 
       (.I0(cache_valid),
        .I1(out_valid),
        .I2(fifo_valid),
        .I3(\fifo_sample_count_reg_n_0_[1] ),
        .I4(\fifo_sample_count_reg_n_0_[0] ),
        .I5(\fifo_sample_count_reg_n_0_[2] ),
        .O(fifo_read_enable));
  FDCE \fifo_front_indx_reg[0] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\fifo_front_indx[0]_i_1_n_0 ),
        .Q(rd_addr[0]));
  FDCE \fifo_front_indx_reg[1] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\fifo_front_indx[1]_i_1_n_0 ),
        .Q(rd_addr[1]));
  LUT5 #(
    .INIT(32'hAA5567A8)) 
    \fifo_sample_count[0]_i_1 
       (.I0(fifo_pop__2),
        .I1(\fifo_sample_count_reg_n_0_[1] ),
        .I2(\fifo_sample_count_reg_n_0_[2] ),
        .I3(AXI4_Stream_Slave_TVALID),
        .I4(\fifo_sample_count_reg_n_0_[0] ),
        .O(\fifo_sample_count[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT5 #(
    .INIT(32'hEE307788)) 
    \fifo_sample_count[1]_i_1 
       (.I0(AXI4_Stream_Slave_TVALID),
        .I1(\fifo_sample_count_reg_n_0_[0] ),
        .I2(\fifo_sample_count_reg_n_0_[2] ),
        .I3(\fifo_sample_count_reg_n_0_[1] ),
        .I4(fifo_pop__2),
        .O(\fifo_sample_count[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT5 #(
    .INIT(32'hF0C078F0)) 
    \fifo_sample_count[2]_i_1 
       (.I0(AXI4_Stream_Slave_TVALID),
        .I1(\fifo_sample_count_reg_n_0_[0] ),
        .I2(\fifo_sample_count_reg_n_0_[2] ),
        .I3(\fifo_sample_count_reg_n_0_[1] ),
        .I4(fifo_pop__2),
        .O(\fifo_sample_count[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \fifo_sample_count[2]_i_2 
       (.I0(write_axi_enable),
        .I1(auto_ready_dut_enb),
        .I2(out_valid),
        .I3(stateControl_2),
        .O(Push));
  LUT6 #(
    .INIT(64'h00FEFEFEFEFEFEFE)) 
    \fifo_sample_count[2]_i_2__0 
       (.I0(\fifo_sample_count_reg_n_0_[1] ),
        .I1(\fifo_sample_count_reg_n_0_[0] ),
        .I2(\fifo_sample_count_reg_n_0_[2] ),
        .I3(fifo_valid),
        .I4(out_valid),
        .I5(cache_valid),
        .O(fifo_pop__2));
  FDCE \fifo_sample_count_reg[0] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\fifo_sample_count[0]_i_1_n_0 ),
        .Q(\fifo_sample_count_reg_n_0_[0] ));
  FDCE \fifo_sample_count_reg[1] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\fifo_sample_count[1]_i_1_n_0 ),
        .Q(\fifo_sample_count_reg_n_0_[1] ));
  FDCE \fifo_sample_count_reg[2] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\fifo_sample_count[2]_i_1_n_0 ),
        .Q(\fifo_sample_count_reg_n_0_[2] ));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT5 #(
    .INIT(32'hAAEAAAAA)) 
    fifo_valid_i_1
       (.I0(fifo_pop__2),
        .I1(fifo_valid),
        .I2(cache_valid),
        .I3(auto_ready_dut_enb),
        .I4(out_valid),
        .O(Q_next_1));
  FDCE fifo_valid_reg
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(Q_next_1),
        .Q(fifo_valid));
  LUT3 #(
    .INIT(8'h80)) 
    \in_rsvd_1[31]_i_1 
       (.I0(write_axi_enable),
        .I1(auto_ready_dut_enb),
        .I2(out_valid),
        .O(data_reg_axi_enable_1_1_reg));
  LUT4 #(
    .INIT(16'hEFEE)) 
    out_valid_i_1
       (.I0(fifo_valid),
        .I1(cache_valid),
        .I2(auto_ready_dut_enb),
        .I3(out_valid),
        .O(Q_next_2));
  FDCE out_valid_reg
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(Q_next_2),
        .Q(out_valid));
  LUT5 #(
    .INIT(32'h80000000)) 
    ram_reg_0_3_0_0_i_1
       (.I0(stateControl_2),
        .I1(out_valid),
        .I2(auto_ready_dut_enb),
        .I3(write_axi_enable),
        .I4(CO),
        .O(In_rsvd));
  LUT4 #(
    .INIT(16'h8000)) 
    \tlast_counter_out[31]_i_1 
       (.I0(stateControl_2),
        .I1(out_valid),
        .I2(auto_ready_dut_enb),
        .I3(write_axi_enable),
        .O(\delayMatch_reg_reg[1] ));
  design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_generic u_ADPCMDeco_ip_fifo_data_classic_ram
       (.ADDRA(rd_addr),
        .AXI4_Stream_Slave_TDATA(AXI4_Stream_Slave_TDATA),
        .AXI4_Stream_Slave_TVALID(AXI4_Stream_Slave_TVALID),
        .D(data_out_next),
        .IPCORE_CLK(IPCORE_CLK),
        .\Out_tmp_reg[11] (w_d2),
        .Q(cache_data),
        .cache_valid(cache_valid),
        .\data_int_reg[11]_0 (data_int),
        .\data_int_reg[11]_1 (w_out),
        .\data_int_reg[1]_0 (\fifo_sample_count_reg_n_0_[0] ),
        .\data_int_reg[1]_1 (\fifo_sample_count_reg_n_0_[2] ),
        .\data_int_reg[1]_2 (\fifo_sample_count_reg_n_0_[1] ),
        .w_d1(w_d1),
        .wr_addr(wr_addr));
  LUT6 #(
    .INIT(64'h7F7F7F7F7F7F7F00)) 
    w_d1_i_1
       (.I0(cache_valid),
        .I1(out_valid),
        .I2(fifo_valid),
        .I3(\fifo_sample_count_reg_n_0_[2] ),
        .I4(\fifo_sample_count_reg_n_0_[0] ),
        .I5(\fifo_sample_count_reg_n_0_[1] ),
        .O(w_mux1));
  FDCE w_d1_reg
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(w_mux1),
        .Q(w_d1));
  FDCE \w_d2_reg[0] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(out_valid_reg_0),
        .D(data_int[0]),
        .Q(w_d2[0]));
  FDCE \w_d2_reg[10] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(out_valid_reg_0),
        .D(data_int[10]),
        .Q(w_d2[10]));
  FDCE \w_d2_reg[11] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(out_valid_reg_0),
        .D(data_int[11]),
        .Q(w_d2[11]));
  FDCE \w_d2_reg[1] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(out_valid_reg_0),
        .D(data_int[1]),
        .Q(w_d2[1]));
  FDCE \w_d2_reg[2] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(out_valid_reg_0),
        .D(data_int[2]),
        .Q(w_d2[2]));
  FDCE \w_d2_reg[3] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(out_valid_reg_0),
        .D(data_int[3]),
        .Q(w_d2[3]));
  FDCE \w_d2_reg[4] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(out_valid_reg_0),
        .D(data_int[4]),
        .Q(w_d2[4]));
  FDCE \w_d2_reg[5] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(out_valid_reg_0),
        .D(data_int[5]),
        .Q(w_d2[5]));
  FDCE \w_d2_reg[6] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(out_valid_reg_0),
        .D(data_int[6]),
        .Q(w_d2[6]));
  FDCE \w_d2_reg[7] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(out_valid_reg_0),
        .D(data_int[7]),
        .Q(w_d2[7]));
  FDCE \w_d2_reg[8] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(out_valid_reg_0),
        .D(data_int[8]),
        .Q(w_d2[8]));
  FDCE \w_d2_reg[9] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(out_valid_reg_0),
        .D(data_int[9]),
        .Q(w_d2[9]));
endmodule

(* ORIG_REF_NAME = "ADPCMDeco_ip_fifo_data_OUT" *) 
module design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_data_OUT
   (out_valid_reg_0,
    auto_ready,
    AXI4_Stream_Master_TDATA,
    IPCORE_CLK,
    \fifo_sample_count_reg[2]_0 ,
    Push,
    AXI4_Stream_Master_TREADY,
    wr_din);
  output out_valid_reg_0;
  output auto_ready;
  output [31:0]AXI4_Stream_Master_TDATA;
  input IPCORE_CLK;
  input \fifo_sample_count_reg[2]_0 ;
  input Push;
  input AXI4_Stream_Master_TREADY;
  input [31:0]wr_din;

  wire [31:0]AXI4_Stream_Master_TDATA;
  wire AXI4_Stream_Master_TREADY;
  wire IPCORE_CLK;
  wire Push;
  wire Q_next;
  wire Q_next_1;
  wire Q_next_2;
  wire auto_ready;
  wire \cache_data_reg_n_0_[0] ;
  wire \cache_data_reg_n_0_[10] ;
  wire \cache_data_reg_n_0_[11] ;
  wire \cache_data_reg_n_0_[12] ;
  wire \cache_data_reg_n_0_[13] ;
  wire \cache_data_reg_n_0_[14] ;
  wire \cache_data_reg_n_0_[15] ;
  wire \cache_data_reg_n_0_[16] ;
  wire \cache_data_reg_n_0_[17] ;
  wire \cache_data_reg_n_0_[18] ;
  wire \cache_data_reg_n_0_[19] ;
  wire \cache_data_reg_n_0_[1] ;
  wire \cache_data_reg_n_0_[20] ;
  wire \cache_data_reg_n_0_[21] ;
  wire \cache_data_reg_n_0_[22] ;
  wire \cache_data_reg_n_0_[23] ;
  wire \cache_data_reg_n_0_[24] ;
  wire \cache_data_reg_n_0_[25] ;
  wire \cache_data_reg_n_0_[26] ;
  wire \cache_data_reg_n_0_[27] ;
  wire \cache_data_reg_n_0_[28] ;
  wire \cache_data_reg_n_0_[29] ;
  wire \cache_data_reg_n_0_[2] ;
  wire \cache_data_reg_n_0_[30] ;
  wire \cache_data_reg_n_0_[31] ;
  wire \cache_data_reg_n_0_[3] ;
  wire \cache_data_reg_n_0_[4] ;
  wire \cache_data_reg_n_0_[5] ;
  wire \cache_data_reg_n_0_[6] ;
  wire \cache_data_reg_n_0_[7] ;
  wire \cache_data_reg_n_0_[8] ;
  wire \cache_data_reg_n_0_[9] ;
  wire cache_valid;
  wire cache_wr_en;
  wire \fifo_back_indx[0]_i_1__0_n_0 ;
  wire \fifo_back_indx[1]_i_1__0_n_0 ;
  wire \fifo_back_indx_reg_n_0_[0] ;
  wire \fifo_back_indx_reg_n_0_[1] ;
  wire \fifo_front_indx[0]_i_1_n_0 ;
  wire \fifo_front_indx[1]_i_1_n_0 ;
  wire \fifo_front_indx_reg_n_0_[0] ;
  wire \fifo_front_indx_reg_n_0_[1] ;
  wire fifo_pop__2;
  wire fifo_read_enable;
  wire \fifo_sample_count[0]_i_1_n_0 ;
  wire \fifo_sample_count[1]_i_1_n_0 ;
  wire \fifo_sample_count[2]_i_1_n_0 ;
  wire \fifo_sample_count_reg[2]_0 ;
  wire \fifo_sample_count_reg_n_0_[0] ;
  wire \fifo_sample_count_reg_n_0_[1] ;
  wire \fifo_sample_count_reg_n_0_[2] ;
  wire fifo_valid;
  wire out_valid_reg_0;
  wire out_wr_en;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_0;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_1;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_10;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_11;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_12;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_13;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_14;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_15;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_16;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_17;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_18;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_19;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_2;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_20;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_21;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_22;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_23;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_24;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_25;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_26;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_27;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_28;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_29;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_3;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_30;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_31;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_32;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_33;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_34;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_35;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_36;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_37;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_38;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_39;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_4;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_40;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_41;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_42;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_43;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_44;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_45;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_46;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_47;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_48;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_49;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_5;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_50;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_51;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_52;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_53;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_54;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_55;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_56;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_57;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_58;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_59;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_6;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_60;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_61;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_62;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_63;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_64;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_65;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_66;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_67;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_68;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_69;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_7;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_70;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_71;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_72;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_73;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_74;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_75;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_76;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_77;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_78;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_79;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_8;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_80;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_81;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_82;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_83;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_84;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_85;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_86;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_87;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_88;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_89;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_9;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_90;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_91;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_92;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_93;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_94;
  wire u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_95;
  wire w_d1;
  wire \w_d2_reg_n_0_[0] ;
  wire \w_d2_reg_n_0_[10] ;
  wire \w_d2_reg_n_0_[11] ;
  wire \w_d2_reg_n_0_[12] ;
  wire \w_d2_reg_n_0_[13] ;
  wire \w_d2_reg_n_0_[14] ;
  wire \w_d2_reg_n_0_[15] ;
  wire \w_d2_reg_n_0_[16] ;
  wire \w_d2_reg_n_0_[17] ;
  wire \w_d2_reg_n_0_[18] ;
  wire \w_d2_reg_n_0_[19] ;
  wire \w_d2_reg_n_0_[1] ;
  wire \w_d2_reg_n_0_[20] ;
  wire \w_d2_reg_n_0_[21] ;
  wire \w_d2_reg_n_0_[22] ;
  wire \w_d2_reg_n_0_[23] ;
  wire \w_d2_reg_n_0_[24] ;
  wire \w_d2_reg_n_0_[25] ;
  wire \w_d2_reg_n_0_[26] ;
  wire \w_d2_reg_n_0_[27] ;
  wire \w_d2_reg_n_0_[28] ;
  wire \w_d2_reg_n_0_[29] ;
  wire \w_d2_reg_n_0_[2] ;
  wire \w_d2_reg_n_0_[30] ;
  wire \w_d2_reg_n_0_[31] ;
  wire \w_d2_reg_n_0_[3] ;
  wire \w_d2_reg_n_0_[4] ;
  wire \w_d2_reg_n_0_[5] ;
  wire \w_d2_reg_n_0_[6] ;
  wire \w_d2_reg_n_0_[7] ;
  wire \w_d2_reg_n_0_[8] ;
  wire \w_d2_reg_n_0_[9] ;
  wire w_mux1;
  wire [31:0]wr_din;

  LUT4 #(
    .INIT(16'hDDD0)) 
    \Out_tmp[31]_i_1 
       (.I0(out_valid_reg_0),
        .I1(AXI4_Stream_Master_TREADY),
        .I2(cache_valid),
        .I3(fifo_valid),
        .O(out_wr_en));
  FDCE \Out_tmp_reg[0] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_31),
        .Q(AXI4_Stream_Master_TDATA[0]));
  FDCE \Out_tmp_reg[10] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_21),
        .Q(AXI4_Stream_Master_TDATA[10]));
  FDCE \Out_tmp_reg[11] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_20),
        .Q(AXI4_Stream_Master_TDATA[11]));
  FDCE \Out_tmp_reg[12] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_19),
        .Q(AXI4_Stream_Master_TDATA[12]));
  FDCE \Out_tmp_reg[13] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_18),
        .Q(AXI4_Stream_Master_TDATA[13]));
  FDCE \Out_tmp_reg[14] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_17),
        .Q(AXI4_Stream_Master_TDATA[14]));
  FDCE \Out_tmp_reg[15] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_16),
        .Q(AXI4_Stream_Master_TDATA[15]));
  FDCE \Out_tmp_reg[16] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_15),
        .Q(AXI4_Stream_Master_TDATA[16]));
  FDCE \Out_tmp_reg[17] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_14),
        .Q(AXI4_Stream_Master_TDATA[17]));
  FDCE \Out_tmp_reg[18] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_13),
        .Q(AXI4_Stream_Master_TDATA[18]));
  FDCE \Out_tmp_reg[19] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_12),
        .Q(AXI4_Stream_Master_TDATA[19]));
  FDCE \Out_tmp_reg[1] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_30),
        .Q(AXI4_Stream_Master_TDATA[1]));
  FDCE \Out_tmp_reg[20] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_11),
        .Q(AXI4_Stream_Master_TDATA[20]));
  FDCE \Out_tmp_reg[21] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_10),
        .Q(AXI4_Stream_Master_TDATA[21]));
  FDCE \Out_tmp_reg[22] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_9),
        .Q(AXI4_Stream_Master_TDATA[22]));
  FDCE \Out_tmp_reg[23] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_8),
        .Q(AXI4_Stream_Master_TDATA[23]));
  FDCE \Out_tmp_reg[24] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_7),
        .Q(AXI4_Stream_Master_TDATA[24]));
  FDCE \Out_tmp_reg[25] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_6),
        .Q(AXI4_Stream_Master_TDATA[25]));
  FDCE \Out_tmp_reg[26] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_5),
        .Q(AXI4_Stream_Master_TDATA[26]));
  FDCE \Out_tmp_reg[27] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_4),
        .Q(AXI4_Stream_Master_TDATA[27]));
  FDCE \Out_tmp_reg[28] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_3),
        .Q(AXI4_Stream_Master_TDATA[28]));
  FDCE \Out_tmp_reg[29] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_2),
        .Q(AXI4_Stream_Master_TDATA[29]));
  FDCE \Out_tmp_reg[2] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_29),
        .Q(AXI4_Stream_Master_TDATA[2]));
  FDCE \Out_tmp_reg[30] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_1),
        .Q(AXI4_Stream_Master_TDATA[30]));
  FDCE \Out_tmp_reg[31] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_0),
        .Q(AXI4_Stream_Master_TDATA[31]));
  FDCE \Out_tmp_reg[3] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_28),
        .Q(AXI4_Stream_Master_TDATA[3]));
  FDCE \Out_tmp_reg[4] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_27),
        .Q(AXI4_Stream_Master_TDATA[4]));
  FDCE \Out_tmp_reg[5] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_26),
        .Q(AXI4_Stream_Master_TDATA[5]));
  FDCE \Out_tmp_reg[6] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_25),
        .Q(AXI4_Stream_Master_TDATA[6]));
  FDCE \Out_tmp_reg[7] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_24),
        .Q(AXI4_Stream_Master_TDATA[7]));
  FDCE \Out_tmp_reg[8] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_23),
        .Q(AXI4_Stream_Master_TDATA[8]));
  FDCE \Out_tmp_reg[9] 
       (.C(IPCORE_CLK),
        .CE(out_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_22),
        .Q(AXI4_Stream_Master_TDATA[9]));
  LUT4 #(
    .INIT(16'hA600)) 
    \cache_data[31]_i_1 
       (.I0(cache_valid),
        .I1(out_valid_reg_0),
        .I2(AXI4_Stream_Master_TREADY),
        .I3(fifo_valid),
        .O(cache_wr_en));
  FDCE \cache_data_reg[0] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_95),
        .Q(\cache_data_reg_n_0_[0] ));
  FDCE \cache_data_reg[10] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_85),
        .Q(\cache_data_reg_n_0_[10] ));
  FDCE \cache_data_reg[11] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_84),
        .Q(\cache_data_reg_n_0_[11] ));
  FDCE \cache_data_reg[12] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_83),
        .Q(\cache_data_reg_n_0_[12] ));
  FDCE \cache_data_reg[13] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_82),
        .Q(\cache_data_reg_n_0_[13] ));
  FDCE \cache_data_reg[14] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_81),
        .Q(\cache_data_reg_n_0_[14] ));
  FDCE \cache_data_reg[15] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_80),
        .Q(\cache_data_reg_n_0_[15] ));
  FDCE \cache_data_reg[16] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_79),
        .Q(\cache_data_reg_n_0_[16] ));
  FDCE \cache_data_reg[17] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_78),
        .Q(\cache_data_reg_n_0_[17] ));
  FDCE \cache_data_reg[18] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_77),
        .Q(\cache_data_reg_n_0_[18] ));
  FDCE \cache_data_reg[19] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_76),
        .Q(\cache_data_reg_n_0_[19] ));
  FDCE \cache_data_reg[1] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_94),
        .Q(\cache_data_reg_n_0_[1] ));
  FDCE \cache_data_reg[20] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_75),
        .Q(\cache_data_reg_n_0_[20] ));
  FDCE \cache_data_reg[21] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_74),
        .Q(\cache_data_reg_n_0_[21] ));
  FDCE \cache_data_reg[22] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_73),
        .Q(\cache_data_reg_n_0_[22] ));
  FDCE \cache_data_reg[23] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_72),
        .Q(\cache_data_reg_n_0_[23] ));
  FDCE \cache_data_reg[24] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_71),
        .Q(\cache_data_reg_n_0_[24] ));
  FDCE \cache_data_reg[25] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_70),
        .Q(\cache_data_reg_n_0_[25] ));
  FDCE \cache_data_reg[26] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_69),
        .Q(\cache_data_reg_n_0_[26] ));
  FDCE \cache_data_reg[27] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_68),
        .Q(\cache_data_reg_n_0_[27] ));
  FDCE \cache_data_reg[28] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_67),
        .Q(\cache_data_reg_n_0_[28] ));
  FDCE \cache_data_reg[29] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_66),
        .Q(\cache_data_reg_n_0_[29] ));
  FDCE \cache_data_reg[2] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_93),
        .Q(\cache_data_reg_n_0_[2] ));
  FDCE \cache_data_reg[30] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_65),
        .Q(\cache_data_reg_n_0_[30] ));
  FDCE \cache_data_reg[31] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_64),
        .Q(\cache_data_reg_n_0_[31] ));
  FDCE \cache_data_reg[3] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_92),
        .Q(\cache_data_reg_n_0_[3] ));
  FDCE \cache_data_reg[4] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_91),
        .Q(\cache_data_reg_n_0_[4] ));
  FDCE \cache_data_reg[5] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_90),
        .Q(\cache_data_reg_n_0_[5] ));
  FDCE \cache_data_reg[6] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_89),
        .Q(\cache_data_reg_n_0_[6] ));
  FDCE \cache_data_reg[7] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_88),
        .Q(\cache_data_reg_n_0_[7] ));
  FDCE \cache_data_reg[8] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_87),
        .Q(\cache_data_reg_n_0_[8] ));
  FDCE \cache_data_reg[9] 
       (.C(IPCORE_CLK),
        .CE(cache_wr_en),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_86),
        .Q(\cache_data_reg_n_0_[9] ));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT4 #(
    .INIT(16'hF220)) 
    cache_valid_i_1__0
       (.I0(out_valid_reg_0),
        .I1(AXI4_Stream_Master_TREADY),
        .I2(cache_valid),
        .I3(fifo_valid),
        .O(Q_next));
  FDCE cache_valid_reg
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(Q_next),
        .Q(cache_valid));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT5 #(
    .INIT(32'h5575AA8A)) 
    \fifo_back_indx[0]_i_1__0 
       (.I0(Push),
        .I1(\fifo_sample_count_reg_n_0_[0] ),
        .I2(\fifo_sample_count_reg_n_0_[2] ),
        .I3(\fifo_sample_count_reg_n_0_[1] ),
        .I4(\fifo_back_indx_reg_n_0_[0] ),
        .O(\fifo_back_indx[0]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h5575FFFFAA8A0000)) 
    \fifo_back_indx[1]_i_1__0 
       (.I0(Push),
        .I1(\fifo_sample_count_reg_n_0_[0] ),
        .I2(\fifo_sample_count_reg_n_0_[2] ),
        .I3(\fifo_sample_count_reg_n_0_[1] ),
        .I4(\fifo_back_indx_reg_n_0_[0] ),
        .I5(\fifo_back_indx_reg_n_0_[1] ),
        .O(\fifo_back_indx[1]_i_1__0_n_0 ));
  FDCE \fifo_back_indx_reg[0] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(\fifo_back_indx[0]_i_1__0_n_0 ),
        .Q(\fifo_back_indx_reg_n_0_[0] ));
  FDCE \fifo_back_indx_reg[1] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(\fifo_back_indx[1]_i_1__0_n_0 ),
        .Q(\fifo_back_indx_reg_n_0_[1] ));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_front_indx[0]_i_1 
       (.I0(fifo_read_enable),
        .I1(\fifo_front_indx_reg_n_0_[0] ),
        .O(\fifo_front_indx[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \fifo_front_indx[1]_i_1 
       (.I0(\fifo_front_indx_reg_n_0_[0] ),
        .I1(fifo_read_enable),
        .I2(\fifo_front_indx_reg_n_0_[1] ),
        .O(\fifo_front_indx[1]_i_1_n_0 ));
  FDCE \fifo_front_indx_reg[0] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(\fifo_front_indx[0]_i_1_n_0 ),
        .Q(\fifo_front_indx_reg_n_0_[0] ));
  FDCE \fifo_front_indx_reg[1] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(\fifo_front_indx[1]_i_1_n_0 ),
        .Q(\fifo_front_indx_reg_n_0_[1] ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT3 #(
    .INIT(8'h15)) 
    fifo_rd_ack_i_1
       (.I0(\fifo_sample_count_reg_n_0_[2] ),
        .I1(\fifo_sample_count_reg_n_0_[0] ),
        .I2(\fifo_sample_count_reg_n_0_[1] ),
        .O(auto_ready));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT5 #(
    .INIT(32'h99B96646)) 
    \fifo_sample_count[0]_i_1 
       (.I0(Push),
        .I1(\fifo_sample_count_reg_n_0_[0] ),
        .I2(\fifo_sample_count_reg_n_0_[2] ),
        .I3(\fifo_sample_count_reg_n_0_[1] ),
        .I4(fifo_read_enable),
        .O(\fifo_sample_count[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT5 #(
    .INIT(32'hEE317788)) 
    \fifo_sample_count[1]_i_1 
       (.I0(Push),
        .I1(\fifo_sample_count_reg_n_0_[0] ),
        .I2(\fifo_sample_count_reg_n_0_[2] ),
        .I3(\fifo_sample_count_reg_n_0_[1] ),
        .I4(fifo_read_enable),
        .O(\fifo_sample_count[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hF0C178F0)) 
    \fifo_sample_count[2]_i_1 
       (.I0(Push),
        .I1(\fifo_sample_count_reg_n_0_[0] ),
        .I2(\fifo_sample_count_reg_n_0_[2] ),
        .I3(\fifo_sample_count_reg_n_0_[1] ),
        .I4(fifo_read_enable),
        .O(\fifo_sample_count[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7F7F7F7F7F7F7F00)) 
    \fifo_sample_count[2]_i_3 
       (.I0(cache_valid),
        .I1(out_valid_reg_0),
        .I2(fifo_valid),
        .I3(\fifo_sample_count_reg_n_0_[1] ),
        .I4(\fifo_sample_count_reg_n_0_[0] ),
        .I5(\fifo_sample_count_reg_n_0_[2] ),
        .O(fifo_read_enable));
  FDCE \fifo_sample_count_reg[0] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(\fifo_sample_count[0]_i_1_n_0 ),
        .Q(\fifo_sample_count_reg_n_0_[0] ));
  FDCE \fifo_sample_count_reg[1] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(\fifo_sample_count[1]_i_1_n_0 ),
        .Q(\fifo_sample_count_reg_n_0_[1] ));
  FDCE \fifo_sample_count_reg[2] 
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(\fifo_sample_count[2]_i_1_n_0 ),
        .Q(\fifo_sample_count_reg_n_0_[2] ));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT5 #(
    .INIT(32'hAAEAAAAA)) 
    fifo_valid_i_1__0
       (.I0(fifo_pop__2),
        .I1(fifo_valid),
        .I2(cache_valid),
        .I3(AXI4_Stream_Master_TREADY),
        .I4(out_valid_reg_0),
        .O(Q_next_1));
  LUT6 #(
    .INIT(64'h00FEFEFEFEFEFEFE)) 
    fifo_valid_i_2
       (.I0(\fifo_sample_count_reg_n_0_[1] ),
        .I1(\fifo_sample_count_reg_n_0_[0] ),
        .I2(\fifo_sample_count_reg_n_0_[2] ),
        .I3(fifo_valid),
        .I4(out_valid_reg_0),
        .I5(cache_valid),
        .O(fifo_pop__2));
  FDCE fifo_valid_reg
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(Q_next_1),
        .Q(fifo_valid));
  LUT4 #(
    .INIT(16'hEFEE)) 
    out_valid_i_1__0
       (.I0(fifo_valid),
        .I1(cache_valid),
        .I2(AXI4_Stream_Master_TREADY),
        .I3(out_valid_reg_0),
        .O(Q_next_2));
  FDCE out_valid_reg
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(Q_next_2),
        .Q(out_valid_reg_0));
  design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_generic_0 u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic
       (.ADDRA({\fifo_front_indx_reg_n_0_[1] ,\fifo_front_indx_reg_n_0_[0] }),
        .ADDRD({\fifo_back_indx_reg_n_0_[1] ,\fifo_back_indx_reg_n_0_[0] }),
        .D({u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_0,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_1,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_2,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_3,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_4,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_5,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_6,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_7,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_8,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_9,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_10,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_11,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_12,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_13,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_14,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_15,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_16,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_17,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_18,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_19,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_20,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_21,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_22,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_23,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_24,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_25,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_26,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_27,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_28,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_29,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_30,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_31}),
        .IPCORE_CLK(IPCORE_CLK),
        .\Out_tmp_reg[31] ({\w_d2_reg_n_0_[31] ,\w_d2_reg_n_0_[30] ,\w_d2_reg_n_0_[29] ,\w_d2_reg_n_0_[28] ,\w_d2_reg_n_0_[27] ,\w_d2_reg_n_0_[26] ,\w_d2_reg_n_0_[25] ,\w_d2_reg_n_0_[24] ,\w_d2_reg_n_0_[23] ,\w_d2_reg_n_0_[22] ,\w_d2_reg_n_0_[21] ,\w_d2_reg_n_0_[20] ,\w_d2_reg_n_0_[19] ,\w_d2_reg_n_0_[18] ,\w_d2_reg_n_0_[17] ,\w_d2_reg_n_0_[16] ,\w_d2_reg_n_0_[15] ,\w_d2_reg_n_0_[14] ,\w_d2_reg_n_0_[13] ,\w_d2_reg_n_0_[12] ,\w_d2_reg_n_0_[11] ,\w_d2_reg_n_0_[10] ,\w_d2_reg_n_0_[9] ,\w_d2_reg_n_0_[8] ,\w_d2_reg_n_0_[7] ,\w_d2_reg_n_0_[6] ,\w_d2_reg_n_0_[5] ,\w_d2_reg_n_0_[4] ,\w_d2_reg_n_0_[3] ,\w_d2_reg_n_0_[2] ,\w_d2_reg_n_0_[1] ,\w_d2_reg_n_0_[0] }),
        .Push(Push),
        .Q({\cache_data_reg_n_0_[31] ,\cache_data_reg_n_0_[30] ,\cache_data_reg_n_0_[29] ,\cache_data_reg_n_0_[28] ,\cache_data_reg_n_0_[27] ,\cache_data_reg_n_0_[26] ,\cache_data_reg_n_0_[25] ,\cache_data_reg_n_0_[24] ,\cache_data_reg_n_0_[23] ,\cache_data_reg_n_0_[22] ,\cache_data_reg_n_0_[21] ,\cache_data_reg_n_0_[20] ,\cache_data_reg_n_0_[19] ,\cache_data_reg_n_0_[18] ,\cache_data_reg_n_0_[17] ,\cache_data_reg_n_0_[16] ,\cache_data_reg_n_0_[15] ,\cache_data_reg_n_0_[14] ,\cache_data_reg_n_0_[13] ,\cache_data_reg_n_0_[12] ,\cache_data_reg_n_0_[11] ,\cache_data_reg_n_0_[10] ,\cache_data_reg_n_0_[9] ,\cache_data_reg_n_0_[8] ,\cache_data_reg_n_0_[7] ,\cache_data_reg_n_0_[6] ,\cache_data_reg_n_0_[5] ,\cache_data_reg_n_0_[4] ,\cache_data_reg_n_0_[3] ,\cache_data_reg_n_0_[2] ,\cache_data_reg_n_0_[1] ,\cache_data_reg_n_0_[0] }),
        .cache_valid(cache_valid),
        .\data_int_reg[1]_0 (\fifo_sample_count_reg_n_0_[0] ),
        .\data_int_reg[1]_1 (\fifo_sample_count_reg_n_0_[2] ),
        .\data_int_reg[1]_2 (\fifo_sample_count_reg_n_0_[1] ),
        .\data_int_reg[31]_0 ({u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_32,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_33,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_34,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_35,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_36,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_37,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_38,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_39,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_40,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_41,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_42,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_43,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_44,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_45,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_46,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_47,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_48,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_49,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_50,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_51,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_52,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_53,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_54,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_55,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_56,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_57,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_58,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_59,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_60,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_61,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_62,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_63}),
        .\data_int_reg[31]_1 ({u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_64,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_65,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_66,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_67,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_68,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_69,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_70,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_71,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_72,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_73,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_74,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_75,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_76,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_77,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_78,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_79,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_80,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_81,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_82,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_83,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_84,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_85,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_86,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_87,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_88,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_89,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_90,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_91,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_92,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_93,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_94,u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_95}),
        .w_d1(w_d1),
        .wr_din(wr_din));
  LUT6 #(
    .INIT(64'h7F7F7F7F7F7F7F00)) 
    w_d1_i_1__0
       (.I0(cache_valid),
        .I1(out_valid_reg_0),
        .I2(fifo_valid),
        .I3(\fifo_sample_count_reg_n_0_[2] ),
        .I4(\fifo_sample_count_reg_n_0_[0] ),
        .I5(\fifo_sample_count_reg_n_0_[1] ),
        .O(w_mux1));
  FDCE w_d1_reg
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(w_mux1),
        .Q(w_d1));
  FDCE \w_d2_reg[0] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_63),
        .Q(\w_d2_reg_n_0_[0] ));
  FDCE \w_d2_reg[10] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_53),
        .Q(\w_d2_reg_n_0_[10] ));
  FDCE \w_d2_reg[11] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_52),
        .Q(\w_d2_reg_n_0_[11] ));
  FDCE \w_d2_reg[12] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_51),
        .Q(\w_d2_reg_n_0_[12] ));
  FDCE \w_d2_reg[13] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_50),
        .Q(\w_d2_reg_n_0_[13] ));
  FDCE \w_d2_reg[14] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_49),
        .Q(\w_d2_reg_n_0_[14] ));
  FDCE \w_d2_reg[15] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_48),
        .Q(\w_d2_reg_n_0_[15] ));
  FDCE \w_d2_reg[16] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_47),
        .Q(\w_d2_reg_n_0_[16] ));
  FDCE \w_d2_reg[17] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_46),
        .Q(\w_d2_reg_n_0_[17] ));
  FDCE \w_d2_reg[18] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_45),
        .Q(\w_d2_reg_n_0_[18] ));
  FDCE \w_d2_reg[19] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_44),
        .Q(\w_d2_reg_n_0_[19] ));
  FDCE \w_d2_reg[1] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_62),
        .Q(\w_d2_reg_n_0_[1] ));
  FDCE \w_d2_reg[20] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_43),
        .Q(\w_d2_reg_n_0_[20] ));
  FDCE \w_d2_reg[21] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_42),
        .Q(\w_d2_reg_n_0_[21] ));
  FDCE \w_d2_reg[22] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_41),
        .Q(\w_d2_reg_n_0_[22] ));
  FDCE \w_d2_reg[23] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_40),
        .Q(\w_d2_reg_n_0_[23] ));
  FDCE \w_d2_reg[24] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_39),
        .Q(\w_d2_reg_n_0_[24] ));
  FDCE \w_d2_reg[25] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_38),
        .Q(\w_d2_reg_n_0_[25] ));
  FDCE \w_d2_reg[26] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_37),
        .Q(\w_d2_reg_n_0_[26] ));
  FDCE \w_d2_reg[27] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_36),
        .Q(\w_d2_reg_n_0_[27] ));
  FDCE \w_d2_reg[28] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_35),
        .Q(\w_d2_reg_n_0_[28] ));
  FDCE \w_d2_reg[29] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_34),
        .Q(\w_d2_reg_n_0_[29] ));
  FDCE \w_d2_reg[2] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_61),
        .Q(\w_d2_reg_n_0_[2] ));
  FDCE \w_d2_reg[30] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_33),
        .Q(\w_d2_reg_n_0_[30] ));
  FDCE \w_d2_reg[31] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_32),
        .Q(\w_d2_reg_n_0_[31] ));
  FDCE \w_d2_reg[3] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_60),
        .Q(\w_d2_reg_n_0_[3] ));
  FDCE \w_d2_reg[4] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_59),
        .Q(\w_d2_reg_n_0_[4] ));
  FDCE \w_d2_reg[5] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_58),
        .Q(\w_d2_reg_n_0_[5] ));
  FDCE \w_d2_reg[6] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_57),
        .Q(\w_d2_reg_n_0_[6] ));
  FDCE \w_d2_reg[7] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_56),
        .Q(\w_d2_reg_n_0_[7] ));
  FDCE \w_d2_reg[8] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_55),
        .Q(\w_d2_reg_n_0_[8] ));
  FDCE \w_d2_reg[9] 
       (.C(IPCORE_CLK),
        .CE(w_d1),
        .CLR(\fifo_sample_count_reg[2]_0 ),
        .D(u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_54),
        .Q(\w_d2_reg_n_0_[9] ));
endmodule

(* ORIG_REF_NAME = "ADPCMDeco_ip_reset_sync" *) 
module design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_reset_sync
   (reset_out_reg_0,
    IPCORE_CLK,
    reset_in);
  output reset_out_reg_0;
  input IPCORE_CLK;
  input reset_in;

  wire IPCORE_CLK;
  wire reset_in;
  wire reset_out_reg_0;
  wire reset_pipe;

  FDPE reset_out_reg
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(reset_pipe),
        .PRE(reset_in),
        .Q(reset_out_reg_0));
  FDPE reset_pipe_reg
       (.C(IPCORE_CLK),
        .CE(1'b1),
        .D(1'b0),
        .PRE(reset_in),
        .Q(reset_pipe));
endmodule

(* ORIG_REF_NAME = "ADPCMDeco_ip_src_ADPCM_Decoder" *) 
module design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_src_ADPCM_Decoder
   (Q,
    stateControl_2,
    P,
    \in_rsvd_1_reg[31] ,
    O,
    \Out_tmp_reg[0] ,
    \Out_tmp_reg[7] ,
    \read_reg_Out2[31]_i_4 ,
    wr_din,
    E,
    IPCORE_CLK,
    \Product_out1_1_reg[0]__1 ,
    A,
    \delayMatch_reg_reg[1]_0 ,
    D,
    Product1_out1_i_20,
    Product1_out1_i_21,
    S,
    \Delay_out1_reg[0]_0 );
  output [11:0]Q;
  output stateControl_2;
  output [0:0]P;
  output [0:0]\in_rsvd_1_reg[31] ;
  output [1:0]O;
  output \Out_tmp_reg[0] ;
  output \Out_tmp_reg[7] ;
  output [31:0]\read_reg_Out2[31]_i_4 ;
  output [30:0]wr_din;
  input [0:0]E;
  input IPCORE_CLK;
  input \Product_out1_1_reg[0]__1 ;
  input [1:0]A;
  input \delayMatch_reg_reg[1]_0 ;
  input [11:0]D;
  input [3:0]Product1_out1_i_20;
  input [3:0]Product1_out1_i_21;
  input [3:0]S;
  input [0:0]\Delay_out1_reg[0]_0 ;

  wire [1:0]A;
  wire [11:0]D;
  wire [31:0]Delay_out1;
  wire [0:0]\Delay_out1_reg[0]_0 ;
  wire [0:0]E;
  wire Gain1_out1_1__0_n_103;
  wire Gain1_out1_1__0_n_104;
  wire Gain1_out1_1__0_n_105;
  wire Gain1_out1_1__0_n_58;
  wire Gain1_out1_1__0_n_59;
  wire Gain1_out1_1__0_n_60;
  wire Gain1_out1_1__0_n_61;
  wire Gain1_out1_1__0_n_62;
  wire Gain1_out1_1__0_n_63;
  wire Gain1_out1_1__0_n_64;
  wire Gain1_out1_1__0_n_65;
  wire Gain1_out1_1__0_n_66;
  wire Gain1_out1_1__0_n_67;
  wire Gain1_out1_1__0_n_68;
  wire Gain1_out1_1__0_n_69;
  wire [51:20]Gain1_out1_1__2;
  wire Gain1_out1_1_n_100;
  wire Gain1_out1_1_n_101;
  wire Gain1_out1_1_n_102;
  wire Gain1_out1_1_n_103;
  wire Gain1_out1_1_n_104;
  wire Gain1_out1_1_n_105;
  wire Gain1_out1_1_n_106;
  wire Gain1_out1_1_n_107;
  wire Gain1_out1_1_n_108;
  wire Gain1_out1_1_n_109;
  wire Gain1_out1_1_n_110;
  wire Gain1_out1_1_n_111;
  wire Gain1_out1_1_n_112;
  wire Gain1_out1_1_n_113;
  wire Gain1_out1_1_n_114;
  wire Gain1_out1_1_n_115;
  wire Gain1_out1_1_n_116;
  wire Gain1_out1_1_n_117;
  wire Gain1_out1_1_n_118;
  wire Gain1_out1_1_n_119;
  wire Gain1_out1_1_n_120;
  wire Gain1_out1_1_n_121;
  wire Gain1_out1_1_n_122;
  wire Gain1_out1_1_n_123;
  wire Gain1_out1_1_n_124;
  wire Gain1_out1_1_n_125;
  wire Gain1_out1_1_n_126;
  wire Gain1_out1_1_n_127;
  wire Gain1_out1_1_n_128;
  wire Gain1_out1_1_n_129;
  wire Gain1_out1_1_n_130;
  wire Gain1_out1_1_n_131;
  wire Gain1_out1_1_n_132;
  wire Gain1_out1_1_n_133;
  wire Gain1_out1_1_n_134;
  wire Gain1_out1_1_n_135;
  wire Gain1_out1_1_n_136;
  wire Gain1_out1_1_n_137;
  wire Gain1_out1_1_n_138;
  wire Gain1_out1_1_n_139;
  wire Gain1_out1_1_n_140;
  wire Gain1_out1_1_n_141;
  wire Gain1_out1_1_n_142;
  wire Gain1_out1_1_n_143;
  wire Gain1_out1_1_n_144;
  wire Gain1_out1_1_n_145;
  wire Gain1_out1_1_n_146;
  wire Gain1_out1_1_n_147;
  wire Gain1_out1_1_n_148;
  wire Gain1_out1_1_n_149;
  wire Gain1_out1_1_n_150;
  wire Gain1_out1_1_n_151;
  wire Gain1_out1_1_n_152;
  wire Gain1_out1_1_n_153;
  wire Gain1_out1_1_n_24;
  wire Gain1_out1_1_n_25;
  wire Gain1_out1_1_n_26;
  wire Gain1_out1_1_n_27;
  wire Gain1_out1_1_n_28;
  wire Gain1_out1_1_n_29;
  wire Gain1_out1_1_n_30;
  wire Gain1_out1_1_n_31;
  wire Gain1_out1_1_n_32;
  wire Gain1_out1_1_n_33;
  wire Gain1_out1_1_n_34;
  wire Gain1_out1_1_n_35;
  wire Gain1_out1_1_n_36;
  wire Gain1_out1_1_n_37;
  wire Gain1_out1_1_n_38;
  wire Gain1_out1_1_n_39;
  wire Gain1_out1_1_n_40;
  wire Gain1_out1_1_n_41;
  wire Gain1_out1_1_n_42;
  wire Gain1_out1_1_n_43;
  wire Gain1_out1_1_n_44;
  wire Gain1_out1_1_n_45;
  wire Gain1_out1_1_n_46;
  wire Gain1_out1_1_n_47;
  wire Gain1_out1_1_n_48;
  wire Gain1_out1_1_n_49;
  wire Gain1_out1_1_n_50;
  wire Gain1_out1_1_n_51;
  wire Gain1_out1_1_n_52;
  wire Gain1_out1_1_n_53;
  wire Gain1_out1_1_n_58;
  wire Gain1_out1_1_n_59;
  wire Gain1_out1_1_n_60;
  wire Gain1_out1_1_n_61;
  wire Gain1_out1_1_n_62;
  wire Gain1_out1_1_n_63;
  wire Gain1_out1_1_n_64;
  wire Gain1_out1_1_n_65;
  wire Gain1_out1_1_n_66;
  wire Gain1_out1_1_n_67;
  wire Gain1_out1_1_n_68;
  wire Gain1_out1_1_n_69;
  wire Gain1_out1_1_n_70;
  wire Gain1_out1_1_n_71;
  wire Gain1_out1_1_n_72;
  wire Gain1_out1_1_n_73;
  wire Gain1_out1_1_n_74;
  wire Gain1_out1_1_n_75;
  wire Gain1_out1_1_n_76;
  wire Gain1_out1_1_n_77;
  wire Gain1_out1_1_n_78;
  wire Gain1_out1_1_n_79;
  wire Gain1_out1_1_n_80;
  wire Gain1_out1_1_n_81;
  wire Gain1_out1_1_n_82;
  wire Gain1_out1_1_n_83;
  wire Gain1_out1_1_n_84;
  wire Gain1_out1_1_n_85;
  wire Gain1_out1_1_n_86;
  wire Gain1_out1_1_n_87;
  wire Gain1_out1_1_n_88;
  wire Gain1_out1_1_n_89;
  wire Gain1_out1_1_n_90;
  wire Gain1_out1_1_n_91;
  wire Gain1_out1_1_n_92;
  wire Gain1_out1_1_n_93;
  wire Gain1_out1_1_n_94;
  wire Gain1_out1_1_n_95;
  wire Gain1_out1_1_n_96;
  wire Gain1_out1_1_n_97;
  wire Gain1_out1_1_n_98;
  wire Gain1_out1_1_n_99;
  wire IPCORE_CLK;
  wire [1:0]O;
  wire \Out_tmp_reg[0] ;
  wire \Out_tmp_reg[7] ;
  wire [0:0]P;
  wire [3:0]Product1_out1_i_20;
  wire [3:0]Product1_out1_i_21;
  wire \Product_out1_1_reg[0]__1 ;
  wire [11:0]Q;
  wire [3:0]S;
  wire [31:0]Sum2_out1_1;
  wire Sum2_out1_carry__0_n_0;
  wire Sum2_out1_carry__0_n_1;
  wire Sum2_out1_carry__0_n_2;
  wire Sum2_out1_carry__0_n_3;
  wire Sum2_out1_carry__0_n_4;
  wire Sum2_out1_carry__0_n_5;
  wire Sum2_out1_carry__0_n_6;
  wire Sum2_out1_carry__0_n_7;
  wire Sum2_out1_carry__1_n_0;
  wire Sum2_out1_carry__1_n_1;
  wire Sum2_out1_carry__1_n_2;
  wire Sum2_out1_carry__1_n_3;
  wire Sum2_out1_carry__1_n_4;
  wire Sum2_out1_carry__1_n_5;
  wire Sum2_out1_carry__1_n_6;
  wire Sum2_out1_carry__1_n_7;
  wire Sum2_out1_carry__2_n_0;
  wire Sum2_out1_carry__2_n_1;
  wire Sum2_out1_carry__2_n_2;
  wire Sum2_out1_carry__2_n_3;
  wire Sum2_out1_carry__2_n_4;
  wire Sum2_out1_carry__2_n_5;
  wire Sum2_out1_carry__2_n_6;
  wire Sum2_out1_carry__2_n_7;
  wire Sum2_out1_carry__3_n_0;
  wire Sum2_out1_carry__3_n_1;
  wire Sum2_out1_carry__3_n_2;
  wire Sum2_out1_carry__3_n_3;
  wire Sum2_out1_carry__3_n_4;
  wire Sum2_out1_carry__3_n_5;
  wire Sum2_out1_carry__3_n_6;
  wire Sum2_out1_carry__3_n_7;
  wire Sum2_out1_carry__4_n_0;
  wire Sum2_out1_carry__4_n_1;
  wire Sum2_out1_carry__4_n_2;
  wire Sum2_out1_carry__4_n_3;
  wire Sum2_out1_carry__4_n_4;
  wire Sum2_out1_carry__4_n_5;
  wire Sum2_out1_carry__4_n_6;
  wire Sum2_out1_carry__4_n_7;
  wire Sum2_out1_carry__5_n_0;
  wire Sum2_out1_carry__5_n_1;
  wire Sum2_out1_carry__5_n_2;
  wire Sum2_out1_carry__5_n_3;
  wire Sum2_out1_carry__5_n_4;
  wire Sum2_out1_carry__5_n_5;
  wire Sum2_out1_carry__5_n_6;
  wire Sum2_out1_carry__5_n_7;
  wire Sum2_out1_carry__6_n_0;
  wire Sum2_out1_carry__6_n_1;
  wire Sum2_out1_carry__6_n_2;
  wire Sum2_out1_carry__6_n_3;
  wire Sum2_out1_carry__6_n_5;
  wire Sum2_out1_carry__6_n_6;
  wire Sum2_out1_carry__6_n_7;
  wire Sum2_out1_carry_n_0;
  wire Sum2_out1_carry_n_1;
  wire Sum2_out1_carry_n_2;
  wire Sum2_out1_carry_n_3;
  wire Sum2_out1_carry_n_4;
  wire Sum2_out1_carry_n_5;
  wire Sum2_out1_carry_n_6;
  wire Sum2_out1_carry_n_7;
  wire \delayMatch_reg_reg[1]_0 ;
  wire [0:0]\in_rsvd_1_reg[31] ;
  wire p_0_in;
  wire [31:0]\read_reg_Out2[31]_i_4 ;
  wire stateControl_2;
  wire u_Step_Size_Adaptor1_n_15;
  wire u_Step_Size_Adaptor1_n_16;
  wire u_Step_Size_Adaptor1_n_17;
  wire u_Step_Size_Adaptor1_n_18;
  wire u_Step_Size_Adaptor1_n_21;
  wire u_Step_Size_Adaptor1_n_54;
  wire u_Step_Size_Adaptor1_n_55;
  wire u_Step_Size_Adaptor1_n_56;
  wire u_Step_Size_Adaptor1_n_57;
  wire u_Step_Size_Adaptor1_n_58;
  wire u_Step_Size_Adaptor1_n_59;
  wire u_Step_Size_Adaptor1_n_60;
  wire u_Step_Size_Adaptor1_n_61;
  wire u_Step_Size_Adaptor1_n_62;
  wire u_Step_Size_Adaptor1_n_63;
  wire u_Step_Size_Adaptor1_n_64;
  wire u_Step_Size_Adaptor1_n_65;
  wire u_Step_Size_Adaptor1_n_66;
  wire u_Step_Size_Adaptor1_n_67;
  wire u_Step_Size_Adaptor1_n_68;
  wire u_Step_Size_Adaptor1_n_69;
  wire u_Step_Size_Adaptor1_n_70;
  wire u_Step_Size_Adaptor1_n_71;
  wire u_Step_Size_Adaptor1_n_72;
  wire u_Step_Size_Adaptor1_n_73;
  wire u_Step_Size_Adaptor1_n_74;
  wire u_Step_Size_Adaptor1_n_75;
  wire u_Step_Size_Adaptor1_n_76;
  wire u_Step_Size_Adaptor1_n_77;
  wire u_Step_Size_Adaptor1_n_78;
  wire u_Step_Size_Adaptor1_n_79;
  wire u_Step_Size_Adaptor1_n_80;
  wire u_Step_Size_Adaptor1_n_81;
  wire u_Step_Size_Adaptor1_n_82;
  wire [30:0]wr_din;
  wire NLW_Gain1_out1_1_CARRYCASCOUT_UNCONNECTED;
  wire NLW_Gain1_out1_1_MULTSIGNOUT_UNCONNECTED;
  wire NLW_Gain1_out1_1_OVERFLOW_UNCONNECTED;
  wire NLW_Gain1_out1_1_PATTERNBDETECT_UNCONNECTED;
  wire NLW_Gain1_out1_1_PATTERNDETECT_UNCONNECTED;
  wire NLW_Gain1_out1_1_UNDERFLOW_UNCONNECTED;
  wire [17:0]NLW_Gain1_out1_1_BCOUT_UNCONNECTED;
  wire [3:0]NLW_Gain1_out1_1_CARRYOUT_UNCONNECTED;
  wire NLW_Gain1_out1_1__0_CARRYCASCOUT_UNCONNECTED;
  wire NLW_Gain1_out1_1__0_MULTSIGNOUT_UNCONNECTED;
  wire NLW_Gain1_out1_1__0_OVERFLOW_UNCONNECTED;
  wire NLW_Gain1_out1_1__0_PATTERNBDETECT_UNCONNECTED;
  wire NLW_Gain1_out1_1__0_PATTERNDETECT_UNCONNECTED;
  wire NLW_Gain1_out1_1__0_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_Gain1_out1_1__0_ACOUT_UNCONNECTED;
  wire [17:0]NLW_Gain1_out1_1__0_BCOUT_UNCONNECTED;
  wire [3:0]NLW_Gain1_out1_1__0_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_Gain1_out1_1__0_PCOUT_UNCONNECTED;

  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[0]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry_n_7),
        .O(Sum2_out1_1[0]));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[10]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__1_n_5),
        .O(Sum2_out1_1[10]));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[11]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__1_n_4),
        .O(Sum2_out1_1[11]));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[12]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__2_n_7),
        .O(Sum2_out1_1[12]));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[13]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__2_n_6),
        .O(Sum2_out1_1[13]));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[14]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__2_n_5),
        .O(Sum2_out1_1[14]));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[15]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__2_n_4),
        .O(Sum2_out1_1[15]));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[16]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__3_n_7),
        .O(Sum2_out1_1[16]));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[17]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__3_n_6),
        .O(Sum2_out1_1[17]));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[18]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__3_n_5),
        .O(Sum2_out1_1[18]));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[19]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__3_n_4),
        .O(Sum2_out1_1[19]));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[1]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry_n_6),
        .O(Sum2_out1_1[1]));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[20]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__4_n_7),
        .O(Sum2_out1_1[20]));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[21]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__4_n_6),
        .O(Sum2_out1_1[21]));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[22]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__4_n_5),
        .O(Sum2_out1_1[22]));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[23]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__4_n_4),
        .O(Sum2_out1_1[23]));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[24]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__5_n_7),
        .O(Sum2_out1_1[24]));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[25]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__5_n_6),
        .O(Sum2_out1_1[25]));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[26]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__5_n_5),
        .O(Sum2_out1_1[26]));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[27]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__5_n_4),
        .O(Sum2_out1_1[27]));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[28]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__6_n_7),
        .O(Sum2_out1_1[28]));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[29]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__6_n_6),
        .O(Sum2_out1_1[29]));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[2]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry_n_5),
        .O(Sum2_out1_1[2]));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[30]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__6_n_5),
        .O(Sum2_out1_1[30]));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \Delay_out1[31]_i_2 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .O(Sum2_out1_1[31]));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[3]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry_n_4),
        .O(Sum2_out1_1[3]));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[4]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__0_n_7),
        .O(Sum2_out1_1[4]));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[5]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__0_n_6),
        .O(Sum2_out1_1[5]));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[6]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__0_n_5),
        .O(Sum2_out1_1[6]));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[7]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__0_n_4),
        .O(Sum2_out1_1[7]));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[8]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__1_n_7),
        .O(Sum2_out1_1[8]));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \Delay_out1[9]_i_1 
       (.I0(u_Step_Size_Adaptor1_n_54),
        .I1(p_0_in),
        .I2(Sum2_out1_carry__1_n_6),
        .O(Sum2_out1_1[9]));
  FDCE \Delay_out1_reg[0] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[0]),
        .Q(Delay_out1[0]));
  FDCE \Delay_out1_reg[10] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[10]),
        .Q(Delay_out1[10]));
  FDCE \Delay_out1_reg[11] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[11]),
        .Q(Delay_out1[11]));
  FDCE \Delay_out1_reg[12] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[12]),
        .Q(Delay_out1[12]));
  FDCE \Delay_out1_reg[13] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[13]),
        .Q(Delay_out1[13]));
  FDCE \Delay_out1_reg[14] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[14]),
        .Q(Delay_out1[14]));
  FDCE \Delay_out1_reg[15] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[15]),
        .Q(Delay_out1[15]));
  FDCE \Delay_out1_reg[16] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[16]),
        .Q(Delay_out1[16]));
  FDCE \Delay_out1_reg[17] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[17]),
        .Q(Delay_out1[17]));
  FDCE \Delay_out1_reg[18] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[18]),
        .Q(Delay_out1[18]));
  FDCE \Delay_out1_reg[19] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[19]),
        .Q(Delay_out1[19]));
  FDCE \Delay_out1_reg[1] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[1]),
        .Q(Delay_out1[1]));
  FDCE \Delay_out1_reg[20] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[20]),
        .Q(Delay_out1[20]));
  FDCE \Delay_out1_reg[21] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[21]),
        .Q(Delay_out1[21]));
  FDCE \Delay_out1_reg[22] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[22]),
        .Q(Delay_out1[22]));
  FDCE \Delay_out1_reg[23] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[23]),
        .Q(Delay_out1[23]));
  FDCE \Delay_out1_reg[24] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[24]),
        .Q(Delay_out1[24]));
  FDCE \Delay_out1_reg[25] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[25]),
        .Q(Delay_out1[25]));
  FDCE \Delay_out1_reg[26] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[26]),
        .Q(Delay_out1[26]));
  FDCE \Delay_out1_reg[27] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[27]),
        .Q(Delay_out1[27]));
  FDCE \Delay_out1_reg[28] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[28]),
        .Q(Delay_out1[28]));
  FDCE \Delay_out1_reg[29] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[29]),
        .Q(Delay_out1[29]));
  FDCE \Delay_out1_reg[2] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[2]),
        .Q(Delay_out1[2]));
  FDCE \Delay_out1_reg[30] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[30]),
        .Q(Delay_out1[30]));
  FDCE \Delay_out1_reg[31] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[31]),
        .Q(Delay_out1[31]));
  FDCE \Delay_out1_reg[3] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[3]),
        .Q(Delay_out1[3]));
  FDCE \Delay_out1_reg[4] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[4]),
        .Q(Delay_out1[4]));
  FDCE \Delay_out1_reg[5] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[5]),
        .Q(Delay_out1[5]));
  FDCE \Delay_out1_reg[6] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[6]),
        .Q(Delay_out1[6]));
  FDCE \Delay_out1_reg[7] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[7]),
        .Q(Delay_out1[7]));
  FDCE \Delay_out1_reg[8] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[8]),
        .Q(Delay_out1[8]));
  FDCE \Delay_out1_reg[9] 
       (.C(IPCORE_CLK),
        .CE(\Delay_out1_reg[0]_0 ),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(Sum2_out1_1[9]),
        .Q(Delay_out1[9]));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-13 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(0),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    Gain1_out1_1
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT({Gain1_out1_1_n_24,Gain1_out1_1_n_25,Gain1_out1_1_n_26,Gain1_out1_1_n_27,Gain1_out1_1_n_28,Gain1_out1_1_n_29,Gain1_out1_1_n_30,Gain1_out1_1_n_31,Gain1_out1_1_n_32,Gain1_out1_1_n_33,Gain1_out1_1_n_34,Gain1_out1_1_n_35,Gain1_out1_1_n_36,Gain1_out1_1_n_37,Gain1_out1_1_n_38,Gain1_out1_1_n_39,Gain1_out1_1_n_40,Gain1_out1_1_n_41,Gain1_out1_1_n_42,Gain1_out1_1_n_43,Gain1_out1_1_n_44,Gain1_out1_1_n_45,Gain1_out1_1_n_46,Gain1_out1_1_n_47,Gain1_out1_1_n_48,Gain1_out1_1_n_49,Gain1_out1_1_n_50,Gain1_out1_1_n_51,Gain1_out1_1_n_52,Gain1_out1_1_n_53}),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,Delay_out1[16:0]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_Gain1_out1_1_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_Gain1_out1_1_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_Gain1_out1_1_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(1'b0),
        .CLK(1'b0),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_Gain1_out1_1_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_Gain1_out1_1_OVERFLOW_UNCONNECTED),
        .P({Gain1_out1_1_n_58,Gain1_out1_1_n_59,Gain1_out1_1_n_60,Gain1_out1_1_n_61,Gain1_out1_1_n_62,Gain1_out1_1_n_63,Gain1_out1_1_n_64,Gain1_out1_1_n_65,Gain1_out1_1_n_66,Gain1_out1_1_n_67,Gain1_out1_1_n_68,Gain1_out1_1_n_69,Gain1_out1_1_n_70,Gain1_out1_1_n_71,Gain1_out1_1_n_72,Gain1_out1_1_n_73,Gain1_out1_1_n_74,Gain1_out1_1_n_75,Gain1_out1_1_n_76,Gain1_out1_1_n_77,Gain1_out1_1_n_78,Gain1_out1_1_n_79,Gain1_out1_1_n_80,Gain1_out1_1_n_81,Gain1_out1_1_n_82,Gain1_out1_1_n_83,Gain1_out1_1_n_84,Gain1_out1_1_n_85,Gain1_out1_1_n_86,Gain1_out1_1_n_87,Gain1_out1_1_n_88,Gain1_out1_1_n_89,Gain1_out1_1_n_90,Gain1_out1_1_n_91,Gain1_out1_1_n_92,Gain1_out1_1_n_93,Gain1_out1_1_n_94,Gain1_out1_1_n_95,Gain1_out1_1_n_96,Gain1_out1_1_n_97,Gain1_out1_1_n_98,Gain1_out1_1_n_99,Gain1_out1_1_n_100,Gain1_out1_1_n_101,Gain1_out1_1_n_102,Gain1_out1_1_n_103,Gain1_out1_1_n_104,Gain1_out1_1_n_105}),
        .PATTERNBDETECT(NLW_Gain1_out1_1_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_Gain1_out1_1_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({Gain1_out1_1_n_106,Gain1_out1_1_n_107,Gain1_out1_1_n_108,Gain1_out1_1_n_109,Gain1_out1_1_n_110,Gain1_out1_1_n_111,Gain1_out1_1_n_112,Gain1_out1_1_n_113,Gain1_out1_1_n_114,Gain1_out1_1_n_115,Gain1_out1_1_n_116,Gain1_out1_1_n_117,Gain1_out1_1_n_118,Gain1_out1_1_n_119,Gain1_out1_1_n_120,Gain1_out1_1_n_121,Gain1_out1_1_n_122,Gain1_out1_1_n_123,Gain1_out1_1_n_124,Gain1_out1_1_n_125,Gain1_out1_1_n_126,Gain1_out1_1_n_127,Gain1_out1_1_n_128,Gain1_out1_1_n_129,Gain1_out1_1_n_130,Gain1_out1_1_n_131,Gain1_out1_1_n_132,Gain1_out1_1_n_133,Gain1_out1_1_n_134,Gain1_out1_1_n_135,Gain1_out1_1_n_136,Gain1_out1_1_n_137,Gain1_out1_1_n_138,Gain1_out1_1_n_139,Gain1_out1_1_n_140,Gain1_out1_1_n_141,Gain1_out1_1_n_142,Gain1_out1_1_n_143,Gain1_out1_1_n_144,Gain1_out1_1_n_145,Gain1_out1_1_n_146,Gain1_out1_1_n_147,Gain1_out1_1_n_148,Gain1_out1_1_n_149,Gain1_out1_1_n_150,Gain1_out1_1_n_151,Gain1_out1_1_n_152,Gain1_out1_1_n_153}),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_Gain1_out1_1_UNDERFLOW_UNCONNECTED));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-13 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("CASCADE"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(0),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    Gain1_out1_1__0
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACIN({Gain1_out1_1_n_24,Gain1_out1_1_n_25,Gain1_out1_1_n_26,Gain1_out1_1_n_27,Gain1_out1_1_n_28,Gain1_out1_1_n_29,Gain1_out1_1_n_30,Gain1_out1_1_n_31,Gain1_out1_1_n_32,Gain1_out1_1_n_33,Gain1_out1_1_n_34,Gain1_out1_1_n_35,Gain1_out1_1_n_36,Gain1_out1_1_n_37,Gain1_out1_1_n_38,Gain1_out1_1_n_39,Gain1_out1_1_n_40,Gain1_out1_1_n_41,Gain1_out1_1_n_42,Gain1_out1_1_n_43,Gain1_out1_1_n_44,Gain1_out1_1_n_45,Gain1_out1_1_n_46,Gain1_out1_1_n_47,Gain1_out1_1_n_48,Gain1_out1_1_n_49,Gain1_out1_1_n_50,Gain1_out1_1_n_51,Gain1_out1_1_n_52,Gain1_out1_1_n_53}),
        .ACOUT(NLW_Gain1_out1_1__0_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({Delay_out1[31],Delay_out1[31],Delay_out1[31],Delay_out1[31:17]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_Gain1_out1_1__0_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_Gain1_out1_1__0_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_Gain1_out1_1__0_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(1'b0),
        .CLK(1'b0),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_Gain1_out1_1__0_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b1,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_Gain1_out1_1__0_OVERFLOW_UNCONNECTED),
        .P({Gain1_out1_1__0_n_58,Gain1_out1_1__0_n_59,Gain1_out1_1__0_n_60,Gain1_out1_1__0_n_61,Gain1_out1_1__0_n_62,Gain1_out1_1__0_n_63,Gain1_out1_1__0_n_64,Gain1_out1_1__0_n_65,Gain1_out1_1__0_n_66,Gain1_out1_1__0_n_67,Gain1_out1_1__0_n_68,Gain1_out1_1__0_n_69,P,Gain1_out1_1__2,Gain1_out1_1__0_n_103,Gain1_out1_1__0_n_104,Gain1_out1_1__0_n_105}),
        .PATTERNBDETECT(NLW_Gain1_out1_1__0_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_Gain1_out1_1__0_PATTERNDETECT_UNCONNECTED),
        .PCIN({Gain1_out1_1_n_106,Gain1_out1_1_n_107,Gain1_out1_1_n_108,Gain1_out1_1_n_109,Gain1_out1_1_n_110,Gain1_out1_1_n_111,Gain1_out1_1_n_112,Gain1_out1_1_n_113,Gain1_out1_1_n_114,Gain1_out1_1_n_115,Gain1_out1_1_n_116,Gain1_out1_1_n_117,Gain1_out1_1_n_118,Gain1_out1_1_n_119,Gain1_out1_1_n_120,Gain1_out1_1_n_121,Gain1_out1_1_n_122,Gain1_out1_1_n_123,Gain1_out1_1_n_124,Gain1_out1_1_n_125,Gain1_out1_1_n_126,Gain1_out1_1_n_127,Gain1_out1_1_n_128,Gain1_out1_1_n_129,Gain1_out1_1_n_130,Gain1_out1_1_n_131,Gain1_out1_1_n_132,Gain1_out1_1_n_133,Gain1_out1_1_n_134,Gain1_out1_1_n_135,Gain1_out1_1_n_136,Gain1_out1_1_n_137,Gain1_out1_1_n_138,Gain1_out1_1_n_139,Gain1_out1_1_n_140,Gain1_out1_1_n_141,Gain1_out1_1_n_142,Gain1_out1_1_n_143,Gain1_out1_1_n_144,Gain1_out1_1_n_145,Gain1_out1_1_n_146,Gain1_out1_1_n_147,Gain1_out1_1_n_148,Gain1_out1_1_n_149,Gain1_out1_1_n_150,Gain1_out1_1_n_151,Gain1_out1_1_n_152,Gain1_out1_1_n_153}),
        .PCOUT(NLW_Gain1_out1_1__0_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_Gain1_out1_1__0_UNDERFLOW_UNCONNECTED));
  CARRY4 Sum2_out1_carry
       (.CI(1'b0),
        .CO({Sum2_out1_carry_n_0,Sum2_out1_carry_n_1,Sum2_out1_carry_n_2,Sum2_out1_carry_n_3}),
        .CYINIT(1'b0),
        .DI(\read_reg_Out2[31]_i_4 [3:0]),
        .O({Sum2_out1_carry_n_4,Sum2_out1_carry_n_5,Sum2_out1_carry_n_6,Sum2_out1_carry_n_7}),
        .S({u_Step_Size_Adaptor1_n_55,u_Step_Size_Adaptor1_n_56,u_Step_Size_Adaptor1_n_57,u_Step_Size_Adaptor1_n_58}));
  CARRY4 Sum2_out1_carry__0
       (.CI(Sum2_out1_carry_n_0),
        .CO({Sum2_out1_carry__0_n_0,Sum2_out1_carry__0_n_1,Sum2_out1_carry__0_n_2,Sum2_out1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(\read_reg_Out2[31]_i_4 [7:4]),
        .O({Sum2_out1_carry__0_n_4,Sum2_out1_carry__0_n_5,Sum2_out1_carry__0_n_6,Sum2_out1_carry__0_n_7}),
        .S({u_Step_Size_Adaptor1_n_59,u_Step_Size_Adaptor1_n_60,u_Step_Size_Adaptor1_n_61,u_Step_Size_Adaptor1_n_62}));
  CARRY4 Sum2_out1_carry__1
       (.CI(Sum2_out1_carry__0_n_0),
        .CO({Sum2_out1_carry__1_n_0,Sum2_out1_carry__1_n_1,Sum2_out1_carry__1_n_2,Sum2_out1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(\read_reg_Out2[31]_i_4 [11:8]),
        .O({Sum2_out1_carry__1_n_4,Sum2_out1_carry__1_n_5,Sum2_out1_carry__1_n_6,Sum2_out1_carry__1_n_7}),
        .S({u_Step_Size_Adaptor1_n_63,u_Step_Size_Adaptor1_n_64,u_Step_Size_Adaptor1_n_65,u_Step_Size_Adaptor1_n_66}));
  CARRY4 Sum2_out1_carry__2
       (.CI(Sum2_out1_carry__1_n_0),
        .CO({Sum2_out1_carry__2_n_0,Sum2_out1_carry__2_n_1,Sum2_out1_carry__2_n_2,Sum2_out1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(\read_reg_Out2[31]_i_4 [15:12]),
        .O({Sum2_out1_carry__2_n_4,Sum2_out1_carry__2_n_5,Sum2_out1_carry__2_n_6,Sum2_out1_carry__2_n_7}),
        .S({u_Step_Size_Adaptor1_n_67,u_Step_Size_Adaptor1_n_68,u_Step_Size_Adaptor1_n_69,u_Step_Size_Adaptor1_n_70}));
  CARRY4 Sum2_out1_carry__3
       (.CI(Sum2_out1_carry__2_n_0),
        .CO({Sum2_out1_carry__3_n_0,Sum2_out1_carry__3_n_1,Sum2_out1_carry__3_n_2,Sum2_out1_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(\read_reg_Out2[31]_i_4 [19:16]),
        .O({Sum2_out1_carry__3_n_4,Sum2_out1_carry__3_n_5,Sum2_out1_carry__3_n_6,Sum2_out1_carry__3_n_7}),
        .S({u_Step_Size_Adaptor1_n_71,u_Step_Size_Adaptor1_n_72,u_Step_Size_Adaptor1_n_73,u_Step_Size_Adaptor1_n_74}));
  CARRY4 Sum2_out1_carry__4
       (.CI(Sum2_out1_carry__3_n_0),
        .CO({Sum2_out1_carry__4_n_0,Sum2_out1_carry__4_n_1,Sum2_out1_carry__4_n_2,Sum2_out1_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(\read_reg_Out2[31]_i_4 [23:20]),
        .O({Sum2_out1_carry__4_n_4,Sum2_out1_carry__4_n_5,Sum2_out1_carry__4_n_6,Sum2_out1_carry__4_n_7}),
        .S({u_Step_Size_Adaptor1_n_75,u_Step_Size_Adaptor1_n_76,u_Step_Size_Adaptor1_n_77,u_Step_Size_Adaptor1_n_78}));
  CARRY4 Sum2_out1_carry__5
       (.CI(Sum2_out1_carry__4_n_0),
        .CO({Sum2_out1_carry__5_n_0,Sum2_out1_carry__5_n_1,Sum2_out1_carry__5_n_2,Sum2_out1_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI(\read_reg_Out2[31]_i_4 [27:24]),
        .O({Sum2_out1_carry__5_n_4,Sum2_out1_carry__5_n_5,Sum2_out1_carry__5_n_6,Sum2_out1_carry__5_n_7}),
        .S({u_Step_Size_Adaptor1_n_79,u_Step_Size_Adaptor1_n_80,u_Step_Size_Adaptor1_n_81,u_Step_Size_Adaptor1_n_82}));
  CARRY4 Sum2_out1_carry__6
       (.CI(Sum2_out1_carry__5_n_0),
        .CO({Sum2_out1_carry__6_n_0,Sum2_out1_carry__6_n_1,Sum2_out1_carry__6_n_2,Sum2_out1_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({u_Step_Size_Adaptor1_n_21,\read_reg_Out2[31]_i_4 [30:28]}),
        .O({p_0_in,Sum2_out1_carry__6_n_5,Sum2_out1_carry__6_n_6,Sum2_out1_carry__6_n_7}),
        .S({u_Step_Size_Adaptor1_n_15,u_Step_Size_Adaptor1_n_16,u_Step_Size_Adaptor1_n_17,u_Step_Size_Adaptor1_n_18}));
  FDCE \delayMatch_reg_reg[1] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1 ),
        .D(\delayMatch_reg_reg[1]_0 ),
        .Q(stateControl_2));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_0_5_i_2
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[21]),
        .O(wr_din[1]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_0_5_i_3
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[20]),
        .O(wr_din[0]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_0_5_i_4
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[23]),
        .O(wr_din[3]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_0_5_i_5
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[22]),
        .O(wr_din[2]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_0_5_i_6
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[25]),
        .O(wr_din[5]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_0_5_i_7
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[24]),
        .O(wr_din[4]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_12_17_i_1
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[33]),
        .O(wr_din[13]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_12_17_i_2
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[32]),
        .O(wr_din[12]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_12_17_i_3
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[35]),
        .O(wr_din[15]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_12_17_i_4
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[34]),
        .O(wr_din[14]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_12_17_i_5
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[37]),
        .O(wr_din[17]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_12_17_i_6
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[36]),
        .O(wr_din[16]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_18_23_i_1
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[39]),
        .O(wr_din[19]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_18_23_i_2
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[38]),
        .O(wr_din[18]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_18_23_i_3
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[41]),
        .O(wr_din[21]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_18_23_i_4
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[40]),
        .O(wr_din[20]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_18_23_i_5
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[43]),
        .O(wr_din[23]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_18_23_i_6
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[42]),
        .O(wr_din[22]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_24_29_i_1
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[45]),
        .O(wr_din[25]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_24_29_i_2
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[44]),
        .O(wr_din[24]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_24_29_i_3
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[47]),
        .O(wr_din[27]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_24_29_i_4
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[46]),
        .O(wr_din[26]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_24_29_i_5
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[49]),
        .O(wr_din[29]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_24_29_i_6
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[48]),
        .O(wr_din[28]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_30_31_i_1
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[50]),
        .O(wr_din[30]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_6_11_i_1
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[27]),
        .O(wr_din[7]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_6_11_i_2
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[26]),
        .O(wr_din[6]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_6_11_i_3
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[29]),
        .O(wr_din[9]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_6_11_i_4
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[28]),
        .O(wr_din[8]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_6_11_i_5
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[31]),
        .O(wr_din[11]));
  LUT3 #(
    .INIT(8'hD4)) 
    ram_reg_0_3_6_11_i_6
       (.I0(P),
        .I1(Gain1_out1_1__2[51]),
        .I2(Gain1_out1_1__2[30]),
        .O(wr_din[10]));
  design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_src_Step_Size_Adaptor1 u_Step_Size_Adaptor1
       (.A(A),
        .CO(u_Step_Size_Adaptor1_n_54),
        .D(D),
        .DI({u_Step_Size_Adaptor1_n_21,\read_reg_Out2[31]_i_4 [30:28]}),
        .\Delay_out1_reg[31] (Sum2_out1_carry__6_n_0),
        .E(E),
        .Gain1_out1_1__0({u_Step_Size_Adaptor1_n_15,u_Step_Size_Adaptor1_n_16,u_Step_Size_Adaptor1_n_17,u_Step_Size_Adaptor1_n_18}),
        .Gain1_out1_1__0_0({u_Step_Size_Adaptor1_n_55,u_Step_Size_Adaptor1_n_56,u_Step_Size_Adaptor1_n_57,u_Step_Size_Adaptor1_n_58}),
        .Gain1_out1_1__0_1({u_Step_Size_Adaptor1_n_59,u_Step_Size_Adaptor1_n_60,u_Step_Size_Adaptor1_n_61,u_Step_Size_Adaptor1_n_62}),
        .Gain1_out1_1__0_2({u_Step_Size_Adaptor1_n_63,u_Step_Size_Adaptor1_n_64,u_Step_Size_Adaptor1_n_65,u_Step_Size_Adaptor1_n_66}),
        .Gain1_out1_1__0_3({u_Step_Size_Adaptor1_n_67,u_Step_Size_Adaptor1_n_68,u_Step_Size_Adaptor1_n_69,u_Step_Size_Adaptor1_n_70}),
        .Gain1_out1_1__0_4({u_Step_Size_Adaptor1_n_71,u_Step_Size_Adaptor1_n_72,u_Step_Size_Adaptor1_n_73,u_Step_Size_Adaptor1_n_74}),
        .Gain1_out1_1__0_5({u_Step_Size_Adaptor1_n_75,u_Step_Size_Adaptor1_n_76,u_Step_Size_Adaptor1_n_77,u_Step_Size_Adaptor1_n_78}),
        .Gain1_out1_1__0_6({u_Step_Size_Adaptor1_n_79,u_Step_Size_Adaptor1_n_80,u_Step_Size_Adaptor1_n_81,u_Step_Size_Adaptor1_n_82}),
        .IPCORE_CLK(IPCORE_CLK),
        .O(O),
        .\Out_tmp_reg[0] (\Out_tmp_reg[0] ),
        .\Out_tmp_reg[7] (\Out_tmp_reg[7] ),
        .P({P,Gain1_out1_1__2}),
        .Product1_out1_i_20_0(Product1_out1_i_20),
        .Product1_out1_i_21_0(Product1_out1_i_21),
        .\Product_out1_1_reg[0]__1_0 (\Product_out1_1_reg[0]__1 ),
        .Product_out1_carry_0(\delayMatch_reg_reg[1]_0 ),
        .Q(Q),
        .S(S),
        .\in_rsvd_1_reg[31]_0 (\in_rsvd_1_reg[31] ),
        .\read_reg_Out2[31]_i_4_0 ({\read_reg_Out2[31]_i_4 [31],\read_reg_Out2[31]_i_4 [27:0]}));
endmodule

(* ORIG_REF_NAME = "ADPCMDeco_ip_src_Step_Size_Adaptor1" *) 
module design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_src_Step_Size_Adaptor1
   (Q,
    \in_rsvd_1_reg[31]_0 ,
    O,
    Gain1_out1_1__0,
    \Out_tmp_reg[0] ,
    \Out_tmp_reg[7] ,
    DI,
    \read_reg_Out2[31]_i_4_0 ,
    CO,
    Gain1_out1_1__0_0,
    Gain1_out1_1__0_1,
    Gain1_out1_1__0_2,
    Gain1_out1_1__0_3,
    Gain1_out1_1__0_4,
    Gain1_out1_1__0_5,
    Gain1_out1_1__0_6,
    E,
    IPCORE_CLK,
    \Product_out1_1_reg[0]__1_0 ,
    A,
    D,
    Product1_out1_i_20_0,
    Product1_out1_i_21_0,
    S,
    Product_out1_carry_0,
    P,
    \Delay_out1_reg[31] );
  output [11:0]Q;
  output [0:0]\in_rsvd_1_reg[31]_0 ;
  output [1:0]O;
  output [3:0]Gain1_out1_1__0;
  output \Out_tmp_reg[0] ;
  output \Out_tmp_reg[7] ;
  output [3:0]DI;
  output [28:0]\read_reg_Out2[31]_i_4_0 ;
  output [0:0]CO;
  output [3:0]Gain1_out1_1__0_0;
  output [3:0]Gain1_out1_1__0_1;
  output [3:0]Gain1_out1_1__0_2;
  output [3:0]Gain1_out1_1__0_3;
  output [3:0]Gain1_out1_1__0_4;
  output [3:0]Gain1_out1_1__0_5;
  output [3:0]Gain1_out1_1__0_6;
  input [0:0]E;
  input IPCORE_CLK;
  input \Product_out1_1_reg[0]__1_0 ;
  input [1:0]A;
  input [11:0]D;
  input [3:0]Product1_out1_i_20_0;
  input [3:0]Product1_out1_i_21_0;
  input [3:0]S;
  input Product_out1_carry_0;
  input [32:0]P;
  input [0:0]\Delay_out1_reg[31] ;

  wire [1:0]A;
  wire [0:0]CO;
  wire [11:0]D;
  wire [3:0]DI;
  wire Delay1_ctrl_delay_out;
  wire [16:1]Delay1_out1;
  wire [0:0]\Delay_out1_reg[31] ;
  wire [0:0]E;
  wire [3:0]Gain1_out1_1__0;
  wire [3:0]Gain1_out1_1__0_0;
  wire [3:0]Gain1_out1_1__0_1;
  wire [3:0]Gain1_out1_1__0_2;
  wire [3:0]Gain1_out1_1__0_3;
  wire [3:0]Gain1_out1_1__0_4;
  wire [3:0]Gain1_out1_1__0_5;
  wire [3:0]Gain1_out1_1__0_6;
  wire IPCORE_CLK;
  wire [1:0]O;
  wire \Out_tmp_reg[0] ;
  wire \Out_tmp_reg[7] ;
  wire [32:0]P;
  wire [31:31]Product1_out1_1;
  wire [31:0]Product1_out1_10;
  wire Product1_out1_118_out;
  wire Product1_out1_11__0;
  wire Product1_out1__0_i_10_n_0;
  wire Product1_out1__0_i_11_n_0;
  wire Product1_out1__0_i_12_n_0;
  wire Product1_out1__0_i_13_n_0;
  wire Product1_out1__0_i_14_n_0;
  wire Product1_out1__0_i_15_n_0;
  wire Product1_out1__0_i_1_n_0;
  wire Product1_out1__0_i_2_n_0;
  wire Product1_out1__0_i_3_n_0;
  wire Product1_out1__0_i_4_n_0;
  wire Product1_out1__0_i_5_n_0;
  wire Product1_out1__0_i_6_n_0;
  wire Product1_out1__0_i_7_n_0;
  wire Product1_out1__0_i_8_n_0;
  wire Product1_out1__0_i_9_n_0;
  wire Product1_out1__0_n_103;
  wire Product1_out1__0_n_104;
  wire Product1_out1__0_n_105;
  wire Product1_out1__0_n_58;
  wire Product1_out1__0_n_59;
  wire Product1_out1__0_n_60;
  wire Product1_out1__0_n_61;
  wire Product1_out1__0_n_62;
  wire Product1_out1__0_n_63;
  wire Product1_out1__0_n_64;
  wire Product1_out1__0_n_65;
  wire Product1_out1__0_n_66;
  wire Product1_out1__0_n_67;
  wire Product1_out1__0_n_69;
  wire Product1_out1__0_n_70;
  wire Product1_out1_i_11_n_0;
  wire Product1_out1_i_12_n_0;
  wire Product1_out1_i_15_n_0;
  wire Product1_out1_i_17_n_0;
  wire [3:0]Product1_out1_i_20_0;
  wire [3:0]Product1_out1_i_21_0;
  wire Product1_out1_i_3_n_0;
  wire Product1_out1_i_4_n_0;
  wire Product1_out1_i_7_n_0;
  wire Product1_out1_i_8_n_0;
  wire Product1_out1_n_105;
  wire Product1_out1_n_106;
  wire Product1_out1_n_107;
  wire Product1_out1_n_108;
  wire Product1_out1_n_109;
  wire Product1_out1_n_110;
  wire Product1_out1_n_111;
  wire Product1_out1_n_112;
  wire Product1_out1_n_113;
  wire Product1_out1_n_114;
  wire Product1_out1_n_115;
  wire Product1_out1_n_116;
  wire Product1_out1_n_117;
  wire Product1_out1_n_118;
  wire Product1_out1_n_119;
  wire Product1_out1_n_120;
  wire Product1_out1_n_121;
  wire Product1_out1_n_122;
  wire Product1_out1_n_123;
  wire Product1_out1_n_124;
  wire Product1_out1_n_125;
  wire Product1_out1_n_126;
  wire Product1_out1_n_127;
  wire Product1_out1_n_128;
  wire Product1_out1_n_129;
  wire Product1_out1_n_130;
  wire Product1_out1_n_131;
  wire Product1_out1_n_132;
  wire Product1_out1_n_133;
  wire Product1_out1_n_134;
  wire Product1_out1_n_135;
  wire Product1_out1_n_136;
  wire Product1_out1_n_137;
  wire Product1_out1_n_138;
  wire Product1_out1_n_139;
  wire Product1_out1_n_140;
  wire Product1_out1_n_141;
  wire Product1_out1_n_142;
  wire Product1_out1_n_143;
  wire Product1_out1_n_144;
  wire Product1_out1_n_145;
  wire Product1_out1_n_146;
  wire Product1_out1_n_147;
  wire Product1_out1_n_148;
  wire Product1_out1_n_149;
  wire Product1_out1_n_150;
  wire Product1_out1_n_151;
  wire Product1_out1_n_152;
  wire Product1_out1_n_153;
  wire Product1_out1_n_24;
  wire Product1_out1_n_25;
  wire Product1_out1_n_26;
  wire Product1_out1_n_27;
  wire Product1_out1_n_28;
  wire Product1_out1_n_29;
  wire Product1_out1_n_30;
  wire Product1_out1_n_31;
  wire Product1_out1_n_32;
  wire Product1_out1_n_33;
  wire Product1_out1_n_34;
  wire Product1_out1_n_35;
  wire Product1_out1_n_36;
  wire Product1_out1_n_37;
  wire Product1_out1_n_38;
  wire Product1_out1_n_39;
  wire Product1_out1_n_40;
  wire Product1_out1_n_41;
  wire Product1_out1_n_42;
  wire Product1_out1_n_43;
  wire Product1_out1_n_44;
  wire Product1_out1_n_45;
  wire Product1_out1_n_46;
  wire Product1_out1_n_47;
  wire Product1_out1_n_48;
  wire Product1_out1_n_49;
  wire Product1_out1_n_50;
  wire Product1_out1_n_51;
  wire Product1_out1_n_52;
  wire Product1_out1_n_53;
  wire Product1_out1_n_58;
  wire Product1_out1_n_59;
  wire Product1_out1_n_60;
  wire Product1_out1_n_61;
  wire Product1_out1_n_62;
  wire Product1_out1_n_63;
  wire Product1_out1_n_64;
  wire Product1_out1_n_65;
  wire Product1_out1_n_66;
  wire Product1_out1_n_67;
  wire Product1_out1_n_68;
  wire Product1_out1_n_69;
  wire Product1_out1_n_70;
  wire Product1_out1_n_71;
  wire Product1_out1_n_72;
  wire Product1_out1_n_73;
  wire Product1_out1_n_74;
  wire Product1_out1_n_75;
  wire Product1_out1_n_76;
  wire Product1_out1_n_77;
  wire Product1_out1_n_78;
  wire Product1_out1_n_79;
  wire Product1_out1_n_80;
  wire Product1_out1_n_81;
  wire Product1_out1_n_82;
  wire Product1_out1_n_83;
  wire Product1_out1_n_84;
  wire Product1_out1_n_85;
  wire Product1_out1_n_86;
  wire Product1_out1_n_87;
  wire Product1_out1_n_88;
  wire [62:20]Product_out1_1_reg;
  wire \Product_out1_1_reg[0]__1_0 ;
  wire \Product_out1_1_reg[0]__1_n_0 ;
  wire \Product_out1_1_reg[10]__1_n_0 ;
  wire \Product_out1_1_reg[11]__1_n_0 ;
  wire \Product_out1_1_reg[12]__1_n_0 ;
  wire \Product_out1_1_reg[13]__1_n_0 ;
  wire \Product_out1_1_reg[14]__1_n_0 ;
  wire \Product_out1_1_reg[15]__1_n_0 ;
  wire \Product_out1_1_reg[16]__1_n_0 ;
  wire \Product_out1_1_reg[1]__1_n_0 ;
  wire \Product_out1_1_reg[2]__1_n_0 ;
  wire \Product_out1_1_reg[3]__1_n_0 ;
  wire \Product_out1_1_reg[4]__1_n_0 ;
  wire \Product_out1_1_reg[5]__1_n_0 ;
  wire \Product_out1_1_reg[6]__1_n_0 ;
  wire \Product_out1_1_reg[7]__1_n_0 ;
  wire \Product_out1_1_reg[8]__1_n_0 ;
  wire \Product_out1_1_reg[9]__1_n_0 ;
  wire \Product_out1_1_reg_n_0_[0] ;
  wire \Product_out1_1_reg_n_0_[10] ;
  wire \Product_out1_1_reg_n_0_[11] ;
  wire \Product_out1_1_reg_n_0_[12] ;
  wire \Product_out1_1_reg_n_0_[13] ;
  wire \Product_out1_1_reg_n_0_[14] ;
  wire \Product_out1_1_reg_n_0_[15] ;
  wire \Product_out1_1_reg_n_0_[16] ;
  wire \Product_out1_1_reg_n_0_[1] ;
  wire \Product_out1_1_reg_n_0_[2] ;
  wire \Product_out1_1_reg_n_0_[3] ;
  wire \Product_out1_1_reg_n_0_[4] ;
  wire \Product_out1_1_reg_n_0_[5] ;
  wire \Product_out1_1_reg_n_0_[6] ;
  wire \Product_out1_1_reg_n_0_[7] ;
  wire \Product_out1_1_reg_n_0_[8] ;
  wire \Product_out1_1_reg_n_0_[9] ;
  wire [31:0]Product_out1_20;
  wire Product_out1_2112_out;
  wire Product_out1_21__0;
  wire Product_out1__0_n_100;
  wire Product_out1__0_n_101;
  wire Product_out1__0_n_102;
  wire Product_out1__0_n_103;
  wire Product_out1__0_n_104;
  wire Product_out1__0_n_105;
  wire Product_out1__0_n_58;
  wire Product_out1__0_n_59;
  wire Product_out1__0_n_60;
  wire Product_out1__0_n_61;
  wire Product_out1__0_n_62;
  wire Product_out1__0_n_63;
  wire Product_out1__0_n_64;
  wire Product_out1__0_n_65;
  wire Product_out1__0_n_66;
  wire Product_out1__0_n_67;
  wire Product_out1__0_n_68;
  wire Product_out1__0_n_69;
  wire Product_out1__0_n_70;
  wire Product_out1__0_n_71;
  wire Product_out1__0_n_72;
  wire Product_out1__0_n_73;
  wire Product_out1__0_n_74;
  wire Product_out1__0_n_75;
  wire Product_out1__0_n_76;
  wire Product_out1__0_n_77;
  wire Product_out1__0_n_78;
  wire Product_out1__0_n_79;
  wire Product_out1__0_n_80;
  wire Product_out1__0_n_81;
  wire Product_out1__0_n_82;
  wire Product_out1__0_n_83;
  wire Product_out1__0_n_84;
  wire Product_out1__0_n_85;
  wire Product_out1__0_n_86;
  wire Product_out1__0_n_87;
  wire Product_out1__0_n_88;
  wire Product_out1__0_n_89;
  wire Product_out1__0_n_90;
  wire Product_out1__0_n_91;
  wire Product_out1__0_n_92;
  wire Product_out1__0_n_93;
  wire Product_out1__0_n_94;
  wire Product_out1__0_n_95;
  wire Product_out1__0_n_96;
  wire Product_out1__0_n_97;
  wire Product_out1__0_n_98;
  wire Product_out1__0_n_99;
  wire Product_out1__1_n_100;
  wire Product_out1__1_n_101;
  wire Product_out1__1_n_102;
  wire Product_out1__1_n_103;
  wire Product_out1__1_n_104;
  wire Product_out1__1_n_105;
  wire Product_out1__1_n_106;
  wire Product_out1__1_n_107;
  wire Product_out1__1_n_108;
  wire Product_out1__1_n_109;
  wire Product_out1__1_n_110;
  wire Product_out1__1_n_111;
  wire Product_out1__1_n_112;
  wire Product_out1__1_n_113;
  wire Product_out1__1_n_114;
  wire Product_out1__1_n_115;
  wire Product_out1__1_n_116;
  wire Product_out1__1_n_117;
  wire Product_out1__1_n_118;
  wire Product_out1__1_n_119;
  wire Product_out1__1_n_120;
  wire Product_out1__1_n_121;
  wire Product_out1__1_n_122;
  wire Product_out1__1_n_123;
  wire Product_out1__1_n_124;
  wire Product_out1__1_n_125;
  wire Product_out1__1_n_126;
  wire Product_out1__1_n_127;
  wire Product_out1__1_n_128;
  wire Product_out1__1_n_129;
  wire Product_out1__1_n_130;
  wire Product_out1__1_n_131;
  wire Product_out1__1_n_132;
  wire Product_out1__1_n_133;
  wire Product_out1__1_n_134;
  wire Product_out1__1_n_135;
  wire Product_out1__1_n_136;
  wire Product_out1__1_n_137;
  wire Product_out1__1_n_138;
  wire Product_out1__1_n_139;
  wire Product_out1__1_n_140;
  wire Product_out1__1_n_141;
  wire Product_out1__1_n_142;
  wire Product_out1__1_n_143;
  wire Product_out1__1_n_144;
  wire Product_out1__1_n_145;
  wire Product_out1__1_n_146;
  wire Product_out1__1_n_147;
  wire Product_out1__1_n_148;
  wire Product_out1__1_n_149;
  wire Product_out1__1_n_150;
  wire Product_out1__1_n_151;
  wire Product_out1__1_n_152;
  wire Product_out1__1_n_153;
  wire Product_out1__1_n_24;
  wire Product_out1__1_n_25;
  wire Product_out1__1_n_26;
  wire Product_out1__1_n_27;
  wire Product_out1__1_n_28;
  wire Product_out1__1_n_29;
  wire Product_out1__1_n_30;
  wire Product_out1__1_n_31;
  wire Product_out1__1_n_32;
  wire Product_out1__1_n_33;
  wire Product_out1__1_n_34;
  wire Product_out1__1_n_35;
  wire Product_out1__1_n_36;
  wire Product_out1__1_n_37;
  wire Product_out1__1_n_38;
  wire Product_out1__1_n_39;
  wire Product_out1__1_n_40;
  wire Product_out1__1_n_41;
  wire Product_out1__1_n_42;
  wire Product_out1__1_n_43;
  wire Product_out1__1_n_44;
  wire Product_out1__1_n_45;
  wire Product_out1__1_n_46;
  wire Product_out1__1_n_47;
  wire Product_out1__1_n_48;
  wire Product_out1__1_n_49;
  wire Product_out1__1_n_50;
  wire Product_out1__1_n_51;
  wire Product_out1__1_n_52;
  wire Product_out1__1_n_53;
  wire Product_out1__1_n_58;
  wire Product_out1__1_n_59;
  wire Product_out1__1_n_60;
  wire Product_out1__1_n_61;
  wire Product_out1__1_n_62;
  wire Product_out1__1_n_63;
  wire Product_out1__1_n_64;
  wire Product_out1__1_n_65;
  wire Product_out1__1_n_66;
  wire Product_out1__1_n_67;
  wire Product_out1__1_n_68;
  wire Product_out1__1_n_69;
  wire Product_out1__1_n_70;
  wire Product_out1__1_n_71;
  wire Product_out1__1_n_72;
  wire Product_out1__1_n_73;
  wire Product_out1__1_n_74;
  wire Product_out1__1_n_75;
  wire Product_out1__1_n_76;
  wire Product_out1__1_n_77;
  wire Product_out1__1_n_78;
  wire Product_out1__1_n_79;
  wire Product_out1__1_n_80;
  wire Product_out1__1_n_81;
  wire Product_out1__1_n_82;
  wire Product_out1__1_n_83;
  wire Product_out1__1_n_84;
  wire Product_out1__1_n_85;
  wire Product_out1__1_n_86;
  wire Product_out1__1_n_87;
  wire Product_out1__1_n_88;
  wire Product_out1__1_n_89;
  wire Product_out1__1_n_90;
  wire Product_out1__1_n_91;
  wire Product_out1__1_n_92;
  wire Product_out1__1_n_93;
  wire Product_out1__1_n_94;
  wire Product_out1__1_n_95;
  wire Product_out1__1_n_96;
  wire Product_out1__1_n_97;
  wire Product_out1__1_n_98;
  wire Product_out1__1_n_99;
  wire Product_out1__2_n_100;
  wire Product_out1__2_n_101;
  wire Product_out1__2_n_102;
  wire Product_out1__2_n_103;
  wire Product_out1__2_n_104;
  wire Product_out1__2_n_105;
  wire Product_out1__2_n_58;
  wire Product_out1__2_n_59;
  wire Product_out1__2_n_60;
  wire Product_out1__2_n_61;
  wire Product_out1__2_n_62;
  wire Product_out1__2_n_63;
  wire Product_out1__2_n_64;
  wire Product_out1__2_n_65;
  wire Product_out1__2_n_66;
  wire Product_out1__2_n_67;
  wire Product_out1__2_n_68;
  wire Product_out1__2_n_69;
  wire Product_out1__2_n_70;
  wire Product_out1__2_n_71;
  wire Product_out1__2_n_72;
  wire Product_out1__2_n_73;
  wire Product_out1__2_n_74;
  wire Product_out1__2_n_75;
  wire Product_out1__2_n_76;
  wire Product_out1__2_n_77;
  wire Product_out1__2_n_78;
  wire Product_out1__2_n_79;
  wire Product_out1__2_n_80;
  wire Product_out1__2_n_81;
  wire Product_out1__2_n_82;
  wire Product_out1__2_n_83;
  wire Product_out1__2_n_84;
  wire Product_out1__2_n_85;
  wire Product_out1__2_n_86;
  wire Product_out1__2_n_87;
  wire Product_out1__2_n_88;
  wire Product_out1__2_n_89;
  wire Product_out1__2_n_90;
  wire Product_out1__2_n_91;
  wire Product_out1__2_n_92;
  wire Product_out1__2_n_93;
  wire Product_out1__2_n_94;
  wire Product_out1__2_n_95;
  wire Product_out1__2_n_96;
  wire Product_out1__2_n_97;
  wire Product_out1__2_n_98;
  wire Product_out1__2_n_99;
  wire Product_out1_carry_0;
  wire Product_out1_carry__0_i_1_n_0;
  wire Product_out1_carry__0_i_2_n_0;
  wire Product_out1_carry__0_i_3_n_0;
  wire Product_out1_carry__0_i_4_n_0;
  wire Product_out1_carry__0_i_5_n_0;
  wire Product_out1_carry__0_i_6_n_0;
  wire Product_out1_carry__0_i_7_n_0;
  wire Product_out1_carry__0_i_8_n_0;
  wire Product_out1_carry__0_n_0;
  wire Product_out1_carry__0_n_1;
  wire Product_out1_carry__0_n_2;
  wire Product_out1_carry__0_n_3;
  wire Product_out1_carry__10_i_1_n_0;
  wire Product_out1_carry__10_i_2_n_0;
  wire Product_out1_carry__10_i_3_n_0;
  wire Product_out1_carry__10_i_4_n_0;
  wire Product_out1_carry__10_i_5_n_0;
  wire Product_out1_carry__10_i_6_n_0;
  wire Product_out1_carry__10_i_7_n_0;
  wire Product_out1_carry__10_n_1;
  wire Product_out1_carry__10_n_2;
  wire Product_out1_carry__10_n_3;
  wire Product_out1_carry__1_i_1_n_0;
  wire Product_out1_carry__1_i_2_n_0;
  wire Product_out1_carry__1_i_3_n_0;
  wire Product_out1_carry__1_i_4_n_0;
  wire Product_out1_carry__1_i_5_n_0;
  wire Product_out1_carry__1_i_6_n_0;
  wire Product_out1_carry__1_i_7_n_0;
  wire Product_out1_carry__1_i_8_n_0;
  wire Product_out1_carry__1_n_0;
  wire Product_out1_carry__1_n_1;
  wire Product_out1_carry__1_n_2;
  wire Product_out1_carry__1_n_3;
  wire Product_out1_carry__2_i_1_n_0;
  wire Product_out1_carry__2_i_2_n_0;
  wire Product_out1_carry__2_i_3_n_0;
  wire Product_out1_carry__2_i_4_n_0;
  wire Product_out1_carry__2_i_5_n_0;
  wire Product_out1_carry__2_i_6_n_0;
  wire Product_out1_carry__2_i_7_n_0;
  wire Product_out1_carry__2_i_8_n_0;
  wire Product_out1_carry__2_n_0;
  wire Product_out1_carry__2_n_1;
  wire Product_out1_carry__2_n_2;
  wire Product_out1_carry__2_n_3;
  wire Product_out1_carry__3_i_1_n_0;
  wire Product_out1_carry__3_i_2_n_0;
  wire Product_out1_carry__3_i_3_n_0;
  wire Product_out1_carry__3_i_4_n_0;
  wire Product_out1_carry__3_i_5_n_0;
  wire Product_out1_carry__3_i_6_n_0;
  wire Product_out1_carry__3_i_7_n_0;
  wire Product_out1_carry__3_i_8_n_0;
  wire Product_out1_carry__3_n_0;
  wire Product_out1_carry__3_n_1;
  wire Product_out1_carry__3_n_2;
  wire Product_out1_carry__3_n_3;
  wire Product_out1_carry__4_i_1_n_0;
  wire Product_out1_carry__4_i_2_n_0;
  wire Product_out1_carry__4_i_3_n_0;
  wire Product_out1_carry__4_i_4_n_0;
  wire Product_out1_carry__4_i_5_n_0;
  wire Product_out1_carry__4_i_6_n_0;
  wire Product_out1_carry__4_i_7_n_0;
  wire Product_out1_carry__4_i_8_n_0;
  wire Product_out1_carry__4_n_0;
  wire Product_out1_carry__4_n_1;
  wire Product_out1_carry__4_n_2;
  wire Product_out1_carry__4_n_3;
  wire Product_out1_carry__5_i_1_n_0;
  wire Product_out1_carry__5_i_2_n_0;
  wire Product_out1_carry__5_i_3_n_0;
  wire Product_out1_carry__5_i_4_n_0;
  wire Product_out1_carry__5_i_5_n_0;
  wire Product_out1_carry__5_i_6_n_0;
  wire Product_out1_carry__5_i_7_n_0;
  wire Product_out1_carry__5_i_8_n_0;
  wire Product_out1_carry__5_n_0;
  wire Product_out1_carry__5_n_1;
  wire Product_out1_carry__5_n_2;
  wire Product_out1_carry__5_n_3;
  wire Product_out1_carry__6_i_1_n_0;
  wire Product_out1_carry__6_i_2_n_0;
  wire Product_out1_carry__6_i_3_n_0;
  wire Product_out1_carry__6_i_4_n_0;
  wire Product_out1_carry__6_i_5_n_0;
  wire Product_out1_carry__6_i_6_n_0;
  wire Product_out1_carry__6_i_7_n_0;
  wire Product_out1_carry__6_i_8_n_0;
  wire Product_out1_carry__6_n_0;
  wire Product_out1_carry__6_n_1;
  wire Product_out1_carry__6_n_2;
  wire Product_out1_carry__6_n_3;
  wire Product_out1_carry__7_i_1_n_0;
  wire Product_out1_carry__7_i_2_n_0;
  wire Product_out1_carry__7_i_3_n_0;
  wire Product_out1_carry__7_i_4_n_0;
  wire Product_out1_carry__7_i_5_n_0;
  wire Product_out1_carry__7_i_6_n_0;
  wire Product_out1_carry__7_i_7_n_0;
  wire Product_out1_carry__7_i_8_n_0;
  wire Product_out1_carry__7_n_0;
  wire Product_out1_carry__7_n_1;
  wire Product_out1_carry__7_n_2;
  wire Product_out1_carry__7_n_3;
  wire Product_out1_carry__8_i_1_n_0;
  wire Product_out1_carry__8_i_2_n_0;
  wire Product_out1_carry__8_i_3_n_0;
  wire Product_out1_carry__8_i_4_n_0;
  wire Product_out1_carry__8_i_5_n_0;
  wire Product_out1_carry__8_i_6_n_0;
  wire Product_out1_carry__8_i_7_n_0;
  wire Product_out1_carry__8_i_8_n_0;
  wire Product_out1_carry__8_n_0;
  wire Product_out1_carry__8_n_1;
  wire Product_out1_carry__8_n_2;
  wire Product_out1_carry__8_n_3;
  wire Product_out1_carry__9_i_1_n_0;
  wire Product_out1_carry__9_i_2_n_0;
  wire Product_out1_carry__9_i_3_n_0;
  wire Product_out1_carry__9_i_4_n_0;
  wire Product_out1_carry__9_i_5_n_0;
  wire Product_out1_carry__9_i_6_n_0;
  wire Product_out1_carry__9_i_7_n_0;
  wire Product_out1_carry__9_i_8_n_0;
  wire Product_out1_carry__9_n_0;
  wire Product_out1_carry__9_n_1;
  wire Product_out1_carry__9_n_2;
  wire Product_out1_carry__9_n_3;
  wire Product_out1_carry_i_1_n_0;
  wire Product_out1_carry_i_2_n_0;
  wire Product_out1_carry_i_3_n_0;
  wire Product_out1_carry_i_4_n_0;
  wire Product_out1_carry_i_5_n_0;
  wire Product_out1_carry_i_6_n_0;
  wire Product_out1_carry_n_0;
  wire Product_out1_carry_n_1;
  wire Product_out1_carry_n_2;
  wire Product_out1_carry_n_3;
  wire Product_out1_carry_n_4;
  wire Product_out1_n_100;
  wire Product_out1_n_101;
  wire Product_out1_n_102;
  wire Product_out1_n_103;
  wire Product_out1_n_104;
  wire Product_out1_n_105;
  wire Product_out1_n_106;
  wire Product_out1_n_107;
  wire Product_out1_n_108;
  wire Product_out1_n_109;
  wire Product_out1_n_110;
  wire Product_out1_n_111;
  wire Product_out1_n_112;
  wire Product_out1_n_113;
  wire Product_out1_n_114;
  wire Product_out1_n_115;
  wire Product_out1_n_116;
  wire Product_out1_n_117;
  wire Product_out1_n_118;
  wire Product_out1_n_119;
  wire Product_out1_n_120;
  wire Product_out1_n_121;
  wire Product_out1_n_122;
  wire Product_out1_n_123;
  wire Product_out1_n_124;
  wire Product_out1_n_125;
  wire Product_out1_n_126;
  wire Product_out1_n_127;
  wire Product_out1_n_128;
  wire Product_out1_n_129;
  wire Product_out1_n_130;
  wire Product_out1_n_131;
  wire Product_out1_n_132;
  wire Product_out1_n_133;
  wire Product_out1_n_134;
  wire Product_out1_n_135;
  wire Product_out1_n_136;
  wire Product_out1_n_137;
  wire Product_out1_n_138;
  wire Product_out1_n_139;
  wire Product_out1_n_140;
  wire Product_out1_n_141;
  wire Product_out1_n_142;
  wire Product_out1_n_143;
  wire Product_out1_n_144;
  wire Product_out1_n_145;
  wire Product_out1_n_146;
  wire Product_out1_n_147;
  wire Product_out1_n_148;
  wire Product_out1_n_149;
  wire Product_out1_n_150;
  wire Product_out1_n_151;
  wire Product_out1_n_152;
  wire Product_out1_n_153;
  wire Product_out1_n_58;
  wire Product_out1_n_59;
  wire Product_out1_n_60;
  wire Product_out1_n_61;
  wire Product_out1_n_62;
  wire Product_out1_n_63;
  wire Product_out1_n_64;
  wire Product_out1_n_65;
  wire Product_out1_n_66;
  wire Product_out1_n_67;
  wire Product_out1_n_68;
  wire Product_out1_n_69;
  wire Product_out1_n_70;
  wire Product_out1_n_71;
  wire Product_out1_n_72;
  wire Product_out1_n_73;
  wire Product_out1_n_74;
  wire Product_out1_n_75;
  wire Product_out1_n_76;
  wire Product_out1_n_77;
  wire Product_out1_n_78;
  wire Product_out1_n_79;
  wire Product_out1_n_80;
  wire Product_out1_n_81;
  wire Product_out1_n_82;
  wire Product_out1_n_83;
  wire Product_out1_n_84;
  wire Product_out1_n_85;
  wire Product_out1_n_86;
  wire Product_out1_n_87;
  wire Product_out1_n_88;
  wire Product_out1_n_89;
  wire Product_out1_n_90;
  wire Product_out1_n_91;
  wire Product_out1_n_92;
  wire Product_out1_n_93;
  wire Product_out1_n_94;
  wire Product_out1_n_95;
  wire Product_out1_n_96;
  wire Product_out1_n_97;
  wire Product_out1_n_98;
  wire Product_out1_n_99;
  wire [11:0]Q;
  wire [3:0]S;
  wire [31:0]Saturation_out1;
  wire \Saturation_out1[3]_i_3_n_0 ;
  wire \Saturation_out1[3]_i_4_n_0 ;
  wire \Saturation_out1[3]_i_5_n_0 ;
  wire \Saturation_out1[3]_i_6_n_0 ;
  wire \Saturation_out1[3]_i_7_n_0 ;
  wire \Saturation_out1[3]_i_8_n_0 ;
  wire [31:0]Saturation_out1_1;
  wire Saturation_out1_11;
  wire Saturation_out1_110_in;
  wire Saturation_out1_11_carry__0_i_1_n_0;
  wire Saturation_out1_11_carry__0_i_2_n_0;
  wire Saturation_out1_11_carry__0_i_3_n_0;
  wire Saturation_out1_11_carry__0_i_4_n_0;
  wire Saturation_out1_11_carry__0_i_5_n_0;
  wire Saturation_out1_11_carry__0_i_6_n_0;
  wire Saturation_out1_11_carry__0_n_0;
  wire Saturation_out1_11_carry__0_n_1;
  wire Saturation_out1_11_carry__0_n_2;
  wire Saturation_out1_11_carry__0_n_3;
  wire Saturation_out1_11_carry__1_i_1_n_0;
  wire Saturation_out1_11_carry__1_i_2_n_0;
  wire Saturation_out1_11_carry__1_i_3_n_0;
  wire Saturation_out1_11_carry__1_i_4_n_0;
  wire Saturation_out1_11_carry__1_n_0;
  wire Saturation_out1_11_carry__1_n_1;
  wire Saturation_out1_11_carry__1_n_2;
  wire Saturation_out1_11_carry__1_n_3;
  wire Saturation_out1_11_carry__2_i_2_n_0;
  wire Saturation_out1_11_carry__2_i_3_n_0;
  wire Saturation_out1_11_carry__2_i_4_n_0;
  wire Saturation_out1_11_carry__2_i_5_n_0;
  wire Saturation_out1_11_carry__2_n_1;
  wire Saturation_out1_11_carry__2_n_2;
  wire Saturation_out1_11_carry__2_n_3;
  wire Saturation_out1_11_carry_i_1_n_0;
  wire Saturation_out1_11_carry_i_2_n_0;
  wire Saturation_out1_11_carry_i_3_n_0;
  wire Saturation_out1_11_carry_i_4_n_0;
  wire Saturation_out1_11_carry_i_5_n_0;
  wire Saturation_out1_11_carry_i_6_n_0;
  wire Saturation_out1_11_carry_i_7_n_0;
  wire Saturation_out1_11_carry_i_8_n_0;
  wire Saturation_out1_11_carry_n_0;
  wire Saturation_out1_11_carry_n_1;
  wire Saturation_out1_11_carry_n_2;
  wire Saturation_out1_11_carry_n_3;
  wire \Saturation_out1_11_inferred__0/i__carry__0_n_0 ;
  wire \Saturation_out1_11_inferred__0/i__carry__0_n_1 ;
  wire \Saturation_out1_11_inferred__0/i__carry__0_n_2 ;
  wire \Saturation_out1_11_inferred__0/i__carry__0_n_3 ;
  wire \Saturation_out1_11_inferred__0/i__carry__1_n_0 ;
  wire \Saturation_out1_11_inferred__0/i__carry__1_n_1 ;
  wire \Saturation_out1_11_inferred__0/i__carry__1_n_2 ;
  wire \Saturation_out1_11_inferred__0/i__carry__1_n_3 ;
  wire \Saturation_out1_11_inferred__0/i__carry__2_n_1 ;
  wire \Saturation_out1_11_inferred__0/i__carry__2_n_2 ;
  wire \Saturation_out1_11_inferred__0/i__carry__2_n_3 ;
  wire \Saturation_out1_11_inferred__0/i__carry_n_0 ;
  wire \Saturation_out1_11_inferred__0/i__carry_n_1 ;
  wire \Saturation_out1_11_inferred__0/i__carry_n_2 ;
  wire \Saturation_out1_11_inferred__0/i__carry_n_3 ;
  wire \Saturation_out1_reg[11]_i_2_n_0 ;
  wire \Saturation_out1_reg[11]_i_2_n_1 ;
  wire \Saturation_out1_reg[11]_i_2_n_2 ;
  wire \Saturation_out1_reg[11]_i_2_n_3 ;
  wire \Saturation_out1_reg[15]_i_2_n_0 ;
  wire \Saturation_out1_reg[15]_i_2_n_1 ;
  wire \Saturation_out1_reg[15]_i_2_n_2 ;
  wire \Saturation_out1_reg[15]_i_2_n_3 ;
  wire \Saturation_out1_reg[19]_i_2_n_0 ;
  wire \Saturation_out1_reg[19]_i_2_n_1 ;
  wire \Saturation_out1_reg[19]_i_2_n_2 ;
  wire \Saturation_out1_reg[19]_i_2_n_3 ;
  wire \Saturation_out1_reg[23]_i_2_n_0 ;
  wire \Saturation_out1_reg[23]_i_2_n_1 ;
  wire \Saturation_out1_reg[23]_i_2_n_2 ;
  wire \Saturation_out1_reg[23]_i_2_n_3 ;
  wire \Saturation_out1_reg[27]_i_2_n_0 ;
  wire \Saturation_out1_reg[27]_i_2_n_1 ;
  wire \Saturation_out1_reg[27]_i_2_n_2 ;
  wire \Saturation_out1_reg[27]_i_2_n_3 ;
  wire \Saturation_out1_reg[31]_i_2_n_1 ;
  wire \Saturation_out1_reg[31]_i_2_n_2 ;
  wire \Saturation_out1_reg[31]_i_2_n_3 ;
  wire \Saturation_out1_reg[3]_i_2_n_0 ;
  wire \Saturation_out1_reg[3]_i_2_n_1 ;
  wire \Saturation_out1_reg[3]_i_2_n_2 ;
  wire \Saturation_out1_reg[3]_i_2_n_3 ;
  wire \Saturation_out1_reg[7]_i_2_n_0 ;
  wire \Saturation_out1_reg[7]_i_2_n_1 ;
  wire \Saturation_out1_reg[7]_i_2_n_2 ;
  wire \Saturation_out1_reg[7]_i_2_n_3 ;
  wire Sum1_out1_carry__0_n_0;
  wire Sum1_out1_carry__0_n_1;
  wire Sum1_out1_carry__0_n_2;
  wire Sum1_out1_carry__0_n_3;
  wire Sum1_out1_carry__0_n_4;
  wire Sum1_out1_carry__0_n_5;
  wire Sum1_out1_carry__0_n_6;
  wire Sum1_out1_carry__0_n_7;
  wire Sum1_out1_carry__1_n_1;
  wire Sum1_out1_carry__1_n_2;
  wire Sum1_out1_carry__1_n_3;
  wire Sum1_out1_carry__1_n_5;
  wire Sum1_out1_carry__1_n_6;
  wire Sum1_out1_carry_n_0;
  wire Sum1_out1_carry_n_1;
  wire Sum1_out1_carry_n_2;
  wire Sum1_out1_carry_n_3;
  wire Sum1_out1_carry_n_4;
  wire Sum1_out1_carry_n_5;
  wire Sum1_out1_carry_n_6;
  wire i__carry__0_i_1_n_0;
  wire i__carry__0_i_2_n_0;
  wire i__carry__0_i_3_n_0;
  wire i__carry__0_i_4_n_0;
  wire i__carry__0_i_5_n_0;
  wire i__carry__0_i_6_n_0;
  wire i__carry__0_i_7_n_0;
  wire i__carry__0_i_8_n_0;
  wire i__carry__1_i_1_n_0;
  wire i__carry__1_i_2_n_0;
  wire i__carry__1_i_3_n_0;
  wire i__carry__1_i_4_n_0;
  wire i__carry__1_i_5_n_0;
  wire i__carry__1_i_6_n_0;
  wire i__carry__1_i_7_n_0;
  wire i__carry__1_i_8_n_0;
  wire i__carry__2_i_1_n_0;
  wire i__carry__2_i_2_n_0;
  wire i__carry__2_i_3_n_0;
  wire i__carry__2_i_4_n_0;
  wire i__carry__2_i_5_n_0;
  wire i__carry__2_i_6_n_0;
  wire i__carry__2_i_7_n_0;
  wire i__carry__2_i_8_n_0;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4_n_0;
  wire i__carry_i_5_n_0;
  wire i__carry_i_6_n_0;
  wire i__carry_i_7_n_0;
  wire i__carry_i_8_n_0;
  wire [0:0]\in_rsvd_1_reg[31]_0 ;
  wire p_0_in2_in;
  wire p_10_in;
  wire p_11_in;
  wire p_12_in;
  wire p_13_in;
  wire p_14_in;
  wire p_15_in;
  wire p_16_in;
  wire p_17_in;
  wire p_19_in;
  wire p_19_in0_in;
  wire [31:0]p_1_in;
  wire p_1_in3_in;
  wire p_2_in;
  wire p_2_in4_in;
  wire p_3_in;
  wire p_4_in;
  wire p_5_in;
  wire p_6_in;
  wire p_7_in;
  wire p_8_in;
  wire p_9_in;
  wire [28:0]\read_reg_Out2[31]_i_4_0 ;
  wire \read_reg_Out2[31]_i_5_n_0 ;
  wire \read_reg_Out2[31]_i_6_n_0 ;
  wire \read_reg_Out2[31]_i_7_n_0 ;
  wire \read_reg_Out2[31]_i_8_n_0 ;
  wire \read_reg_Out2[3]_i_3_n_0 ;
  wire \read_reg_Out2[3]_i_4_n_0 ;
  wire \read_reg_Out2[3]_i_5_n_0 ;
  wire \read_reg_Out2[3]_i_6_n_0 ;
  wire \read_reg_Out2[3]_i_7_n_0 ;
  wire \read_reg_Out2[3]_i_8_n_0 ;
  wire \read_reg_Out2_reg[11]_i_2_n_0 ;
  wire \read_reg_Out2_reg[11]_i_2_n_1 ;
  wire \read_reg_Out2_reg[11]_i_2_n_2 ;
  wire \read_reg_Out2_reg[11]_i_2_n_3 ;
  wire \read_reg_Out2_reg[15]_i_2_n_0 ;
  wire \read_reg_Out2_reg[15]_i_2_n_1 ;
  wire \read_reg_Out2_reg[15]_i_2_n_2 ;
  wire \read_reg_Out2_reg[15]_i_2_n_3 ;
  wire \read_reg_Out2_reg[19]_i_2_n_0 ;
  wire \read_reg_Out2_reg[19]_i_2_n_1 ;
  wire \read_reg_Out2_reg[19]_i_2_n_2 ;
  wire \read_reg_Out2_reg[19]_i_2_n_3 ;
  wire \read_reg_Out2_reg[23]_i_2_n_0 ;
  wire \read_reg_Out2_reg[23]_i_2_n_1 ;
  wire \read_reg_Out2_reg[23]_i_2_n_2 ;
  wire \read_reg_Out2_reg[23]_i_2_n_3 ;
  wire \read_reg_Out2_reg[27]_i_2_n_0 ;
  wire \read_reg_Out2_reg[27]_i_2_n_1 ;
  wire \read_reg_Out2_reg[27]_i_2_n_2 ;
  wire \read_reg_Out2_reg[27]_i_2_n_3 ;
  wire \read_reg_Out2_reg[31]_i_2_n_1 ;
  wire \read_reg_Out2_reg[31]_i_2_n_2 ;
  wire \read_reg_Out2_reg[31]_i_2_n_3 ;
  wire \read_reg_Out2_reg[3]_i_2_n_0 ;
  wire \read_reg_Out2_reg[3]_i_2_n_1 ;
  wire \read_reg_Out2_reg[3]_i_2_n_2 ;
  wire \read_reg_Out2_reg[3]_i_2_n_3 ;
  wire \read_reg_Out2_reg[7]_i_2_n_0 ;
  wire \read_reg_Out2_reg[7]_i_2_n_1 ;
  wire \read_reg_Out2_reg[7]_i_2_n_2 ;
  wire \read_reg_Out2_reg[7]_i_2_n_3 ;
  wire [3:1]\NLW_Delay_out1_reg[31]_i_3_CO_UNCONNECTED ;
  wire [3:0]\NLW_Delay_out1_reg[31]_i_3_O_UNCONNECTED ;
  wire NLW_Product1_out1_CARRYCASCOUT_UNCONNECTED;
  wire NLW_Product1_out1_MULTSIGNOUT_UNCONNECTED;
  wire NLW_Product1_out1_OVERFLOW_UNCONNECTED;
  wire NLW_Product1_out1_PATTERNBDETECT_UNCONNECTED;
  wire NLW_Product1_out1_PATTERNDETECT_UNCONNECTED;
  wire NLW_Product1_out1_UNDERFLOW_UNCONNECTED;
  wire [17:0]NLW_Product1_out1_BCOUT_UNCONNECTED;
  wire [3:0]NLW_Product1_out1_CARRYOUT_UNCONNECTED;
  wire NLW_Product1_out1__0_CARRYCASCOUT_UNCONNECTED;
  wire NLW_Product1_out1__0_MULTSIGNOUT_UNCONNECTED;
  wire NLW_Product1_out1__0_OVERFLOW_UNCONNECTED;
  wire NLW_Product1_out1__0_PATTERNBDETECT_UNCONNECTED;
  wire NLW_Product1_out1__0_PATTERNDETECT_UNCONNECTED;
  wire NLW_Product1_out1__0_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_Product1_out1__0_ACOUT_UNCONNECTED;
  wire [17:0]NLW_Product1_out1__0_BCOUT_UNCONNECTED;
  wire [3:0]NLW_Product1_out1__0_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_Product1_out1__0_PCOUT_UNCONNECTED;
  wire NLW_Product_out1_CARRYCASCOUT_UNCONNECTED;
  wire NLW_Product_out1_MULTSIGNOUT_UNCONNECTED;
  wire NLW_Product_out1_OVERFLOW_UNCONNECTED;
  wire NLW_Product_out1_PATTERNBDETECT_UNCONNECTED;
  wire NLW_Product_out1_PATTERNDETECT_UNCONNECTED;
  wire NLW_Product_out1_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_Product_out1_ACOUT_UNCONNECTED;
  wire [17:0]NLW_Product_out1_BCOUT_UNCONNECTED;
  wire [3:0]NLW_Product_out1_CARRYOUT_UNCONNECTED;
  wire NLW_Product_out1__0_CARRYCASCOUT_UNCONNECTED;
  wire NLW_Product_out1__0_MULTSIGNOUT_UNCONNECTED;
  wire NLW_Product_out1__0_OVERFLOW_UNCONNECTED;
  wire NLW_Product_out1__0_PATTERNBDETECT_UNCONNECTED;
  wire NLW_Product_out1__0_PATTERNDETECT_UNCONNECTED;
  wire NLW_Product_out1__0_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_Product_out1__0_ACOUT_UNCONNECTED;
  wire [17:0]NLW_Product_out1__0_BCOUT_UNCONNECTED;
  wire [3:0]NLW_Product_out1__0_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_Product_out1__0_PCOUT_UNCONNECTED;
  wire NLW_Product_out1__1_CARRYCASCOUT_UNCONNECTED;
  wire NLW_Product_out1__1_MULTSIGNOUT_UNCONNECTED;
  wire NLW_Product_out1__1_OVERFLOW_UNCONNECTED;
  wire NLW_Product_out1__1_PATTERNBDETECT_UNCONNECTED;
  wire NLW_Product_out1__1_PATTERNDETECT_UNCONNECTED;
  wire NLW_Product_out1__1_UNDERFLOW_UNCONNECTED;
  wire [17:0]NLW_Product_out1__1_BCOUT_UNCONNECTED;
  wire [3:0]NLW_Product_out1__1_CARRYOUT_UNCONNECTED;
  wire NLW_Product_out1__2_CARRYCASCOUT_UNCONNECTED;
  wire NLW_Product_out1__2_MULTSIGNOUT_UNCONNECTED;
  wire NLW_Product_out1__2_OVERFLOW_UNCONNECTED;
  wire NLW_Product_out1__2_PATTERNBDETECT_UNCONNECTED;
  wire NLW_Product_out1__2_PATTERNDETECT_UNCONNECTED;
  wire NLW_Product_out1__2_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_Product_out1__2_ACOUT_UNCONNECTED;
  wire [17:0]NLW_Product_out1__2_BCOUT_UNCONNECTED;
  wire [3:0]NLW_Product_out1__2_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_Product_out1__2_PCOUT_UNCONNECTED;
  wire [3:3]NLW_Product_out1_carry__10_CO_UNCONNECTED;
  wire [3:0]NLW_Saturation_out1_11_carry_O_UNCONNECTED;
  wire [3:0]NLW_Saturation_out1_11_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_Saturation_out1_11_carry__1_O_UNCONNECTED;
  wire [3:0]NLW_Saturation_out1_11_carry__2_O_UNCONNECTED;
  wire [3:0]\NLW_Saturation_out1_11_inferred__0/i__carry_O_UNCONNECTED ;
  wire [3:0]\NLW_Saturation_out1_11_inferred__0/i__carry__0_O_UNCONNECTED ;
  wire [3:0]\NLW_Saturation_out1_11_inferred__0/i__carry__1_O_UNCONNECTED ;
  wire [3:0]\NLW_Saturation_out1_11_inferred__0/i__carry__2_O_UNCONNECTED ;
  wire [3:3]\NLW_Saturation_out1_reg[31]_i_2_CO_UNCONNECTED ;
  wire [0:0]NLW_Sum1_out1_carry_O_UNCONNECTED;
  wire [3:3]\NLW_read_reg_Out2_reg[31]_i_2_CO_UNCONNECTED ;

  FDCE Delay1_ctrl_delay_out_reg
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(E),
        .Q(Delay1_ctrl_delay_out));
  CARRY4 \Delay_out1_reg[31]_i_3 
       (.CI(\Delay_out1_reg[31] ),
        .CO({\NLW_Delay_out1_reg[31]_i_3_CO_UNCONNECTED [3:1],CO}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_Delay_out1_reg[31]_i_3_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-13 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(0),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    Product1_out1
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,A[1],1'b0,A[0],1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT({Product1_out1_n_24,Product1_out1_n_25,Product1_out1_n_26,Product1_out1_n_27,Product1_out1_n_28,Product1_out1_n_29,Product1_out1_n_30,Product1_out1_n_31,Product1_out1_n_32,Product1_out1_n_33,Product1_out1_n_34,Product1_out1_n_35,Product1_out1_n_36,Product1_out1_n_37,Product1_out1_n_38,Product1_out1_n_39,Product1_out1_n_40,Product1_out1_n_41,Product1_out1_n_42,Product1_out1_n_43,Product1_out1_n_44,Product1_out1_n_45,Product1_out1_n_46,Product1_out1_n_47,Product1_out1_n_48,Product1_out1_n_49,Product1_out1_n_50,Product1_out1_n_51,Product1_out1_n_52,Product1_out1_n_53}),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,Delay1_out1[16:15],Product1_out1_i_3_n_0,Product1_out1_i_4_n_0,Delay1_out1[12:11],Product1_out1_i_7_n_0,Product1_out1_i_8_n_0,Delay1_out1[8:7],Product1_out1_i_11_n_0,Product1_out1_i_12_n_0,Delay1_out1[4:3],Product1_out1_i_15_n_0,Delay1_out1[1],Product1_out1_i_17_n_0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_Product1_out1_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_Product1_out1_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_Product1_out1_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(1'b0),
        .CLK(1'b0),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_Product1_out1_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_Product1_out1_OVERFLOW_UNCONNECTED),
        .P({Product1_out1_n_58,Product1_out1_n_59,Product1_out1_n_60,Product1_out1_n_61,Product1_out1_n_62,Product1_out1_n_63,Product1_out1_n_64,Product1_out1_n_65,Product1_out1_n_66,Product1_out1_n_67,Product1_out1_n_68,Product1_out1_n_69,Product1_out1_n_70,Product1_out1_n_71,Product1_out1_n_72,Product1_out1_n_73,Product1_out1_n_74,Product1_out1_n_75,Product1_out1_n_76,Product1_out1_n_77,Product1_out1_n_78,Product1_out1_n_79,Product1_out1_n_80,Product1_out1_n_81,Product1_out1_n_82,Product1_out1_n_83,Product1_out1_n_84,Product1_out1_n_85,Product1_out1_n_86,Product1_out1_n_87,Product1_out1_n_88,p_2_in,p_3_in,p_4_in,p_5_in,p_6_in,p_7_in,p_8_in,p_9_in,p_10_in,p_11_in,p_12_in,p_13_in,p_14_in,p_15_in,p_16_in,p_17_in,Product1_out1_n_105}),
        .PATTERNBDETECT(NLW_Product1_out1_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_Product1_out1_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({Product1_out1_n_106,Product1_out1_n_107,Product1_out1_n_108,Product1_out1_n_109,Product1_out1_n_110,Product1_out1_n_111,Product1_out1_n_112,Product1_out1_n_113,Product1_out1_n_114,Product1_out1_n_115,Product1_out1_n_116,Product1_out1_n_117,Product1_out1_n_118,Product1_out1_n_119,Product1_out1_n_120,Product1_out1_n_121,Product1_out1_n_122,Product1_out1_n_123,Product1_out1_n_124,Product1_out1_n_125,Product1_out1_n_126,Product1_out1_n_127,Product1_out1_n_128,Product1_out1_n_129,Product1_out1_n_130,Product1_out1_n_131,Product1_out1_n_132,Product1_out1_n_133,Product1_out1_n_134,Product1_out1_n_135,Product1_out1_n_136,Product1_out1_n_137,Product1_out1_n_138,Product1_out1_n_139,Product1_out1_n_140,Product1_out1_n_141,Product1_out1_n_142,Product1_out1_n_143,Product1_out1_n_144,Product1_out1_n_145,Product1_out1_n_146,Product1_out1_n_147,Product1_out1_n_148,Product1_out1_n_149,Product1_out1_n_150,Product1_out1_n_151,Product1_out1_n_152,Product1_out1_n_153}),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_Product1_out1_UNDERFLOW_UNCONNECTED));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-13 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("CASCADE"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(0),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    Product1_out1__0
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACIN({Product1_out1_n_24,Product1_out1_n_25,Product1_out1_n_26,Product1_out1_n_27,Product1_out1_n_28,Product1_out1_n_29,Product1_out1_n_30,Product1_out1_n_31,Product1_out1_n_32,Product1_out1_n_33,Product1_out1_n_34,Product1_out1_n_35,Product1_out1_n_36,Product1_out1_n_37,Product1_out1_n_38,Product1_out1_n_39,Product1_out1_n_40,Product1_out1_n_41,Product1_out1_n_42,Product1_out1_n_43,Product1_out1_n_44,Product1_out1_n_45,Product1_out1_n_46,Product1_out1_n_47,Product1_out1_n_48,Product1_out1_n_49,Product1_out1_n_50,Product1_out1_n_51,Product1_out1_n_52,Product1_out1_n_53}),
        .ACOUT(NLW_Product1_out1__0_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({Product1_out1__0_i_1_n_0,Product1_out1__0_i_1_n_0,Product1_out1__0_i_1_n_0,Product1_out1__0_i_1_n_0,Product1_out1__0_i_2_n_0,Product1_out1__0_i_3_n_0,Product1_out1__0_i_4_n_0,Product1_out1__0_i_5_n_0,Product1_out1__0_i_6_n_0,Product1_out1__0_i_7_n_0,Product1_out1__0_i_8_n_0,Product1_out1__0_i_9_n_0,Product1_out1__0_i_10_n_0,Product1_out1__0_i_11_n_0,Product1_out1__0_i_12_n_0,Product1_out1__0_i_13_n_0,Product1_out1__0_i_14_n_0,Product1_out1__0_i_15_n_0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_Product1_out1__0_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_Product1_out1__0_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_Product1_out1__0_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(1'b0),
        .CLK(1'b0),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_Product1_out1__0_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b1,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_Product1_out1__0_OVERFLOW_UNCONNECTED),
        .P({Product1_out1__0_n_58,Product1_out1__0_n_59,Product1_out1__0_n_60,Product1_out1__0_n_61,Product1_out1__0_n_62,Product1_out1__0_n_63,Product1_out1__0_n_64,Product1_out1__0_n_65,Product1_out1__0_n_66,Product1_out1__0_n_67,p_19_in,Product1_out1__0_n_69,Product1_out1__0_n_70,p_1_in,Product1_out1__0_n_103,Product1_out1__0_n_104,Product1_out1__0_n_105}),
        .PATTERNBDETECT(NLW_Product1_out1__0_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_Product1_out1__0_PATTERNDETECT_UNCONNECTED),
        .PCIN({Product1_out1_n_106,Product1_out1_n_107,Product1_out1_n_108,Product1_out1_n_109,Product1_out1_n_110,Product1_out1_n_111,Product1_out1_n_112,Product1_out1_n_113,Product1_out1_n_114,Product1_out1_n_115,Product1_out1_n_116,Product1_out1_n_117,Product1_out1_n_118,Product1_out1_n_119,Product1_out1_n_120,Product1_out1_n_121,Product1_out1_n_122,Product1_out1_n_123,Product1_out1_n_124,Product1_out1_n_125,Product1_out1_n_126,Product1_out1_n_127,Product1_out1_n_128,Product1_out1_n_129,Product1_out1_n_130,Product1_out1_n_131,Product1_out1_n_132,Product1_out1_n_133,Product1_out1_n_134,Product1_out1_n_135,Product1_out1_n_136,Product1_out1_n_137,Product1_out1_n_138,Product1_out1_n_139,Product1_out1_n_140,Product1_out1_n_141,Product1_out1_n_142,Product1_out1_n_143,Product1_out1_n_144,Product1_out1_n_145,Product1_out1_n_146,Product1_out1_n_147,Product1_out1_n_148,Product1_out1_n_149,Product1_out1_n_150,Product1_out1_n_151,Product1_out1_n_152,Product1_out1_n_153}),
        .PCOUT(NLW_Product1_out1__0_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_Product1_out1__0_UNDERFLOW_UNCONNECTED));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1__0_i_1
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[31]),
        .O(Product1_out1__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1__0_i_10
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[22]),
        .O(Product1_out1__0_i_10_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1__0_i_11
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[21]),
        .O(Product1_out1__0_i_11_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1__0_i_12
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[20]),
        .O(Product1_out1__0_i_12_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1__0_i_13
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[19]),
        .O(Product1_out1__0_i_13_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1__0_i_14
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[18]),
        .O(Product1_out1__0_i_14_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1__0_i_15
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[17]),
        .O(Product1_out1__0_i_15_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1__0_i_2
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[30]),
        .O(Product1_out1__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1__0_i_3
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[29]),
        .O(Product1_out1__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1__0_i_4
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[28]),
        .O(Product1_out1__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1__0_i_5
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[27]),
        .O(Product1_out1__0_i_5_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1__0_i_6
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[26]),
        .O(Product1_out1__0_i_6_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1__0_i_7
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[25]),
        .O(Product1_out1__0_i_7_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1__0_i_8
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[24]),
        .O(Product1_out1__0_i_8_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1__0_i_9
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[23]),
        .O(Product1_out1__0_i_9_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    Product1_out1_i_1
       (.I0(Saturation_out1[16]),
        .I1(Delay1_ctrl_delay_out),
        .O(Delay1_out1[16]));
  LUT2 #(
    .INIT(4'hB)) 
    Product1_out1_i_10
       (.I0(Saturation_out1[7]),
        .I1(Delay1_ctrl_delay_out),
        .O(Delay1_out1[7]));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1_i_11
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[6]),
        .O(Product1_out1_i_11_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1_i_12
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[5]),
        .O(Product1_out1_i_12_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    Product1_out1_i_13
       (.I0(Saturation_out1[4]),
        .I1(Delay1_ctrl_delay_out),
        .O(Delay1_out1[4]));
  LUT2 #(
    .INIT(4'hB)) 
    Product1_out1_i_14
       (.I0(Saturation_out1[3]),
        .I1(Delay1_ctrl_delay_out),
        .O(Delay1_out1[3]));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1_i_15
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[2]),
        .O(Product1_out1_i_15_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    Product1_out1_i_16
       (.I0(Saturation_out1[1]),
        .I1(Delay1_ctrl_delay_out),
        .O(Delay1_out1[1]));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1_i_17
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[0]),
        .O(Product1_out1_i_17_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    Product1_out1_i_2
       (.I0(Saturation_out1[15]),
        .I1(Delay1_ctrl_delay_out),
        .O(Delay1_out1[15]));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    Product1_out1_i_20
       (.I0(Sum1_out1_carry__0_n_6),
        .I1(Sum1_out1_carry__0_n_4),
        .I2(Sum1_out1_carry__1_n_5),
        .I3(Sum1_out1_carry_n_6),
        .I4(Sum1_out1_carry_n_4),
        .I5(Sum1_out1_carry_n_5),
        .O(\Out_tmp_reg[7] ));
  LUT5 #(
    .INIT(32'hFFFFEFFE)) 
    Product1_out1_i_21
       (.I0(Sum1_out1_carry__0_n_7),
        .I1(Sum1_out1_carry__0_n_5),
        .I2(D[0]),
        .I3(Q[0]),
        .I4(Sum1_out1_carry__1_n_6),
        .O(\Out_tmp_reg[0] ));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1_i_3
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[14]),
        .O(Product1_out1_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1_i_4
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[13]),
        .O(Product1_out1_i_4_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    Product1_out1_i_5
       (.I0(Saturation_out1[12]),
        .I1(Delay1_ctrl_delay_out),
        .O(Delay1_out1[12]));
  LUT2 #(
    .INIT(4'hB)) 
    Product1_out1_i_6
       (.I0(Saturation_out1[11]),
        .I1(Delay1_ctrl_delay_out),
        .O(Delay1_out1[11]));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1_i_7
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[10]),
        .O(Product1_out1_i_7_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product1_out1_i_8
       (.I0(Delay1_ctrl_delay_out),
        .I1(Saturation_out1[9]),
        .O(Product1_out1_i_8_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    Product1_out1_i_9
       (.I0(Saturation_out1[8]),
        .I1(Delay1_ctrl_delay_out),
        .O(Delay1_out1[8]));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-10 {cell *THIS*} {string 15x18 4}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(0),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    Product_out1
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,Saturation_out1[16:0]}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_Product_out1_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({Q[11],Q[11],Q[11],Q,1'b0,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_Product_out1_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_Product_out1_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_Product_out1_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(1'b0),
        .CLK(1'b0),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_Product_out1_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_Product_out1_OVERFLOW_UNCONNECTED),
        .P({Product_out1_n_58,Product_out1_n_59,Product_out1_n_60,Product_out1_n_61,Product_out1_n_62,Product_out1_n_63,Product_out1_n_64,Product_out1_n_65,Product_out1_n_66,Product_out1_n_67,Product_out1_n_68,Product_out1_n_69,Product_out1_n_70,Product_out1_n_71,Product_out1_n_72,Product_out1_n_73,Product_out1_n_74,Product_out1_n_75,Product_out1_n_76,Product_out1_n_77,Product_out1_n_78,Product_out1_n_79,Product_out1_n_80,Product_out1_n_81,Product_out1_n_82,Product_out1_n_83,Product_out1_n_84,Product_out1_n_85,Product_out1_n_86,Product_out1_n_87,Product_out1_n_88,Product_out1_n_89,Product_out1_n_90,Product_out1_n_91,Product_out1_n_92,Product_out1_n_93,Product_out1_n_94,Product_out1_n_95,Product_out1_n_96,Product_out1_n_97,Product_out1_n_98,Product_out1_n_99,Product_out1_n_100,Product_out1_n_101,Product_out1_n_102,Product_out1_n_103,Product_out1_n_104,Product_out1_n_105}),
        .PATTERNBDETECT(NLW_Product_out1_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_Product_out1_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({Product_out1_n_106,Product_out1_n_107,Product_out1_n_108,Product_out1_n_109,Product_out1_n_110,Product_out1_n_111,Product_out1_n_112,Product_out1_n_113,Product_out1_n_114,Product_out1_n_115,Product_out1_n_116,Product_out1_n_117,Product_out1_n_118,Product_out1_n_119,Product_out1_n_120,Product_out1_n_121,Product_out1_n_122,Product_out1_n_123,Product_out1_n_124,Product_out1_n_125,Product_out1_n_126,Product_out1_n_127,Product_out1_n_128,Product_out1_n_129,Product_out1_n_130,Product_out1_n_131,Product_out1_n_132,Product_out1_n_133,Product_out1_n_134,Product_out1_n_135,Product_out1_n_136,Product_out1_n_137,Product_out1_n_138,Product_out1_n_139,Product_out1_n_140,Product_out1_n_141,Product_out1_n_142,Product_out1_n_143,Product_out1_n_144,Product_out1_n_145,Product_out1_n_146,Product_out1_n_147,Product_out1_n_148,Product_out1_n_149,Product_out1_n_150,Product_out1_n_151,Product_out1_n_152,Product_out1_n_153}),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_Product_out1_UNDERFLOW_UNCONNECTED));
  FDCE \Product_out1_1_reg[0] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1_n_105),
        .Q(\Product_out1_1_reg_n_0_[0] ));
  FDCE \Product_out1_1_reg[0]__1 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1__1_n_105),
        .Q(\Product_out1_1_reg[0]__1_n_0 ));
  FDCE \Product_out1_1_reg[10] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1_n_95),
        .Q(\Product_out1_1_reg_n_0_[10] ));
  FDCE \Product_out1_1_reg[10]__1 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1__1_n_95),
        .Q(\Product_out1_1_reg[10]__1_n_0 ));
  FDCE \Product_out1_1_reg[11] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1_n_94),
        .Q(\Product_out1_1_reg_n_0_[11] ));
  FDCE \Product_out1_1_reg[11]__1 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1__1_n_94),
        .Q(\Product_out1_1_reg[11]__1_n_0 ));
  FDCE \Product_out1_1_reg[12] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1_n_93),
        .Q(\Product_out1_1_reg_n_0_[12] ));
  FDCE \Product_out1_1_reg[12]__1 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1__1_n_93),
        .Q(\Product_out1_1_reg[12]__1_n_0 ));
  FDCE \Product_out1_1_reg[13] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1_n_92),
        .Q(\Product_out1_1_reg_n_0_[13] ));
  FDCE \Product_out1_1_reg[13]__1 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1__1_n_92),
        .Q(\Product_out1_1_reg[13]__1_n_0 ));
  FDCE \Product_out1_1_reg[14] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1_n_91),
        .Q(\Product_out1_1_reg_n_0_[14] ));
  FDCE \Product_out1_1_reg[14]__1 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1__1_n_91),
        .Q(\Product_out1_1_reg[14]__1_n_0 ));
  FDCE \Product_out1_1_reg[15] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1_n_90),
        .Q(\Product_out1_1_reg_n_0_[15] ));
  FDCE \Product_out1_1_reg[15]__1 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1__1_n_90),
        .Q(\Product_out1_1_reg[15]__1_n_0 ));
  FDCE \Product_out1_1_reg[16] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1_n_89),
        .Q(\Product_out1_1_reg_n_0_[16] ));
  FDCE \Product_out1_1_reg[16]__1 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1__1_n_89),
        .Q(\Product_out1_1_reg[16]__1_n_0 ));
  FDCE \Product_out1_1_reg[1] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1_n_104),
        .Q(\Product_out1_1_reg_n_0_[1] ));
  FDCE \Product_out1_1_reg[1]__1 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1__1_n_104),
        .Q(\Product_out1_1_reg[1]__1_n_0 ));
  FDCE \Product_out1_1_reg[2] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1_n_103),
        .Q(\Product_out1_1_reg_n_0_[2] ));
  FDCE \Product_out1_1_reg[2]__1 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1__1_n_103),
        .Q(\Product_out1_1_reg[2]__1_n_0 ));
  FDCE \Product_out1_1_reg[3] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1_n_102),
        .Q(\Product_out1_1_reg_n_0_[3] ));
  FDCE \Product_out1_1_reg[3]__1 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1__1_n_102),
        .Q(\Product_out1_1_reg[3]__1_n_0 ));
  FDCE \Product_out1_1_reg[4] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1_n_101),
        .Q(\Product_out1_1_reg_n_0_[4] ));
  FDCE \Product_out1_1_reg[4]__1 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1__1_n_101),
        .Q(\Product_out1_1_reg[4]__1_n_0 ));
  FDCE \Product_out1_1_reg[5] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1_n_100),
        .Q(\Product_out1_1_reg_n_0_[5] ));
  FDCE \Product_out1_1_reg[5]__1 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1__1_n_100),
        .Q(\Product_out1_1_reg[5]__1_n_0 ));
  FDCE \Product_out1_1_reg[6] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1_n_99),
        .Q(\Product_out1_1_reg_n_0_[6] ));
  FDCE \Product_out1_1_reg[6]__1 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1__1_n_99),
        .Q(\Product_out1_1_reg[6]__1_n_0 ));
  FDCE \Product_out1_1_reg[7] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1_n_98),
        .Q(\Product_out1_1_reg_n_0_[7] ));
  FDCE \Product_out1_1_reg[7]__1 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1__1_n_98),
        .Q(\Product_out1_1_reg[7]__1_n_0 ));
  FDCE \Product_out1_1_reg[8] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1_n_97),
        .Q(\Product_out1_1_reg_n_0_[8] ));
  FDCE \Product_out1_1_reg[8]__1 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1__1_n_97),
        .Q(\Product_out1_1_reg[8]__1_n_0 ));
  FDCE \Product_out1_1_reg[9] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1_n_96),
        .Q(\Product_out1_1_reg_n_0_[9] ));
  FDCE \Product_out1_1_reg[9]__1 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Product_out1__1_n_96),
        .Q(\Product_out1_1_reg[9]__1_n_0 ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-10 {cell *THIS*} {string 15x15 4}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    Product_out1__0
       (.A({Q[11],Q[11],Q[11],Q[11],Q[11],Q[11],Q[11],Q[11],Q[11],Q[11],Q[11],Q[11],Q[11],Q[11],Q[11],Q,1'b0,1'b0,1'b0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_Product_out1__0_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({Saturation_out1[31],Saturation_out1[31],Saturation_out1[31],Saturation_out1[31:17]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_Product_out1__0_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_Product_out1__0_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_Product_out1__0_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(E),
        .CLK(IPCORE_CLK),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_Product_out1__0_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b1,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_Product_out1__0_OVERFLOW_UNCONNECTED),
        .P({Product_out1__0_n_58,Product_out1__0_n_59,Product_out1__0_n_60,Product_out1__0_n_61,Product_out1__0_n_62,Product_out1__0_n_63,Product_out1__0_n_64,Product_out1__0_n_65,Product_out1__0_n_66,Product_out1__0_n_67,Product_out1__0_n_68,Product_out1__0_n_69,Product_out1__0_n_70,Product_out1__0_n_71,Product_out1__0_n_72,Product_out1__0_n_73,Product_out1__0_n_74,Product_out1__0_n_75,Product_out1__0_n_76,Product_out1__0_n_77,Product_out1__0_n_78,Product_out1__0_n_79,Product_out1__0_n_80,Product_out1__0_n_81,Product_out1__0_n_82,Product_out1__0_n_83,Product_out1__0_n_84,Product_out1__0_n_85,Product_out1__0_n_86,Product_out1__0_n_87,Product_out1__0_n_88,Product_out1__0_n_89,Product_out1__0_n_90,Product_out1__0_n_91,Product_out1__0_n_92,Product_out1__0_n_93,Product_out1__0_n_94,Product_out1__0_n_95,Product_out1__0_n_96,Product_out1__0_n_97,Product_out1__0_n_98,Product_out1__0_n_99,Product_out1__0_n_100,Product_out1__0_n_101,Product_out1__0_n_102,Product_out1__0_n_103,Product_out1__0_n_104,Product_out1__0_n_105}),
        .PATTERNBDETECT(NLW_Product_out1__0_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_Product_out1__0_PATTERNDETECT_UNCONNECTED),
        .PCIN({Product_out1_n_106,Product_out1_n_107,Product_out1_n_108,Product_out1_n_109,Product_out1_n_110,Product_out1_n_111,Product_out1_n_112,Product_out1_n_113,Product_out1_n_114,Product_out1_n_115,Product_out1_n_116,Product_out1_n_117,Product_out1_n_118,Product_out1_n_119,Product_out1_n_120,Product_out1_n_121,Product_out1_n_122,Product_out1_n_123,Product_out1_n_124,Product_out1_n_125,Product_out1_n_126,Product_out1_n_127,Product_out1_n_128,Product_out1_n_129,Product_out1_n_130,Product_out1_n_131,Product_out1_n_132,Product_out1_n_133,Product_out1_n_134,Product_out1_n_135,Product_out1_n_136,Product_out1_n_137,Product_out1_n_138,Product_out1_n_139,Product_out1_n_140,Product_out1_n_141,Product_out1_n_142,Product_out1_n_143,Product_out1_n_144,Product_out1_n_145,Product_out1_n_146,Product_out1_n_147,Product_out1_n_148,Product_out1_n_149,Product_out1_n_150,Product_out1_n_151,Product_out1_n_152,Product_out1_n_153}),
        .PCOUT(NLW_Product_out1__0_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_Product_out1__0_UNDERFLOW_UNCONNECTED));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-10 {cell *THIS*} {string 18x18 4}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(0),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    Product_out1__1
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT({Product_out1__1_n_24,Product_out1__1_n_25,Product_out1__1_n_26,Product_out1__1_n_27,Product_out1__1_n_28,Product_out1__1_n_29,Product_out1__1_n_30,Product_out1__1_n_31,Product_out1__1_n_32,Product_out1__1_n_33,Product_out1__1_n_34,Product_out1__1_n_35,Product_out1__1_n_36,Product_out1__1_n_37,Product_out1__1_n_38,Product_out1__1_n_39,Product_out1__1_n_40,Product_out1__1_n_41,Product_out1__1_n_42,Product_out1__1_n_43,Product_out1__1_n_44,Product_out1__1_n_45,Product_out1__1_n_46,Product_out1__1_n_47,Product_out1__1_n_48,Product_out1__1_n_49,Product_out1__1_n_50,Product_out1__1_n_51,Product_out1__1_n_52,Product_out1__1_n_53}),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,Saturation_out1[16:0]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_Product_out1__1_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_Product_out1__1_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_Product_out1__1_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(1'b0),
        .CLK(1'b0),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_Product_out1__1_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_Product_out1__1_OVERFLOW_UNCONNECTED),
        .P({Product_out1__1_n_58,Product_out1__1_n_59,Product_out1__1_n_60,Product_out1__1_n_61,Product_out1__1_n_62,Product_out1__1_n_63,Product_out1__1_n_64,Product_out1__1_n_65,Product_out1__1_n_66,Product_out1__1_n_67,Product_out1__1_n_68,Product_out1__1_n_69,Product_out1__1_n_70,Product_out1__1_n_71,Product_out1__1_n_72,Product_out1__1_n_73,Product_out1__1_n_74,Product_out1__1_n_75,Product_out1__1_n_76,Product_out1__1_n_77,Product_out1__1_n_78,Product_out1__1_n_79,Product_out1__1_n_80,Product_out1__1_n_81,Product_out1__1_n_82,Product_out1__1_n_83,Product_out1__1_n_84,Product_out1__1_n_85,Product_out1__1_n_86,Product_out1__1_n_87,Product_out1__1_n_88,Product_out1__1_n_89,Product_out1__1_n_90,Product_out1__1_n_91,Product_out1__1_n_92,Product_out1__1_n_93,Product_out1__1_n_94,Product_out1__1_n_95,Product_out1__1_n_96,Product_out1__1_n_97,Product_out1__1_n_98,Product_out1__1_n_99,Product_out1__1_n_100,Product_out1__1_n_101,Product_out1__1_n_102,Product_out1__1_n_103,Product_out1__1_n_104,Product_out1__1_n_105}),
        .PATTERNBDETECT(NLW_Product_out1__1_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_Product_out1__1_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({Product_out1__1_n_106,Product_out1__1_n_107,Product_out1__1_n_108,Product_out1__1_n_109,Product_out1__1_n_110,Product_out1__1_n_111,Product_out1__1_n_112,Product_out1__1_n_113,Product_out1__1_n_114,Product_out1__1_n_115,Product_out1__1_n_116,Product_out1__1_n_117,Product_out1__1_n_118,Product_out1__1_n_119,Product_out1__1_n_120,Product_out1__1_n_121,Product_out1__1_n_122,Product_out1__1_n_123,Product_out1__1_n_124,Product_out1__1_n_125,Product_out1__1_n_126,Product_out1__1_n_127,Product_out1__1_n_128,Product_out1__1_n_129,Product_out1__1_n_130,Product_out1__1_n_131,Product_out1__1_n_132,Product_out1__1_n_133,Product_out1__1_n_134,Product_out1__1_n_135,Product_out1__1_n_136,Product_out1__1_n_137,Product_out1__1_n_138,Product_out1__1_n_139,Product_out1__1_n_140,Product_out1__1_n_141,Product_out1__1_n_142,Product_out1__1_n_143,Product_out1__1_n_144,Product_out1__1_n_145,Product_out1__1_n_146,Product_out1__1_n_147,Product_out1__1_n_148,Product_out1__1_n_149,Product_out1__1_n_150,Product_out1__1_n_151,Product_out1__1_n_152,Product_out1__1_n_153}),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_Product_out1__1_UNDERFLOW_UNCONNECTED));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-10 {cell *THIS*} {string 18x15 4}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("CASCADE"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    Product_out1__2
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACIN({Product_out1__1_n_24,Product_out1__1_n_25,Product_out1__1_n_26,Product_out1__1_n_27,Product_out1__1_n_28,Product_out1__1_n_29,Product_out1__1_n_30,Product_out1__1_n_31,Product_out1__1_n_32,Product_out1__1_n_33,Product_out1__1_n_34,Product_out1__1_n_35,Product_out1__1_n_36,Product_out1__1_n_37,Product_out1__1_n_38,Product_out1__1_n_39,Product_out1__1_n_40,Product_out1__1_n_41,Product_out1__1_n_42,Product_out1__1_n_43,Product_out1__1_n_44,Product_out1__1_n_45,Product_out1__1_n_46,Product_out1__1_n_47,Product_out1__1_n_48,Product_out1__1_n_49,Product_out1__1_n_50,Product_out1__1_n_51,Product_out1__1_n_52,Product_out1__1_n_53}),
        .ACOUT(NLW_Product_out1__2_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({Saturation_out1[31],Saturation_out1[31],Saturation_out1[31],Saturation_out1[31:17]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_Product_out1__2_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_Product_out1__2_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_Product_out1__2_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(E),
        .CLK(IPCORE_CLK),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_Product_out1__2_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b1,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_Product_out1__2_OVERFLOW_UNCONNECTED),
        .P({Product_out1__2_n_58,Product_out1__2_n_59,Product_out1__2_n_60,Product_out1__2_n_61,Product_out1__2_n_62,Product_out1__2_n_63,Product_out1__2_n_64,Product_out1__2_n_65,Product_out1__2_n_66,Product_out1__2_n_67,Product_out1__2_n_68,Product_out1__2_n_69,Product_out1__2_n_70,Product_out1__2_n_71,Product_out1__2_n_72,Product_out1__2_n_73,Product_out1__2_n_74,Product_out1__2_n_75,Product_out1__2_n_76,Product_out1__2_n_77,Product_out1__2_n_78,Product_out1__2_n_79,Product_out1__2_n_80,Product_out1__2_n_81,Product_out1__2_n_82,Product_out1__2_n_83,Product_out1__2_n_84,Product_out1__2_n_85,Product_out1__2_n_86,Product_out1__2_n_87,Product_out1__2_n_88,Product_out1__2_n_89,Product_out1__2_n_90,Product_out1__2_n_91,Product_out1__2_n_92,Product_out1__2_n_93,Product_out1__2_n_94,Product_out1__2_n_95,Product_out1__2_n_96,Product_out1__2_n_97,Product_out1__2_n_98,Product_out1__2_n_99,Product_out1__2_n_100,Product_out1__2_n_101,Product_out1__2_n_102,Product_out1__2_n_103,Product_out1__2_n_104,Product_out1__2_n_105}),
        .PATTERNBDETECT(NLW_Product_out1__2_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_Product_out1__2_PATTERNDETECT_UNCONNECTED),
        .PCIN({Product_out1__1_n_106,Product_out1__1_n_107,Product_out1__1_n_108,Product_out1__1_n_109,Product_out1__1_n_110,Product_out1__1_n_111,Product_out1__1_n_112,Product_out1__1_n_113,Product_out1__1_n_114,Product_out1__1_n_115,Product_out1__1_n_116,Product_out1__1_n_117,Product_out1__1_n_118,Product_out1__1_n_119,Product_out1__1_n_120,Product_out1__1_n_121,Product_out1__1_n_122,Product_out1__1_n_123,Product_out1__1_n_124,Product_out1__1_n_125,Product_out1__1_n_126,Product_out1__1_n_127,Product_out1__1_n_128,Product_out1__1_n_129,Product_out1__1_n_130,Product_out1__1_n_131,Product_out1__1_n_132,Product_out1__1_n_133,Product_out1__1_n_134,Product_out1__1_n_135,Product_out1__1_n_136,Product_out1__1_n_137,Product_out1__1_n_138,Product_out1__1_n_139,Product_out1__1_n_140,Product_out1__1_n_141,Product_out1__1_n_142,Product_out1__1_n_143,Product_out1__1_n_144,Product_out1__1_n_145,Product_out1__1_n_146,Product_out1__1_n_147,Product_out1__1_n_148,Product_out1__1_n_149,Product_out1__1_n_150,Product_out1__1_n_151,Product_out1__1_n_152,Product_out1__1_n_153}),
        .PCOUT(NLW_Product_out1__2_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_Product_out1__2_UNDERFLOW_UNCONNECTED));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 Product_out1_carry
       (.CI(1'b0),
        .CO({Product_out1_carry_n_0,Product_out1_carry_n_1,Product_out1_carry_n_2,Product_out1_carry_n_3}),
        .CYINIT(1'b0),
        .DI({Product_out1_carry_i_1_n_0,Product_out1_carry_i_2_n_0,Product_out1_carry_i_3_n_0,1'b0}),
        .O({Product_out1_carry_n_4,p_0_in2_in,p_1_in3_in,p_2_in4_in}),
        .S({Product_out1_carry_i_4_n_0,Product_out1_carry_i_5_n_0,Product_out1_carry_i_6_n_0,\Product_out1_1_reg[16]__1_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 Product_out1_carry__0
       (.CI(Product_out1_carry_n_0),
        .CO({Product_out1_carry__0_n_0,Product_out1_carry__0_n_1,Product_out1_carry__0_n_2,Product_out1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({Product_out1_carry__0_i_1_n_0,Product_out1_carry__0_i_2_n_0,Product_out1_carry__0_i_3_n_0,Product_out1_carry__0_i_4_n_0}),
        .O(Product_out1_1_reg[23:20]),
        .S({Product_out1_carry__0_i_5_n_0,Product_out1_carry__0_i_6_n_0,Product_out1_carry__0_i_7_n_0,Product_out1_carry__0_i_8_n_0}));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__0_i_1
       (.I0(Product_out1__2_n_99),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__0_i_2
       (.I0(Product_out1__2_n_100),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__0_i_3
       (.I0(Product_out1__2_n_101),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__0_i_4
       (.I0(Product_out1__2_n_102),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__0_i_4_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    Product_out1_carry__0_i_5
       (.I0(Product_out1_carry_0),
        .I1(Product_out1__2_n_99),
        .I2(\Product_out1_1_reg_n_0_[6] ),
        .O(Product_out1_carry__0_i_5_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    Product_out1_carry__0_i_6
       (.I0(Product_out1_carry_0),
        .I1(Product_out1__2_n_100),
        .I2(\Product_out1_1_reg_n_0_[5] ),
        .O(Product_out1_carry__0_i_6_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    Product_out1_carry__0_i_7
       (.I0(Product_out1_carry_0),
        .I1(Product_out1__2_n_101),
        .I2(\Product_out1_1_reg_n_0_[4] ),
        .O(Product_out1_carry__0_i_7_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    Product_out1_carry__0_i_8
       (.I0(Product_out1_carry_0),
        .I1(Product_out1__2_n_102),
        .I2(\Product_out1_1_reg_n_0_[3] ),
        .O(Product_out1_carry__0_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 Product_out1_carry__1
       (.CI(Product_out1_carry__0_n_0),
        .CO({Product_out1_carry__1_n_0,Product_out1_carry__1_n_1,Product_out1_carry__1_n_2,Product_out1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({Product_out1_carry__1_i_1_n_0,Product_out1_carry__1_i_2_n_0,Product_out1_carry__1_i_3_n_0,Product_out1_carry__1_i_4_n_0}),
        .O(Product_out1_1_reg[27:24]),
        .S({Product_out1_carry__1_i_5_n_0,Product_out1_carry__1_i_6_n_0,Product_out1_carry__1_i_7_n_0,Product_out1_carry__1_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 Product_out1_carry__10
       (.CI(Product_out1_carry__9_n_0),
        .CO({NLW_Product_out1_carry__10_CO_UNCONNECTED[3],Product_out1_carry__10_n_1,Product_out1_carry__10_n_2,Product_out1_carry__10_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,Product_out1_carry__10_i_1_n_0,Product_out1_carry__10_i_2_n_0,Product_out1_carry__10_i_3_n_0}),
        .O({p_19_in0_in,Product_out1_1_reg[62:60]}),
        .S({Product_out1_carry__10_i_4_n_0,Product_out1_carry__10_i_5_n_0,Product_out1_carry__10_i_6_n_0,Product_out1_carry__10_i_7_n_0}));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__10_i_1
       (.I0(Product_out1__2_n_60),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__10_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__10_i_2
       (.I0(Product_out1__2_n_61),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__10_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__10_i_3
       (.I0(Product_out1__2_n_62),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__10_i_3_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__10_i_4
       (.I0(Product_out1__2_n_59),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_76),
        .O(Product_out1_carry__10_i_4_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__10_i_5
       (.I0(Product_out1__2_n_60),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_77),
        .O(Product_out1_carry__10_i_5_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__10_i_6
       (.I0(Product_out1__2_n_61),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_78),
        .O(Product_out1_carry__10_i_6_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__10_i_7
       (.I0(Product_out1__2_n_62),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_79),
        .O(Product_out1_carry__10_i_7_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__1_i_1
       (.I0(Product_out1__2_n_95),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__1_i_2
       (.I0(Product_out1__2_n_96),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__1_i_3
       (.I0(Product_out1__2_n_97),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__1_i_4
       (.I0(Product_out1__2_n_98),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__1_i_4_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    Product_out1_carry__1_i_5
       (.I0(Product_out1_carry_0),
        .I1(Product_out1__2_n_95),
        .I2(\Product_out1_1_reg_n_0_[10] ),
        .O(Product_out1_carry__1_i_5_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    Product_out1_carry__1_i_6
       (.I0(Product_out1_carry_0),
        .I1(Product_out1__2_n_96),
        .I2(\Product_out1_1_reg_n_0_[9] ),
        .O(Product_out1_carry__1_i_6_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    Product_out1_carry__1_i_7
       (.I0(Product_out1_carry_0),
        .I1(Product_out1__2_n_97),
        .I2(\Product_out1_1_reg_n_0_[8] ),
        .O(Product_out1_carry__1_i_7_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    Product_out1_carry__1_i_8
       (.I0(Product_out1_carry_0),
        .I1(Product_out1__2_n_98),
        .I2(\Product_out1_1_reg_n_0_[7] ),
        .O(Product_out1_carry__1_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 Product_out1_carry__2
       (.CI(Product_out1_carry__1_n_0),
        .CO({Product_out1_carry__2_n_0,Product_out1_carry__2_n_1,Product_out1_carry__2_n_2,Product_out1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({Product_out1_carry__2_i_1_n_0,Product_out1_carry__2_i_2_n_0,Product_out1_carry__2_i_3_n_0,Product_out1_carry__2_i_4_n_0}),
        .O(Product_out1_1_reg[31:28]),
        .S({Product_out1_carry__2_i_5_n_0,Product_out1_carry__2_i_6_n_0,Product_out1_carry__2_i_7_n_0,Product_out1_carry__2_i_8_n_0}));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__2_i_1
       (.I0(Product_out1__2_n_91),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__2_i_2
       (.I0(Product_out1__2_n_92),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__2_i_3
       (.I0(Product_out1__2_n_93),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__2_i_4
       (.I0(Product_out1__2_n_94),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__2_i_4_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    Product_out1_carry__2_i_5
       (.I0(Product_out1_carry_0),
        .I1(Product_out1__2_n_91),
        .I2(\Product_out1_1_reg_n_0_[14] ),
        .O(Product_out1_carry__2_i_5_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    Product_out1_carry__2_i_6
       (.I0(Product_out1_carry_0),
        .I1(Product_out1__2_n_92),
        .I2(\Product_out1_1_reg_n_0_[13] ),
        .O(Product_out1_carry__2_i_6_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    Product_out1_carry__2_i_7
       (.I0(Product_out1_carry_0),
        .I1(Product_out1__2_n_93),
        .I2(\Product_out1_1_reg_n_0_[12] ),
        .O(Product_out1_carry__2_i_7_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    Product_out1_carry__2_i_8
       (.I0(Product_out1_carry_0),
        .I1(Product_out1__2_n_94),
        .I2(\Product_out1_1_reg_n_0_[11] ),
        .O(Product_out1_carry__2_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 Product_out1_carry__3
       (.CI(Product_out1_carry__2_n_0),
        .CO({Product_out1_carry__3_n_0,Product_out1_carry__3_n_1,Product_out1_carry__3_n_2,Product_out1_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({Product_out1_carry__3_i_1_n_0,Product_out1_carry__3_i_2_n_0,Product_out1_carry__3_i_3_n_0,Product_out1_carry__3_i_4_n_0}),
        .O(Product_out1_1_reg[35:32]),
        .S({Product_out1_carry__3_i_5_n_0,Product_out1_carry__3_i_6_n_0,Product_out1_carry__3_i_7_n_0,Product_out1_carry__3_i_8_n_0}));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__3_i_1
       (.I0(Product_out1__2_n_87),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__3_i_2
       (.I0(Product_out1__2_n_88),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__3_i_3
       (.I0(Product_out1__2_n_89),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__3_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__3_i_4
       (.I0(Product_out1__2_n_90),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__3_i_4_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__3_i_5
       (.I0(Product_out1__2_n_87),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_104),
        .O(Product_out1_carry__3_i_5_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__3_i_6
       (.I0(Product_out1__2_n_88),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_105),
        .O(Product_out1_carry__3_i_6_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    Product_out1_carry__3_i_7
       (.I0(Product_out1_carry_0),
        .I1(Product_out1__2_n_89),
        .I2(\Product_out1_1_reg_n_0_[16] ),
        .O(Product_out1_carry__3_i_7_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    Product_out1_carry__3_i_8
       (.I0(Product_out1_carry_0),
        .I1(Product_out1__2_n_90),
        .I2(\Product_out1_1_reg_n_0_[15] ),
        .O(Product_out1_carry__3_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 Product_out1_carry__4
       (.CI(Product_out1_carry__3_n_0),
        .CO({Product_out1_carry__4_n_0,Product_out1_carry__4_n_1,Product_out1_carry__4_n_2,Product_out1_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({Product_out1_carry__4_i_1_n_0,Product_out1_carry__4_i_2_n_0,Product_out1_carry__4_i_3_n_0,Product_out1_carry__4_i_4_n_0}),
        .O(Product_out1_1_reg[39:36]),
        .S({Product_out1_carry__4_i_5_n_0,Product_out1_carry__4_i_6_n_0,Product_out1_carry__4_i_7_n_0,Product_out1_carry__4_i_8_n_0}));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__4_i_1
       (.I0(Product_out1__2_n_83),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__4_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__4_i_2
       (.I0(Product_out1__2_n_84),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__4_i_3
       (.I0(Product_out1__2_n_85),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__4_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__4_i_4
       (.I0(Product_out1__2_n_86),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__4_i_4_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__4_i_5
       (.I0(Product_out1__2_n_83),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_100),
        .O(Product_out1_carry__4_i_5_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__4_i_6
       (.I0(Product_out1__2_n_84),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_101),
        .O(Product_out1_carry__4_i_6_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__4_i_7
       (.I0(Product_out1__2_n_85),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_102),
        .O(Product_out1_carry__4_i_7_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__4_i_8
       (.I0(Product_out1__2_n_86),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_103),
        .O(Product_out1_carry__4_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 Product_out1_carry__5
       (.CI(Product_out1_carry__4_n_0),
        .CO({Product_out1_carry__5_n_0,Product_out1_carry__5_n_1,Product_out1_carry__5_n_2,Product_out1_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({Product_out1_carry__5_i_1_n_0,Product_out1_carry__5_i_2_n_0,Product_out1_carry__5_i_3_n_0,Product_out1_carry__5_i_4_n_0}),
        .O(Product_out1_1_reg[43:40]),
        .S({Product_out1_carry__5_i_5_n_0,Product_out1_carry__5_i_6_n_0,Product_out1_carry__5_i_7_n_0,Product_out1_carry__5_i_8_n_0}));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__5_i_1
       (.I0(Product_out1__2_n_79),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__5_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__5_i_2
       (.I0(Product_out1__2_n_80),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__5_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__5_i_3
       (.I0(Product_out1__2_n_81),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__5_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__5_i_4
       (.I0(Product_out1__2_n_82),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__5_i_4_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__5_i_5
       (.I0(Product_out1__2_n_79),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_96),
        .O(Product_out1_carry__5_i_5_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__5_i_6
       (.I0(Product_out1__2_n_80),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_97),
        .O(Product_out1_carry__5_i_6_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__5_i_7
       (.I0(Product_out1__2_n_81),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_98),
        .O(Product_out1_carry__5_i_7_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__5_i_8
       (.I0(Product_out1__2_n_82),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_99),
        .O(Product_out1_carry__5_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 Product_out1_carry__6
       (.CI(Product_out1_carry__5_n_0),
        .CO({Product_out1_carry__6_n_0,Product_out1_carry__6_n_1,Product_out1_carry__6_n_2,Product_out1_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({Product_out1_carry__6_i_1_n_0,Product_out1_carry__6_i_2_n_0,Product_out1_carry__6_i_3_n_0,Product_out1_carry__6_i_4_n_0}),
        .O(Product_out1_1_reg[47:44]),
        .S({Product_out1_carry__6_i_5_n_0,Product_out1_carry__6_i_6_n_0,Product_out1_carry__6_i_7_n_0,Product_out1_carry__6_i_8_n_0}));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__6_i_1
       (.I0(Product_out1__2_n_75),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__6_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__6_i_2
       (.I0(Product_out1__2_n_76),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__6_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__6_i_3
       (.I0(Product_out1__2_n_77),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__6_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__6_i_4
       (.I0(Product_out1__2_n_78),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__6_i_4_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__6_i_5
       (.I0(Product_out1__2_n_75),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_92),
        .O(Product_out1_carry__6_i_5_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__6_i_6
       (.I0(Product_out1__2_n_76),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_93),
        .O(Product_out1_carry__6_i_6_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__6_i_7
       (.I0(Product_out1__2_n_77),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_94),
        .O(Product_out1_carry__6_i_7_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__6_i_8
       (.I0(Product_out1__2_n_78),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_95),
        .O(Product_out1_carry__6_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 Product_out1_carry__7
       (.CI(Product_out1_carry__6_n_0),
        .CO({Product_out1_carry__7_n_0,Product_out1_carry__7_n_1,Product_out1_carry__7_n_2,Product_out1_carry__7_n_3}),
        .CYINIT(1'b0),
        .DI({Product_out1_carry__7_i_1_n_0,Product_out1_carry__7_i_2_n_0,Product_out1_carry__7_i_3_n_0,Product_out1_carry__7_i_4_n_0}),
        .O(Product_out1_1_reg[51:48]),
        .S({Product_out1_carry__7_i_5_n_0,Product_out1_carry__7_i_6_n_0,Product_out1_carry__7_i_7_n_0,Product_out1_carry__7_i_8_n_0}));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__7_i_1
       (.I0(Product_out1__2_n_71),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__7_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__7_i_2
       (.I0(Product_out1__2_n_72),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__7_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__7_i_3
       (.I0(Product_out1__2_n_73),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__7_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__7_i_4
       (.I0(Product_out1__2_n_74),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__7_i_4_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__7_i_5
       (.I0(Product_out1__2_n_71),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_88),
        .O(Product_out1_carry__7_i_5_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__7_i_6
       (.I0(Product_out1__2_n_72),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_89),
        .O(Product_out1_carry__7_i_6_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__7_i_7
       (.I0(Product_out1__2_n_73),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_90),
        .O(Product_out1_carry__7_i_7_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__7_i_8
       (.I0(Product_out1__2_n_74),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_91),
        .O(Product_out1_carry__7_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 Product_out1_carry__8
       (.CI(Product_out1_carry__7_n_0),
        .CO({Product_out1_carry__8_n_0,Product_out1_carry__8_n_1,Product_out1_carry__8_n_2,Product_out1_carry__8_n_3}),
        .CYINIT(1'b0),
        .DI({Product_out1_carry__8_i_1_n_0,Product_out1_carry__8_i_2_n_0,Product_out1_carry__8_i_3_n_0,Product_out1_carry__8_i_4_n_0}),
        .O(Product_out1_1_reg[55:52]),
        .S({Product_out1_carry__8_i_5_n_0,Product_out1_carry__8_i_6_n_0,Product_out1_carry__8_i_7_n_0,Product_out1_carry__8_i_8_n_0}));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__8_i_1
       (.I0(Product_out1__2_n_67),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__8_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__8_i_2
       (.I0(Product_out1__2_n_68),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__8_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__8_i_3
       (.I0(Product_out1__2_n_69),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__8_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__8_i_4
       (.I0(Product_out1__2_n_70),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__8_i_4_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__8_i_5
       (.I0(Product_out1__2_n_67),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_84),
        .O(Product_out1_carry__8_i_5_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__8_i_6
       (.I0(Product_out1__2_n_68),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_85),
        .O(Product_out1_carry__8_i_6_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__8_i_7
       (.I0(Product_out1__2_n_69),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_86),
        .O(Product_out1_carry__8_i_7_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__8_i_8
       (.I0(Product_out1__2_n_70),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_87),
        .O(Product_out1_carry__8_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 Product_out1_carry__9
       (.CI(Product_out1_carry__8_n_0),
        .CO({Product_out1_carry__9_n_0,Product_out1_carry__9_n_1,Product_out1_carry__9_n_2,Product_out1_carry__9_n_3}),
        .CYINIT(1'b0),
        .DI({Product_out1_carry__9_i_1_n_0,Product_out1_carry__9_i_2_n_0,Product_out1_carry__9_i_3_n_0,Product_out1_carry__9_i_4_n_0}),
        .O(Product_out1_1_reg[59:56]),
        .S({Product_out1_carry__9_i_5_n_0,Product_out1_carry__9_i_6_n_0,Product_out1_carry__9_i_7_n_0,Product_out1_carry__9_i_8_n_0}));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__9_i_1
       (.I0(Product_out1__2_n_63),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__9_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__9_i_2
       (.I0(Product_out1__2_n_64),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__9_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__9_i_3
       (.I0(Product_out1__2_n_65),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__9_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry__9_i_4
       (.I0(Product_out1__2_n_66),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry__9_i_4_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__9_i_5
       (.I0(Product_out1__2_n_63),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_80),
        .O(Product_out1_carry__9_i_5_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__9_i_6
       (.I0(Product_out1__2_n_64),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_81),
        .O(Product_out1_carry__9_i_6_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__9_i_7
       (.I0(Product_out1__2_n_65),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_82),
        .O(Product_out1_carry__9_i_7_n_0));
  LUT3 #(
    .INIT(8'h48)) 
    Product_out1_carry__9_i_8
       (.I0(Product_out1__2_n_66),
        .I1(Product_out1_carry_0),
        .I2(Product_out1__0_n_83),
        .O(Product_out1_carry__9_i_8_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry_i_1
       (.I0(Product_out1__2_n_103),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry_i_2
       (.I0(Product_out1__2_n_104),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Product_out1_carry_i_3
       (.I0(Product_out1__2_n_105),
        .I1(Product_out1_carry_0),
        .O(Product_out1_carry_i_3_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    Product_out1_carry_i_4
       (.I0(Product_out1_carry_0),
        .I1(Product_out1__2_n_103),
        .I2(\Product_out1_1_reg_n_0_[2] ),
        .O(Product_out1_carry_i_4_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    Product_out1_carry_i_5
       (.I0(Product_out1_carry_0),
        .I1(Product_out1__2_n_104),
        .I2(\Product_out1_1_reg_n_0_[1] ),
        .O(Product_out1_carry_i_5_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    Product_out1_carry_i_6
       (.I0(Product_out1_carry_0),
        .I1(Product_out1__2_n_105),
        .I2(\Product_out1_1_reg_n_0_[0] ),
        .O(Product_out1_carry_i_6_n_0));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[0]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[0]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[0]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[10]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[10]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[10]));
  LUT5 #(
    .INIT(32'h0000FFBA)) 
    \Saturation_out1[11]_i_1 
       (.I0(Product1_out1_11__0),
        .I1(Product1_out1_118_out),
        .I2(Product1_out1_10[11]),
        .I3(Saturation_out1_11),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[11]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[12]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[12]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[12]));
  LUT5 #(
    .INIT(32'h0000FFBA)) 
    \Saturation_out1[13]_i_1 
       (.I0(Product1_out1_11__0),
        .I1(Product1_out1_118_out),
        .I2(Product1_out1_10[13]),
        .I3(Saturation_out1_11),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[13]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[14]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[14]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[14]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[15]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[15]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[15]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[16]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[16]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[16]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[17]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[17]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[17]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[18]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[18]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[18]));
  LUT5 #(
    .INIT(32'hBABBBABA)) 
    \Saturation_out1[19]_i_1 
       (.I0(Saturation_out1_110_in),
        .I1(Saturation_out1_11),
        .I2(Product1_out1_11__0),
        .I3(Product1_out1_118_out),
        .I4(Product1_out1_10[19]),
        .O(Saturation_out1_1[19]));
  LUT5 #(
    .INIT(32'h0000FFBA)) 
    \Saturation_out1[1]_i_1 
       (.I0(Product1_out1_11__0),
        .I1(Product1_out1_118_out),
        .I2(Product1_out1_10[1]),
        .I3(Saturation_out1_11),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[1]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[20]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[20]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[20]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[21]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[21]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[21]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[22]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[22]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[22]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[23]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[23]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[23]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[24]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[24]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[24]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[25]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[25]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[25]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[26]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[26]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[26]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[27]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[27]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[27]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[28]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[28]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[28]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[29]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[29]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[29]));
  LUT5 #(
    .INIT(32'h0000FFBA)) 
    \Saturation_out1[2]_i_1 
       (.I0(Product1_out1_11__0),
        .I1(Product1_out1_118_out),
        .I2(Product1_out1_10[2]),
        .I3(Saturation_out1_11),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[2]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[30]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[30]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[30]));
  LUT5 #(
    .INIT(32'h00000054)) 
    \Saturation_out1[31]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_10[31]),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_11__0),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[31]));
  LUT4 #(
    .INIT(16'h2AAA)) 
    \Saturation_out1[31]_i_3 
       (.I0(p_19_in),
        .I1(p_1_in[31]),
        .I2(Product1_out1__0_n_70),
        .I3(Product1_out1__0_n_69),
        .O(Product1_out1_118_out));
  LUT4 #(
    .INIT(16'h00FE)) 
    \Saturation_out1[31]_i_4 
       (.I0(Product1_out1__0_n_70),
        .I1(Product1_out1__0_n_69),
        .I2(p_1_in[31]),
        .I3(p_19_in),
        .O(Product1_out1_11__0));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[3]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[3]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[3]));
  LUT5 #(
    .INIT(32'h5556AAAA)) 
    \Saturation_out1[3]_i_3 
       (.I0(p_1_in[0]),
        .I1(\Saturation_out1[3]_i_4_n_0 ),
        .I2(\Saturation_out1[3]_i_5_n_0 ),
        .I3(\Saturation_out1[3]_i_6_n_0 ),
        .I4(p_19_in),
        .O(\Saturation_out1[3]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \Saturation_out1[3]_i_4 
       (.I0(Product1_out1_n_105),
        .I1(Product1_out1__0_n_103),
        .I2(p_16_in),
        .I3(p_17_in),
        .O(\Saturation_out1[3]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \Saturation_out1[3]_i_5 
       (.I0(p_5_in),
        .I1(p_4_in),
        .I2(p_7_in),
        .I3(p_6_in),
        .I4(\Saturation_out1[3]_i_7_n_0 ),
        .O(\Saturation_out1[3]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \Saturation_out1[3]_i_6 
       (.I0(p_13_in),
        .I1(p_12_in),
        .I2(p_15_in),
        .I3(p_14_in),
        .I4(\Saturation_out1[3]_i_8_n_0 ),
        .O(\Saturation_out1[3]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \Saturation_out1[3]_i_7 
       (.I0(p_2_in),
        .I1(p_3_in),
        .I2(Product1_out1__0_n_104),
        .I3(Product1_out1__0_n_105),
        .O(\Saturation_out1[3]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \Saturation_out1[3]_i_8 
       (.I0(p_10_in),
        .I1(p_11_in),
        .I2(p_8_in),
        .I3(p_9_in),
        .O(\Saturation_out1[3]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h0000FFBA)) 
    \Saturation_out1[4]_i_1 
       (.I0(Product1_out1_11__0),
        .I1(Product1_out1_118_out),
        .I2(Product1_out1_10[4]),
        .I3(Saturation_out1_11),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[4]));
  LUT5 #(
    .INIT(32'h0000FFBA)) 
    \Saturation_out1[5]_i_1 
       (.I0(Product1_out1_11__0),
        .I1(Product1_out1_118_out),
        .I2(Product1_out1_10[5]),
        .I3(Saturation_out1_11),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[5]));
  LUT5 #(
    .INIT(32'h0000FFBA)) 
    \Saturation_out1[6]_i_1 
       (.I0(Product1_out1_11__0),
        .I1(Product1_out1_118_out),
        .I2(Product1_out1_10[6]),
        .I3(Saturation_out1_11),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[6]));
  LUT5 #(
    .INIT(32'h0000FFBA)) 
    \Saturation_out1[7]_i_1 
       (.I0(Product1_out1_11__0),
        .I1(Product1_out1_118_out),
        .I2(Product1_out1_10[7]),
        .I3(Saturation_out1_11),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[7]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[8]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[8]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[8]));
  LUT5 #(
    .INIT(32'h00004544)) 
    \Saturation_out1[9]_i_1 
       (.I0(Saturation_out1_11),
        .I1(Product1_out1_11__0),
        .I2(Product1_out1_118_out),
        .I3(Product1_out1_10[9]),
        .I4(Saturation_out1_110_in),
        .O(Saturation_out1_1[9]));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 Saturation_out1_11_carry
       (.CI(1'b0),
        .CO({Saturation_out1_11_carry_n_0,Saturation_out1_11_carry_n_1,Saturation_out1_11_carry_n_2,Saturation_out1_11_carry_n_3}),
        .CYINIT(1'b0),
        .DI({Saturation_out1_11_carry_i_1_n_0,Saturation_out1_11_carry_i_2_n_0,Saturation_out1_11_carry_i_3_n_0,Saturation_out1_11_carry_i_4_n_0}),
        .O(NLW_Saturation_out1_11_carry_O_UNCONNECTED[3:0]),
        .S({Saturation_out1_11_carry_i_5_n_0,Saturation_out1_11_carry_i_6_n_0,Saturation_out1_11_carry_i_7_n_0,Saturation_out1_11_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 Saturation_out1_11_carry__0
       (.CI(Saturation_out1_11_carry_n_0),
        .CO({Saturation_out1_11_carry__0_n_0,Saturation_out1_11_carry__0_n_1,Saturation_out1_11_carry__0_n_2,Saturation_out1_11_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,Saturation_out1_11_carry__0_i_1_n_0,Saturation_out1_11_carry__0_i_2_n_0,1'b0}),
        .O(NLW_Saturation_out1_11_carry__0_O_UNCONNECTED[3:0]),
        .S({Saturation_out1_11_carry__0_i_3_n_0,Saturation_out1_11_carry__0_i_4_n_0,Saturation_out1_11_carry__0_i_5_n_0,Saturation_out1_11_carry__0_i_6_n_0}));
  LUT5 #(
    .INIT(32'h7FFF0001)) 
    Saturation_out1_11_carry__0_i_1
       (.I0(Product1_out1_10[13]),
        .I1(Product1_out1__0_n_69),
        .I2(Product1_out1__0_n_70),
        .I3(p_1_in[31]),
        .I4(p_19_in),
        .O(Saturation_out1_11_carry__0_i_1_n_0));
  LUT5 #(
    .INIT(32'h7FFF0001)) 
    Saturation_out1_11_carry__0_i_2
       (.I0(Product1_out1_10[11]),
        .I1(Product1_out1__0_n_69),
        .I2(Product1_out1__0_n_70),
        .I3(p_1_in[31]),
        .I4(p_19_in),
        .O(Saturation_out1_11_carry__0_i_2_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    Saturation_out1_11_carry__0_i_3
       (.I0(Product1_out1_10[14]),
        .I1(Product1_out1_10[15]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(Saturation_out1_11_carry__0_i_3_n_0));
  LUT6 #(
    .INIT(64'h2000000000000002)) 
    Saturation_out1_11_carry__0_i_4
       (.I0(Product1_out1_10[13]),
        .I1(Product1_out1_10[12]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(Saturation_out1_11_carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'h2000000000000002)) 
    Saturation_out1_11_carry__0_i_5
       (.I0(Product1_out1_10[11]),
        .I1(Product1_out1_10[10]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(Saturation_out1_11_carry__0_i_5_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    Saturation_out1_11_carry__0_i_6
       (.I0(Product1_out1_10[8]),
        .I1(Product1_out1_10[9]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(Saturation_out1_11_carry__0_i_6_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 Saturation_out1_11_carry__1
       (.CI(Saturation_out1_11_carry__0_n_0),
        .CO({Saturation_out1_11_carry__1_n_0,Saturation_out1_11_carry__1_n_1,Saturation_out1_11_carry__1_n_2,Saturation_out1_11_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_Saturation_out1_11_carry__1_O_UNCONNECTED[3:0]),
        .S({Saturation_out1_11_carry__1_i_1_n_0,Saturation_out1_11_carry__1_i_2_n_0,Saturation_out1_11_carry__1_i_3_n_0,Saturation_out1_11_carry__1_i_4_n_0}));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    Saturation_out1_11_carry__1_i_1
       (.I0(Product1_out1_10[22]),
        .I1(Product1_out1_10[23]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(Saturation_out1_11_carry__1_i_1_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    Saturation_out1_11_carry__1_i_2
       (.I0(Product1_out1_10[20]),
        .I1(Product1_out1_10[21]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(Saturation_out1_11_carry__1_i_2_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    Saturation_out1_11_carry__1_i_3
       (.I0(Product1_out1_10[18]),
        .I1(Product1_out1_10[19]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(Saturation_out1_11_carry__1_i_3_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    Saturation_out1_11_carry__1_i_4
       (.I0(Product1_out1_10[16]),
        .I1(Product1_out1_10[17]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(Saturation_out1_11_carry__1_i_4_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 Saturation_out1_11_carry__2
       (.CI(Saturation_out1_11_carry__1_n_0),
        .CO({Saturation_out1_11,Saturation_out1_11_carry__2_n_1,Saturation_out1_11_carry__2_n_2,Saturation_out1_11_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({Product1_out1_1,1'b0,1'b0,1'b0}),
        .O(NLW_Saturation_out1_11_carry__2_O_UNCONNECTED[3:0]),
        .S({Saturation_out1_11_carry__2_i_2_n_0,Saturation_out1_11_carry__2_i_3_n_0,Saturation_out1_11_carry__2_i_4_n_0,Saturation_out1_11_carry__2_i_5_n_0}));
  LUT5 #(
    .INIT(32'h8CCCCCCE)) 
    Saturation_out1_11_carry__2_i_1
       (.I0(Product1_out1_10[31]),
        .I1(p_19_in),
        .I2(p_1_in[31]),
        .I3(Product1_out1__0_n_69),
        .I4(Product1_out1__0_n_70),
        .O(Product1_out1_1));
  LUT6 #(
    .INIT(64'h0000000040000001)) 
    Saturation_out1_11_carry__2_i_2
       (.I0(Product1_out1_10[30]),
        .I1(Product1_out1__0_n_70),
        .I2(Product1_out1__0_n_69),
        .I3(p_1_in[31]),
        .I4(p_19_in),
        .I5(Product1_out1_10[31]),
        .O(Saturation_out1_11_carry__2_i_2_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    Saturation_out1_11_carry__2_i_3
       (.I0(Product1_out1_10[28]),
        .I1(Product1_out1_10[29]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(Saturation_out1_11_carry__2_i_3_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    Saturation_out1_11_carry__2_i_4
       (.I0(Product1_out1_10[26]),
        .I1(Product1_out1_10[27]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(Saturation_out1_11_carry__2_i_4_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    Saturation_out1_11_carry__2_i_5
       (.I0(Product1_out1_10[24]),
        .I1(Product1_out1_10[25]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(Saturation_out1_11_carry__2_i_5_n_0));
  LUT6 #(
    .INIT(64'h7FFFFFFF00000007)) 
    Saturation_out1_11_carry_i_1
       (.I0(Product1_out1_10[6]),
        .I1(Product1_out1_10[7]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(Saturation_out1_11_carry_i_1_n_0));
  LUT6 #(
    .INIT(64'h7FFFFFFF00000007)) 
    Saturation_out1_11_carry_i_2
       (.I0(Product1_out1_10[4]),
        .I1(Product1_out1_10[5]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(Saturation_out1_11_carry_i_2_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    Saturation_out1_11_carry_i_3
       (.I0(Product1_out1_10[2]),
        .I1(Product1_out1_10[3]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(Saturation_out1_11_carry_i_3_n_0));
  LUT5 #(
    .INIT(32'h7FFF0001)) 
    Saturation_out1_11_carry_i_4
       (.I0(Product1_out1_10[1]),
        .I1(Product1_out1__0_n_69),
        .I2(Product1_out1__0_n_70),
        .I3(p_1_in[31]),
        .I4(p_19_in),
        .O(Saturation_out1_11_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'h80000000FFFFFFF8)) 
    Saturation_out1_11_carry_i_5
       (.I0(Product1_out1_10[6]),
        .I1(Product1_out1_10[7]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(Saturation_out1_11_carry_i_5_n_0));
  LUT6 #(
    .INIT(64'h80000000FFFFFFF8)) 
    Saturation_out1_11_carry_i_6
       (.I0(Product1_out1_10[4]),
        .I1(Product1_out1_10[5]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(Saturation_out1_11_carry_i_6_n_0));
  LUT6 #(
    .INIT(64'h2000000000000002)) 
    Saturation_out1_11_carry_i_7
       (.I0(Product1_out1_10[2]),
        .I1(Product1_out1_10[3]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(Saturation_out1_11_carry_i_7_n_0));
  LUT6 #(
    .INIT(64'h2000000000000002)) 
    Saturation_out1_11_carry_i_8
       (.I0(Product1_out1_10[1]),
        .I1(Product1_out1_10[0]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(Saturation_out1_11_carry_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \Saturation_out1_11_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\Saturation_out1_11_inferred__0/i__carry_n_0 ,\Saturation_out1_11_inferred__0/i__carry_n_1 ,\Saturation_out1_11_inferred__0/i__carry_n_2 ,\Saturation_out1_11_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry_i_1_n_0,i__carry_i_2_n_0,i__carry_i_3_n_0,i__carry_i_4_n_0}),
        .O(\NLW_Saturation_out1_11_inferred__0/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_5_n_0,i__carry_i_6_n_0,i__carry_i_7_n_0,i__carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \Saturation_out1_11_inferred__0/i__carry__0 
       (.CI(\Saturation_out1_11_inferred__0/i__carry_n_0 ),
        .CO({\Saturation_out1_11_inferred__0/i__carry__0_n_0 ,\Saturation_out1_11_inferred__0/i__carry__0_n_1 ,\Saturation_out1_11_inferred__0/i__carry__0_n_2 ,\Saturation_out1_11_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__0_i_1_n_0,i__carry__0_i_2_n_0,i__carry__0_i_3_n_0,i__carry__0_i_4_n_0}),
        .O(\NLW_Saturation_out1_11_inferred__0/i__carry__0_O_UNCONNECTED [3:0]),
        .S({i__carry__0_i_5_n_0,i__carry__0_i_6_n_0,i__carry__0_i_7_n_0,i__carry__0_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \Saturation_out1_11_inferred__0/i__carry__1 
       (.CI(\Saturation_out1_11_inferred__0/i__carry__0_n_0 ),
        .CO({\Saturation_out1_11_inferred__0/i__carry__1_n_0 ,\Saturation_out1_11_inferred__0/i__carry__1_n_1 ,\Saturation_out1_11_inferred__0/i__carry__1_n_2 ,\Saturation_out1_11_inferred__0/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__1_i_1_n_0,i__carry__1_i_2_n_0,i__carry__1_i_3_n_0,i__carry__1_i_4_n_0}),
        .O(\NLW_Saturation_out1_11_inferred__0/i__carry__1_O_UNCONNECTED [3:0]),
        .S({i__carry__1_i_5_n_0,i__carry__1_i_6_n_0,i__carry__1_i_7_n_0,i__carry__1_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \Saturation_out1_11_inferred__0/i__carry__2 
       (.CI(\Saturation_out1_11_inferred__0/i__carry__1_n_0 ),
        .CO({Saturation_out1_110_in,\Saturation_out1_11_inferred__0/i__carry__2_n_1 ,\Saturation_out1_11_inferred__0/i__carry__2_n_2 ,\Saturation_out1_11_inferred__0/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__2_i_1_n_0,i__carry__2_i_2_n_0,i__carry__2_i_3_n_0,i__carry__2_i_4_n_0}),
        .O(\NLW_Saturation_out1_11_inferred__0/i__carry__2_O_UNCONNECTED [3:0]),
        .S({i__carry__2_i_5_n_0,i__carry__2_i_6_n_0,i__carry__2_i_7_n_0,i__carry__2_i_8_n_0}));
  FDCE \Saturation_out1_reg[0] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[0]),
        .Q(Saturation_out1[0]));
  FDCE \Saturation_out1_reg[10] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[10]),
        .Q(Saturation_out1[10]));
  FDCE \Saturation_out1_reg[11] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[11]),
        .Q(Saturation_out1[11]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \Saturation_out1_reg[11]_i_2 
       (.CI(\Saturation_out1_reg[7]_i_2_n_0 ),
        .CO({\Saturation_out1_reg[11]_i_2_n_0 ,\Saturation_out1_reg[11]_i_2_n_1 ,\Saturation_out1_reg[11]_i_2_n_2 ,\Saturation_out1_reg[11]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(Product1_out1_10[11:8]),
        .S(p_1_in[11:8]));
  FDCE \Saturation_out1_reg[12] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[12]),
        .Q(Saturation_out1[12]));
  FDCE \Saturation_out1_reg[13] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[13]),
        .Q(Saturation_out1[13]));
  FDCE \Saturation_out1_reg[14] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[14]),
        .Q(Saturation_out1[14]));
  FDCE \Saturation_out1_reg[15] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[15]),
        .Q(Saturation_out1[15]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \Saturation_out1_reg[15]_i_2 
       (.CI(\Saturation_out1_reg[11]_i_2_n_0 ),
        .CO({\Saturation_out1_reg[15]_i_2_n_0 ,\Saturation_out1_reg[15]_i_2_n_1 ,\Saturation_out1_reg[15]_i_2_n_2 ,\Saturation_out1_reg[15]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(Product1_out1_10[15:12]),
        .S(p_1_in[15:12]));
  FDCE \Saturation_out1_reg[16] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[16]),
        .Q(Saturation_out1[16]));
  FDCE \Saturation_out1_reg[17] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[17]),
        .Q(Saturation_out1[17]));
  FDCE \Saturation_out1_reg[18] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[18]),
        .Q(Saturation_out1[18]));
  FDCE \Saturation_out1_reg[19] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[19]),
        .Q(Saturation_out1[19]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \Saturation_out1_reg[19]_i_2 
       (.CI(\Saturation_out1_reg[15]_i_2_n_0 ),
        .CO({\Saturation_out1_reg[19]_i_2_n_0 ,\Saturation_out1_reg[19]_i_2_n_1 ,\Saturation_out1_reg[19]_i_2_n_2 ,\Saturation_out1_reg[19]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(Product1_out1_10[19:16]),
        .S(p_1_in[19:16]));
  FDCE \Saturation_out1_reg[1] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[1]),
        .Q(Saturation_out1[1]));
  FDCE \Saturation_out1_reg[20] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[20]),
        .Q(Saturation_out1[20]));
  FDCE \Saturation_out1_reg[21] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[21]),
        .Q(Saturation_out1[21]));
  FDCE \Saturation_out1_reg[22] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[22]),
        .Q(Saturation_out1[22]));
  FDCE \Saturation_out1_reg[23] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[23]),
        .Q(Saturation_out1[23]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \Saturation_out1_reg[23]_i_2 
       (.CI(\Saturation_out1_reg[19]_i_2_n_0 ),
        .CO({\Saturation_out1_reg[23]_i_2_n_0 ,\Saturation_out1_reg[23]_i_2_n_1 ,\Saturation_out1_reg[23]_i_2_n_2 ,\Saturation_out1_reg[23]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(Product1_out1_10[23:20]),
        .S(p_1_in[23:20]));
  FDCE \Saturation_out1_reg[24] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[24]),
        .Q(Saturation_out1[24]));
  FDCE \Saturation_out1_reg[25] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[25]),
        .Q(Saturation_out1[25]));
  FDCE \Saturation_out1_reg[26] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[26]),
        .Q(Saturation_out1[26]));
  FDCE \Saturation_out1_reg[27] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[27]),
        .Q(Saturation_out1[27]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \Saturation_out1_reg[27]_i_2 
       (.CI(\Saturation_out1_reg[23]_i_2_n_0 ),
        .CO({\Saturation_out1_reg[27]_i_2_n_0 ,\Saturation_out1_reg[27]_i_2_n_1 ,\Saturation_out1_reg[27]_i_2_n_2 ,\Saturation_out1_reg[27]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(Product1_out1_10[27:24]),
        .S(p_1_in[27:24]));
  FDCE \Saturation_out1_reg[28] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[28]),
        .Q(Saturation_out1[28]));
  FDCE \Saturation_out1_reg[29] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[29]),
        .Q(Saturation_out1[29]));
  FDCE \Saturation_out1_reg[2] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[2]),
        .Q(Saturation_out1[2]));
  FDCE \Saturation_out1_reg[30] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[30]),
        .Q(Saturation_out1[30]));
  FDCE \Saturation_out1_reg[31] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[31]),
        .Q(Saturation_out1[31]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \Saturation_out1_reg[31]_i_2 
       (.CI(\Saturation_out1_reg[27]_i_2_n_0 ),
        .CO({\NLW_Saturation_out1_reg[31]_i_2_CO_UNCONNECTED [3],\Saturation_out1_reg[31]_i_2_n_1 ,\Saturation_out1_reg[31]_i_2_n_2 ,\Saturation_out1_reg[31]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(Product1_out1_10[31:28]),
        .S(p_1_in[31:28]));
  FDCE \Saturation_out1_reg[3] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[3]),
        .Q(Saturation_out1[3]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \Saturation_out1_reg[3]_i_2 
       (.CI(1'b0),
        .CO({\Saturation_out1_reg[3]_i_2_n_0 ,\Saturation_out1_reg[3]_i_2_n_1 ,\Saturation_out1_reg[3]_i_2_n_2 ,\Saturation_out1_reg[3]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,p_1_in[0]}),
        .O(Product1_out1_10[3:0]),
        .S({p_1_in[3:1],\Saturation_out1[3]_i_3_n_0 }));
  FDCE \Saturation_out1_reg[4] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[4]),
        .Q(Saturation_out1[4]));
  FDCE \Saturation_out1_reg[5] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[5]),
        .Q(Saturation_out1[5]));
  FDCE \Saturation_out1_reg[6] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[6]),
        .Q(Saturation_out1[6]));
  FDCE \Saturation_out1_reg[7] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[7]),
        .Q(Saturation_out1[7]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \Saturation_out1_reg[7]_i_2 
       (.CI(\Saturation_out1_reg[3]_i_2_n_0 ),
        .CO({\Saturation_out1_reg[7]_i_2_n_0 ,\Saturation_out1_reg[7]_i_2_n_1 ,\Saturation_out1_reg[7]_i_2_n_2 ,\Saturation_out1_reg[7]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(Product1_out1_10[7:4]),
        .S(p_1_in[7:4]));
  FDCE \Saturation_out1_reg[8] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[8]),
        .Q(Saturation_out1[8]));
  FDCE \Saturation_out1_reg[9] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(Saturation_out1_1[9]),
        .Q(Saturation_out1[9]));
  CARRY4 Sum1_out1_carry
       (.CI(1'b0),
        .CO({Sum1_out1_carry_n_0,Sum1_out1_carry_n_1,Sum1_out1_carry_n_2,Sum1_out1_carry_n_3}),
        .CYINIT(1'b1),
        .DI(D[3:0]),
        .O({Sum1_out1_carry_n_4,Sum1_out1_carry_n_5,Sum1_out1_carry_n_6,NLW_Sum1_out1_carry_O_UNCONNECTED[0]}),
        .S(Product1_out1_i_20_0));
  CARRY4 Sum1_out1_carry__0
       (.CI(Sum1_out1_carry_n_0),
        .CO({Sum1_out1_carry__0_n_0,Sum1_out1_carry__0_n_1,Sum1_out1_carry__0_n_2,Sum1_out1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(D[7:4]),
        .O({Sum1_out1_carry__0_n_4,Sum1_out1_carry__0_n_5,Sum1_out1_carry__0_n_6,Sum1_out1_carry__0_n_7}),
        .S(Product1_out1_i_21_0));
  CARRY4 Sum1_out1_carry__1
       (.CI(Sum1_out1_carry__0_n_0),
        .CO({\in_rsvd_1_reg[31]_0 ,Sum1_out1_carry__1_n_1,Sum1_out1_carry__1_n_2,Sum1_out1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({Q[11],D[10:8]}),
        .O({O[1],Sum1_out1_carry__1_n_5,Sum1_out1_carry__1_n_6,O[0]}),
        .S(S));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__0_i_1
       (.I0(Product_out1_20[7]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[7]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_1[3]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__0_i_2
       (.I0(Product_out1_20[6]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[6]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_1[2]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__0_i_3
       (.I0(Product_out1_20[5]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[5]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_1[1]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__0_i_4
       (.I0(Product_out1_20[4]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[4]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_1[0]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__1_i_1
       (.I0(Product_out1_20[11]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[11]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_2[3]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__1_i_2
       (.I0(Product_out1_20[10]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[10]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_2[2]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__1_i_3
       (.I0(Product_out1_20[9]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[9]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_2[1]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__1_i_4
       (.I0(Product_out1_20[8]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[8]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_2[0]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__2_i_1
       (.I0(Product_out1_20[15]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[15]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_3[3]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__2_i_2
       (.I0(Product_out1_20[14]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[14]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_3[2]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__2_i_3
       (.I0(Product_out1_20[13]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[13]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_3[1]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__2_i_4
       (.I0(Product_out1_20[12]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[12]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_3[0]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__3_i_1
       (.I0(Product_out1_20[19]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[19]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_4[3]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__3_i_2
       (.I0(Product_out1_20[18]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[18]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_4[2]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__3_i_3
       (.I0(Product_out1_20[17]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[17]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_4[1]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__3_i_4
       (.I0(Product_out1_20[16]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[16]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_4[0]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__4_i_1
       (.I0(Product_out1_20[23]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[23]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_5[3]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__4_i_2
       (.I0(Product_out1_20[22]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[22]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_5[2]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__4_i_3
       (.I0(Product_out1_20[21]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[21]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_5[1]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__4_i_4
       (.I0(Product_out1_20[20]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[20]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_5[0]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__5_i_1
       (.I0(Product_out1_20[27]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[27]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_6[3]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__5_i_2
       (.I0(Product_out1_20[26]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[26]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_6[2]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__5_i_3
       (.I0(Product_out1_20[25]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[25]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_6[1]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__5_i_4
       (.I0(Product_out1_20[24]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[24]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_6[0]));
  LUT3 #(
    .INIT(8'hAB)) 
    Sum2_out1_carry__6_i_1
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[31]),
        .O(DI[3]));
  LUT4 #(
    .INIT(16'hAB54)) 
    Sum2_out1_carry__6_i_2
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[31]),
        .I3(P[32]),
        .O(Gain1_out1_1__0[3]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__6_i_3
       (.I0(Product_out1_20[30]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[30]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0[2]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__6_i_4
       (.I0(Product_out1_20[29]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[29]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0[1]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry__6_i_5
       (.I0(Product_out1_20[28]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[28]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0[0]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry_i_1
       (.I0(Product_out1_20[3]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[3]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_0[3]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry_i_2
       (.I0(Product_out1_20[2]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[2]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_0[2]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry_i_3
       (.I0(Product_out1_20[1]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[1]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_0[1]));
  LUT6 #(
    .INIT(64'h0DF2F2F20D0D0DF2)) 
    Sum2_out1_carry_i_4
       (.I0(Product_out1_20[0]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .I3(P[0]),
        .I4(P[31]),
        .I5(P[32]),
        .O(Gain1_out1_1__0_0[0]));
  LUT6 #(
    .INIT(64'hE0000000FFFFFFFE)) 
    i__carry__0_i_1
       (.I0(Product1_out1_10[14]),
        .I1(Product1_out1_10[15]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__0_i_1_n_0));
  LUT6 #(
    .INIT(64'hE0000000FFFFFFFE)) 
    i__carry__0_i_2
       (.I0(Product1_out1_10[12]),
        .I1(Product1_out1_10[13]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__0_i_2_n_0));
  LUT6 #(
    .INIT(64'hE0000000FFFFFFFE)) 
    i__carry__0_i_3
       (.I0(Product1_out1_10[10]),
        .I1(Product1_out1_10[11]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__0_i_3_n_0));
  LUT6 #(
    .INIT(64'hE0000000FFFFFFFE)) 
    i__carry__0_i_4
       (.I0(Product1_out1_10[8]),
        .I1(Product1_out1_10[9]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    i__carry__0_i_5
       (.I0(Product1_out1_10[14]),
        .I1(Product1_out1_10[15]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__0_i_5_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    i__carry__0_i_6
       (.I0(Product1_out1_10[12]),
        .I1(Product1_out1_10[13]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__0_i_6_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    i__carry__0_i_7
       (.I0(Product1_out1_10[10]),
        .I1(Product1_out1_10[11]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__0_i_7_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    i__carry__0_i_8
       (.I0(Product1_out1_10[8]),
        .I1(Product1_out1_10[9]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__0_i_8_n_0));
  LUT6 #(
    .INIT(64'hE0000000FFFFFFFE)) 
    i__carry__1_i_1
       (.I0(Product1_out1_10[22]),
        .I1(Product1_out1_10[23]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__1_i_1_n_0));
  LUT6 #(
    .INIT(64'hE0000000FFFFFFFE)) 
    i__carry__1_i_2
       (.I0(Product1_out1_10[20]),
        .I1(Product1_out1_10[21]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__1_i_2_n_0));
  LUT6 #(
    .INIT(64'h80000000FFFFFFF8)) 
    i__carry__1_i_3
       (.I0(Product1_out1_10[18]),
        .I1(Product1_out1_10[19]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__1_i_3_n_0));
  LUT6 #(
    .INIT(64'hE0000000FFFFFFFE)) 
    i__carry__1_i_4
       (.I0(Product1_out1_10[16]),
        .I1(Product1_out1_10[17]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__1_i_4_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    i__carry__1_i_5
       (.I0(Product1_out1_10[22]),
        .I1(Product1_out1_10[23]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__1_i_5_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    i__carry__1_i_6
       (.I0(Product1_out1_10[20]),
        .I1(Product1_out1_10[21]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__1_i_6_n_0));
  LUT6 #(
    .INIT(64'h2000000000000002)) 
    i__carry__1_i_7
       (.I0(Product1_out1_10[19]),
        .I1(Product1_out1_10[18]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__1_i_7_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    i__carry__1_i_8
       (.I0(Product1_out1_10[16]),
        .I1(Product1_out1_10[17]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__1_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000FFFC8000FFFE)) 
    i__carry__2_i_1
       (.I0(Product1_out1_10[30]),
        .I1(Product1_out1__0_n_70),
        .I2(Product1_out1__0_n_69),
        .I3(p_1_in[31]),
        .I4(p_19_in),
        .I5(Product1_out1_10[31]),
        .O(i__carry__2_i_1_n_0));
  LUT6 #(
    .INIT(64'hE0000000FFFFFFFE)) 
    i__carry__2_i_2
       (.I0(Product1_out1_10[28]),
        .I1(Product1_out1_10[29]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__2_i_2_n_0));
  LUT6 #(
    .INIT(64'hE0000000FFFFFFFE)) 
    i__carry__2_i_3
       (.I0(Product1_out1_10[26]),
        .I1(Product1_out1_10[27]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__2_i_3_n_0));
  LUT6 #(
    .INIT(64'hE0000000FFFFFFFE)) 
    i__carry__2_i_4
       (.I0(Product1_out1_10[24]),
        .I1(Product1_out1_10[25]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__2_i_4_n_0));
  LUT6 #(
    .INIT(64'h0000000040000001)) 
    i__carry__2_i_5
       (.I0(Product1_out1_10[30]),
        .I1(Product1_out1__0_n_70),
        .I2(Product1_out1__0_n_69),
        .I3(p_1_in[31]),
        .I4(p_19_in),
        .I5(Product1_out1_10[31]),
        .O(i__carry__2_i_5_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    i__carry__2_i_6
       (.I0(Product1_out1_10[28]),
        .I1(Product1_out1_10[29]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__2_i_6_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    i__carry__2_i_7
       (.I0(Product1_out1_10[26]),
        .I1(Product1_out1_10[27]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__2_i_7_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    i__carry__2_i_8
       (.I0(Product1_out1_10[24]),
        .I1(Product1_out1_10[25]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry__2_i_8_n_0));
  LUT6 #(
    .INIT(64'hE0000000FFFFFFFE)) 
    i__carry_i_1
       (.I0(Product1_out1_10[6]),
        .I1(Product1_out1_10[7]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry_i_1_n_0));
  LUT6 #(
    .INIT(64'hE0000000FFFFFFFE)) 
    i__carry_i_2
       (.I0(Product1_out1_10[4]),
        .I1(Product1_out1_10[5]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry_i_2_n_0));
  LUT6 #(
    .INIT(64'hE0000000FFFFFFFE)) 
    i__carry_i_3
       (.I0(Product1_out1_10[2]),
        .I1(Product1_out1_10[3]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry_i_3_n_0));
  LUT6 #(
    .INIT(64'hE0000000FFFFFFFE)) 
    i__carry_i_4
       (.I0(Product1_out1_10[0]),
        .I1(Product1_out1_10[1]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry_i_4_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    i__carry_i_5
       (.I0(Product1_out1_10[6]),
        .I1(Product1_out1_10[7]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry_i_5_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    i__carry_i_6
       (.I0(Product1_out1_10[4]),
        .I1(Product1_out1_10[5]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry_i_6_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    i__carry_i_7
       (.I0(Product1_out1_10[2]),
        .I1(Product1_out1_10[3]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry_i_7_n_0));
  LUT6 #(
    .INIT(64'h1FFFFFFF00000001)) 
    i__carry_i_8
       (.I0(Product1_out1_10[0]),
        .I1(Product1_out1_10[1]),
        .I2(Product1_out1__0_n_69),
        .I3(Product1_out1__0_n_70),
        .I4(p_1_in[31]),
        .I5(p_19_in),
        .O(i__carry_i_8_n_0));
  FDCE \in_rsvd_1_reg[20] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(D[0]),
        .Q(Q[0]));
  FDCE \in_rsvd_1_reg[21] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(D[1]),
        .Q(Q[1]));
  FDCE \in_rsvd_1_reg[22] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(D[2]),
        .Q(Q[2]));
  FDCE \in_rsvd_1_reg[23] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(D[3]),
        .Q(Q[3]));
  FDCE \in_rsvd_1_reg[24] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(D[4]),
        .Q(Q[4]));
  FDCE \in_rsvd_1_reg[25] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(D[5]),
        .Q(Q[5]));
  FDCE \in_rsvd_1_reg[26] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(D[6]),
        .Q(Q[6]));
  FDCE \in_rsvd_1_reg[27] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(D[7]),
        .Q(Q[7]));
  FDCE \in_rsvd_1_reg[28] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(D[8]),
        .Q(Q[8]));
  FDCE \in_rsvd_1_reg[29] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(D[9]),
        .Q(Q[9]));
  FDCE \in_rsvd_1_reg[30] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(D[10]),
        .Q(Q[10]));
  FDCE \in_rsvd_1_reg[31] 
       (.C(IPCORE_CLK),
        .CE(E),
        .CLR(\Product_out1_1_reg[0]__1_0 ),
        .D(D[11]),
        .Q(Q[11]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[0]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[0]),
        .O(\read_reg_Out2[31]_i_4_0 [0]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[10]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[10]),
        .O(\read_reg_Out2[31]_i_4_0 [10]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[11]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[11]),
        .O(\read_reg_Out2[31]_i_4_0 [11]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[12]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[12]),
        .O(\read_reg_Out2[31]_i_4_0 [12]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[13]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[13]),
        .O(\read_reg_Out2[31]_i_4_0 [13]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[14]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[14]),
        .O(\read_reg_Out2[31]_i_4_0 [14]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[15]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[15]),
        .O(\read_reg_Out2[31]_i_4_0 [15]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[16]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[16]),
        .O(\read_reg_Out2[31]_i_4_0 [16]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[17]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[17]),
        .O(\read_reg_Out2[31]_i_4_0 [17]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[18]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[18]),
        .O(\read_reg_Out2[31]_i_4_0 [18]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[19]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[19]),
        .O(\read_reg_Out2[31]_i_4_0 [19]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[1]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[1]),
        .O(\read_reg_Out2[31]_i_4_0 [1]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[20]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[20]),
        .O(\read_reg_Out2[31]_i_4_0 [20]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[21]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[21]),
        .O(\read_reg_Out2[31]_i_4_0 [21]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[22]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[22]),
        .O(\read_reg_Out2[31]_i_4_0 [22]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[23]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[23]),
        .O(\read_reg_Out2[31]_i_4_0 [23]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[24]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[24]),
        .O(\read_reg_Out2[31]_i_4_0 [24]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[25]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[25]),
        .O(\read_reg_Out2[31]_i_4_0 [25]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[26]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[26]),
        .O(\read_reg_Out2[31]_i_4_0 [26]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[27]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[27]),
        .O(\read_reg_Out2[31]_i_4_0 [27]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[28]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[28]),
        .O(DI[0]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[29]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[29]),
        .O(DI[1]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[2]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[2]),
        .O(\read_reg_Out2[31]_i_4_0 [2]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[30]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[30]),
        .O(DI[2]));
  LUT3 #(
    .INIT(8'h0E)) 
    \read_reg_Out2[31]_i_1 
       (.I0(Product_out1_20[31]),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_21__0),
        .O(\read_reg_Out2[31]_i_4_0 [28]));
  LUT3 #(
    .INIT(8'hA8)) 
    \read_reg_Out2[31]_i_3 
       (.I0(p_19_in0_in),
        .I1(\read_reg_Out2[31]_i_5_n_0 ),
        .I2(\read_reg_Out2[31]_i_6_n_0 ),
        .O(Product_out1_2112_out));
  LUT3 #(
    .INIT(8'h0E)) 
    \read_reg_Out2[31]_i_4 
       (.I0(\read_reg_Out2[31]_i_7_n_0 ),
        .I1(\read_reg_Out2[31]_i_8_n_0 ),
        .I2(p_19_in0_in),
        .O(Product_out1_21__0));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \read_reg_Out2[31]_i_5 
       (.I0(Product_out1_1_reg[57]),
        .I1(Product_out1_1_reg[58]),
        .I2(Product_out1_1_reg[59]),
        .I3(Product_out1_1_reg[60]),
        .I4(Product_out1_1_reg[61]),
        .I5(Product_out1_1_reg[62]),
        .O(\read_reg_Out2[31]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \read_reg_Out2[31]_i_6 
       (.I0(Product_out1_1_reg[51]),
        .I1(Product_out1_1_reg[52]),
        .I2(Product_out1_1_reg[53]),
        .I3(Product_out1_1_reg[54]),
        .I4(Product_out1_1_reg[55]),
        .I5(Product_out1_1_reg[56]),
        .O(\read_reg_Out2[31]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \read_reg_Out2[31]_i_7 
       (.I0(Product_out1_1_reg[58]),
        .I1(Product_out1_1_reg[59]),
        .I2(Product_out1_1_reg[57]),
        .I3(Product_out1_1_reg[61]),
        .I4(Product_out1_1_reg[62]),
        .I5(Product_out1_1_reg[60]),
        .O(\read_reg_Out2[31]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \read_reg_Out2[31]_i_8 
       (.I0(Product_out1_1_reg[52]),
        .I1(Product_out1_1_reg[53]),
        .I2(Product_out1_1_reg[51]),
        .I3(Product_out1_1_reg[55]),
        .I4(Product_out1_1_reg[56]),
        .I5(Product_out1_1_reg[54]),
        .O(\read_reg_Out2[31]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[3]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[3]),
        .O(\read_reg_Out2[31]_i_4_0 [3]));
  LUT4 #(
    .INIT(16'h56AA)) 
    \read_reg_Out2[3]_i_3 
       (.I0(Product_out1_1_reg[20]),
        .I1(\read_reg_Out2[3]_i_4_n_0 ),
        .I2(\read_reg_Out2[3]_i_5_n_0 ),
        .I3(p_19_in0_in),
        .O(\read_reg_Out2[3]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \read_reg_Out2[3]_i_4 
       (.I0(\Product_out1_1_reg[0]__1_n_0 ),
        .I1(Product_out1_carry_n_4),
        .I2(\Product_out1_1_reg[2]__1_n_0 ),
        .I3(\Product_out1_1_reg[1]__1_n_0 ),
        .O(\read_reg_Out2[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \read_reg_Out2[3]_i_5 
       (.I0(\read_reg_Out2[3]_i_6_n_0 ),
        .I1(p_2_in4_in),
        .I2(\Product_out1_1_reg[15]__1_n_0 ),
        .I3(p_0_in2_in),
        .I4(p_1_in3_in),
        .I5(\read_reg_Out2[3]_i_7_n_0 ),
        .O(\read_reg_Out2[3]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \read_reg_Out2[3]_i_6 
       (.I0(\Product_out1_1_reg[5]__1_n_0 ),
        .I1(\Product_out1_1_reg[6]__1_n_0 ),
        .I2(\Product_out1_1_reg[3]__1_n_0 ),
        .I3(\Product_out1_1_reg[4]__1_n_0 ),
        .I4(\read_reg_Out2[3]_i_8_n_0 ),
        .O(\read_reg_Out2[3]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \read_reg_Out2[3]_i_7 
       (.I0(\Product_out1_1_reg[12]__1_n_0 ),
        .I1(\Product_out1_1_reg[11]__1_n_0 ),
        .I2(\Product_out1_1_reg[14]__1_n_0 ),
        .I3(\Product_out1_1_reg[13]__1_n_0 ),
        .O(\read_reg_Out2[3]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \read_reg_Out2[3]_i_8 
       (.I0(\Product_out1_1_reg[8]__1_n_0 ),
        .I1(\Product_out1_1_reg[7]__1_n_0 ),
        .I2(\Product_out1_1_reg[10]__1_n_0 ),
        .I3(\Product_out1_1_reg[9]__1_n_0 ),
        .O(\read_reg_Out2[3]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[4]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[4]),
        .O(\read_reg_Out2[31]_i_4_0 [4]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[5]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[5]),
        .O(\read_reg_Out2[31]_i_4_0 [5]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[6]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[6]),
        .O(\read_reg_Out2[31]_i_4_0 [6]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[7]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[7]),
        .O(\read_reg_Out2[31]_i_4_0 [7]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[8]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[8]),
        .O(\read_reg_Out2[31]_i_4_0 [8]));
  LUT3 #(
    .INIT(8'hBA)) 
    \read_reg_Out2[9]_i_1 
       (.I0(Product_out1_21__0),
        .I1(Product_out1_2112_out),
        .I2(Product_out1_20[9]),
        .O(\read_reg_Out2[31]_i_4_0 [9]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \read_reg_Out2_reg[11]_i_2 
       (.CI(\read_reg_Out2_reg[7]_i_2_n_0 ),
        .CO({\read_reg_Out2_reg[11]_i_2_n_0 ,\read_reg_Out2_reg[11]_i_2_n_1 ,\read_reg_Out2_reg[11]_i_2_n_2 ,\read_reg_Out2_reg[11]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(Product_out1_20[11:8]),
        .S(Product_out1_1_reg[31:28]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \read_reg_Out2_reg[15]_i_2 
       (.CI(\read_reg_Out2_reg[11]_i_2_n_0 ),
        .CO({\read_reg_Out2_reg[15]_i_2_n_0 ,\read_reg_Out2_reg[15]_i_2_n_1 ,\read_reg_Out2_reg[15]_i_2_n_2 ,\read_reg_Out2_reg[15]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(Product_out1_20[15:12]),
        .S(Product_out1_1_reg[35:32]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \read_reg_Out2_reg[19]_i_2 
       (.CI(\read_reg_Out2_reg[15]_i_2_n_0 ),
        .CO({\read_reg_Out2_reg[19]_i_2_n_0 ,\read_reg_Out2_reg[19]_i_2_n_1 ,\read_reg_Out2_reg[19]_i_2_n_2 ,\read_reg_Out2_reg[19]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(Product_out1_20[19:16]),
        .S(Product_out1_1_reg[39:36]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \read_reg_Out2_reg[23]_i_2 
       (.CI(\read_reg_Out2_reg[19]_i_2_n_0 ),
        .CO({\read_reg_Out2_reg[23]_i_2_n_0 ,\read_reg_Out2_reg[23]_i_2_n_1 ,\read_reg_Out2_reg[23]_i_2_n_2 ,\read_reg_Out2_reg[23]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(Product_out1_20[23:20]),
        .S(Product_out1_1_reg[43:40]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \read_reg_Out2_reg[27]_i_2 
       (.CI(\read_reg_Out2_reg[23]_i_2_n_0 ),
        .CO({\read_reg_Out2_reg[27]_i_2_n_0 ,\read_reg_Out2_reg[27]_i_2_n_1 ,\read_reg_Out2_reg[27]_i_2_n_2 ,\read_reg_Out2_reg[27]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(Product_out1_20[27:24]),
        .S(Product_out1_1_reg[47:44]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \read_reg_Out2_reg[31]_i_2 
       (.CI(\read_reg_Out2_reg[27]_i_2_n_0 ),
        .CO({\NLW_read_reg_Out2_reg[31]_i_2_CO_UNCONNECTED [3],\read_reg_Out2_reg[31]_i_2_n_1 ,\read_reg_Out2_reg[31]_i_2_n_2 ,\read_reg_Out2_reg[31]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(Product_out1_20[31:28]),
        .S(Product_out1_1_reg[51:48]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \read_reg_Out2_reg[3]_i_2 
       (.CI(1'b0),
        .CO({\read_reg_Out2_reg[3]_i_2_n_0 ,\read_reg_Out2_reg[3]_i_2_n_1 ,\read_reg_Out2_reg[3]_i_2_n_2 ,\read_reg_Out2_reg[3]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,Product_out1_1_reg[20]}),
        .O(Product_out1_20[3:0]),
        .S({Product_out1_1_reg[23:21],\read_reg_Out2[3]_i_3_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \read_reg_Out2_reg[7]_i_2 
       (.CI(\read_reg_Out2_reg[3]_i_2_n_0 ),
        .CO({\read_reg_Out2_reg[7]_i_2_n_0 ,\read_reg_Out2_reg[7]_i_2_n_1 ,\read_reg_Out2_reg[7]_i_2_n_2 ,\read_reg_Out2_reg[7]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(Product_out1_20[7:4]),
        .S(Product_out1_1_reg[27:24]));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
