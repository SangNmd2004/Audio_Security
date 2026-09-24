-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
-- Date        : Tue Sep 22 19:45:55 2026
-- Host        : Admin-PC running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               d:/XilinxProjects/project_3/project_3.gen/sources_1/bd/design_1/ip/design_1_ADPCMDeco_ip_0_0/design_1_ADPCMDeco_ip_0_0_sim_netlist.vhdl
-- Design      : design_1_ADPCMDeco_ip_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_generic is
  port (
    D : out STD_LOGIC_VECTOR ( 11 downto 0 );
    \data_int_reg[11]_0\ : out STD_LOGIC_VECTOR ( 11 downto 0 );
    \data_int_reg[11]_1\ : out STD_LOGIC_VECTOR ( 11 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 11 downto 0 );
    \Out_tmp_reg[11]\ : in STD_LOGIC_VECTOR ( 11 downto 0 );
    w_d1 : in STD_LOGIC;
    cache_valid : in STD_LOGIC;
    AXI4_Stream_Slave_TVALID : in STD_LOGIC;
    \data_int_reg[1]_0\ : in STD_LOGIC;
    \data_int_reg[1]_1\ : in STD_LOGIC;
    \data_int_reg[1]_2\ : in STD_LOGIC;
    IPCORE_CLK : in STD_LOGIC;
    AXI4_Stream_Slave_TDATA : in STD_LOGIC_VECTOR ( 11 downto 0 );
    ADDRA : in STD_LOGIC_VECTOR ( 1 downto 0 );
    wr_addr : in STD_LOGIC_VECTOR ( 1 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_generic : entity is "ADPCMDeco_ip_SimpleDualPortRAM_generic";
end design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_generic;

architecture STRUCTURE of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_generic is
  signal \^data_int_reg[11]_0\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal p_1_out : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal wr_en : STD_LOGIC;
  signal NLW_ram_reg_0_3_0_5_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_ram_reg_0_3_6_11_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \Out_tmp[0]_i_1\ : label is "soft_lutpair57";
  attribute SOFT_HLUTNM of \Out_tmp[10]_i_1\ : label is "soft_lutpair67";
  attribute SOFT_HLUTNM of \Out_tmp[11]_i_2\ : label is "soft_lutpair68";
  attribute SOFT_HLUTNM of \Out_tmp[1]_i_1\ : label is "soft_lutpair58";
  attribute SOFT_HLUTNM of \Out_tmp[2]_i_1\ : label is "soft_lutpair59";
  attribute SOFT_HLUTNM of \Out_tmp[3]_i_1\ : label is "soft_lutpair60";
  attribute SOFT_HLUTNM of \Out_tmp[4]_i_1\ : label is "soft_lutpair61";
  attribute SOFT_HLUTNM of \Out_tmp[5]_i_1\ : label is "soft_lutpair62";
  attribute SOFT_HLUTNM of \Out_tmp[6]_i_1\ : label is "soft_lutpair63";
  attribute SOFT_HLUTNM of \Out_tmp[7]_i_1\ : label is "soft_lutpair64";
  attribute SOFT_HLUTNM of \Out_tmp[8]_i_1\ : label is "soft_lutpair65";
  attribute SOFT_HLUTNM of \Out_tmp[9]_i_1\ : label is "soft_lutpair66";
  attribute SOFT_HLUTNM of \cache_data[0]_i_1\ : label is "soft_lutpair57";
  attribute SOFT_HLUTNM of \cache_data[10]_i_1\ : label is "soft_lutpair67";
  attribute SOFT_HLUTNM of \cache_data[11]_i_2\ : label is "soft_lutpair68";
  attribute SOFT_HLUTNM of \cache_data[1]_i_1\ : label is "soft_lutpair58";
  attribute SOFT_HLUTNM of \cache_data[2]_i_1\ : label is "soft_lutpair59";
  attribute SOFT_HLUTNM of \cache_data[3]_i_1\ : label is "soft_lutpair60";
  attribute SOFT_HLUTNM of \cache_data[4]_i_1\ : label is "soft_lutpair61";
  attribute SOFT_HLUTNM of \cache_data[5]_i_1\ : label is "soft_lutpair62";
  attribute SOFT_HLUTNM of \cache_data[6]_i_1\ : label is "soft_lutpair63";
  attribute SOFT_HLUTNM of \cache_data[7]_i_1\ : label is "soft_lutpair64";
  attribute SOFT_HLUTNM of \cache_data[8]_i_1\ : label is "soft_lutpair65";
  attribute SOFT_HLUTNM of \cache_data[9]_i_1\ : label is "soft_lutpair66";
  attribute METHODOLOGY_DRC_VIOS : string;
  attribute METHODOLOGY_DRC_VIOS of ram_reg_0_3_0_5 : label is "";
  attribute RTL_RAM_BITS : integer;
  attribute RTL_RAM_BITS of ram_reg_0_3_0_5 : label is 128;
  attribute RTL_RAM_NAME : string;
  attribute RTL_RAM_NAME of ram_reg_0_3_0_5 : label is "U0/u_ADPCMDeco_ip_axi4_stream_slave_inst/u_ADPCMDeco_ip_fifo_data_inst/u_ADPCMDeco_ip_fifo_data_classic_ram/ram";
  attribute RTL_RAM_TYPE : string;
  attribute RTL_RAM_TYPE of ram_reg_0_3_0_5 : label is "RAM_SDP";
  attribute ram_addr_begin : integer;
  attribute ram_addr_begin of ram_reg_0_3_0_5 : label is 0;
  attribute ram_addr_end : integer;
  attribute ram_addr_end of ram_reg_0_3_0_5 : label is 3;
  attribute ram_offset : integer;
  attribute ram_offset of ram_reg_0_3_0_5 : label is 0;
  attribute ram_slice_begin : integer;
  attribute ram_slice_begin of ram_reg_0_3_0_5 : label is 0;
  attribute ram_slice_end : integer;
  attribute ram_slice_end of ram_reg_0_3_0_5 : label is 5;
  attribute METHODOLOGY_DRC_VIOS of ram_reg_0_3_6_11 : label is "";
  attribute RTL_RAM_BITS of ram_reg_0_3_6_11 : label is 128;
  attribute RTL_RAM_NAME of ram_reg_0_3_6_11 : label is "U0/u_ADPCMDeco_ip_axi4_stream_slave_inst/u_ADPCMDeco_ip_fifo_data_inst/u_ADPCMDeco_ip_fifo_data_classic_ram/ram";
  attribute RTL_RAM_TYPE of ram_reg_0_3_6_11 : label is "RAM_SDP";
  attribute ram_addr_begin of ram_reg_0_3_6_11 : label is 0;
  attribute ram_addr_end of ram_reg_0_3_6_11 : label is 3;
  attribute ram_offset of ram_reg_0_3_6_11 : label is 0;
  attribute ram_slice_begin of ram_reg_0_3_6_11 : label is 6;
  attribute ram_slice_end of ram_reg_0_3_6_11 : label is 11;
begin
  \data_int_reg[11]_0\(11 downto 0) <= \^data_int_reg[11]_0\(11 downto 0);
\Out_tmp[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(0),
      I1 => \^data_int_reg[11]_0\(0),
      I2 => \Out_tmp_reg[11]\(0),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(0)
    );
\Out_tmp[10]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(10),
      I1 => \^data_int_reg[11]_0\(10),
      I2 => \Out_tmp_reg[11]\(10),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(10)
    );
\Out_tmp[11]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(11),
      I1 => \^data_int_reg[11]_0\(11),
      I2 => \Out_tmp_reg[11]\(11),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(11)
    );
\Out_tmp[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(1),
      I1 => \^data_int_reg[11]_0\(1),
      I2 => \Out_tmp_reg[11]\(1),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(1)
    );
\Out_tmp[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(2),
      I1 => \^data_int_reg[11]_0\(2),
      I2 => \Out_tmp_reg[11]\(2),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(2)
    );
\Out_tmp[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(3),
      I1 => \^data_int_reg[11]_0\(3),
      I2 => \Out_tmp_reg[11]\(3),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(3)
    );
\Out_tmp[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(4),
      I1 => \^data_int_reg[11]_0\(4),
      I2 => \Out_tmp_reg[11]\(4),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(4)
    );
\Out_tmp[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(5),
      I1 => \^data_int_reg[11]_0\(5),
      I2 => \Out_tmp_reg[11]\(5),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(5)
    );
\Out_tmp[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(6),
      I1 => \^data_int_reg[11]_0\(6),
      I2 => \Out_tmp_reg[11]\(6),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(6)
    );
\Out_tmp[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(7),
      I1 => \^data_int_reg[11]_0\(7),
      I2 => \Out_tmp_reg[11]\(7),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(7)
    );
\Out_tmp[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(8),
      I1 => \^data_int_reg[11]_0\(8),
      I2 => \Out_tmp_reg[11]\(8),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(8)
    );
\Out_tmp[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(9),
      I1 => \^data_int_reg[11]_0\(9),
      I2 => \Out_tmp_reg[11]\(9),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(9)
    );
\cache_data[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[11]_0\(0),
      I1 => \Out_tmp_reg[11]\(0),
      I2 => w_d1,
      O => \data_int_reg[11]_1\(0)
    );
\cache_data[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[11]_0\(10),
      I1 => \Out_tmp_reg[11]\(10),
      I2 => w_d1,
      O => \data_int_reg[11]_1\(10)
    );
\cache_data[11]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[11]_0\(11),
      I1 => \Out_tmp_reg[11]\(11),
      I2 => w_d1,
      O => \data_int_reg[11]_1\(11)
    );
\cache_data[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[11]_0\(1),
      I1 => \Out_tmp_reg[11]\(1),
      I2 => w_d1,
      O => \data_int_reg[11]_1\(1)
    );
\cache_data[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[11]_0\(2),
      I1 => \Out_tmp_reg[11]\(2),
      I2 => w_d1,
      O => \data_int_reg[11]_1\(2)
    );
\cache_data[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[11]_0\(3),
      I1 => \Out_tmp_reg[11]\(3),
      I2 => w_d1,
      O => \data_int_reg[11]_1\(3)
    );
\cache_data[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[11]_0\(4),
      I1 => \Out_tmp_reg[11]\(4),
      I2 => w_d1,
      O => \data_int_reg[11]_1\(4)
    );
\cache_data[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[11]_0\(5),
      I1 => \Out_tmp_reg[11]\(5),
      I2 => w_d1,
      O => \data_int_reg[11]_1\(5)
    );
\cache_data[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[11]_0\(6),
      I1 => \Out_tmp_reg[11]\(6),
      I2 => w_d1,
      O => \data_int_reg[11]_1\(6)
    );
\cache_data[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[11]_0\(7),
      I1 => \Out_tmp_reg[11]\(7),
      I2 => w_d1,
      O => \data_int_reg[11]_1\(7)
    );
\cache_data[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[11]_0\(8),
      I1 => \Out_tmp_reg[11]\(8),
      I2 => w_d1,
      O => \data_int_reg[11]_1\(8)
    );
\cache_data[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[11]_0\(9),
      I1 => \Out_tmp_reg[11]\(9),
      I2 => w_d1,
      O => \data_int_reg[11]_1\(9)
    );
\data_int_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => p_1_out(0),
      Q => \^data_int_reg[11]_0\(0),
      R => '0'
    );
\data_int_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => p_1_out(10),
      Q => \^data_int_reg[11]_0\(10),
      R => '0'
    );
\data_int_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => p_1_out(11),
      Q => \^data_int_reg[11]_0\(11),
      R => '0'
    );
\data_int_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => p_1_out(1),
      Q => \^data_int_reg[11]_0\(1),
      R => '0'
    );
\data_int_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => p_1_out(2),
      Q => \^data_int_reg[11]_0\(2),
      R => '0'
    );
\data_int_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => p_1_out(3),
      Q => \^data_int_reg[11]_0\(3),
      R => '0'
    );
\data_int_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => p_1_out(4),
      Q => \^data_int_reg[11]_0\(4),
      R => '0'
    );
\data_int_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => p_1_out(5),
      Q => \^data_int_reg[11]_0\(5),
      R => '0'
    );
\data_int_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => p_1_out(6),
      Q => \^data_int_reg[11]_0\(6),
      R => '0'
    );
\data_int_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => p_1_out(7),
      Q => \^data_int_reg[11]_0\(7),
      R => '0'
    );
\data_int_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => p_1_out(8),
      Q => \^data_int_reg[11]_0\(8),
      R => '0'
    );
\data_int_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => p_1_out(9),
      Q => \^data_int_reg[11]_0\(9),
      R => '0'
    );
ram_reg_0_3_0_5: unisim.vcomponents.RAM32M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(4 downto 2) => B"000",
      ADDRA(1 downto 0) => ADDRA(1 downto 0),
      ADDRB(4 downto 2) => B"000",
      ADDRB(1 downto 0) => ADDRA(1 downto 0),
      ADDRC(4 downto 2) => B"000",
      ADDRC(1 downto 0) => ADDRA(1 downto 0),
      ADDRD(4 downto 2) => B"000",
      ADDRD(1 downto 0) => wr_addr(1 downto 0),
      DIA(1 downto 0) => AXI4_Stream_Slave_TDATA(1 downto 0),
      DIB(1 downto 0) => AXI4_Stream_Slave_TDATA(3 downto 2),
      DIC(1 downto 0) => AXI4_Stream_Slave_TDATA(5 downto 4),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => p_1_out(1 downto 0),
      DOB(1 downto 0) => p_1_out(3 downto 2),
      DOC(1 downto 0) => p_1_out(5 downto 4),
      DOD(1 downto 0) => NLW_ram_reg_0_3_0_5_DOD_UNCONNECTED(1 downto 0),
      WCLK => IPCORE_CLK,
      WE => wr_en
    );
\ram_reg_0_3_0_5_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AA8A"
    )
        port map (
      I0 => AXI4_Stream_Slave_TVALID,
      I1 => \data_int_reg[1]_0\,
      I2 => \data_int_reg[1]_1\,
      I3 => \data_int_reg[1]_2\,
      O => wr_en
    );
ram_reg_0_3_6_11: unisim.vcomponents.RAM32M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(4 downto 2) => B"000",
      ADDRA(1 downto 0) => ADDRA(1 downto 0),
      ADDRB(4 downto 2) => B"000",
      ADDRB(1 downto 0) => ADDRA(1 downto 0),
      ADDRC(4 downto 2) => B"000",
      ADDRC(1 downto 0) => ADDRA(1 downto 0),
      ADDRD(4 downto 2) => B"000",
      ADDRD(1 downto 0) => wr_addr(1 downto 0),
      DIA(1 downto 0) => AXI4_Stream_Slave_TDATA(7 downto 6),
      DIB(1 downto 0) => AXI4_Stream_Slave_TDATA(9 downto 8),
      DIC(1 downto 0) => AXI4_Stream_Slave_TDATA(11 downto 10),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => p_1_out(7 downto 6),
      DOB(1 downto 0) => p_1_out(9 downto 8),
      DOC(1 downto 0) => p_1_out(11 downto 10),
      DOD(1 downto 0) => NLW_ram_reg_0_3_6_11_DOD_UNCONNECTED(1 downto 0),
      WCLK => IPCORE_CLK,
      WE => wr_en
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_generic_0 is
  port (
    D : out STD_LOGIC_VECTOR ( 31 downto 0 );
    \data_int_reg[31]_0\ : out STD_LOGIC_VECTOR ( 31 downto 0 );
    \data_int_reg[31]_1\ : out STD_LOGIC_VECTOR ( 31 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 31 downto 0 );
    \Out_tmp_reg[31]\ : in STD_LOGIC_VECTOR ( 31 downto 0 );
    w_d1 : in STD_LOGIC;
    cache_valid : in STD_LOGIC;
    Push : in STD_LOGIC;
    \data_int_reg[1]_0\ : in STD_LOGIC;
    \data_int_reg[1]_1\ : in STD_LOGIC;
    \data_int_reg[1]_2\ : in STD_LOGIC;
    IPCORE_CLK : in STD_LOGIC;
    wr_din : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ADDRA : in STD_LOGIC_VECTOR ( 1 downto 0 );
    ADDRD : in STD_LOGIC_VECTOR ( 1 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_generic_0 : entity is "ADPCMDeco_ip_SimpleDualPortRAM_generic";
end design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_generic_0;

architecture STRUCTURE of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_generic_0 is
  signal \^data_int_reg[31]_0\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \p_1_out__0\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal wr_en : STD_LOGIC;
  signal NLW_ram_reg_0_3_0_5_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_ram_reg_0_3_12_17_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_ram_reg_0_3_18_23_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_ram_reg_0_3_24_29_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_ram_reg_0_3_30_31_DOB_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_ram_reg_0_3_30_31_DOC_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_ram_reg_0_3_30_31_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_ram_reg_0_3_6_11_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \Out_tmp[0]_i_1__0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \Out_tmp[10]_i_1__0\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \Out_tmp[11]_i_1__0\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \Out_tmp[12]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \Out_tmp[13]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \Out_tmp[14]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \Out_tmp[15]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \Out_tmp[16]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \Out_tmp[17]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \Out_tmp[18]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \Out_tmp[19]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \Out_tmp[1]_i_1__0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \Out_tmp[20]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \Out_tmp[21]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \Out_tmp[22]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \Out_tmp[23]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \Out_tmp[24]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \Out_tmp[25]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \Out_tmp[26]_i_1\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \Out_tmp[27]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \Out_tmp[28]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \Out_tmp[29]_i_1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \Out_tmp[2]_i_1__0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \Out_tmp[30]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \Out_tmp[31]_i_2\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \Out_tmp[3]_i_1__0\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \Out_tmp[4]_i_1__0\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \Out_tmp[5]_i_1__0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \Out_tmp[6]_i_1__0\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \Out_tmp[7]_i_1__0\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \Out_tmp[8]_i_1__0\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \Out_tmp[9]_i_1__0\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \cache_data[0]_i_1__0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \cache_data[10]_i_1__0\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \cache_data[11]_i_1__0\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \cache_data[12]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \cache_data[13]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \cache_data[14]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \cache_data[15]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \cache_data[16]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \cache_data[17]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \cache_data[18]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \cache_data[19]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \cache_data[1]_i_1__0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \cache_data[20]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \cache_data[21]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \cache_data[22]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \cache_data[23]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \cache_data[24]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \cache_data[25]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \cache_data[26]_i_1\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \cache_data[27]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \cache_data[28]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \cache_data[29]_i_1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \cache_data[2]_i_1__0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \cache_data[30]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \cache_data[31]_i_2\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \cache_data[3]_i_1__0\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \cache_data[4]_i_1__0\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \cache_data[5]_i_1__0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \cache_data[6]_i_1__0\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \cache_data[7]_i_1__0\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \cache_data[8]_i_1__0\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \cache_data[9]_i_1__0\ : label is "soft_lutpair14";
  attribute METHODOLOGY_DRC_VIOS : string;
  attribute METHODOLOGY_DRC_VIOS of ram_reg_0_3_0_5 : label is "";
  attribute RTL_RAM_BITS : integer;
  attribute RTL_RAM_BITS of ram_reg_0_3_0_5 : label is 128;
  attribute RTL_RAM_NAME : string;
  attribute RTL_RAM_NAME of ram_reg_0_3_0_5 : label is "U0/u_ADPCMDeco_ip_axi4_stream_master_inst/u_ADPCMDeco_ip_fifo_data_OUT_inst/u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic/ram";
  attribute RTL_RAM_TYPE : string;
  attribute RTL_RAM_TYPE of ram_reg_0_3_0_5 : label is "RAM_SDP";
  attribute ram_addr_begin : integer;
  attribute ram_addr_begin of ram_reg_0_3_0_5 : label is 0;
  attribute ram_addr_end : integer;
  attribute ram_addr_end of ram_reg_0_3_0_5 : label is 3;
  attribute ram_offset : integer;
  attribute ram_offset of ram_reg_0_3_0_5 : label is 0;
  attribute ram_slice_begin : integer;
  attribute ram_slice_begin of ram_reg_0_3_0_5 : label is 0;
  attribute ram_slice_end : integer;
  attribute ram_slice_end of ram_reg_0_3_0_5 : label is 5;
  attribute METHODOLOGY_DRC_VIOS of ram_reg_0_3_12_17 : label is "";
  attribute RTL_RAM_BITS of ram_reg_0_3_12_17 : label is 128;
  attribute RTL_RAM_NAME of ram_reg_0_3_12_17 : label is "U0/u_ADPCMDeco_ip_axi4_stream_master_inst/u_ADPCMDeco_ip_fifo_data_OUT_inst/u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic/ram";
  attribute RTL_RAM_TYPE of ram_reg_0_3_12_17 : label is "RAM_SDP";
  attribute ram_addr_begin of ram_reg_0_3_12_17 : label is 0;
  attribute ram_addr_end of ram_reg_0_3_12_17 : label is 3;
  attribute ram_offset of ram_reg_0_3_12_17 : label is 0;
  attribute ram_slice_begin of ram_reg_0_3_12_17 : label is 12;
  attribute ram_slice_end of ram_reg_0_3_12_17 : label is 17;
  attribute METHODOLOGY_DRC_VIOS of ram_reg_0_3_18_23 : label is "";
  attribute RTL_RAM_BITS of ram_reg_0_3_18_23 : label is 128;
  attribute RTL_RAM_NAME of ram_reg_0_3_18_23 : label is "U0/u_ADPCMDeco_ip_axi4_stream_master_inst/u_ADPCMDeco_ip_fifo_data_OUT_inst/u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic/ram";
  attribute RTL_RAM_TYPE of ram_reg_0_3_18_23 : label is "RAM_SDP";
  attribute ram_addr_begin of ram_reg_0_3_18_23 : label is 0;
  attribute ram_addr_end of ram_reg_0_3_18_23 : label is 3;
  attribute ram_offset of ram_reg_0_3_18_23 : label is 0;
  attribute ram_slice_begin of ram_reg_0_3_18_23 : label is 18;
  attribute ram_slice_end of ram_reg_0_3_18_23 : label is 23;
  attribute METHODOLOGY_DRC_VIOS of ram_reg_0_3_24_29 : label is "";
  attribute RTL_RAM_BITS of ram_reg_0_3_24_29 : label is 128;
  attribute RTL_RAM_NAME of ram_reg_0_3_24_29 : label is "U0/u_ADPCMDeco_ip_axi4_stream_master_inst/u_ADPCMDeco_ip_fifo_data_OUT_inst/u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic/ram";
  attribute RTL_RAM_TYPE of ram_reg_0_3_24_29 : label is "RAM_SDP";
  attribute ram_addr_begin of ram_reg_0_3_24_29 : label is 0;
  attribute ram_addr_end of ram_reg_0_3_24_29 : label is 3;
  attribute ram_offset of ram_reg_0_3_24_29 : label is 0;
  attribute ram_slice_begin of ram_reg_0_3_24_29 : label is 24;
  attribute ram_slice_end of ram_reg_0_3_24_29 : label is 29;
  attribute METHODOLOGY_DRC_VIOS of ram_reg_0_3_30_31 : label is "";
  attribute RTL_RAM_BITS of ram_reg_0_3_30_31 : label is 128;
  attribute RTL_RAM_NAME of ram_reg_0_3_30_31 : label is "U0/u_ADPCMDeco_ip_axi4_stream_master_inst/u_ADPCMDeco_ip_fifo_data_OUT_inst/u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic/ram";
  attribute RTL_RAM_TYPE of ram_reg_0_3_30_31 : label is "RAM_SDP";
  attribute ram_addr_begin of ram_reg_0_3_30_31 : label is 0;
  attribute ram_addr_end of ram_reg_0_3_30_31 : label is 3;
  attribute ram_offset of ram_reg_0_3_30_31 : label is 0;
  attribute ram_slice_begin of ram_reg_0_3_30_31 : label is 30;
  attribute ram_slice_end of ram_reg_0_3_30_31 : label is 31;
  attribute METHODOLOGY_DRC_VIOS of ram_reg_0_3_6_11 : label is "";
  attribute RTL_RAM_BITS of ram_reg_0_3_6_11 : label is 128;
  attribute RTL_RAM_NAME of ram_reg_0_3_6_11 : label is "U0/u_ADPCMDeco_ip_axi4_stream_master_inst/u_ADPCMDeco_ip_fifo_data_OUT_inst/u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic/ram";
  attribute RTL_RAM_TYPE of ram_reg_0_3_6_11 : label is "RAM_SDP";
  attribute ram_addr_begin of ram_reg_0_3_6_11 : label is 0;
  attribute ram_addr_end of ram_reg_0_3_6_11 : label is 3;
  attribute ram_offset of ram_reg_0_3_6_11 : label is 0;
  attribute ram_slice_begin of ram_reg_0_3_6_11 : label is 6;
  attribute ram_slice_end of ram_reg_0_3_6_11 : label is 11;
begin
  \data_int_reg[31]_0\(31 downto 0) <= \^data_int_reg[31]_0\(31 downto 0);
\Out_tmp[0]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(0),
      I1 => \^data_int_reg[31]_0\(0),
      I2 => \Out_tmp_reg[31]\(0),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(0)
    );
\Out_tmp[10]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(10),
      I1 => \^data_int_reg[31]_0\(10),
      I2 => \Out_tmp_reg[31]\(10),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(10)
    );
\Out_tmp[11]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(11),
      I1 => \^data_int_reg[31]_0\(11),
      I2 => \Out_tmp_reg[31]\(11),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(11)
    );
\Out_tmp[12]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(12),
      I1 => \^data_int_reg[31]_0\(12),
      I2 => \Out_tmp_reg[31]\(12),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(12)
    );
\Out_tmp[13]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(13),
      I1 => \^data_int_reg[31]_0\(13),
      I2 => \Out_tmp_reg[31]\(13),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(13)
    );
\Out_tmp[14]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(14),
      I1 => \^data_int_reg[31]_0\(14),
      I2 => \Out_tmp_reg[31]\(14),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(14)
    );
\Out_tmp[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(15),
      I1 => \^data_int_reg[31]_0\(15),
      I2 => \Out_tmp_reg[31]\(15),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(15)
    );
\Out_tmp[16]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(16),
      I1 => \^data_int_reg[31]_0\(16),
      I2 => \Out_tmp_reg[31]\(16),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(16)
    );
\Out_tmp[17]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(17),
      I1 => \^data_int_reg[31]_0\(17),
      I2 => \Out_tmp_reg[31]\(17),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(17)
    );
\Out_tmp[18]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(18),
      I1 => \^data_int_reg[31]_0\(18),
      I2 => \Out_tmp_reg[31]\(18),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(18)
    );
\Out_tmp[19]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(19),
      I1 => \^data_int_reg[31]_0\(19),
      I2 => \Out_tmp_reg[31]\(19),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(19)
    );
\Out_tmp[1]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(1),
      I1 => \^data_int_reg[31]_0\(1),
      I2 => \Out_tmp_reg[31]\(1),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(1)
    );
\Out_tmp[20]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(20),
      I1 => \^data_int_reg[31]_0\(20),
      I2 => \Out_tmp_reg[31]\(20),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(20)
    );
\Out_tmp[21]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(21),
      I1 => \^data_int_reg[31]_0\(21),
      I2 => \Out_tmp_reg[31]\(21),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(21)
    );
\Out_tmp[22]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(22),
      I1 => \^data_int_reg[31]_0\(22),
      I2 => \Out_tmp_reg[31]\(22),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(22)
    );
\Out_tmp[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(23),
      I1 => \^data_int_reg[31]_0\(23),
      I2 => \Out_tmp_reg[31]\(23),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(23)
    );
\Out_tmp[24]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(24),
      I1 => \^data_int_reg[31]_0\(24),
      I2 => \Out_tmp_reg[31]\(24),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(24)
    );
\Out_tmp[25]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(25),
      I1 => \^data_int_reg[31]_0\(25),
      I2 => \Out_tmp_reg[31]\(25),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(25)
    );
\Out_tmp[26]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(26),
      I1 => \^data_int_reg[31]_0\(26),
      I2 => \Out_tmp_reg[31]\(26),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(26)
    );
\Out_tmp[27]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(27),
      I1 => \^data_int_reg[31]_0\(27),
      I2 => \Out_tmp_reg[31]\(27),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(27)
    );
\Out_tmp[28]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(28),
      I1 => \^data_int_reg[31]_0\(28),
      I2 => \Out_tmp_reg[31]\(28),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(28)
    );
\Out_tmp[29]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(29),
      I1 => \^data_int_reg[31]_0\(29),
      I2 => \Out_tmp_reg[31]\(29),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(29)
    );
\Out_tmp[2]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(2),
      I1 => \^data_int_reg[31]_0\(2),
      I2 => \Out_tmp_reg[31]\(2),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(2)
    );
\Out_tmp[30]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(30),
      I1 => \^data_int_reg[31]_0\(30),
      I2 => \Out_tmp_reg[31]\(30),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(30)
    );
\Out_tmp[31]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(31),
      I1 => \^data_int_reg[31]_0\(31),
      I2 => \Out_tmp_reg[31]\(31),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(31)
    );
\Out_tmp[3]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(3),
      I1 => \^data_int_reg[31]_0\(3),
      I2 => \Out_tmp_reg[31]\(3),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(3)
    );
\Out_tmp[4]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(4),
      I1 => \^data_int_reg[31]_0\(4),
      I2 => \Out_tmp_reg[31]\(4),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(4)
    );
\Out_tmp[5]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(5),
      I1 => \^data_int_reg[31]_0\(5),
      I2 => \Out_tmp_reg[31]\(5),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(5)
    );
\Out_tmp[6]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(6),
      I1 => \^data_int_reg[31]_0\(6),
      I2 => \Out_tmp_reg[31]\(6),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(6)
    );
\Out_tmp[7]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(7),
      I1 => \^data_int_reg[31]_0\(7),
      I2 => \Out_tmp_reg[31]\(7),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(7)
    );
\Out_tmp[8]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(8),
      I1 => \^data_int_reg[31]_0\(8),
      I2 => \Out_tmp_reg[31]\(8),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(8)
    );
\Out_tmp[9]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAACCF0"
    )
        port map (
      I0 => Q(9),
      I1 => \^data_int_reg[31]_0\(9),
      I2 => \Out_tmp_reg[31]\(9),
      I3 => w_d1,
      I4 => cache_valid,
      O => D(9)
    );
\cache_data[0]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(0),
      I1 => \Out_tmp_reg[31]\(0),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(0)
    );
\cache_data[10]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(10),
      I1 => \Out_tmp_reg[31]\(10),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(10)
    );
\cache_data[11]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(11),
      I1 => \Out_tmp_reg[31]\(11),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(11)
    );
\cache_data[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(12),
      I1 => \Out_tmp_reg[31]\(12),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(12)
    );
\cache_data[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(13),
      I1 => \Out_tmp_reg[31]\(13),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(13)
    );
\cache_data[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(14),
      I1 => \Out_tmp_reg[31]\(14),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(14)
    );
\cache_data[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(15),
      I1 => \Out_tmp_reg[31]\(15),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(15)
    );
\cache_data[16]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(16),
      I1 => \Out_tmp_reg[31]\(16),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(16)
    );
\cache_data[17]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(17),
      I1 => \Out_tmp_reg[31]\(17),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(17)
    );
\cache_data[18]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(18),
      I1 => \Out_tmp_reg[31]\(18),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(18)
    );
\cache_data[19]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(19),
      I1 => \Out_tmp_reg[31]\(19),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(19)
    );
\cache_data[1]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(1),
      I1 => \Out_tmp_reg[31]\(1),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(1)
    );
\cache_data[20]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(20),
      I1 => \Out_tmp_reg[31]\(20),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(20)
    );
\cache_data[21]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(21),
      I1 => \Out_tmp_reg[31]\(21),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(21)
    );
\cache_data[22]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(22),
      I1 => \Out_tmp_reg[31]\(22),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(22)
    );
\cache_data[23]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(23),
      I1 => \Out_tmp_reg[31]\(23),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(23)
    );
\cache_data[24]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(24),
      I1 => \Out_tmp_reg[31]\(24),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(24)
    );
\cache_data[25]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(25),
      I1 => \Out_tmp_reg[31]\(25),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(25)
    );
\cache_data[26]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(26),
      I1 => \Out_tmp_reg[31]\(26),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(26)
    );
\cache_data[27]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(27),
      I1 => \Out_tmp_reg[31]\(27),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(27)
    );
\cache_data[28]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(28),
      I1 => \Out_tmp_reg[31]\(28),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(28)
    );
\cache_data[29]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(29),
      I1 => \Out_tmp_reg[31]\(29),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(29)
    );
\cache_data[2]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(2),
      I1 => \Out_tmp_reg[31]\(2),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(2)
    );
\cache_data[30]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(30),
      I1 => \Out_tmp_reg[31]\(30),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(30)
    );
\cache_data[31]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(31),
      I1 => \Out_tmp_reg[31]\(31),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(31)
    );
\cache_data[3]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(3),
      I1 => \Out_tmp_reg[31]\(3),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(3)
    );
\cache_data[4]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(4),
      I1 => \Out_tmp_reg[31]\(4),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(4)
    );
\cache_data[5]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(5),
      I1 => \Out_tmp_reg[31]\(5),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(5)
    );
\cache_data[6]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(6),
      I1 => \Out_tmp_reg[31]\(6),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(6)
    );
\cache_data[7]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(7),
      I1 => \Out_tmp_reg[31]\(7),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(7)
    );
\cache_data[8]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(8),
      I1 => \Out_tmp_reg[31]\(8),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(8)
    );
\cache_data[9]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^data_int_reg[31]_0\(9),
      I1 => \Out_tmp_reg[31]\(9),
      I2 => w_d1,
      O => \data_int_reg[31]_1\(9)
    );
\data_int_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(0),
      Q => \^data_int_reg[31]_0\(0),
      R => '0'
    );
\data_int_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(10),
      Q => \^data_int_reg[31]_0\(10),
      R => '0'
    );
\data_int_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(11),
      Q => \^data_int_reg[31]_0\(11),
      R => '0'
    );
\data_int_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(12),
      Q => \^data_int_reg[31]_0\(12),
      R => '0'
    );
\data_int_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(13),
      Q => \^data_int_reg[31]_0\(13),
      R => '0'
    );
\data_int_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(14),
      Q => \^data_int_reg[31]_0\(14),
      R => '0'
    );
\data_int_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(15),
      Q => \^data_int_reg[31]_0\(15),
      R => '0'
    );
\data_int_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(16),
      Q => \^data_int_reg[31]_0\(16),
      R => '0'
    );
\data_int_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(17),
      Q => \^data_int_reg[31]_0\(17),
      R => '0'
    );
\data_int_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(18),
      Q => \^data_int_reg[31]_0\(18),
      R => '0'
    );
\data_int_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(19),
      Q => \^data_int_reg[31]_0\(19),
      R => '0'
    );
\data_int_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(1),
      Q => \^data_int_reg[31]_0\(1),
      R => '0'
    );
\data_int_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(20),
      Q => \^data_int_reg[31]_0\(20),
      R => '0'
    );
\data_int_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(21),
      Q => \^data_int_reg[31]_0\(21),
      R => '0'
    );
\data_int_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(22),
      Q => \^data_int_reg[31]_0\(22),
      R => '0'
    );
\data_int_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(23),
      Q => \^data_int_reg[31]_0\(23),
      R => '0'
    );
\data_int_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(24),
      Q => \^data_int_reg[31]_0\(24),
      R => '0'
    );
\data_int_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(25),
      Q => \^data_int_reg[31]_0\(25),
      R => '0'
    );
\data_int_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(26),
      Q => \^data_int_reg[31]_0\(26),
      R => '0'
    );
\data_int_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(27),
      Q => \^data_int_reg[31]_0\(27),
      R => '0'
    );
\data_int_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(28),
      Q => \^data_int_reg[31]_0\(28),
      R => '0'
    );
\data_int_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(29),
      Q => \^data_int_reg[31]_0\(29),
      R => '0'
    );
\data_int_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(2),
      Q => \^data_int_reg[31]_0\(2),
      R => '0'
    );
\data_int_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(30),
      Q => \^data_int_reg[31]_0\(30),
      R => '0'
    );
\data_int_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(31),
      Q => \^data_int_reg[31]_0\(31),
      R => '0'
    );
\data_int_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(3),
      Q => \^data_int_reg[31]_0\(3),
      R => '0'
    );
\data_int_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(4),
      Q => \^data_int_reg[31]_0\(4),
      R => '0'
    );
\data_int_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(5),
      Q => \^data_int_reg[31]_0\(5),
      R => '0'
    );
\data_int_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(6),
      Q => \^data_int_reg[31]_0\(6),
      R => '0'
    );
\data_int_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(7),
      Q => \^data_int_reg[31]_0\(7),
      R => '0'
    );
\data_int_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(8),
      Q => \^data_int_reg[31]_0\(8),
      R => '0'
    );
\data_int_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__0\(9),
      Q => \^data_int_reg[31]_0\(9),
      R => '0'
    );
ram_reg_0_3_0_5: unisim.vcomponents.RAM32M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(4 downto 2) => B"000",
      ADDRA(1 downto 0) => ADDRA(1 downto 0),
      ADDRB(4 downto 2) => B"000",
      ADDRB(1 downto 0) => ADDRA(1 downto 0),
      ADDRC(4 downto 2) => B"000",
      ADDRC(1 downto 0) => ADDRA(1 downto 0),
      ADDRD(4 downto 2) => B"000",
      ADDRD(1 downto 0) => ADDRD(1 downto 0),
      DIA(1 downto 0) => wr_din(1 downto 0),
      DIB(1 downto 0) => wr_din(3 downto 2),
      DIC(1 downto 0) => wr_din(5 downto 4),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => \p_1_out__0\(1 downto 0),
      DOB(1 downto 0) => \p_1_out__0\(3 downto 2),
      DOC(1 downto 0) => \p_1_out__0\(5 downto 4),
      DOD(1 downto 0) => NLW_ram_reg_0_3_0_5_DOD_UNCONNECTED(1 downto 0),
      WCLK => IPCORE_CLK,
      WE => wr_en
    );
ram_reg_0_3_0_5_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AA8A"
    )
        port map (
      I0 => Push,
      I1 => \data_int_reg[1]_0\,
      I2 => \data_int_reg[1]_1\,
      I3 => \data_int_reg[1]_2\,
      O => wr_en
    );
ram_reg_0_3_12_17: unisim.vcomponents.RAM32M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(4 downto 2) => B"000",
      ADDRA(1 downto 0) => ADDRA(1 downto 0),
      ADDRB(4 downto 2) => B"000",
      ADDRB(1 downto 0) => ADDRA(1 downto 0),
      ADDRC(4 downto 2) => B"000",
      ADDRC(1 downto 0) => ADDRA(1 downto 0),
      ADDRD(4 downto 2) => B"000",
      ADDRD(1 downto 0) => ADDRD(1 downto 0),
      DIA(1 downto 0) => wr_din(13 downto 12),
      DIB(1 downto 0) => wr_din(15 downto 14),
      DIC(1 downto 0) => wr_din(17 downto 16),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => \p_1_out__0\(13 downto 12),
      DOB(1 downto 0) => \p_1_out__0\(15 downto 14),
      DOC(1 downto 0) => \p_1_out__0\(17 downto 16),
      DOD(1 downto 0) => NLW_ram_reg_0_3_12_17_DOD_UNCONNECTED(1 downto 0),
      WCLK => IPCORE_CLK,
      WE => wr_en
    );
ram_reg_0_3_18_23: unisim.vcomponents.RAM32M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(4 downto 2) => B"000",
      ADDRA(1 downto 0) => ADDRA(1 downto 0),
      ADDRB(4 downto 2) => B"000",
      ADDRB(1 downto 0) => ADDRA(1 downto 0),
      ADDRC(4 downto 2) => B"000",
      ADDRC(1 downto 0) => ADDRA(1 downto 0),
      ADDRD(4 downto 2) => B"000",
      ADDRD(1 downto 0) => ADDRD(1 downto 0),
      DIA(1 downto 0) => wr_din(19 downto 18),
      DIB(1 downto 0) => wr_din(21 downto 20),
      DIC(1 downto 0) => wr_din(23 downto 22),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => \p_1_out__0\(19 downto 18),
      DOB(1 downto 0) => \p_1_out__0\(21 downto 20),
      DOC(1 downto 0) => \p_1_out__0\(23 downto 22),
      DOD(1 downto 0) => NLW_ram_reg_0_3_18_23_DOD_UNCONNECTED(1 downto 0),
      WCLK => IPCORE_CLK,
      WE => wr_en
    );
ram_reg_0_3_24_29: unisim.vcomponents.RAM32M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(4 downto 2) => B"000",
      ADDRA(1 downto 0) => ADDRA(1 downto 0),
      ADDRB(4 downto 2) => B"000",
      ADDRB(1 downto 0) => ADDRA(1 downto 0),
      ADDRC(4 downto 2) => B"000",
      ADDRC(1 downto 0) => ADDRA(1 downto 0),
      ADDRD(4 downto 2) => B"000",
      ADDRD(1 downto 0) => ADDRD(1 downto 0),
      DIA(1 downto 0) => wr_din(25 downto 24),
      DIB(1 downto 0) => wr_din(27 downto 26),
      DIC(1 downto 0) => wr_din(29 downto 28),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => \p_1_out__0\(25 downto 24),
      DOB(1 downto 0) => \p_1_out__0\(27 downto 26),
      DOC(1 downto 0) => \p_1_out__0\(29 downto 28),
      DOD(1 downto 0) => NLW_ram_reg_0_3_24_29_DOD_UNCONNECTED(1 downto 0),
      WCLK => IPCORE_CLK,
      WE => wr_en
    );
ram_reg_0_3_30_31: unisim.vcomponents.RAM32M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(4 downto 2) => B"000",
      ADDRA(1 downto 0) => ADDRA(1 downto 0),
      ADDRB(4 downto 2) => B"000",
      ADDRB(1 downto 0) => ADDRA(1 downto 0),
      ADDRC(4 downto 2) => B"000",
      ADDRC(1 downto 0) => ADDRA(1 downto 0),
      ADDRD(4 downto 2) => B"000",
      ADDRD(1 downto 0) => ADDRD(1 downto 0),
      DIA(1 downto 0) => wr_din(31 downto 30),
      DIB(1 downto 0) => B"00",
      DIC(1 downto 0) => B"00",
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => \p_1_out__0\(31 downto 30),
      DOB(1 downto 0) => NLW_ram_reg_0_3_30_31_DOB_UNCONNECTED(1 downto 0),
      DOC(1 downto 0) => NLW_ram_reg_0_3_30_31_DOC_UNCONNECTED(1 downto 0),
      DOD(1 downto 0) => NLW_ram_reg_0_3_30_31_DOD_UNCONNECTED(1 downto 0),
      WCLK => IPCORE_CLK,
      WE => wr_en
    );
ram_reg_0_3_6_11: unisim.vcomponents.RAM32M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(4 downto 2) => B"000",
      ADDRA(1 downto 0) => ADDRA(1 downto 0),
      ADDRB(4 downto 2) => B"000",
      ADDRB(1 downto 0) => ADDRA(1 downto 0),
      ADDRC(4 downto 2) => B"000",
      ADDRC(1 downto 0) => ADDRA(1 downto 0),
      ADDRD(4 downto 2) => B"000",
      ADDRD(1 downto 0) => ADDRD(1 downto 0),
      DIA(1 downto 0) => wr_din(7 downto 6),
      DIB(1 downto 0) => wr_din(9 downto 8),
      DIC(1 downto 0) => wr_din(11 downto 10),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => \p_1_out__0\(7 downto 6),
      DOB(1 downto 0) => \p_1_out__0\(9 downto 8),
      DOC(1 downto 0) => \p_1_out__0\(11 downto 10),
      DOD(1 downto 0) => NLW_ram_reg_0_3_6_11_DOD_UNCONNECTED(1 downto 0),
      WCLK => IPCORE_CLK,
      WE => wr_en
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_singlebit is
  port (
    S : out STD_LOGIC_VECTOR ( 2 downto 0 );
    data_int_reg_0 : out STD_LOGIC;
    cache_data_reg : out STD_LOGIC;
    w_out : out STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 7 downto 0 );
    tlast_size_value : in STD_LOGIC_VECTOR ( 7 downto 0 );
    Push : in STD_LOGIC;
    data_int_reg_1 : in STD_LOGIC;
    data_int_reg_2 : in STD_LOGIC;
    data_int_reg_3 : in STD_LOGIC;
    w_d1 : in STD_LOGIC;
    w_d2 : in STD_LOGIC;
    cache_wr_en : in STD_LOGIC;
    cache_data_reg_0 : in STD_LOGIC;
    cache_valid : in STD_LOGIC;
    out_wr_en : in STD_LOGIC;
    AXI4_Stream_Master_TLAST : in STD_LOGIC;
    IPCORE_CLK : in STD_LOGIC;
    In_rsvd : in STD_LOGIC;
    wr_addr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    rd_addr : in STD_LOGIC_VECTOR ( 1 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_singlebit : entity is "ADPCMDeco_ip_SimpleDualPortRAM_singlebit";
end design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_singlebit;

architecture STRUCTURE of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_singlebit is
  signal \p_1_out__1\ : STD_LOGIC;
  signal \^w_out\ : STD_LOGIC;
  signal w_waddr_1 : STD_LOGIC;
  signal wr_en : STD_LOGIC;
  signal NLW_ram_reg_0_3_0_0_SPO_UNCONNECTED : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of cache_data_i_1 : label is "soft_lutpair0";
  attribute RTL_RAM_BITS : integer;
  attribute RTL_RAM_BITS of ram_reg_0_3_0_0 : label is 4;
  attribute RTL_RAM_NAME : string;
  attribute RTL_RAM_NAME of ram_reg_0_3_0_0 : label is "U0/u_ADPCMDeco_ip_axi4_stream_master_inst/u_ADPCMDeco_ip_fifo_TLAST_OUT_inst/u_ADPCMDeco_ip_fifo_TLAST_OUT_classic_ram_singlebit/ram";
  attribute RTL_RAM_TYPE : string;
  attribute RTL_RAM_TYPE of ram_reg_0_3_0_0 : label is "RAM_TDP";
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of ram_reg_0_3_0_0 : label is "RAM16X1D";
  attribute ram_addr_begin : integer;
  attribute ram_addr_begin of ram_reg_0_3_0_0 : label is 0;
  attribute ram_addr_end : integer;
  attribute ram_addr_end of ram_reg_0_3_0_0 : label is 3;
  attribute ram_offset : integer;
  attribute ram_offset of ram_reg_0_3_0_0 : label is 0;
  attribute ram_slice_begin : integer;
  attribute ram_slice_begin of ram_reg_0_3_0_0 : label is 0;
  attribute ram_slice_end : integer;
  attribute ram_slice_end of ram_reg_0_3_0_0 : label is 0;
  attribute SOFT_HLUTNM of w_d2_i_1 : label is "soft_lutpair0";
begin
  w_out <= \^w_out\;
Out_rsvd_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"ACFFAC00"
    )
        port map (
      I0 => cache_data_reg_0,
      I1 => \^w_out\,
      I2 => cache_valid,
      I3 => out_wr_en,
      I4 => AXI4_Stream_Master_TLAST,
      O => cache_data_reg
    );
\auto_tlast0_carry__1_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(6),
      I1 => tlast_size_value(6),
      I2 => Q(7),
      I3 => tlast_size_value(7),
      O => S(2)
    );
\auto_tlast0_carry__1_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => Q(3),
      I1 => tlast_size_value(3),
      I2 => tlast_size_value(5),
      I3 => Q(5),
      I4 => tlast_size_value(4),
      I5 => Q(4),
      O => S(1)
    );
\auto_tlast0_carry__1_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => Q(0),
      I1 => tlast_size_value(0),
      I2 => tlast_size_value(2),
      I3 => Q(2),
      I4 => tlast_size_value(1),
      I5 => Q(1),
      O => S(0)
    );
cache_data_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8FFB800"
    )
        port map (
      I0 => w_waddr_1,
      I1 => w_d1,
      I2 => w_d2,
      I3 => cache_wr_en,
      I4 => cache_data_reg_0,
      O => data_int_reg_0
    );
data_int_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => IPCORE_CLK,
      CE => '1',
      D => \p_1_out__1\,
      Q => w_waddr_1,
      R => '0'
    );
ram_reg_0_3_0_0: unisim.vcomponents.RAM32X1D
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => wr_addr(0),
      A1 => wr_addr(1),
      A2 => '0',
      A3 => '0',
      A4 => '0',
      D => In_rsvd,
      DPO => \p_1_out__1\,
      DPRA0 => rd_addr(0),
      DPRA1 => rd_addr(1),
      DPRA2 => '0',
      DPRA3 => '0',
      DPRA4 => '0',
      SPO => NLW_ram_reg_0_3_0_0_SPO_UNCONNECTED,
      WCLK => IPCORE_CLK,
      WE => wr_en
    );
ram_reg_0_3_0_0_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AA8A"
    )
        port map (
      I0 => Push,
      I1 => data_int_reg_1,
      I2 => data_int_reg_2,
      I3 => data_int_reg_3,
      O => wr_en
    );
w_d2_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => w_waddr_1,
      I1 => w_d1,
      I2 => w_d2,
      O => \^w_out\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_addr_decoder is
  port (
    write_axi_enable : out STD_LOGIC;
    \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_0\ : out STD_LOGIC_VECTOR ( 2 downto 0 );
    Q : out STD_LOGIC_VECTOR ( 30 downto 0 );
    \data_reg_packet_size_axi4_stream_master_1_1_reg[28]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \data_reg_packet_size_axi4_stream_master_1_1_reg[24]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \data_reg_packet_size_axi4_stream_master_1_1_reg[20]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \data_reg_packet_size_axi4_stream_master_1_1_reg[16]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \data_reg_packet_size_axi4_stream_master_1_1_reg[12]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \data_reg_packet_size_axi4_stream_master_1_1_reg[8]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    S : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \read_reg_Out2_reg[31]_0\ : out STD_LOGIC_VECTOR ( 31 downto 0 );
    AXI4_Lite_ACLK : in STD_LOGIC;
    data_reg_axi_enable_1_1_reg_0 : in STD_LOGIC;
    data_reg_axi_enable_1_1_reg_1 : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 31 downto 0 );
    AXI4_Lite_ARADDR : in STD_LOGIC_VECTOR ( 6 downto 0 );
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\ : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_addr_decoder : entity is "ADPCMDeco_ip_addr_decoder";
end design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_addr_decoder;

architecture STRUCTURE of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_addr_decoder is
  signal \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\ : STD_LOGIC;
  signal \^q\ : STD_LOGIC_VECTOR ( 30 downto 0 );
  signal data_reg_packet_size_axi4_stream_master_1_1 : STD_LOGIC_VECTOR ( 31 to 31 );
  signal read_reg_Out2 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal read_reg_ip_timestamp : STD_LOGIC_VECTOR ( 31 to 31 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \AXI4_Lite_RDATA_tmp[10]_i_1\ : label is "soft_lutpair76";
  attribute SOFT_HLUTNM of \AXI4_Lite_RDATA_tmp[12]_i_1\ : label is "soft_lutpair76";
  attribute SOFT_HLUTNM of \AXI4_Lite_RDATA_tmp[13]_i_1\ : label is "soft_lutpair77";
  attribute SOFT_HLUTNM of \AXI4_Lite_RDATA_tmp[15]_i_1\ : label is "soft_lutpair77";
  attribute SOFT_HLUTNM of \AXI4_Lite_RDATA_tmp[19]_i_1\ : label is "soft_lutpair78";
  attribute SOFT_HLUTNM of \AXI4_Lite_RDATA_tmp[1]_i_1\ : label is "soft_lutpair74";
  attribute SOFT_HLUTNM of \AXI4_Lite_RDATA_tmp[22]_i_1\ : label is "soft_lutpair78";
  attribute SOFT_HLUTNM of \AXI4_Lite_RDATA_tmp[23]_i_1\ : label is "soft_lutpair79";
  attribute SOFT_HLUTNM of \AXI4_Lite_RDATA_tmp[26]_i_1\ : label is "soft_lutpair79";
  attribute SOFT_HLUTNM of \AXI4_Lite_RDATA_tmp[29]_i_1\ : label is "soft_lutpair80";
  attribute SOFT_HLUTNM of \AXI4_Lite_RDATA_tmp[2]_i_1\ : label is "soft_lutpair74";
  attribute SOFT_HLUTNM of \AXI4_Lite_RDATA_tmp[30]_i_1\ : label is "soft_lutpair80";
  attribute SOFT_HLUTNM of \AXI4_Lite_RDATA_tmp[4]_i_1\ : label is "soft_lutpair75";
  attribute SOFT_HLUTNM of \AXI4_Lite_RDATA_tmp[6]_i_1\ : label is "soft_lutpair75";
begin
  Q(30 downto 0) <= \^q\(30 downto 0);
\AXI4_Lite_RDATA_tmp[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A800080"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => read_reg_Out2(0),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => AXI4_Lite_ARADDR(0),
      I4 => read_reg_ip_timestamp(31),
      O => \read_reg_Out2_reg[31]_0\(0)
    );
\AXI4_Lite_RDATA_tmp[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => AXI4_Lite_ARADDR(0),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => read_reg_Out2(10),
      O => \read_reg_Out2_reg[31]_0\(10)
    );
\AXI4_Lite_RDATA_tmp[11]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A800080"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => read_reg_Out2(11),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => AXI4_Lite_ARADDR(0),
      I4 => read_reg_ip_timestamp(31),
      O => \read_reg_Out2_reg[31]_0\(11)
    );
\AXI4_Lite_RDATA_tmp[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => AXI4_Lite_ARADDR(0),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => read_reg_Out2(12),
      O => \read_reg_Out2_reg[31]_0\(12)
    );
\AXI4_Lite_RDATA_tmp[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => AXI4_Lite_ARADDR(0),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => read_reg_Out2(13),
      O => \read_reg_Out2_reg[31]_0\(13)
    );
\AXI4_Lite_RDATA_tmp[14]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A800080"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => read_reg_Out2(14),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => AXI4_Lite_ARADDR(0),
      I4 => read_reg_ip_timestamp(31),
      O => \read_reg_Out2_reg[31]_0\(14)
    );
\AXI4_Lite_RDATA_tmp[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => AXI4_Lite_ARADDR(0),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => read_reg_Out2(15),
      O => \read_reg_Out2_reg[31]_0\(15)
    );
\AXI4_Lite_RDATA_tmp[16]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A800080"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => read_reg_Out2(16),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => AXI4_Lite_ARADDR(0),
      I4 => read_reg_ip_timestamp(31),
      O => \read_reg_Out2_reg[31]_0\(16)
    );
\AXI4_Lite_RDATA_tmp[17]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A800080"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => read_reg_Out2(17),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => AXI4_Lite_ARADDR(0),
      I4 => read_reg_ip_timestamp(31),
      O => \read_reg_Out2_reg[31]_0\(17)
    );
\AXI4_Lite_RDATA_tmp[18]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A800080"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => read_reg_Out2(18),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => AXI4_Lite_ARADDR(0),
      I4 => read_reg_ip_timestamp(31),
      O => \read_reg_Out2_reg[31]_0\(18)
    );
\AXI4_Lite_RDATA_tmp[19]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => AXI4_Lite_ARADDR(0),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => read_reg_Out2(19),
      O => \read_reg_Out2_reg[31]_0\(19)
    );
\AXI4_Lite_RDATA_tmp[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => AXI4_Lite_ARADDR(0),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => read_reg_Out2(1),
      O => \read_reg_Out2_reg[31]_0\(1)
    );
\AXI4_Lite_RDATA_tmp[20]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A800080"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => read_reg_Out2(20),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => AXI4_Lite_ARADDR(0),
      I4 => read_reg_ip_timestamp(31),
      O => \read_reg_Out2_reg[31]_0\(20)
    );
\AXI4_Lite_RDATA_tmp[21]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A800080"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => read_reg_Out2(21),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => AXI4_Lite_ARADDR(0),
      I4 => read_reg_ip_timestamp(31),
      O => \read_reg_Out2_reg[31]_0\(21)
    );
\AXI4_Lite_RDATA_tmp[22]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => AXI4_Lite_ARADDR(0),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => read_reg_Out2(22),
      O => \read_reg_Out2_reg[31]_0\(22)
    );
\AXI4_Lite_RDATA_tmp[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => AXI4_Lite_ARADDR(0),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => read_reg_Out2(23),
      O => \read_reg_Out2_reg[31]_0\(23)
    );
\AXI4_Lite_RDATA_tmp[24]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A800080"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => read_reg_Out2(24),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => AXI4_Lite_ARADDR(0),
      I4 => read_reg_ip_timestamp(31),
      O => \read_reg_Out2_reg[31]_0\(24)
    );
\AXI4_Lite_RDATA_tmp[25]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A800080"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => read_reg_Out2(25),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => AXI4_Lite_ARADDR(0),
      I4 => read_reg_ip_timestamp(31),
      O => \read_reg_Out2_reg[31]_0\(25)
    );
\AXI4_Lite_RDATA_tmp[26]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => AXI4_Lite_ARADDR(0),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => read_reg_Out2(26),
      O => \read_reg_Out2_reg[31]_0\(26)
    );
\AXI4_Lite_RDATA_tmp[27]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A800080"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => read_reg_Out2(27),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => AXI4_Lite_ARADDR(0),
      I4 => read_reg_ip_timestamp(31),
      O => \read_reg_Out2_reg[31]_0\(27)
    );
\AXI4_Lite_RDATA_tmp[28]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A800080"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => read_reg_Out2(28),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => AXI4_Lite_ARADDR(0),
      I4 => read_reg_ip_timestamp(31),
      O => \read_reg_Out2_reg[31]_0\(28)
    );
\AXI4_Lite_RDATA_tmp[29]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => AXI4_Lite_ARADDR(0),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => read_reg_Out2(29),
      O => \read_reg_Out2_reg[31]_0\(29)
    );
\AXI4_Lite_RDATA_tmp[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => AXI4_Lite_ARADDR(0),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => read_reg_Out2(2),
      O => \read_reg_Out2_reg[31]_0\(2)
    );
\AXI4_Lite_RDATA_tmp[30]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => AXI4_Lite_ARADDR(0),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => read_reg_Out2(30),
      O => \read_reg_Out2_reg[31]_0\(30)
    );
\AXI4_Lite_RDATA_tmp[31]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A800080"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => read_reg_Out2(31),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => AXI4_Lite_ARADDR(0),
      I4 => read_reg_ip_timestamp(31),
      O => \read_reg_Out2_reg[31]_0\(31)
    );
\AXI4_Lite_RDATA_tmp[31]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000002"
    )
        port map (
      I0 => AXI4_Lite_ARADDR(1),
      I1 => AXI4_Lite_ARADDR(3),
      I2 => AXI4_Lite_ARADDR(2),
      I3 => AXI4_Lite_ARADDR(4),
      I4 => AXI4_Lite_ARADDR(5),
      O => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\
    );
\AXI4_Lite_RDATA_tmp[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A800080"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => read_reg_Out2(3),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => AXI4_Lite_ARADDR(0),
      I4 => read_reg_ip_timestamp(31),
      O => \read_reg_Out2_reg[31]_0\(3)
    );
\AXI4_Lite_RDATA_tmp[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => AXI4_Lite_ARADDR(0),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => read_reg_Out2(4),
      O => \read_reg_Out2_reg[31]_0\(4)
    );
\AXI4_Lite_RDATA_tmp[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A800080"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => read_reg_Out2(5),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => AXI4_Lite_ARADDR(0),
      I4 => read_reg_ip_timestamp(31),
      O => \read_reg_Out2_reg[31]_0\(5)
    );
\AXI4_Lite_RDATA_tmp[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => AXI4_Lite_ARADDR(0),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => read_reg_Out2(6),
      O => \read_reg_Out2_reg[31]_0\(6)
    );
\AXI4_Lite_RDATA_tmp[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A800080"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => read_reg_Out2(7),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => AXI4_Lite_ARADDR(0),
      I4 => read_reg_ip_timestamp(31),
      O => \read_reg_Out2_reg[31]_0\(7)
    );
\AXI4_Lite_RDATA_tmp[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A800080"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => read_reg_Out2(8),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => AXI4_Lite_ARADDR(0),
      I4 => read_reg_ip_timestamp(31),
      O => \read_reg_Out2_reg[31]_0\(8)
    );
\AXI4_Lite_RDATA_tmp[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A800080"
    )
        port map (
      I0 => \AXI4_Lite_RDATA_tmp[31]_i_3_n_0\,
      I1 => read_reg_Out2(9),
      I2 => AXI4_Lite_ARADDR(6),
      I3 => AXI4_Lite_ARADDR(0),
      I4 => read_reg_ip_timestamp(31),
      O => \read_reg_Out2_reg[31]_0\(9)
    );
data_reg_axi_enable_1_1_reg: unisim.vcomponents.FDPE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      D => data_reg_axi_enable_1_1_reg_1,
      PRE => data_reg_axi_enable_1_1_reg_0,
      Q => write_axi_enable
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(0),
      Q => \^q\(0)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[10]\: unisim.vcomponents.FDPE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(10),
      PRE => data_reg_axi_enable_1_1_reg_0,
      Q => \^q\(10)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(11),
      Q => \^q\(11)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(12),
      Q => \^q\(12)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(13),
      Q => \^q\(13)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(14),
      Q => \^q\(14)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(15),
      Q => \^q\(15)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(16),
      Q => \^q\(16)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(17),
      Q => \^q\(17)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(18),
      Q => \^q\(18)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(19),
      Q => \^q\(19)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(1),
      Q => \^q\(1)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(20),
      Q => \^q\(20)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(21),
      Q => \^q\(21)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(22),
      Q => \^q\(22)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(23),
      Q => \^q\(23)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(24),
      Q => \^q\(24)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(25),
      Q => \^q\(25)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(26),
      Q => \^q\(26)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(27),
      Q => \^q\(27)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(28),
      Q => \^q\(28)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(29),
      Q => \^q\(29)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(2),
      Q => \^q\(2)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(30),
      Q => \^q\(30)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(31),
      Q => data_reg_packet_size_axi4_stream_master_1_1(31)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(3),
      Q => \^q\(3)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(4),
      Q => \^q\(4)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(5),
      Q => \^q\(5)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(6),
      Q => \^q\(6)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(7),
      Q => \^q\(7)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(8),
      Q => \^q\(8)
    );
\data_reg_packet_size_axi4_stream_master_1_1_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => E(0),
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(9),
      Q => \^q\(9)
    );
\read_reg_Out2_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(0),
      Q => read_reg_Out2(0)
    );
\read_reg_Out2_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(10),
      Q => read_reg_Out2(10)
    );
\read_reg_Out2_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(11),
      Q => read_reg_Out2(11)
    );
\read_reg_Out2_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(12),
      Q => read_reg_Out2(12)
    );
\read_reg_Out2_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(13),
      Q => read_reg_Out2(13)
    );
\read_reg_Out2_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(14),
      Q => read_reg_Out2(14)
    );
\read_reg_Out2_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(15),
      Q => read_reg_Out2(15)
    );
\read_reg_Out2_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(16),
      Q => read_reg_Out2(16)
    );
\read_reg_Out2_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(17),
      Q => read_reg_Out2(17)
    );
\read_reg_Out2_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(18),
      Q => read_reg_Out2(18)
    );
\read_reg_Out2_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(19),
      Q => read_reg_Out2(19)
    );
\read_reg_Out2_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(1),
      Q => read_reg_Out2(1)
    );
\read_reg_Out2_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(20),
      Q => read_reg_Out2(20)
    );
\read_reg_Out2_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(21),
      Q => read_reg_Out2(21)
    );
\read_reg_Out2_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(22),
      Q => read_reg_Out2(22)
    );
\read_reg_Out2_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(23),
      Q => read_reg_Out2(23)
    );
\read_reg_Out2_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(24),
      Q => read_reg_Out2(24)
    );
\read_reg_Out2_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(25),
      Q => read_reg_Out2(25)
    );
\read_reg_Out2_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(26),
      Q => read_reg_Out2(26)
    );
\read_reg_Out2_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(27),
      Q => read_reg_Out2(27)
    );
\read_reg_Out2_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(28),
      Q => read_reg_Out2(28)
    );
\read_reg_Out2_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(29),
      Q => read_reg_Out2(29)
    );
\read_reg_Out2_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(2),
      Q => read_reg_Out2(2)
    );
\read_reg_Out2_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(30),
      Q => read_reg_Out2(30)
    );
\read_reg_Out2_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(31),
      Q => read_reg_Out2(31)
    );
\read_reg_Out2_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(3),
      Q => read_reg_Out2(3)
    );
\read_reg_Out2_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(4),
      Q => read_reg_Out2(4)
    );
\read_reg_Out2_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(5),
      Q => read_reg_Out2(5)
    );
\read_reg_Out2_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(6),
      Q => read_reg_Out2(6)
    );
\read_reg_Out2_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(7),
      Q => read_reg_Out2(7)
    );
\read_reg_Out2_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(8),
      Q => read_reg_Out2(8)
    );
\read_reg_Out2_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => D(9),
      Q => read_reg_Out2(9)
    );
\read_reg_ip_timestamp_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => data_reg_axi_enable_1_1_reg_0,
      D => '1',
      Q => read_reg_ip_timestamp(31)
    );
\tlast_size_value_carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(8),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[8]_0\(3)
    );
\tlast_size_value_carry__0_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(7),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[8]_0\(2)
    );
\tlast_size_value_carry__0_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(6),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[8]_0\(1)
    );
\tlast_size_value_carry__0_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(5),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[8]_0\(0)
    );
\tlast_size_value_carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(12),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[12]_0\(3)
    );
\tlast_size_value_carry__1_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(11),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[12]_0\(2)
    );
\tlast_size_value_carry__1_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(10),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[12]_0\(1)
    );
\tlast_size_value_carry__1_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(9),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[12]_0\(0)
    );
\tlast_size_value_carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(16),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[16]_0\(3)
    );
\tlast_size_value_carry__2_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(15),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[16]_0\(2)
    );
\tlast_size_value_carry__2_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(14),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[16]_0\(1)
    );
\tlast_size_value_carry__2_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(13),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[16]_0\(0)
    );
\tlast_size_value_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(20),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[20]_0\(3)
    );
\tlast_size_value_carry__3_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(19),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[20]_0\(2)
    );
\tlast_size_value_carry__3_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(18),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[20]_0\(1)
    );
\tlast_size_value_carry__3_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(17),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[20]_0\(0)
    );
\tlast_size_value_carry__4_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(24),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[24]_0\(3)
    );
\tlast_size_value_carry__4_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(23),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[24]_0\(2)
    );
\tlast_size_value_carry__4_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(22),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[24]_0\(1)
    );
\tlast_size_value_carry__4_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(21),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[24]_0\(0)
    );
\tlast_size_value_carry__5_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(28),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[28]_0\(3)
    );
\tlast_size_value_carry__5_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(27),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[28]_0\(2)
    );
\tlast_size_value_carry__5_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(26),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[28]_0\(1)
    );
\tlast_size_value_carry__5_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(25),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[28]_0\(0)
    );
\tlast_size_value_carry__6_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_reg_packet_size_axi4_stream_master_1_1(31),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_0\(2)
    );
\tlast_size_value_carry__6_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(30),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_0\(1)
    );
\tlast_size_value_carry__6_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(29),
      O => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_0\(0)
    );
tlast_size_value_carry_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(4),
      O => S(3)
    );
tlast_size_value_carry_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(3),
      O => S(2)
    );
tlast_size_value_carry_i_3: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(2),
      O => S(1)
    );
tlast_size_value_carry_i_4: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(1),
      O => S(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi_lite_module is
  port (
    FSM_sequential_axi_lite_rstate_reg_0 : out STD_LOGIC;
    AXI4_Lite_ARREADY : out STD_LOGIC;
    AXI4_Lite_AWREADY : out STD_LOGIC;
    \wdata_reg[0]_0\ : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 31 downto 0 );
    \FSM_onehot_axi_lite_wstate_reg[2]_0\ : out STD_LOGIC_VECTOR ( 1 downto 0 );
    AXI4_Lite_RDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    reset_in : out STD_LOGIC;
    AXI4_Lite_ACLK : in STD_LOGIC;
    AXI4_Lite_AWVALID : in STD_LOGIC;
    write_axi_enable : in STD_LOGIC;
    AXI4_Lite_AWADDR : in STD_LOGIC_VECTOR ( 13 downto 0 );
    AXI4_Lite_WDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    D : in STD_LOGIC_VECTOR ( 31 downto 0 );
    AXI4_Lite_WVALID : in STD_LOGIC;
    AXI4_Lite_BREADY : in STD_LOGIC;
    AXI4_Lite_WSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    AXI4_Lite_ARVALID : in STD_LOGIC;
    AXI4_Lite_RREADY : in STD_LOGIC;
    AXI4_Lite_ARESETN : in STD_LOGIC;
    IPCORE_RESETN : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi_lite_module : entity is "ADPCMDeco_ip_axi_lite_module";
end design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi_lite_module;

architecture STRUCTURE of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi_lite_module is
  signal \^fsm_onehot_axi_lite_wstate_reg[2]_0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \FSM_onehot_axi_lite_wstate_reg_n_0_[0]\ : STD_LOGIC;
  signal \^fsm_sequential_axi_lite_rstate_reg_0\ : STD_LOGIC;
  signal \^q\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal aw_transfer : STD_LOGIC;
  signal axi_lite_rstate_next : STD_LOGIC;
  signal axi_lite_wstate_next : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal data_reg_axi_enable_1_1_i_2_n_0 : STD_LOGIC;
  signal reset : STD_LOGIC;
  signal sel0 : STD_LOGIC_VECTOR ( 13 downto 0 );
  signal soft_reset : STD_LOGIC;
  signal soft_reset_i_2_n_0 : STD_LOGIC;
  signal soft_reset_i_3_n_0 : STD_LOGIC;
  signal strobe_sw : STD_LOGIC;
  signal top_rd_enb : STD_LOGIC;
  signal top_wr_enb : STD_LOGIC;
  signal w_transfer : STD_LOGIC;
  signal \w_transfer_and_wstrb__0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of AXI4_Lite_ARREADY_INST_0 : label is "soft_lutpair81";
  attribute SOFT_HLUTNM of AXI4_Lite_AWREADY_INST_0 : label is "soft_lutpair82";
  attribute SOFT_HLUTNM of \FSM_onehot_axi_lite_wstate[0]_i_1\ : label is "soft_lutpair81";
  attribute SOFT_HLUTNM of \FSM_onehot_axi_lite_wstate[1]_i_1\ : label is "soft_lutpair82";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_axi_lite_wstate_reg[0]\ : label is "iSTATE:010,iSTATE0:100,iSTATE1:001";
  attribute FSM_ENCODED_STATES of \FSM_onehot_axi_lite_wstate_reg[1]\ : label is "iSTATE:010,iSTATE0:100,iSTATE1:001";
  attribute FSM_ENCODED_STATES of \FSM_onehot_axi_lite_wstate_reg[2]\ : label is "iSTATE:010,iSTATE0:100,iSTATE1:001";
  attribute FSM_ENCODED_STATES of FSM_sequential_axi_lite_rstate_reg : label is "iSTATE:0,iSTATE0:1";
  attribute SOFT_HLUTNM of data_reg_axi_enable_1_1_i_2 : label is "soft_lutpair83";
  attribute SOFT_HLUTNM of \data_reg_packet_size_axi4_stream_master_1_1[31]_i_1\ : label is "soft_lutpair83";
begin
  \FSM_onehot_axi_lite_wstate_reg[2]_0\(1 downto 0) <= \^fsm_onehot_axi_lite_wstate_reg[2]_0\(1 downto 0);
  FSM_sequential_axi_lite_rstate_reg_0 <= \^fsm_sequential_axi_lite_rstate_reg_0\;
  Q(31 downto 0) <= \^q\(31 downto 0);
AXI4_Lite_ARREADY_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => AXI4_Lite_AWVALID,
      I1 => \FSM_onehot_axi_lite_wstate_reg_n_0_[0]\,
      I2 => \^fsm_sequential_axi_lite_rstate_reg_0\,
      O => AXI4_Lite_ARREADY
    );
AXI4_Lite_AWREADY_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \FSM_onehot_axi_lite_wstate_reg_n_0_[0]\,
      I1 => \^fsm_sequential_axi_lite_rstate_reg_0\,
      O => AXI4_Lite_AWREADY
    );
\AXI4_Lite_RDATA_tmp[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0020"
    )
        port map (
      I0 => AXI4_Lite_ARVALID,
      I1 => \^fsm_sequential_axi_lite_rstate_reg_0\,
      I2 => \FSM_onehot_axi_lite_wstate_reg_n_0_[0]\,
      I3 => AXI4_Lite_AWVALID,
      O => top_rd_enb
    );
\AXI4_Lite_RDATA_tmp_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(0),
      Q => AXI4_Lite_RDATA(0)
    );
\AXI4_Lite_RDATA_tmp_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(10),
      Q => AXI4_Lite_RDATA(10)
    );
\AXI4_Lite_RDATA_tmp_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(11),
      Q => AXI4_Lite_RDATA(11)
    );
\AXI4_Lite_RDATA_tmp_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(12),
      Q => AXI4_Lite_RDATA(12)
    );
\AXI4_Lite_RDATA_tmp_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(13),
      Q => AXI4_Lite_RDATA(13)
    );
\AXI4_Lite_RDATA_tmp_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(14),
      Q => AXI4_Lite_RDATA(14)
    );
\AXI4_Lite_RDATA_tmp_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(15),
      Q => AXI4_Lite_RDATA(15)
    );
\AXI4_Lite_RDATA_tmp_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(16),
      Q => AXI4_Lite_RDATA(16)
    );
\AXI4_Lite_RDATA_tmp_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(17),
      Q => AXI4_Lite_RDATA(17)
    );
\AXI4_Lite_RDATA_tmp_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(18),
      Q => AXI4_Lite_RDATA(18)
    );
\AXI4_Lite_RDATA_tmp_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(19),
      Q => AXI4_Lite_RDATA(19)
    );
\AXI4_Lite_RDATA_tmp_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(1),
      Q => AXI4_Lite_RDATA(1)
    );
\AXI4_Lite_RDATA_tmp_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(20),
      Q => AXI4_Lite_RDATA(20)
    );
\AXI4_Lite_RDATA_tmp_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(21),
      Q => AXI4_Lite_RDATA(21)
    );
\AXI4_Lite_RDATA_tmp_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(22),
      Q => AXI4_Lite_RDATA(22)
    );
\AXI4_Lite_RDATA_tmp_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(23),
      Q => AXI4_Lite_RDATA(23)
    );
\AXI4_Lite_RDATA_tmp_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(24),
      Q => AXI4_Lite_RDATA(24)
    );
\AXI4_Lite_RDATA_tmp_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(25),
      Q => AXI4_Lite_RDATA(25)
    );
\AXI4_Lite_RDATA_tmp_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(26),
      Q => AXI4_Lite_RDATA(26)
    );
\AXI4_Lite_RDATA_tmp_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(27),
      Q => AXI4_Lite_RDATA(27)
    );
\AXI4_Lite_RDATA_tmp_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(28),
      Q => AXI4_Lite_RDATA(28)
    );
\AXI4_Lite_RDATA_tmp_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(29),
      Q => AXI4_Lite_RDATA(29)
    );
\AXI4_Lite_RDATA_tmp_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(2),
      Q => AXI4_Lite_RDATA(2)
    );
\AXI4_Lite_RDATA_tmp_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(30),
      Q => AXI4_Lite_RDATA(30)
    );
\AXI4_Lite_RDATA_tmp_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(31),
      Q => AXI4_Lite_RDATA(31)
    );
\AXI4_Lite_RDATA_tmp_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(3),
      Q => AXI4_Lite_RDATA(3)
    );
\AXI4_Lite_RDATA_tmp_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(4),
      Q => AXI4_Lite_RDATA(4)
    );
\AXI4_Lite_RDATA_tmp_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(5),
      Q => AXI4_Lite_RDATA(5)
    );
\AXI4_Lite_RDATA_tmp_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(6),
      Q => AXI4_Lite_RDATA(6)
    );
\AXI4_Lite_RDATA_tmp_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(7),
      Q => AXI4_Lite_RDATA(7)
    );
\AXI4_Lite_RDATA_tmp_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(8),
      Q => AXI4_Lite_RDATA(8)
    );
\AXI4_Lite_RDATA_tmp_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => top_rd_enb,
      CLR => reset,
      D => D(9),
      Q => AXI4_Lite_RDATA(9)
    );
\FSM_onehot_axi_lite_wstate[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFD0D0D0"
    )
        port map (
      I0 => AXI4_Lite_AWVALID,
      I1 => \^fsm_sequential_axi_lite_rstate_reg_0\,
      I2 => \FSM_onehot_axi_lite_wstate_reg_n_0_[0]\,
      I3 => AXI4_Lite_BREADY,
      I4 => \^fsm_onehot_axi_lite_wstate_reg[2]_0\(1),
      O => axi_lite_wstate_next(0)
    );
\FSM_onehot_axi_lite_wstate[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20FF2020"
    )
        port map (
      I0 => AXI4_Lite_AWVALID,
      I1 => \^fsm_sequential_axi_lite_rstate_reg_0\,
      I2 => \FSM_onehot_axi_lite_wstate_reg_n_0_[0]\,
      I3 => AXI4_Lite_WVALID,
      I4 => \^fsm_onehot_axi_lite_wstate_reg[2]_0\(0),
      O => axi_lite_wstate_next(1)
    );
\FSM_onehot_axi_lite_wstate[1]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => AXI4_Lite_ARESETN,
      O => reset
    );
\FSM_onehot_axi_lite_wstate[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F88"
    )
        port map (
      I0 => AXI4_Lite_WVALID,
      I1 => \^fsm_onehot_axi_lite_wstate_reg[2]_0\(0),
      I2 => AXI4_Lite_BREADY,
      I3 => \^fsm_onehot_axi_lite_wstate_reg[2]_0\(1),
      O => axi_lite_wstate_next(2)
    );
\FSM_onehot_axi_lite_wstate_reg[0]\: unisim.vcomponents.FDPE
    generic map(
      INIT => '1'
    )
        port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      D => axi_lite_wstate_next(0),
      PRE => reset,
      Q => \FSM_onehot_axi_lite_wstate_reg_n_0_[0]\
    );
\FSM_onehot_axi_lite_wstate_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => reset,
      D => axi_lite_wstate_next(1),
      Q => \^fsm_onehot_axi_lite_wstate_reg[2]_0\(0)
    );
\FSM_onehot_axi_lite_wstate_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => reset,
      D => axi_lite_wstate_next(2),
      Q => \^fsm_onehot_axi_lite_wstate_reg[2]_0\(1)
    );
FSM_sequential_axi_lite_rstate_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"47444444"
    )
        port map (
      I0 => AXI4_Lite_RREADY,
      I1 => \^fsm_sequential_axi_lite_rstate_reg_0\,
      I2 => AXI4_Lite_AWVALID,
      I3 => \FSM_onehot_axi_lite_wstate_reg_n_0_[0]\,
      I4 => AXI4_Lite_ARVALID,
      O => axi_lite_rstate_next
    );
FSM_sequential_axi_lite_rstate_reg: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => reset,
      D => axi_lite_rstate_next,
      Q => \^fsm_sequential_axi_lite_rstate_reg_0\
    );
data_reg_axi_enable_1_1_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFFFFFFF80000000"
    )
        port map (
      I0 => \^q\(0),
      I1 => soft_reset_i_2_n_0,
      I2 => data_reg_axi_enable_1_1_i_2_n_0,
      I3 => sel0(0),
      I4 => soft_reset_i_3_n_0,
      I5 => write_axi_enable,
      O => \wdata_reg[0]_0\
    );
data_reg_axi_enable_1_1_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sel0(1),
      I1 => sel0(2),
      O => data_reg_axi_enable_1_1_i_2_n_0
    );
\data_reg_packet_size_axi4_stream_master_1_1[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00200000"
    )
        port map (
      I0 => soft_reset_i_2_n_0,
      I1 => sel0(2),
      I2 => sel0(1),
      I3 => sel0(0),
      I4 => soft_reset_i_3_n_0,
      O => E(0)
    );
reset_pipe_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"DF"
    )
        port map (
      I0 => AXI4_Lite_ARESETN,
      I1 => soft_reset,
      I2 => IPCORE_RESETN,
      O => reset_in
    );
soft_reset_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000002000000000"
    )
        port map (
      I0 => soft_reset_i_2_n_0,
      I1 => sel0(0),
      I2 => \^q\(0),
      I3 => sel0(2),
      I4 => sel0(1),
      I5 => soft_reset_i_3_n_0,
      O => strobe_sw
    );
soft_reset_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000100000000"
    )
        port map (
      I0 => sel0(11),
      I1 => sel0(12),
      I2 => sel0(9),
      I3 => sel0(10),
      I4 => sel0(13),
      I5 => top_wr_enb,
      O => soft_reset_i_2_n_0
    );
soft_reset_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => sel0(5),
      I1 => sel0(6),
      I2 => sel0(3),
      I3 => sel0(4),
      I4 => sel0(8),
      I5 => sel0(7),
      O => soft_reset_i_3_n_0
    );
soft_reset_reg: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => reset,
      D => strobe_sw,
      Q => soft_reset
    );
w_transfer_and_wstrb: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => AXI4_Lite_WSTRB(3),
      I1 => AXI4_Lite_WSTRB(1),
      I2 => AXI4_Lite_WSTRB(2),
      I3 => AXI4_Lite_WVALID,
      I4 => \^fsm_onehot_axi_lite_wstate_reg[2]_0\(0),
      I5 => AXI4_Lite_WSTRB(0),
      O => \w_transfer_and_wstrb__0\
    );
\waddr[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => \^fsm_sequential_axi_lite_rstate_reg_0\,
      I1 => \FSM_onehot_axi_lite_wstate_reg_n_0_[0]\,
      I2 => AXI4_Lite_AWVALID,
      O => aw_transfer
    );
\waddr_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => aw_transfer,
      CLR => reset,
      D => AXI4_Lite_AWADDR(8),
      Q => sel0(8)
    );
\waddr_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => aw_transfer,
      CLR => reset,
      D => AXI4_Lite_AWADDR(9),
      Q => sel0(9)
    );
\waddr_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => aw_transfer,
      CLR => reset,
      D => AXI4_Lite_AWADDR(10),
      Q => sel0(10)
    );
\waddr_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => aw_transfer,
      CLR => reset,
      D => AXI4_Lite_AWADDR(11),
      Q => sel0(11)
    );
\waddr_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => aw_transfer,
      CLR => reset,
      D => AXI4_Lite_AWADDR(12),
      Q => sel0(12)
    );
\waddr_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => aw_transfer,
      CLR => reset,
      D => AXI4_Lite_AWADDR(13),
      Q => sel0(13)
    );
\waddr_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => aw_transfer,
      CLR => reset,
      D => AXI4_Lite_AWADDR(0),
      Q => sel0(0)
    );
\waddr_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => aw_transfer,
      CLR => reset,
      D => AXI4_Lite_AWADDR(1),
      Q => sel0(1)
    );
\waddr_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => aw_transfer,
      CLR => reset,
      D => AXI4_Lite_AWADDR(2),
      Q => sel0(2)
    );
\waddr_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => aw_transfer,
      CLR => reset,
      D => AXI4_Lite_AWADDR(3),
      Q => sel0(3)
    );
\waddr_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => aw_transfer,
      CLR => reset,
      D => AXI4_Lite_AWADDR(4),
      Q => sel0(4)
    );
\waddr_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => aw_transfer,
      CLR => reset,
      D => AXI4_Lite_AWADDR(5),
      Q => sel0(5)
    );
\waddr_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => aw_transfer,
      CLR => reset,
      D => AXI4_Lite_AWADDR(6),
      Q => sel0(6)
    );
\waddr_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => aw_transfer,
      CLR => reset,
      D => AXI4_Lite_AWADDR(7),
      Q => sel0(7)
    );
\wdata[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^fsm_onehot_axi_lite_wstate_reg[2]_0\(0),
      I1 => AXI4_Lite_WVALID,
      O => w_transfer
    );
\wdata_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(0),
      Q => \^q\(0)
    );
\wdata_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(10),
      Q => \^q\(10)
    );
\wdata_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(11),
      Q => \^q\(11)
    );
\wdata_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(12),
      Q => \^q\(12)
    );
\wdata_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(13),
      Q => \^q\(13)
    );
\wdata_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(14),
      Q => \^q\(14)
    );
\wdata_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(15),
      Q => \^q\(15)
    );
\wdata_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(16),
      Q => \^q\(16)
    );
\wdata_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(17),
      Q => \^q\(17)
    );
\wdata_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(18),
      Q => \^q\(18)
    );
\wdata_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(19),
      Q => \^q\(19)
    );
\wdata_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(1),
      Q => \^q\(1)
    );
\wdata_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(20),
      Q => \^q\(20)
    );
\wdata_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(21),
      Q => \^q\(21)
    );
\wdata_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(22),
      Q => \^q\(22)
    );
\wdata_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(23),
      Q => \^q\(23)
    );
\wdata_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(24),
      Q => \^q\(24)
    );
\wdata_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(25),
      Q => \^q\(25)
    );
\wdata_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(26),
      Q => \^q\(26)
    );
\wdata_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(27),
      Q => \^q\(27)
    );
\wdata_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(28),
      Q => \^q\(28)
    );
\wdata_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(29),
      Q => \^q\(29)
    );
\wdata_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(2),
      Q => \^q\(2)
    );
\wdata_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(30),
      Q => \^q\(30)
    );
\wdata_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(31),
      Q => \^q\(31)
    );
\wdata_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(3),
      Q => \^q\(3)
    );
\wdata_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(4),
      Q => \^q\(4)
    );
\wdata_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(5),
      Q => \^q\(5)
    );
\wdata_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(6),
      Q => \^q\(6)
    );
\wdata_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(7),
      Q => \^q\(7)
    );
\wdata_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(8),
      Q => \^q\(8)
    );
\wdata_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => w_transfer,
      CLR => reset,
      D => AXI4_Lite_WDATA(9),
      Q => \^q\(9)
    );
wr_enb_1_reg: unisim.vcomponents.FDCE
     port map (
      C => AXI4_Lite_ACLK,
      CE => '1',
      CLR => reset,
      D => \w_transfer_and_wstrb__0\,
      Q => top_wr_enb
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_reset_sync is
  port (
    reset_out_reg_0 : out STD_LOGIC;
    IPCORE_CLK : in STD_LOGIC;
    reset_in : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_reset_sync : entity is "ADPCMDeco_ip_reset_sync";
end design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_reset_sync;

architecture STRUCTURE of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_reset_sync is
  signal reset_pipe : STD_LOGIC;
begin
reset_out_reg: unisim.vcomponents.FDPE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      D => reset_pipe,
      PRE => reset_in,
      Q => reset_out_reg_0
    );
reset_pipe_reg: unisim.vcomponents.FDPE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      D => '0',
      PRE => reset_in,
      Q => reset_pipe
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_src_Step_Size_Adaptor1 is
  port (
    Q : out STD_LOGIC_VECTOR ( 11 downto 0 );
    \in_rsvd_1_reg[31]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    O : out STD_LOGIC_VECTOR ( 1 downto 0 );
    \Gain1_out1_1__0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \Out_tmp_reg[0]\ : out STD_LOGIC;
    \Out_tmp_reg[7]\ : out STD_LOGIC;
    DI : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \read_reg_Out2[31]_i_4_0\ : out STD_LOGIC_VECTOR ( 28 downto 0 );
    CO : out STD_LOGIC_VECTOR ( 0 to 0 );
    \Gain1_out1_1__0_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \Gain1_out1_1__0_1\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \Gain1_out1_1__0_2\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \Gain1_out1_1__0_3\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \Gain1_out1_1__0_4\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \Gain1_out1_1__0_5\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \Gain1_out1_1__0_6\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    IPCORE_CLK : in STD_LOGIC;
    \Product_out1_1_reg[0]__1_0\ : in STD_LOGIC;
    A : in STD_LOGIC_VECTOR ( 1 downto 0 );
    D : in STD_LOGIC_VECTOR ( 11 downto 0 );
    Product1_out1_i_20_0 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Product1_out1_i_21_0 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Product_out1_carry_0 : in STD_LOGIC;
    P : in STD_LOGIC_VECTOR ( 32 downto 0 );
    \Delay_out1_reg[31]\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_src_Step_Size_Adaptor1 : entity is "ADPCMDeco_ip_src_Step_Size_Adaptor1";
end design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_src_Step_Size_Adaptor1;

architecture STRUCTURE of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_src_Step_Size_Adaptor1 is
  signal Delay1_ctrl_delay_out : STD_LOGIC;
  signal Delay1_out1 : STD_LOGIC_VECTOR ( 16 downto 1 );
  signal Product1_out1_1 : STD_LOGIC_VECTOR ( 31 to 31 );
  signal Product1_out1_10 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal Product1_out1_118_out : STD_LOGIC;
  signal \Product1_out1_11__0\ : STD_LOGIC;
  signal \Product1_out1__0_i_10_n_0\ : STD_LOGIC;
  signal \Product1_out1__0_i_11_n_0\ : STD_LOGIC;
  signal \Product1_out1__0_i_12_n_0\ : STD_LOGIC;
  signal \Product1_out1__0_i_13_n_0\ : STD_LOGIC;
  signal \Product1_out1__0_i_14_n_0\ : STD_LOGIC;
  signal \Product1_out1__0_i_15_n_0\ : STD_LOGIC;
  signal \Product1_out1__0_i_1_n_0\ : STD_LOGIC;
  signal \Product1_out1__0_i_2_n_0\ : STD_LOGIC;
  signal \Product1_out1__0_i_3_n_0\ : STD_LOGIC;
  signal \Product1_out1__0_i_4_n_0\ : STD_LOGIC;
  signal \Product1_out1__0_i_5_n_0\ : STD_LOGIC;
  signal \Product1_out1__0_i_6_n_0\ : STD_LOGIC;
  signal \Product1_out1__0_i_7_n_0\ : STD_LOGIC;
  signal \Product1_out1__0_i_8_n_0\ : STD_LOGIC;
  signal \Product1_out1__0_i_9_n_0\ : STD_LOGIC;
  signal \Product1_out1__0_n_103\ : STD_LOGIC;
  signal \Product1_out1__0_n_104\ : STD_LOGIC;
  signal \Product1_out1__0_n_105\ : STD_LOGIC;
  signal \Product1_out1__0_n_58\ : STD_LOGIC;
  signal \Product1_out1__0_n_59\ : STD_LOGIC;
  signal \Product1_out1__0_n_60\ : STD_LOGIC;
  signal \Product1_out1__0_n_61\ : STD_LOGIC;
  signal \Product1_out1__0_n_62\ : STD_LOGIC;
  signal \Product1_out1__0_n_63\ : STD_LOGIC;
  signal \Product1_out1__0_n_64\ : STD_LOGIC;
  signal \Product1_out1__0_n_65\ : STD_LOGIC;
  signal \Product1_out1__0_n_66\ : STD_LOGIC;
  signal \Product1_out1__0_n_67\ : STD_LOGIC;
  signal \Product1_out1__0_n_69\ : STD_LOGIC;
  signal \Product1_out1__0_n_70\ : STD_LOGIC;
  signal Product1_out1_i_11_n_0 : STD_LOGIC;
  signal Product1_out1_i_12_n_0 : STD_LOGIC;
  signal Product1_out1_i_15_n_0 : STD_LOGIC;
  signal Product1_out1_i_17_n_0 : STD_LOGIC;
  signal Product1_out1_i_3_n_0 : STD_LOGIC;
  signal Product1_out1_i_4_n_0 : STD_LOGIC;
  signal Product1_out1_i_7_n_0 : STD_LOGIC;
  signal Product1_out1_i_8_n_0 : STD_LOGIC;
  signal Product1_out1_n_105 : STD_LOGIC;
  signal Product1_out1_n_106 : STD_LOGIC;
  signal Product1_out1_n_107 : STD_LOGIC;
  signal Product1_out1_n_108 : STD_LOGIC;
  signal Product1_out1_n_109 : STD_LOGIC;
  signal Product1_out1_n_110 : STD_LOGIC;
  signal Product1_out1_n_111 : STD_LOGIC;
  signal Product1_out1_n_112 : STD_LOGIC;
  signal Product1_out1_n_113 : STD_LOGIC;
  signal Product1_out1_n_114 : STD_LOGIC;
  signal Product1_out1_n_115 : STD_LOGIC;
  signal Product1_out1_n_116 : STD_LOGIC;
  signal Product1_out1_n_117 : STD_LOGIC;
  signal Product1_out1_n_118 : STD_LOGIC;
  signal Product1_out1_n_119 : STD_LOGIC;
  signal Product1_out1_n_120 : STD_LOGIC;
  signal Product1_out1_n_121 : STD_LOGIC;
  signal Product1_out1_n_122 : STD_LOGIC;
  signal Product1_out1_n_123 : STD_LOGIC;
  signal Product1_out1_n_124 : STD_LOGIC;
  signal Product1_out1_n_125 : STD_LOGIC;
  signal Product1_out1_n_126 : STD_LOGIC;
  signal Product1_out1_n_127 : STD_LOGIC;
  signal Product1_out1_n_128 : STD_LOGIC;
  signal Product1_out1_n_129 : STD_LOGIC;
  signal Product1_out1_n_130 : STD_LOGIC;
  signal Product1_out1_n_131 : STD_LOGIC;
  signal Product1_out1_n_132 : STD_LOGIC;
  signal Product1_out1_n_133 : STD_LOGIC;
  signal Product1_out1_n_134 : STD_LOGIC;
  signal Product1_out1_n_135 : STD_LOGIC;
  signal Product1_out1_n_136 : STD_LOGIC;
  signal Product1_out1_n_137 : STD_LOGIC;
  signal Product1_out1_n_138 : STD_LOGIC;
  signal Product1_out1_n_139 : STD_LOGIC;
  signal Product1_out1_n_140 : STD_LOGIC;
  signal Product1_out1_n_141 : STD_LOGIC;
  signal Product1_out1_n_142 : STD_LOGIC;
  signal Product1_out1_n_143 : STD_LOGIC;
  signal Product1_out1_n_144 : STD_LOGIC;
  signal Product1_out1_n_145 : STD_LOGIC;
  signal Product1_out1_n_146 : STD_LOGIC;
  signal Product1_out1_n_147 : STD_LOGIC;
  signal Product1_out1_n_148 : STD_LOGIC;
  signal Product1_out1_n_149 : STD_LOGIC;
  signal Product1_out1_n_150 : STD_LOGIC;
  signal Product1_out1_n_151 : STD_LOGIC;
  signal Product1_out1_n_152 : STD_LOGIC;
  signal Product1_out1_n_153 : STD_LOGIC;
  signal Product1_out1_n_24 : STD_LOGIC;
  signal Product1_out1_n_25 : STD_LOGIC;
  signal Product1_out1_n_26 : STD_LOGIC;
  signal Product1_out1_n_27 : STD_LOGIC;
  signal Product1_out1_n_28 : STD_LOGIC;
  signal Product1_out1_n_29 : STD_LOGIC;
  signal Product1_out1_n_30 : STD_LOGIC;
  signal Product1_out1_n_31 : STD_LOGIC;
  signal Product1_out1_n_32 : STD_LOGIC;
  signal Product1_out1_n_33 : STD_LOGIC;
  signal Product1_out1_n_34 : STD_LOGIC;
  signal Product1_out1_n_35 : STD_LOGIC;
  signal Product1_out1_n_36 : STD_LOGIC;
  signal Product1_out1_n_37 : STD_LOGIC;
  signal Product1_out1_n_38 : STD_LOGIC;
  signal Product1_out1_n_39 : STD_LOGIC;
  signal Product1_out1_n_40 : STD_LOGIC;
  signal Product1_out1_n_41 : STD_LOGIC;
  signal Product1_out1_n_42 : STD_LOGIC;
  signal Product1_out1_n_43 : STD_LOGIC;
  signal Product1_out1_n_44 : STD_LOGIC;
  signal Product1_out1_n_45 : STD_LOGIC;
  signal Product1_out1_n_46 : STD_LOGIC;
  signal Product1_out1_n_47 : STD_LOGIC;
  signal Product1_out1_n_48 : STD_LOGIC;
  signal Product1_out1_n_49 : STD_LOGIC;
  signal Product1_out1_n_50 : STD_LOGIC;
  signal Product1_out1_n_51 : STD_LOGIC;
  signal Product1_out1_n_52 : STD_LOGIC;
  signal Product1_out1_n_53 : STD_LOGIC;
  signal Product1_out1_n_58 : STD_LOGIC;
  signal Product1_out1_n_59 : STD_LOGIC;
  signal Product1_out1_n_60 : STD_LOGIC;
  signal Product1_out1_n_61 : STD_LOGIC;
  signal Product1_out1_n_62 : STD_LOGIC;
  signal Product1_out1_n_63 : STD_LOGIC;
  signal Product1_out1_n_64 : STD_LOGIC;
  signal Product1_out1_n_65 : STD_LOGIC;
  signal Product1_out1_n_66 : STD_LOGIC;
  signal Product1_out1_n_67 : STD_LOGIC;
  signal Product1_out1_n_68 : STD_LOGIC;
  signal Product1_out1_n_69 : STD_LOGIC;
  signal Product1_out1_n_70 : STD_LOGIC;
  signal Product1_out1_n_71 : STD_LOGIC;
  signal Product1_out1_n_72 : STD_LOGIC;
  signal Product1_out1_n_73 : STD_LOGIC;
  signal Product1_out1_n_74 : STD_LOGIC;
  signal Product1_out1_n_75 : STD_LOGIC;
  signal Product1_out1_n_76 : STD_LOGIC;
  signal Product1_out1_n_77 : STD_LOGIC;
  signal Product1_out1_n_78 : STD_LOGIC;
  signal Product1_out1_n_79 : STD_LOGIC;
  signal Product1_out1_n_80 : STD_LOGIC;
  signal Product1_out1_n_81 : STD_LOGIC;
  signal Product1_out1_n_82 : STD_LOGIC;
  signal Product1_out1_n_83 : STD_LOGIC;
  signal Product1_out1_n_84 : STD_LOGIC;
  signal Product1_out1_n_85 : STD_LOGIC;
  signal Product1_out1_n_86 : STD_LOGIC;
  signal Product1_out1_n_87 : STD_LOGIC;
  signal Product1_out1_n_88 : STD_LOGIC;
  signal Product_out1_1_reg : STD_LOGIC_VECTOR ( 62 downto 20 );
  signal \Product_out1_1_reg[0]__1_n_0\ : STD_LOGIC;
  signal \Product_out1_1_reg[10]__1_n_0\ : STD_LOGIC;
  signal \Product_out1_1_reg[11]__1_n_0\ : STD_LOGIC;
  signal \Product_out1_1_reg[12]__1_n_0\ : STD_LOGIC;
  signal \Product_out1_1_reg[13]__1_n_0\ : STD_LOGIC;
  signal \Product_out1_1_reg[14]__1_n_0\ : STD_LOGIC;
  signal \Product_out1_1_reg[15]__1_n_0\ : STD_LOGIC;
  signal \Product_out1_1_reg[16]__1_n_0\ : STD_LOGIC;
  signal \Product_out1_1_reg[1]__1_n_0\ : STD_LOGIC;
  signal \Product_out1_1_reg[2]__1_n_0\ : STD_LOGIC;
  signal \Product_out1_1_reg[3]__1_n_0\ : STD_LOGIC;
  signal \Product_out1_1_reg[4]__1_n_0\ : STD_LOGIC;
  signal \Product_out1_1_reg[5]__1_n_0\ : STD_LOGIC;
  signal \Product_out1_1_reg[6]__1_n_0\ : STD_LOGIC;
  signal \Product_out1_1_reg[7]__1_n_0\ : STD_LOGIC;
  signal \Product_out1_1_reg[8]__1_n_0\ : STD_LOGIC;
  signal \Product_out1_1_reg[9]__1_n_0\ : STD_LOGIC;
  signal \Product_out1_1_reg_n_0_[0]\ : STD_LOGIC;
  signal \Product_out1_1_reg_n_0_[10]\ : STD_LOGIC;
  signal \Product_out1_1_reg_n_0_[11]\ : STD_LOGIC;
  signal \Product_out1_1_reg_n_0_[12]\ : STD_LOGIC;
  signal \Product_out1_1_reg_n_0_[13]\ : STD_LOGIC;
  signal \Product_out1_1_reg_n_0_[14]\ : STD_LOGIC;
  signal \Product_out1_1_reg_n_0_[15]\ : STD_LOGIC;
  signal \Product_out1_1_reg_n_0_[16]\ : STD_LOGIC;
  signal \Product_out1_1_reg_n_0_[1]\ : STD_LOGIC;
  signal \Product_out1_1_reg_n_0_[2]\ : STD_LOGIC;
  signal \Product_out1_1_reg_n_0_[3]\ : STD_LOGIC;
  signal \Product_out1_1_reg_n_0_[4]\ : STD_LOGIC;
  signal \Product_out1_1_reg_n_0_[5]\ : STD_LOGIC;
  signal \Product_out1_1_reg_n_0_[6]\ : STD_LOGIC;
  signal \Product_out1_1_reg_n_0_[7]\ : STD_LOGIC;
  signal \Product_out1_1_reg_n_0_[8]\ : STD_LOGIC;
  signal \Product_out1_1_reg_n_0_[9]\ : STD_LOGIC;
  signal Product_out1_20 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal Product_out1_2112_out : STD_LOGIC;
  signal \Product_out1_21__0\ : STD_LOGIC;
  signal \Product_out1__0_n_100\ : STD_LOGIC;
  signal \Product_out1__0_n_101\ : STD_LOGIC;
  signal \Product_out1__0_n_102\ : STD_LOGIC;
  signal \Product_out1__0_n_103\ : STD_LOGIC;
  signal \Product_out1__0_n_104\ : STD_LOGIC;
  signal \Product_out1__0_n_105\ : STD_LOGIC;
  signal \Product_out1__0_n_58\ : STD_LOGIC;
  signal \Product_out1__0_n_59\ : STD_LOGIC;
  signal \Product_out1__0_n_60\ : STD_LOGIC;
  signal \Product_out1__0_n_61\ : STD_LOGIC;
  signal \Product_out1__0_n_62\ : STD_LOGIC;
  signal \Product_out1__0_n_63\ : STD_LOGIC;
  signal \Product_out1__0_n_64\ : STD_LOGIC;
  signal \Product_out1__0_n_65\ : STD_LOGIC;
  signal \Product_out1__0_n_66\ : STD_LOGIC;
  signal \Product_out1__0_n_67\ : STD_LOGIC;
  signal \Product_out1__0_n_68\ : STD_LOGIC;
  signal \Product_out1__0_n_69\ : STD_LOGIC;
  signal \Product_out1__0_n_70\ : STD_LOGIC;
  signal \Product_out1__0_n_71\ : STD_LOGIC;
  signal \Product_out1__0_n_72\ : STD_LOGIC;
  signal \Product_out1__0_n_73\ : STD_LOGIC;
  signal \Product_out1__0_n_74\ : STD_LOGIC;
  signal \Product_out1__0_n_75\ : STD_LOGIC;
  signal \Product_out1__0_n_76\ : STD_LOGIC;
  signal \Product_out1__0_n_77\ : STD_LOGIC;
  signal \Product_out1__0_n_78\ : STD_LOGIC;
  signal \Product_out1__0_n_79\ : STD_LOGIC;
  signal \Product_out1__0_n_80\ : STD_LOGIC;
  signal \Product_out1__0_n_81\ : STD_LOGIC;
  signal \Product_out1__0_n_82\ : STD_LOGIC;
  signal \Product_out1__0_n_83\ : STD_LOGIC;
  signal \Product_out1__0_n_84\ : STD_LOGIC;
  signal \Product_out1__0_n_85\ : STD_LOGIC;
  signal \Product_out1__0_n_86\ : STD_LOGIC;
  signal \Product_out1__0_n_87\ : STD_LOGIC;
  signal \Product_out1__0_n_88\ : STD_LOGIC;
  signal \Product_out1__0_n_89\ : STD_LOGIC;
  signal \Product_out1__0_n_90\ : STD_LOGIC;
  signal \Product_out1__0_n_91\ : STD_LOGIC;
  signal \Product_out1__0_n_92\ : STD_LOGIC;
  signal \Product_out1__0_n_93\ : STD_LOGIC;
  signal \Product_out1__0_n_94\ : STD_LOGIC;
  signal \Product_out1__0_n_95\ : STD_LOGIC;
  signal \Product_out1__0_n_96\ : STD_LOGIC;
  signal \Product_out1__0_n_97\ : STD_LOGIC;
  signal \Product_out1__0_n_98\ : STD_LOGIC;
  signal \Product_out1__0_n_99\ : STD_LOGIC;
  signal \Product_out1__1_n_100\ : STD_LOGIC;
  signal \Product_out1__1_n_101\ : STD_LOGIC;
  signal \Product_out1__1_n_102\ : STD_LOGIC;
  signal \Product_out1__1_n_103\ : STD_LOGIC;
  signal \Product_out1__1_n_104\ : STD_LOGIC;
  signal \Product_out1__1_n_105\ : STD_LOGIC;
  signal \Product_out1__1_n_106\ : STD_LOGIC;
  signal \Product_out1__1_n_107\ : STD_LOGIC;
  signal \Product_out1__1_n_108\ : STD_LOGIC;
  signal \Product_out1__1_n_109\ : STD_LOGIC;
  signal \Product_out1__1_n_110\ : STD_LOGIC;
  signal \Product_out1__1_n_111\ : STD_LOGIC;
  signal \Product_out1__1_n_112\ : STD_LOGIC;
  signal \Product_out1__1_n_113\ : STD_LOGIC;
  signal \Product_out1__1_n_114\ : STD_LOGIC;
  signal \Product_out1__1_n_115\ : STD_LOGIC;
  signal \Product_out1__1_n_116\ : STD_LOGIC;
  signal \Product_out1__1_n_117\ : STD_LOGIC;
  signal \Product_out1__1_n_118\ : STD_LOGIC;
  signal \Product_out1__1_n_119\ : STD_LOGIC;
  signal \Product_out1__1_n_120\ : STD_LOGIC;
  signal \Product_out1__1_n_121\ : STD_LOGIC;
  signal \Product_out1__1_n_122\ : STD_LOGIC;
  signal \Product_out1__1_n_123\ : STD_LOGIC;
  signal \Product_out1__1_n_124\ : STD_LOGIC;
  signal \Product_out1__1_n_125\ : STD_LOGIC;
  signal \Product_out1__1_n_126\ : STD_LOGIC;
  signal \Product_out1__1_n_127\ : STD_LOGIC;
  signal \Product_out1__1_n_128\ : STD_LOGIC;
  signal \Product_out1__1_n_129\ : STD_LOGIC;
  signal \Product_out1__1_n_130\ : STD_LOGIC;
  signal \Product_out1__1_n_131\ : STD_LOGIC;
  signal \Product_out1__1_n_132\ : STD_LOGIC;
  signal \Product_out1__1_n_133\ : STD_LOGIC;
  signal \Product_out1__1_n_134\ : STD_LOGIC;
  signal \Product_out1__1_n_135\ : STD_LOGIC;
  signal \Product_out1__1_n_136\ : STD_LOGIC;
  signal \Product_out1__1_n_137\ : STD_LOGIC;
  signal \Product_out1__1_n_138\ : STD_LOGIC;
  signal \Product_out1__1_n_139\ : STD_LOGIC;
  signal \Product_out1__1_n_140\ : STD_LOGIC;
  signal \Product_out1__1_n_141\ : STD_LOGIC;
  signal \Product_out1__1_n_142\ : STD_LOGIC;
  signal \Product_out1__1_n_143\ : STD_LOGIC;
  signal \Product_out1__1_n_144\ : STD_LOGIC;
  signal \Product_out1__1_n_145\ : STD_LOGIC;
  signal \Product_out1__1_n_146\ : STD_LOGIC;
  signal \Product_out1__1_n_147\ : STD_LOGIC;
  signal \Product_out1__1_n_148\ : STD_LOGIC;
  signal \Product_out1__1_n_149\ : STD_LOGIC;
  signal \Product_out1__1_n_150\ : STD_LOGIC;
  signal \Product_out1__1_n_151\ : STD_LOGIC;
  signal \Product_out1__1_n_152\ : STD_LOGIC;
  signal \Product_out1__1_n_153\ : STD_LOGIC;
  signal \Product_out1__1_n_24\ : STD_LOGIC;
  signal \Product_out1__1_n_25\ : STD_LOGIC;
  signal \Product_out1__1_n_26\ : STD_LOGIC;
  signal \Product_out1__1_n_27\ : STD_LOGIC;
  signal \Product_out1__1_n_28\ : STD_LOGIC;
  signal \Product_out1__1_n_29\ : STD_LOGIC;
  signal \Product_out1__1_n_30\ : STD_LOGIC;
  signal \Product_out1__1_n_31\ : STD_LOGIC;
  signal \Product_out1__1_n_32\ : STD_LOGIC;
  signal \Product_out1__1_n_33\ : STD_LOGIC;
  signal \Product_out1__1_n_34\ : STD_LOGIC;
  signal \Product_out1__1_n_35\ : STD_LOGIC;
  signal \Product_out1__1_n_36\ : STD_LOGIC;
  signal \Product_out1__1_n_37\ : STD_LOGIC;
  signal \Product_out1__1_n_38\ : STD_LOGIC;
  signal \Product_out1__1_n_39\ : STD_LOGIC;
  signal \Product_out1__1_n_40\ : STD_LOGIC;
  signal \Product_out1__1_n_41\ : STD_LOGIC;
  signal \Product_out1__1_n_42\ : STD_LOGIC;
  signal \Product_out1__1_n_43\ : STD_LOGIC;
  signal \Product_out1__1_n_44\ : STD_LOGIC;
  signal \Product_out1__1_n_45\ : STD_LOGIC;
  signal \Product_out1__1_n_46\ : STD_LOGIC;
  signal \Product_out1__1_n_47\ : STD_LOGIC;
  signal \Product_out1__1_n_48\ : STD_LOGIC;
  signal \Product_out1__1_n_49\ : STD_LOGIC;
  signal \Product_out1__1_n_50\ : STD_LOGIC;
  signal \Product_out1__1_n_51\ : STD_LOGIC;
  signal \Product_out1__1_n_52\ : STD_LOGIC;
  signal \Product_out1__1_n_53\ : STD_LOGIC;
  signal \Product_out1__1_n_58\ : STD_LOGIC;
  signal \Product_out1__1_n_59\ : STD_LOGIC;
  signal \Product_out1__1_n_60\ : STD_LOGIC;
  signal \Product_out1__1_n_61\ : STD_LOGIC;
  signal \Product_out1__1_n_62\ : STD_LOGIC;
  signal \Product_out1__1_n_63\ : STD_LOGIC;
  signal \Product_out1__1_n_64\ : STD_LOGIC;
  signal \Product_out1__1_n_65\ : STD_LOGIC;
  signal \Product_out1__1_n_66\ : STD_LOGIC;
  signal \Product_out1__1_n_67\ : STD_LOGIC;
  signal \Product_out1__1_n_68\ : STD_LOGIC;
  signal \Product_out1__1_n_69\ : STD_LOGIC;
  signal \Product_out1__1_n_70\ : STD_LOGIC;
  signal \Product_out1__1_n_71\ : STD_LOGIC;
  signal \Product_out1__1_n_72\ : STD_LOGIC;
  signal \Product_out1__1_n_73\ : STD_LOGIC;
  signal \Product_out1__1_n_74\ : STD_LOGIC;
  signal \Product_out1__1_n_75\ : STD_LOGIC;
  signal \Product_out1__1_n_76\ : STD_LOGIC;
  signal \Product_out1__1_n_77\ : STD_LOGIC;
  signal \Product_out1__1_n_78\ : STD_LOGIC;
  signal \Product_out1__1_n_79\ : STD_LOGIC;
  signal \Product_out1__1_n_80\ : STD_LOGIC;
  signal \Product_out1__1_n_81\ : STD_LOGIC;
  signal \Product_out1__1_n_82\ : STD_LOGIC;
  signal \Product_out1__1_n_83\ : STD_LOGIC;
  signal \Product_out1__1_n_84\ : STD_LOGIC;
  signal \Product_out1__1_n_85\ : STD_LOGIC;
  signal \Product_out1__1_n_86\ : STD_LOGIC;
  signal \Product_out1__1_n_87\ : STD_LOGIC;
  signal \Product_out1__1_n_88\ : STD_LOGIC;
  signal \Product_out1__1_n_89\ : STD_LOGIC;
  signal \Product_out1__1_n_90\ : STD_LOGIC;
  signal \Product_out1__1_n_91\ : STD_LOGIC;
  signal \Product_out1__1_n_92\ : STD_LOGIC;
  signal \Product_out1__1_n_93\ : STD_LOGIC;
  signal \Product_out1__1_n_94\ : STD_LOGIC;
  signal \Product_out1__1_n_95\ : STD_LOGIC;
  signal \Product_out1__1_n_96\ : STD_LOGIC;
  signal \Product_out1__1_n_97\ : STD_LOGIC;
  signal \Product_out1__1_n_98\ : STD_LOGIC;
  signal \Product_out1__1_n_99\ : STD_LOGIC;
  signal \Product_out1__2_n_100\ : STD_LOGIC;
  signal \Product_out1__2_n_101\ : STD_LOGIC;
  signal \Product_out1__2_n_102\ : STD_LOGIC;
  signal \Product_out1__2_n_103\ : STD_LOGIC;
  signal \Product_out1__2_n_104\ : STD_LOGIC;
  signal \Product_out1__2_n_105\ : STD_LOGIC;
  signal \Product_out1__2_n_58\ : STD_LOGIC;
  signal \Product_out1__2_n_59\ : STD_LOGIC;
  signal \Product_out1__2_n_60\ : STD_LOGIC;
  signal \Product_out1__2_n_61\ : STD_LOGIC;
  signal \Product_out1__2_n_62\ : STD_LOGIC;
  signal \Product_out1__2_n_63\ : STD_LOGIC;
  signal \Product_out1__2_n_64\ : STD_LOGIC;
  signal \Product_out1__2_n_65\ : STD_LOGIC;
  signal \Product_out1__2_n_66\ : STD_LOGIC;
  signal \Product_out1__2_n_67\ : STD_LOGIC;
  signal \Product_out1__2_n_68\ : STD_LOGIC;
  signal \Product_out1__2_n_69\ : STD_LOGIC;
  signal \Product_out1__2_n_70\ : STD_LOGIC;
  signal \Product_out1__2_n_71\ : STD_LOGIC;
  signal \Product_out1__2_n_72\ : STD_LOGIC;
  signal \Product_out1__2_n_73\ : STD_LOGIC;
  signal \Product_out1__2_n_74\ : STD_LOGIC;
  signal \Product_out1__2_n_75\ : STD_LOGIC;
  signal \Product_out1__2_n_76\ : STD_LOGIC;
  signal \Product_out1__2_n_77\ : STD_LOGIC;
  signal \Product_out1__2_n_78\ : STD_LOGIC;
  signal \Product_out1__2_n_79\ : STD_LOGIC;
  signal \Product_out1__2_n_80\ : STD_LOGIC;
  signal \Product_out1__2_n_81\ : STD_LOGIC;
  signal \Product_out1__2_n_82\ : STD_LOGIC;
  signal \Product_out1__2_n_83\ : STD_LOGIC;
  signal \Product_out1__2_n_84\ : STD_LOGIC;
  signal \Product_out1__2_n_85\ : STD_LOGIC;
  signal \Product_out1__2_n_86\ : STD_LOGIC;
  signal \Product_out1__2_n_87\ : STD_LOGIC;
  signal \Product_out1__2_n_88\ : STD_LOGIC;
  signal \Product_out1__2_n_89\ : STD_LOGIC;
  signal \Product_out1__2_n_90\ : STD_LOGIC;
  signal \Product_out1__2_n_91\ : STD_LOGIC;
  signal \Product_out1__2_n_92\ : STD_LOGIC;
  signal \Product_out1__2_n_93\ : STD_LOGIC;
  signal \Product_out1__2_n_94\ : STD_LOGIC;
  signal \Product_out1__2_n_95\ : STD_LOGIC;
  signal \Product_out1__2_n_96\ : STD_LOGIC;
  signal \Product_out1__2_n_97\ : STD_LOGIC;
  signal \Product_out1__2_n_98\ : STD_LOGIC;
  signal \Product_out1__2_n_99\ : STD_LOGIC;
  signal \Product_out1_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__0_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__0_n_1\ : STD_LOGIC;
  signal \Product_out1_carry__0_n_2\ : STD_LOGIC;
  signal \Product_out1_carry__0_n_3\ : STD_LOGIC;
  signal \Product_out1_carry__10_i_1_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__10_i_2_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__10_i_3_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__10_i_4_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__10_i_5_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__10_i_6_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__10_i_7_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__10_n_1\ : STD_LOGIC;
  signal \Product_out1_carry__10_n_2\ : STD_LOGIC;
  signal \Product_out1_carry__10_n_3\ : STD_LOGIC;
  signal \Product_out1_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__1_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__1_n_1\ : STD_LOGIC;
  signal \Product_out1_carry__1_n_2\ : STD_LOGIC;
  signal \Product_out1_carry__1_n_3\ : STD_LOGIC;
  signal \Product_out1_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__2_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__2_n_1\ : STD_LOGIC;
  signal \Product_out1_carry__2_n_2\ : STD_LOGIC;
  signal \Product_out1_carry__2_n_3\ : STD_LOGIC;
  signal \Product_out1_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__3_i_5_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__3_i_6_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__3_i_7_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__3_i_8_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__3_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__3_n_1\ : STD_LOGIC;
  signal \Product_out1_carry__3_n_2\ : STD_LOGIC;
  signal \Product_out1_carry__3_n_3\ : STD_LOGIC;
  signal \Product_out1_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__4_i_5_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__4_i_6_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__4_i_7_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__4_i_8_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__4_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__4_n_1\ : STD_LOGIC;
  signal \Product_out1_carry__4_n_2\ : STD_LOGIC;
  signal \Product_out1_carry__4_n_3\ : STD_LOGIC;
  signal \Product_out1_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__5_i_4_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__5_i_5_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__5_i_6_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__5_i_7_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__5_i_8_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__5_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__5_n_1\ : STD_LOGIC;
  signal \Product_out1_carry__5_n_2\ : STD_LOGIC;
  signal \Product_out1_carry__5_n_3\ : STD_LOGIC;
  signal \Product_out1_carry__6_i_1_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__6_i_2_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__6_i_3_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__6_i_4_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__6_i_5_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__6_i_6_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__6_i_7_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__6_i_8_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__6_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__6_n_1\ : STD_LOGIC;
  signal \Product_out1_carry__6_n_2\ : STD_LOGIC;
  signal \Product_out1_carry__6_n_3\ : STD_LOGIC;
  signal \Product_out1_carry__7_i_1_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__7_i_2_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__7_i_3_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__7_i_4_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__7_i_5_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__7_i_6_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__7_i_7_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__7_i_8_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__7_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__7_n_1\ : STD_LOGIC;
  signal \Product_out1_carry__7_n_2\ : STD_LOGIC;
  signal \Product_out1_carry__7_n_3\ : STD_LOGIC;
  signal \Product_out1_carry__8_i_1_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__8_i_2_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__8_i_3_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__8_i_4_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__8_i_5_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__8_i_6_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__8_i_7_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__8_i_8_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__8_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__8_n_1\ : STD_LOGIC;
  signal \Product_out1_carry__8_n_2\ : STD_LOGIC;
  signal \Product_out1_carry__8_n_3\ : STD_LOGIC;
  signal \Product_out1_carry__9_i_1_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__9_i_2_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__9_i_3_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__9_i_4_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__9_i_5_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__9_i_6_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__9_i_7_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__9_i_8_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__9_n_0\ : STD_LOGIC;
  signal \Product_out1_carry__9_n_1\ : STD_LOGIC;
  signal \Product_out1_carry__9_n_2\ : STD_LOGIC;
  signal \Product_out1_carry__9_n_3\ : STD_LOGIC;
  signal Product_out1_carry_i_1_n_0 : STD_LOGIC;
  signal Product_out1_carry_i_2_n_0 : STD_LOGIC;
  signal Product_out1_carry_i_3_n_0 : STD_LOGIC;
  signal Product_out1_carry_i_4_n_0 : STD_LOGIC;
  signal Product_out1_carry_i_5_n_0 : STD_LOGIC;
  signal Product_out1_carry_i_6_n_0 : STD_LOGIC;
  signal Product_out1_carry_n_0 : STD_LOGIC;
  signal Product_out1_carry_n_1 : STD_LOGIC;
  signal Product_out1_carry_n_2 : STD_LOGIC;
  signal Product_out1_carry_n_3 : STD_LOGIC;
  signal Product_out1_carry_n_4 : STD_LOGIC;
  signal Product_out1_n_100 : STD_LOGIC;
  signal Product_out1_n_101 : STD_LOGIC;
  signal Product_out1_n_102 : STD_LOGIC;
  signal Product_out1_n_103 : STD_LOGIC;
  signal Product_out1_n_104 : STD_LOGIC;
  signal Product_out1_n_105 : STD_LOGIC;
  signal Product_out1_n_106 : STD_LOGIC;
  signal Product_out1_n_107 : STD_LOGIC;
  signal Product_out1_n_108 : STD_LOGIC;
  signal Product_out1_n_109 : STD_LOGIC;
  signal Product_out1_n_110 : STD_LOGIC;
  signal Product_out1_n_111 : STD_LOGIC;
  signal Product_out1_n_112 : STD_LOGIC;
  signal Product_out1_n_113 : STD_LOGIC;
  signal Product_out1_n_114 : STD_LOGIC;
  signal Product_out1_n_115 : STD_LOGIC;
  signal Product_out1_n_116 : STD_LOGIC;
  signal Product_out1_n_117 : STD_LOGIC;
  signal Product_out1_n_118 : STD_LOGIC;
  signal Product_out1_n_119 : STD_LOGIC;
  signal Product_out1_n_120 : STD_LOGIC;
  signal Product_out1_n_121 : STD_LOGIC;
  signal Product_out1_n_122 : STD_LOGIC;
  signal Product_out1_n_123 : STD_LOGIC;
  signal Product_out1_n_124 : STD_LOGIC;
  signal Product_out1_n_125 : STD_LOGIC;
  signal Product_out1_n_126 : STD_LOGIC;
  signal Product_out1_n_127 : STD_LOGIC;
  signal Product_out1_n_128 : STD_LOGIC;
  signal Product_out1_n_129 : STD_LOGIC;
  signal Product_out1_n_130 : STD_LOGIC;
  signal Product_out1_n_131 : STD_LOGIC;
  signal Product_out1_n_132 : STD_LOGIC;
  signal Product_out1_n_133 : STD_LOGIC;
  signal Product_out1_n_134 : STD_LOGIC;
  signal Product_out1_n_135 : STD_LOGIC;
  signal Product_out1_n_136 : STD_LOGIC;
  signal Product_out1_n_137 : STD_LOGIC;
  signal Product_out1_n_138 : STD_LOGIC;
  signal Product_out1_n_139 : STD_LOGIC;
  signal Product_out1_n_140 : STD_LOGIC;
  signal Product_out1_n_141 : STD_LOGIC;
  signal Product_out1_n_142 : STD_LOGIC;
  signal Product_out1_n_143 : STD_LOGIC;
  signal Product_out1_n_144 : STD_LOGIC;
  signal Product_out1_n_145 : STD_LOGIC;
  signal Product_out1_n_146 : STD_LOGIC;
  signal Product_out1_n_147 : STD_LOGIC;
  signal Product_out1_n_148 : STD_LOGIC;
  signal Product_out1_n_149 : STD_LOGIC;
  signal Product_out1_n_150 : STD_LOGIC;
  signal Product_out1_n_151 : STD_LOGIC;
  signal Product_out1_n_152 : STD_LOGIC;
  signal Product_out1_n_153 : STD_LOGIC;
  signal Product_out1_n_58 : STD_LOGIC;
  signal Product_out1_n_59 : STD_LOGIC;
  signal Product_out1_n_60 : STD_LOGIC;
  signal Product_out1_n_61 : STD_LOGIC;
  signal Product_out1_n_62 : STD_LOGIC;
  signal Product_out1_n_63 : STD_LOGIC;
  signal Product_out1_n_64 : STD_LOGIC;
  signal Product_out1_n_65 : STD_LOGIC;
  signal Product_out1_n_66 : STD_LOGIC;
  signal Product_out1_n_67 : STD_LOGIC;
  signal Product_out1_n_68 : STD_LOGIC;
  signal Product_out1_n_69 : STD_LOGIC;
  signal Product_out1_n_70 : STD_LOGIC;
  signal Product_out1_n_71 : STD_LOGIC;
  signal Product_out1_n_72 : STD_LOGIC;
  signal Product_out1_n_73 : STD_LOGIC;
  signal Product_out1_n_74 : STD_LOGIC;
  signal Product_out1_n_75 : STD_LOGIC;
  signal Product_out1_n_76 : STD_LOGIC;
  signal Product_out1_n_77 : STD_LOGIC;
  signal Product_out1_n_78 : STD_LOGIC;
  signal Product_out1_n_79 : STD_LOGIC;
  signal Product_out1_n_80 : STD_LOGIC;
  signal Product_out1_n_81 : STD_LOGIC;
  signal Product_out1_n_82 : STD_LOGIC;
  signal Product_out1_n_83 : STD_LOGIC;
  signal Product_out1_n_84 : STD_LOGIC;
  signal Product_out1_n_85 : STD_LOGIC;
  signal Product_out1_n_86 : STD_LOGIC;
  signal Product_out1_n_87 : STD_LOGIC;
  signal Product_out1_n_88 : STD_LOGIC;
  signal Product_out1_n_89 : STD_LOGIC;
  signal Product_out1_n_90 : STD_LOGIC;
  signal Product_out1_n_91 : STD_LOGIC;
  signal Product_out1_n_92 : STD_LOGIC;
  signal Product_out1_n_93 : STD_LOGIC;
  signal Product_out1_n_94 : STD_LOGIC;
  signal Product_out1_n_95 : STD_LOGIC;
  signal Product_out1_n_96 : STD_LOGIC;
  signal Product_out1_n_97 : STD_LOGIC;
  signal Product_out1_n_98 : STD_LOGIC;
  signal Product_out1_n_99 : STD_LOGIC;
  signal \^q\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal Saturation_out1 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \Saturation_out1[3]_i_3_n_0\ : STD_LOGIC;
  signal \Saturation_out1[3]_i_4_n_0\ : STD_LOGIC;
  signal \Saturation_out1[3]_i_5_n_0\ : STD_LOGIC;
  signal \Saturation_out1[3]_i_6_n_0\ : STD_LOGIC;
  signal \Saturation_out1[3]_i_7_n_0\ : STD_LOGIC;
  signal \Saturation_out1[3]_i_8_n_0\ : STD_LOGIC;
  signal Saturation_out1_1 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal Saturation_out1_11 : STD_LOGIC;
  signal Saturation_out1_110_in : STD_LOGIC;
  signal \Saturation_out1_11_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__0_n_0\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__0_n_1\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__0_n_2\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__0_n_3\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__1_n_0\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__1_n_1\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__1_n_2\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__1_n_3\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__2_n_1\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__2_n_2\ : STD_LOGIC;
  signal \Saturation_out1_11_carry__2_n_3\ : STD_LOGIC;
  signal Saturation_out1_11_carry_i_1_n_0 : STD_LOGIC;
  signal Saturation_out1_11_carry_i_2_n_0 : STD_LOGIC;
  signal Saturation_out1_11_carry_i_3_n_0 : STD_LOGIC;
  signal Saturation_out1_11_carry_i_4_n_0 : STD_LOGIC;
  signal Saturation_out1_11_carry_i_5_n_0 : STD_LOGIC;
  signal Saturation_out1_11_carry_i_6_n_0 : STD_LOGIC;
  signal Saturation_out1_11_carry_i_7_n_0 : STD_LOGIC;
  signal Saturation_out1_11_carry_i_8_n_0 : STD_LOGIC;
  signal Saturation_out1_11_carry_n_0 : STD_LOGIC;
  signal Saturation_out1_11_carry_n_1 : STD_LOGIC;
  signal Saturation_out1_11_carry_n_2 : STD_LOGIC;
  signal Saturation_out1_11_carry_n_3 : STD_LOGIC;
  signal \Saturation_out1_11_inferred__0/i__carry__0_n_0\ : STD_LOGIC;
  signal \Saturation_out1_11_inferred__0/i__carry__0_n_1\ : STD_LOGIC;
  signal \Saturation_out1_11_inferred__0/i__carry__0_n_2\ : STD_LOGIC;
  signal \Saturation_out1_11_inferred__0/i__carry__0_n_3\ : STD_LOGIC;
  signal \Saturation_out1_11_inferred__0/i__carry__1_n_0\ : STD_LOGIC;
  signal \Saturation_out1_11_inferred__0/i__carry__1_n_1\ : STD_LOGIC;
  signal \Saturation_out1_11_inferred__0/i__carry__1_n_2\ : STD_LOGIC;
  signal \Saturation_out1_11_inferred__0/i__carry__1_n_3\ : STD_LOGIC;
  signal \Saturation_out1_11_inferred__0/i__carry__2_n_1\ : STD_LOGIC;
  signal \Saturation_out1_11_inferred__0/i__carry__2_n_2\ : STD_LOGIC;
  signal \Saturation_out1_11_inferred__0/i__carry__2_n_3\ : STD_LOGIC;
  signal \Saturation_out1_11_inferred__0/i__carry_n_0\ : STD_LOGIC;
  signal \Saturation_out1_11_inferred__0/i__carry_n_1\ : STD_LOGIC;
  signal \Saturation_out1_11_inferred__0/i__carry_n_2\ : STD_LOGIC;
  signal \Saturation_out1_11_inferred__0/i__carry_n_3\ : STD_LOGIC;
  signal \Saturation_out1_reg[11]_i_2_n_0\ : STD_LOGIC;
  signal \Saturation_out1_reg[11]_i_2_n_1\ : STD_LOGIC;
  signal \Saturation_out1_reg[11]_i_2_n_2\ : STD_LOGIC;
  signal \Saturation_out1_reg[11]_i_2_n_3\ : STD_LOGIC;
  signal \Saturation_out1_reg[15]_i_2_n_0\ : STD_LOGIC;
  signal \Saturation_out1_reg[15]_i_2_n_1\ : STD_LOGIC;
  signal \Saturation_out1_reg[15]_i_2_n_2\ : STD_LOGIC;
  signal \Saturation_out1_reg[15]_i_2_n_3\ : STD_LOGIC;
  signal \Saturation_out1_reg[19]_i_2_n_0\ : STD_LOGIC;
  signal \Saturation_out1_reg[19]_i_2_n_1\ : STD_LOGIC;
  signal \Saturation_out1_reg[19]_i_2_n_2\ : STD_LOGIC;
  signal \Saturation_out1_reg[19]_i_2_n_3\ : STD_LOGIC;
  signal \Saturation_out1_reg[23]_i_2_n_0\ : STD_LOGIC;
  signal \Saturation_out1_reg[23]_i_2_n_1\ : STD_LOGIC;
  signal \Saturation_out1_reg[23]_i_2_n_2\ : STD_LOGIC;
  signal \Saturation_out1_reg[23]_i_2_n_3\ : STD_LOGIC;
  signal \Saturation_out1_reg[27]_i_2_n_0\ : STD_LOGIC;
  signal \Saturation_out1_reg[27]_i_2_n_1\ : STD_LOGIC;
  signal \Saturation_out1_reg[27]_i_2_n_2\ : STD_LOGIC;
  signal \Saturation_out1_reg[27]_i_2_n_3\ : STD_LOGIC;
  signal \Saturation_out1_reg[31]_i_2_n_1\ : STD_LOGIC;
  signal \Saturation_out1_reg[31]_i_2_n_2\ : STD_LOGIC;
  signal \Saturation_out1_reg[31]_i_2_n_3\ : STD_LOGIC;
  signal \Saturation_out1_reg[3]_i_2_n_0\ : STD_LOGIC;
  signal \Saturation_out1_reg[3]_i_2_n_1\ : STD_LOGIC;
  signal \Saturation_out1_reg[3]_i_2_n_2\ : STD_LOGIC;
  signal \Saturation_out1_reg[3]_i_2_n_3\ : STD_LOGIC;
  signal \Saturation_out1_reg[7]_i_2_n_0\ : STD_LOGIC;
  signal \Saturation_out1_reg[7]_i_2_n_1\ : STD_LOGIC;
  signal \Saturation_out1_reg[7]_i_2_n_2\ : STD_LOGIC;
  signal \Saturation_out1_reg[7]_i_2_n_3\ : STD_LOGIC;
  signal \Sum1_out1_carry__0_n_0\ : STD_LOGIC;
  signal \Sum1_out1_carry__0_n_1\ : STD_LOGIC;
  signal \Sum1_out1_carry__0_n_2\ : STD_LOGIC;
  signal \Sum1_out1_carry__0_n_3\ : STD_LOGIC;
  signal \Sum1_out1_carry__0_n_4\ : STD_LOGIC;
  signal \Sum1_out1_carry__0_n_5\ : STD_LOGIC;
  signal \Sum1_out1_carry__0_n_6\ : STD_LOGIC;
  signal \Sum1_out1_carry__0_n_7\ : STD_LOGIC;
  signal \Sum1_out1_carry__1_n_1\ : STD_LOGIC;
  signal \Sum1_out1_carry__1_n_2\ : STD_LOGIC;
  signal \Sum1_out1_carry__1_n_3\ : STD_LOGIC;
  signal \Sum1_out1_carry__1_n_5\ : STD_LOGIC;
  signal \Sum1_out1_carry__1_n_6\ : STD_LOGIC;
  signal Sum1_out1_carry_n_0 : STD_LOGIC;
  signal Sum1_out1_carry_n_1 : STD_LOGIC;
  signal Sum1_out1_carry_n_2 : STD_LOGIC;
  signal Sum1_out1_carry_n_3 : STD_LOGIC;
  signal Sum1_out1_carry_n_4 : STD_LOGIC;
  signal Sum1_out1_carry_n_5 : STD_LOGIC;
  signal Sum1_out1_carry_n_6 : STD_LOGIC;
  signal \i__carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_6_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_7_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_8_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_6_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_7_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_8_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_6_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_7_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_8_n_0\ : STD_LOGIC;
  signal \i__carry_i_1_n_0\ : STD_LOGIC;
  signal \i__carry_i_2_n_0\ : STD_LOGIC;
  signal \i__carry_i_3_n_0\ : STD_LOGIC;
  signal \i__carry_i_4_n_0\ : STD_LOGIC;
  signal \i__carry_i_5_n_0\ : STD_LOGIC;
  signal \i__carry_i_6_n_0\ : STD_LOGIC;
  signal \i__carry_i_7_n_0\ : STD_LOGIC;
  signal \i__carry_i_8_n_0\ : STD_LOGIC;
  signal p_0_in2_in : STD_LOGIC;
  signal p_10_in : STD_LOGIC;
  signal p_11_in : STD_LOGIC;
  signal p_12_in : STD_LOGIC;
  signal p_13_in : STD_LOGIC;
  signal p_14_in : STD_LOGIC;
  signal p_15_in : STD_LOGIC;
  signal p_16_in : STD_LOGIC;
  signal p_17_in : STD_LOGIC;
  signal p_19_in : STD_LOGIC;
  signal p_19_in0_in : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal p_1_in3_in : STD_LOGIC;
  signal p_2_in : STD_LOGIC;
  signal p_2_in4_in : STD_LOGIC;
  signal p_3_in : STD_LOGIC;
  signal p_4_in : STD_LOGIC;
  signal p_5_in : STD_LOGIC;
  signal p_6_in : STD_LOGIC;
  signal p_7_in : STD_LOGIC;
  signal p_8_in : STD_LOGIC;
  signal p_9_in : STD_LOGIC;
  signal \read_reg_Out2[31]_i_5_n_0\ : STD_LOGIC;
  signal \read_reg_Out2[31]_i_6_n_0\ : STD_LOGIC;
  signal \read_reg_Out2[31]_i_7_n_0\ : STD_LOGIC;
  signal \read_reg_Out2[31]_i_8_n_0\ : STD_LOGIC;
  signal \read_reg_Out2[3]_i_3_n_0\ : STD_LOGIC;
  signal \read_reg_Out2[3]_i_4_n_0\ : STD_LOGIC;
  signal \read_reg_Out2[3]_i_5_n_0\ : STD_LOGIC;
  signal \read_reg_Out2[3]_i_6_n_0\ : STD_LOGIC;
  signal \read_reg_Out2[3]_i_7_n_0\ : STD_LOGIC;
  signal \read_reg_Out2[3]_i_8_n_0\ : STD_LOGIC;
  signal \read_reg_Out2_reg[11]_i_2_n_0\ : STD_LOGIC;
  signal \read_reg_Out2_reg[11]_i_2_n_1\ : STD_LOGIC;
  signal \read_reg_Out2_reg[11]_i_2_n_2\ : STD_LOGIC;
  signal \read_reg_Out2_reg[11]_i_2_n_3\ : STD_LOGIC;
  signal \read_reg_Out2_reg[15]_i_2_n_0\ : STD_LOGIC;
  signal \read_reg_Out2_reg[15]_i_2_n_1\ : STD_LOGIC;
  signal \read_reg_Out2_reg[15]_i_2_n_2\ : STD_LOGIC;
  signal \read_reg_Out2_reg[15]_i_2_n_3\ : STD_LOGIC;
  signal \read_reg_Out2_reg[19]_i_2_n_0\ : STD_LOGIC;
  signal \read_reg_Out2_reg[19]_i_2_n_1\ : STD_LOGIC;
  signal \read_reg_Out2_reg[19]_i_2_n_2\ : STD_LOGIC;
  signal \read_reg_Out2_reg[19]_i_2_n_3\ : STD_LOGIC;
  signal \read_reg_Out2_reg[23]_i_2_n_0\ : STD_LOGIC;
  signal \read_reg_Out2_reg[23]_i_2_n_1\ : STD_LOGIC;
  signal \read_reg_Out2_reg[23]_i_2_n_2\ : STD_LOGIC;
  signal \read_reg_Out2_reg[23]_i_2_n_3\ : STD_LOGIC;
  signal \read_reg_Out2_reg[27]_i_2_n_0\ : STD_LOGIC;
  signal \read_reg_Out2_reg[27]_i_2_n_1\ : STD_LOGIC;
  signal \read_reg_Out2_reg[27]_i_2_n_2\ : STD_LOGIC;
  signal \read_reg_Out2_reg[27]_i_2_n_3\ : STD_LOGIC;
  signal \read_reg_Out2_reg[31]_i_2_n_1\ : STD_LOGIC;
  signal \read_reg_Out2_reg[31]_i_2_n_2\ : STD_LOGIC;
  signal \read_reg_Out2_reg[31]_i_2_n_3\ : STD_LOGIC;
  signal \read_reg_Out2_reg[3]_i_2_n_0\ : STD_LOGIC;
  signal \read_reg_Out2_reg[3]_i_2_n_1\ : STD_LOGIC;
  signal \read_reg_Out2_reg[3]_i_2_n_2\ : STD_LOGIC;
  signal \read_reg_Out2_reg[3]_i_2_n_3\ : STD_LOGIC;
  signal \read_reg_Out2_reg[7]_i_2_n_0\ : STD_LOGIC;
  signal \read_reg_Out2_reg[7]_i_2_n_1\ : STD_LOGIC;
  signal \read_reg_Out2_reg[7]_i_2_n_2\ : STD_LOGIC;
  signal \read_reg_Out2_reg[7]_i_2_n_3\ : STD_LOGIC;
  signal \NLW_Delay_out1_reg[31]_i_3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_Delay_out1_reg[31]_i_3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_Product1_out1_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_Product1_out1_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_Product1_out1_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_Product1_out1_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_Product1_out1_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_Product1_out1_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_Product1_out1_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_Product1_out1_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_Product1_out1__0_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product1_out1__0_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product1_out1__0_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product1_out1__0_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product1_out1__0_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product1_out1__0_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product1_out1__0_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_Product1_out1__0_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_Product1_out1__0_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_Product1_out1__0_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal NLW_Product_out1_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_Product_out1_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_Product_out1_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_Product_out1_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_Product_out1_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_Product_out1_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_Product_out1_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_Product_out1_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_Product_out1_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_Product_out1__0_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product_out1__0_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product_out1__0_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product_out1__0_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product_out1__0_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product_out1__0_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product_out1__0_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_Product_out1__0_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_Product_out1__0_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_Product_out1__0_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_Product_out1__1_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product_out1__1_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product_out1__1_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product_out1__1_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product_out1__1_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product_out1__1_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product_out1__1_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_Product_out1__1_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_Product_out1__2_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product_out1__2_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product_out1__2_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product_out1__2_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product_out1__2_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product_out1__2_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Product_out1__2_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_Product_out1__2_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_Product_out1__2_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_Product_out1__2_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_Product_out1_carry__10_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_Saturation_out1_11_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_Saturation_out1_11_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_Saturation_out1_11_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_Saturation_out1_11_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_Saturation_out1_11_inferred__0/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_Saturation_out1_11_inferred__0/i__carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_Saturation_out1_11_inferred__0/i__carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_Saturation_out1_11_inferred__0/i__carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_Saturation_out1_reg[31]_i_2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_Sum1_out1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_read_reg_Out2_reg[31]_i_2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute METHODOLOGY_DRC_VIOS : string;
  attribute METHODOLOGY_DRC_VIOS of Product1_out1 : label is "{SYNTH-13 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of \Product1_out1__0\ : label is "{SYNTH-13 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of Product_out1 : label is "{SYNTH-10 {cell *THIS*} {string 15x18 4}}";
  attribute METHODOLOGY_DRC_VIOS of \Product_out1__0\ : label is "{SYNTH-10 {cell *THIS*} {string 15x15 4}}";
  attribute METHODOLOGY_DRC_VIOS of \Product_out1__1\ : label is "{SYNTH-10 {cell *THIS*} {string 18x18 4}}";
  attribute METHODOLOGY_DRC_VIOS of \Product_out1__2\ : label is "{SYNTH-10 {cell *THIS*} {string 18x15 4}}";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of Product_out1_carry : label is 35;
  attribute ADDER_THRESHOLD of \Product_out1_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \Product_out1_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \Product_out1_carry__10\ : label is 35;
  attribute ADDER_THRESHOLD of \Product_out1_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \Product_out1_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \Product_out1_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \Product_out1_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \Product_out1_carry__6\ : label is 35;
  attribute ADDER_THRESHOLD of \Product_out1_carry__7\ : label is 35;
  attribute ADDER_THRESHOLD of \Product_out1_carry__8\ : label is 35;
  attribute ADDER_THRESHOLD of \Product_out1_carry__9\ : label is 35;
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of Saturation_out1_11_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \Saturation_out1_11_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \Saturation_out1_11_carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \Saturation_out1_11_carry__2\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \Saturation_out1_11_inferred__0/i__carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \Saturation_out1_11_inferred__0/i__carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \Saturation_out1_11_inferred__0/i__carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \Saturation_out1_11_inferred__0/i__carry__2\ : label is 11;
  attribute ADDER_THRESHOLD of \Saturation_out1_reg[11]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \Saturation_out1_reg[15]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \Saturation_out1_reg[19]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \Saturation_out1_reg[23]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \Saturation_out1_reg[27]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \Saturation_out1_reg[31]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \Saturation_out1_reg[3]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \Saturation_out1_reg[7]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \read_reg_Out2_reg[11]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \read_reg_Out2_reg[15]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \read_reg_Out2_reg[19]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \read_reg_Out2_reg[23]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \read_reg_Out2_reg[27]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \read_reg_Out2_reg[31]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \read_reg_Out2_reg[3]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \read_reg_Out2_reg[7]_i_2\ : label is 35;
begin
  Q(11 downto 0) <= \^q\(11 downto 0);
Delay1_ctrl_delay_out_reg: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => E(0),
      Q => Delay1_ctrl_delay_out
    );
\Delay_out1_reg[31]_i_3\: unisim.vcomponents.CARRY4
     port map (
      CI => \Delay_out1_reg[31]\(0),
      CO(3 downto 1) => \NLW_Delay_out1_reg[31]_i_3_CO_UNCONNECTED\(3 downto 1),
      CO(0) => CO(0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_Delay_out1_reg[31]_i_3_O_UNCONNECTED\(3 downto 0),
      S(3 downto 0) => B"0001"
    );
Product1_out1: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 0,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 0,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29 downto 22) => B"00000000",
      A(21) => A(1),
      A(20) => '0',
      A(19) => A(0),
      A(18 downto 0) => B"0000000000000000000",
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29) => Product1_out1_n_24,
      ACOUT(28) => Product1_out1_n_25,
      ACOUT(27) => Product1_out1_n_26,
      ACOUT(26) => Product1_out1_n_27,
      ACOUT(25) => Product1_out1_n_28,
      ACOUT(24) => Product1_out1_n_29,
      ACOUT(23) => Product1_out1_n_30,
      ACOUT(22) => Product1_out1_n_31,
      ACOUT(21) => Product1_out1_n_32,
      ACOUT(20) => Product1_out1_n_33,
      ACOUT(19) => Product1_out1_n_34,
      ACOUT(18) => Product1_out1_n_35,
      ACOUT(17) => Product1_out1_n_36,
      ACOUT(16) => Product1_out1_n_37,
      ACOUT(15) => Product1_out1_n_38,
      ACOUT(14) => Product1_out1_n_39,
      ACOUT(13) => Product1_out1_n_40,
      ACOUT(12) => Product1_out1_n_41,
      ACOUT(11) => Product1_out1_n_42,
      ACOUT(10) => Product1_out1_n_43,
      ACOUT(9) => Product1_out1_n_44,
      ACOUT(8) => Product1_out1_n_45,
      ACOUT(7) => Product1_out1_n_46,
      ACOUT(6) => Product1_out1_n_47,
      ACOUT(5) => Product1_out1_n_48,
      ACOUT(4) => Product1_out1_n_49,
      ACOUT(3) => Product1_out1_n_50,
      ACOUT(2) => Product1_out1_n_51,
      ACOUT(1) => Product1_out1_n_52,
      ACOUT(0) => Product1_out1_n_53,
      ALUMODE(3 downto 0) => B"0000",
      B(17) => '0',
      B(16 downto 15) => Delay1_out1(16 downto 15),
      B(14) => Product1_out1_i_3_n_0,
      B(13) => Product1_out1_i_4_n_0,
      B(12 downto 11) => Delay1_out1(12 downto 11),
      B(10) => Product1_out1_i_7_n_0,
      B(9) => Product1_out1_i_8_n_0,
      B(8 downto 7) => Delay1_out1(8 downto 7),
      B(6) => Product1_out1_i_11_n_0,
      B(5) => Product1_out1_i_12_n_0,
      B(4 downto 3) => Delay1_out1(4 downto 3),
      B(2) => Product1_out1_i_15_n_0,
      B(1) => Delay1_out1(1),
      B(0) => Product1_out1_i_17_n_0,
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_Product1_out1_BCOUT_UNCONNECTED(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_Product1_out1_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_Product1_out1_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '0',
      CEP => '0',
      CLK => '0',
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_Product1_out1_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 0) => B"0000101",
      OVERFLOW => NLW_Product1_out1_OVERFLOW_UNCONNECTED,
      P(47) => Product1_out1_n_58,
      P(46) => Product1_out1_n_59,
      P(45) => Product1_out1_n_60,
      P(44) => Product1_out1_n_61,
      P(43) => Product1_out1_n_62,
      P(42) => Product1_out1_n_63,
      P(41) => Product1_out1_n_64,
      P(40) => Product1_out1_n_65,
      P(39) => Product1_out1_n_66,
      P(38) => Product1_out1_n_67,
      P(37) => Product1_out1_n_68,
      P(36) => Product1_out1_n_69,
      P(35) => Product1_out1_n_70,
      P(34) => Product1_out1_n_71,
      P(33) => Product1_out1_n_72,
      P(32) => Product1_out1_n_73,
      P(31) => Product1_out1_n_74,
      P(30) => Product1_out1_n_75,
      P(29) => Product1_out1_n_76,
      P(28) => Product1_out1_n_77,
      P(27) => Product1_out1_n_78,
      P(26) => Product1_out1_n_79,
      P(25) => Product1_out1_n_80,
      P(24) => Product1_out1_n_81,
      P(23) => Product1_out1_n_82,
      P(22) => Product1_out1_n_83,
      P(21) => Product1_out1_n_84,
      P(20) => Product1_out1_n_85,
      P(19) => Product1_out1_n_86,
      P(18) => Product1_out1_n_87,
      P(17) => Product1_out1_n_88,
      P(16) => p_2_in,
      P(15) => p_3_in,
      P(14) => p_4_in,
      P(13) => p_5_in,
      P(12) => p_6_in,
      P(11) => p_7_in,
      P(10) => p_8_in,
      P(9) => p_9_in,
      P(8) => p_10_in,
      P(7) => p_11_in,
      P(6) => p_12_in,
      P(5) => p_13_in,
      P(4) => p_14_in,
      P(3) => p_15_in,
      P(2) => p_16_in,
      P(1) => p_17_in,
      P(0) => Product1_out1_n_105,
      PATTERNBDETECT => NLW_Product1_out1_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_Product1_out1_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47) => Product1_out1_n_106,
      PCOUT(46) => Product1_out1_n_107,
      PCOUT(45) => Product1_out1_n_108,
      PCOUT(44) => Product1_out1_n_109,
      PCOUT(43) => Product1_out1_n_110,
      PCOUT(42) => Product1_out1_n_111,
      PCOUT(41) => Product1_out1_n_112,
      PCOUT(40) => Product1_out1_n_113,
      PCOUT(39) => Product1_out1_n_114,
      PCOUT(38) => Product1_out1_n_115,
      PCOUT(37) => Product1_out1_n_116,
      PCOUT(36) => Product1_out1_n_117,
      PCOUT(35) => Product1_out1_n_118,
      PCOUT(34) => Product1_out1_n_119,
      PCOUT(33) => Product1_out1_n_120,
      PCOUT(32) => Product1_out1_n_121,
      PCOUT(31) => Product1_out1_n_122,
      PCOUT(30) => Product1_out1_n_123,
      PCOUT(29) => Product1_out1_n_124,
      PCOUT(28) => Product1_out1_n_125,
      PCOUT(27) => Product1_out1_n_126,
      PCOUT(26) => Product1_out1_n_127,
      PCOUT(25) => Product1_out1_n_128,
      PCOUT(24) => Product1_out1_n_129,
      PCOUT(23) => Product1_out1_n_130,
      PCOUT(22) => Product1_out1_n_131,
      PCOUT(21) => Product1_out1_n_132,
      PCOUT(20) => Product1_out1_n_133,
      PCOUT(19) => Product1_out1_n_134,
      PCOUT(18) => Product1_out1_n_135,
      PCOUT(17) => Product1_out1_n_136,
      PCOUT(16) => Product1_out1_n_137,
      PCOUT(15) => Product1_out1_n_138,
      PCOUT(14) => Product1_out1_n_139,
      PCOUT(13) => Product1_out1_n_140,
      PCOUT(12) => Product1_out1_n_141,
      PCOUT(11) => Product1_out1_n_142,
      PCOUT(10) => Product1_out1_n_143,
      PCOUT(9) => Product1_out1_n_144,
      PCOUT(8) => Product1_out1_n_145,
      PCOUT(7) => Product1_out1_n_146,
      PCOUT(6) => Product1_out1_n_147,
      PCOUT(5) => Product1_out1_n_148,
      PCOUT(4) => Product1_out1_n_149,
      PCOUT(3) => Product1_out1_n_150,
      PCOUT(2) => Product1_out1_n_151,
      PCOUT(1) => Product1_out1_n_152,
      PCOUT(0) => Product1_out1_n_153,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_Product1_out1_UNDERFLOW_UNCONNECTED
    );
\Product1_out1__0\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "CASCADE",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 0,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 0,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29 downto 0) => B"000000000000000000000000000000",
      ACIN(29) => Product1_out1_n_24,
      ACIN(28) => Product1_out1_n_25,
      ACIN(27) => Product1_out1_n_26,
      ACIN(26) => Product1_out1_n_27,
      ACIN(25) => Product1_out1_n_28,
      ACIN(24) => Product1_out1_n_29,
      ACIN(23) => Product1_out1_n_30,
      ACIN(22) => Product1_out1_n_31,
      ACIN(21) => Product1_out1_n_32,
      ACIN(20) => Product1_out1_n_33,
      ACIN(19) => Product1_out1_n_34,
      ACIN(18) => Product1_out1_n_35,
      ACIN(17) => Product1_out1_n_36,
      ACIN(16) => Product1_out1_n_37,
      ACIN(15) => Product1_out1_n_38,
      ACIN(14) => Product1_out1_n_39,
      ACIN(13) => Product1_out1_n_40,
      ACIN(12) => Product1_out1_n_41,
      ACIN(11) => Product1_out1_n_42,
      ACIN(10) => Product1_out1_n_43,
      ACIN(9) => Product1_out1_n_44,
      ACIN(8) => Product1_out1_n_45,
      ACIN(7) => Product1_out1_n_46,
      ACIN(6) => Product1_out1_n_47,
      ACIN(5) => Product1_out1_n_48,
      ACIN(4) => Product1_out1_n_49,
      ACIN(3) => Product1_out1_n_50,
      ACIN(2) => Product1_out1_n_51,
      ACIN(1) => Product1_out1_n_52,
      ACIN(0) => Product1_out1_n_53,
      ACOUT(29 downto 0) => \NLW_Product1_out1__0_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => \Product1_out1__0_i_1_n_0\,
      B(16) => \Product1_out1__0_i_1_n_0\,
      B(15) => \Product1_out1__0_i_1_n_0\,
      B(14) => \Product1_out1__0_i_1_n_0\,
      B(13) => \Product1_out1__0_i_2_n_0\,
      B(12) => \Product1_out1__0_i_3_n_0\,
      B(11) => \Product1_out1__0_i_4_n_0\,
      B(10) => \Product1_out1__0_i_5_n_0\,
      B(9) => \Product1_out1__0_i_6_n_0\,
      B(8) => \Product1_out1__0_i_7_n_0\,
      B(7) => \Product1_out1__0_i_8_n_0\,
      B(6) => \Product1_out1__0_i_9_n_0\,
      B(5) => \Product1_out1__0_i_10_n_0\,
      B(4) => \Product1_out1__0_i_11_n_0\,
      B(3) => \Product1_out1__0_i_12_n_0\,
      B(2) => \Product1_out1__0_i_13_n_0\,
      B(1) => \Product1_out1__0_i_14_n_0\,
      B(0) => \Product1_out1__0_i_15_n_0\,
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_Product1_out1__0_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_Product1_out1__0_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_Product1_out1__0_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '0',
      CEP => '0',
      CLK => '0',
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_Product1_out1__0_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"1010101",
      OVERFLOW => \NLW_Product1_out1__0_OVERFLOW_UNCONNECTED\,
      P(47) => \Product1_out1__0_n_58\,
      P(46) => \Product1_out1__0_n_59\,
      P(45) => \Product1_out1__0_n_60\,
      P(44) => \Product1_out1__0_n_61\,
      P(43) => \Product1_out1__0_n_62\,
      P(42) => \Product1_out1__0_n_63\,
      P(41) => \Product1_out1__0_n_64\,
      P(40) => \Product1_out1__0_n_65\,
      P(39) => \Product1_out1__0_n_66\,
      P(38) => \Product1_out1__0_n_67\,
      P(37) => p_19_in,
      P(36) => \Product1_out1__0_n_69\,
      P(35) => \Product1_out1__0_n_70\,
      P(34 downto 3) => p_1_in(31 downto 0),
      P(2) => \Product1_out1__0_n_103\,
      P(1) => \Product1_out1__0_n_104\,
      P(0) => \Product1_out1__0_n_105\,
      PATTERNBDETECT => \NLW_Product1_out1__0_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_Product1_out1__0_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => Product1_out1_n_106,
      PCIN(46) => Product1_out1_n_107,
      PCIN(45) => Product1_out1_n_108,
      PCIN(44) => Product1_out1_n_109,
      PCIN(43) => Product1_out1_n_110,
      PCIN(42) => Product1_out1_n_111,
      PCIN(41) => Product1_out1_n_112,
      PCIN(40) => Product1_out1_n_113,
      PCIN(39) => Product1_out1_n_114,
      PCIN(38) => Product1_out1_n_115,
      PCIN(37) => Product1_out1_n_116,
      PCIN(36) => Product1_out1_n_117,
      PCIN(35) => Product1_out1_n_118,
      PCIN(34) => Product1_out1_n_119,
      PCIN(33) => Product1_out1_n_120,
      PCIN(32) => Product1_out1_n_121,
      PCIN(31) => Product1_out1_n_122,
      PCIN(30) => Product1_out1_n_123,
      PCIN(29) => Product1_out1_n_124,
      PCIN(28) => Product1_out1_n_125,
      PCIN(27) => Product1_out1_n_126,
      PCIN(26) => Product1_out1_n_127,
      PCIN(25) => Product1_out1_n_128,
      PCIN(24) => Product1_out1_n_129,
      PCIN(23) => Product1_out1_n_130,
      PCIN(22) => Product1_out1_n_131,
      PCIN(21) => Product1_out1_n_132,
      PCIN(20) => Product1_out1_n_133,
      PCIN(19) => Product1_out1_n_134,
      PCIN(18) => Product1_out1_n_135,
      PCIN(17) => Product1_out1_n_136,
      PCIN(16) => Product1_out1_n_137,
      PCIN(15) => Product1_out1_n_138,
      PCIN(14) => Product1_out1_n_139,
      PCIN(13) => Product1_out1_n_140,
      PCIN(12) => Product1_out1_n_141,
      PCIN(11) => Product1_out1_n_142,
      PCIN(10) => Product1_out1_n_143,
      PCIN(9) => Product1_out1_n_144,
      PCIN(8) => Product1_out1_n_145,
      PCIN(7) => Product1_out1_n_146,
      PCIN(6) => Product1_out1_n_147,
      PCIN(5) => Product1_out1_n_148,
      PCIN(4) => Product1_out1_n_149,
      PCIN(3) => Product1_out1_n_150,
      PCIN(2) => Product1_out1_n_151,
      PCIN(1) => Product1_out1_n_152,
      PCIN(0) => Product1_out1_n_153,
      PCOUT(47 downto 0) => \NLW_Product1_out1__0_PCOUT_UNCONNECTED\(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => \NLW_Product1_out1__0_UNDERFLOW_UNCONNECTED\
    );
\Product1_out1__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(31),
      O => \Product1_out1__0_i_1_n_0\
    );
\Product1_out1__0_i_10\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(22),
      O => \Product1_out1__0_i_10_n_0\
    );
\Product1_out1__0_i_11\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(21),
      O => \Product1_out1__0_i_11_n_0\
    );
\Product1_out1__0_i_12\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(20),
      O => \Product1_out1__0_i_12_n_0\
    );
\Product1_out1__0_i_13\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(19),
      O => \Product1_out1__0_i_13_n_0\
    );
\Product1_out1__0_i_14\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(18),
      O => \Product1_out1__0_i_14_n_0\
    );
\Product1_out1__0_i_15\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(17),
      O => \Product1_out1__0_i_15_n_0\
    );
\Product1_out1__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(30),
      O => \Product1_out1__0_i_2_n_0\
    );
\Product1_out1__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(29),
      O => \Product1_out1__0_i_3_n_0\
    );
\Product1_out1__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(28),
      O => \Product1_out1__0_i_4_n_0\
    );
\Product1_out1__0_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(27),
      O => \Product1_out1__0_i_5_n_0\
    );
\Product1_out1__0_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(26),
      O => \Product1_out1__0_i_6_n_0\
    );
\Product1_out1__0_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(25),
      O => \Product1_out1__0_i_7_n_0\
    );
\Product1_out1__0_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(24),
      O => \Product1_out1__0_i_8_n_0\
    );
\Product1_out1__0_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(23),
      O => \Product1_out1__0_i_9_n_0\
    );
Product1_out1_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Saturation_out1(16),
      I1 => Delay1_ctrl_delay_out,
      O => Delay1_out1(16)
    );
Product1_out1_i_10: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Saturation_out1(7),
      I1 => Delay1_ctrl_delay_out,
      O => Delay1_out1(7)
    );
Product1_out1_i_11: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(6),
      O => Product1_out1_i_11_n_0
    );
Product1_out1_i_12: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(5),
      O => Product1_out1_i_12_n_0
    );
Product1_out1_i_13: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Saturation_out1(4),
      I1 => Delay1_ctrl_delay_out,
      O => Delay1_out1(4)
    );
Product1_out1_i_14: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Saturation_out1(3),
      I1 => Delay1_ctrl_delay_out,
      O => Delay1_out1(3)
    );
Product1_out1_i_15: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(2),
      O => Product1_out1_i_15_n_0
    );
Product1_out1_i_16: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Saturation_out1(1),
      I1 => Delay1_ctrl_delay_out,
      O => Delay1_out1(1)
    );
Product1_out1_i_17: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(0),
      O => Product1_out1_i_17_n_0
    );
Product1_out1_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Saturation_out1(15),
      I1 => Delay1_ctrl_delay_out,
      O => Delay1_out1(15)
    );
Product1_out1_i_20: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => \Sum1_out1_carry__0_n_6\,
      I1 => \Sum1_out1_carry__0_n_4\,
      I2 => \Sum1_out1_carry__1_n_5\,
      I3 => Sum1_out1_carry_n_6,
      I4 => Sum1_out1_carry_n_4,
      I5 => Sum1_out1_carry_n_5,
      O => \Out_tmp_reg[7]\
    );
Product1_out1_i_21: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFEFFE"
    )
        port map (
      I0 => \Sum1_out1_carry__0_n_7\,
      I1 => \Sum1_out1_carry__0_n_5\,
      I2 => D(0),
      I3 => \^q\(0),
      I4 => \Sum1_out1_carry__1_n_6\,
      O => \Out_tmp_reg[0]\
    );
Product1_out1_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(14),
      O => Product1_out1_i_3_n_0
    );
Product1_out1_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(13),
      O => Product1_out1_i_4_n_0
    );
Product1_out1_i_5: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Saturation_out1(12),
      I1 => Delay1_ctrl_delay_out,
      O => Delay1_out1(12)
    );
Product1_out1_i_6: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Saturation_out1(11),
      I1 => Delay1_ctrl_delay_out,
      O => Delay1_out1(11)
    );
Product1_out1_i_7: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(10),
      O => Product1_out1_i_7_n_0
    );
Product1_out1_i_8: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Delay1_ctrl_delay_out,
      I1 => Saturation_out1(9),
      O => Product1_out1_i_8_n_0
    );
Product1_out1_i_9: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => Saturation_out1(8),
      I1 => Delay1_ctrl_delay_out,
      O => Delay1_out1(8)
    );
Product_out1: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 0,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 0,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29 downto 17) => B"0000000000000",
      A(16 downto 0) => Saturation_out1(16 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_Product_out1_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => \^q\(11),
      B(16) => \^q\(11),
      B(15) => \^q\(11),
      B(14 downto 3) => \^q\(11 downto 0),
      B(2 downto 0) => B"000",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_Product_out1_BCOUT_UNCONNECTED(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_Product_out1_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_Product_out1_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '0',
      CEP => '0',
      CLK => '0',
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_Product_out1_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 0) => B"0000101",
      OVERFLOW => NLW_Product_out1_OVERFLOW_UNCONNECTED,
      P(47) => Product_out1_n_58,
      P(46) => Product_out1_n_59,
      P(45) => Product_out1_n_60,
      P(44) => Product_out1_n_61,
      P(43) => Product_out1_n_62,
      P(42) => Product_out1_n_63,
      P(41) => Product_out1_n_64,
      P(40) => Product_out1_n_65,
      P(39) => Product_out1_n_66,
      P(38) => Product_out1_n_67,
      P(37) => Product_out1_n_68,
      P(36) => Product_out1_n_69,
      P(35) => Product_out1_n_70,
      P(34) => Product_out1_n_71,
      P(33) => Product_out1_n_72,
      P(32) => Product_out1_n_73,
      P(31) => Product_out1_n_74,
      P(30) => Product_out1_n_75,
      P(29) => Product_out1_n_76,
      P(28) => Product_out1_n_77,
      P(27) => Product_out1_n_78,
      P(26) => Product_out1_n_79,
      P(25) => Product_out1_n_80,
      P(24) => Product_out1_n_81,
      P(23) => Product_out1_n_82,
      P(22) => Product_out1_n_83,
      P(21) => Product_out1_n_84,
      P(20) => Product_out1_n_85,
      P(19) => Product_out1_n_86,
      P(18) => Product_out1_n_87,
      P(17) => Product_out1_n_88,
      P(16) => Product_out1_n_89,
      P(15) => Product_out1_n_90,
      P(14) => Product_out1_n_91,
      P(13) => Product_out1_n_92,
      P(12) => Product_out1_n_93,
      P(11) => Product_out1_n_94,
      P(10) => Product_out1_n_95,
      P(9) => Product_out1_n_96,
      P(8) => Product_out1_n_97,
      P(7) => Product_out1_n_98,
      P(6) => Product_out1_n_99,
      P(5) => Product_out1_n_100,
      P(4) => Product_out1_n_101,
      P(3) => Product_out1_n_102,
      P(2) => Product_out1_n_103,
      P(1) => Product_out1_n_104,
      P(0) => Product_out1_n_105,
      PATTERNBDETECT => NLW_Product_out1_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_Product_out1_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47) => Product_out1_n_106,
      PCOUT(46) => Product_out1_n_107,
      PCOUT(45) => Product_out1_n_108,
      PCOUT(44) => Product_out1_n_109,
      PCOUT(43) => Product_out1_n_110,
      PCOUT(42) => Product_out1_n_111,
      PCOUT(41) => Product_out1_n_112,
      PCOUT(40) => Product_out1_n_113,
      PCOUT(39) => Product_out1_n_114,
      PCOUT(38) => Product_out1_n_115,
      PCOUT(37) => Product_out1_n_116,
      PCOUT(36) => Product_out1_n_117,
      PCOUT(35) => Product_out1_n_118,
      PCOUT(34) => Product_out1_n_119,
      PCOUT(33) => Product_out1_n_120,
      PCOUT(32) => Product_out1_n_121,
      PCOUT(31) => Product_out1_n_122,
      PCOUT(30) => Product_out1_n_123,
      PCOUT(29) => Product_out1_n_124,
      PCOUT(28) => Product_out1_n_125,
      PCOUT(27) => Product_out1_n_126,
      PCOUT(26) => Product_out1_n_127,
      PCOUT(25) => Product_out1_n_128,
      PCOUT(24) => Product_out1_n_129,
      PCOUT(23) => Product_out1_n_130,
      PCOUT(22) => Product_out1_n_131,
      PCOUT(21) => Product_out1_n_132,
      PCOUT(20) => Product_out1_n_133,
      PCOUT(19) => Product_out1_n_134,
      PCOUT(18) => Product_out1_n_135,
      PCOUT(17) => Product_out1_n_136,
      PCOUT(16) => Product_out1_n_137,
      PCOUT(15) => Product_out1_n_138,
      PCOUT(14) => Product_out1_n_139,
      PCOUT(13) => Product_out1_n_140,
      PCOUT(12) => Product_out1_n_141,
      PCOUT(11) => Product_out1_n_142,
      PCOUT(10) => Product_out1_n_143,
      PCOUT(9) => Product_out1_n_144,
      PCOUT(8) => Product_out1_n_145,
      PCOUT(7) => Product_out1_n_146,
      PCOUT(6) => Product_out1_n_147,
      PCOUT(5) => Product_out1_n_148,
      PCOUT(4) => Product_out1_n_149,
      PCOUT(3) => Product_out1_n_150,
      PCOUT(2) => Product_out1_n_151,
      PCOUT(1) => Product_out1_n_152,
      PCOUT(0) => Product_out1_n_153,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_Product_out1_UNDERFLOW_UNCONNECTED
    );
\Product_out1_1_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Product_out1_n_105,
      Q => \Product_out1_1_reg_n_0_[0]\
    );
\Product_out1_1_reg[0]__1\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => \Product_out1__1_n_105\,
      Q => \Product_out1_1_reg[0]__1_n_0\
    );
\Product_out1_1_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Product_out1_n_95,
      Q => \Product_out1_1_reg_n_0_[10]\
    );
\Product_out1_1_reg[10]__1\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => \Product_out1__1_n_95\,
      Q => \Product_out1_1_reg[10]__1_n_0\
    );
\Product_out1_1_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Product_out1_n_94,
      Q => \Product_out1_1_reg_n_0_[11]\
    );
\Product_out1_1_reg[11]__1\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => \Product_out1__1_n_94\,
      Q => \Product_out1_1_reg[11]__1_n_0\
    );
\Product_out1_1_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Product_out1_n_93,
      Q => \Product_out1_1_reg_n_0_[12]\
    );
\Product_out1_1_reg[12]__1\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => \Product_out1__1_n_93\,
      Q => \Product_out1_1_reg[12]__1_n_0\
    );
\Product_out1_1_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Product_out1_n_92,
      Q => \Product_out1_1_reg_n_0_[13]\
    );
\Product_out1_1_reg[13]__1\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => \Product_out1__1_n_92\,
      Q => \Product_out1_1_reg[13]__1_n_0\
    );
\Product_out1_1_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Product_out1_n_91,
      Q => \Product_out1_1_reg_n_0_[14]\
    );
\Product_out1_1_reg[14]__1\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => \Product_out1__1_n_91\,
      Q => \Product_out1_1_reg[14]__1_n_0\
    );
\Product_out1_1_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Product_out1_n_90,
      Q => \Product_out1_1_reg_n_0_[15]\
    );
\Product_out1_1_reg[15]__1\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => \Product_out1__1_n_90\,
      Q => \Product_out1_1_reg[15]__1_n_0\
    );
\Product_out1_1_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Product_out1_n_89,
      Q => \Product_out1_1_reg_n_0_[16]\
    );
\Product_out1_1_reg[16]__1\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => \Product_out1__1_n_89\,
      Q => \Product_out1_1_reg[16]__1_n_0\
    );
\Product_out1_1_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Product_out1_n_104,
      Q => \Product_out1_1_reg_n_0_[1]\
    );
\Product_out1_1_reg[1]__1\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => \Product_out1__1_n_104\,
      Q => \Product_out1_1_reg[1]__1_n_0\
    );
\Product_out1_1_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Product_out1_n_103,
      Q => \Product_out1_1_reg_n_0_[2]\
    );
\Product_out1_1_reg[2]__1\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => \Product_out1__1_n_103\,
      Q => \Product_out1_1_reg[2]__1_n_0\
    );
\Product_out1_1_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Product_out1_n_102,
      Q => \Product_out1_1_reg_n_0_[3]\
    );
\Product_out1_1_reg[3]__1\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => \Product_out1__1_n_102\,
      Q => \Product_out1_1_reg[3]__1_n_0\
    );
\Product_out1_1_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Product_out1_n_101,
      Q => \Product_out1_1_reg_n_0_[4]\
    );
\Product_out1_1_reg[4]__1\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => \Product_out1__1_n_101\,
      Q => \Product_out1_1_reg[4]__1_n_0\
    );
\Product_out1_1_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Product_out1_n_100,
      Q => \Product_out1_1_reg_n_0_[5]\
    );
\Product_out1_1_reg[5]__1\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => \Product_out1__1_n_100\,
      Q => \Product_out1_1_reg[5]__1_n_0\
    );
\Product_out1_1_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Product_out1_n_99,
      Q => \Product_out1_1_reg_n_0_[6]\
    );
\Product_out1_1_reg[6]__1\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => \Product_out1__1_n_99\,
      Q => \Product_out1_1_reg[6]__1_n_0\
    );
\Product_out1_1_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Product_out1_n_98,
      Q => \Product_out1_1_reg_n_0_[7]\
    );
\Product_out1_1_reg[7]__1\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => \Product_out1__1_n_98\,
      Q => \Product_out1_1_reg[7]__1_n_0\
    );
\Product_out1_1_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Product_out1_n_97,
      Q => \Product_out1_1_reg_n_0_[8]\
    );
\Product_out1_1_reg[8]__1\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => \Product_out1__1_n_97\,
      Q => \Product_out1_1_reg[8]__1_n_0\
    );
\Product_out1_1_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Product_out1_n_96,
      Q => \Product_out1_1_reg_n_0_[9]\
    );
\Product_out1_1_reg[9]__1\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => \Product_out1__1_n_96\,
      Q => \Product_out1_1_reg[9]__1_n_0\
    );
\Product_out1__0\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 0,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => \^q\(11),
      A(28) => \^q\(11),
      A(27) => \^q\(11),
      A(26) => \^q\(11),
      A(25) => \^q\(11),
      A(24) => \^q\(11),
      A(23) => \^q\(11),
      A(22) => \^q\(11),
      A(21) => \^q\(11),
      A(20) => \^q\(11),
      A(19) => \^q\(11),
      A(18) => \^q\(11),
      A(17) => \^q\(11),
      A(16) => \^q\(11),
      A(15) => \^q\(11),
      A(14 downto 3) => \^q\(11 downto 0),
      A(2 downto 0) => B"000",
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_Product_out1__0_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => Saturation_out1(31),
      B(16) => Saturation_out1(31),
      B(15) => Saturation_out1(31),
      B(14 downto 0) => Saturation_out1(31 downto 17),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_Product_out1__0_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_Product_out1__0_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_Product_out1__0_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '0',
      CEP => E(0),
      CLK => IPCORE_CLK,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_Product_out1__0_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"1010101",
      OVERFLOW => \NLW_Product_out1__0_OVERFLOW_UNCONNECTED\,
      P(47) => \Product_out1__0_n_58\,
      P(46) => \Product_out1__0_n_59\,
      P(45) => \Product_out1__0_n_60\,
      P(44) => \Product_out1__0_n_61\,
      P(43) => \Product_out1__0_n_62\,
      P(42) => \Product_out1__0_n_63\,
      P(41) => \Product_out1__0_n_64\,
      P(40) => \Product_out1__0_n_65\,
      P(39) => \Product_out1__0_n_66\,
      P(38) => \Product_out1__0_n_67\,
      P(37) => \Product_out1__0_n_68\,
      P(36) => \Product_out1__0_n_69\,
      P(35) => \Product_out1__0_n_70\,
      P(34) => \Product_out1__0_n_71\,
      P(33) => \Product_out1__0_n_72\,
      P(32) => \Product_out1__0_n_73\,
      P(31) => \Product_out1__0_n_74\,
      P(30) => \Product_out1__0_n_75\,
      P(29) => \Product_out1__0_n_76\,
      P(28) => \Product_out1__0_n_77\,
      P(27) => \Product_out1__0_n_78\,
      P(26) => \Product_out1__0_n_79\,
      P(25) => \Product_out1__0_n_80\,
      P(24) => \Product_out1__0_n_81\,
      P(23) => \Product_out1__0_n_82\,
      P(22) => \Product_out1__0_n_83\,
      P(21) => \Product_out1__0_n_84\,
      P(20) => \Product_out1__0_n_85\,
      P(19) => \Product_out1__0_n_86\,
      P(18) => \Product_out1__0_n_87\,
      P(17) => \Product_out1__0_n_88\,
      P(16) => \Product_out1__0_n_89\,
      P(15) => \Product_out1__0_n_90\,
      P(14) => \Product_out1__0_n_91\,
      P(13) => \Product_out1__0_n_92\,
      P(12) => \Product_out1__0_n_93\,
      P(11) => \Product_out1__0_n_94\,
      P(10) => \Product_out1__0_n_95\,
      P(9) => \Product_out1__0_n_96\,
      P(8) => \Product_out1__0_n_97\,
      P(7) => \Product_out1__0_n_98\,
      P(6) => \Product_out1__0_n_99\,
      P(5) => \Product_out1__0_n_100\,
      P(4) => \Product_out1__0_n_101\,
      P(3) => \Product_out1__0_n_102\,
      P(2) => \Product_out1__0_n_103\,
      P(1) => \Product_out1__0_n_104\,
      P(0) => \Product_out1__0_n_105\,
      PATTERNBDETECT => \NLW_Product_out1__0_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_Product_out1__0_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => Product_out1_n_106,
      PCIN(46) => Product_out1_n_107,
      PCIN(45) => Product_out1_n_108,
      PCIN(44) => Product_out1_n_109,
      PCIN(43) => Product_out1_n_110,
      PCIN(42) => Product_out1_n_111,
      PCIN(41) => Product_out1_n_112,
      PCIN(40) => Product_out1_n_113,
      PCIN(39) => Product_out1_n_114,
      PCIN(38) => Product_out1_n_115,
      PCIN(37) => Product_out1_n_116,
      PCIN(36) => Product_out1_n_117,
      PCIN(35) => Product_out1_n_118,
      PCIN(34) => Product_out1_n_119,
      PCIN(33) => Product_out1_n_120,
      PCIN(32) => Product_out1_n_121,
      PCIN(31) => Product_out1_n_122,
      PCIN(30) => Product_out1_n_123,
      PCIN(29) => Product_out1_n_124,
      PCIN(28) => Product_out1_n_125,
      PCIN(27) => Product_out1_n_126,
      PCIN(26) => Product_out1_n_127,
      PCIN(25) => Product_out1_n_128,
      PCIN(24) => Product_out1_n_129,
      PCIN(23) => Product_out1_n_130,
      PCIN(22) => Product_out1_n_131,
      PCIN(21) => Product_out1_n_132,
      PCIN(20) => Product_out1_n_133,
      PCIN(19) => Product_out1_n_134,
      PCIN(18) => Product_out1_n_135,
      PCIN(17) => Product_out1_n_136,
      PCIN(16) => Product_out1_n_137,
      PCIN(15) => Product_out1_n_138,
      PCIN(14) => Product_out1_n_139,
      PCIN(13) => Product_out1_n_140,
      PCIN(12) => Product_out1_n_141,
      PCIN(11) => Product_out1_n_142,
      PCIN(10) => Product_out1_n_143,
      PCIN(9) => Product_out1_n_144,
      PCIN(8) => Product_out1_n_145,
      PCIN(7) => Product_out1_n_146,
      PCIN(6) => Product_out1_n_147,
      PCIN(5) => Product_out1_n_148,
      PCIN(4) => Product_out1_n_149,
      PCIN(3) => Product_out1_n_150,
      PCIN(2) => Product_out1_n_151,
      PCIN(1) => Product_out1_n_152,
      PCIN(0) => Product_out1_n_153,
      PCOUT(47 downto 0) => \NLW_Product_out1__0_PCOUT_UNCONNECTED\(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => \NLW_Product_out1__0_UNDERFLOW_UNCONNECTED\
    );
\Product_out1__1\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 0,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 0,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29 downto 0) => B"000000000000000000000000000000",
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29) => \Product_out1__1_n_24\,
      ACOUT(28) => \Product_out1__1_n_25\,
      ACOUT(27) => \Product_out1__1_n_26\,
      ACOUT(26) => \Product_out1__1_n_27\,
      ACOUT(25) => \Product_out1__1_n_28\,
      ACOUT(24) => \Product_out1__1_n_29\,
      ACOUT(23) => \Product_out1__1_n_30\,
      ACOUT(22) => \Product_out1__1_n_31\,
      ACOUT(21) => \Product_out1__1_n_32\,
      ACOUT(20) => \Product_out1__1_n_33\,
      ACOUT(19) => \Product_out1__1_n_34\,
      ACOUT(18) => \Product_out1__1_n_35\,
      ACOUT(17) => \Product_out1__1_n_36\,
      ACOUT(16) => \Product_out1__1_n_37\,
      ACOUT(15) => \Product_out1__1_n_38\,
      ACOUT(14) => \Product_out1__1_n_39\,
      ACOUT(13) => \Product_out1__1_n_40\,
      ACOUT(12) => \Product_out1__1_n_41\,
      ACOUT(11) => \Product_out1__1_n_42\,
      ACOUT(10) => \Product_out1__1_n_43\,
      ACOUT(9) => \Product_out1__1_n_44\,
      ACOUT(8) => \Product_out1__1_n_45\,
      ACOUT(7) => \Product_out1__1_n_46\,
      ACOUT(6) => \Product_out1__1_n_47\,
      ACOUT(5) => \Product_out1__1_n_48\,
      ACOUT(4) => \Product_out1__1_n_49\,
      ACOUT(3) => \Product_out1__1_n_50\,
      ACOUT(2) => \Product_out1__1_n_51\,
      ACOUT(1) => \Product_out1__1_n_52\,
      ACOUT(0) => \Product_out1__1_n_53\,
      ALUMODE(3 downto 0) => B"0000",
      B(17) => '0',
      B(16 downto 0) => Saturation_out1(16 downto 0),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_Product_out1__1_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_Product_out1__1_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_Product_out1__1_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '0',
      CEP => '0',
      CLK => '0',
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_Product_out1__1_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0000101",
      OVERFLOW => \NLW_Product_out1__1_OVERFLOW_UNCONNECTED\,
      P(47) => \Product_out1__1_n_58\,
      P(46) => \Product_out1__1_n_59\,
      P(45) => \Product_out1__1_n_60\,
      P(44) => \Product_out1__1_n_61\,
      P(43) => \Product_out1__1_n_62\,
      P(42) => \Product_out1__1_n_63\,
      P(41) => \Product_out1__1_n_64\,
      P(40) => \Product_out1__1_n_65\,
      P(39) => \Product_out1__1_n_66\,
      P(38) => \Product_out1__1_n_67\,
      P(37) => \Product_out1__1_n_68\,
      P(36) => \Product_out1__1_n_69\,
      P(35) => \Product_out1__1_n_70\,
      P(34) => \Product_out1__1_n_71\,
      P(33) => \Product_out1__1_n_72\,
      P(32) => \Product_out1__1_n_73\,
      P(31) => \Product_out1__1_n_74\,
      P(30) => \Product_out1__1_n_75\,
      P(29) => \Product_out1__1_n_76\,
      P(28) => \Product_out1__1_n_77\,
      P(27) => \Product_out1__1_n_78\,
      P(26) => \Product_out1__1_n_79\,
      P(25) => \Product_out1__1_n_80\,
      P(24) => \Product_out1__1_n_81\,
      P(23) => \Product_out1__1_n_82\,
      P(22) => \Product_out1__1_n_83\,
      P(21) => \Product_out1__1_n_84\,
      P(20) => \Product_out1__1_n_85\,
      P(19) => \Product_out1__1_n_86\,
      P(18) => \Product_out1__1_n_87\,
      P(17) => \Product_out1__1_n_88\,
      P(16) => \Product_out1__1_n_89\,
      P(15) => \Product_out1__1_n_90\,
      P(14) => \Product_out1__1_n_91\,
      P(13) => \Product_out1__1_n_92\,
      P(12) => \Product_out1__1_n_93\,
      P(11) => \Product_out1__1_n_94\,
      P(10) => \Product_out1__1_n_95\,
      P(9) => \Product_out1__1_n_96\,
      P(8) => \Product_out1__1_n_97\,
      P(7) => \Product_out1__1_n_98\,
      P(6) => \Product_out1__1_n_99\,
      P(5) => \Product_out1__1_n_100\,
      P(4) => \Product_out1__1_n_101\,
      P(3) => \Product_out1__1_n_102\,
      P(2) => \Product_out1__1_n_103\,
      P(1) => \Product_out1__1_n_104\,
      P(0) => \Product_out1__1_n_105\,
      PATTERNBDETECT => \NLW_Product_out1__1_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_Product_out1__1_PATTERNDETECT_UNCONNECTED\,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47) => \Product_out1__1_n_106\,
      PCOUT(46) => \Product_out1__1_n_107\,
      PCOUT(45) => \Product_out1__1_n_108\,
      PCOUT(44) => \Product_out1__1_n_109\,
      PCOUT(43) => \Product_out1__1_n_110\,
      PCOUT(42) => \Product_out1__1_n_111\,
      PCOUT(41) => \Product_out1__1_n_112\,
      PCOUT(40) => \Product_out1__1_n_113\,
      PCOUT(39) => \Product_out1__1_n_114\,
      PCOUT(38) => \Product_out1__1_n_115\,
      PCOUT(37) => \Product_out1__1_n_116\,
      PCOUT(36) => \Product_out1__1_n_117\,
      PCOUT(35) => \Product_out1__1_n_118\,
      PCOUT(34) => \Product_out1__1_n_119\,
      PCOUT(33) => \Product_out1__1_n_120\,
      PCOUT(32) => \Product_out1__1_n_121\,
      PCOUT(31) => \Product_out1__1_n_122\,
      PCOUT(30) => \Product_out1__1_n_123\,
      PCOUT(29) => \Product_out1__1_n_124\,
      PCOUT(28) => \Product_out1__1_n_125\,
      PCOUT(27) => \Product_out1__1_n_126\,
      PCOUT(26) => \Product_out1__1_n_127\,
      PCOUT(25) => \Product_out1__1_n_128\,
      PCOUT(24) => \Product_out1__1_n_129\,
      PCOUT(23) => \Product_out1__1_n_130\,
      PCOUT(22) => \Product_out1__1_n_131\,
      PCOUT(21) => \Product_out1__1_n_132\,
      PCOUT(20) => \Product_out1__1_n_133\,
      PCOUT(19) => \Product_out1__1_n_134\,
      PCOUT(18) => \Product_out1__1_n_135\,
      PCOUT(17) => \Product_out1__1_n_136\,
      PCOUT(16) => \Product_out1__1_n_137\,
      PCOUT(15) => \Product_out1__1_n_138\,
      PCOUT(14) => \Product_out1__1_n_139\,
      PCOUT(13) => \Product_out1__1_n_140\,
      PCOUT(12) => \Product_out1__1_n_141\,
      PCOUT(11) => \Product_out1__1_n_142\,
      PCOUT(10) => \Product_out1__1_n_143\,
      PCOUT(9) => \Product_out1__1_n_144\,
      PCOUT(8) => \Product_out1__1_n_145\,
      PCOUT(7) => \Product_out1__1_n_146\,
      PCOUT(6) => \Product_out1__1_n_147\,
      PCOUT(5) => \Product_out1__1_n_148\,
      PCOUT(4) => \Product_out1__1_n_149\,
      PCOUT(3) => \Product_out1__1_n_150\,
      PCOUT(2) => \Product_out1__1_n_151\,
      PCOUT(1) => \Product_out1__1_n_152\,
      PCOUT(0) => \Product_out1__1_n_153\,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => \NLW_Product_out1__1_UNDERFLOW_UNCONNECTED\
    );
\Product_out1__2\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "CASCADE",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 0,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29 downto 0) => B"000000000000000000000000000000",
      ACIN(29) => \Product_out1__1_n_24\,
      ACIN(28) => \Product_out1__1_n_25\,
      ACIN(27) => \Product_out1__1_n_26\,
      ACIN(26) => \Product_out1__1_n_27\,
      ACIN(25) => \Product_out1__1_n_28\,
      ACIN(24) => \Product_out1__1_n_29\,
      ACIN(23) => \Product_out1__1_n_30\,
      ACIN(22) => \Product_out1__1_n_31\,
      ACIN(21) => \Product_out1__1_n_32\,
      ACIN(20) => \Product_out1__1_n_33\,
      ACIN(19) => \Product_out1__1_n_34\,
      ACIN(18) => \Product_out1__1_n_35\,
      ACIN(17) => \Product_out1__1_n_36\,
      ACIN(16) => \Product_out1__1_n_37\,
      ACIN(15) => \Product_out1__1_n_38\,
      ACIN(14) => \Product_out1__1_n_39\,
      ACIN(13) => \Product_out1__1_n_40\,
      ACIN(12) => \Product_out1__1_n_41\,
      ACIN(11) => \Product_out1__1_n_42\,
      ACIN(10) => \Product_out1__1_n_43\,
      ACIN(9) => \Product_out1__1_n_44\,
      ACIN(8) => \Product_out1__1_n_45\,
      ACIN(7) => \Product_out1__1_n_46\,
      ACIN(6) => \Product_out1__1_n_47\,
      ACIN(5) => \Product_out1__1_n_48\,
      ACIN(4) => \Product_out1__1_n_49\,
      ACIN(3) => \Product_out1__1_n_50\,
      ACIN(2) => \Product_out1__1_n_51\,
      ACIN(1) => \Product_out1__1_n_52\,
      ACIN(0) => \Product_out1__1_n_53\,
      ACOUT(29 downto 0) => \NLW_Product_out1__2_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => Saturation_out1(31),
      B(16) => Saturation_out1(31),
      B(15) => Saturation_out1(31),
      B(14 downto 0) => Saturation_out1(31 downto 17),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_Product_out1__2_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_Product_out1__2_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_Product_out1__2_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '0',
      CEP => E(0),
      CLK => IPCORE_CLK,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_Product_out1__2_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"1010101",
      OVERFLOW => \NLW_Product_out1__2_OVERFLOW_UNCONNECTED\,
      P(47) => \Product_out1__2_n_58\,
      P(46) => \Product_out1__2_n_59\,
      P(45) => \Product_out1__2_n_60\,
      P(44) => \Product_out1__2_n_61\,
      P(43) => \Product_out1__2_n_62\,
      P(42) => \Product_out1__2_n_63\,
      P(41) => \Product_out1__2_n_64\,
      P(40) => \Product_out1__2_n_65\,
      P(39) => \Product_out1__2_n_66\,
      P(38) => \Product_out1__2_n_67\,
      P(37) => \Product_out1__2_n_68\,
      P(36) => \Product_out1__2_n_69\,
      P(35) => \Product_out1__2_n_70\,
      P(34) => \Product_out1__2_n_71\,
      P(33) => \Product_out1__2_n_72\,
      P(32) => \Product_out1__2_n_73\,
      P(31) => \Product_out1__2_n_74\,
      P(30) => \Product_out1__2_n_75\,
      P(29) => \Product_out1__2_n_76\,
      P(28) => \Product_out1__2_n_77\,
      P(27) => \Product_out1__2_n_78\,
      P(26) => \Product_out1__2_n_79\,
      P(25) => \Product_out1__2_n_80\,
      P(24) => \Product_out1__2_n_81\,
      P(23) => \Product_out1__2_n_82\,
      P(22) => \Product_out1__2_n_83\,
      P(21) => \Product_out1__2_n_84\,
      P(20) => \Product_out1__2_n_85\,
      P(19) => \Product_out1__2_n_86\,
      P(18) => \Product_out1__2_n_87\,
      P(17) => \Product_out1__2_n_88\,
      P(16) => \Product_out1__2_n_89\,
      P(15) => \Product_out1__2_n_90\,
      P(14) => \Product_out1__2_n_91\,
      P(13) => \Product_out1__2_n_92\,
      P(12) => \Product_out1__2_n_93\,
      P(11) => \Product_out1__2_n_94\,
      P(10) => \Product_out1__2_n_95\,
      P(9) => \Product_out1__2_n_96\,
      P(8) => \Product_out1__2_n_97\,
      P(7) => \Product_out1__2_n_98\,
      P(6) => \Product_out1__2_n_99\,
      P(5) => \Product_out1__2_n_100\,
      P(4) => \Product_out1__2_n_101\,
      P(3) => \Product_out1__2_n_102\,
      P(2) => \Product_out1__2_n_103\,
      P(1) => \Product_out1__2_n_104\,
      P(0) => \Product_out1__2_n_105\,
      PATTERNBDETECT => \NLW_Product_out1__2_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_Product_out1__2_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \Product_out1__1_n_106\,
      PCIN(46) => \Product_out1__1_n_107\,
      PCIN(45) => \Product_out1__1_n_108\,
      PCIN(44) => \Product_out1__1_n_109\,
      PCIN(43) => \Product_out1__1_n_110\,
      PCIN(42) => \Product_out1__1_n_111\,
      PCIN(41) => \Product_out1__1_n_112\,
      PCIN(40) => \Product_out1__1_n_113\,
      PCIN(39) => \Product_out1__1_n_114\,
      PCIN(38) => \Product_out1__1_n_115\,
      PCIN(37) => \Product_out1__1_n_116\,
      PCIN(36) => \Product_out1__1_n_117\,
      PCIN(35) => \Product_out1__1_n_118\,
      PCIN(34) => \Product_out1__1_n_119\,
      PCIN(33) => \Product_out1__1_n_120\,
      PCIN(32) => \Product_out1__1_n_121\,
      PCIN(31) => \Product_out1__1_n_122\,
      PCIN(30) => \Product_out1__1_n_123\,
      PCIN(29) => \Product_out1__1_n_124\,
      PCIN(28) => \Product_out1__1_n_125\,
      PCIN(27) => \Product_out1__1_n_126\,
      PCIN(26) => \Product_out1__1_n_127\,
      PCIN(25) => \Product_out1__1_n_128\,
      PCIN(24) => \Product_out1__1_n_129\,
      PCIN(23) => \Product_out1__1_n_130\,
      PCIN(22) => \Product_out1__1_n_131\,
      PCIN(21) => \Product_out1__1_n_132\,
      PCIN(20) => \Product_out1__1_n_133\,
      PCIN(19) => \Product_out1__1_n_134\,
      PCIN(18) => \Product_out1__1_n_135\,
      PCIN(17) => \Product_out1__1_n_136\,
      PCIN(16) => \Product_out1__1_n_137\,
      PCIN(15) => \Product_out1__1_n_138\,
      PCIN(14) => \Product_out1__1_n_139\,
      PCIN(13) => \Product_out1__1_n_140\,
      PCIN(12) => \Product_out1__1_n_141\,
      PCIN(11) => \Product_out1__1_n_142\,
      PCIN(10) => \Product_out1__1_n_143\,
      PCIN(9) => \Product_out1__1_n_144\,
      PCIN(8) => \Product_out1__1_n_145\,
      PCIN(7) => \Product_out1__1_n_146\,
      PCIN(6) => \Product_out1__1_n_147\,
      PCIN(5) => \Product_out1__1_n_148\,
      PCIN(4) => \Product_out1__1_n_149\,
      PCIN(3) => \Product_out1__1_n_150\,
      PCIN(2) => \Product_out1__1_n_151\,
      PCIN(1) => \Product_out1__1_n_152\,
      PCIN(0) => \Product_out1__1_n_153\,
      PCOUT(47 downto 0) => \NLW_Product_out1__2_PCOUT_UNCONNECTED\(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => \NLW_Product_out1__2_UNDERFLOW_UNCONNECTED\
    );
Product_out1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => Product_out1_carry_n_0,
      CO(2) => Product_out1_carry_n_1,
      CO(1) => Product_out1_carry_n_2,
      CO(0) => Product_out1_carry_n_3,
      CYINIT => '0',
      DI(3) => Product_out1_carry_i_1_n_0,
      DI(2) => Product_out1_carry_i_2_n_0,
      DI(1) => Product_out1_carry_i_3_n_0,
      DI(0) => '0',
      O(3) => Product_out1_carry_n_4,
      O(2) => p_0_in2_in,
      O(1) => p_1_in3_in,
      O(0) => p_2_in4_in,
      S(3) => Product_out1_carry_i_4_n_0,
      S(2) => Product_out1_carry_i_5_n_0,
      S(1) => Product_out1_carry_i_6_n_0,
      S(0) => \Product_out1_1_reg[16]__1_n_0\
    );
\Product_out1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => Product_out1_carry_n_0,
      CO(3) => \Product_out1_carry__0_n_0\,
      CO(2) => \Product_out1_carry__0_n_1\,
      CO(1) => \Product_out1_carry__0_n_2\,
      CO(0) => \Product_out1_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \Product_out1_carry__0_i_1_n_0\,
      DI(2) => \Product_out1_carry__0_i_2_n_0\,
      DI(1) => \Product_out1_carry__0_i_3_n_0\,
      DI(0) => \Product_out1_carry__0_i_4_n_0\,
      O(3 downto 0) => Product_out1_1_reg(23 downto 20),
      S(3) => \Product_out1_carry__0_i_5_n_0\,
      S(2) => \Product_out1_carry__0_i_6_n_0\,
      S(1) => \Product_out1_carry__0_i_7_n_0\,
      S(0) => \Product_out1_carry__0_i_8_n_0\
    );
\Product_out1_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_99\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__0_i_1_n_0\
    );
\Product_out1_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_100\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__0_i_2_n_0\
    );
\Product_out1_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_101\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__0_i_3_n_0\
    );
\Product_out1_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_102\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__0_i_4_n_0\
    );
\Product_out1_carry__0_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => Product_out1_carry_0,
      I1 => \Product_out1__2_n_99\,
      I2 => \Product_out1_1_reg_n_0_[6]\,
      O => \Product_out1_carry__0_i_5_n_0\
    );
\Product_out1_carry__0_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => Product_out1_carry_0,
      I1 => \Product_out1__2_n_100\,
      I2 => \Product_out1_1_reg_n_0_[5]\,
      O => \Product_out1_carry__0_i_6_n_0\
    );
\Product_out1_carry__0_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => Product_out1_carry_0,
      I1 => \Product_out1__2_n_101\,
      I2 => \Product_out1_1_reg_n_0_[4]\,
      O => \Product_out1_carry__0_i_7_n_0\
    );
\Product_out1_carry__0_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => Product_out1_carry_0,
      I1 => \Product_out1__2_n_102\,
      I2 => \Product_out1_1_reg_n_0_[3]\,
      O => \Product_out1_carry__0_i_8_n_0\
    );
\Product_out1_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \Product_out1_carry__0_n_0\,
      CO(3) => \Product_out1_carry__1_n_0\,
      CO(2) => \Product_out1_carry__1_n_1\,
      CO(1) => \Product_out1_carry__1_n_2\,
      CO(0) => \Product_out1_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \Product_out1_carry__1_i_1_n_0\,
      DI(2) => \Product_out1_carry__1_i_2_n_0\,
      DI(1) => \Product_out1_carry__1_i_3_n_0\,
      DI(0) => \Product_out1_carry__1_i_4_n_0\,
      O(3 downto 0) => Product_out1_1_reg(27 downto 24),
      S(3) => \Product_out1_carry__1_i_5_n_0\,
      S(2) => \Product_out1_carry__1_i_6_n_0\,
      S(1) => \Product_out1_carry__1_i_7_n_0\,
      S(0) => \Product_out1_carry__1_i_8_n_0\
    );
\Product_out1_carry__10\: unisim.vcomponents.CARRY4
     port map (
      CI => \Product_out1_carry__9_n_0\,
      CO(3) => \NLW_Product_out1_carry__10_CO_UNCONNECTED\(3),
      CO(2) => \Product_out1_carry__10_n_1\,
      CO(1) => \Product_out1_carry__10_n_2\,
      CO(0) => \Product_out1_carry__10_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \Product_out1_carry__10_i_1_n_0\,
      DI(1) => \Product_out1_carry__10_i_2_n_0\,
      DI(0) => \Product_out1_carry__10_i_3_n_0\,
      O(3) => p_19_in0_in,
      O(2 downto 0) => Product_out1_1_reg(62 downto 60),
      S(3) => \Product_out1_carry__10_i_4_n_0\,
      S(2) => \Product_out1_carry__10_i_5_n_0\,
      S(1) => \Product_out1_carry__10_i_6_n_0\,
      S(0) => \Product_out1_carry__10_i_7_n_0\
    );
\Product_out1_carry__10_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_60\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__10_i_1_n_0\
    );
\Product_out1_carry__10_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_61\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__10_i_2_n_0\
    );
\Product_out1_carry__10_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_62\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__10_i_3_n_0\
    );
\Product_out1_carry__10_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_59\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_76\,
      O => \Product_out1_carry__10_i_4_n_0\
    );
\Product_out1_carry__10_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_60\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_77\,
      O => \Product_out1_carry__10_i_5_n_0\
    );
\Product_out1_carry__10_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_61\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_78\,
      O => \Product_out1_carry__10_i_6_n_0\
    );
\Product_out1_carry__10_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_62\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_79\,
      O => \Product_out1_carry__10_i_7_n_0\
    );
\Product_out1_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_95\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__1_i_1_n_0\
    );
\Product_out1_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_96\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__1_i_2_n_0\
    );
\Product_out1_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_97\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__1_i_3_n_0\
    );
\Product_out1_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_98\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__1_i_4_n_0\
    );
\Product_out1_carry__1_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => Product_out1_carry_0,
      I1 => \Product_out1__2_n_95\,
      I2 => \Product_out1_1_reg_n_0_[10]\,
      O => \Product_out1_carry__1_i_5_n_0\
    );
\Product_out1_carry__1_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => Product_out1_carry_0,
      I1 => \Product_out1__2_n_96\,
      I2 => \Product_out1_1_reg_n_0_[9]\,
      O => \Product_out1_carry__1_i_6_n_0\
    );
\Product_out1_carry__1_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => Product_out1_carry_0,
      I1 => \Product_out1__2_n_97\,
      I2 => \Product_out1_1_reg_n_0_[8]\,
      O => \Product_out1_carry__1_i_7_n_0\
    );
\Product_out1_carry__1_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => Product_out1_carry_0,
      I1 => \Product_out1__2_n_98\,
      I2 => \Product_out1_1_reg_n_0_[7]\,
      O => \Product_out1_carry__1_i_8_n_0\
    );
\Product_out1_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \Product_out1_carry__1_n_0\,
      CO(3) => \Product_out1_carry__2_n_0\,
      CO(2) => \Product_out1_carry__2_n_1\,
      CO(1) => \Product_out1_carry__2_n_2\,
      CO(0) => \Product_out1_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \Product_out1_carry__2_i_1_n_0\,
      DI(2) => \Product_out1_carry__2_i_2_n_0\,
      DI(1) => \Product_out1_carry__2_i_3_n_0\,
      DI(0) => \Product_out1_carry__2_i_4_n_0\,
      O(3 downto 0) => Product_out1_1_reg(31 downto 28),
      S(3) => \Product_out1_carry__2_i_5_n_0\,
      S(2) => \Product_out1_carry__2_i_6_n_0\,
      S(1) => \Product_out1_carry__2_i_7_n_0\,
      S(0) => \Product_out1_carry__2_i_8_n_0\
    );
\Product_out1_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_91\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__2_i_1_n_0\
    );
\Product_out1_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_92\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__2_i_2_n_0\
    );
\Product_out1_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_93\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__2_i_3_n_0\
    );
\Product_out1_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_94\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__2_i_4_n_0\
    );
\Product_out1_carry__2_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => Product_out1_carry_0,
      I1 => \Product_out1__2_n_91\,
      I2 => \Product_out1_1_reg_n_0_[14]\,
      O => \Product_out1_carry__2_i_5_n_0\
    );
\Product_out1_carry__2_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => Product_out1_carry_0,
      I1 => \Product_out1__2_n_92\,
      I2 => \Product_out1_1_reg_n_0_[13]\,
      O => \Product_out1_carry__2_i_6_n_0\
    );
\Product_out1_carry__2_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => Product_out1_carry_0,
      I1 => \Product_out1__2_n_93\,
      I2 => \Product_out1_1_reg_n_0_[12]\,
      O => \Product_out1_carry__2_i_7_n_0\
    );
\Product_out1_carry__2_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => Product_out1_carry_0,
      I1 => \Product_out1__2_n_94\,
      I2 => \Product_out1_1_reg_n_0_[11]\,
      O => \Product_out1_carry__2_i_8_n_0\
    );
\Product_out1_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \Product_out1_carry__2_n_0\,
      CO(3) => \Product_out1_carry__3_n_0\,
      CO(2) => \Product_out1_carry__3_n_1\,
      CO(1) => \Product_out1_carry__3_n_2\,
      CO(0) => \Product_out1_carry__3_n_3\,
      CYINIT => '0',
      DI(3) => \Product_out1_carry__3_i_1_n_0\,
      DI(2) => \Product_out1_carry__3_i_2_n_0\,
      DI(1) => \Product_out1_carry__3_i_3_n_0\,
      DI(0) => \Product_out1_carry__3_i_4_n_0\,
      O(3 downto 0) => Product_out1_1_reg(35 downto 32),
      S(3) => \Product_out1_carry__3_i_5_n_0\,
      S(2) => \Product_out1_carry__3_i_6_n_0\,
      S(1) => \Product_out1_carry__3_i_7_n_0\,
      S(0) => \Product_out1_carry__3_i_8_n_0\
    );
\Product_out1_carry__3_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_87\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__3_i_1_n_0\
    );
\Product_out1_carry__3_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_88\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__3_i_2_n_0\
    );
\Product_out1_carry__3_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_89\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__3_i_3_n_0\
    );
\Product_out1_carry__3_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_90\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__3_i_4_n_0\
    );
\Product_out1_carry__3_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_87\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_104\,
      O => \Product_out1_carry__3_i_5_n_0\
    );
\Product_out1_carry__3_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_88\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_105\,
      O => \Product_out1_carry__3_i_6_n_0\
    );
\Product_out1_carry__3_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => Product_out1_carry_0,
      I1 => \Product_out1__2_n_89\,
      I2 => \Product_out1_1_reg_n_0_[16]\,
      O => \Product_out1_carry__3_i_7_n_0\
    );
\Product_out1_carry__3_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => Product_out1_carry_0,
      I1 => \Product_out1__2_n_90\,
      I2 => \Product_out1_1_reg_n_0_[15]\,
      O => \Product_out1_carry__3_i_8_n_0\
    );
\Product_out1_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \Product_out1_carry__3_n_0\,
      CO(3) => \Product_out1_carry__4_n_0\,
      CO(2) => \Product_out1_carry__4_n_1\,
      CO(1) => \Product_out1_carry__4_n_2\,
      CO(0) => \Product_out1_carry__4_n_3\,
      CYINIT => '0',
      DI(3) => \Product_out1_carry__4_i_1_n_0\,
      DI(2) => \Product_out1_carry__4_i_2_n_0\,
      DI(1) => \Product_out1_carry__4_i_3_n_0\,
      DI(0) => \Product_out1_carry__4_i_4_n_0\,
      O(3 downto 0) => Product_out1_1_reg(39 downto 36),
      S(3) => \Product_out1_carry__4_i_5_n_0\,
      S(2) => \Product_out1_carry__4_i_6_n_0\,
      S(1) => \Product_out1_carry__4_i_7_n_0\,
      S(0) => \Product_out1_carry__4_i_8_n_0\
    );
\Product_out1_carry__4_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_83\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__4_i_1_n_0\
    );
\Product_out1_carry__4_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_84\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__4_i_2_n_0\
    );
\Product_out1_carry__4_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_85\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__4_i_3_n_0\
    );
\Product_out1_carry__4_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_86\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__4_i_4_n_0\
    );
\Product_out1_carry__4_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_83\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_100\,
      O => \Product_out1_carry__4_i_5_n_0\
    );
\Product_out1_carry__4_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_84\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_101\,
      O => \Product_out1_carry__4_i_6_n_0\
    );
\Product_out1_carry__4_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_85\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_102\,
      O => \Product_out1_carry__4_i_7_n_0\
    );
\Product_out1_carry__4_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_86\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_103\,
      O => \Product_out1_carry__4_i_8_n_0\
    );
\Product_out1_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \Product_out1_carry__4_n_0\,
      CO(3) => \Product_out1_carry__5_n_0\,
      CO(2) => \Product_out1_carry__5_n_1\,
      CO(1) => \Product_out1_carry__5_n_2\,
      CO(0) => \Product_out1_carry__5_n_3\,
      CYINIT => '0',
      DI(3) => \Product_out1_carry__5_i_1_n_0\,
      DI(2) => \Product_out1_carry__5_i_2_n_0\,
      DI(1) => \Product_out1_carry__5_i_3_n_0\,
      DI(0) => \Product_out1_carry__5_i_4_n_0\,
      O(3 downto 0) => Product_out1_1_reg(43 downto 40),
      S(3) => \Product_out1_carry__5_i_5_n_0\,
      S(2) => \Product_out1_carry__5_i_6_n_0\,
      S(1) => \Product_out1_carry__5_i_7_n_0\,
      S(0) => \Product_out1_carry__5_i_8_n_0\
    );
\Product_out1_carry__5_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_79\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__5_i_1_n_0\
    );
\Product_out1_carry__5_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_80\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__5_i_2_n_0\
    );
\Product_out1_carry__5_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_81\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__5_i_3_n_0\
    );
\Product_out1_carry__5_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_82\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__5_i_4_n_0\
    );
\Product_out1_carry__5_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_79\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_96\,
      O => \Product_out1_carry__5_i_5_n_0\
    );
\Product_out1_carry__5_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_80\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_97\,
      O => \Product_out1_carry__5_i_6_n_0\
    );
\Product_out1_carry__5_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_81\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_98\,
      O => \Product_out1_carry__5_i_7_n_0\
    );
\Product_out1_carry__5_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_82\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_99\,
      O => \Product_out1_carry__5_i_8_n_0\
    );
\Product_out1_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \Product_out1_carry__5_n_0\,
      CO(3) => \Product_out1_carry__6_n_0\,
      CO(2) => \Product_out1_carry__6_n_1\,
      CO(1) => \Product_out1_carry__6_n_2\,
      CO(0) => \Product_out1_carry__6_n_3\,
      CYINIT => '0',
      DI(3) => \Product_out1_carry__6_i_1_n_0\,
      DI(2) => \Product_out1_carry__6_i_2_n_0\,
      DI(1) => \Product_out1_carry__6_i_3_n_0\,
      DI(0) => \Product_out1_carry__6_i_4_n_0\,
      O(3 downto 0) => Product_out1_1_reg(47 downto 44),
      S(3) => \Product_out1_carry__6_i_5_n_0\,
      S(2) => \Product_out1_carry__6_i_6_n_0\,
      S(1) => \Product_out1_carry__6_i_7_n_0\,
      S(0) => \Product_out1_carry__6_i_8_n_0\
    );
\Product_out1_carry__6_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_75\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__6_i_1_n_0\
    );
\Product_out1_carry__6_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_76\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__6_i_2_n_0\
    );
\Product_out1_carry__6_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_77\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__6_i_3_n_0\
    );
\Product_out1_carry__6_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_78\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__6_i_4_n_0\
    );
\Product_out1_carry__6_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_75\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_92\,
      O => \Product_out1_carry__6_i_5_n_0\
    );
\Product_out1_carry__6_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_76\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_93\,
      O => \Product_out1_carry__6_i_6_n_0\
    );
\Product_out1_carry__6_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_77\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_94\,
      O => \Product_out1_carry__6_i_7_n_0\
    );
\Product_out1_carry__6_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_78\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_95\,
      O => \Product_out1_carry__6_i_8_n_0\
    );
\Product_out1_carry__7\: unisim.vcomponents.CARRY4
     port map (
      CI => \Product_out1_carry__6_n_0\,
      CO(3) => \Product_out1_carry__7_n_0\,
      CO(2) => \Product_out1_carry__7_n_1\,
      CO(1) => \Product_out1_carry__7_n_2\,
      CO(0) => \Product_out1_carry__7_n_3\,
      CYINIT => '0',
      DI(3) => \Product_out1_carry__7_i_1_n_0\,
      DI(2) => \Product_out1_carry__7_i_2_n_0\,
      DI(1) => \Product_out1_carry__7_i_3_n_0\,
      DI(0) => \Product_out1_carry__7_i_4_n_0\,
      O(3 downto 0) => Product_out1_1_reg(51 downto 48),
      S(3) => \Product_out1_carry__7_i_5_n_0\,
      S(2) => \Product_out1_carry__7_i_6_n_0\,
      S(1) => \Product_out1_carry__7_i_7_n_0\,
      S(0) => \Product_out1_carry__7_i_8_n_0\
    );
\Product_out1_carry__7_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_71\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__7_i_1_n_0\
    );
\Product_out1_carry__7_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_72\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__7_i_2_n_0\
    );
\Product_out1_carry__7_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_73\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__7_i_3_n_0\
    );
\Product_out1_carry__7_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_74\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__7_i_4_n_0\
    );
\Product_out1_carry__7_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_71\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_88\,
      O => \Product_out1_carry__7_i_5_n_0\
    );
\Product_out1_carry__7_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_72\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_89\,
      O => \Product_out1_carry__7_i_6_n_0\
    );
\Product_out1_carry__7_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_73\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_90\,
      O => \Product_out1_carry__7_i_7_n_0\
    );
\Product_out1_carry__7_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_74\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_91\,
      O => \Product_out1_carry__7_i_8_n_0\
    );
\Product_out1_carry__8\: unisim.vcomponents.CARRY4
     port map (
      CI => \Product_out1_carry__7_n_0\,
      CO(3) => \Product_out1_carry__8_n_0\,
      CO(2) => \Product_out1_carry__8_n_1\,
      CO(1) => \Product_out1_carry__8_n_2\,
      CO(0) => \Product_out1_carry__8_n_3\,
      CYINIT => '0',
      DI(3) => \Product_out1_carry__8_i_1_n_0\,
      DI(2) => \Product_out1_carry__8_i_2_n_0\,
      DI(1) => \Product_out1_carry__8_i_3_n_0\,
      DI(0) => \Product_out1_carry__8_i_4_n_0\,
      O(3 downto 0) => Product_out1_1_reg(55 downto 52),
      S(3) => \Product_out1_carry__8_i_5_n_0\,
      S(2) => \Product_out1_carry__8_i_6_n_0\,
      S(1) => \Product_out1_carry__8_i_7_n_0\,
      S(0) => \Product_out1_carry__8_i_8_n_0\
    );
\Product_out1_carry__8_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_67\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__8_i_1_n_0\
    );
\Product_out1_carry__8_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_68\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__8_i_2_n_0\
    );
\Product_out1_carry__8_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_69\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__8_i_3_n_0\
    );
\Product_out1_carry__8_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_70\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__8_i_4_n_0\
    );
\Product_out1_carry__8_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_67\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_84\,
      O => \Product_out1_carry__8_i_5_n_0\
    );
\Product_out1_carry__8_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_68\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_85\,
      O => \Product_out1_carry__8_i_6_n_0\
    );
\Product_out1_carry__8_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_69\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_86\,
      O => \Product_out1_carry__8_i_7_n_0\
    );
\Product_out1_carry__8_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_70\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_87\,
      O => \Product_out1_carry__8_i_8_n_0\
    );
\Product_out1_carry__9\: unisim.vcomponents.CARRY4
     port map (
      CI => \Product_out1_carry__8_n_0\,
      CO(3) => \Product_out1_carry__9_n_0\,
      CO(2) => \Product_out1_carry__9_n_1\,
      CO(1) => \Product_out1_carry__9_n_2\,
      CO(0) => \Product_out1_carry__9_n_3\,
      CYINIT => '0',
      DI(3) => \Product_out1_carry__9_i_1_n_0\,
      DI(2) => \Product_out1_carry__9_i_2_n_0\,
      DI(1) => \Product_out1_carry__9_i_3_n_0\,
      DI(0) => \Product_out1_carry__9_i_4_n_0\,
      O(3 downto 0) => Product_out1_1_reg(59 downto 56),
      S(3) => \Product_out1_carry__9_i_5_n_0\,
      S(2) => \Product_out1_carry__9_i_6_n_0\,
      S(1) => \Product_out1_carry__9_i_7_n_0\,
      S(0) => \Product_out1_carry__9_i_8_n_0\
    );
\Product_out1_carry__9_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_63\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__9_i_1_n_0\
    );
\Product_out1_carry__9_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_64\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__9_i_2_n_0\
    );
\Product_out1_carry__9_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_65\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__9_i_3_n_0\
    );
\Product_out1_carry__9_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_66\,
      I1 => Product_out1_carry_0,
      O => \Product_out1_carry__9_i_4_n_0\
    );
\Product_out1_carry__9_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_63\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_80\,
      O => \Product_out1_carry__9_i_5_n_0\
    );
\Product_out1_carry__9_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_64\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_81\,
      O => \Product_out1_carry__9_i_6_n_0\
    );
\Product_out1_carry__9_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_65\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_82\,
      O => \Product_out1_carry__9_i_7_n_0\
    );
\Product_out1_carry__9_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \Product_out1__2_n_66\,
      I1 => Product_out1_carry_0,
      I2 => \Product_out1__0_n_83\,
      O => \Product_out1_carry__9_i_8_n_0\
    );
Product_out1_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_103\,
      I1 => Product_out1_carry_0,
      O => Product_out1_carry_i_1_n_0
    );
Product_out1_carry_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_104\,
      I1 => Product_out1_carry_0,
      O => Product_out1_carry_i_2_n_0
    );
Product_out1_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \Product_out1__2_n_105\,
      I1 => Product_out1_carry_0,
      O => Product_out1_carry_i_3_n_0
    );
Product_out1_carry_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => Product_out1_carry_0,
      I1 => \Product_out1__2_n_103\,
      I2 => \Product_out1_1_reg_n_0_[2]\,
      O => Product_out1_carry_i_4_n_0
    );
Product_out1_carry_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => Product_out1_carry_0,
      I1 => \Product_out1__2_n_104\,
      I2 => \Product_out1_1_reg_n_0_[1]\,
      O => Product_out1_carry_i_5_n_0
    );
Product_out1_carry_i_6: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => Product_out1_carry_0,
      I1 => \Product_out1__2_n_105\,
      I2 => \Product_out1_1_reg_n_0_[0]\,
      O => Product_out1_carry_i_6_n_0
    );
\Saturation_out1[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(0),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(0)
    );
\Saturation_out1[10]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(10),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(10)
    );
\Saturation_out1[11]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000FFBA"
    )
        port map (
      I0 => \Product1_out1_11__0\,
      I1 => Product1_out1_118_out,
      I2 => Product1_out1_10(11),
      I3 => Saturation_out1_11,
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(11)
    );
\Saturation_out1[12]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(12),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(12)
    );
\Saturation_out1[13]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000FFBA"
    )
        port map (
      I0 => \Product1_out1_11__0\,
      I1 => Product1_out1_118_out,
      I2 => Product1_out1_10(13),
      I3 => Saturation_out1_11,
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(13)
    );
\Saturation_out1[14]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(14),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(14)
    );
\Saturation_out1[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(15),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(15)
    );
\Saturation_out1[16]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(16),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(16)
    );
\Saturation_out1[17]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(17),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(17)
    );
\Saturation_out1[18]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(18),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(18)
    );
\Saturation_out1[19]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BABBBABA"
    )
        port map (
      I0 => Saturation_out1_110_in,
      I1 => Saturation_out1_11,
      I2 => \Product1_out1_11__0\,
      I3 => Product1_out1_118_out,
      I4 => Product1_out1_10(19),
      O => Saturation_out1_1(19)
    );
\Saturation_out1[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000FFBA"
    )
        port map (
      I0 => \Product1_out1_11__0\,
      I1 => Product1_out1_118_out,
      I2 => Product1_out1_10(1),
      I3 => Saturation_out1_11,
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(1)
    );
\Saturation_out1[20]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(20),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(20)
    );
\Saturation_out1[21]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(21),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(21)
    );
\Saturation_out1[22]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(22),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(22)
    );
\Saturation_out1[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(23),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(23)
    );
\Saturation_out1[24]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(24),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(24)
    );
\Saturation_out1[25]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(25),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(25)
    );
\Saturation_out1[26]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(26),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(26)
    );
\Saturation_out1[27]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(27),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(27)
    );
\Saturation_out1[28]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(28),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(28)
    );
\Saturation_out1[29]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(29),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(29)
    );
\Saturation_out1[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000FFBA"
    )
        port map (
      I0 => \Product1_out1_11__0\,
      I1 => Product1_out1_118_out,
      I2 => Product1_out1_10(2),
      I3 => Saturation_out1_11,
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(2)
    );
\Saturation_out1[30]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(30),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(30)
    );
\Saturation_out1[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000054"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => Product1_out1_10(31),
      I2 => Product1_out1_118_out,
      I3 => \Product1_out1_11__0\,
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(31)
    );
\Saturation_out1[31]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2AAA"
    )
        port map (
      I0 => p_19_in,
      I1 => p_1_in(31),
      I2 => \Product1_out1__0_n_70\,
      I3 => \Product1_out1__0_n_69\,
      O => Product1_out1_118_out
    );
\Saturation_out1[31]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00FE"
    )
        port map (
      I0 => \Product1_out1__0_n_70\,
      I1 => \Product1_out1__0_n_69\,
      I2 => p_1_in(31),
      I3 => p_19_in,
      O => \Product1_out1_11__0\
    );
\Saturation_out1[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(3),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(3)
    );
\Saturation_out1[3]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"5556AAAA"
    )
        port map (
      I0 => p_1_in(0),
      I1 => \Saturation_out1[3]_i_4_n_0\,
      I2 => \Saturation_out1[3]_i_5_n_0\,
      I3 => \Saturation_out1[3]_i_6_n_0\,
      I4 => p_19_in,
      O => \Saturation_out1[3]_i_3_n_0\
    );
\Saturation_out1[3]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => Product1_out1_n_105,
      I1 => \Product1_out1__0_n_103\,
      I2 => p_16_in,
      I3 => p_17_in,
      O => \Saturation_out1[3]_i_4_n_0\
    );
\Saturation_out1[3]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => p_5_in,
      I1 => p_4_in,
      I2 => p_7_in,
      I3 => p_6_in,
      I4 => \Saturation_out1[3]_i_7_n_0\,
      O => \Saturation_out1[3]_i_5_n_0\
    );
\Saturation_out1[3]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => p_13_in,
      I1 => p_12_in,
      I2 => p_15_in,
      I3 => p_14_in,
      I4 => \Saturation_out1[3]_i_8_n_0\,
      O => \Saturation_out1[3]_i_6_n_0\
    );
\Saturation_out1[3]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => p_2_in,
      I1 => p_3_in,
      I2 => \Product1_out1__0_n_104\,
      I3 => \Product1_out1__0_n_105\,
      O => \Saturation_out1[3]_i_7_n_0\
    );
\Saturation_out1[3]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => p_10_in,
      I1 => p_11_in,
      I2 => p_8_in,
      I3 => p_9_in,
      O => \Saturation_out1[3]_i_8_n_0\
    );
\Saturation_out1[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000FFBA"
    )
        port map (
      I0 => \Product1_out1_11__0\,
      I1 => Product1_out1_118_out,
      I2 => Product1_out1_10(4),
      I3 => Saturation_out1_11,
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(4)
    );
\Saturation_out1[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000FFBA"
    )
        port map (
      I0 => \Product1_out1_11__0\,
      I1 => Product1_out1_118_out,
      I2 => Product1_out1_10(5),
      I3 => Saturation_out1_11,
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(5)
    );
\Saturation_out1[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000FFBA"
    )
        port map (
      I0 => \Product1_out1_11__0\,
      I1 => Product1_out1_118_out,
      I2 => Product1_out1_10(6),
      I3 => Saturation_out1_11,
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(6)
    );
\Saturation_out1[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000FFBA"
    )
        port map (
      I0 => \Product1_out1_11__0\,
      I1 => Product1_out1_118_out,
      I2 => Product1_out1_10(7),
      I3 => Saturation_out1_11,
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(7)
    );
\Saturation_out1[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(8),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(8)
    );
\Saturation_out1[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004544"
    )
        port map (
      I0 => Saturation_out1_11,
      I1 => \Product1_out1_11__0\,
      I2 => Product1_out1_118_out,
      I3 => Product1_out1_10(9),
      I4 => Saturation_out1_110_in,
      O => Saturation_out1_1(9)
    );
Saturation_out1_11_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => Saturation_out1_11_carry_n_0,
      CO(2) => Saturation_out1_11_carry_n_1,
      CO(1) => Saturation_out1_11_carry_n_2,
      CO(0) => Saturation_out1_11_carry_n_3,
      CYINIT => '0',
      DI(3) => Saturation_out1_11_carry_i_1_n_0,
      DI(2) => Saturation_out1_11_carry_i_2_n_0,
      DI(1) => Saturation_out1_11_carry_i_3_n_0,
      DI(0) => Saturation_out1_11_carry_i_4_n_0,
      O(3 downto 0) => NLW_Saturation_out1_11_carry_O_UNCONNECTED(3 downto 0),
      S(3) => Saturation_out1_11_carry_i_5_n_0,
      S(2) => Saturation_out1_11_carry_i_6_n_0,
      S(1) => Saturation_out1_11_carry_i_7_n_0,
      S(0) => Saturation_out1_11_carry_i_8_n_0
    );
\Saturation_out1_11_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => Saturation_out1_11_carry_n_0,
      CO(3) => \Saturation_out1_11_carry__0_n_0\,
      CO(2) => \Saturation_out1_11_carry__0_n_1\,
      CO(1) => \Saturation_out1_11_carry__0_n_2\,
      CO(0) => \Saturation_out1_11_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \Saturation_out1_11_carry__0_i_1_n_0\,
      DI(1) => \Saturation_out1_11_carry__0_i_2_n_0\,
      DI(0) => '0',
      O(3 downto 0) => \NLW_Saturation_out1_11_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \Saturation_out1_11_carry__0_i_3_n_0\,
      S(2) => \Saturation_out1_11_carry__0_i_4_n_0\,
      S(1) => \Saturation_out1_11_carry__0_i_5_n_0\,
      S(0) => \Saturation_out1_11_carry__0_i_6_n_0\
    );
\Saturation_out1_11_carry__0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF0001"
    )
        port map (
      I0 => Product1_out1_10(13),
      I1 => \Product1_out1__0_n_69\,
      I2 => \Product1_out1__0_n_70\,
      I3 => p_1_in(31),
      I4 => p_19_in,
      O => \Saturation_out1_11_carry__0_i_1_n_0\
    );
\Saturation_out1_11_carry__0_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF0001"
    )
        port map (
      I0 => Product1_out1_10(11),
      I1 => \Product1_out1__0_n_69\,
      I2 => \Product1_out1__0_n_70\,
      I3 => p_1_in(31),
      I4 => p_19_in,
      O => \Saturation_out1_11_carry__0_i_2_n_0\
    );
\Saturation_out1_11_carry__0_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(14),
      I1 => Product1_out1_10(15),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \Saturation_out1_11_carry__0_i_3_n_0\
    );
\Saturation_out1_11_carry__0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2000000000000002"
    )
        port map (
      I0 => Product1_out1_10(13),
      I1 => Product1_out1_10(12),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \Saturation_out1_11_carry__0_i_4_n_0\
    );
\Saturation_out1_11_carry__0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2000000000000002"
    )
        port map (
      I0 => Product1_out1_10(11),
      I1 => Product1_out1_10(10),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \Saturation_out1_11_carry__0_i_5_n_0\
    );
\Saturation_out1_11_carry__0_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(8),
      I1 => Product1_out1_10(9),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \Saturation_out1_11_carry__0_i_6_n_0\
    );
\Saturation_out1_11_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \Saturation_out1_11_carry__0_n_0\,
      CO(3) => \Saturation_out1_11_carry__1_n_0\,
      CO(2) => \Saturation_out1_11_carry__1_n_1\,
      CO(1) => \Saturation_out1_11_carry__1_n_2\,
      CO(0) => \Saturation_out1_11_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_Saturation_out1_11_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \Saturation_out1_11_carry__1_i_1_n_0\,
      S(2) => \Saturation_out1_11_carry__1_i_2_n_0\,
      S(1) => \Saturation_out1_11_carry__1_i_3_n_0\,
      S(0) => \Saturation_out1_11_carry__1_i_4_n_0\
    );
\Saturation_out1_11_carry__1_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(22),
      I1 => Product1_out1_10(23),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \Saturation_out1_11_carry__1_i_1_n_0\
    );
\Saturation_out1_11_carry__1_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(20),
      I1 => Product1_out1_10(21),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \Saturation_out1_11_carry__1_i_2_n_0\
    );
\Saturation_out1_11_carry__1_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(18),
      I1 => Product1_out1_10(19),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \Saturation_out1_11_carry__1_i_3_n_0\
    );
\Saturation_out1_11_carry__1_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(16),
      I1 => Product1_out1_10(17),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \Saturation_out1_11_carry__1_i_4_n_0\
    );
\Saturation_out1_11_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \Saturation_out1_11_carry__1_n_0\,
      CO(3) => Saturation_out1_11,
      CO(2) => \Saturation_out1_11_carry__2_n_1\,
      CO(1) => \Saturation_out1_11_carry__2_n_2\,
      CO(0) => \Saturation_out1_11_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => Product1_out1_1(31),
      DI(2 downto 0) => B"000",
      O(3 downto 0) => \NLW_Saturation_out1_11_carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => \Saturation_out1_11_carry__2_i_2_n_0\,
      S(2) => \Saturation_out1_11_carry__2_i_3_n_0\,
      S(1) => \Saturation_out1_11_carry__2_i_4_n_0\,
      S(0) => \Saturation_out1_11_carry__2_i_5_n_0\
    );
\Saturation_out1_11_carry__2_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"8CCCCCCE"
    )
        port map (
      I0 => Product1_out1_10(31),
      I1 => p_19_in,
      I2 => p_1_in(31),
      I3 => \Product1_out1__0_n_69\,
      I4 => \Product1_out1__0_n_70\,
      O => Product1_out1_1(31)
    );
\Saturation_out1_11_carry__2_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000040000001"
    )
        port map (
      I0 => Product1_out1_10(30),
      I1 => \Product1_out1__0_n_70\,
      I2 => \Product1_out1__0_n_69\,
      I3 => p_1_in(31),
      I4 => p_19_in,
      I5 => Product1_out1_10(31),
      O => \Saturation_out1_11_carry__2_i_2_n_0\
    );
\Saturation_out1_11_carry__2_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(28),
      I1 => Product1_out1_10(29),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \Saturation_out1_11_carry__2_i_3_n_0\
    );
\Saturation_out1_11_carry__2_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(26),
      I1 => Product1_out1_10(27),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \Saturation_out1_11_carry__2_i_4_n_0\
    );
\Saturation_out1_11_carry__2_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(24),
      I1 => Product1_out1_10(25),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \Saturation_out1_11_carry__2_i_5_n_0\
    );
Saturation_out1_11_carry_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF00000007"
    )
        port map (
      I0 => Product1_out1_10(6),
      I1 => Product1_out1_10(7),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => Saturation_out1_11_carry_i_1_n_0
    );
Saturation_out1_11_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF00000007"
    )
        port map (
      I0 => Product1_out1_10(4),
      I1 => Product1_out1_10(5),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => Saturation_out1_11_carry_i_2_n_0
    );
Saturation_out1_11_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(2),
      I1 => Product1_out1_10(3),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => Saturation_out1_11_carry_i_3_n_0
    );
Saturation_out1_11_carry_i_4: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF0001"
    )
        port map (
      I0 => Product1_out1_10(1),
      I1 => \Product1_out1__0_n_69\,
      I2 => \Product1_out1__0_n_70\,
      I3 => p_1_in(31),
      I4 => p_19_in,
      O => Saturation_out1_11_carry_i_4_n_0
    );
Saturation_out1_11_carry_i_5: unisim.vcomponents.LUT6
    generic map(
      INIT => X"80000000FFFFFFF8"
    )
        port map (
      I0 => Product1_out1_10(6),
      I1 => Product1_out1_10(7),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => Saturation_out1_11_carry_i_5_n_0
    );
Saturation_out1_11_carry_i_6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"80000000FFFFFFF8"
    )
        port map (
      I0 => Product1_out1_10(4),
      I1 => Product1_out1_10(5),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => Saturation_out1_11_carry_i_6_n_0
    );
Saturation_out1_11_carry_i_7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2000000000000002"
    )
        port map (
      I0 => Product1_out1_10(2),
      I1 => Product1_out1_10(3),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => Saturation_out1_11_carry_i_7_n_0
    );
Saturation_out1_11_carry_i_8: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2000000000000002"
    )
        port map (
      I0 => Product1_out1_10(1),
      I1 => Product1_out1_10(0),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => Saturation_out1_11_carry_i_8_n_0
    );
\Saturation_out1_11_inferred__0/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \Saturation_out1_11_inferred__0/i__carry_n_0\,
      CO(2) => \Saturation_out1_11_inferred__0/i__carry_n_1\,
      CO(1) => \Saturation_out1_11_inferred__0/i__carry_n_2\,
      CO(0) => \Saturation_out1_11_inferred__0/i__carry_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry_i_1_n_0\,
      DI(2) => \i__carry_i_2_n_0\,
      DI(1) => \i__carry_i_3_n_0\,
      DI(0) => \i__carry_i_4_n_0\,
      O(3 downto 0) => \NLW_Saturation_out1_11_inferred__0/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_5_n_0\,
      S(2) => \i__carry_i_6_n_0\,
      S(1) => \i__carry_i_7_n_0\,
      S(0) => \i__carry_i_8_n_0\
    );
\Saturation_out1_11_inferred__0/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \Saturation_out1_11_inferred__0/i__carry_n_0\,
      CO(3) => \Saturation_out1_11_inferred__0/i__carry__0_n_0\,
      CO(2) => \Saturation_out1_11_inferred__0/i__carry__0_n_1\,
      CO(1) => \Saturation_out1_11_inferred__0/i__carry__0_n_2\,
      CO(0) => \Saturation_out1_11_inferred__0/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__0_i_1_n_0\,
      DI(2) => \i__carry__0_i_2_n_0\,
      DI(1) => \i__carry__0_i_3_n_0\,
      DI(0) => \i__carry__0_i_4_n_0\,
      O(3 downto 0) => \NLW_Saturation_out1_11_inferred__0/i__carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__0_i_5_n_0\,
      S(2) => \i__carry__0_i_6_n_0\,
      S(1) => \i__carry__0_i_7_n_0\,
      S(0) => \i__carry__0_i_8_n_0\
    );
\Saturation_out1_11_inferred__0/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \Saturation_out1_11_inferred__0/i__carry__0_n_0\,
      CO(3) => \Saturation_out1_11_inferred__0/i__carry__1_n_0\,
      CO(2) => \Saturation_out1_11_inferred__0/i__carry__1_n_1\,
      CO(1) => \Saturation_out1_11_inferred__0/i__carry__1_n_2\,
      CO(0) => \Saturation_out1_11_inferred__0/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__1_i_1_n_0\,
      DI(2) => \i__carry__1_i_2_n_0\,
      DI(1) => \i__carry__1_i_3_n_0\,
      DI(0) => \i__carry__1_i_4_n_0\,
      O(3 downto 0) => \NLW_Saturation_out1_11_inferred__0/i__carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__1_i_5_n_0\,
      S(2) => \i__carry__1_i_6_n_0\,
      S(1) => \i__carry__1_i_7_n_0\,
      S(0) => \i__carry__1_i_8_n_0\
    );
\Saturation_out1_11_inferred__0/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \Saturation_out1_11_inferred__0/i__carry__1_n_0\,
      CO(3) => Saturation_out1_110_in,
      CO(2) => \Saturation_out1_11_inferred__0/i__carry__2_n_1\,
      CO(1) => \Saturation_out1_11_inferred__0/i__carry__2_n_2\,
      CO(0) => \Saturation_out1_11_inferred__0/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__2_i_1_n_0\,
      DI(2) => \i__carry__2_i_2_n_0\,
      DI(1) => \i__carry__2_i_3_n_0\,
      DI(0) => \i__carry__2_i_4_n_0\,
      O(3 downto 0) => \NLW_Saturation_out1_11_inferred__0/i__carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__2_i_5_n_0\,
      S(2) => \i__carry__2_i_6_n_0\,
      S(1) => \i__carry__2_i_7_n_0\,
      S(0) => \i__carry__2_i_8_n_0\
    );
\Saturation_out1_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(0),
      Q => Saturation_out1(0)
    );
\Saturation_out1_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(10),
      Q => Saturation_out1(10)
    );
\Saturation_out1_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(11),
      Q => Saturation_out1(11)
    );
\Saturation_out1_reg[11]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \Saturation_out1_reg[7]_i_2_n_0\,
      CO(3) => \Saturation_out1_reg[11]_i_2_n_0\,
      CO(2) => \Saturation_out1_reg[11]_i_2_n_1\,
      CO(1) => \Saturation_out1_reg[11]_i_2_n_2\,
      CO(0) => \Saturation_out1_reg[11]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => Product1_out1_10(11 downto 8),
      S(3 downto 0) => p_1_in(11 downto 8)
    );
\Saturation_out1_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(12),
      Q => Saturation_out1(12)
    );
\Saturation_out1_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(13),
      Q => Saturation_out1(13)
    );
\Saturation_out1_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(14),
      Q => Saturation_out1(14)
    );
\Saturation_out1_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(15),
      Q => Saturation_out1(15)
    );
\Saturation_out1_reg[15]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \Saturation_out1_reg[11]_i_2_n_0\,
      CO(3) => \Saturation_out1_reg[15]_i_2_n_0\,
      CO(2) => \Saturation_out1_reg[15]_i_2_n_1\,
      CO(1) => \Saturation_out1_reg[15]_i_2_n_2\,
      CO(0) => \Saturation_out1_reg[15]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => Product1_out1_10(15 downto 12),
      S(3 downto 0) => p_1_in(15 downto 12)
    );
\Saturation_out1_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(16),
      Q => Saturation_out1(16)
    );
\Saturation_out1_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(17),
      Q => Saturation_out1(17)
    );
\Saturation_out1_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(18),
      Q => Saturation_out1(18)
    );
\Saturation_out1_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(19),
      Q => Saturation_out1(19)
    );
\Saturation_out1_reg[19]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \Saturation_out1_reg[15]_i_2_n_0\,
      CO(3) => \Saturation_out1_reg[19]_i_2_n_0\,
      CO(2) => \Saturation_out1_reg[19]_i_2_n_1\,
      CO(1) => \Saturation_out1_reg[19]_i_2_n_2\,
      CO(0) => \Saturation_out1_reg[19]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => Product1_out1_10(19 downto 16),
      S(3 downto 0) => p_1_in(19 downto 16)
    );
\Saturation_out1_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(1),
      Q => Saturation_out1(1)
    );
\Saturation_out1_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(20),
      Q => Saturation_out1(20)
    );
\Saturation_out1_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(21),
      Q => Saturation_out1(21)
    );
\Saturation_out1_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(22),
      Q => Saturation_out1(22)
    );
\Saturation_out1_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(23),
      Q => Saturation_out1(23)
    );
\Saturation_out1_reg[23]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \Saturation_out1_reg[19]_i_2_n_0\,
      CO(3) => \Saturation_out1_reg[23]_i_2_n_0\,
      CO(2) => \Saturation_out1_reg[23]_i_2_n_1\,
      CO(1) => \Saturation_out1_reg[23]_i_2_n_2\,
      CO(0) => \Saturation_out1_reg[23]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => Product1_out1_10(23 downto 20),
      S(3 downto 0) => p_1_in(23 downto 20)
    );
\Saturation_out1_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(24),
      Q => Saturation_out1(24)
    );
\Saturation_out1_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(25),
      Q => Saturation_out1(25)
    );
\Saturation_out1_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(26),
      Q => Saturation_out1(26)
    );
\Saturation_out1_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(27),
      Q => Saturation_out1(27)
    );
\Saturation_out1_reg[27]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \Saturation_out1_reg[23]_i_2_n_0\,
      CO(3) => \Saturation_out1_reg[27]_i_2_n_0\,
      CO(2) => \Saturation_out1_reg[27]_i_2_n_1\,
      CO(1) => \Saturation_out1_reg[27]_i_2_n_2\,
      CO(0) => \Saturation_out1_reg[27]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => Product1_out1_10(27 downto 24),
      S(3 downto 0) => p_1_in(27 downto 24)
    );
\Saturation_out1_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(28),
      Q => Saturation_out1(28)
    );
\Saturation_out1_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(29),
      Q => Saturation_out1(29)
    );
\Saturation_out1_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(2),
      Q => Saturation_out1(2)
    );
\Saturation_out1_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(30),
      Q => Saturation_out1(30)
    );
\Saturation_out1_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(31),
      Q => Saturation_out1(31)
    );
\Saturation_out1_reg[31]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \Saturation_out1_reg[27]_i_2_n_0\,
      CO(3) => \NLW_Saturation_out1_reg[31]_i_2_CO_UNCONNECTED\(3),
      CO(2) => \Saturation_out1_reg[31]_i_2_n_1\,
      CO(1) => \Saturation_out1_reg[31]_i_2_n_2\,
      CO(0) => \Saturation_out1_reg[31]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => Product1_out1_10(31 downto 28),
      S(3 downto 0) => p_1_in(31 downto 28)
    );
\Saturation_out1_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(3),
      Q => Saturation_out1(3)
    );
\Saturation_out1_reg[3]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \Saturation_out1_reg[3]_i_2_n_0\,
      CO(2) => \Saturation_out1_reg[3]_i_2_n_1\,
      CO(1) => \Saturation_out1_reg[3]_i_2_n_2\,
      CO(0) => \Saturation_out1_reg[3]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => p_1_in(0),
      O(3 downto 0) => Product1_out1_10(3 downto 0),
      S(3 downto 1) => p_1_in(3 downto 1),
      S(0) => \Saturation_out1[3]_i_3_n_0\
    );
\Saturation_out1_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(4),
      Q => Saturation_out1(4)
    );
\Saturation_out1_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(5),
      Q => Saturation_out1(5)
    );
\Saturation_out1_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(6),
      Q => Saturation_out1(6)
    );
\Saturation_out1_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(7),
      Q => Saturation_out1(7)
    );
\Saturation_out1_reg[7]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \Saturation_out1_reg[3]_i_2_n_0\,
      CO(3) => \Saturation_out1_reg[7]_i_2_n_0\,
      CO(2) => \Saturation_out1_reg[7]_i_2_n_1\,
      CO(1) => \Saturation_out1_reg[7]_i_2_n_2\,
      CO(0) => \Saturation_out1_reg[7]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => Product1_out1_10(7 downto 4),
      S(3 downto 0) => p_1_in(7 downto 4)
    );
\Saturation_out1_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(8),
      Q => Saturation_out1(8)
    );
\Saturation_out1_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => Saturation_out1_1(9),
      Q => Saturation_out1(9)
    );
Sum1_out1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => Sum1_out1_carry_n_0,
      CO(2) => Sum1_out1_carry_n_1,
      CO(1) => Sum1_out1_carry_n_2,
      CO(0) => Sum1_out1_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => D(3 downto 0),
      O(3) => Sum1_out1_carry_n_4,
      O(2) => Sum1_out1_carry_n_5,
      O(1) => Sum1_out1_carry_n_6,
      O(0) => NLW_Sum1_out1_carry_O_UNCONNECTED(0),
      S(3 downto 0) => Product1_out1_i_20_0(3 downto 0)
    );
\Sum1_out1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => Sum1_out1_carry_n_0,
      CO(3) => \Sum1_out1_carry__0_n_0\,
      CO(2) => \Sum1_out1_carry__0_n_1\,
      CO(1) => \Sum1_out1_carry__0_n_2\,
      CO(0) => \Sum1_out1_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => D(7 downto 4),
      O(3) => \Sum1_out1_carry__0_n_4\,
      O(2) => \Sum1_out1_carry__0_n_5\,
      O(1) => \Sum1_out1_carry__0_n_6\,
      O(0) => \Sum1_out1_carry__0_n_7\,
      S(3 downto 0) => Product1_out1_i_21_0(3 downto 0)
    );
\Sum1_out1_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \Sum1_out1_carry__0_n_0\,
      CO(3) => \in_rsvd_1_reg[31]_0\(0),
      CO(2) => \Sum1_out1_carry__1_n_1\,
      CO(1) => \Sum1_out1_carry__1_n_2\,
      CO(0) => \Sum1_out1_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \^q\(11),
      DI(2 downto 0) => D(10 downto 8),
      O(3) => O(1),
      O(2) => \Sum1_out1_carry__1_n_5\,
      O(1) => \Sum1_out1_carry__1_n_6\,
      O(0) => O(0),
      S(3 downto 0) => S(3 downto 0)
    );
\Sum2_out1_carry__0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(7),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(7),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_1\(3)
    );
\Sum2_out1_carry__0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(6),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(6),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_1\(2)
    );
\Sum2_out1_carry__0_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(5),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(5),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_1\(1)
    );
\Sum2_out1_carry__0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(4),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(4),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_1\(0)
    );
\Sum2_out1_carry__1_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(11),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(11),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_2\(3)
    );
\Sum2_out1_carry__1_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(10),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(10),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_2\(2)
    );
\Sum2_out1_carry__1_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(9),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(9),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_2\(1)
    );
\Sum2_out1_carry__1_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(8),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(8),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_2\(0)
    );
\Sum2_out1_carry__2_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(15),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(15),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_3\(3)
    );
\Sum2_out1_carry__2_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(14),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(14),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_3\(2)
    );
\Sum2_out1_carry__2_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(13),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(13),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_3\(1)
    );
\Sum2_out1_carry__2_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(12),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(12),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_3\(0)
    );
\Sum2_out1_carry__3_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(19),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(19),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_4\(3)
    );
\Sum2_out1_carry__3_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(18),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(18),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_4\(2)
    );
\Sum2_out1_carry__3_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(17),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(17),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_4\(1)
    );
\Sum2_out1_carry__3_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(16),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(16),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_4\(0)
    );
\Sum2_out1_carry__4_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(23),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(23),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_5\(3)
    );
\Sum2_out1_carry__4_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(22),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(22),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_5\(2)
    );
\Sum2_out1_carry__4_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(21),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(21),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_5\(1)
    );
\Sum2_out1_carry__4_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(20),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(20),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_5\(0)
    );
\Sum2_out1_carry__5_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(27),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(27),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_6\(3)
    );
\Sum2_out1_carry__5_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(26),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(26),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_6\(2)
    );
\Sum2_out1_carry__5_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(25),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(25),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_6\(1)
    );
\Sum2_out1_carry__5_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(24),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(24),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_6\(0)
    );
\Sum2_out1_carry__6_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AB"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(31),
      O => DI(3)
    );
\Sum2_out1_carry__6_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AB54"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(31),
      I3 => P(32),
      O => \Gain1_out1_1__0\(3)
    );
\Sum2_out1_carry__6_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(30),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(30),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0\(2)
    );
\Sum2_out1_carry__6_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(29),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(29),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0\(1)
    );
\Sum2_out1_carry__6_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(28),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(28),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0\(0)
    );
Sum2_out1_carry_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(3),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(3),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_0\(3)
    );
Sum2_out1_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(2),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(2),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_0\(2)
    );
Sum2_out1_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(1),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(1),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_0\(1)
    );
Sum2_out1_carry_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DF2F2F20D0D0DF2"
    )
        port map (
      I0 => Product_out1_20(0),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      I3 => P(0),
      I4 => P(31),
      I5 => P(32),
      O => \Gain1_out1_1__0_0\(0)
    );
\i__carry__0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0000000FFFFFFFE"
    )
        port map (
      I0 => Product1_out1_10(14),
      I1 => Product1_out1_10(15),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__0_i_1_n_0\
    );
\i__carry__0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0000000FFFFFFFE"
    )
        port map (
      I0 => Product1_out1_10(12),
      I1 => Product1_out1_10(13),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__0_i_2_n_0\
    );
\i__carry__0_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0000000FFFFFFFE"
    )
        port map (
      I0 => Product1_out1_10(10),
      I1 => Product1_out1_10(11),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__0_i_3_n_0\
    );
\i__carry__0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0000000FFFFFFFE"
    )
        port map (
      I0 => Product1_out1_10(8),
      I1 => Product1_out1_10(9),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__0_i_4_n_0\
    );
\i__carry__0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(14),
      I1 => Product1_out1_10(15),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__0_i_5_n_0\
    );
\i__carry__0_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(12),
      I1 => Product1_out1_10(13),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__0_i_6_n_0\
    );
\i__carry__0_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(10),
      I1 => Product1_out1_10(11),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__0_i_7_n_0\
    );
\i__carry__0_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(8),
      I1 => Product1_out1_10(9),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__0_i_8_n_0\
    );
\i__carry__1_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0000000FFFFFFFE"
    )
        port map (
      I0 => Product1_out1_10(22),
      I1 => Product1_out1_10(23),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__1_i_1_n_0\
    );
\i__carry__1_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0000000FFFFFFFE"
    )
        port map (
      I0 => Product1_out1_10(20),
      I1 => Product1_out1_10(21),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__1_i_2_n_0\
    );
\i__carry__1_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"80000000FFFFFFF8"
    )
        port map (
      I0 => Product1_out1_10(18),
      I1 => Product1_out1_10(19),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__1_i_3_n_0\
    );
\i__carry__1_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0000000FFFFFFFE"
    )
        port map (
      I0 => Product1_out1_10(16),
      I1 => Product1_out1_10(17),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__1_i_4_n_0\
    );
\i__carry__1_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(22),
      I1 => Product1_out1_10(23),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__1_i_5_n_0\
    );
\i__carry__1_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(20),
      I1 => Product1_out1_10(21),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__1_i_6_n_0\
    );
\i__carry__1_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2000000000000002"
    )
        port map (
      I0 => Product1_out1_10(19),
      I1 => Product1_out1_10(18),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__1_i_7_n_0\
    );
\i__carry__1_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(16),
      I1 => Product1_out1_10(17),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__1_i_8_n_0\
    );
\i__carry__2_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FFFC8000FFFE"
    )
        port map (
      I0 => Product1_out1_10(30),
      I1 => \Product1_out1__0_n_70\,
      I2 => \Product1_out1__0_n_69\,
      I3 => p_1_in(31),
      I4 => p_19_in,
      I5 => Product1_out1_10(31),
      O => \i__carry__2_i_1_n_0\
    );
\i__carry__2_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0000000FFFFFFFE"
    )
        port map (
      I0 => Product1_out1_10(28),
      I1 => Product1_out1_10(29),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__2_i_2_n_0\
    );
\i__carry__2_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0000000FFFFFFFE"
    )
        port map (
      I0 => Product1_out1_10(26),
      I1 => Product1_out1_10(27),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__2_i_3_n_0\
    );
\i__carry__2_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0000000FFFFFFFE"
    )
        port map (
      I0 => Product1_out1_10(24),
      I1 => Product1_out1_10(25),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__2_i_4_n_0\
    );
\i__carry__2_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000040000001"
    )
        port map (
      I0 => Product1_out1_10(30),
      I1 => \Product1_out1__0_n_70\,
      I2 => \Product1_out1__0_n_69\,
      I3 => p_1_in(31),
      I4 => p_19_in,
      I5 => Product1_out1_10(31),
      O => \i__carry__2_i_5_n_0\
    );
\i__carry__2_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(28),
      I1 => Product1_out1_10(29),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__2_i_6_n_0\
    );
\i__carry__2_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(26),
      I1 => Product1_out1_10(27),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__2_i_7_n_0\
    );
\i__carry__2_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(24),
      I1 => Product1_out1_10(25),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry__2_i_8_n_0\
    );
\i__carry_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0000000FFFFFFFE"
    )
        port map (
      I0 => Product1_out1_10(6),
      I1 => Product1_out1_10(7),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry_i_1_n_0\
    );
\i__carry_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0000000FFFFFFFE"
    )
        port map (
      I0 => Product1_out1_10(4),
      I1 => Product1_out1_10(5),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry_i_2_n_0\
    );
\i__carry_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0000000FFFFFFFE"
    )
        port map (
      I0 => Product1_out1_10(2),
      I1 => Product1_out1_10(3),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry_i_3_n_0\
    );
\i__carry_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0000000FFFFFFFE"
    )
        port map (
      I0 => Product1_out1_10(0),
      I1 => Product1_out1_10(1),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry_i_4_n_0\
    );
\i__carry_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(6),
      I1 => Product1_out1_10(7),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry_i_5_n_0\
    );
\i__carry_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(4),
      I1 => Product1_out1_10(5),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry_i_6_n_0\
    );
\i__carry_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(2),
      I1 => Product1_out1_10(3),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry_i_7_n_0\
    );
\i__carry_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFF00000001"
    )
        port map (
      I0 => Product1_out1_10(0),
      I1 => Product1_out1_10(1),
      I2 => \Product1_out1__0_n_69\,
      I3 => \Product1_out1__0_n_70\,
      I4 => p_1_in(31),
      I5 => p_19_in,
      O => \i__carry_i_8_n_0\
    );
\in_rsvd_1_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => D(0),
      Q => \^q\(0)
    );
\in_rsvd_1_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => D(1),
      Q => \^q\(1)
    );
\in_rsvd_1_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => D(2),
      Q => \^q\(2)
    );
\in_rsvd_1_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => D(3),
      Q => \^q\(3)
    );
\in_rsvd_1_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => D(4),
      Q => \^q\(4)
    );
\in_rsvd_1_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => D(5),
      Q => \^q\(5)
    );
\in_rsvd_1_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => D(6),
      Q => \^q\(6)
    );
\in_rsvd_1_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => D(7),
      Q => \^q\(7)
    );
\in_rsvd_1_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => D(8),
      Q => \^q\(8)
    );
\in_rsvd_1_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => D(9),
      Q => \^q\(9)
    );
\in_rsvd_1_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => D(10),
      Q => \^q\(10)
    );
\in_rsvd_1_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1_0\,
      D => D(11),
      Q => \^q\(11)
    );
\read_reg_Out2[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(0),
      O => \read_reg_Out2[31]_i_4_0\(0)
    );
\read_reg_Out2[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(10),
      O => \read_reg_Out2[31]_i_4_0\(10)
    );
\read_reg_Out2[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(11),
      O => \read_reg_Out2[31]_i_4_0\(11)
    );
\read_reg_Out2[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(12),
      O => \read_reg_Out2[31]_i_4_0\(12)
    );
\read_reg_Out2[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(13),
      O => \read_reg_Out2[31]_i_4_0\(13)
    );
\read_reg_Out2[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(14),
      O => \read_reg_Out2[31]_i_4_0\(14)
    );
\read_reg_Out2[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(15),
      O => \read_reg_Out2[31]_i_4_0\(15)
    );
\read_reg_Out2[16]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(16),
      O => \read_reg_Out2[31]_i_4_0\(16)
    );
\read_reg_Out2[17]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(17),
      O => \read_reg_Out2[31]_i_4_0\(17)
    );
\read_reg_Out2[18]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(18),
      O => \read_reg_Out2[31]_i_4_0\(18)
    );
\read_reg_Out2[19]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(19),
      O => \read_reg_Out2[31]_i_4_0\(19)
    );
\read_reg_Out2[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(1),
      O => \read_reg_Out2[31]_i_4_0\(1)
    );
\read_reg_Out2[20]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(20),
      O => \read_reg_Out2[31]_i_4_0\(20)
    );
\read_reg_Out2[21]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(21),
      O => \read_reg_Out2[31]_i_4_0\(21)
    );
\read_reg_Out2[22]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(22),
      O => \read_reg_Out2[31]_i_4_0\(22)
    );
\read_reg_Out2[23]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(23),
      O => \read_reg_Out2[31]_i_4_0\(23)
    );
\read_reg_Out2[24]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(24),
      O => \read_reg_Out2[31]_i_4_0\(24)
    );
\read_reg_Out2[25]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(25),
      O => \read_reg_Out2[31]_i_4_0\(25)
    );
\read_reg_Out2[26]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(26),
      O => \read_reg_Out2[31]_i_4_0\(26)
    );
\read_reg_Out2[27]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(27),
      O => \read_reg_Out2[31]_i_4_0\(27)
    );
\read_reg_Out2[28]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(28),
      O => DI(0)
    );
\read_reg_Out2[29]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(29),
      O => DI(1)
    );
\read_reg_Out2[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(2),
      O => \read_reg_Out2[31]_i_4_0\(2)
    );
\read_reg_Out2[30]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(30),
      O => DI(2)
    );
\read_reg_Out2[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"0E"
    )
        port map (
      I0 => Product_out1_20(31),
      I1 => Product_out1_2112_out,
      I2 => \Product_out1_21__0\,
      O => \read_reg_Out2[31]_i_4_0\(28)
    );
\read_reg_Out2[31]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => p_19_in0_in,
      I1 => \read_reg_Out2[31]_i_5_n_0\,
      I2 => \read_reg_Out2[31]_i_6_n_0\,
      O => Product_out1_2112_out
    );
\read_reg_Out2[31]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"0E"
    )
        port map (
      I0 => \read_reg_Out2[31]_i_7_n_0\,
      I1 => \read_reg_Out2[31]_i_8_n_0\,
      I2 => p_19_in0_in,
      O => \Product_out1_21__0\
    );
\read_reg_Out2[31]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => Product_out1_1_reg(57),
      I1 => Product_out1_1_reg(58),
      I2 => Product_out1_1_reg(59),
      I3 => Product_out1_1_reg(60),
      I4 => Product_out1_1_reg(61),
      I5 => Product_out1_1_reg(62),
      O => \read_reg_Out2[31]_i_5_n_0\
    );
\read_reg_Out2[31]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => Product_out1_1_reg(51),
      I1 => Product_out1_1_reg(52),
      I2 => Product_out1_1_reg(53),
      I3 => Product_out1_1_reg(54),
      I4 => Product_out1_1_reg(55),
      I5 => Product_out1_1_reg(56),
      O => \read_reg_Out2[31]_i_6_n_0\
    );
\read_reg_Out2[31]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => Product_out1_1_reg(58),
      I1 => Product_out1_1_reg(59),
      I2 => Product_out1_1_reg(57),
      I3 => Product_out1_1_reg(61),
      I4 => Product_out1_1_reg(62),
      I5 => Product_out1_1_reg(60),
      O => \read_reg_Out2[31]_i_7_n_0\
    );
\read_reg_Out2[31]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => Product_out1_1_reg(52),
      I1 => Product_out1_1_reg(53),
      I2 => Product_out1_1_reg(51),
      I3 => Product_out1_1_reg(55),
      I4 => Product_out1_1_reg(56),
      I5 => Product_out1_1_reg(54),
      O => \read_reg_Out2[31]_i_8_n_0\
    );
\read_reg_Out2[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(3),
      O => \read_reg_Out2[31]_i_4_0\(3)
    );
\read_reg_Out2[3]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"56AA"
    )
        port map (
      I0 => Product_out1_1_reg(20),
      I1 => \read_reg_Out2[3]_i_4_n_0\,
      I2 => \read_reg_Out2[3]_i_5_n_0\,
      I3 => p_19_in0_in,
      O => \read_reg_Out2[3]_i_3_n_0\
    );
\read_reg_Out2[3]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \Product_out1_1_reg[0]__1_n_0\,
      I1 => Product_out1_carry_n_4,
      I2 => \Product_out1_1_reg[2]__1_n_0\,
      I3 => \Product_out1_1_reg[1]__1_n_0\,
      O => \read_reg_Out2[3]_i_4_n_0\
    );
\read_reg_Out2[3]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \read_reg_Out2[3]_i_6_n_0\,
      I1 => p_2_in4_in,
      I2 => \Product_out1_1_reg[15]__1_n_0\,
      I3 => p_0_in2_in,
      I4 => p_1_in3_in,
      I5 => \read_reg_Out2[3]_i_7_n_0\,
      O => \read_reg_Out2[3]_i_5_n_0\
    );
\read_reg_Out2[3]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \Product_out1_1_reg[5]__1_n_0\,
      I1 => \Product_out1_1_reg[6]__1_n_0\,
      I2 => \Product_out1_1_reg[3]__1_n_0\,
      I3 => \Product_out1_1_reg[4]__1_n_0\,
      I4 => \read_reg_Out2[3]_i_8_n_0\,
      O => \read_reg_Out2[3]_i_6_n_0\
    );
\read_reg_Out2[3]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \Product_out1_1_reg[12]__1_n_0\,
      I1 => \Product_out1_1_reg[11]__1_n_0\,
      I2 => \Product_out1_1_reg[14]__1_n_0\,
      I3 => \Product_out1_1_reg[13]__1_n_0\,
      O => \read_reg_Out2[3]_i_7_n_0\
    );
\read_reg_Out2[3]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \Product_out1_1_reg[8]__1_n_0\,
      I1 => \Product_out1_1_reg[7]__1_n_0\,
      I2 => \Product_out1_1_reg[10]__1_n_0\,
      I3 => \Product_out1_1_reg[9]__1_n_0\,
      O => \read_reg_Out2[3]_i_8_n_0\
    );
\read_reg_Out2[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(4),
      O => \read_reg_Out2[31]_i_4_0\(4)
    );
\read_reg_Out2[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(5),
      O => \read_reg_Out2[31]_i_4_0\(5)
    );
\read_reg_Out2[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(6),
      O => \read_reg_Out2[31]_i_4_0\(6)
    );
\read_reg_Out2[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(7),
      O => \read_reg_Out2[31]_i_4_0\(7)
    );
\read_reg_Out2[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(8),
      O => \read_reg_Out2[31]_i_4_0\(8)
    );
\read_reg_Out2[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \Product_out1_21__0\,
      I1 => Product_out1_2112_out,
      I2 => Product_out1_20(9),
      O => \read_reg_Out2[31]_i_4_0\(9)
    );
\read_reg_Out2_reg[11]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \read_reg_Out2_reg[7]_i_2_n_0\,
      CO(3) => \read_reg_Out2_reg[11]_i_2_n_0\,
      CO(2) => \read_reg_Out2_reg[11]_i_2_n_1\,
      CO(1) => \read_reg_Out2_reg[11]_i_2_n_2\,
      CO(0) => \read_reg_Out2_reg[11]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => Product_out1_20(11 downto 8),
      S(3 downto 0) => Product_out1_1_reg(31 downto 28)
    );
\read_reg_Out2_reg[15]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \read_reg_Out2_reg[11]_i_2_n_0\,
      CO(3) => \read_reg_Out2_reg[15]_i_2_n_0\,
      CO(2) => \read_reg_Out2_reg[15]_i_2_n_1\,
      CO(1) => \read_reg_Out2_reg[15]_i_2_n_2\,
      CO(0) => \read_reg_Out2_reg[15]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => Product_out1_20(15 downto 12),
      S(3 downto 0) => Product_out1_1_reg(35 downto 32)
    );
\read_reg_Out2_reg[19]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \read_reg_Out2_reg[15]_i_2_n_0\,
      CO(3) => \read_reg_Out2_reg[19]_i_2_n_0\,
      CO(2) => \read_reg_Out2_reg[19]_i_2_n_1\,
      CO(1) => \read_reg_Out2_reg[19]_i_2_n_2\,
      CO(0) => \read_reg_Out2_reg[19]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => Product_out1_20(19 downto 16),
      S(3 downto 0) => Product_out1_1_reg(39 downto 36)
    );
\read_reg_Out2_reg[23]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \read_reg_Out2_reg[19]_i_2_n_0\,
      CO(3) => \read_reg_Out2_reg[23]_i_2_n_0\,
      CO(2) => \read_reg_Out2_reg[23]_i_2_n_1\,
      CO(1) => \read_reg_Out2_reg[23]_i_2_n_2\,
      CO(0) => \read_reg_Out2_reg[23]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => Product_out1_20(23 downto 20),
      S(3 downto 0) => Product_out1_1_reg(43 downto 40)
    );
\read_reg_Out2_reg[27]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \read_reg_Out2_reg[23]_i_2_n_0\,
      CO(3) => \read_reg_Out2_reg[27]_i_2_n_0\,
      CO(2) => \read_reg_Out2_reg[27]_i_2_n_1\,
      CO(1) => \read_reg_Out2_reg[27]_i_2_n_2\,
      CO(0) => \read_reg_Out2_reg[27]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => Product_out1_20(27 downto 24),
      S(3 downto 0) => Product_out1_1_reg(47 downto 44)
    );
\read_reg_Out2_reg[31]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \read_reg_Out2_reg[27]_i_2_n_0\,
      CO(3) => \NLW_read_reg_Out2_reg[31]_i_2_CO_UNCONNECTED\(3),
      CO(2) => \read_reg_Out2_reg[31]_i_2_n_1\,
      CO(1) => \read_reg_Out2_reg[31]_i_2_n_2\,
      CO(0) => \read_reg_Out2_reg[31]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => Product_out1_20(31 downto 28),
      S(3 downto 0) => Product_out1_1_reg(51 downto 48)
    );
\read_reg_Out2_reg[3]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \read_reg_Out2_reg[3]_i_2_n_0\,
      CO(2) => \read_reg_Out2_reg[3]_i_2_n_1\,
      CO(1) => \read_reg_Out2_reg[3]_i_2_n_2\,
      CO(0) => \read_reg_Out2_reg[3]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => Product_out1_1_reg(20),
      O(3 downto 0) => Product_out1_20(3 downto 0),
      S(3 downto 1) => Product_out1_1_reg(23 downto 21),
      S(0) => \read_reg_Out2[3]_i_3_n_0\
    );
\read_reg_Out2_reg[7]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \read_reg_Out2_reg[3]_i_2_n_0\,
      CO(3) => \read_reg_Out2_reg[7]_i_2_n_0\,
      CO(2) => \read_reg_Out2_reg[7]_i_2_n_1\,
      CO(1) => \read_reg_Out2_reg[7]_i_2_n_2\,
      CO(0) => \read_reg_Out2_reg[7]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => Product_out1_20(7 downto 4),
      S(3 downto 0) => Product_out1_1_reg(27 downto 24)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi_lite is
  port (
    FSM_sequential_axi_lite_rstate_reg : out STD_LOGIC;
    write_axi_enable : out STD_LOGIC;
    AXI4_Lite_ARREADY : out STD_LOGIC;
    AXI4_Lite_AWREADY : out STD_LOGIC;
    \data_reg_packet_size_axi4_stream_master_1_1_reg[31]\ : out STD_LOGIC_VECTOR ( 2 downto 0 );
    Q : out STD_LOGIC_VECTOR ( 30 downto 0 );
    \data_reg_packet_size_axi4_stream_master_1_1_reg[28]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \data_reg_packet_size_axi4_stream_master_1_1_reg[24]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \data_reg_packet_size_axi4_stream_master_1_1_reg[20]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \data_reg_packet_size_axi4_stream_master_1_1_reg[16]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \data_reg_packet_size_axi4_stream_master_1_1_reg[12]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \data_reg_packet_size_axi4_stream_master_1_1_reg[8]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    S : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \FSM_onehot_axi_lite_wstate_reg[2]\ : out STD_LOGIC_VECTOR ( 1 downto 0 );
    AXI4_Lite_RDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    reset_in : out STD_LOGIC;
    AXI4_Lite_ACLK : in STD_LOGIC;
    data_reg_axi_enable_1_1_reg : in STD_LOGIC;
    AXI4_Lite_AWVALID : in STD_LOGIC;
    AXI4_Lite_AWADDR : in STD_LOGIC_VECTOR ( 13 downto 0 );
    AXI4_Lite_WDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    D : in STD_LOGIC_VECTOR ( 31 downto 0 );
    AXI4_Lite_ARADDR : in STD_LOGIC_VECTOR ( 6 downto 0 );
    AXI4_Lite_WVALID : in STD_LOGIC;
    AXI4_Lite_BREADY : in STD_LOGIC;
    AXI4_Lite_WSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    AXI4_Lite_ARVALID : in STD_LOGIC;
    AXI4_Lite_RREADY : in STD_LOGIC;
    AXI4_Lite_ARESETN : in STD_LOGIC;
    IPCORE_RESETN : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi_lite : entity is "ADPCMDeco_ip_axi_lite";
end design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi_lite;

architecture STRUCTURE of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi_lite is
  signal mux_out0_level1 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal reg_enb_packet_size_axi4_stream_master_1_1 : STD_LOGIC;
  signal top_data_write : STD_LOGIC_VECTOR ( 0 to 0 );
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_10 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_11 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_12 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_13 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_14 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_15 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_16 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_17 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_18 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_19 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_20 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_21 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_22 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_23 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_24 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_25 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_26 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_27 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_28 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_29 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_3 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_30 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_31 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_32 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_33 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_34 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_4 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_5 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_6 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_7 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_8 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_module_inst_n_9 : STD_LOGIC;
  signal \^write_axi_enable\ : STD_LOGIC;
begin
  write_axi_enable <= \^write_axi_enable\;
u_ADPCMDeco_ip_addr_decoder_inst: entity work.design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_addr_decoder
     port map (
      AXI4_Lite_ACLK => AXI4_Lite_ACLK,
      AXI4_Lite_ARADDR(6 downto 0) => AXI4_Lite_ARADDR(6 downto 0),
      D(31 downto 0) => D(31 downto 0),
      E(0) => reg_enb_packet_size_axi4_stream_master_1_1,
      Q(30 downto 0) => Q(30 downto 0),
      S(3 downto 0) => S(3 downto 0),
      data_reg_axi_enable_1_1_reg_0 => data_reg_axi_enable_1_1_reg,
      data_reg_axi_enable_1_1_reg_1 => u_ADPCMDeco_ip_axi_lite_module_inst_n_3,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[12]_0\(3 downto 0) => \data_reg_packet_size_axi4_stream_master_1_1_reg[12]\(3 downto 0),
      \data_reg_packet_size_axi4_stream_master_1_1_reg[16]_0\(3 downto 0) => \data_reg_packet_size_axi4_stream_master_1_1_reg[16]\(3 downto 0),
      \data_reg_packet_size_axi4_stream_master_1_1_reg[20]_0\(3 downto 0) => \data_reg_packet_size_axi4_stream_master_1_1_reg[20]\(3 downto 0),
      \data_reg_packet_size_axi4_stream_master_1_1_reg[24]_0\(3 downto 0) => \data_reg_packet_size_axi4_stream_master_1_1_reg[24]\(3 downto 0),
      \data_reg_packet_size_axi4_stream_master_1_1_reg[28]_0\(3 downto 0) => \data_reg_packet_size_axi4_stream_master_1_1_reg[28]\(3 downto 0),
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_0\(2 downto 0) => \data_reg_packet_size_axi4_stream_master_1_1_reg[31]\(2 downto 0),
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(31) => u_ADPCMDeco_ip_axi_lite_module_inst_n_4,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(30) => u_ADPCMDeco_ip_axi_lite_module_inst_n_5,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(29) => u_ADPCMDeco_ip_axi_lite_module_inst_n_6,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(28) => u_ADPCMDeco_ip_axi_lite_module_inst_n_7,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(27) => u_ADPCMDeco_ip_axi_lite_module_inst_n_8,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(26) => u_ADPCMDeco_ip_axi_lite_module_inst_n_9,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(25) => u_ADPCMDeco_ip_axi_lite_module_inst_n_10,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(24) => u_ADPCMDeco_ip_axi_lite_module_inst_n_11,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(23) => u_ADPCMDeco_ip_axi_lite_module_inst_n_12,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(22) => u_ADPCMDeco_ip_axi_lite_module_inst_n_13,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(21) => u_ADPCMDeco_ip_axi_lite_module_inst_n_14,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(20) => u_ADPCMDeco_ip_axi_lite_module_inst_n_15,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(19) => u_ADPCMDeco_ip_axi_lite_module_inst_n_16,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(18) => u_ADPCMDeco_ip_axi_lite_module_inst_n_17,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(17) => u_ADPCMDeco_ip_axi_lite_module_inst_n_18,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(16) => u_ADPCMDeco_ip_axi_lite_module_inst_n_19,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(15) => u_ADPCMDeco_ip_axi_lite_module_inst_n_20,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(14) => u_ADPCMDeco_ip_axi_lite_module_inst_n_21,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(13) => u_ADPCMDeco_ip_axi_lite_module_inst_n_22,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(12) => u_ADPCMDeco_ip_axi_lite_module_inst_n_23,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(11) => u_ADPCMDeco_ip_axi_lite_module_inst_n_24,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(10) => u_ADPCMDeco_ip_axi_lite_module_inst_n_25,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(9) => u_ADPCMDeco_ip_axi_lite_module_inst_n_26,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(8) => u_ADPCMDeco_ip_axi_lite_module_inst_n_27,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(7) => u_ADPCMDeco_ip_axi_lite_module_inst_n_28,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(6) => u_ADPCMDeco_ip_axi_lite_module_inst_n_29,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(5) => u_ADPCMDeco_ip_axi_lite_module_inst_n_30,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(4) => u_ADPCMDeco_ip_axi_lite_module_inst_n_31,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(3) => u_ADPCMDeco_ip_axi_lite_module_inst_n_32,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(2) => u_ADPCMDeco_ip_axi_lite_module_inst_n_33,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(1) => u_ADPCMDeco_ip_axi_lite_module_inst_n_34,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]_1\(0) => top_data_write(0),
      \data_reg_packet_size_axi4_stream_master_1_1_reg[8]_0\(3 downto 0) => \data_reg_packet_size_axi4_stream_master_1_1_reg[8]\(3 downto 0),
      \read_reg_Out2_reg[31]_0\(31 downto 0) => mux_out0_level1(31 downto 0),
      write_axi_enable => \^write_axi_enable\
    );
u_ADPCMDeco_ip_axi_lite_module_inst: entity work.design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi_lite_module
     port map (
      AXI4_Lite_ACLK => AXI4_Lite_ACLK,
      AXI4_Lite_ARESETN => AXI4_Lite_ARESETN,
      AXI4_Lite_ARREADY => AXI4_Lite_ARREADY,
      AXI4_Lite_ARVALID => AXI4_Lite_ARVALID,
      AXI4_Lite_AWADDR(13 downto 0) => AXI4_Lite_AWADDR(13 downto 0),
      AXI4_Lite_AWREADY => AXI4_Lite_AWREADY,
      AXI4_Lite_AWVALID => AXI4_Lite_AWVALID,
      AXI4_Lite_BREADY => AXI4_Lite_BREADY,
      AXI4_Lite_RDATA(31 downto 0) => AXI4_Lite_RDATA(31 downto 0),
      AXI4_Lite_RREADY => AXI4_Lite_RREADY,
      AXI4_Lite_WDATA(31 downto 0) => AXI4_Lite_WDATA(31 downto 0),
      AXI4_Lite_WSTRB(3 downto 0) => AXI4_Lite_WSTRB(3 downto 0),
      AXI4_Lite_WVALID => AXI4_Lite_WVALID,
      D(31 downto 0) => mux_out0_level1(31 downto 0),
      E(0) => reg_enb_packet_size_axi4_stream_master_1_1,
      \FSM_onehot_axi_lite_wstate_reg[2]_0\(1 downto 0) => \FSM_onehot_axi_lite_wstate_reg[2]\(1 downto 0),
      FSM_sequential_axi_lite_rstate_reg_0 => FSM_sequential_axi_lite_rstate_reg,
      IPCORE_RESETN => IPCORE_RESETN,
      Q(31) => u_ADPCMDeco_ip_axi_lite_module_inst_n_4,
      Q(30) => u_ADPCMDeco_ip_axi_lite_module_inst_n_5,
      Q(29) => u_ADPCMDeco_ip_axi_lite_module_inst_n_6,
      Q(28) => u_ADPCMDeco_ip_axi_lite_module_inst_n_7,
      Q(27) => u_ADPCMDeco_ip_axi_lite_module_inst_n_8,
      Q(26) => u_ADPCMDeco_ip_axi_lite_module_inst_n_9,
      Q(25) => u_ADPCMDeco_ip_axi_lite_module_inst_n_10,
      Q(24) => u_ADPCMDeco_ip_axi_lite_module_inst_n_11,
      Q(23) => u_ADPCMDeco_ip_axi_lite_module_inst_n_12,
      Q(22) => u_ADPCMDeco_ip_axi_lite_module_inst_n_13,
      Q(21) => u_ADPCMDeco_ip_axi_lite_module_inst_n_14,
      Q(20) => u_ADPCMDeco_ip_axi_lite_module_inst_n_15,
      Q(19) => u_ADPCMDeco_ip_axi_lite_module_inst_n_16,
      Q(18) => u_ADPCMDeco_ip_axi_lite_module_inst_n_17,
      Q(17) => u_ADPCMDeco_ip_axi_lite_module_inst_n_18,
      Q(16) => u_ADPCMDeco_ip_axi_lite_module_inst_n_19,
      Q(15) => u_ADPCMDeco_ip_axi_lite_module_inst_n_20,
      Q(14) => u_ADPCMDeco_ip_axi_lite_module_inst_n_21,
      Q(13) => u_ADPCMDeco_ip_axi_lite_module_inst_n_22,
      Q(12) => u_ADPCMDeco_ip_axi_lite_module_inst_n_23,
      Q(11) => u_ADPCMDeco_ip_axi_lite_module_inst_n_24,
      Q(10) => u_ADPCMDeco_ip_axi_lite_module_inst_n_25,
      Q(9) => u_ADPCMDeco_ip_axi_lite_module_inst_n_26,
      Q(8) => u_ADPCMDeco_ip_axi_lite_module_inst_n_27,
      Q(7) => u_ADPCMDeco_ip_axi_lite_module_inst_n_28,
      Q(6) => u_ADPCMDeco_ip_axi_lite_module_inst_n_29,
      Q(5) => u_ADPCMDeco_ip_axi_lite_module_inst_n_30,
      Q(4) => u_ADPCMDeco_ip_axi_lite_module_inst_n_31,
      Q(3) => u_ADPCMDeco_ip_axi_lite_module_inst_n_32,
      Q(2) => u_ADPCMDeco_ip_axi_lite_module_inst_n_33,
      Q(1) => u_ADPCMDeco_ip_axi_lite_module_inst_n_34,
      Q(0) => top_data_write(0),
      reset_in => reset_in,
      \wdata_reg[0]_0\ => u_ADPCMDeco_ip_axi_lite_module_inst_n_3,
      write_axi_enable => \^write_axi_enable\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_TLAST_OUT is
  port (
    AXI4_Stream_Master_TLAST : out STD_LOGIC;
    S : out STD_LOGIC_VECTOR ( 2 downto 0 );
    IPCORE_CLK : in STD_LOGIC;
    out_valid_reg_0 : in STD_LOGIC;
    AXI4_Stream_Master_TREADY : in STD_LOGIC;
    Push : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 7 downto 0 );
    tlast_size_value : in STD_LOGIC_VECTOR ( 7 downto 0 );
    In_rsvd : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_TLAST_OUT : entity is "ADPCMDeco_ip_fifo_TLAST_OUT";
end design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_TLAST_OUT;

architecture STRUCTURE of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_TLAST_OUT is
  signal \^axi4_stream_master_tlast\ : STD_LOGIC;
  signal Q_next : STD_LOGIC;
  signal Q_next_1 : STD_LOGIC;
  signal cache_data_reg_n_0 : STD_LOGIC;
  signal cache_valid : STD_LOGIC;
  signal cache_wr_en : STD_LOGIC;
  signal \fifo_back_indx[0]_i_1_n_0\ : STD_LOGIC;
  signal \fifo_back_indx[1]_i_1_n_0\ : STD_LOGIC;
  signal \fifo_back_indx_reg_n_0_[0]\ : STD_LOGIC;
  signal \fifo_back_indx_reg_n_0_[1]\ : STD_LOGIC;
  signal \fifo_front_indx[0]_i_1_n_0\ : STD_LOGIC;
  signal \fifo_front_indx[1]_i_1_n_0\ : STD_LOGIC;
  signal \fifo_front_indx_reg_n_0_[0]\ : STD_LOGIC;
  signal \fifo_front_indx_reg_n_0_[1]\ : STD_LOGIC;
  signal \fifo_pop__2\ : STD_LOGIC;
  signal fifo_read_enable : STD_LOGIC;
  signal \fifo_sample_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \fifo_sample_count[1]_i_1_n_0\ : STD_LOGIC;
  signal \fifo_sample_count[2]_i_1_n_0\ : STD_LOGIC;
  signal \fifo_sample_count_reg_n_0_[0]\ : STD_LOGIC;
  signal \fifo_sample_count_reg_n_0_[1]\ : STD_LOGIC;
  signal \fifo_sample_count_reg_n_0_[2]\ : STD_LOGIC;
  signal fifo_valid : STD_LOGIC;
  signal out_valid : STD_LOGIC;
  signal \out_valid_i_1__1_n_0\ : STD_LOGIC;
  signal out_wr_en : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_TLAST_OUT_classic_ram_singlebit_n_3 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_TLAST_OUT_classic_ram_singlebit_n_4 : STD_LOGIC;
  signal w_d1 : STD_LOGIC;
  signal w_d2 : STD_LOGIC;
  signal w_mux1 : STD_LOGIC;
  signal w_out : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of cache_data_i_2 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \cache_valid_i_1__1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \fifo_front_indx[0]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \fifo_front_indx[1]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \fifo_sample_count[1]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \fifo_sample_count[2]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \fifo_valid_i_1__1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \out_valid_i_1__1\ : label is "soft_lutpair1";
begin
  AXI4_Stream_Master_TLAST <= \^axi4_stream_master_tlast\;
Out_rsvd_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DDD0"
    )
        port map (
      I0 => out_valid,
      I1 => AXI4_Stream_Master_TREADY,
      I2 => cache_valid,
      I3 => fifo_valid,
      O => out_wr_en
    );
Out_rsvd_reg: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => u_ADPCMDeco_ip_fifo_TLAST_OUT_classic_ram_singlebit_n_4,
      Q => \^axi4_stream_master_tlast\
    );
cache_data_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A600"
    )
        port map (
      I0 => cache_valid,
      I1 => out_valid,
      I2 => AXI4_Stream_Master_TREADY,
      I3 => fifo_valid,
      O => cache_wr_en
    );
cache_data_reg: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => u_ADPCMDeco_ip_fifo_TLAST_OUT_classic_ram_singlebit_n_3,
      Q => cache_data_reg_n_0
    );
\cache_valid_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F220"
    )
        port map (
      I0 => out_valid,
      I1 => AXI4_Stream_Master_TREADY,
      I2 => cache_valid,
      I3 => fifo_valid,
      O => Q_next
    );
cache_valid_reg: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => Q_next,
      Q => cache_valid
    );
\fifo_back_indx[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"5575AA8A"
    )
        port map (
      I0 => Push,
      I1 => \fifo_sample_count_reg_n_0_[0]\,
      I2 => \fifo_sample_count_reg_n_0_[2]\,
      I3 => \fifo_sample_count_reg_n_0_[1]\,
      I4 => \fifo_back_indx_reg_n_0_[0]\,
      O => \fifo_back_indx[0]_i_1_n_0\
    );
\fifo_back_indx[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5575FFFFAA8A0000"
    )
        port map (
      I0 => Push,
      I1 => \fifo_sample_count_reg_n_0_[0]\,
      I2 => \fifo_sample_count_reg_n_0_[2]\,
      I3 => \fifo_sample_count_reg_n_0_[1]\,
      I4 => \fifo_back_indx_reg_n_0_[0]\,
      I5 => \fifo_back_indx_reg_n_0_[1]\,
      O => \fifo_back_indx[1]_i_1_n_0\
    );
\fifo_back_indx_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => \fifo_back_indx[0]_i_1_n_0\,
      Q => \fifo_back_indx_reg_n_0_[0]\
    );
\fifo_back_indx_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => \fifo_back_indx[1]_i_1_n_0\,
      Q => \fifo_back_indx_reg_n_0_[1]\
    );
\fifo_front_indx[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fifo_read_enable,
      I1 => \fifo_front_indx_reg_n_0_[0]\,
      O => \fifo_front_indx[0]_i_1_n_0\
    );
\fifo_front_indx[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \fifo_front_indx_reg_n_0_[0]\,
      I1 => fifo_read_enable,
      I2 => \fifo_front_indx_reg_n_0_[1]\,
      O => \fifo_front_indx[1]_i_1_n_0\
    );
\fifo_front_indx[1]_i_2__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7F7F7F7F7F7F7F00"
    )
        port map (
      I0 => cache_valid,
      I1 => out_valid,
      I2 => fifo_valid,
      I3 => \fifo_sample_count_reg_n_0_[1]\,
      I4 => \fifo_sample_count_reg_n_0_[0]\,
      I5 => \fifo_sample_count_reg_n_0_[2]\,
      O => fifo_read_enable
    );
\fifo_front_indx_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => \fifo_front_indx[0]_i_1_n_0\,
      Q => \fifo_front_indx_reg_n_0_[0]\
    );
\fifo_front_indx_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => \fifo_front_indx[1]_i_1_n_0\,
      Q => \fifo_front_indx_reg_n_0_[1]\
    );
\fifo_sample_count[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AA5567A8"
    )
        port map (
      I0 => \fifo_pop__2\,
      I1 => \fifo_sample_count_reg_n_0_[1]\,
      I2 => \fifo_sample_count_reg_n_0_[2]\,
      I3 => Push,
      I4 => \fifo_sample_count_reg_n_0_[0]\,
      O => \fifo_sample_count[0]_i_1_n_0\
    );
\fifo_sample_count[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EE307788"
    )
        port map (
      I0 => Push,
      I1 => \fifo_sample_count_reg_n_0_[0]\,
      I2 => \fifo_sample_count_reg_n_0_[2]\,
      I3 => \fifo_sample_count_reg_n_0_[1]\,
      I4 => \fifo_pop__2\,
      O => \fifo_sample_count[1]_i_1_n_0\
    );
\fifo_sample_count[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0C078F0"
    )
        port map (
      I0 => Push,
      I1 => \fifo_sample_count_reg_n_0_[0]\,
      I2 => \fifo_sample_count_reg_n_0_[2]\,
      I3 => \fifo_sample_count_reg_n_0_[1]\,
      I4 => \fifo_pop__2\,
      O => \fifo_sample_count[2]_i_1_n_0\
    );
\fifo_sample_count[2]_i_2__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FEFEFEFEFEFEFE"
    )
        port map (
      I0 => \fifo_sample_count_reg_n_0_[1]\,
      I1 => \fifo_sample_count_reg_n_0_[0]\,
      I2 => \fifo_sample_count_reg_n_0_[2]\,
      I3 => fifo_valid,
      I4 => out_valid,
      I5 => cache_valid,
      O => \fifo_pop__2\
    );
\fifo_sample_count_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => \fifo_sample_count[0]_i_1_n_0\,
      Q => \fifo_sample_count_reg_n_0_[0]\
    );
\fifo_sample_count_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => \fifo_sample_count[1]_i_1_n_0\,
      Q => \fifo_sample_count_reg_n_0_[1]\
    );
\fifo_sample_count_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => \fifo_sample_count[2]_i_1_n_0\,
      Q => \fifo_sample_count_reg_n_0_[2]\
    );
\fifo_valid_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAEAAAAA"
    )
        port map (
      I0 => \fifo_pop__2\,
      I1 => fifo_valid,
      I2 => cache_valid,
      I3 => AXI4_Stream_Master_TREADY,
      I4 => out_valid,
      O => Q_next_1
    );
fifo_valid_reg: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => Q_next_1,
      Q => fifo_valid
    );
\out_valid_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EEFE"
    )
        port map (
      I0 => fifo_valid,
      I1 => cache_valid,
      I2 => out_valid,
      I3 => AXI4_Stream_Master_TREADY,
      O => \out_valid_i_1__1_n_0\
    );
out_valid_reg: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => \out_valid_i_1__1_n_0\,
      Q => out_valid
    );
u_ADPCMDeco_ip_fifo_TLAST_OUT_classic_ram_singlebit: entity work.design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_singlebit
     port map (
      AXI4_Stream_Master_TLAST => \^axi4_stream_master_tlast\,
      IPCORE_CLK => IPCORE_CLK,
      In_rsvd => In_rsvd,
      Push => Push,
      Q(7 downto 0) => Q(7 downto 0),
      S(2 downto 0) => S(2 downto 0),
      cache_data_reg => u_ADPCMDeco_ip_fifo_TLAST_OUT_classic_ram_singlebit_n_4,
      cache_data_reg_0 => cache_data_reg_n_0,
      cache_valid => cache_valid,
      cache_wr_en => cache_wr_en,
      data_int_reg_0 => u_ADPCMDeco_ip_fifo_TLAST_OUT_classic_ram_singlebit_n_3,
      data_int_reg_1 => \fifo_sample_count_reg_n_0_[0]\,
      data_int_reg_2 => \fifo_sample_count_reg_n_0_[2]\,
      data_int_reg_3 => \fifo_sample_count_reg_n_0_[1]\,
      out_wr_en => out_wr_en,
      rd_addr(1) => \fifo_front_indx_reg_n_0_[1]\,
      rd_addr(0) => \fifo_front_indx_reg_n_0_[0]\,
      tlast_size_value(7 downto 0) => tlast_size_value(7 downto 0),
      w_d1 => w_d1,
      w_d2 => w_d2,
      w_out => w_out,
      wr_addr(1) => \fifo_back_indx_reg_n_0_[1]\,
      wr_addr(0) => \fifo_back_indx_reg_n_0_[0]\
    );
\w_d1_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7F7F7F7F7F7F7F00"
    )
        port map (
      I0 => cache_valid,
      I1 => out_valid,
      I2 => fifo_valid,
      I3 => \fifo_sample_count_reg_n_0_[2]\,
      I4 => \fifo_sample_count_reg_n_0_[0]\,
      I5 => \fifo_sample_count_reg_n_0_[1]\,
      O => w_mux1
    );
w_d1_reg: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => w_mux1,
      Q => w_d1
    );
w_d2_reg: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => w_out,
      Q => w_d2
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_data is
  port (
    S : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Q : out STD_LOGIC_VECTOR ( 11 downto 0 );
    \Out_tmp_reg[7]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \Out_tmp_reg[3]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    A : out STD_LOGIC_VECTOR ( 1 downto 0 );
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    In_rsvd : out STD_LOGIC;
    Push : out STD_LOGIC;
    AXI4_Stream_Slave_TREADY : out STD_LOGIC;
    data_reg_axi_enable_1_1_reg : out STD_LOGIC_VECTOR ( 0 to 0 );
    \delayMatch_reg_reg[1]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    IPCORE_CLK : in STD_LOGIC;
    out_valid_reg_0 : in STD_LOGIC;
    \Sum1_out1_carry__1\ : in STD_LOGIC_VECTOR ( 11 downto 0 );
    AXI4_Stream_Slave_TVALID : in STD_LOGIC;
    Product1_out1 : in STD_LOGIC;
    Product1_out1_0 : in STD_LOGIC;
    O : in STD_LOGIC_VECTOR ( 1 downto 0 );
    auto_ready_dut_enb : in STD_LOGIC;
    write_axi_enable : in STD_LOGIC;
    stateControl_2 : in STD_LOGIC;
    CO : in STD_LOGIC_VECTOR ( 0 to 0 );
    Product1_out1_1 : in STD_LOGIC_VECTOR ( 0 to 0 );
    AXI4_Stream_Slave_TDATA : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_data : entity is "ADPCMDeco_ip_fifo_data";
end design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_data;

architecture STRUCTURE of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_data is
  signal Product1_out1_i_22_n_3 : STD_LOGIC;
  signal \^q\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal Q_next : STD_LOGIC;
  signal Q_next_1 : STD_LOGIC;
  signal Q_next_2 : STD_LOGIC;
  signal cache_data : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal cache_valid : STD_LOGIC;
  signal cache_wr_en : STD_LOGIC;
  signal data_int : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal data_out_next : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \fifo_back_indx[0]_i_1__1_n_0\ : STD_LOGIC;
  signal \fifo_back_indx[1]_i_1__1_n_0\ : STD_LOGIC;
  signal \fifo_front_indx[0]_i_1_n_0\ : STD_LOGIC;
  signal \fifo_front_indx[1]_i_1_n_0\ : STD_LOGIC;
  signal \fifo_pop__2\ : STD_LOGIC;
  signal fifo_read_enable : STD_LOGIC;
  signal \fifo_sample_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \fifo_sample_count[1]_i_1_n_0\ : STD_LOGIC;
  signal \fifo_sample_count[2]_i_1_n_0\ : STD_LOGIC;
  signal \fifo_sample_count_reg_n_0_[0]\ : STD_LOGIC;
  signal \fifo_sample_count_reg_n_0_[1]\ : STD_LOGIC;
  signal \fifo_sample_count_reg_n_0_[2]\ : STD_LOGIC;
  signal fifo_valid : STD_LOGIC;
  signal out_valid : STD_LOGIC;
  signal out_wr_en : STD_LOGIC;
  signal rd_addr : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal w_d1 : STD_LOGIC;
  signal w_d2 : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal w_mux1 : STD_LOGIC;
  signal w_out : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal wr_addr : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_Product1_out1_i_22_CO_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal NLW_Product1_out1_i_22_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of AXI4_Stream_Slave_TREADY_INST_0 : label is "soft_lutpair69";
  attribute SOFT_HLUTNM of \Delay_out1[31]_i_1\ : label is "soft_lutpair72";
  attribute SOFT_HLUTNM of cache_valid_i_1 : label is "soft_lutpair70";
  attribute SOFT_HLUTNM of \fifo_back_indx[0]_i_1__1\ : label is "soft_lutpair69";
  attribute SOFT_HLUTNM of \fifo_front_indx[0]_i_1\ : label is "soft_lutpair73";
  attribute SOFT_HLUTNM of \fifo_front_indx[1]_i_1\ : label is "soft_lutpair73";
  attribute SOFT_HLUTNM of \fifo_sample_count[1]_i_1\ : label is "soft_lutpair71";
  attribute SOFT_HLUTNM of \fifo_sample_count[2]_i_1\ : label is "soft_lutpair71";
  attribute SOFT_HLUTNM of \fifo_sample_count[2]_i_2\ : label is "soft_lutpair72";
  attribute SOFT_HLUTNM of fifo_valid_i_1 : label is "soft_lutpair70";
begin
  Q(11 downto 0) <= \^q\(11 downto 0);
AXI4_Stream_Slave_TREADY_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FB"
    )
        port map (
      I0 => \fifo_sample_count_reg_n_0_[1]\,
      I1 => \fifo_sample_count_reg_n_0_[2]\,
      I2 => \fifo_sample_count_reg_n_0_[0]\,
      O => AXI4_Stream_Slave_TREADY
    );
\Delay_out1[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => out_valid,
      I1 => auto_ready_dut_enb,
      I2 => write_axi_enable,
      I3 => stateControl_2,
      O => E(0)
    );
\Out_tmp[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DDD0"
    )
        port map (
      I0 => out_valid,
      I1 => auto_ready_dut_enb,
      I2 => cache_valid,
      I3 => fifo_valid,
      O => out_wr_en
    );
\Out_tmp_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => out_valid_reg_0,
      D => data_out_next(0),
      Q => \^q\(0)
    );
\Out_tmp_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => out_valid_reg_0,
      D => data_out_next(10),
      Q => \^q\(10)
    );
\Out_tmp_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => out_valid_reg_0,
      D => data_out_next(11),
      Q => \^q\(11)
    );
\Out_tmp_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => out_valid_reg_0,
      D => data_out_next(1),
      Q => \^q\(1)
    );
\Out_tmp_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => out_valid_reg_0,
      D => data_out_next(2),
      Q => \^q\(2)
    );
\Out_tmp_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => out_valid_reg_0,
      D => data_out_next(3),
      Q => \^q\(3)
    );
\Out_tmp_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => out_valid_reg_0,
      D => data_out_next(4),
      Q => \^q\(4)
    );
\Out_tmp_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => out_valid_reg_0,
      D => data_out_next(5),
      Q => \^q\(5)
    );
\Out_tmp_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => out_valid_reg_0,
      D => data_out_next(6),
      Q => \^q\(6)
    );
\Out_tmp_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => out_valid_reg_0,
      D => data_out_next(7),
      Q => \^q\(7)
    );
\Out_tmp_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => out_valid_reg_0,
      D => data_out_next(8),
      Q => \^q\(8)
    );
\Out_tmp_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => out_valid_reg_0,
      D => data_out_next(9),
      Q => \^q\(9)
    );
Product1_out1_i_18: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000020"
    )
        port map (
      I0 => Product1_out1,
      I1 => Product1_out1_0,
      I2 => Product1_out1_i_22_n_3,
      I3 => O(0),
      I4 => O(1),
      O => A(1)
    );
Product1_out1_i_19: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFDF"
    )
        port map (
      I0 => Product1_out1,
      I1 => Product1_out1_0,
      I2 => Product1_out1_i_22_n_3,
      I3 => O(0),
      I4 => O(1),
      O => A(0)
    );
Product1_out1_i_22: unisim.vcomponents.CARRY4
     port map (
      CI => Product1_out1_1(0),
      CO(3 downto 1) => NLW_Product1_out1_i_22_CO_UNCONNECTED(3 downto 1),
      CO(0) => Product1_out1_i_22_n_3,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => NLW_Product1_out1_i_22_O_UNCONNECTED(3 downto 0),
      S(3 downto 0) => B"0001"
    );
\Sum1_out1_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(7),
      I1 => \Sum1_out1_carry__1\(7),
      O => \Out_tmp_reg[7]_0\(3)
    );
\Sum1_out1_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(6),
      I1 => \Sum1_out1_carry__1\(6),
      O => \Out_tmp_reg[7]_0\(2)
    );
\Sum1_out1_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(5),
      I1 => \Sum1_out1_carry__1\(5),
      O => \Out_tmp_reg[7]_0\(1)
    );
\Sum1_out1_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(4),
      I1 => \Sum1_out1_carry__1\(4),
      O => \Out_tmp_reg[7]_0\(0)
    );
\Sum1_out1_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(11),
      I1 => \Sum1_out1_carry__1\(11),
      O => S(3)
    );
\Sum1_out1_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(10),
      I1 => \Sum1_out1_carry__1\(10),
      O => S(2)
    );
\Sum1_out1_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(9),
      I1 => \Sum1_out1_carry__1\(9),
      O => S(1)
    );
\Sum1_out1_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(8),
      I1 => \Sum1_out1_carry__1\(8),
      O => S(0)
    );
Sum1_out1_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(3),
      I1 => \Sum1_out1_carry__1\(3),
      O => \Out_tmp_reg[3]_0\(3)
    );
Sum1_out1_carry_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(2),
      I1 => \Sum1_out1_carry__1\(2),
      O => \Out_tmp_reg[3]_0\(2)
    );
Sum1_out1_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(1),
      I1 => \Sum1_out1_carry__1\(1),
      O => \Out_tmp_reg[3]_0\(1)
    );
Sum1_out1_carry_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(0),
      I1 => \Sum1_out1_carry__1\(0),
      O => \Out_tmp_reg[3]_0\(0)
    );
\cache_data[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A600"
    )
        port map (
      I0 => cache_valid,
      I1 => out_valid,
      I2 => auto_ready_dut_enb,
      I3 => fifo_valid,
      O => cache_wr_en
    );
\cache_data_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => out_valid_reg_0,
      D => w_out(0),
      Q => cache_data(0)
    );
\cache_data_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => out_valid_reg_0,
      D => w_out(10),
      Q => cache_data(10)
    );
\cache_data_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => out_valid_reg_0,
      D => w_out(11),
      Q => cache_data(11)
    );
\cache_data_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => out_valid_reg_0,
      D => w_out(1),
      Q => cache_data(1)
    );
\cache_data_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => out_valid_reg_0,
      D => w_out(2),
      Q => cache_data(2)
    );
\cache_data_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => out_valid_reg_0,
      D => w_out(3),
      Q => cache_data(3)
    );
\cache_data_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => out_valid_reg_0,
      D => w_out(4),
      Q => cache_data(4)
    );
\cache_data_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => out_valid_reg_0,
      D => w_out(5),
      Q => cache_data(5)
    );
\cache_data_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => out_valid_reg_0,
      D => w_out(6),
      Q => cache_data(6)
    );
\cache_data_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => out_valid_reg_0,
      D => w_out(7),
      Q => cache_data(7)
    );
\cache_data_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => out_valid_reg_0,
      D => w_out(8),
      Q => cache_data(8)
    );
\cache_data_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => out_valid_reg_0,
      D => w_out(9),
      Q => cache_data(9)
    );
cache_valid_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F220"
    )
        port map (
      I0 => out_valid,
      I1 => auto_ready_dut_enb,
      I2 => cache_valid,
      I3 => fifo_valid,
      O => Q_next
    );
cache_valid_reg: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => Q_next,
      Q => cache_valid
    );
\fifo_back_indx[0]_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"5575AA8A"
    )
        port map (
      I0 => AXI4_Stream_Slave_TVALID,
      I1 => \fifo_sample_count_reg_n_0_[0]\,
      I2 => \fifo_sample_count_reg_n_0_[2]\,
      I3 => \fifo_sample_count_reg_n_0_[1]\,
      I4 => wr_addr(0),
      O => \fifo_back_indx[0]_i_1__1_n_0\
    );
\fifo_back_indx[1]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5575FFFFAA8A0000"
    )
        port map (
      I0 => AXI4_Stream_Slave_TVALID,
      I1 => \fifo_sample_count_reg_n_0_[0]\,
      I2 => \fifo_sample_count_reg_n_0_[2]\,
      I3 => \fifo_sample_count_reg_n_0_[1]\,
      I4 => wr_addr(0),
      I5 => wr_addr(1),
      O => \fifo_back_indx[1]_i_1__1_n_0\
    );
\fifo_back_indx_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => \fifo_back_indx[0]_i_1__1_n_0\,
      Q => wr_addr(0)
    );
\fifo_back_indx_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => \fifo_back_indx[1]_i_1__1_n_0\,
      Q => wr_addr(1)
    );
\fifo_front_indx[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fifo_read_enable,
      I1 => rd_addr(0),
      O => \fifo_front_indx[0]_i_1_n_0\
    );
\fifo_front_indx[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => rd_addr(0),
      I1 => fifo_read_enable,
      I2 => rd_addr(1),
      O => \fifo_front_indx[1]_i_1_n_0\
    );
\fifo_front_indx[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7F7F7F7F7F7F7F00"
    )
        port map (
      I0 => cache_valid,
      I1 => out_valid,
      I2 => fifo_valid,
      I3 => \fifo_sample_count_reg_n_0_[1]\,
      I4 => \fifo_sample_count_reg_n_0_[0]\,
      I5 => \fifo_sample_count_reg_n_0_[2]\,
      O => fifo_read_enable
    );
\fifo_front_indx_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => \fifo_front_indx[0]_i_1_n_0\,
      Q => rd_addr(0)
    );
\fifo_front_indx_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => \fifo_front_indx[1]_i_1_n_0\,
      Q => rd_addr(1)
    );
\fifo_sample_count[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AA5567A8"
    )
        port map (
      I0 => \fifo_pop__2\,
      I1 => \fifo_sample_count_reg_n_0_[1]\,
      I2 => \fifo_sample_count_reg_n_0_[2]\,
      I3 => AXI4_Stream_Slave_TVALID,
      I4 => \fifo_sample_count_reg_n_0_[0]\,
      O => \fifo_sample_count[0]_i_1_n_0\
    );
\fifo_sample_count[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EE307788"
    )
        port map (
      I0 => AXI4_Stream_Slave_TVALID,
      I1 => \fifo_sample_count_reg_n_0_[0]\,
      I2 => \fifo_sample_count_reg_n_0_[2]\,
      I3 => \fifo_sample_count_reg_n_0_[1]\,
      I4 => \fifo_pop__2\,
      O => \fifo_sample_count[1]_i_1_n_0\
    );
\fifo_sample_count[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0C078F0"
    )
        port map (
      I0 => AXI4_Stream_Slave_TVALID,
      I1 => \fifo_sample_count_reg_n_0_[0]\,
      I2 => \fifo_sample_count_reg_n_0_[2]\,
      I3 => \fifo_sample_count_reg_n_0_[1]\,
      I4 => \fifo_pop__2\,
      O => \fifo_sample_count[2]_i_1_n_0\
    );
\fifo_sample_count[2]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => write_axi_enable,
      I1 => auto_ready_dut_enb,
      I2 => out_valid,
      I3 => stateControl_2,
      O => Push
    );
\fifo_sample_count[2]_i_2__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FEFEFEFEFEFEFE"
    )
        port map (
      I0 => \fifo_sample_count_reg_n_0_[1]\,
      I1 => \fifo_sample_count_reg_n_0_[0]\,
      I2 => \fifo_sample_count_reg_n_0_[2]\,
      I3 => fifo_valid,
      I4 => out_valid,
      I5 => cache_valid,
      O => \fifo_pop__2\
    );
\fifo_sample_count_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => \fifo_sample_count[0]_i_1_n_0\,
      Q => \fifo_sample_count_reg_n_0_[0]\
    );
\fifo_sample_count_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => \fifo_sample_count[1]_i_1_n_0\,
      Q => \fifo_sample_count_reg_n_0_[1]\
    );
\fifo_sample_count_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => \fifo_sample_count[2]_i_1_n_0\,
      Q => \fifo_sample_count_reg_n_0_[2]\
    );
fifo_valid_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAEAAAAA"
    )
        port map (
      I0 => \fifo_pop__2\,
      I1 => fifo_valid,
      I2 => cache_valid,
      I3 => auto_ready_dut_enb,
      I4 => out_valid,
      O => Q_next_1
    );
fifo_valid_reg: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => Q_next_1,
      Q => fifo_valid
    );
\in_rsvd_1[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => write_axi_enable,
      I1 => auto_ready_dut_enb,
      I2 => out_valid,
      O => data_reg_axi_enable_1_1_reg(0)
    );
out_valid_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EFEE"
    )
        port map (
      I0 => fifo_valid,
      I1 => cache_valid,
      I2 => auto_ready_dut_enb,
      I3 => out_valid,
      O => Q_next_2
    );
out_valid_reg: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => Q_next_2,
      Q => out_valid
    );
ram_reg_0_3_0_0_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => stateControl_2,
      I1 => out_valid,
      I2 => auto_ready_dut_enb,
      I3 => write_axi_enable,
      I4 => CO(0),
      O => In_rsvd
    );
\tlast_counter_out[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => stateControl_2,
      I1 => out_valid,
      I2 => auto_ready_dut_enb,
      I3 => write_axi_enable,
      O => \delayMatch_reg_reg[1]\(0)
    );
u_ADPCMDeco_ip_fifo_data_classic_ram: entity work.design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_generic
     port map (
      ADDRA(1 downto 0) => rd_addr(1 downto 0),
      AXI4_Stream_Slave_TDATA(11 downto 0) => AXI4_Stream_Slave_TDATA(11 downto 0),
      AXI4_Stream_Slave_TVALID => AXI4_Stream_Slave_TVALID,
      D(11 downto 0) => data_out_next(11 downto 0),
      IPCORE_CLK => IPCORE_CLK,
      \Out_tmp_reg[11]\(11 downto 0) => w_d2(11 downto 0),
      Q(11 downto 0) => cache_data(11 downto 0),
      cache_valid => cache_valid,
      \data_int_reg[11]_0\(11 downto 0) => data_int(11 downto 0),
      \data_int_reg[11]_1\(11 downto 0) => w_out(11 downto 0),
      \data_int_reg[1]_0\ => \fifo_sample_count_reg_n_0_[0]\,
      \data_int_reg[1]_1\ => \fifo_sample_count_reg_n_0_[2]\,
      \data_int_reg[1]_2\ => \fifo_sample_count_reg_n_0_[1]\,
      w_d1 => w_d1,
      wr_addr(1 downto 0) => wr_addr(1 downto 0)
    );
w_d1_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7F7F7F7F7F7F7F00"
    )
        port map (
      I0 => cache_valid,
      I1 => out_valid,
      I2 => fifo_valid,
      I3 => \fifo_sample_count_reg_n_0_[2]\,
      I4 => \fifo_sample_count_reg_n_0_[0]\,
      I5 => \fifo_sample_count_reg_n_0_[1]\,
      O => w_mux1
    );
w_d1_reg: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg_0,
      D => w_mux1,
      Q => w_d1
    );
\w_d2_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => out_valid_reg_0,
      D => data_int(0),
      Q => w_d2(0)
    );
\w_d2_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => out_valid_reg_0,
      D => data_int(10),
      Q => w_d2(10)
    );
\w_d2_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => out_valid_reg_0,
      D => data_int(11),
      Q => w_d2(11)
    );
\w_d2_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => out_valid_reg_0,
      D => data_int(1),
      Q => w_d2(1)
    );
\w_d2_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => out_valid_reg_0,
      D => data_int(2),
      Q => w_d2(2)
    );
\w_d2_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => out_valid_reg_0,
      D => data_int(3),
      Q => w_d2(3)
    );
\w_d2_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => out_valid_reg_0,
      D => data_int(4),
      Q => w_d2(4)
    );
\w_d2_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => out_valid_reg_0,
      D => data_int(5),
      Q => w_d2(5)
    );
\w_d2_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => out_valid_reg_0,
      D => data_int(6),
      Q => w_d2(6)
    );
\w_d2_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => out_valid_reg_0,
      D => data_int(7),
      Q => w_d2(7)
    );
\w_d2_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => out_valid_reg_0,
      D => data_int(8),
      Q => w_d2(8)
    );
\w_d2_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => out_valid_reg_0,
      D => data_int(9),
      Q => w_d2(9)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_data_OUT is
  port (
    out_valid_reg_0 : out STD_LOGIC;
    auto_ready : out STD_LOGIC;
    AXI4_Stream_Master_TDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    IPCORE_CLK : in STD_LOGIC;
    \fifo_sample_count_reg[2]_0\ : in STD_LOGIC;
    Push : in STD_LOGIC;
    AXI4_Stream_Master_TREADY : in STD_LOGIC;
    wr_din : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_data_OUT : entity is "ADPCMDeco_ip_fifo_data_OUT";
end design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_data_OUT;

architecture STRUCTURE of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_data_OUT is
  signal Q_next : STD_LOGIC;
  signal Q_next_1 : STD_LOGIC;
  signal Q_next_2 : STD_LOGIC;
  signal \cache_data_reg_n_0_[0]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[10]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[11]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[12]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[13]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[14]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[15]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[16]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[17]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[18]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[19]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[1]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[20]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[21]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[22]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[23]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[24]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[25]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[26]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[27]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[28]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[29]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[2]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[30]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[31]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[3]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[4]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[5]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[6]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[7]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[8]\ : STD_LOGIC;
  signal \cache_data_reg_n_0_[9]\ : STD_LOGIC;
  signal cache_valid : STD_LOGIC;
  signal cache_wr_en : STD_LOGIC;
  signal \fifo_back_indx[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \fifo_back_indx[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \fifo_back_indx_reg_n_0_[0]\ : STD_LOGIC;
  signal \fifo_back_indx_reg_n_0_[1]\ : STD_LOGIC;
  signal \fifo_front_indx[0]_i_1_n_0\ : STD_LOGIC;
  signal \fifo_front_indx[1]_i_1_n_0\ : STD_LOGIC;
  signal \fifo_front_indx_reg_n_0_[0]\ : STD_LOGIC;
  signal \fifo_front_indx_reg_n_0_[1]\ : STD_LOGIC;
  signal \fifo_pop__2\ : STD_LOGIC;
  signal fifo_read_enable : STD_LOGIC;
  signal \fifo_sample_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \fifo_sample_count[1]_i_1_n_0\ : STD_LOGIC;
  signal \fifo_sample_count[2]_i_1_n_0\ : STD_LOGIC;
  signal \fifo_sample_count_reg_n_0_[0]\ : STD_LOGIC;
  signal \fifo_sample_count_reg_n_0_[1]\ : STD_LOGIC;
  signal \fifo_sample_count_reg_n_0_[2]\ : STD_LOGIC;
  signal fifo_valid : STD_LOGIC;
  signal \^out_valid_reg_0\ : STD_LOGIC;
  signal out_wr_en : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_0 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_1 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_10 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_11 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_12 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_13 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_14 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_15 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_16 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_17 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_18 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_19 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_2 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_20 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_21 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_22 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_23 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_24 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_25 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_26 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_27 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_28 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_29 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_3 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_30 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_31 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_32 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_33 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_34 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_35 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_36 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_37 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_38 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_39 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_4 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_40 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_41 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_42 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_43 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_44 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_45 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_46 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_47 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_48 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_49 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_5 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_50 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_51 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_52 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_53 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_54 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_55 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_56 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_57 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_58 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_59 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_6 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_60 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_61 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_62 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_63 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_64 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_65 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_66 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_67 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_68 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_69 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_7 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_70 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_71 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_72 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_73 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_74 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_75 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_76 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_77 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_78 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_79 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_8 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_80 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_81 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_82 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_83 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_84 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_85 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_86 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_87 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_88 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_89 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_9 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_90 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_91 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_92 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_93 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_94 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_95 : STD_LOGIC;
  signal w_d1 : STD_LOGIC;
  signal \w_d2_reg_n_0_[0]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[10]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[11]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[12]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[13]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[14]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[15]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[16]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[17]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[18]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[19]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[1]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[20]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[21]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[22]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[23]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[24]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[25]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[26]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[27]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[28]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[29]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[2]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[30]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[31]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[3]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[4]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[5]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[6]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[7]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[8]\ : STD_LOGIC;
  signal \w_d2_reg_n_0_[9]\ : STD_LOGIC;
  signal w_mux1 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \cache_valid_i_1__0\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \fifo_back_indx[0]_i_1__0\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \fifo_front_indx[0]_i_1\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \fifo_front_indx[1]_i_1\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of fifo_rd_ack_i_1 : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \fifo_sample_count[0]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \fifo_sample_count[1]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \fifo_valid_i_1__0\ : label is "soft_lutpair39";
begin
  out_valid_reg_0 <= \^out_valid_reg_0\;
\Out_tmp[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DDD0"
    )
        port map (
      I0 => \^out_valid_reg_0\,
      I1 => AXI4_Stream_Master_TREADY,
      I2 => cache_valid,
      I3 => fifo_valid,
      O => out_wr_en
    );
\Out_tmp_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_31,
      Q => AXI4_Stream_Master_TDATA(0)
    );
\Out_tmp_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_21,
      Q => AXI4_Stream_Master_TDATA(10)
    );
\Out_tmp_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_20,
      Q => AXI4_Stream_Master_TDATA(11)
    );
\Out_tmp_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_19,
      Q => AXI4_Stream_Master_TDATA(12)
    );
\Out_tmp_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_18,
      Q => AXI4_Stream_Master_TDATA(13)
    );
\Out_tmp_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_17,
      Q => AXI4_Stream_Master_TDATA(14)
    );
\Out_tmp_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_16,
      Q => AXI4_Stream_Master_TDATA(15)
    );
\Out_tmp_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_15,
      Q => AXI4_Stream_Master_TDATA(16)
    );
\Out_tmp_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_14,
      Q => AXI4_Stream_Master_TDATA(17)
    );
\Out_tmp_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_13,
      Q => AXI4_Stream_Master_TDATA(18)
    );
\Out_tmp_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_12,
      Q => AXI4_Stream_Master_TDATA(19)
    );
\Out_tmp_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_30,
      Q => AXI4_Stream_Master_TDATA(1)
    );
\Out_tmp_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_11,
      Q => AXI4_Stream_Master_TDATA(20)
    );
\Out_tmp_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_10,
      Q => AXI4_Stream_Master_TDATA(21)
    );
\Out_tmp_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_9,
      Q => AXI4_Stream_Master_TDATA(22)
    );
\Out_tmp_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_8,
      Q => AXI4_Stream_Master_TDATA(23)
    );
\Out_tmp_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_7,
      Q => AXI4_Stream_Master_TDATA(24)
    );
\Out_tmp_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_6,
      Q => AXI4_Stream_Master_TDATA(25)
    );
\Out_tmp_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_5,
      Q => AXI4_Stream_Master_TDATA(26)
    );
\Out_tmp_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_4,
      Q => AXI4_Stream_Master_TDATA(27)
    );
\Out_tmp_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_3,
      Q => AXI4_Stream_Master_TDATA(28)
    );
\Out_tmp_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_2,
      Q => AXI4_Stream_Master_TDATA(29)
    );
\Out_tmp_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_29,
      Q => AXI4_Stream_Master_TDATA(2)
    );
\Out_tmp_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_1,
      Q => AXI4_Stream_Master_TDATA(30)
    );
\Out_tmp_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_0,
      Q => AXI4_Stream_Master_TDATA(31)
    );
\Out_tmp_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_28,
      Q => AXI4_Stream_Master_TDATA(3)
    );
\Out_tmp_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_27,
      Q => AXI4_Stream_Master_TDATA(4)
    );
\Out_tmp_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_26,
      Q => AXI4_Stream_Master_TDATA(5)
    );
\Out_tmp_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_25,
      Q => AXI4_Stream_Master_TDATA(6)
    );
\Out_tmp_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_24,
      Q => AXI4_Stream_Master_TDATA(7)
    );
\Out_tmp_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_23,
      Q => AXI4_Stream_Master_TDATA(8)
    );
\Out_tmp_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => out_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_22,
      Q => AXI4_Stream_Master_TDATA(9)
    );
\cache_data[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A600"
    )
        port map (
      I0 => cache_valid,
      I1 => \^out_valid_reg_0\,
      I2 => AXI4_Stream_Master_TREADY,
      I3 => fifo_valid,
      O => cache_wr_en
    );
\cache_data_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_95,
      Q => \cache_data_reg_n_0_[0]\
    );
\cache_data_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_85,
      Q => \cache_data_reg_n_0_[10]\
    );
\cache_data_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_84,
      Q => \cache_data_reg_n_0_[11]\
    );
\cache_data_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_83,
      Q => \cache_data_reg_n_0_[12]\
    );
\cache_data_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_82,
      Q => \cache_data_reg_n_0_[13]\
    );
\cache_data_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_81,
      Q => \cache_data_reg_n_0_[14]\
    );
\cache_data_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_80,
      Q => \cache_data_reg_n_0_[15]\
    );
\cache_data_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_79,
      Q => \cache_data_reg_n_0_[16]\
    );
\cache_data_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_78,
      Q => \cache_data_reg_n_0_[17]\
    );
\cache_data_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_77,
      Q => \cache_data_reg_n_0_[18]\
    );
\cache_data_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_76,
      Q => \cache_data_reg_n_0_[19]\
    );
\cache_data_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_94,
      Q => \cache_data_reg_n_0_[1]\
    );
\cache_data_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_75,
      Q => \cache_data_reg_n_0_[20]\
    );
\cache_data_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_74,
      Q => \cache_data_reg_n_0_[21]\
    );
\cache_data_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_73,
      Q => \cache_data_reg_n_0_[22]\
    );
\cache_data_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_72,
      Q => \cache_data_reg_n_0_[23]\
    );
\cache_data_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_71,
      Q => \cache_data_reg_n_0_[24]\
    );
\cache_data_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_70,
      Q => \cache_data_reg_n_0_[25]\
    );
\cache_data_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_69,
      Q => \cache_data_reg_n_0_[26]\
    );
\cache_data_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_68,
      Q => \cache_data_reg_n_0_[27]\
    );
\cache_data_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_67,
      Q => \cache_data_reg_n_0_[28]\
    );
\cache_data_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_66,
      Q => \cache_data_reg_n_0_[29]\
    );
\cache_data_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_93,
      Q => \cache_data_reg_n_0_[2]\
    );
\cache_data_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_65,
      Q => \cache_data_reg_n_0_[30]\
    );
\cache_data_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_64,
      Q => \cache_data_reg_n_0_[31]\
    );
\cache_data_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_92,
      Q => \cache_data_reg_n_0_[3]\
    );
\cache_data_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_91,
      Q => \cache_data_reg_n_0_[4]\
    );
\cache_data_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_90,
      Q => \cache_data_reg_n_0_[5]\
    );
\cache_data_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_89,
      Q => \cache_data_reg_n_0_[6]\
    );
\cache_data_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_88,
      Q => \cache_data_reg_n_0_[7]\
    );
\cache_data_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_87,
      Q => \cache_data_reg_n_0_[8]\
    );
\cache_data_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => cache_wr_en,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_86,
      Q => \cache_data_reg_n_0_[9]\
    );
\cache_valid_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F220"
    )
        port map (
      I0 => \^out_valid_reg_0\,
      I1 => AXI4_Stream_Master_TREADY,
      I2 => cache_valid,
      I3 => fifo_valid,
      O => Q_next
    );
cache_valid_reg: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => \fifo_sample_count_reg[2]_0\,
      D => Q_next,
      Q => cache_valid
    );
\fifo_back_indx[0]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"5575AA8A"
    )
        port map (
      I0 => Push,
      I1 => \fifo_sample_count_reg_n_0_[0]\,
      I2 => \fifo_sample_count_reg_n_0_[2]\,
      I3 => \fifo_sample_count_reg_n_0_[1]\,
      I4 => \fifo_back_indx_reg_n_0_[0]\,
      O => \fifo_back_indx[0]_i_1__0_n_0\
    );
\fifo_back_indx[1]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5575FFFFAA8A0000"
    )
        port map (
      I0 => Push,
      I1 => \fifo_sample_count_reg_n_0_[0]\,
      I2 => \fifo_sample_count_reg_n_0_[2]\,
      I3 => \fifo_sample_count_reg_n_0_[1]\,
      I4 => \fifo_back_indx_reg_n_0_[0]\,
      I5 => \fifo_back_indx_reg_n_0_[1]\,
      O => \fifo_back_indx[1]_i_1__0_n_0\
    );
\fifo_back_indx_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => \fifo_sample_count_reg[2]_0\,
      D => \fifo_back_indx[0]_i_1__0_n_0\,
      Q => \fifo_back_indx_reg_n_0_[0]\
    );
\fifo_back_indx_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => \fifo_sample_count_reg[2]_0\,
      D => \fifo_back_indx[1]_i_1__0_n_0\,
      Q => \fifo_back_indx_reg_n_0_[1]\
    );
\fifo_front_indx[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fifo_read_enable,
      I1 => \fifo_front_indx_reg_n_0_[0]\,
      O => \fifo_front_indx[0]_i_1_n_0\
    );
\fifo_front_indx[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \fifo_front_indx_reg_n_0_[0]\,
      I1 => fifo_read_enable,
      I2 => \fifo_front_indx_reg_n_0_[1]\,
      O => \fifo_front_indx[1]_i_1_n_0\
    );
\fifo_front_indx_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => \fifo_sample_count_reg[2]_0\,
      D => \fifo_front_indx[0]_i_1_n_0\,
      Q => \fifo_front_indx_reg_n_0_[0]\
    );
\fifo_front_indx_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => \fifo_sample_count_reg[2]_0\,
      D => \fifo_front_indx[1]_i_1_n_0\,
      Q => \fifo_front_indx_reg_n_0_[1]\
    );
fifo_rd_ack_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"15"
    )
        port map (
      I0 => \fifo_sample_count_reg_n_0_[2]\,
      I1 => \fifo_sample_count_reg_n_0_[0]\,
      I2 => \fifo_sample_count_reg_n_0_[1]\,
      O => auto_ready
    );
\fifo_sample_count[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"99B96646"
    )
        port map (
      I0 => Push,
      I1 => \fifo_sample_count_reg_n_0_[0]\,
      I2 => \fifo_sample_count_reg_n_0_[2]\,
      I3 => \fifo_sample_count_reg_n_0_[1]\,
      I4 => fifo_read_enable,
      O => \fifo_sample_count[0]_i_1_n_0\
    );
\fifo_sample_count[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EE317788"
    )
        port map (
      I0 => Push,
      I1 => \fifo_sample_count_reg_n_0_[0]\,
      I2 => \fifo_sample_count_reg_n_0_[2]\,
      I3 => \fifo_sample_count_reg_n_0_[1]\,
      I4 => fifo_read_enable,
      O => \fifo_sample_count[1]_i_1_n_0\
    );
\fifo_sample_count[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0C178F0"
    )
        port map (
      I0 => Push,
      I1 => \fifo_sample_count_reg_n_0_[0]\,
      I2 => \fifo_sample_count_reg_n_0_[2]\,
      I3 => \fifo_sample_count_reg_n_0_[1]\,
      I4 => fifo_read_enable,
      O => \fifo_sample_count[2]_i_1_n_0\
    );
\fifo_sample_count[2]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7F7F7F7F7F7F7F00"
    )
        port map (
      I0 => cache_valid,
      I1 => \^out_valid_reg_0\,
      I2 => fifo_valid,
      I3 => \fifo_sample_count_reg_n_0_[1]\,
      I4 => \fifo_sample_count_reg_n_0_[0]\,
      I5 => \fifo_sample_count_reg_n_0_[2]\,
      O => fifo_read_enable
    );
\fifo_sample_count_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => \fifo_sample_count_reg[2]_0\,
      D => \fifo_sample_count[0]_i_1_n_0\,
      Q => \fifo_sample_count_reg_n_0_[0]\
    );
\fifo_sample_count_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => \fifo_sample_count_reg[2]_0\,
      D => \fifo_sample_count[1]_i_1_n_0\,
      Q => \fifo_sample_count_reg_n_0_[1]\
    );
\fifo_sample_count_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => \fifo_sample_count_reg[2]_0\,
      D => \fifo_sample_count[2]_i_1_n_0\,
      Q => \fifo_sample_count_reg_n_0_[2]\
    );
\fifo_valid_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAEAAAAA"
    )
        port map (
      I0 => \fifo_pop__2\,
      I1 => fifo_valid,
      I2 => cache_valid,
      I3 => AXI4_Stream_Master_TREADY,
      I4 => \^out_valid_reg_0\,
      O => Q_next_1
    );
fifo_valid_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FEFEFEFEFEFEFE"
    )
        port map (
      I0 => \fifo_sample_count_reg_n_0_[1]\,
      I1 => \fifo_sample_count_reg_n_0_[0]\,
      I2 => \fifo_sample_count_reg_n_0_[2]\,
      I3 => fifo_valid,
      I4 => \^out_valid_reg_0\,
      I5 => cache_valid,
      O => \fifo_pop__2\
    );
fifo_valid_reg: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => \fifo_sample_count_reg[2]_0\,
      D => Q_next_1,
      Q => fifo_valid
    );
\out_valid_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EFEE"
    )
        port map (
      I0 => fifo_valid,
      I1 => cache_valid,
      I2 => AXI4_Stream_Master_TREADY,
      I3 => \^out_valid_reg_0\,
      O => Q_next_2
    );
out_valid_reg: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => \fifo_sample_count_reg[2]_0\,
      D => Q_next_2,
      Q => \^out_valid_reg_0\
    );
u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic: entity work.design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_SimpleDualPortRAM_generic_0
     port map (
      ADDRA(1) => \fifo_front_indx_reg_n_0_[1]\,
      ADDRA(0) => \fifo_front_indx_reg_n_0_[0]\,
      ADDRD(1) => \fifo_back_indx_reg_n_0_[1]\,
      ADDRD(0) => \fifo_back_indx_reg_n_0_[0]\,
      D(31) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_0,
      D(30) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_1,
      D(29) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_2,
      D(28) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_3,
      D(27) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_4,
      D(26) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_5,
      D(25) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_6,
      D(24) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_7,
      D(23) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_8,
      D(22) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_9,
      D(21) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_10,
      D(20) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_11,
      D(19) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_12,
      D(18) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_13,
      D(17) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_14,
      D(16) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_15,
      D(15) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_16,
      D(14) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_17,
      D(13) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_18,
      D(12) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_19,
      D(11) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_20,
      D(10) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_21,
      D(9) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_22,
      D(8) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_23,
      D(7) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_24,
      D(6) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_25,
      D(5) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_26,
      D(4) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_27,
      D(3) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_28,
      D(2) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_29,
      D(1) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_30,
      D(0) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_31,
      IPCORE_CLK => IPCORE_CLK,
      \Out_tmp_reg[31]\(31) => \w_d2_reg_n_0_[31]\,
      \Out_tmp_reg[31]\(30) => \w_d2_reg_n_0_[30]\,
      \Out_tmp_reg[31]\(29) => \w_d2_reg_n_0_[29]\,
      \Out_tmp_reg[31]\(28) => \w_d2_reg_n_0_[28]\,
      \Out_tmp_reg[31]\(27) => \w_d2_reg_n_0_[27]\,
      \Out_tmp_reg[31]\(26) => \w_d2_reg_n_0_[26]\,
      \Out_tmp_reg[31]\(25) => \w_d2_reg_n_0_[25]\,
      \Out_tmp_reg[31]\(24) => \w_d2_reg_n_0_[24]\,
      \Out_tmp_reg[31]\(23) => \w_d2_reg_n_0_[23]\,
      \Out_tmp_reg[31]\(22) => \w_d2_reg_n_0_[22]\,
      \Out_tmp_reg[31]\(21) => \w_d2_reg_n_0_[21]\,
      \Out_tmp_reg[31]\(20) => \w_d2_reg_n_0_[20]\,
      \Out_tmp_reg[31]\(19) => \w_d2_reg_n_0_[19]\,
      \Out_tmp_reg[31]\(18) => \w_d2_reg_n_0_[18]\,
      \Out_tmp_reg[31]\(17) => \w_d2_reg_n_0_[17]\,
      \Out_tmp_reg[31]\(16) => \w_d2_reg_n_0_[16]\,
      \Out_tmp_reg[31]\(15) => \w_d2_reg_n_0_[15]\,
      \Out_tmp_reg[31]\(14) => \w_d2_reg_n_0_[14]\,
      \Out_tmp_reg[31]\(13) => \w_d2_reg_n_0_[13]\,
      \Out_tmp_reg[31]\(12) => \w_d2_reg_n_0_[12]\,
      \Out_tmp_reg[31]\(11) => \w_d2_reg_n_0_[11]\,
      \Out_tmp_reg[31]\(10) => \w_d2_reg_n_0_[10]\,
      \Out_tmp_reg[31]\(9) => \w_d2_reg_n_0_[9]\,
      \Out_tmp_reg[31]\(8) => \w_d2_reg_n_0_[8]\,
      \Out_tmp_reg[31]\(7) => \w_d2_reg_n_0_[7]\,
      \Out_tmp_reg[31]\(6) => \w_d2_reg_n_0_[6]\,
      \Out_tmp_reg[31]\(5) => \w_d2_reg_n_0_[5]\,
      \Out_tmp_reg[31]\(4) => \w_d2_reg_n_0_[4]\,
      \Out_tmp_reg[31]\(3) => \w_d2_reg_n_0_[3]\,
      \Out_tmp_reg[31]\(2) => \w_d2_reg_n_0_[2]\,
      \Out_tmp_reg[31]\(1) => \w_d2_reg_n_0_[1]\,
      \Out_tmp_reg[31]\(0) => \w_d2_reg_n_0_[0]\,
      Push => Push,
      Q(31) => \cache_data_reg_n_0_[31]\,
      Q(30) => \cache_data_reg_n_0_[30]\,
      Q(29) => \cache_data_reg_n_0_[29]\,
      Q(28) => \cache_data_reg_n_0_[28]\,
      Q(27) => \cache_data_reg_n_0_[27]\,
      Q(26) => \cache_data_reg_n_0_[26]\,
      Q(25) => \cache_data_reg_n_0_[25]\,
      Q(24) => \cache_data_reg_n_0_[24]\,
      Q(23) => \cache_data_reg_n_0_[23]\,
      Q(22) => \cache_data_reg_n_0_[22]\,
      Q(21) => \cache_data_reg_n_0_[21]\,
      Q(20) => \cache_data_reg_n_0_[20]\,
      Q(19) => \cache_data_reg_n_0_[19]\,
      Q(18) => \cache_data_reg_n_0_[18]\,
      Q(17) => \cache_data_reg_n_0_[17]\,
      Q(16) => \cache_data_reg_n_0_[16]\,
      Q(15) => \cache_data_reg_n_0_[15]\,
      Q(14) => \cache_data_reg_n_0_[14]\,
      Q(13) => \cache_data_reg_n_0_[13]\,
      Q(12) => \cache_data_reg_n_0_[12]\,
      Q(11) => \cache_data_reg_n_0_[11]\,
      Q(10) => \cache_data_reg_n_0_[10]\,
      Q(9) => \cache_data_reg_n_0_[9]\,
      Q(8) => \cache_data_reg_n_0_[8]\,
      Q(7) => \cache_data_reg_n_0_[7]\,
      Q(6) => \cache_data_reg_n_0_[6]\,
      Q(5) => \cache_data_reg_n_0_[5]\,
      Q(4) => \cache_data_reg_n_0_[4]\,
      Q(3) => \cache_data_reg_n_0_[3]\,
      Q(2) => \cache_data_reg_n_0_[2]\,
      Q(1) => \cache_data_reg_n_0_[1]\,
      Q(0) => \cache_data_reg_n_0_[0]\,
      cache_valid => cache_valid,
      \data_int_reg[1]_0\ => \fifo_sample_count_reg_n_0_[0]\,
      \data_int_reg[1]_1\ => \fifo_sample_count_reg_n_0_[2]\,
      \data_int_reg[1]_2\ => \fifo_sample_count_reg_n_0_[1]\,
      \data_int_reg[31]_0\(31) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_32,
      \data_int_reg[31]_0\(30) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_33,
      \data_int_reg[31]_0\(29) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_34,
      \data_int_reg[31]_0\(28) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_35,
      \data_int_reg[31]_0\(27) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_36,
      \data_int_reg[31]_0\(26) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_37,
      \data_int_reg[31]_0\(25) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_38,
      \data_int_reg[31]_0\(24) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_39,
      \data_int_reg[31]_0\(23) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_40,
      \data_int_reg[31]_0\(22) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_41,
      \data_int_reg[31]_0\(21) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_42,
      \data_int_reg[31]_0\(20) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_43,
      \data_int_reg[31]_0\(19) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_44,
      \data_int_reg[31]_0\(18) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_45,
      \data_int_reg[31]_0\(17) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_46,
      \data_int_reg[31]_0\(16) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_47,
      \data_int_reg[31]_0\(15) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_48,
      \data_int_reg[31]_0\(14) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_49,
      \data_int_reg[31]_0\(13) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_50,
      \data_int_reg[31]_0\(12) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_51,
      \data_int_reg[31]_0\(11) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_52,
      \data_int_reg[31]_0\(10) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_53,
      \data_int_reg[31]_0\(9) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_54,
      \data_int_reg[31]_0\(8) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_55,
      \data_int_reg[31]_0\(7) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_56,
      \data_int_reg[31]_0\(6) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_57,
      \data_int_reg[31]_0\(5) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_58,
      \data_int_reg[31]_0\(4) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_59,
      \data_int_reg[31]_0\(3) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_60,
      \data_int_reg[31]_0\(2) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_61,
      \data_int_reg[31]_0\(1) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_62,
      \data_int_reg[31]_0\(0) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_63,
      \data_int_reg[31]_1\(31) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_64,
      \data_int_reg[31]_1\(30) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_65,
      \data_int_reg[31]_1\(29) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_66,
      \data_int_reg[31]_1\(28) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_67,
      \data_int_reg[31]_1\(27) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_68,
      \data_int_reg[31]_1\(26) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_69,
      \data_int_reg[31]_1\(25) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_70,
      \data_int_reg[31]_1\(24) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_71,
      \data_int_reg[31]_1\(23) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_72,
      \data_int_reg[31]_1\(22) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_73,
      \data_int_reg[31]_1\(21) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_74,
      \data_int_reg[31]_1\(20) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_75,
      \data_int_reg[31]_1\(19) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_76,
      \data_int_reg[31]_1\(18) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_77,
      \data_int_reg[31]_1\(17) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_78,
      \data_int_reg[31]_1\(16) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_79,
      \data_int_reg[31]_1\(15) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_80,
      \data_int_reg[31]_1\(14) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_81,
      \data_int_reg[31]_1\(13) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_82,
      \data_int_reg[31]_1\(12) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_83,
      \data_int_reg[31]_1\(11) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_84,
      \data_int_reg[31]_1\(10) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_85,
      \data_int_reg[31]_1\(9) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_86,
      \data_int_reg[31]_1\(8) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_87,
      \data_int_reg[31]_1\(7) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_88,
      \data_int_reg[31]_1\(6) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_89,
      \data_int_reg[31]_1\(5) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_90,
      \data_int_reg[31]_1\(4) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_91,
      \data_int_reg[31]_1\(3) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_92,
      \data_int_reg[31]_1\(2) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_93,
      \data_int_reg[31]_1\(1) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_94,
      \data_int_reg[31]_1\(0) => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_95,
      w_d1 => w_d1,
      wr_din(31 downto 0) => wr_din(31 downto 0)
    );
\w_d1_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7F7F7F7F7F7F7F00"
    )
        port map (
      I0 => cache_valid,
      I1 => \^out_valid_reg_0\,
      I2 => fifo_valid,
      I3 => \fifo_sample_count_reg_n_0_[2]\,
      I4 => \fifo_sample_count_reg_n_0_[0]\,
      I5 => \fifo_sample_count_reg_n_0_[1]\,
      O => w_mux1
    );
w_d1_reg: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => \fifo_sample_count_reg[2]_0\,
      D => w_mux1,
      Q => w_d1
    );
\w_d2_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_63,
      Q => \w_d2_reg_n_0_[0]\
    );
\w_d2_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_53,
      Q => \w_d2_reg_n_0_[10]\
    );
\w_d2_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_52,
      Q => \w_d2_reg_n_0_[11]\
    );
\w_d2_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_51,
      Q => \w_d2_reg_n_0_[12]\
    );
\w_d2_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_50,
      Q => \w_d2_reg_n_0_[13]\
    );
\w_d2_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_49,
      Q => \w_d2_reg_n_0_[14]\
    );
\w_d2_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_48,
      Q => \w_d2_reg_n_0_[15]\
    );
\w_d2_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_47,
      Q => \w_d2_reg_n_0_[16]\
    );
\w_d2_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_46,
      Q => \w_d2_reg_n_0_[17]\
    );
\w_d2_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_45,
      Q => \w_d2_reg_n_0_[18]\
    );
\w_d2_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_44,
      Q => \w_d2_reg_n_0_[19]\
    );
\w_d2_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_62,
      Q => \w_d2_reg_n_0_[1]\
    );
\w_d2_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_43,
      Q => \w_d2_reg_n_0_[20]\
    );
\w_d2_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_42,
      Q => \w_d2_reg_n_0_[21]\
    );
\w_d2_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_41,
      Q => \w_d2_reg_n_0_[22]\
    );
\w_d2_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_40,
      Q => \w_d2_reg_n_0_[23]\
    );
\w_d2_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_39,
      Q => \w_d2_reg_n_0_[24]\
    );
\w_d2_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_38,
      Q => \w_d2_reg_n_0_[25]\
    );
\w_d2_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_37,
      Q => \w_d2_reg_n_0_[26]\
    );
\w_d2_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_36,
      Q => \w_d2_reg_n_0_[27]\
    );
\w_d2_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_35,
      Q => \w_d2_reg_n_0_[28]\
    );
\w_d2_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_34,
      Q => \w_d2_reg_n_0_[29]\
    );
\w_d2_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_61,
      Q => \w_d2_reg_n_0_[2]\
    );
\w_d2_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_33,
      Q => \w_d2_reg_n_0_[30]\
    );
\w_d2_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_32,
      Q => \w_d2_reg_n_0_[31]\
    );
\w_d2_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_60,
      Q => \w_d2_reg_n_0_[3]\
    );
\w_d2_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_59,
      Q => \w_d2_reg_n_0_[4]\
    );
\w_d2_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_58,
      Q => \w_d2_reg_n_0_[5]\
    );
\w_d2_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_57,
      Q => \w_d2_reg_n_0_[6]\
    );
\w_d2_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_56,
      Q => \w_d2_reg_n_0_[7]\
    );
\w_d2_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_55,
      Q => \w_d2_reg_n_0_[8]\
    );
\w_d2_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => w_d1,
      CLR => \fifo_sample_count_reg[2]_0\,
      D => u_ADPCMDeco_ip_fifo_data_OUT_classic_ram_generic_n_54,
      Q => \w_d2_reg_n_0_[9]\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_src_ADPCM_Decoder is
  port (
    Q : out STD_LOGIC_VECTOR ( 11 downto 0 );
    stateControl_2 : out STD_LOGIC;
    P : out STD_LOGIC_VECTOR ( 0 to 0 );
    \in_rsvd_1_reg[31]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    O : out STD_LOGIC_VECTOR ( 1 downto 0 );
    \Out_tmp_reg[0]\ : out STD_LOGIC;
    \Out_tmp_reg[7]\ : out STD_LOGIC;
    \read_reg_Out2[31]_i_4\ : out STD_LOGIC_VECTOR ( 31 downto 0 );
    wr_din : out STD_LOGIC_VECTOR ( 30 downto 0 );
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    IPCORE_CLK : in STD_LOGIC;
    \Product_out1_1_reg[0]__1\ : in STD_LOGIC;
    A : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \delayMatch_reg_reg[1]_0\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 11 downto 0 );
    Product1_out1_i_20 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Product1_out1_i_21 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \Delay_out1_reg[0]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_src_ADPCM_Decoder : entity is "ADPCMDeco_ip_src_ADPCM_Decoder";
end design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_src_ADPCM_Decoder;

architecture STRUCTURE of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_src_ADPCM_Decoder is
  signal Delay_out1 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \Gain1_out1_1__0_n_103\ : STD_LOGIC;
  signal \Gain1_out1_1__0_n_104\ : STD_LOGIC;
  signal \Gain1_out1_1__0_n_105\ : STD_LOGIC;
  signal \Gain1_out1_1__0_n_58\ : STD_LOGIC;
  signal \Gain1_out1_1__0_n_59\ : STD_LOGIC;
  signal \Gain1_out1_1__0_n_60\ : STD_LOGIC;
  signal \Gain1_out1_1__0_n_61\ : STD_LOGIC;
  signal \Gain1_out1_1__0_n_62\ : STD_LOGIC;
  signal \Gain1_out1_1__0_n_63\ : STD_LOGIC;
  signal \Gain1_out1_1__0_n_64\ : STD_LOGIC;
  signal \Gain1_out1_1__0_n_65\ : STD_LOGIC;
  signal \Gain1_out1_1__0_n_66\ : STD_LOGIC;
  signal \Gain1_out1_1__0_n_67\ : STD_LOGIC;
  signal \Gain1_out1_1__0_n_68\ : STD_LOGIC;
  signal \Gain1_out1_1__0_n_69\ : STD_LOGIC;
  signal \Gain1_out1_1__2\ : STD_LOGIC_VECTOR ( 51 downto 20 );
  signal Gain1_out1_1_n_100 : STD_LOGIC;
  signal Gain1_out1_1_n_101 : STD_LOGIC;
  signal Gain1_out1_1_n_102 : STD_LOGIC;
  signal Gain1_out1_1_n_103 : STD_LOGIC;
  signal Gain1_out1_1_n_104 : STD_LOGIC;
  signal Gain1_out1_1_n_105 : STD_LOGIC;
  signal Gain1_out1_1_n_106 : STD_LOGIC;
  signal Gain1_out1_1_n_107 : STD_LOGIC;
  signal Gain1_out1_1_n_108 : STD_LOGIC;
  signal Gain1_out1_1_n_109 : STD_LOGIC;
  signal Gain1_out1_1_n_110 : STD_LOGIC;
  signal Gain1_out1_1_n_111 : STD_LOGIC;
  signal Gain1_out1_1_n_112 : STD_LOGIC;
  signal Gain1_out1_1_n_113 : STD_LOGIC;
  signal Gain1_out1_1_n_114 : STD_LOGIC;
  signal Gain1_out1_1_n_115 : STD_LOGIC;
  signal Gain1_out1_1_n_116 : STD_LOGIC;
  signal Gain1_out1_1_n_117 : STD_LOGIC;
  signal Gain1_out1_1_n_118 : STD_LOGIC;
  signal Gain1_out1_1_n_119 : STD_LOGIC;
  signal Gain1_out1_1_n_120 : STD_LOGIC;
  signal Gain1_out1_1_n_121 : STD_LOGIC;
  signal Gain1_out1_1_n_122 : STD_LOGIC;
  signal Gain1_out1_1_n_123 : STD_LOGIC;
  signal Gain1_out1_1_n_124 : STD_LOGIC;
  signal Gain1_out1_1_n_125 : STD_LOGIC;
  signal Gain1_out1_1_n_126 : STD_LOGIC;
  signal Gain1_out1_1_n_127 : STD_LOGIC;
  signal Gain1_out1_1_n_128 : STD_LOGIC;
  signal Gain1_out1_1_n_129 : STD_LOGIC;
  signal Gain1_out1_1_n_130 : STD_LOGIC;
  signal Gain1_out1_1_n_131 : STD_LOGIC;
  signal Gain1_out1_1_n_132 : STD_LOGIC;
  signal Gain1_out1_1_n_133 : STD_LOGIC;
  signal Gain1_out1_1_n_134 : STD_LOGIC;
  signal Gain1_out1_1_n_135 : STD_LOGIC;
  signal Gain1_out1_1_n_136 : STD_LOGIC;
  signal Gain1_out1_1_n_137 : STD_LOGIC;
  signal Gain1_out1_1_n_138 : STD_LOGIC;
  signal Gain1_out1_1_n_139 : STD_LOGIC;
  signal Gain1_out1_1_n_140 : STD_LOGIC;
  signal Gain1_out1_1_n_141 : STD_LOGIC;
  signal Gain1_out1_1_n_142 : STD_LOGIC;
  signal Gain1_out1_1_n_143 : STD_LOGIC;
  signal Gain1_out1_1_n_144 : STD_LOGIC;
  signal Gain1_out1_1_n_145 : STD_LOGIC;
  signal Gain1_out1_1_n_146 : STD_LOGIC;
  signal Gain1_out1_1_n_147 : STD_LOGIC;
  signal Gain1_out1_1_n_148 : STD_LOGIC;
  signal Gain1_out1_1_n_149 : STD_LOGIC;
  signal Gain1_out1_1_n_150 : STD_LOGIC;
  signal Gain1_out1_1_n_151 : STD_LOGIC;
  signal Gain1_out1_1_n_152 : STD_LOGIC;
  signal Gain1_out1_1_n_153 : STD_LOGIC;
  signal Gain1_out1_1_n_24 : STD_LOGIC;
  signal Gain1_out1_1_n_25 : STD_LOGIC;
  signal Gain1_out1_1_n_26 : STD_LOGIC;
  signal Gain1_out1_1_n_27 : STD_LOGIC;
  signal Gain1_out1_1_n_28 : STD_LOGIC;
  signal Gain1_out1_1_n_29 : STD_LOGIC;
  signal Gain1_out1_1_n_30 : STD_LOGIC;
  signal Gain1_out1_1_n_31 : STD_LOGIC;
  signal Gain1_out1_1_n_32 : STD_LOGIC;
  signal Gain1_out1_1_n_33 : STD_LOGIC;
  signal Gain1_out1_1_n_34 : STD_LOGIC;
  signal Gain1_out1_1_n_35 : STD_LOGIC;
  signal Gain1_out1_1_n_36 : STD_LOGIC;
  signal Gain1_out1_1_n_37 : STD_LOGIC;
  signal Gain1_out1_1_n_38 : STD_LOGIC;
  signal Gain1_out1_1_n_39 : STD_LOGIC;
  signal Gain1_out1_1_n_40 : STD_LOGIC;
  signal Gain1_out1_1_n_41 : STD_LOGIC;
  signal Gain1_out1_1_n_42 : STD_LOGIC;
  signal Gain1_out1_1_n_43 : STD_LOGIC;
  signal Gain1_out1_1_n_44 : STD_LOGIC;
  signal Gain1_out1_1_n_45 : STD_LOGIC;
  signal Gain1_out1_1_n_46 : STD_LOGIC;
  signal Gain1_out1_1_n_47 : STD_LOGIC;
  signal Gain1_out1_1_n_48 : STD_LOGIC;
  signal Gain1_out1_1_n_49 : STD_LOGIC;
  signal Gain1_out1_1_n_50 : STD_LOGIC;
  signal Gain1_out1_1_n_51 : STD_LOGIC;
  signal Gain1_out1_1_n_52 : STD_LOGIC;
  signal Gain1_out1_1_n_53 : STD_LOGIC;
  signal Gain1_out1_1_n_58 : STD_LOGIC;
  signal Gain1_out1_1_n_59 : STD_LOGIC;
  signal Gain1_out1_1_n_60 : STD_LOGIC;
  signal Gain1_out1_1_n_61 : STD_LOGIC;
  signal Gain1_out1_1_n_62 : STD_LOGIC;
  signal Gain1_out1_1_n_63 : STD_LOGIC;
  signal Gain1_out1_1_n_64 : STD_LOGIC;
  signal Gain1_out1_1_n_65 : STD_LOGIC;
  signal Gain1_out1_1_n_66 : STD_LOGIC;
  signal Gain1_out1_1_n_67 : STD_LOGIC;
  signal Gain1_out1_1_n_68 : STD_LOGIC;
  signal Gain1_out1_1_n_69 : STD_LOGIC;
  signal Gain1_out1_1_n_70 : STD_LOGIC;
  signal Gain1_out1_1_n_71 : STD_LOGIC;
  signal Gain1_out1_1_n_72 : STD_LOGIC;
  signal Gain1_out1_1_n_73 : STD_LOGIC;
  signal Gain1_out1_1_n_74 : STD_LOGIC;
  signal Gain1_out1_1_n_75 : STD_LOGIC;
  signal Gain1_out1_1_n_76 : STD_LOGIC;
  signal Gain1_out1_1_n_77 : STD_LOGIC;
  signal Gain1_out1_1_n_78 : STD_LOGIC;
  signal Gain1_out1_1_n_79 : STD_LOGIC;
  signal Gain1_out1_1_n_80 : STD_LOGIC;
  signal Gain1_out1_1_n_81 : STD_LOGIC;
  signal Gain1_out1_1_n_82 : STD_LOGIC;
  signal Gain1_out1_1_n_83 : STD_LOGIC;
  signal Gain1_out1_1_n_84 : STD_LOGIC;
  signal Gain1_out1_1_n_85 : STD_LOGIC;
  signal Gain1_out1_1_n_86 : STD_LOGIC;
  signal Gain1_out1_1_n_87 : STD_LOGIC;
  signal Gain1_out1_1_n_88 : STD_LOGIC;
  signal Gain1_out1_1_n_89 : STD_LOGIC;
  signal Gain1_out1_1_n_90 : STD_LOGIC;
  signal Gain1_out1_1_n_91 : STD_LOGIC;
  signal Gain1_out1_1_n_92 : STD_LOGIC;
  signal Gain1_out1_1_n_93 : STD_LOGIC;
  signal Gain1_out1_1_n_94 : STD_LOGIC;
  signal Gain1_out1_1_n_95 : STD_LOGIC;
  signal Gain1_out1_1_n_96 : STD_LOGIC;
  signal Gain1_out1_1_n_97 : STD_LOGIC;
  signal Gain1_out1_1_n_98 : STD_LOGIC;
  signal Gain1_out1_1_n_99 : STD_LOGIC;
  signal \^p\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal Sum2_out1_1 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \Sum2_out1_carry__0_n_0\ : STD_LOGIC;
  signal \Sum2_out1_carry__0_n_1\ : STD_LOGIC;
  signal \Sum2_out1_carry__0_n_2\ : STD_LOGIC;
  signal \Sum2_out1_carry__0_n_3\ : STD_LOGIC;
  signal \Sum2_out1_carry__0_n_4\ : STD_LOGIC;
  signal \Sum2_out1_carry__0_n_5\ : STD_LOGIC;
  signal \Sum2_out1_carry__0_n_6\ : STD_LOGIC;
  signal \Sum2_out1_carry__0_n_7\ : STD_LOGIC;
  signal \Sum2_out1_carry__1_n_0\ : STD_LOGIC;
  signal \Sum2_out1_carry__1_n_1\ : STD_LOGIC;
  signal \Sum2_out1_carry__1_n_2\ : STD_LOGIC;
  signal \Sum2_out1_carry__1_n_3\ : STD_LOGIC;
  signal \Sum2_out1_carry__1_n_4\ : STD_LOGIC;
  signal \Sum2_out1_carry__1_n_5\ : STD_LOGIC;
  signal \Sum2_out1_carry__1_n_6\ : STD_LOGIC;
  signal \Sum2_out1_carry__1_n_7\ : STD_LOGIC;
  signal \Sum2_out1_carry__2_n_0\ : STD_LOGIC;
  signal \Sum2_out1_carry__2_n_1\ : STD_LOGIC;
  signal \Sum2_out1_carry__2_n_2\ : STD_LOGIC;
  signal \Sum2_out1_carry__2_n_3\ : STD_LOGIC;
  signal \Sum2_out1_carry__2_n_4\ : STD_LOGIC;
  signal \Sum2_out1_carry__2_n_5\ : STD_LOGIC;
  signal \Sum2_out1_carry__2_n_6\ : STD_LOGIC;
  signal \Sum2_out1_carry__2_n_7\ : STD_LOGIC;
  signal \Sum2_out1_carry__3_n_0\ : STD_LOGIC;
  signal \Sum2_out1_carry__3_n_1\ : STD_LOGIC;
  signal \Sum2_out1_carry__3_n_2\ : STD_LOGIC;
  signal \Sum2_out1_carry__3_n_3\ : STD_LOGIC;
  signal \Sum2_out1_carry__3_n_4\ : STD_LOGIC;
  signal \Sum2_out1_carry__3_n_5\ : STD_LOGIC;
  signal \Sum2_out1_carry__3_n_6\ : STD_LOGIC;
  signal \Sum2_out1_carry__3_n_7\ : STD_LOGIC;
  signal \Sum2_out1_carry__4_n_0\ : STD_LOGIC;
  signal \Sum2_out1_carry__4_n_1\ : STD_LOGIC;
  signal \Sum2_out1_carry__4_n_2\ : STD_LOGIC;
  signal \Sum2_out1_carry__4_n_3\ : STD_LOGIC;
  signal \Sum2_out1_carry__4_n_4\ : STD_LOGIC;
  signal \Sum2_out1_carry__4_n_5\ : STD_LOGIC;
  signal \Sum2_out1_carry__4_n_6\ : STD_LOGIC;
  signal \Sum2_out1_carry__4_n_7\ : STD_LOGIC;
  signal \Sum2_out1_carry__5_n_0\ : STD_LOGIC;
  signal \Sum2_out1_carry__5_n_1\ : STD_LOGIC;
  signal \Sum2_out1_carry__5_n_2\ : STD_LOGIC;
  signal \Sum2_out1_carry__5_n_3\ : STD_LOGIC;
  signal \Sum2_out1_carry__5_n_4\ : STD_LOGIC;
  signal \Sum2_out1_carry__5_n_5\ : STD_LOGIC;
  signal \Sum2_out1_carry__5_n_6\ : STD_LOGIC;
  signal \Sum2_out1_carry__5_n_7\ : STD_LOGIC;
  signal \Sum2_out1_carry__6_n_0\ : STD_LOGIC;
  signal \Sum2_out1_carry__6_n_1\ : STD_LOGIC;
  signal \Sum2_out1_carry__6_n_2\ : STD_LOGIC;
  signal \Sum2_out1_carry__6_n_3\ : STD_LOGIC;
  signal \Sum2_out1_carry__6_n_5\ : STD_LOGIC;
  signal \Sum2_out1_carry__6_n_6\ : STD_LOGIC;
  signal \Sum2_out1_carry__6_n_7\ : STD_LOGIC;
  signal Sum2_out1_carry_n_0 : STD_LOGIC;
  signal Sum2_out1_carry_n_1 : STD_LOGIC;
  signal Sum2_out1_carry_n_2 : STD_LOGIC;
  signal Sum2_out1_carry_n_3 : STD_LOGIC;
  signal Sum2_out1_carry_n_4 : STD_LOGIC;
  signal Sum2_out1_carry_n_5 : STD_LOGIC;
  signal Sum2_out1_carry_n_6 : STD_LOGIC;
  signal Sum2_out1_carry_n_7 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal \^read_reg_out2[31]_i_4\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal u_Step_Size_Adaptor1_n_15 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_16 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_17 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_18 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_21 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_54 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_55 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_56 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_57 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_58 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_59 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_60 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_61 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_62 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_63 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_64 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_65 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_66 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_67 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_68 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_69 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_70 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_71 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_72 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_73 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_74 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_75 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_76 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_77 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_78 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_79 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_80 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_81 : STD_LOGIC;
  signal u_Step_Size_Adaptor1_n_82 : STD_LOGIC;
  signal NLW_Gain1_out1_1_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_Gain1_out1_1_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_Gain1_out1_1_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_Gain1_out1_1_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_Gain1_out1_1_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_Gain1_out1_1_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_Gain1_out1_1_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_Gain1_out1_1_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_Gain1_out1_1__0_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Gain1_out1_1__0_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Gain1_out1_1__0_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Gain1_out1_1__0_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Gain1_out1_1__0_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Gain1_out1_1__0_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_Gain1_out1_1__0_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_Gain1_out1_1__0_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_Gain1_out1_1__0_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_Gain1_out1_1__0_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \Delay_out1[0]_i_1\ : label is "soft_lutpair84";
  attribute SOFT_HLUTNM of \Delay_out1[10]_i_1\ : label is "soft_lutpair89";
  attribute SOFT_HLUTNM of \Delay_out1[11]_i_1\ : label is "soft_lutpair89";
  attribute SOFT_HLUTNM of \Delay_out1[12]_i_1\ : label is "soft_lutpair90";
  attribute SOFT_HLUTNM of \Delay_out1[13]_i_1\ : label is "soft_lutpair90";
  attribute SOFT_HLUTNM of \Delay_out1[14]_i_1\ : label is "soft_lutpair91";
  attribute SOFT_HLUTNM of \Delay_out1[15]_i_1\ : label is "soft_lutpair91";
  attribute SOFT_HLUTNM of \Delay_out1[16]_i_1\ : label is "soft_lutpair92";
  attribute SOFT_HLUTNM of \Delay_out1[17]_i_1\ : label is "soft_lutpair92";
  attribute SOFT_HLUTNM of \Delay_out1[18]_i_1\ : label is "soft_lutpair93";
  attribute SOFT_HLUTNM of \Delay_out1[19]_i_1\ : label is "soft_lutpair93";
  attribute SOFT_HLUTNM of \Delay_out1[1]_i_1\ : label is "soft_lutpair84";
  attribute SOFT_HLUTNM of \Delay_out1[20]_i_1\ : label is "soft_lutpair94";
  attribute SOFT_HLUTNM of \Delay_out1[21]_i_1\ : label is "soft_lutpair94";
  attribute SOFT_HLUTNM of \Delay_out1[22]_i_1\ : label is "soft_lutpair95";
  attribute SOFT_HLUTNM of \Delay_out1[23]_i_1\ : label is "soft_lutpair95";
  attribute SOFT_HLUTNM of \Delay_out1[24]_i_1\ : label is "soft_lutpair96";
  attribute SOFT_HLUTNM of \Delay_out1[25]_i_1\ : label is "soft_lutpair96";
  attribute SOFT_HLUTNM of \Delay_out1[26]_i_1\ : label is "soft_lutpair97";
  attribute SOFT_HLUTNM of \Delay_out1[27]_i_1\ : label is "soft_lutpair97";
  attribute SOFT_HLUTNM of \Delay_out1[28]_i_1\ : label is "soft_lutpair98";
  attribute SOFT_HLUTNM of \Delay_out1[29]_i_1\ : label is "soft_lutpair98";
  attribute SOFT_HLUTNM of \Delay_out1[2]_i_1\ : label is "soft_lutpair85";
  attribute SOFT_HLUTNM of \Delay_out1[30]_i_1\ : label is "soft_lutpair99";
  attribute SOFT_HLUTNM of \Delay_out1[31]_i_2\ : label is "soft_lutpair99";
  attribute SOFT_HLUTNM of \Delay_out1[3]_i_1\ : label is "soft_lutpair85";
  attribute SOFT_HLUTNM of \Delay_out1[4]_i_1\ : label is "soft_lutpair86";
  attribute SOFT_HLUTNM of \Delay_out1[5]_i_1\ : label is "soft_lutpair86";
  attribute SOFT_HLUTNM of \Delay_out1[6]_i_1\ : label is "soft_lutpair87";
  attribute SOFT_HLUTNM of \Delay_out1[7]_i_1\ : label is "soft_lutpair87";
  attribute SOFT_HLUTNM of \Delay_out1[8]_i_1\ : label is "soft_lutpair88";
  attribute SOFT_HLUTNM of \Delay_out1[9]_i_1\ : label is "soft_lutpair88";
  attribute METHODOLOGY_DRC_VIOS : string;
  attribute METHODOLOGY_DRC_VIOS of Gain1_out1_1 : label is "{SYNTH-13 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of \Gain1_out1_1__0\ : label is "{SYNTH-13 {cell *THIS*}}";
begin
  P(0) <= \^p\(0);
  \read_reg_Out2[31]_i_4\(31 downto 0) <= \^read_reg_out2[31]_i_4\(31 downto 0);
\Delay_out1[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => Sum2_out1_carry_n_7,
      O => Sum2_out1_1(0)
    );
\Delay_out1[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__1_n_5\,
      O => Sum2_out1_1(10)
    );
\Delay_out1[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__1_n_4\,
      O => Sum2_out1_1(11)
    );
\Delay_out1[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__2_n_7\,
      O => Sum2_out1_1(12)
    );
\Delay_out1[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__2_n_6\,
      O => Sum2_out1_1(13)
    );
\Delay_out1[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__2_n_5\,
      O => Sum2_out1_1(14)
    );
\Delay_out1[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__2_n_4\,
      O => Sum2_out1_1(15)
    );
\Delay_out1[16]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__3_n_7\,
      O => Sum2_out1_1(16)
    );
\Delay_out1[17]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__3_n_6\,
      O => Sum2_out1_1(17)
    );
\Delay_out1[18]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__3_n_5\,
      O => Sum2_out1_1(18)
    );
\Delay_out1[19]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__3_n_4\,
      O => Sum2_out1_1(19)
    );
\Delay_out1[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => Sum2_out1_carry_n_6,
      O => Sum2_out1_1(1)
    );
\Delay_out1[20]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__4_n_7\,
      O => Sum2_out1_1(20)
    );
\Delay_out1[21]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__4_n_6\,
      O => Sum2_out1_1(21)
    );
\Delay_out1[22]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__4_n_5\,
      O => Sum2_out1_1(22)
    );
\Delay_out1[23]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__4_n_4\,
      O => Sum2_out1_1(23)
    );
\Delay_out1[24]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__5_n_7\,
      O => Sum2_out1_1(24)
    );
\Delay_out1[25]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__5_n_6\,
      O => Sum2_out1_1(25)
    );
\Delay_out1[26]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__5_n_5\,
      O => Sum2_out1_1(26)
    );
\Delay_out1[27]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__5_n_4\,
      O => Sum2_out1_1(27)
    );
\Delay_out1[28]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__6_n_7\,
      O => Sum2_out1_1(28)
    );
\Delay_out1[29]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__6_n_6\,
      O => Sum2_out1_1(29)
    );
\Delay_out1[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => Sum2_out1_carry_n_5,
      O => Sum2_out1_1(2)
    );
\Delay_out1[30]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__6_n_5\,
      O => Sum2_out1_1(30)
    );
\Delay_out1[31]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      O => Sum2_out1_1(31)
    );
\Delay_out1[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => Sum2_out1_carry_n_4,
      O => Sum2_out1_1(3)
    );
\Delay_out1[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__0_n_7\,
      O => Sum2_out1_1(4)
    );
\Delay_out1[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__0_n_6\,
      O => Sum2_out1_1(5)
    );
\Delay_out1[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__0_n_5\,
      O => Sum2_out1_1(6)
    );
\Delay_out1[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__0_n_4\,
      O => Sum2_out1_1(7)
    );
\Delay_out1[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__1_n_7\,
      O => Sum2_out1_1(8)
    );
\Delay_out1[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => u_Step_Size_Adaptor1_n_54,
      I1 => p_0_in,
      I2 => \Sum2_out1_carry__1_n_6\,
      O => Sum2_out1_1(9)
    );
\Delay_out1_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(0),
      Q => Delay_out1(0)
    );
\Delay_out1_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(10),
      Q => Delay_out1(10)
    );
\Delay_out1_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(11),
      Q => Delay_out1(11)
    );
\Delay_out1_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(12),
      Q => Delay_out1(12)
    );
\Delay_out1_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(13),
      Q => Delay_out1(13)
    );
\Delay_out1_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(14),
      Q => Delay_out1(14)
    );
\Delay_out1_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(15),
      Q => Delay_out1(15)
    );
\Delay_out1_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(16),
      Q => Delay_out1(16)
    );
\Delay_out1_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(17),
      Q => Delay_out1(17)
    );
\Delay_out1_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(18),
      Q => Delay_out1(18)
    );
\Delay_out1_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(19),
      Q => Delay_out1(19)
    );
\Delay_out1_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(1),
      Q => Delay_out1(1)
    );
\Delay_out1_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(20),
      Q => Delay_out1(20)
    );
\Delay_out1_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(21),
      Q => Delay_out1(21)
    );
\Delay_out1_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(22),
      Q => Delay_out1(22)
    );
\Delay_out1_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(23),
      Q => Delay_out1(23)
    );
\Delay_out1_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(24),
      Q => Delay_out1(24)
    );
\Delay_out1_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(25),
      Q => Delay_out1(25)
    );
\Delay_out1_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(26),
      Q => Delay_out1(26)
    );
\Delay_out1_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(27),
      Q => Delay_out1(27)
    );
\Delay_out1_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(28),
      Q => Delay_out1(28)
    );
\Delay_out1_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(29),
      Q => Delay_out1(29)
    );
\Delay_out1_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(2),
      Q => Delay_out1(2)
    );
\Delay_out1_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(30),
      Q => Delay_out1(30)
    );
\Delay_out1_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(31),
      Q => Delay_out1(31)
    );
\Delay_out1_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(3),
      Q => Delay_out1(3)
    );
\Delay_out1_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(4),
      Q => Delay_out1(4)
    );
\Delay_out1_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(5),
      Q => Delay_out1(5)
    );
\Delay_out1_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(6),
      Q => Delay_out1(6)
    );
\Delay_out1_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(7),
      Q => Delay_out1(7)
    );
\Delay_out1_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(8),
      Q => Delay_out1(8)
    );
\Delay_out1_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => \Delay_out1_reg[0]_0\(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => Sum2_out1_1(9),
      Q => Delay_out1(9)
    );
Gain1_out1_1: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 0,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 0,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29 downto 0) => B"000000000011111101011100001010",
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29) => Gain1_out1_1_n_24,
      ACOUT(28) => Gain1_out1_1_n_25,
      ACOUT(27) => Gain1_out1_1_n_26,
      ACOUT(26) => Gain1_out1_1_n_27,
      ACOUT(25) => Gain1_out1_1_n_28,
      ACOUT(24) => Gain1_out1_1_n_29,
      ACOUT(23) => Gain1_out1_1_n_30,
      ACOUT(22) => Gain1_out1_1_n_31,
      ACOUT(21) => Gain1_out1_1_n_32,
      ACOUT(20) => Gain1_out1_1_n_33,
      ACOUT(19) => Gain1_out1_1_n_34,
      ACOUT(18) => Gain1_out1_1_n_35,
      ACOUT(17) => Gain1_out1_1_n_36,
      ACOUT(16) => Gain1_out1_1_n_37,
      ACOUT(15) => Gain1_out1_1_n_38,
      ACOUT(14) => Gain1_out1_1_n_39,
      ACOUT(13) => Gain1_out1_1_n_40,
      ACOUT(12) => Gain1_out1_1_n_41,
      ACOUT(11) => Gain1_out1_1_n_42,
      ACOUT(10) => Gain1_out1_1_n_43,
      ACOUT(9) => Gain1_out1_1_n_44,
      ACOUT(8) => Gain1_out1_1_n_45,
      ACOUT(7) => Gain1_out1_1_n_46,
      ACOUT(6) => Gain1_out1_1_n_47,
      ACOUT(5) => Gain1_out1_1_n_48,
      ACOUT(4) => Gain1_out1_1_n_49,
      ACOUT(3) => Gain1_out1_1_n_50,
      ACOUT(2) => Gain1_out1_1_n_51,
      ACOUT(1) => Gain1_out1_1_n_52,
      ACOUT(0) => Gain1_out1_1_n_53,
      ALUMODE(3 downto 0) => B"0000",
      B(17) => '0',
      B(16 downto 0) => Delay_out1(16 downto 0),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_Gain1_out1_1_BCOUT_UNCONNECTED(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_Gain1_out1_1_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_Gain1_out1_1_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '0',
      CEP => '0',
      CLK => '0',
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_Gain1_out1_1_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 0) => B"0000101",
      OVERFLOW => NLW_Gain1_out1_1_OVERFLOW_UNCONNECTED,
      P(47) => Gain1_out1_1_n_58,
      P(46) => Gain1_out1_1_n_59,
      P(45) => Gain1_out1_1_n_60,
      P(44) => Gain1_out1_1_n_61,
      P(43) => Gain1_out1_1_n_62,
      P(42) => Gain1_out1_1_n_63,
      P(41) => Gain1_out1_1_n_64,
      P(40) => Gain1_out1_1_n_65,
      P(39) => Gain1_out1_1_n_66,
      P(38) => Gain1_out1_1_n_67,
      P(37) => Gain1_out1_1_n_68,
      P(36) => Gain1_out1_1_n_69,
      P(35) => Gain1_out1_1_n_70,
      P(34) => Gain1_out1_1_n_71,
      P(33) => Gain1_out1_1_n_72,
      P(32) => Gain1_out1_1_n_73,
      P(31) => Gain1_out1_1_n_74,
      P(30) => Gain1_out1_1_n_75,
      P(29) => Gain1_out1_1_n_76,
      P(28) => Gain1_out1_1_n_77,
      P(27) => Gain1_out1_1_n_78,
      P(26) => Gain1_out1_1_n_79,
      P(25) => Gain1_out1_1_n_80,
      P(24) => Gain1_out1_1_n_81,
      P(23) => Gain1_out1_1_n_82,
      P(22) => Gain1_out1_1_n_83,
      P(21) => Gain1_out1_1_n_84,
      P(20) => Gain1_out1_1_n_85,
      P(19) => Gain1_out1_1_n_86,
      P(18) => Gain1_out1_1_n_87,
      P(17) => Gain1_out1_1_n_88,
      P(16) => Gain1_out1_1_n_89,
      P(15) => Gain1_out1_1_n_90,
      P(14) => Gain1_out1_1_n_91,
      P(13) => Gain1_out1_1_n_92,
      P(12) => Gain1_out1_1_n_93,
      P(11) => Gain1_out1_1_n_94,
      P(10) => Gain1_out1_1_n_95,
      P(9) => Gain1_out1_1_n_96,
      P(8) => Gain1_out1_1_n_97,
      P(7) => Gain1_out1_1_n_98,
      P(6) => Gain1_out1_1_n_99,
      P(5) => Gain1_out1_1_n_100,
      P(4) => Gain1_out1_1_n_101,
      P(3) => Gain1_out1_1_n_102,
      P(2) => Gain1_out1_1_n_103,
      P(1) => Gain1_out1_1_n_104,
      P(0) => Gain1_out1_1_n_105,
      PATTERNBDETECT => NLW_Gain1_out1_1_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_Gain1_out1_1_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47) => Gain1_out1_1_n_106,
      PCOUT(46) => Gain1_out1_1_n_107,
      PCOUT(45) => Gain1_out1_1_n_108,
      PCOUT(44) => Gain1_out1_1_n_109,
      PCOUT(43) => Gain1_out1_1_n_110,
      PCOUT(42) => Gain1_out1_1_n_111,
      PCOUT(41) => Gain1_out1_1_n_112,
      PCOUT(40) => Gain1_out1_1_n_113,
      PCOUT(39) => Gain1_out1_1_n_114,
      PCOUT(38) => Gain1_out1_1_n_115,
      PCOUT(37) => Gain1_out1_1_n_116,
      PCOUT(36) => Gain1_out1_1_n_117,
      PCOUT(35) => Gain1_out1_1_n_118,
      PCOUT(34) => Gain1_out1_1_n_119,
      PCOUT(33) => Gain1_out1_1_n_120,
      PCOUT(32) => Gain1_out1_1_n_121,
      PCOUT(31) => Gain1_out1_1_n_122,
      PCOUT(30) => Gain1_out1_1_n_123,
      PCOUT(29) => Gain1_out1_1_n_124,
      PCOUT(28) => Gain1_out1_1_n_125,
      PCOUT(27) => Gain1_out1_1_n_126,
      PCOUT(26) => Gain1_out1_1_n_127,
      PCOUT(25) => Gain1_out1_1_n_128,
      PCOUT(24) => Gain1_out1_1_n_129,
      PCOUT(23) => Gain1_out1_1_n_130,
      PCOUT(22) => Gain1_out1_1_n_131,
      PCOUT(21) => Gain1_out1_1_n_132,
      PCOUT(20) => Gain1_out1_1_n_133,
      PCOUT(19) => Gain1_out1_1_n_134,
      PCOUT(18) => Gain1_out1_1_n_135,
      PCOUT(17) => Gain1_out1_1_n_136,
      PCOUT(16) => Gain1_out1_1_n_137,
      PCOUT(15) => Gain1_out1_1_n_138,
      PCOUT(14) => Gain1_out1_1_n_139,
      PCOUT(13) => Gain1_out1_1_n_140,
      PCOUT(12) => Gain1_out1_1_n_141,
      PCOUT(11) => Gain1_out1_1_n_142,
      PCOUT(10) => Gain1_out1_1_n_143,
      PCOUT(9) => Gain1_out1_1_n_144,
      PCOUT(8) => Gain1_out1_1_n_145,
      PCOUT(7) => Gain1_out1_1_n_146,
      PCOUT(6) => Gain1_out1_1_n_147,
      PCOUT(5) => Gain1_out1_1_n_148,
      PCOUT(4) => Gain1_out1_1_n_149,
      PCOUT(3) => Gain1_out1_1_n_150,
      PCOUT(2) => Gain1_out1_1_n_151,
      PCOUT(1) => Gain1_out1_1_n_152,
      PCOUT(0) => Gain1_out1_1_n_153,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_Gain1_out1_1_UNDERFLOW_UNCONNECTED
    );
\Gain1_out1_1__0\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "CASCADE",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 0,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 0,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29 downto 0) => B"000000000000000000000000000000",
      ACIN(29) => Gain1_out1_1_n_24,
      ACIN(28) => Gain1_out1_1_n_25,
      ACIN(27) => Gain1_out1_1_n_26,
      ACIN(26) => Gain1_out1_1_n_27,
      ACIN(25) => Gain1_out1_1_n_28,
      ACIN(24) => Gain1_out1_1_n_29,
      ACIN(23) => Gain1_out1_1_n_30,
      ACIN(22) => Gain1_out1_1_n_31,
      ACIN(21) => Gain1_out1_1_n_32,
      ACIN(20) => Gain1_out1_1_n_33,
      ACIN(19) => Gain1_out1_1_n_34,
      ACIN(18) => Gain1_out1_1_n_35,
      ACIN(17) => Gain1_out1_1_n_36,
      ACIN(16) => Gain1_out1_1_n_37,
      ACIN(15) => Gain1_out1_1_n_38,
      ACIN(14) => Gain1_out1_1_n_39,
      ACIN(13) => Gain1_out1_1_n_40,
      ACIN(12) => Gain1_out1_1_n_41,
      ACIN(11) => Gain1_out1_1_n_42,
      ACIN(10) => Gain1_out1_1_n_43,
      ACIN(9) => Gain1_out1_1_n_44,
      ACIN(8) => Gain1_out1_1_n_45,
      ACIN(7) => Gain1_out1_1_n_46,
      ACIN(6) => Gain1_out1_1_n_47,
      ACIN(5) => Gain1_out1_1_n_48,
      ACIN(4) => Gain1_out1_1_n_49,
      ACIN(3) => Gain1_out1_1_n_50,
      ACIN(2) => Gain1_out1_1_n_51,
      ACIN(1) => Gain1_out1_1_n_52,
      ACIN(0) => Gain1_out1_1_n_53,
      ACOUT(29 downto 0) => \NLW_Gain1_out1_1__0_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => Delay_out1(31),
      B(16) => Delay_out1(31),
      B(15) => Delay_out1(31),
      B(14 downto 0) => Delay_out1(31 downto 17),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_Gain1_out1_1__0_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_Gain1_out1_1__0_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_Gain1_out1_1__0_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '0',
      CEP => '0',
      CLK => '0',
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_Gain1_out1_1__0_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"1010101",
      OVERFLOW => \NLW_Gain1_out1_1__0_OVERFLOW_UNCONNECTED\,
      P(47) => \Gain1_out1_1__0_n_58\,
      P(46) => \Gain1_out1_1__0_n_59\,
      P(45) => \Gain1_out1_1__0_n_60\,
      P(44) => \Gain1_out1_1__0_n_61\,
      P(43) => \Gain1_out1_1__0_n_62\,
      P(42) => \Gain1_out1_1__0_n_63\,
      P(41) => \Gain1_out1_1__0_n_64\,
      P(40) => \Gain1_out1_1__0_n_65\,
      P(39) => \Gain1_out1_1__0_n_66\,
      P(38) => \Gain1_out1_1__0_n_67\,
      P(37) => \Gain1_out1_1__0_n_68\,
      P(36) => \Gain1_out1_1__0_n_69\,
      P(35) => \^p\(0),
      P(34 downto 3) => \Gain1_out1_1__2\(51 downto 20),
      P(2) => \Gain1_out1_1__0_n_103\,
      P(1) => \Gain1_out1_1__0_n_104\,
      P(0) => \Gain1_out1_1__0_n_105\,
      PATTERNBDETECT => \NLW_Gain1_out1_1__0_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_Gain1_out1_1__0_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => Gain1_out1_1_n_106,
      PCIN(46) => Gain1_out1_1_n_107,
      PCIN(45) => Gain1_out1_1_n_108,
      PCIN(44) => Gain1_out1_1_n_109,
      PCIN(43) => Gain1_out1_1_n_110,
      PCIN(42) => Gain1_out1_1_n_111,
      PCIN(41) => Gain1_out1_1_n_112,
      PCIN(40) => Gain1_out1_1_n_113,
      PCIN(39) => Gain1_out1_1_n_114,
      PCIN(38) => Gain1_out1_1_n_115,
      PCIN(37) => Gain1_out1_1_n_116,
      PCIN(36) => Gain1_out1_1_n_117,
      PCIN(35) => Gain1_out1_1_n_118,
      PCIN(34) => Gain1_out1_1_n_119,
      PCIN(33) => Gain1_out1_1_n_120,
      PCIN(32) => Gain1_out1_1_n_121,
      PCIN(31) => Gain1_out1_1_n_122,
      PCIN(30) => Gain1_out1_1_n_123,
      PCIN(29) => Gain1_out1_1_n_124,
      PCIN(28) => Gain1_out1_1_n_125,
      PCIN(27) => Gain1_out1_1_n_126,
      PCIN(26) => Gain1_out1_1_n_127,
      PCIN(25) => Gain1_out1_1_n_128,
      PCIN(24) => Gain1_out1_1_n_129,
      PCIN(23) => Gain1_out1_1_n_130,
      PCIN(22) => Gain1_out1_1_n_131,
      PCIN(21) => Gain1_out1_1_n_132,
      PCIN(20) => Gain1_out1_1_n_133,
      PCIN(19) => Gain1_out1_1_n_134,
      PCIN(18) => Gain1_out1_1_n_135,
      PCIN(17) => Gain1_out1_1_n_136,
      PCIN(16) => Gain1_out1_1_n_137,
      PCIN(15) => Gain1_out1_1_n_138,
      PCIN(14) => Gain1_out1_1_n_139,
      PCIN(13) => Gain1_out1_1_n_140,
      PCIN(12) => Gain1_out1_1_n_141,
      PCIN(11) => Gain1_out1_1_n_142,
      PCIN(10) => Gain1_out1_1_n_143,
      PCIN(9) => Gain1_out1_1_n_144,
      PCIN(8) => Gain1_out1_1_n_145,
      PCIN(7) => Gain1_out1_1_n_146,
      PCIN(6) => Gain1_out1_1_n_147,
      PCIN(5) => Gain1_out1_1_n_148,
      PCIN(4) => Gain1_out1_1_n_149,
      PCIN(3) => Gain1_out1_1_n_150,
      PCIN(2) => Gain1_out1_1_n_151,
      PCIN(1) => Gain1_out1_1_n_152,
      PCIN(0) => Gain1_out1_1_n_153,
      PCOUT(47 downto 0) => \NLW_Gain1_out1_1__0_PCOUT_UNCONNECTED\(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => \NLW_Gain1_out1_1__0_UNDERFLOW_UNCONNECTED\
    );
Sum2_out1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => Sum2_out1_carry_n_0,
      CO(2) => Sum2_out1_carry_n_1,
      CO(1) => Sum2_out1_carry_n_2,
      CO(0) => Sum2_out1_carry_n_3,
      CYINIT => '0',
      DI(3 downto 0) => \^read_reg_out2[31]_i_4\(3 downto 0),
      O(3) => Sum2_out1_carry_n_4,
      O(2) => Sum2_out1_carry_n_5,
      O(1) => Sum2_out1_carry_n_6,
      O(0) => Sum2_out1_carry_n_7,
      S(3) => u_Step_Size_Adaptor1_n_55,
      S(2) => u_Step_Size_Adaptor1_n_56,
      S(1) => u_Step_Size_Adaptor1_n_57,
      S(0) => u_Step_Size_Adaptor1_n_58
    );
\Sum2_out1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => Sum2_out1_carry_n_0,
      CO(3) => \Sum2_out1_carry__0_n_0\,
      CO(2) => \Sum2_out1_carry__0_n_1\,
      CO(1) => \Sum2_out1_carry__0_n_2\,
      CO(0) => \Sum2_out1_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^read_reg_out2[31]_i_4\(7 downto 4),
      O(3) => \Sum2_out1_carry__0_n_4\,
      O(2) => \Sum2_out1_carry__0_n_5\,
      O(1) => \Sum2_out1_carry__0_n_6\,
      O(0) => \Sum2_out1_carry__0_n_7\,
      S(3) => u_Step_Size_Adaptor1_n_59,
      S(2) => u_Step_Size_Adaptor1_n_60,
      S(1) => u_Step_Size_Adaptor1_n_61,
      S(0) => u_Step_Size_Adaptor1_n_62
    );
\Sum2_out1_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \Sum2_out1_carry__0_n_0\,
      CO(3) => \Sum2_out1_carry__1_n_0\,
      CO(2) => \Sum2_out1_carry__1_n_1\,
      CO(1) => \Sum2_out1_carry__1_n_2\,
      CO(0) => \Sum2_out1_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^read_reg_out2[31]_i_4\(11 downto 8),
      O(3) => \Sum2_out1_carry__1_n_4\,
      O(2) => \Sum2_out1_carry__1_n_5\,
      O(1) => \Sum2_out1_carry__1_n_6\,
      O(0) => \Sum2_out1_carry__1_n_7\,
      S(3) => u_Step_Size_Adaptor1_n_63,
      S(2) => u_Step_Size_Adaptor1_n_64,
      S(1) => u_Step_Size_Adaptor1_n_65,
      S(0) => u_Step_Size_Adaptor1_n_66
    );
\Sum2_out1_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \Sum2_out1_carry__1_n_0\,
      CO(3) => \Sum2_out1_carry__2_n_0\,
      CO(2) => \Sum2_out1_carry__2_n_1\,
      CO(1) => \Sum2_out1_carry__2_n_2\,
      CO(0) => \Sum2_out1_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^read_reg_out2[31]_i_4\(15 downto 12),
      O(3) => \Sum2_out1_carry__2_n_4\,
      O(2) => \Sum2_out1_carry__2_n_5\,
      O(1) => \Sum2_out1_carry__2_n_6\,
      O(0) => \Sum2_out1_carry__2_n_7\,
      S(3) => u_Step_Size_Adaptor1_n_67,
      S(2) => u_Step_Size_Adaptor1_n_68,
      S(1) => u_Step_Size_Adaptor1_n_69,
      S(0) => u_Step_Size_Adaptor1_n_70
    );
\Sum2_out1_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \Sum2_out1_carry__2_n_0\,
      CO(3) => \Sum2_out1_carry__3_n_0\,
      CO(2) => \Sum2_out1_carry__3_n_1\,
      CO(1) => \Sum2_out1_carry__3_n_2\,
      CO(0) => \Sum2_out1_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^read_reg_out2[31]_i_4\(19 downto 16),
      O(3) => \Sum2_out1_carry__3_n_4\,
      O(2) => \Sum2_out1_carry__3_n_5\,
      O(1) => \Sum2_out1_carry__3_n_6\,
      O(0) => \Sum2_out1_carry__3_n_7\,
      S(3) => u_Step_Size_Adaptor1_n_71,
      S(2) => u_Step_Size_Adaptor1_n_72,
      S(1) => u_Step_Size_Adaptor1_n_73,
      S(0) => u_Step_Size_Adaptor1_n_74
    );
\Sum2_out1_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \Sum2_out1_carry__3_n_0\,
      CO(3) => \Sum2_out1_carry__4_n_0\,
      CO(2) => \Sum2_out1_carry__4_n_1\,
      CO(1) => \Sum2_out1_carry__4_n_2\,
      CO(0) => \Sum2_out1_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^read_reg_out2[31]_i_4\(23 downto 20),
      O(3) => \Sum2_out1_carry__4_n_4\,
      O(2) => \Sum2_out1_carry__4_n_5\,
      O(1) => \Sum2_out1_carry__4_n_6\,
      O(0) => \Sum2_out1_carry__4_n_7\,
      S(3) => u_Step_Size_Adaptor1_n_75,
      S(2) => u_Step_Size_Adaptor1_n_76,
      S(1) => u_Step_Size_Adaptor1_n_77,
      S(0) => u_Step_Size_Adaptor1_n_78
    );
\Sum2_out1_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \Sum2_out1_carry__4_n_0\,
      CO(3) => \Sum2_out1_carry__5_n_0\,
      CO(2) => \Sum2_out1_carry__5_n_1\,
      CO(1) => \Sum2_out1_carry__5_n_2\,
      CO(0) => \Sum2_out1_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^read_reg_out2[31]_i_4\(27 downto 24),
      O(3) => \Sum2_out1_carry__5_n_4\,
      O(2) => \Sum2_out1_carry__5_n_5\,
      O(1) => \Sum2_out1_carry__5_n_6\,
      O(0) => \Sum2_out1_carry__5_n_7\,
      S(3) => u_Step_Size_Adaptor1_n_79,
      S(2) => u_Step_Size_Adaptor1_n_80,
      S(1) => u_Step_Size_Adaptor1_n_81,
      S(0) => u_Step_Size_Adaptor1_n_82
    );
\Sum2_out1_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \Sum2_out1_carry__5_n_0\,
      CO(3) => \Sum2_out1_carry__6_n_0\,
      CO(2) => \Sum2_out1_carry__6_n_1\,
      CO(1) => \Sum2_out1_carry__6_n_2\,
      CO(0) => \Sum2_out1_carry__6_n_3\,
      CYINIT => '0',
      DI(3) => u_Step_Size_Adaptor1_n_21,
      DI(2 downto 0) => \^read_reg_out2[31]_i_4\(30 downto 28),
      O(3) => p_0_in,
      O(2) => \Sum2_out1_carry__6_n_5\,
      O(1) => \Sum2_out1_carry__6_n_6\,
      O(0) => \Sum2_out1_carry__6_n_7\,
      S(3) => u_Step_Size_Adaptor1_n_15,
      S(2) => u_Step_Size_Adaptor1_n_16,
      S(1) => u_Step_Size_Adaptor1_n_17,
      S(0) => u_Step_Size_Adaptor1_n_18
    );
\delayMatch_reg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \Product_out1_1_reg[0]__1\,
      D => \delayMatch_reg_reg[1]_0\,
      Q => stateControl_2
    );
ram_reg_0_3_0_5_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(21),
      O => wr_din(1)
    );
ram_reg_0_3_0_5_i_3: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(20),
      O => wr_din(0)
    );
ram_reg_0_3_0_5_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(23),
      O => wr_din(3)
    );
ram_reg_0_3_0_5_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(22),
      O => wr_din(2)
    );
ram_reg_0_3_0_5_i_6: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(25),
      O => wr_din(5)
    );
ram_reg_0_3_0_5_i_7: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(24),
      O => wr_din(4)
    );
ram_reg_0_3_12_17_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(33),
      O => wr_din(13)
    );
ram_reg_0_3_12_17_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(32),
      O => wr_din(12)
    );
ram_reg_0_3_12_17_i_3: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(35),
      O => wr_din(15)
    );
ram_reg_0_3_12_17_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(34),
      O => wr_din(14)
    );
ram_reg_0_3_12_17_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(37),
      O => wr_din(17)
    );
ram_reg_0_3_12_17_i_6: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(36),
      O => wr_din(16)
    );
ram_reg_0_3_18_23_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(39),
      O => wr_din(19)
    );
ram_reg_0_3_18_23_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(38),
      O => wr_din(18)
    );
ram_reg_0_3_18_23_i_3: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(41),
      O => wr_din(21)
    );
ram_reg_0_3_18_23_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(40),
      O => wr_din(20)
    );
ram_reg_0_3_18_23_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(43),
      O => wr_din(23)
    );
ram_reg_0_3_18_23_i_6: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(42),
      O => wr_din(22)
    );
ram_reg_0_3_24_29_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(45),
      O => wr_din(25)
    );
ram_reg_0_3_24_29_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(44),
      O => wr_din(24)
    );
ram_reg_0_3_24_29_i_3: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(47),
      O => wr_din(27)
    );
ram_reg_0_3_24_29_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(46),
      O => wr_din(26)
    );
ram_reg_0_3_24_29_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(49),
      O => wr_din(29)
    );
ram_reg_0_3_24_29_i_6: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(48),
      O => wr_din(28)
    );
ram_reg_0_3_30_31_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(50),
      O => wr_din(30)
    );
ram_reg_0_3_6_11_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(27),
      O => wr_din(7)
    );
ram_reg_0_3_6_11_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(26),
      O => wr_din(6)
    );
ram_reg_0_3_6_11_i_3: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(29),
      O => wr_din(9)
    );
ram_reg_0_3_6_11_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(28),
      O => wr_din(8)
    );
ram_reg_0_3_6_11_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(31),
      O => wr_din(11)
    );
ram_reg_0_3_6_11_i_6: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \^p\(0),
      I1 => \Gain1_out1_1__2\(51),
      I2 => \Gain1_out1_1__2\(30),
      O => wr_din(10)
    );
u_Step_Size_Adaptor1: entity work.design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_src_Step_Size_Adaptor1
     port map (
      A(1 downto 0) => A(1 downto 0),
      CO(0) => u_Step_Size_Adaptor1_n_54,
      D(11 downto 0) => D(11 downto 0),
      DI(3) => u_Step_Size_Adaptor1_n_21,
      DI(2 downto 0) => \^read_reg_out2[31]_i_4\(30 downto 28),
      \Delay_out1_reg[31]\(0) => \Sum2_out1_carry__6_n_0\,
      E(0) => E(0),
      \Gain1_out1_1__0\(3) => u_Step_Size_Adaptor1_n_15,
      \Gain1_out1_1__0\(2) => u_Step_Size_Adaptor1_n_16,
      \Gain1_out1_1__0\(1) => u_Step_Size_Adaptor1_n_17,
      \Gain1_out1_1__0\(0) => u_Step_Size_Adaptor1_n_18,
      \Gain1_out1_1__0_0\(3) => u_Step_Size_Adaptor1_n_55,
      \Gain1_out1_1__0_0\(2) => u_Step_Size_Adaptor1_n_56,
      \Gain1_out1_1__0_0\(1) => u_Step_Size_Adaptor1_n_57,
      \Gain1_out1_1__0_0\(0) => u_Step_Size_Adaptor1_n_58,
      \Gain1_out1_1__0_1\(3) => u_Step_Size_Adaptor1_n_59,
      \Gain1_out1_1__0_1\(2) => u_Step_Size_Adaptor1_n_60,
      \Gain1_out1_1__0_1\(1) => u_Step_Size_Adaptor1_n_61,
      \Gain1_out1_1__0_1\(0) => u_Step_Size_Adaptor1_n_62,
      \Gain1_out1_1__0_2\(3) => u_Step_Size_Adaptor1_n_63,
      \Gain1_out1_1__0_2\(2) => u_Step_Size_Adaptor1_n_64,
      \Gain1_out1_1__0_2\(1) => u_Step_Size_Adaptor1_n_65,
      \Gain1_out1_1__0_2\(0) => u_Step_Size_Adaptor1_n_66,
      \Gain1_out1_1__0_3\(3) => u_Step_Size_Adaptor1_n_67,
      \Gain1_out1_1__0_3\(2) => u_Step_Size_Adaptor1_n_68,
      \Gain1_out1_1__0_3\(1) => u_Step_Size_Adaptor1_n_69,
      \Gain1_out1_1__0_3\(0) => u_Step_Size_Adaptor1_n_70,
      \Gain1_out1_1__0_4\(3) => u_Step_Size_Adaptor1_n_71,
      \Gain1_out1_1__0_4\(2) => u_Step_Size_Adaptor1_n_72,
      \Gain1_out1_1__0_4\(1) => u_Step_Size_Adaptor1_n_73,
      \Gain1_out1_1__0_4\(0) => u_Step_Size_Adaptor1_n_74,
      \Gain1_out1_1__0_5\(3) => u_Step_Size_Adaptor1_n_75,
      \Gain1_out1_1__0_5\(2) => u_Step_Size_Adaptor1_n_76,
      \Gain1_out1_1__0_5\(1) => u_Step_Size_Adaptor1_n_77,
      \Gain1_out1_1__0_5\(0) => u_Step_Size_Adaptor1_n_78,
      \Gain1_out1_1__0_6\(3) => u_Step_Size_Adaptor1_n_79,
      \Gain1_out1_1__0_6\(2) => u_Step_Size_Adaptor1_n_80,
      \Gain1_out1_1__0_6\(1) => u_Step_Size_Adaptor1_n_81,
      \Gain1_out1_1__0_6\(0) => u_Step_Size_Adaptor1_n_82,
      IPCORE_CLK => IPCORE_CLK,
      O(1 downto 0) => O(1 downto 0),
      \Out_tmp_reg[0]\ => \Out_tmp_reg[0]\,
      \Out_tmp_reg[7]\ => \Out_tmp_reg[7]\,
      P(32) => \^p\(0),
      P(31 downto 0) => \Gain1_out1_1__2\(51 downto 20),
      Product1_out1_i_20_0(3 downto 0) => Product1_out1_i_20(3 downto 0),
      Product1_out1_i_21_0(3 downto 0) => Product1_out1_i_21(3 downto 0),
      \Product_out1_1_reg[0]__1_0\ => \Product_out1_1_reg[0]__1\,
      Product_out1_carry_0 => \delayMatch_reg_reg[1]_0\,
      Q(11 downto 0) => Q(11 downto 0),
      S(3 downto 0) => S(3 downto 0),
      \in_rsvd_1_reg[31]_0\(0) => \in_rsvd_1_reg[31]\(0),
      \read_reg_Out2[31]_i_4_0\(28) => \^read_reg_out2[31]_i_4\(31),
      \read_reg_Out2[31]_i_4_0\(27 downto 0) => \^read_reg_out2[31]_i_4\(27 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi4_stream_master is
  port (
    out_valid_reg : out STD_LOGIC;
    CO : out STD_LOGIC_VECTOR ( 0 to 0 );
    AXI4_Stream_Master_TLAST : out STD_LOGIC;
    auto_ready : out STD_LOGIC;
    AXI4_Stream_Master_TDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    IPCORE_CLK : in STD_LOGIC;
    \fifo_sample_count_reg[2]\ : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 30 downto 0 );
    S : in STD_LOGIC_VECTOR ( 3 downto 0 );
    auto_tlast0_carry_i_3_0 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    auto_tlast0_carry_i_1_0 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \auto_tlast0_carry__0_i_4_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \auto_tlast0_carry__0_i_3_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \auto_tlast0_carry__0_i_1_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \auto_tlast0_carry__1_i_3\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \auto_tlast0_carry__1_i_2\ : in STD_LOGIC_VECTOR ( 2 downto 0 );
    AXI4_Stream_Master_TREADY : in STD_LOGIC;
    Push : in STD_LOGIC;
    wr_din : in STD_LOGIC_VECTOR ( 31 downto 0 );
    In_rsvd : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi4_stream_master : entity is "ADPCMDeco_ip_axi4_stream_master";
end design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi4_stream_master;

architecture STRUCTURE of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi4_stream_master is
  signal \^co\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \auto_tlast0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \auto_tlast0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \auto_tlast0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \auto_tlast0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \auto_tlast0_carry__0_n_0\ : STD_LOGIC;
  signal \auto_tlast0_carry__0_n_1\ : STD_LOGIC;
  signal \auto_tlast0_carry__0_n_2\ : STD_LOGIC;
  signal \auto_tlast0_carry__0_n_3\ : STD_LOGIC;
  signal \auto_tlast0_carry__1_n_2\ : STD_LOGIC;
  signal \auto_tlast0_carry__1_n_3\ : STD_LOGIC;
  signal auto_tlast0_carry_i_1_n_0 : STD_LOGIC;
  signal auto_tlast0_carry_i_2_n_0 : STD_LOGIC;
  signal auto_tlast0_carry_i_3_n_0 : STD_LOGIC;
  signal auto_tlast0_carry_i_4_n_0 : STD_LOGIC;
  signal auto_tlast0_carry_n_0 : STD_LOGIC;
  signal auto_tlast0_carry_n_1 : STD_LOGIC;
  signal auto_tlast0_carry_n_2 : STD_LOGIC;
  signal auto_tlast0_carry_n_3 : STD_LOGIC;
  signal tlast_counter_out : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal tlast_counter_out0 : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal \tlast_counter_out0_carry__0_n_0\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__0_n_1\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__0_n_2\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__0_n_3\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__1_n_1\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__1_n_2\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__1_n_3\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__2_n_0\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__2_n_1\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__2_n_2\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__2_n_3\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__3_n_0\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__3_n_1\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__3_n_2\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__3_n_3\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__4_n_0\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__4_n_1\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__4_n_2\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__4_n_3\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__5_n_0\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__5_n_1\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__5_n_2\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__5_n_3\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__6_n_2\ : STD_LOGIC;
  signal \tlast_counter_out0_carry__6_n_3\ : STD_LOGIC;
  signal tlast_counter_out0_carry_n_0 : STD_LOGIC;
  signal tlast_counter_out0_carry_n_1 : STD_LOGIC;
  signal tlast_counter_out0_carry_n_2 : STD_LOGIC;
  signal tlast_counter_out0_carry_n_3 : STD_LOGIC;
  signal \tlast_counter_out[0]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[10]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[11]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[12]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[13]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[14]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[15]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[16]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[17]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[18]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[19]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[1]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[20]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[21]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[22]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[23]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[24]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[25]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[26]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[27]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[28]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[29]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[2]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[30]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[31]_i_2_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[3]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[4]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[5]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[6]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[7]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[8]_i_1_n_0\ : STD_LOGIC;
  signal \tlast_counter_out[9]_i_1_n_0\ : STD_LOGIC;
  signal tlast_size_value : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal \tlast_size_value_carry__0_n_0\ : STD_LOGIC;
  signal \tlast_size_value_carry__0_n_1\ : STD_LOGIC;
  signal \tlast_size_value_carry__0_n_2\ : STD_LOGIC;
  signal \tlast_size_value_carry__0_n_3\ : STD_LOGIC;
  signal \tlast_size_value_carry__1_n_0\ : STD_LOGIC;
  signal \tlast_size_value_carry__1_n_1\ : STD_LOGIC;
  signal \tlast_size_value_carry__1_n_2\ : STD_LOGIC;
  signal \tlast_size_value_carry__1_n_3\ : STD_LOGIC;
  signal \tlast_size_value_carry__2_n_0\ : STD_LOGIC;
  signal \tlast_size_value_carry__2_n_1\ : STD_LOGIC;
  signal \tlast_size_value_carry__2_n_2\ : STD_LOGIC;
  signal \tlast_size_value_carry__2_n_3\ : STD_LOGIC;
  signal \tlast_size_value_carry__3_n_0\ : STD_LOGIC;
  signal \tlast_size_value_carry__3_n_1\ : STD_LOGIC;
  signal \tlast_size_value_carry__3_n_2\ : STD_LOGIC;
  signal \tlast_size_value_carry__3_n_3\ : STD_LOGIC;
  signal \tlast_size_value_carry__4_n_0\ : STD_LOGIC;
  signal \tlast_size_value_carry__4_n_1\ : STD_LOGIC;
  signal \tlast_size_value_carry__4_n_2\ : STD_LOGIC;
  signal \tlast_size_value_carry__4_n_3\ : STD_LOGIC;
  signal \tlast_size_value_carry__5_n_0\ : STD_LOGIC;
  signal \tlast_size_value_carry__5_n_1\ : STD_LOGIC;
  signal \tlast_size_value_carry__5_n_2\ : STD_LOGIC;
  signal \tlast_size_value_carry__5_n_3\ : STD_LOGIC;
  signal \tlast_size_value_carry__6_n_2\ : STD_LOGIC;
  signal \tlast_size_value_carry__6_n_3\ : STD_LOGIC;
  signal tlast_size_value_carry_n_0 : STD_LOGIC;
  signal tlast_size_value_carry_n_1 : STD_LOGIC;
  signal tlast_size_value_carry_n_2 : STD_LOGIC;
  signal tlast_size_value_carry_n_3 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_TLAST_OUT_inst_n_1 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_TLAST_OUT_inst_n_2 : STD_LOGIC;
  signal u_ADPCMDeco_ip_fifo_TLAST_OUT_inst_n_3 : STD_LOGIC;
  signal NLW_auto_tlast0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_auto_tlast0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_auto_tlast0_carry__1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_auto_tlast0_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_tlast_counter_out0_carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_tlast_counter_out0_carry__6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_tlast_size_value_carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_tlast_size_value_carry__6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of tlast_counter_out0_carry : label is 35;
  attribute ADDER_THRESHOLD of \tlast_counter_out0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \tlast_counter_out0_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \tlast_counter_out0_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \tlast_counter_out0_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \tlast_counter_out0_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \tlast_counter_out0_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \tlast_counter_out0_carry__6\ : label is 35;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \tlast_counter_out[0]_i_1\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \tlast_counter_out[10]_i_1\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \tlast_counter_out[11]_i_1\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \tlast_counter_out[12]_i_1\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \tlast_counter_out[13]_i_1\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \tlast_counter_out[14]_i_1\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \tlast_counter_out[15]_i_1\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \tlast_counter_out[16]_i_1\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \tlast_counter_out[17]_i_1\ : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \tlast_counter_out[18]_i_1\ : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \tlast_counter_out[19]_i_1\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \tlast_counter_out[1]_i_1\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \tlast_counter_out[20]_i_1\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \tlast_counter_out[21]_i_1\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \tlast_counter_out[22]_i_1\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \tlast_counter_out[23]_i_1\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \tlast_counter_out[24]_i_1\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \tlast_counter_out[25]_i_1\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \tlast_counter_out[26]_i_1\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \tlast_counter_out[27]_i_1\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \tlast_counter_out[28]_i_1\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \tlast_counter_out[29]_i_1\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \tlast_counter_out[2]_i_1\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \tlast_counter_out[30]_i_1\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \tlast_counter_out[31]_i_2\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \tlast_counter_out[3]_i_1\ : label is "soft_lutpair55";
  attribute SOFT_HLUTNM of \tlast_counter_out[4]_i_1\ : label is "soft_lutpair55";
  attribute SOFT_HLUTNM of \tlast_counter_out[5]_i_1\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \tlast_counter_out[6]_i_1\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \tlast_counter_out[7]_i_1\ : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of \tlast_counter_out[8]_i_1\ : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of \tlast_counter_out[9]_i_1\ : label is "soft_lutpair52";
  attribute ADDER_THRESHOLD of tlast_size_value_carry : label is 35;
  attribute ADDER_THRESHOLD of \tlast_size_value_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \tlast_size_value_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \tlast_size_value_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \tlast_size_value_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \tlast_size_value_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \tlast_size_value_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \tlast_size_value_carry__6\ : label is 35;
begin
  CO(0) <= \^co\(0);
auto_tlast0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => auto_tlast0_carry_n_0,
      CO(2) => auto_tlast0_carry_n_1,
      CO(1) => auto_tlast0_carry_n_2,
      CO(0) => auto_tlast0_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => NLW_auto_tlast0_carry_O_UNCONNECTED(3 downto 0),
      S(3) => auto_tlast0_carry_i_1_n_0,
      S(2) => auto_tlast0_carry_i_2_n_0,
      S(1) => auto_tlast0_carry_i_3_n_0,
      S(0) => auto_tlast0_carry_i_4_n_0
    );
\auto_tlast0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => auto_tlast0_carry_n_0,
      CO(3) => \auto_tlast0_carry__0_n_0\,
      CO(2) => \auto_tlast0_carry__0_n_1\,
      CO(1) => \auto_tlast0_carry__0_n_2\,
      CO(0) => \auto_tlast0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_auto_tlast0_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \auto_tlast0_carry__0_i_1_n_0\,
      S(2) => \auto_tlast0_carry__0_i_2_n_0\,
      S(1) => \auto_tlast0_carry__0_i_3_n_0\,
      S(0) => \auto_tlast0_carry__0_i_4_n_0\
    );
\auto_tlast0_carry__0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => tlast_counter_out(21),
      I1 => tlast_size_value(21),
      I2 => tlast_size_value(23),
      I3 => tlast_counter_out(23),
      I4 => tlast_size_value(22),
      I5 => tlast_counter_out(22),
      O => \auto_tlast0_carry__0_i_1_n_0\
    );
\auto_tlast0_carry__0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => tlast_counter_out(18),
      I1 => tlast_size_value(18),
      I2 => tlast_size_value(20),
      I3 => tlast_counter_out(20),
      I4 => tlast_size_value(19),
      I5 => tlast_counter_out(19),
      O => \auto_tlast0_carry__0_i_2_n_0\
    );
\auto_tlast0_carry__0_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => tlast_counter_out(15),
      I1 => tlast_size_value(15),
      I2 => tlast_size_value(17),
      I3 => tlast_counter_out(17),
      I4 => tlast_size_value(16),
      I5 => tlast_counter_out(16),
      O => \auto_tlast0_carry__0_i_3_n_0\
    );
\auto_tlast0_carry__0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => tlast_counter_out(12),
      I1 => tlast_size_value(12),
      I2 => tlast_size_value(14),
      I3 => tlast_counter_out(14),
      I4 => tlast_size_value(13),
      I5 => tlast_counter_out(13),
      O => \auto_tlast0_carry__0_i_4_n_0\
    );
\auto_tlast0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \auto_tlast0_carry__0_n_0\,
      CO(3) => \NLW_auto_tlast0_carry__1_CO_UNCONNECTED\(3),
      CO(2) => \^co\(0),
      CO(1) => \auto_tlast0_carry__1_n_2\,
      CO(0) => \auto_tlast0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_auto_tlast0_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => '0',
      S(2) => u_ADPCMDeco_ip_fifo_TLAST_OUT_inst_n_1,
      S(1) => u_ADPCMDeco_ip_fifo_TLAST_OUT_inst_n_2,
      S(0) => u_ADPCMDeco_ip_fifo_TLAST_OUT_inst_n_3
    );
auto_tlast0_carry_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => tlast_counter_out(9),
      I1 => tlast_size_value(9),
      I2 => tlast_size_value(11),
      I3 => tlast_counter_out(11),
      I4 => tlast_size_value(10),
      I5 => tlast_counter_out(10),
      O => auto_tlast0_carry_i_1_n_0
    );
auto_tlast0_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => tlast_counter_out(6),
      I1 => tlast_size_value(6),
      I2 => tlast_size_value(8),
      I3 => tlast_counter_out(8),
      I4 => tlast_size_value(7),
      I5 => tlast_counter_out(7),
      O => auto_tlast0_carry_i_2_n_0
    );
auto_tlast0_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => tlast_counter_out(3),
      I1 => tlast_size_value(3),
      I2 => tlast_size_value(5),
      I3 => tlast_counter_out(5),
      I4 => tlast_size_value(4),
      I5 => tlast_counter_out(4),
      O => auto_tlast0_carry_i_3_n_0
    );
auto_tlast0_carry_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6006000000006006"
    )
        port map (
      I0 => tlast_counter_out(0),
      I1 => Q(0),
      I2 => tlast_size_value(2),
      I3 => tlast_counter_out(2),
      I4 => tlast_size_value(1),
      I5 => tlast_counter_out(1),
      O => auto_tlast0_carry_i_4_n_0
    );
tlast_counter_out0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => tlast_counter_out0_carry_n_0,
      CO(2) => tlast_counter_out0_carry_n_1,
      CO(1) => tlast_counter_out0_carry_n_2,
      CO(0) => tlast_counter_out0_carry_n_3,
      CYINIT => tlast_counter_out(0),
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => tlast_counter_out0(4 downto 1),
      S(3 downto 0) => tlast_counter_out(4 downto 1)
    );
\tlast_counter_out0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => tlast_counter_out0_carry_n_0,
      CO(3) => \tlast_counter_out0_carry__0_n_0\,
      CO(2) => \tlast_counter_out0_carry__0_n_1\,
      CO(1) => \tlast_counter_out0_carry__0_n_2\,
      CO(0) => \tlast_counter_out0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => tlast_counter_out0(8 downto 5),
      S(3 downto 0) => tlast_counter_out(8 downto 5)
    );
\tlast_counter_out0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tlast_counter_out0_carry__0_n_0\,
      CO(3) => \tlast_counter_out0_carry__1_n_0\,
      CO(2) => \tlast_counter_out0_carry__1_n_1\,
      CO(1) => \tlast_counter_out0_carry__1_n_2\,
      CO(0) => \tlast_counter_out0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => tlast_counter_out0(12 downto 9),
      S(3 downto 0) => tlast_counter_out(12 downto 9)
    );
\tlast_counter_out0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \tlast_counter_out0_carry__1_n_0\,
      CO(3) => \tlast_counter_out0_carry__2_n_0\,
      CO(2) => \tlast_counter_out0_carry__2_n_1\,
      CO(1) => \tlast_counter_out0_carry__2_n_2\,
      CO(0) => \tlast_counter_out0_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => tlast_counter_out0(16 downto 13),
      S(3 downto 0) => tlast_counter_out(16 downto 13)
    );
\tlast_counter_out0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \tlast_counter_out0_carry__2_n_0\,
      CO(3) => \tlast_counter_out0_carry__3_n_0\,
      CO(2) => \tlast_counter_out0_carry__3_n_1\,
      CO(1) => \tlast_counter_out0_carry__3_n_2\,
      CO(0) => \tlast_counter_out0_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => tlast_counter_out0(20 downto 17),
      S(3 downto 0) => tlast_counter_out(20 downto 17)
    );
\tlast_counter_out0_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \tlast_counter_out0_carry__3_n_0\,
      CO(3) => \tlast_counter_out0_carry__4_n_0\,
      CO(2) => \tlast_counter_out0_carry__4_n_1\,
      CO(1) => \tlast_counter_out0_carry__4_n_2\,
      CO(0) => \tlast_counter_out0_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => tlast_counter_out0(24 downto 21),
      S(3 downto 0) => tlast_counter_out(24 downto 21)
    );
\tlast_counter_out0_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \tlast_counter_out0_carry__4_n_0\,
      CO(3) => \tlast_counter_out0_carry__5_n_0\,
      CO(2) => \tlast_counter_out0_carry__5_n_1\,
      CO(1) => \tlast_counter_out0_carry__5_n_2\,
      CO(0) => \tlast_counter_out0_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => tlast_counter_out0(28 downto 25),
      S(3 downto 0) => tlast_counter_out(28 downto 25)
    );
\tlast_counter_out0_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \tlast_counter_out0_carry__5_n_0\,
      CO(3 downto 2) => \NLW_tlast_counter_out0_carry__6_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \tlast_counter_out0_carry__6_n_2\,
      CO(0) => \tlast_counter_out0_carry__6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_tlast_counter_out0_carry__6_O_UNCONNECTED\(3),
      O(2 downto 0) => tlast_counter_out0(31 downto 29),
      S(3) => '0',
      S(2 downto 0) => tlast_counter_out(31 downto 29)
    );
\tlast_counter_out[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => tlast_counter_out(0),
      I1 => \^co\(0),
      O => \tlast_counter_out[0]_i_1_n_0\
    );
\tlast_counter_out[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(10),
      I1 => \^co\(0),
      O => \tlast_counter_out[10]_i_1_n_0\
    );
\tlast_counter_out[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(11),
      I1 => \^co\(0),
      O => \tlast_counter_out[11]_i_1_n_0\
    );
\tlast_counter_out[12]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(12),
      I1 => \^co\(0),
      O => \tlast_counter_out[12]_i_1_n_0\
    );
\tlast_counter_out[13]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(13),
      I1 => \^co\(0),
      O => \tlast_counter_out[13]_i_1_n_0\
    );
\tlast_counter_out[14]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(14),
      I1 => \^co\(0),
      O => \tlast_counter_out[14]_i_1_n_0\
    );
\tlast_counter_out[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(15),
      I1 => \^co\(0),
      O => \tlast_counter_out[15]_i_1_n_0\
    );
\tlast_counter_out[16]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(16),
      I1 => \^co\(0),
      O => \tlast_counter_out[16]_i_1_n_0\
    );
\tlast_counter_out[17]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(17),
      I1 => \^co\(0),
      O => \tlast_counter_out[17]_i_1_n_0\
    );
\tlast_counter_out[18]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(18),
      I1 => \^co\(0),
      O => \tlast_counter_out[18]_i_1_n_0\
    );
\tlast_counter_out[19]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(19),
      I1 => \^co\(0),
      O => \tlast_counter_out[19]_i_1_n_0\
    );
\tlast_counter_out[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(1),
      I1 => \^co\(0),
      O => \tlast_counter_out[1]_i_1_n_0\
    );
\tlast_counter_out[20]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(20),
      I1 => \^co\(0),
      O => \tlast_counter_out[20]_i_1_n_0\
    );
\tlast_counter_out[21]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(21),
      I1 => \^co\(0),
      O => \tlast_counter_out[21]_i_1_n_0\
    );
\tlast_counter_out[22]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(22),
      I1 => \^co\(0),
      O => \tlast_counter_out[22]_i_1_n_0\
    );
\tlast_counter_out[23]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(23),
      I1 => \^co\(0),
      O => \tlast_counter_out[23]_i_1_n_0\
    );
\tlast_counter_out[24]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(24),
      I1 => \^co\(0),
      O => \tlast_counter_out[24]_i_1_n_0\
    );
\tlast_counter_out[25]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(25),
      I1 => \^co\(0),
      O => \tlast_counter_out[25]_i_1_n_0\
    );
\tlast_counter_out[26]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(26),
      I1 => \^co\(0),
      O => \tlast_counter_out[26]_i_1_n_0\
    );
\tlast_counter_out[27]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(27),
      I1 => \^co\(0),
      O => \tlast_counter_out[27]_i_1_n_0\
    );
\tlast_counter_out[28]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(28),
      I1 => \^co\(0),
      O => \tlast_counter_out[28]_i_1_n_0\
    );
\tlast_counter_out[29]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(29),
      I1 => \^co\(0),
      O => \tlast_counter_out[29]_i_1_n_0\
    );
\tlast_counter_out[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(2),
      I1 => \^co\(0),
      O => \tlast_counter_out[2]_i_1_n_0\
    );
\tlast_counter_out[30]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(30),
      I1 => \^co\(0),
      O => \tlast_counter_out[30]_i_1_n_0\
    );
\tlast_counter_out[31]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(31),
      I1 => \^co\(0),
      O => \tlast_counter_out[31]_i_2_n_0\
    );
\tlast_counter_out[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(3),
      I1 => \^co\(0),
      O => \tlast_counter_out[3]_i_1_n_0\
    );
\tlast_counter_out[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(4),
      I1 => \^co\(0),
      O => \tlast_counter_out[4]_i_1_n_0\
    );
\tlast_counter_out[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(5),
      I1 => \^co\(0),
      O => \tlast_counter_out[5]_i_1_n_0\
    );
\tlast_counter_out[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(6),
      I1 => \^co\(0),
      O => \tlast_counter_out[6]_i_1_n_0\
    );
\tlast_counter_out[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(7),
      I1 => \^co\(0),
      O => \tlast_counter_out[7]_i_1_n_0\
    );
\tlast_counter_out[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(8),
      I1 => \^co\(0),
      O => \tlast_counter_out[8]_i_1_n_0\
    );
\tlast_counter_out[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_counter_out0(9),
      I1 => \^co\(0),
      O => \tlast_counter_out[9]_i_1_n_0\
    );
\tlast_counter_out_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[0]_i_1_n_0\,
      Q => tlast_counter_out(0)
    );
\tlast_counter_out_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[10]_i_1_n_0\,
      Q => tlast_counter_out(10)
    );
\tlast_counter_out_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[11]_i_1_n_0\,
      Q => tlast_counter_out(11)
    );
\tlast_counter_out_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[12]_i_1_n_0\,
      Q => tlast_counter_out(12)
    );
\tlast_counter_out_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[13]_i_1_n_0\,
      Q => tlast_counter_out(13)
    );
\tlast_counter_out_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[14]_i_1_n_0\,
      Q => tlast_counter_out(14)
    );
\tlast_counter_out_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[15]_i_1_n_0\,
      Q => tlast_counter_out(15)
    );
\tlast_counter_out_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[16]_i_1_n_0\,
      Q => tlast_counter_out(16)
    );
\tlast_counter_out_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[17]_i_1_n_0\,
      Q => tlast_counter_out(17)
    );
\tlast_counter_out_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[18]_i_1_n_0\,
      Q => tlast_counter_out(18)
    );
\tlast_counter_out_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[19]_i_1_n_0\,
      Q => tlast_counter_out(19)
    );
\tlast_counter_out_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[1]_i_1_n_0\,
      Q => tlast_counter_out(1)
    );
\tlast_counter_out_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[20]_i_1_n_0\,
      Q => tlast_counter_out(20)
    );
\tlast_counter_out_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[21]_i_1_n_0\,
      Q => tlast_counter_out(21)
    );
\tlast_counter_out_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[22]_i_1_n_0\,
      Q => tlast_counter_out(22)
    );
\tlast_counter_out_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[23]_i_1_n_0\,
      Q => tlast_counter_out(23)
    );
\tlast_counter_out_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[24]_i_1_n_0\,
      Q => tlast_counter_out(24)
    );
\tlast_counter_out_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[25]_i_1_n_0\,
      Q => tlast_counter_out(25)
    );
\tlast_counter_out_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[26]_i_1_n_0\,
      Q => tlast_counter_out(26)
    );
\tlast_counter_out_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[27]_i_1_n_0\,
      Q => tlast_counter_out(27)
    );
\tlast_counter_out_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[28]_i_1_n_0\,
      Q => tlast_counter_out(28)
    );
\tlast_counter_out_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[29]_i_1_n_0\,
      Q => tlast_counter_out(29)
    );
\tlast_counter_out_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[2]_i_1_n_0\,
      Q => tlast_counter_out(2)
    );
\tlast_counter_out_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[30]_i_1_n_0\,
      Q => tlast_counter_out(30)
    );
\tlast_counter_out_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[31]_i_2_n_0\,
      Q => tlast_counter_out(31)
    );
\tlast_counter_out_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[3]_i_1_n_0\,
      Q => tlast_counter_out(3)
    );
\tlast_counter_out_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[4]_i_1_n_0\,
      Q => tlast_counter_out(4)
    );
\tlast_counter_out_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[5]_i_1_n_0\,
      Q => tlast_counter_out(5)
    );
\tlast_counter_out_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[6]_i_1_n_0\,
      Q => tlast_counter_out(6)
    );
\tlast_counter_out_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[7]_i_1_n_0\,
      Q => tlast_counter_out(7)
    );
\tlast_counter_out_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[8]_i_1_n_0\,
      Q => tlast_counter_out(8)
    );
\tlast_counter_out_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => E(0),
      CLR => \fifo_sample_count_reg[2]\,
      D => \tlast_counter_out[9]_i_1_n_0\,
      Q => tlast_counter_out(9)
    );
tlast_size_value_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => tlast_size_value_carry_n_0,
      CO(2) => tlast_size_value_carry_n_1,
      CO(1) => tlast_size_value_carry_n_2,
      CO(0) => tlast_size_value_carry_n_3,
      CYINIT => Q(0),
      DI(3 downto 0) => Q(4 downto 1),
      O(3 downto 0) => tlast_size_value(4 downto 1),
      S(3 downto 0) => S(3 downto 0)
    );
\tlast_size_value_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => tlast_size_value_carry_n_0,
      CO(3) => \tlast_size_value_carry__0_n_0\,
      CO(2) => \tlast_size_value_carry__0_n_1\,
      CO(1) => \tlast_size_value_carry__0_n_2\,
      CO(0) => \tlast_size_value_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => Q(8 downto 5),
      O(3 downto 0) => tlast_size_value(8 downto 5),
      S(3 downto 0) => auto_tlast0_carry_i_3_0(3 downto 0)
    );
\tlast_size_value_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tlast_size_value_carry__0_n_0\,
      CO(3) => \tlast_size_value_carry__1_n_0\,
      CO(2) => \tlast_size_value_carry__1_n_1\,
      CO(1) => \tlast_size_value_carry__1_n_2\,
      CO(0) => \tlast_size_value_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => Q(12 downto 9),
      O(3 downto 0) => tlast_size_value(12 downto 9),
      S(3 downto 0) => auto_tlast0_carry_i_1_0(3 downto 0)
    );
\tlast_size_value_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \tlast_size_value_carry__1_n_0\,
      CO(3) => \tlast_size_value_carry__2_n_0\,
      CO(2) => \tlast_size_value_carry__2_n_1\,
      CO(1) => \tlast_size_value_carry__2_n_2\,
      CO(0) => \tlast_size_value_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => Q(16 downto 13),
      O(3 downto 0) => tlast_size_value(16 downto 13),
      S(3 downto 0) => \auto_tlast0_carry__0_i_4_0\(3 downto 0)
    );
\tlast_size_value_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \tlast_size_value_carry__2_n_0\,
      CO(3) => \tlast_size_value_carry__3_n_0\,
      CO(2) => \tlast_size_value_carry__3_n_1\,
      CO(1) => \tlast_size_value_carry__3_n_2\,
      CO(0) => \tlast_size_value_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => Q(20 downto 17),
      O(3 downto 0) => tlast_size_value(20 downto 17),
      S(3 downto 0) => \auto_tlast0_carry__0_i_3_0\(3 downto 0)
    );
\tlast_size_value_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \tlast_size_value_carry__3_n_0\,
      CO(3) => \tlast_size_value_carry__4_n_0\,
      CO(2) => \tlast_size_value_carry__4_n_1\,
      CO(1) => \tlast_size_value_carry__4_n_2\,
      CO(0) => \tlast_size_value_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => Q(24 downto 21),
      O(3 downto 0) => tlast_size_value(24 downto 21),
      S(3 downto 0) => \auto_tlast0_carry__0_i_1_0\(3 downto 0)
    );
\tlast_size_value_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \tlast_size_value_carry__4_n_0\,
      CO(3) => \tlast_size_value_carry__5_n_0\,
      CO(2) => \tlast_size_value_carry__5_n_1\,
      CO(1) => \tlast_size_value_carry__5_n_2\,
      CO(0) => \tlast_size_value_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => Q(28 downto 25),
      O(3 downto 0) => tlast_size_value(28 downto 25),
      S(3 downto 0) => \auto_tlast0_carry__1_i_3\(3 downto 0)
    );
\tlast_size_value_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \tlast_size_value_carry__5_n_0\,
      CO(3 downto 2) => \NLW_tlast_size_value_carry__6_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \tlast_size_value_carry__6_n_2\,
      CO(0) => \tlast_size_value_carry__6_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => Q(30 downto 29),
      O(3) => \NLW_tlast_size_value_carry__6_O_UNCONNECTED\(3),
      O(2 downto 0) => tlast_size_value(31 downto 29),
      S(3) => '0',
      S(2 downto 0) => \auto_tlast0_carry__1_i_2\(2 downto 0)
    );
u_ADPCMDeco_ip_fifo_TLAST_OUT_inst: entity work.design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_TLAST_OUT
     port map (
      AXI4_Stream_Master_TLAST => AXI4_Stream_Master_TLAST,
      AXI4_Stream_Master_TREADY => AXI4_Stream_Master_TREADY,
      IPCORE_CLK => IPCORE_CLK,
      In_rsvd => In_rsvd,
      Push => Push,
      Q(7 downto 0) => tlast_counter_out(31 downto 24),
      S(2) => u_ADPCMDeco_ip_fifo_TLAST_OUT_inst_n_1,
      S(1) => u_ADPCMDeco_ip_fifo_TLAST_OUT_inst_n_2,
      S(0) => u_ADPCMDeco_ip_fifo_TLAST_OUT_inst_n_3,
      out_valid_reg_0 => \fifo_sample_count_reg[2]\,
      tlast_size_value(7 downto 0) => tlast_size_value(31 downto 24)
    );
u_ADPCMDeco_ip_fifo_data_OUT_inst: entity work.design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_data_OUT
     port map (
      AXI4_Stream_Master_TDATA(31 downto 0) => AXI4_Stream_Master_TDATA(31 downto 0),
      AXI4_Stream_Master_TREADY => AXI4_Stream_Master_TREADY,
      IPCORE_CLK => IPCORE_CLK,
      Push => Push,
      auto_ready => auto_ready,
      \fifo_sample_count_reg[2]_0\ => \fifo_sample_count_reg[2]\,
      out_valid_reg_0 => out_valid_reg,
      wr_din(31 downto 0) => wr_din(31 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi4_stream_slave is
  port (
    S : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Q : out STD_LOGIC_VECTOR ( 11 downto 0 );
    \Out_tmp_reg[7]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \Out_tmp_reg[3]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    A : out STD_LOGIC_VECTOR ( 1 downto 0 );
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    In_rsvd : out STD_LOGIC;
    Push : out STD_LOGIC;
    AXI4_Stream_Slave_TREADY : out STD_LOGIC;
    data_reg_axi_enable_1_1_reg : out STD_LOGIC_VECTOR ( 0 to 0 );
    \delayMatch_reg_reg[1]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    IPCORE_CLK : in STD_LOGIC;
    out_valid_reg : in STD_LOGIC;
    auto_ready : in STD_LOGIC;
    \Sum1_out1_carry__1\ : in STD_LOGIC_VECTOR ( 11 downto 0 );
    AXI4_Stream_Slave_TVALID : in STD_LOGIC;
    Product1_out1 : in STD_LOGIC;
    Product1_out1_0 : in STD_LOGIC;
    O : in STD_LOGIC_VECTOR ( 1 downto 0 );
    write_axi_enable : in STD_LOGIC;
    stateControl_2 : in STD_LOGIC;
    CO : in STD_LOGIC_VECTOR ( 0 to 0 );
    Product1_out1_1 : in STD_LOGIC_VECTOR ( 0 to 0 );
    AXI4_Stream_Slave_TDATA : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi4_stream_slave : entity is "ADPCMDeco_ip_axi4_stream_slave";
end design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi4_stream_slave;

architecture STRUCTURE of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi4_stream_slave is
  signal auto_ready_dut_enb : STD_LOGIC;
begin
fifo_rd_ack_reg: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => '1',
      CLR => out_valid_reg,
      D => auto_ready,
      Q => auto_ready_dut_enb
    );
u_ADPCMDeco_ip_fifo_data_inst: entity work.design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_fifo_data
     port map (
      A(1 downto 0) => A(1 downto 0),
      AXI4_Stream_Slave_TDATA(11 downto 0) => AXI4_Stream_Slave_TDATA(11 downto 0),
      AXI4_Stream_Slave_TREADY => AXI4_Stream_Slave_TREADY,
      AXI4_Stream_Slave_TVALID => AXI4_Stream_Slave_TVALID,
      CO(0) => CO(0),
      E(0) => E(0),
      IPCORE_CLK => IPCORE_CLK,
      In_rsvd => In_rsvd,
      O(1 downto 0) => O(1 downto 0),
      \Out_tmp_reg[3]_0\(3 downto 0) => \Out_tmp_reg[3]\(3 downto 0),
      \Out_tmp_reg[7]_0\(3 downto 0) => \Out_tmp_reg[7]\(3 downto 0),
      Product1_out1 => Product1_out1,
      Product1_out1_0 => Product1_out1_0,
      Product1_out1_1(0) => Product1_out1_1(0),
      Push => Push,
      Q(11 downto 0) => Q(11 downto 0),
      S(3 downto 0) => S(3 downto 0),
      \Sum1_out1_carry__1\(11 downto 0) => \Sum1_out1_carry__1\(11 downto 0),
      auto_ready_dut_enb => auto_ready_dut_enb,
      data_reg_axi_enable_1_1_reg(0) => data_reg_axi_enable_1_1_reg(0),
      \delayMatch_reg_reg[1]\(0) => \delayMatch_reg_reg[1]\(0),
      out_valid_reg_0 => out_valid_reg,
      stateControl_2 => stateControl_2,
      write_axi_enable => write_axi_enable
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_dut is
  port (
    Q : out STD_LOGIC_VECTOR ( 11 downto 0 );
    stateControl_2 : out STD_LOGIC;
    wr_din : out STD_LOGIC_VECTOR ( 31 downto 0 );
    \in_rsvd_1_reg[31]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    O : out STD_LOGIC_VECTOR ( 1 downto 0 );
    \Out_tmp_reg[0]\ : out STD_LOGIC;
    \Out_tmp_reg[7]\ : out STD_LOGIC;
    \read_reg_Out2[31]_i_4\ : out STD_LOGIC_VECTOR ( 31 downto 0 );
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    IPCORE_CLK : in STD_LOGIC;
    \Product_out1_1_reg[0]__1\ : in STD_LOGIC;
    A : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \delayMatch_reg_reg[1]\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 11 downto 0 );
    Product1_out1_i_20 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Product1_out1_i_21 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \Delay_out1_reg[0]\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_dut : entity is "ADPCMDeco_ip_dut";
end design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_dut;

architecture STRUCTURE of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_dut is
begin
u_ADPCMDeco_ip_src_ADPCM_Decoder: entity work.design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_src_ADPCM_Decoder
     port map (
      A(1 downto 0) => A(1 downto 0),
      D(11 downto 0) => D(11 downto 0),
      \Delay_out1_reg[0]_0\(0) => \Delay_out1_reg[0]\(0),
      E(0) => E(0),
      IPCORE_CLK => IPCORE_CLK,
      O(1 downto 0) => O(1 downto 0),
      \Out_tmp_reg[0]\ => \Out_tmp_reg[0]\,
      \Out_tmp_reg[7]\ => \Out_tmp_reg[7]\,
      P(0) => wr_din(31),
      Product1_out1_i_20(3 downto 0) => Product1_out1_i_20(3 downto 0),
      Product1_out1_i_21(3 downto 0) => Product1_out1_i_21(3 downto 0),
      \Product_out1_1_reg[0]__1\ => \Product_out1_1_reg[0]__1\,
      Q(11 downto 0) => Q(11 downto 0),
      S(3 downto 0) => S(3 downto 0),
      \delayMatch_reg_reg[1]_0\ => \delayMatch_reg_reg[1]\,
      \in_rsvd_1_reg[31]\(0) => \in_rsvd_1_reg[31]\(0),
      \read_reg_Out2[31]_i_4\(31 downto 0) => \read_reg_Out2[31]_i_4\(31 downto 0),
      stateControl_2 => stateControl_2,
      wr_din(30 downto 0) => wr_din(30 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip is
  port (
    AXI4_Lite_ARREADY : out STD_LOGIC;
    AXI4_Lite_RVALID : out STD_LOGIC;
    AXI4_Lite_AWREADY : out STD_LOGIC;
    AXI4_Lite_BVALID : out STD_LOGIC;
    AXI4_Lite_WREADY : out STD_LOGIC;
    reset : out STD_LOGIC;
    dut_enable : out STD_LOGIC;
    AXI4_Lite_RDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    out_valid_reg : out STD_LOGIC;
    AXI4_Stream_Master_TDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    AXI4_Stream_Slave_TREADY : out STD_LOGIC;
    AXI4_Stream_Master_TLAST : out STD_LOGIC;
    AXI4_Stream_Master_TREADY : in STD_LOGIC;
    AXI4_Lite_AWVALID : in STD_LOGIC;
    \delayMatch_reg_reg[1]\ : in STD_LOGIC;
    AXI4_Stream_Slave_TVALID : in STD_LOGIC;
    AXI4_Lite_ACLK : in STD_LOGIC;
    IPCORE_CLK : in STD_LOGIC;
    AXI4_Lite_AWADDR : in STD_LOGIC_VECTOR ( 13 downto 0 );
    AXI4_Lite_WDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    AXI4_Stream_Slave_TDATA : in STD_LOGIC_VECTOR ( 11 downto 0 );
    AXI4_Lite_ARADDR : in STD_LOGIC_VECTOR ( 6 downto 0 );
    AXI4_Lite_WVALID : in STD_LOGIC;
    AXI4_Lite_BREADY : in STD_LOGIC;
    AXI4_Lite_WSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    AXI4_Lite_ARVALID : in STD_LOGIC;
    AXI4_Lite_RREADY : in STD_LOGIC;
    AXI4_Lite_ARESETN : in STD_LOGIC;
    IPCORE_RESETN : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip : entity is "ADPCMDeco_ip";
end design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip;

architecture STRUCTURE of design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip is
  signal \^in_rsvd\ : STD_LOGIC;
  signal Push : STD_LOGIC;
  signal RESIZE0_in : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal Switch_out1 : STD_LOGIC_VECTOR ( 19 to 19 );
  signal auto_ready : STD_LOGIC;
  signal data_reg_packet_size_axi4_stream_master_1_1 : STD_LOGIC_VECTOR ( 30 downto 0 );
  signal \^dut_enable\ : STD_LOGIC;
  signal in_rsvd : STD_LOGIC_VECTOR ( 31 downto 20 );
  signal in_rsvd_1 : STD_LOGIC_VECTOR ( 31 downto 20 );
  signal \^reset\ : STD_LOGIC;
  signal reset_in : STD_LOGIC;
  signal tlast_rel_out : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi4_stream_slave_inst_n_0 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi4_stream_slave_inst_n_1 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi4_stream_slave_inst_n_16 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi4_stream_slave_inst_n_17 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi4_stream_slave_inst_n_18 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi4_stream_slave_inst_n_19 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi4_stream_slave_inst_n_2 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi4_stream_slave_inst_n_20 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi4_stream_slave_inst_n_21 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi4_stream_slave_inst_n_22 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi4_stream_slave_inst_n_23 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi4_stream_slave_inst_n_3 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi4_stream_slave_inst_n_31 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_38 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_39 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_4 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_40 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_41 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_42 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_43 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_44 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_45 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_46 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_47 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_48 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_49 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_5 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_50 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_51 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_52 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_53 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_54 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_55 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_56 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_57 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_58 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_59 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_6 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_60 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_61 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_62 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_63 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_64 : STD_LOGIC;
  signal u_ADPCMDeco_ip_axi_lite_inst_n_65 : STD_LOGIC;
  signal u_ADPCMDeco_ip_dut_inst_n_45 : STD_LOGIC;
  signal u_ADPCMDeco_ip_dut_inst_n_47 : STD_LOGIC;
  signal u_ADPCMDeco_ip_dut_inst_n_48 : STD_LOGIC;
  signal u_ADPCMDeco_ip_dut_inst_n_49 : STD_LOGIC;
  signal \u_ADPCMDeco_ip_src_ADPCM_Decoder/Delay_out1\ : STD_LOGIC;
  signal \u_ADPCMDeco_ip_src_ADPCM_Decoder/Gain1_out1_1__1\ : STD_LOGIC_VECTOR ( 52 to 52 );
  signal \u_ADPCMDeco_ip_src_ADPCM_Decoder/stateControl_2\ : STD_LOGIC;
  signal \u_ADPCMDeco_ip_src_ADPCM_Decoder/u_Step_Size_Adaptor1/Relational_Operator5_relop\ : STD_LOGIC;
  signal \u_ADPCMDeco_ip_src_ADPCM_Decoder/u_Step_Size_Adaptor1/p_0_in\ : STD_LOGIC;
  signal wr_din : STD_LOGIC_VECTOR ( 30 downto 0 );
  signal write_axi_enable : STD_LOGIC;
begin
  dut_enable <= \^dut_enable\;
  reset <= \^reset\;
u_ADPCMDeco_ip_axi4_stream_master_inst: entity work.design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi4_stream_master
     port map (
      AXI4_Stream_Master_TDATA(31 downto 0) => AXI4_Stream_Master_TDATA(31 downto 0),
      AXI4_Stream_Master_TLAST => AXI4_Stream_Master_TLAST,
      AXI4_Stream_Master_TREADY => AXI4_Stream_Master_TREADY,
      CO(0) => tlast_rel_out,
      E(0) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_31,
      IPCORE_CLK => IPCORE_CLK,
      In_rsvd => \^in_rsvd\,
      Push => Push,
      Q(30 downto 0) => data_reg_packet_size_axi4_stream_master_1_1(30 downto 0),
      S(3) => u_ADPCMDeco_ip_axi_lite_inst_n_62,
      S(2) => u_ADPCMDeco_ip_axi_lite_inst_n_63,
      S(1) => u_ADPCMDeco_ip_axi_lite_inst_n_64,
      S(0) => u_ADPCMDeco_ip_axi_lite_inst_n_65,
      auto_ready => auto_ready,
      \auto_tlast0_carry__0_i_1_0\(3) => u_ADPCMDeco_ip_axi_lite_inst_n_42,
      \auto_tlast0_carry__0_i_1_0\(2) => u_ADPCMDeco_ip_axi_lite_inst_n_43,
      \auto_tlast0_carry__0_i_1_0\(1) => u_ADPCMDeco_ip_axi_lite_inst_n_44,
      \auto_tlast0_carry__0_i_1_0\(0) => u_ADPCMDeco_ip_axi_lite_inst_n_45,
      \auto_tlast0_carry__0_i_3_0\(3) => u_ADPCMDeco_ip_axi_lite_inst_n_46,
      \auto_tlast0_carry__0_i_3_0\(2) => u_ADPCMDeco_ip_axi_lite_inst_n_47,
      \auto_tlast0_carry__0_i_3_0\(1) => u_ADPCMDeco_ip_axi_lite_inst_n_48,
      \auto_tlast0_carry__0_i_3_0\(0) => u_ADPCMDeco_ip_axi_lite_inst_n_49,
      \auto_tlast0_carry__0_i_4_0\(3) => u_ADPCMDeco_ip_axi_lite_inst_n_50,
      \auto_tlast0_carry__0_i_4_0\(2) => u_ADPCMDeco_ip_axi_lite_inst_n_51,
      \auto_tlast0_carry__0_i_4_0\(1) => u_ADPCMDeco_ip_axi_lite_inst_n_52,
      \auto_tlast0_carry__0_i_4_0\(0) => u_ADPCMDeco_ip_axi_lite_inst_n_53,
      \auto_tlast0_carry__1_i_2\(2) => u_ADPCMDeco_ip_axi_lite_inst_n_4,
      \auto_tlast0_carry__1_i_2\(1) => u_ADPCMDeco_ip_axi_lite_inst_n_5,
      \auto_tlast0_carry__1_i_2\(0) => u_ADPCMDeco_ip_axi_lite_inst_n_6,
      \auto_tlast0_carry__1_i_3\(3) => u_ADPCMDeco_ip_axi_lite_inst_n_38,
      \auto_tlast0_carry__1_i_3\(2) => u_ADPCMDeco_ip_axi_lite_inst_n_39,
      \auto_tlast0_carry__1_i_3\(1) => u_ADPCMDeco_ip_axi_lite_inst_n_40,
      \auto_tlast0_carry__1_i_3\(0) => u_ADPCMDeco_ip_axi_lite_inst_n_41,
      auto_tlast0_carry_i_1_0(3) => u_ADPCMDeco_ip_axi_lite_inst_n_54,
      auto_tlast0_carry_i_1_0(2) => u_ADPCMDeco_ip_axi_lite_inst_n_55,
      auto_tlast0_carry_i_1_0(1) => u_ADPCMDeco_ip_axi_lite_inst_n_56,
      auto_tlast0_carry_i_1_0(0) => u_ADPCMDeco_ip_axi_lite_inst_n_57,
      auto_tlast0_carry_i_3_0(3) => u_ADPCMDeco_ip_axi_lite_inst_n_58,
      auto_tlast0_carry_i_3_0(2) => u_ADPCMDeco_ip_axi_lite_inst_n_59,
      auto_tlast0_carry_i_3_0(1) => u_ADPCMDeco_ip_axi_lite_inst_n_60,
      auto_tlast0_carry_i_3_0(0) => u_ADPCMDeco_ip_axi_lite_inst_n_61,
      \fifo_sample_count_reg[2]\ => \^reset\,
      out_valid_reg => out_valid_reg,
      wr_din(31) => \u_ADPCMDeco_ip_src_ADPCM_Decoder/Gain1_out1_1__1\(52),
      wr_din(30 downto 0) => wr_din(30 downto 0)
    );
u_ADPCMDeco_ip_axi4_stream_slave_inst: entity work.design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi4_stream_slave
     port map (
      A(1) => \u_ADPCMDeco_ip_src_ADPCM_Decoder/u_Step_Size_Adaptor1/Relational_Operator5_relop\,
      A(0) => Switch_out1(19),
      AXI4_Stream_Slave_TDATA(11 downto 0) => AXI4_Stream_Slave_TDATA(11 downto 0),
      AXI4_Stream_Slave_TREADY => AXI4_Stream_Slave_TREADY,
      AXI4_Stream_Slave_TVALID => AXI4_Stream_Slave_TVALID,
      CO(0) => tlast_rel_out,
      E(0) => \u_ADPCMDeco_ip_src_ADPCM_Decoder/Delay_out1\,
      IPCORE_CLK => IPCORE_CLK,
      In_rsvd => \^in_rsvd\,
      O(1) => \u_ADPCMDeco_ip_src_ADPCM_Decoder/u_Step_Size_Adaptor1/p_0_in\,
      O(0) => u_ADPCMDeco_ip_dut_inst_n_47,
      \Out_tmp_reg[3]\(3) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_20,
      \Out_tmp_reg[3]\(2) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_21,
      \Out_tmp_reg[3]\(1) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_22,
      \Out_tmp_reg[3]\(0) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_23,
      \Out_tmp_reg[7]\(3) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_16,
      \Out_tmp_reg[7]\(2) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_17,
      \Out_tmp_reg[7]\(1) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_18,
      \Out_tmp_reg[7]\(0) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_19,
      Product1_out1 => u_ADPCMDeco_ip_dut_inst_n_49,
      Product1_out1_0 => u_ADPCMDeco_ip_dut_inst_n_48,
      Product1_out1_1(0) => u_ADPCMDeco_ip_dut_inst_n_45,
      Push => Push,
      Q(11 downto 0) => in_rsvd(31 downto 20),
      S(3) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_0,
      S(2) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_1,
      S(1) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_2,
      S(0) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_3,
      \Sum1_out1_carry__1\(11 downto 0) => in_rsvd_1(31 downto 20),
      auto_ready => auto_ready,
      data_reg_axi_enable_1_1_reg(0) => \^dut_enable\,
      \delayMatch_reg_reg[1]\(0) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_31,
      out_valid_reg => \^reset\,
      stateControl_2 => \u_ADPCMDeco_ip_src_ADPCM_Decoder/stateControl_2\,
      write_axi_enable => write_axi_enable
    );
u_ADPCMDeco_ip_axi_lite_inst: entity work.design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_axi_lite
     port map (
      AXI4_Lite_ACLK => AXI4_Lite_ACLK,
      AXI4_Lite_ARADDR(6 downto 0) => AXI4_Lite_ARADDR(6 downto 0),
      AXI4_Lite_ARESETN => AXI4_Lite_ARESETN,
      AXI4_Lite_ARREADY => AXI4_Lite_ARREADY,
      AXI4_Lite_ARVALID => AXI4_Lite_ARVALID,
      AXI4_Lite_AWADDR(13 downto 0) => AXI4_Lite_AWADDR(13 downto 0),
      AXI4_Lite_AWREADY => AXI4_Lite_AWREADY,
      AXI4_Lite_AWVALID => AXI4_Lite_AWVALID,
      AXI4_Lite_BREADY => AXI4_Lite_BREADY,
      AXI4_Lite_RDATA(31 downto 0) => AXI4_Lite_RDATA(31 downto 0),
      AXI4_Lite_RREADY => AXI4_Lite_RREADY,
      AXI4_Lite_WDATA(31 downto 0) => AXI4_Lite_WDATA(31 downto 0),
      AXI4_Lite_WSTRB(3 downto 0) => AXI4_Lite_WSTRB(3 downto 0),
      AXI4_Lite_WVALID => AXI4_Lite_WVALID,
      D(31 downto 0) => RESIZE0_in(31 downto 0),
      \FSM_onehot_axi_lite_wstate_reg[2]\(1) => AXI4_Lite_BVALID,
      \FSM_onehot_axi_lite_wstate_reg[2]\(0) => AXI4_Lite_WREADY,
      FSM_sequential_axi_lite_rstate_reg => AXI4_Lite_RVALID,
      IPCORE_RESETN => IPCORE_RESETN,
      Q(30 downto 0) => data_reg_packet_size_axi4_stream_master_1_1(30 downto 0),
      S(3) => u_ADPCMDeco_ip_axi_lite_inst_n_62,
      S(2) => u_ADPCMDeco_ip_axi_lite_inst_n_63,
      S(1) => u_ADPCMDeco_ip_axi_lite_inst_n_64,
      S(0) => u_ADPCMDeco_ip_axi_lite_inst_n_65,
      data_reg_axi_enable_1_1_reg => \^reset\,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[12]\(3) => u_ADPCMDeco_ip_axi_lite_inst_n_54,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[12]\(2) => u_ADPCMDeco_ip_axi_lite_inst_n_55,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[12]\(1) => u_ADPCMDeco_ip_axi_lite_inst_n_56,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[12]\(0) => u_ADPCMDeco_ip_axi_lite_inst_n_57,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[16]\(3) => u_ADPCMDeco_ip_axi_lite_inst_n_50,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[16]\(2) => u_ADPCMDeco_ip_axi_lite_inst_n_51,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[16]\(1) => u_ADPCMDeco_ip_axi_lite_inst_n_52,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[16]\(0) => u_ADPCMDeco_ip_axi_lite_inst_n_53,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[20]\(3) => u_ADPCMDeco_ip_axi_lite_inst_n_46,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[20]\(2) => u_ADPCMDeco_ip_axi_lite_inst_n_47,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[20]\(1) => u_ADPCMDeco_ip_axi_lite_inst_n_48,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[20]\(0) => u_ADPCMDeco_ip_axi_lite_inst_n_49,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[24]\(3) => u_ADPCMDeco_ip_axi_lite_inst_n_42,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[24]\(2) => u_ADPCMDeco_ip_axi_lite_inst_n_43,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[24]\(1) => u_ADPCMDeco_ip_axi_lite_inst_n_44,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[24]\(0) => u_ADPCMDeco_ip_axi_lite_inst_n_45,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[28]\(3) => u_ADPCMDeco_ip_axi_lite_inst_n_38,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[28]\(2) => u_ADPCMDeco_ip_axi_lite_inst_n_39,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[28]\(1) => u_ADPCMDeco_ip_axi_lite_inst_n_40,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[28]\(0) => u_ADPCMDeco_ip_axi_lite_inst_n_41,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]\(2) => u_ADPCMDeco_ip_axi_lite_inst_n_4,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]\(1) => u_ADPCMDeco_ip_axi_lite_inst_n_5,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[31]\(0) => u_ADPCMDeco_ip_axi_lite_inst_n_6,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[8]\(3) => u_ADPCMDeco_ip_axi_lite_inst_n_58,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[8]\(2) => u_ADPCMDeco_ip_axi_lite_inst_n_59,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[8]\(1) => u_ADPCMDeco_ip_axi_lite_inst_n_60,
      \data_reg_packet_size_axi4_stream_master_1_1_reg[8]\(0) => u_ADPCMDeco_ip_axi_lite_inst_n_61,
      reset_in => reset_in,
      write_axi_enable => write_axi_enable
    );
u_ADPCMDeco_ip_dut_inst: entity work.design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_dut
     port map (
      A(1) => \u_ADPCMDeco_ip_src_ADPCM_Decoder/u_Step_Size_Adaptor1/Relational_Operator5_relop\,
      A(0) => Switch_out1(19),
      D(11 downto 0) => in_rsvd(31 downto 20),
      \Delay_out1_reg[0]\(0) => \u_ADPCMDeco_ip_src_ADPCM_Decoder/Delay_out1\,
      E(0) => \^dut_enable\,
      IPCORE_CLK => IPCORE_CLK,
      O(1) => \u_ADPCMDeco_ip_src_ADPCM_Decoder/u_Step_Size_Adaptor1/p_0_in\,
      O(0) => u_ADPCMDeco_ip_dut_inst_n_47,
      \Out_tmp_reg[0]\ => u_ADPCMDeco_ip_dut_inst_n_48,
      \Out_tmp_reg[7]\ => u_ADPCMDeco_ip_dut_inst_n_49,
      Product1_out1_i_20(3) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_20,
      Product1_out1_i_20(2) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_21,
      Product1_out1_i_20(1) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_22,
      Product1_out1_i_20(0) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_23,
      Product1_out1_i_21(3) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_16,
      Product1_out1_i_21(2) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_17,
      Product1_out1_i_21(1) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_18,
      Product1_out1_i_21(0) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_19,
      \Product_out1_1_reg[0]__1\ => \^reset\,
      Q(11 downto 0) => in_rsvd_1(31 downto 20),
      S(3) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_0,
      S(2) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_1,
      S(1) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_2,
      S(0) => u_ADPCMDeco_ip_axi4_stream_slave_inst_n_3,
      \delayMatch_reg_reg[1]\ => \delayMatch_reg_reg[1]\,
      \in_rsvd_1_reg[31]\(0) => u_ADPCMDeco_ip_dut_inst_n_45,
      \read_reg_Out2[31]_i_4\(31 downto 0) => RESIZE0_in(31 downto 0),
      stateControl_2 => \u_ADPCMDeco_ip_src_ADPCM_Decoder/stateControl_2\,
      wr_din(31) => \u_ADPCMDeco_ip_src_ADPCM_Decoder/Gain1_out1_1__1\(52),
      wr_din(30 downto 0) => wr_din(30 downto 0)
    );
u_ADPCMDeco_ip_reset_sync_inst: entity work.design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip_reset_sync
     port map (
      IPCORE_CLK => IPCORE_CLK,
      reset_in => reset_in,
      reset_out_reg_0 => \^reset\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ADPCMDeco_ip_0_0 is
  port (
    IPCORE_CLK : in STD_LOGIC;
    IPCORE_RESETN : in STD_LOGIC;
    AXI4_Stream_Master_TREADY : in STD_LOGIC;
    AXI4_Stream_Slave_TDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    AXI4_Stream_Slave_TVALID : in STD_LOGIC;
    AXI4_Lite_ACLK : in STD_LOGIC;
    AXI4_Lite_ARESETN : in STD_LOGIC;
    AXI4_Lite_AWADDR : in STD_LOGIC_VECTOR ( 15 downto 0 );
    AXI4_Lite_AWVALID : in STD_LOGIC;
    AXI4_Lite_WDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    AXI4_Lite_WSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    AXI4_Lite_WVALID : in STD_LOGIC;
    AXI4_Lite_BREADY : in STD_LOGIC;
    AXI4_Lite_ARADDR : in STD_LOGIC_VECTOR ( 15 downto 0 );
    AXI4_Lite_ARVALID : in STD_LOGIC;
    AXI4_Lite_RREADY : in STD_LOGIC;
    AXI4_Stream_Master_TDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    AXI4_Stream_Master_TVALID : out STD_LOGIC;
    AXI4_Stream_Master_TLAST : out STD_LOGIC;
    AXI4_Stream_Slave_TREADY : out STD_LOGIC;
    AXI4_Lite_AWREADY : out STD_LOGIC;
    AXI4_Lite_WREADY : out STD_LOGIC;
    AXI4_Lite_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    AXI4_Lite_BVALID : out STD_LOGIC;
    AXI4_Lite_ARREADY : out STD_LOGIC;
    AXI4_Lite_RDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    AXI4_Lite_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    AXI4_Lite_RVALID : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_ADPCMDeco_ip_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_ADPCMDeco_ip_0_0 : entity is "design_1_ADPCMDeco_ip_0_0,ADPCMDeco_ip,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_ADPCMDeco_ip_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of design_1_ADPCMDeco_ip_0_0 : entity is "package_project";
  attribute x_core_info : string;
  attribute x_core_info of design_1_ADPCMDeco_ip_0_0 : entity is "ADPCMDeco_ip,Vivado 2020.2";
end design_1_ADPCMDeco_ip_0_0;

architecture STRUCTURE of design_1_ADPCMDeco_ip_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \delayMatch_reg_reg[1]_i_1_n_0\ : STD_LOGIC;
  signal dut_enable : STD_LOGIC;
  signal reset : STD_LOGIC;
  attribute x_interface_info : string;
  attribute x_interface_info of AXI4_Lite_ACLK : signal is "xilinx.com:signal:clock:1.0 AXI4_Lite_signal_clock CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of AXI4_Lite_ACLK : signal is "XIL_INTERFACENAME AXI4_Lite_signal_clock, ASSOCIATED_BUSIF AXI4_Lite, ASSOCIATED_RESET AXI4_Lite_ARESETN:AXI4_Lite_signal_reset, FREQ_HZ 20000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute x_interface_info of AXI4_Lite_ARESETN : signal is "xilinx.com:signal:reset:1.0 AXI4_Lite_signal_reset RST";
  attribute x_interface_parameter of AXI4_Lite_ARESETN : signal is "XIL_INTERFACENAME AXI4_Lite_signal_reset, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_interface_info of AXI4_Lite_ARREADY : signal is "xilinx.com:interface:aximm:1.0 AXI4_Lite ARREADY";
  attribute x_interface_info of AXI4_Lite_ARVALID : signal is "xilinx.com:interface:aximm:1.0 AXI4_Lite ARVALID";
  attribute x_interface_info of AXI4_Lite_AWREADY : signal is "xilinx.com:interface:aximm:1.0 AXI4_Lite AWREADY";
  attribute x_interface_info of AXI4_Lite_AWVALID : signal is "xilinx.com:interface:aximm:1.0 AXI4_Lite AWVALID";
  attribute x_interface_info of AXI4_Lite_BREADY : signal is "xilinx.com:interface:aximm:1.0 AXI4_Lite BREADY";
  attribute x_interface_info of AXI4_Lite_BVALID : signal is "xilinx.com:interface:aximm:1.0 AXI4_Lite BVALID";
  attribute x_interface_info of AXI4_Lite_RREADY : signal is "xilinx.com:interface:aximm:1.0 AXI4_Lite RREADY";
  attribute x_interface_info of AXI4_Lite_RVALID : signal is "xilinx.com:interface:aximm:1.0 AXI4_Lite RVALID";
  attribute x_interface_info of AXI4_Lite_WREADY : signal is "xilinx.com:interface:aximm:1.0 AXI4_Lite WREADY";
  attribute x_interface_info of AXI4_Lite_WVALID : signal is "xilinx.com:interface:aximm:1.0 AXI4_Lite WVALID";
  attribute x_interface_info of AXI4_Stream_Master_TLAST : signal is "xilinx.com:interface:axis:1.0 AXI4_Stream_Master TLAST";
  attribute x_interface_info of AXI4_Stream_Master_TREADY : signal is "xilinx.com:interface:axis:1.0 AXI4_Stream_Master TREADY";
  attribute x_interface_parameter of AXI4_Stream_Master_TREADY : signal is "XIL_INTERFACENAME AXI4_Stream_Master, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 20000000, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute x_interface_info of AXI4_Stream_Master_TVALID : signal is "xilinx.com:interface:axis:1.0 AXI4_Stream_Master TVALID";
  attribute x_interface_info of AXI4_Stream_Slave_TREADY : signal is "xilinx.com:interface:axis:1.0 AXI4_Stream_Slave TREADY";
  attribute x_interface_info of AXI4_Stream_Slave_TVALID : signal is "xilinx.com:interface:axis:1.0 AXI4_Stream_Slave TVALID";
  attribute x_interface_info of IPCORE_CLK : signal is "xilinx.com:signal:clock:1.0 IPCORE_CLK CLK";
  attribute x_interface_parameter of IPCORE_CLK : signal is "XIL_INTERFACENAME IPCORE_CLK, ASSOCIATED_RESET IPCORE_RESETN, ASSOCIATED_BUSIF AXI4_Stream_Master:AXI4_Stream_Slave, FREQ_HZ 20000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute x_interface_info of IPCORE_RESETN : signal is "xilinx.com:signal:reset:1.0 IPCORE_RESETN RST";
  attribute x_interface_parameter of IPCORE_RESETN : signal is "XIL_INTERFACENAME IPCORE_RESETN, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_interface_info of AXI4_Lite_ARADDR : signal is "xilinx.com:interface:aximm:1.0 AXI4_Lite ARADDR";
  attribute x_interface_info of AXI4_Lite_AWADDR : signal is "xilinx.com:interface:aximm:1.0 AXI4_Lite AWADDR";
  attribute x_interface_parameter of AXI4_Lite_AWADDR : signal is "XIL_INTERFACENAME AXI4_Lite, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 20000000, ID_WIDTH 0, ADDR_WIDTH 16, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute x_interface_info of AXI4_Lite_BRESP : signal is "xilinx.com:interface:aximm:1.0 AXI4_Lite BRESP";
  attribute x_interface_info of AXI4_Lite_RDATA : signal is "xilinx.com:interface:aximm:1.0 AXI4_Lite RDATA";
  attribute x_interface_info of AXI4_Lite_RRESP : signal is "xilinx.com:interface:aximm:1.0 AXI4_Lite RRESP";
  attribute x_interface_info of AXI4_Lite_WDATA : signal is "xilinx.com:interface:aximm:1.0 AXI4_Lite WDATA";
  attribute x_interface_info of AXI4_Lite_WSTRB : signal is "xilinx.com:interface:aximm:1.0 AXI4_Lite WSTRB";
  attribute x_interface_info of AXI4_Stream_Master_TDATA : signal is "xilinx.com:interface:axis:1.0 AXI4_Stream_Master TDATA";
  attribute x_interface_info of AXI4_Stream_Slave_TDATA : signal is "xilinx.com:interface:axis:1.0 AXI4_Stream_Slave TDATA";
  attribute x_interface_parameter of AXI4_Stream_Slave_TDATA : signal is "XIL_INTERFACENAME AXI4_Stream_Slave, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 20000000, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0";
begin
  AXI4_Lite_BRESP(1) <= \<const0>\;
  AXI4_Lite_BRESP(0) <= \<const0>\;
  AXI4_Lite_RRESP(1) <= \<const0>\;
  AXI4_Lite_RRESP(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.design_1_ADPCMDeco_ip_0_0_ADPCMDeco_ip
     port map (
      AXI4_Lite_ACLK => AXI4_Lite_ACLK,
      AXI4_Lite_ARADDR(6 downto 0) => AXI4_Lite_ARADDR(8 downto 2),
      AXI4_Lite_ARESETN => AXI4_Lite_ARESETN,
      AXI4_Lite_ARREADY => AXI4_Lite_ARREADY,
      AXI4_Lite_ARVALID => AXI4_Lite_ARVALID,
      AXI4_Lite_AWADDR(13 downto 0) => AXI4_Lite_AWADDR(15 downto 2),
      AXI4_Lite_AWREADY => AXI4_Lite_AWREADY,
      AXI4_Lite_AWVALID => AXI4_Lite_AWVALID,
      AXI4_Lite_BREADY => AXI4_Lite_BREADY,
      AXI4_Lite_BVALID => AXI4_Lite_BVALID,
      AXI4_Lite_RDATA(31 downto 0) => AXI4_Lite_RDATA(31 downto 0),
      AXI4_Lite_RREADY => AXI4_Lite_RREADY,
      AXI4_Lite_RVALID => AXI4_Lite_RVALID,
      AXI4_Lite_WDATA(31 downto 0) => AXI4_Lite_WDATA(31 downto 0),
      AXI4_Lite_WREADY => AXI4_Lite_WREADY,
      AXI4_Lite_WSTRB(3 downto 0) => AXI4_Lite_WSTRB(3 downto 0),
      AXI4_Lite_WVALID => AXI4_Lite_WVALID,
      AXI4_Stream_Master_TDATA(31 downto 0) => AXI4_Stream_Master_TDATA(31 downto 0),
      AXI4_Stream_Master_TLAST => AXI4_Stream_Master_TLAST,
      AXI4_Stream_Master_TREADY => AXI4_Stream_Master_TREADY,
      AXI4_Stream_Slave_TDATA(11 downto 0) => AXI4_Stream_Slave_TDATA(11 downto 0),
      AXI4_Stream_Slave_TREADY => AXI4_Stream_Slave_TREADY,
      AXI4_Stream_Slave_TVALID => AXI4_Stream_Slave_TVALID,
      IPCORE_CLK => IPCORE_CLK,
      IPCORE_RESETN => IPCORE_RESETN,
      \delayMatch_reg_reg[1]\ => \delayMatch_reg_reg[1]_i_1_n_0\,
      dut_enable => dut_enable,
      out_valid_reg => AXI4_Stream_Master_TVALID,
      reset => reset
    );
\delayMatch_reg_reg[1]_i_1\: unisim.vcomponents.FDCE
     port map (
      C => IPCORE_CLK,
      CE => dut_enable,
      CLR => reset,
      D => '1',
      Q => \delayMatch_reg_reg[1]_i_1_n_0\
    );
end STRUCTURE;
