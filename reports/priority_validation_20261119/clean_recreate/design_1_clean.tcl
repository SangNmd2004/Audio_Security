
################################################################
# This is a generated script based on design: design_1
#
# Though there are limitations about the generated script,
# the main purpose of this utility is to make learning
# IP Integrator Tcl commands easier.
################################################################

namespace eval _tcl {
proc get_script_folder {} {
   set script_path [file normalize [info script]]
   set script_folder [file dirname $script_path]
   return $script_folder
}
}
variable script_folder
set script_folder [_tcl::get_script_folder]

################################################################
# Check if script is running in correct Vivado version.
################################################################
set scripts_vivado_version 2020.2
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   catch {common::send_gid_msg -ssname BD::TCL -id 2041 -severity "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_bd_tcl to create an updated script."}

   return 1
}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source design_1_script.tcl


# The design that will be created by this Tcl script contains the following 
# module references:
# aes_ccm_stream_wrapper_v3, bpsk_mapper, hop_test_observer, loopback_rx_wrapper_v3, prf_hopper_top, security_trng_axi

# Please add the sources of those modules before sourcing this Tcl script.

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xc7z020clg484-1
   set_property BOARD_PART xilinx.com:zc702:part0:1.4 [current_project]
}


# CHANGE DESIGN NAME HERE
variable design_name
set design_name design_1

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_gid_msg -ssname BD::TCL -id 2001 -severity "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_gid_msg -ssname BD::TCL -id 2002 -severity "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES: 
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_gid_msg -ssname BD::TCL -id 2003 -severity "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_gid_msg -ssname BD::TCL -id 2004 -severity "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_gid_msg -ssname BD::TCL -id 2005 -severity "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_gid_msg -ssname BD::TCL -id 2006 -severity "ERROR" $errMsg}
   return $nRet
}

set bCheckIPsPassed 1
##################################################################
# CHECK IPs
##################################################################
set bCheckIPs 1
if { $bCheckIPs == 1 } {
   set list_check_ips "\ 
xilinx.com:ip:ADPCMDeco_ip:1.2\
xilinx.com:ip:ADPCMEnco_ip:1.0\
xilinx.com:ip:xlconstant:1.1\
xilinx.com:ip:axi_dma:7.1\
xilinx.com:ip:axi_quad_spi:3.2\
xilinx.com:ip:axis_broadcaster:1.1\
xilinx.com:ip:axis_data_fifo:2.0\
xilinx.com:ip:cic_compiler:4.0\
xilinx.com:ip:dds_compiler:6.0\
xilinx.com:ip:fir_compiler:7.2\
xilinx.com:ip:ila:6.2\
xilinx.com:ip:mult_gen:12.0\
xilinx.com:ip:proc_sys_reset:5.0\
xilinx.com:ip:processing_system7:5.5\
xilinx.com:ip:selectio_wiz:5.1\
xilinx.com:ip:system_ila:1.1\
xilinx.com:ip:util_ds_buf:2.1\
xilinx.com:ip:xlconcat:2.1\
xilinx.com:ip:xlslice:1.0\
"

   set list_ips_missing ""
   common::send_gid_msg -ssname BD::TCL -id 2011 -severity "INFO" "Checking if the following IPs exist in the project's IP catalog: $list_check_ips ."

   foreach ip_vlnv $list_check_ips {
      set ip_obj [get_ipdefs -all $ip_vlnv]
      if { $ip_obj eq "" } {
         lappend list_ips_missing $ip_vlnv
      }
   }

   if { $list_ips_missing ne "" } {
      catch {common::send_gid_msg -ssname BD::TCL -id 2012 -severity "ERROR" "The following IPs are not found in the IP Catalog:\n  $list_ips_missing\n\nResolution: Please add the repository containing the IP(s) to the project." }
      set bCheckIPsPassed 0
   }

}

##################################################################
# CHECK Modules
##################################################################
set bCheckModules 1
if { $bCheckModules == 1 } {
   set list_check_mods "\ 
aes_ccm_stream_wrapper_v3\
bpsk_mapper\
hop_test_observer\
loopback_rx_wrapper_v3\
prf_hopper_top\
security_trng_axi\
"

   set list_mods_missing ""
   common::send_gid_msg -ssname BD::TCL -id 2020 -severity "INFO" "Checking if the following modules exist in the project's sources: $list_check_mods ."

   foreach mod_vlnv $list_check_mods {
      if { [can_resolve_reference $mod_vlnv] == 0 } {
         lappend list_mods_missing $mod_vlnv
      }
   }

   if { $list_mods_missing ne "" } {
      catch {common::send_gid_msg -ssname BD::TCL -id 2021 -severity "ERROR" "The following module(s) are not found in the project: $list_mods_missing" }
      common::send_gid_msg -ssname BD::TCL -id 2022 -severity "INFO" "Please add source files for the missing module(s) above."
      set bCheckIPsPassed 0
   }
}

if { $bCheckIPsPassed != 1 } {
  common::send_gid_msg -ssname BD::TCL -id 2023 -severity "WARNING" "Will not continue with creation of design due to the error(s) above."
  return 3
}

##################################################################
# DESIGN PROCs
##################################################################



# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder
  variable design_name

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports
  set DDR [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:ddrx_rtl:1.0 DDR ]

  set FIXED_IO [ create_bd_intf_port -mode Master -vlnv xilinx.com:display_processing_system7:fixedio_rtl:1.0 FIXED_IO ]


  # Create ports
  set DAC_ALIGN_N [ create_bd_port -dir O -from 0 -to 0 -type clk DAC_ALIGN_N ]
  set DAC_ALIGN_P [ create_bd_port -dir O -from 0 -to 0 -type clk DAC_ALIGN_P ]
  set DAC_CLK_N [ create_bd_port -dir O -from 0 -to 0 -type clk DAC_CLK_N ]
  set DAC_CLK_P [ create_bd_port -dir O -from 0 -to 0 -type clk DAC_CLK_P ]
  set DAC_CS [ create_bd_port -dir O -from 0 -to 0 DAC_CS ]
  set DAC_DATACLK_N [ create_bd_port -dir O -from 0 -to 0 -type clk DAC_DATACLK_N ]
  set DAC_DATACLK_P [ create_bd_port -dir O -from 0 -to 0 -type clk DAC_DATACLK_P ]
  set DAC_DATA_N [ create_bd_port -dir O -from 13 -to 0 DAC_DATA_N ]
  set DAC_DATA_P [ create_bd_port -dir O -from 13 -to 0 DAC_DATA_P ]
  set DAC_SCK [ create_bd_port -dir O DAC_SCK ]
  set DAC_SDI [ create_bd_port -dir O DAC_SDI ]
  set DAC_SDO [ create_bd_port -dir I DAC_SDO ]
  set DAC_SYNC_N [ create_bd_port -dir O -from 0 -to 0 -type clk DAC_SYNC_N ]
  set DAC_SYNC_P [ create_bd_port -dir O -from 0 -to 0 -type clk DAC_SYNC_P ]
  set SPI0_MISO_I_0 [ create_bd_port -dir I SPI0_MISO_I_0 ]
  set SPI0_MOSI_O_0 [ create_bd_port -dir O SPI0_MOSI_O_0 ]
  set SPI0_SCLK_O_0 [ create_bd_port -dir O SPI0_SCLK_O_0 ]
  set SPI0_SS_O_0 [ create_bd_port -dir O SPI0_SS_O_0 ]
  set SPI1_MISO_I_0 [ create_bd_port -dir I SPI1_MISO_I_0 ]
  set SPI1_MOSI_O_0 [ create_bd_port -dir O SPI1_MOSI_O_0 ]
  set SPI1_SCLK_O_0 [ create_bd_port -dir O SPI1_SCLK_O_0 ]
  set SPI1_SS_O_0 [ create_bd_port -dir O SPI1_SS_O_0 ]

  # Create instance: ADPCMDeco_ip_0, and set properties
  set ADPCMDeco_ip_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:ADPCMDeco_ip:1.2 ADPCMDeco_ip_0 ]

  # Create instance: ADPCMEnco_ip_0, and set properties
  set ADPCMEnco_ip_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:ADPCMEnco_ip:1.0 ADPCMEnco_ip_0 ]

  # Create instance: GND, and set properties
  set GND [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 GND ]
  set_property -dict [ list \
   CONFIG.CONST_VAL {0} \
 ] $GND

  # Create instance: GND1, and set properties
  set GND1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 GND1 ]
  set_property -dict [ list \
   CONFIG.CONST_VAL {0} \
 ] $GND1

  # Create instance: GND2, and set properties
  set GND2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 GND2 ]
  set_property -dict [ list \
   CONFIG.CONST_VAL {0} \
 ] $GND2

  # Create instance: aes_ccm_stream_wrapp_0, and set properties
  set block_name aes_ccm_stream_wrapper_v3
  set block_cell_name aes_ccm_stream_wrapp_0
  if { [catch {set aes_ccm_stream_wrapp_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $aes_ccm_stream_wrapp_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: axi_dma_0, and set properties
  set axi_dma_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_dma:7.1 axi_dma_0 ]
  set_property -dict [ list \
   CONFIG.c_include_sg {1} \
   CONFIG.c_sg_include_stscntrl_strm {0} \
   CONFIG.c_sg_length_width {26} \
 ] $axi_dma_0

  # Create instance: axi_mem_intercon, and set properties
  set axi_mem_intercon [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_interconnect:2.1 axi_mem_intercon ]
  set_property -dict [ list \
   CONFIG.ENABLE_ADVANCED_OPTIONS {0} \
   CONFIG.ENABLE_PROTOCOL_CHECKERS {0} \
   CONFIG.M00_HAS_DATA_FIFO {0} \
   CONFIG.M00_HAS_REGSLICE {0} \
   CONFIG.M00_ISSUANCE {0} \
   CONFIG.M00_SECURE {0} \
   CONFIG.M01_HAS_DATA_FIFO {0} \
   CONFIG.M01_HAS_REGSLICE {0} \
   CONFIG.M01_ISSUANCE {0} \
   CONFIG.M01_SECURE {0} \
   CONFIG.M02_HAS_DATA_FIFO {0} \
   CONFIG.M02_HAS_REGSLICE {0} \
   CONFIG.M02_ISSUANCE {0} \
   CONFIG.M02_SECURE {0} \
   CONFIG.M03_HAS_DATA_FIFO {0} \
   CONFIG.M03_HAS_REGSLICE {0} \
   CONFIG.M03_ISSUANCE {0} \
   CONFIG.M03_SECURE {0} \
   CONFIG.M04_HAS_DATA_FIFO {0} \
   CONFIG.M04_HAS_REGSLICE {0} \
   CONFIG.M04_ISSUANCE {0} \
   CONFIG.M04_SECURE {0} \
   CONFIG.M05_HAS_DATA_FIFO {0} \
   CONFIG.M05_HAS_REGSLICE {0} \
   CONFIG.M05_ISSUANCE {0} \
   CONFIG.M05_SECURE {0} \
   CONFIG.M06_HAS_DATA_FIFO {0} \
   CONFIG.M06_HAS_REGSLICE {0} \
   CONFIG.M06_ISSUANCE {0} \
   CONFIG.M06_SECURE {0} \
   CONFIG.M07_HAS_DATA_FIFO {0} \
   CONFIG.M07_HAS_REGSLICE {0} \
   CONFIG.M07_ISSUANCE {0} \
   CONFIG.M07_SECURE {0} \
   CONFIG.M08_HAS_DATA_FIFO {0} \
   CONFIG.M08_HAS_REGSLICE {0} \
   CONFIG.M08_ISSUANCE {0} \
   CONFIG.M08_SECURE {0} \
   CONFIG.M09_HAS_DATA_FIFO {0} \
   CONFIG.M09_HAS_REGSLICE {0} \
   CONFIG.M09_ISSUANCE {0} \
   CONFIG.M09_SECURE {0} \
   CONFIG.M10_HAS_DATA_FIFO {0} \
   CONFIG.M10_HAS_REGSLICE {0} \
   CONFIG.M10_ISSUANCE {0} \
   CONFIG.M10_SECURE {0} \
   CONFIG.M11_HAS_DATA_FIFO {0} \
   CONFIG.M11_HAS_REGSLICE {0} \
   CONFIG.M11_ISSUANCE {0} \
   CONFIG.M11_SECURE {0} \
   CONFIG.M12_HAS_DATA_FIFO {0} \
   CONFIG.M12_HAS_REGSLICE {0} \
   CONFIG.M12_ISSUANCE {0} \
   CONFIG.M12_SECURE {0} \
   CONFIG.M13_HAS_DATA_FIFO {0} \
   CONFIG.M13_HAS_REGSLICE {0} \
   CONFIG.M13_ISSUANCE {0} \
   CONFIG.M13_SECURE {0} \
   CONFIG.M14_HAS_DATA_FIFO {0} \
   CONFIG.M14_HAS_REGSLICE {0} \
   CONFIG.M14_ISSUANCE {0} \
   CONFIG.M14_SECURE {0} \
   CONFIG.M15_HAS_DATA_FIFO {0} \
   CONFIG.M15_HAS_REGSLICE {0} \
   CONFIG.M15_ISSUANCE {0} \
   CONFIG.M15_SECURE {0} \
   CONFIG.M16_HAS_DATA_FIFO {0} \
   CONFIG.M16_HAS_REGSLICE {0} \
   CONFIG.M16_ISSUANCE {0} \
   CONFIG.M16_SECURE {0} \
   CONFIG.M17_HAS_DATA_FIFO {0} \
   CONFIG.M17_HAS_REGSLICE {0} \
   CONFIG.M17_ISSUANCE {0} \
   CONFIG.M17_SECURE {0} \
   CONFIG.M18_HAS_DATA_FIFO {0} \
   CONFIG.M18_HAS_REGSLICE {0} \
   CONFIG.M18_ISSUANCE {0} \
   CONFIG.M18_SECURE {0} \
   CONFIG.M19_HAS_DATA_FIFO {0} \
   CONFIG.M19_HAS_REGSLICE {0} \
   CONFIG.M19_ISSUANCE {0} \
   CONFIG.M19_SECURE {0} \
   CONFIG.M20_HAS_DATA_FIFO {0} \
   CONFIG.M20_HAS_REGSLICE {0} \
   CONFIG.M20_ISSUANCE {0} \
   CONFIG.M20_SECURE {0} \
   CONFIG.M21_HAS_DATA_FIFO {0} \
   CONFIG.M21_HAS_REGSLICE {0} \
   CONFIG.M21_ISSUANCE {0} \
   CONFIG.M21_SECURE {0} \
   CONFIG.M22_HAS_DATA_FIFO {0} \
   CONFIG.M22_HAS_REGSLICE {0} \
   CONFIG.M22_ISSUANCE {0} \
   CONFIG.M22_SECURE {0} \
   CONFIG.M23_HAS_DATA_FIFO {0} \
   CONFIG.M23_HAS_REGSLICE {0} \
   CONFIG.M23_ISSUANCE {0} \
   CONFIG.M23_SECURE {0} \
   CONFIG.M24_HAS_DATA_FIFO {0} \
   CONFIG.M24_HAS_REGSLICE {0} \
   CONFIG.M24_ISSUANCE {0} \
   CONFIG.M24_SECURE {0} \
   CONFIG.M25_HAS_DATA_FIFO {0} \
   CONFIG.M25_HAS_REGSLICE {0} \
   CONFIG.M25_ISSUANCE {0} \
   CONFIG.M25_SECURE {0} \
   CONFIG.M26_HAS_DATA_FIFO {0} \
   CONFIG.M26_HAS_REGSLICE {0} \
   CONFIG.M26_ISSUANCE {0} \
   CONFIG.M26_SECURE {0} \
   CONFIG.M27_HAS_DATA_FIFO {0} \
   CONFIG.M27_HAS_REGSLICE {0} \
   CONFIG.M27_ISSUANCE {0} \
   CONFIG.M27_SECURE {0} \
   CONFIG.M28_HAS_DATA_FIFO {0} \
   CONFIG.M28_HAS_REGSLICE {0} \
   CONFIG.M28_ISSUANCE {0} \
   CONFIG.M28_SECURE {0} \
   CONFIG.M29_HAS_DATA_FIFO {0} \
   CONFIG.M29_HAS_REGSLICE {0} \
   CONFIG.M29_ISSUANCE {0} \
   CONFIG.M29_SECURE {0} \
   CONFIG.M30_HAS_DATA_FIFO {0} \
   CONFIG.M30_HAS_REGSLICE {0} \
   CONFIG.M30_ISSUANCE {0} \
   CONFIG.M30_SECURE {0} \
   CONFIG.M31_HAS_DATA_FIFO {0} \
   CONFIG.M31_HAS_REGSLICE {0} \
   CONFIG.M31_ISSUANCE {0} \
   CONFIG.M31_SECURE {0} \
   CONFIG.M32_HAS_DATA_FIFO {0} \
   CONFIG.M32_HAS_REGSLICE {0} \
   CONFIG.M32_ISSUANCE {0} \
   CONFIG.M32_SECURE {0} \
   CONFIG.M33_HAS_DATA_FIFO {0} \
   CONFIG.M33_HAS_REGSLICE {0} \
   CONFIG.M33_ISSUANCE {0} \
   CONFIG.M33_SECURE {0} \
   CONFIG.M34_HAS_DATA_FIFO {0} \
   CONFIG.M34_HAS_REGSLICE {0} \
   CONFIG.M34_ISSUANCE {0} \
   CONFIG.M34_SECURE {0} \
   CONFIG.M35_HAS_DATA_FIFO {0} \
   CONFIG.M35_HAS_REGSLICE {0} \
   CONFIG.M35_ISSUANCE {0} \
   CONFIG.M35_SECURE {0} \
   CONFIG.M36_HAS_DATA_FIFO {0} \
   CONFIG.M36_HAS_REGSLICE {0} \
   CONFIG.M36_ISSUANCE {0} \
   CONFIG.M36_SECURE {0} \
   CONFIG.M37_HAS_DATA_FIFO {0} \
   CONFIG.M37_HAS_REGSLICE {0} \
   CONFIG.M37_ISSUANCE {0} \
   CONFIG.M37_SECURE {0} \
   CONFIG.M38_HAS_DATA_FIFO {0} \
   CONFIG.M38_HAS_REGSLICE {0} \
   CONFIG.M38_ISSUANCE {0} \
   CONFIG.M38_SECURE {0} \
   CONFIG.M39_HAS_DATA_FIFO {0} \
   CONFIG.M39_HAS_REGSLICE {0} \
   CONFIG.M39_ISSUANCE {0} \
   CONFIG.M39_SECURE {0} \
   CONFIG.M40_HAS_DATA_FIFO {0} \
   CONFIG.M40_HAS_REGSLICE {0} \
   CONFIG.M40_ISSUANCE {0} \
   CONFIG.M40_SECURE {0} \
   CONFIG.M41_HAS_DATA_FIFO {0} \
   CONFIG.M41_HAS_REGSLICE {0} \
   CONFIG.M41_ISSUANCE {0} \
   CONFIG.M41_SECURE {0} \
   CONFIG.M42_HAS_DATA_FIFO {0} \
   CONFIG.M42_HAS_REGSLICE {0} \
   CONFIG.M42_ISSUANCE {0} \
   CONFIG.M42_SECURE {0} \
   CONFIG.M43_HAS_DATA_FIFO {0} \
   CONFIG.M43_HAS_REGSLICE {0} \
   CONFIG.M43_ISSUANCE {0} \
   CONFIG.M43_SECURE {0} \
   CONFIG.M44_HAS_DATA_FIFO {0} \
   CONFIG.M44_HAS_REGSLICE {0} \
   CONFIG.M44_ISSUANCE {0} \
   CONFIG.M44_SECURE {0} \
   CONFIG.M45_HAS_DATA_FIFO {0} \
   CONFIG.M45_HAS_REGSLICE {0} \
   CONFIG.M45_ISSUANCE {0} \
   CONFIG.M45_SECURE {0} \
   CONFIG.M46_HAS_DATA_FIFO {0} \
   CONFIG.M46_HAS_REGSLICE {0} \
   CONFIG.M46_ISSUANCE {0} \
   CONFIG.M46_SECURE {0} \
   CONFIG.M47_HAS_DATA_FIFO {0} \
   CONFIG.M47_HAS_REGSLICE {0} \
   CONFIG.M47_ISSUANCE {0} \
   CONFIG.M47_SECURE {0} \
   CONFIG.M48_HAS_DATA_FIFO {0} \
   CONFIG.M48_HAS_REGSLICE {0} \
   CONFIG.M48_ISSUANCE {0} \
   CONFIG.M48_SECURE {0} \
   CONFIG.M49_HAS_DATA_FIFO {0} \
   CONFIG.M49_HAS_REGSLICE {0} \
   CONFIG.M49_ISSUANCE {0} \
   CONFIG.M49_SECURE {0} \
   CONFIG.M50_HAS_DATA_FIFO {0} \
   CONFIG.M50_HAS_REGSLICE {0} \
   CONFIG.M50_ISSUANCE {0} \
   CONFIG.M50_SECURE {0} \
   CONFIG.M51_HAS_DATA_FIFO {0} \
   CONFIG.M51_HAS_REGSLICE {0} \
   CONFIG.M51_ISSUANCE {0} \
   CONFIG.M51_SECURE {0} \
   CONFIG.M52_HAS_DATA_FIFO {0} \
   CONFIG.M52_HAS_REGSLICE {0} \
   CONFIG.M52_ISSUANCE {0} \
   CONFIG.M52_SECURE {0} \
   CONFIG.M53_HAS_DATA_FIFO {0} \
   CONFIG.M53_HAS_REGSLICE {0} \
   CONFIG.M53_ISSUANCE {0} \
   CONFIG.M53_SECURE {0} \
   CONFIG.M54_HAS_DATA_FIFO {0} \
   CONFIG.M54_HAS_REGSLICE {0} \
   CONFIG.M54_ISSUANCE {0} \
   CONFIG.M54_SECURE {0} \
   CONFIG.M55_HAS_DATA_FIFO {0} \
   CONFIG.M55_HAS_REGSLICE {0} \
   CONFIG.M55_ISSUANCE {0} \
   CONFIG.M55_SECURE {0} \
   CONFIG.M56_HAS_DATA_FIFO {0} \
   CONFIG.M56_HAS_REGSLICE {0} \
   CONFIG.M56_ISSUANCE {0} \
   CONFIG.M56_SECURE {0} \
   CONFIG.M57_HAS_DATA_FIFO {0} \
   CONFIG.M57_HAS_REGSLICE {0} \
   CONFIG.M57_ISSUANCE {0} \
   CONFIG.M57_SECURE {0} \
   CONFIG.M58_HAS_DATA_FIFO {0} \
   CONFIG.M58_HAS_REGSLICE {0} \
   CONFIG.M58_ISSUANCE {0} \
   CONFIG.M58_SECURE {0} \
   CONFIG.M59_HAS_DATA_FIFO {0} \
   CONFIG.M59_HAS_REGSLICE {0} \
   CONFIG.M59_ISSUANCE {0} \
   CONFIG.M59_SECURE {0} \
   CONFIG.M60_HAS_DATA_FIFO {0} \
   CONFIG.M60_HAS_REGSLICE {0} \
   CONFIG.M60_ISSUANCE {0} \
   CONFIG.M60_SECURE {0} \
   CONFIG.M61_HAS_DATA_FIFO {0} \
   CONFIG.M61_HAS_REGSLICE {0} \
   CONFIG.M61_ISSUANCE {0} \
   CONFIG.M61_SECURE {0} \
   CONFIG.M62_HAS_DATA_FIFO {0} \
   CONFIG.M62_HAS_REGSLICE {0} \
   CONFIG.M62_ISSUANCE {0} \
   CONFIG.M62_SECURE {0} \
   CONFIG.M63_HAS_DATA_FIFO {0} \
   CONFIG.M63_HAS_REGSLICE {0} \
   CONFIG.M63_ISSUANCE {0} \
   CONFIG.M63_SECURE {0} \
   CONFIG.NUM_MI {1} \
   CONFIG.NUM_SI {3} \
   CONFIG.PCHK_MAX_RD_BURSTS {2} \
   CONFIG.PCHK_MAX_WR_BURSTS {2} \
   CONFIG.PCHK_WAITS {0} \
   CONFIG.S00_ARB_PRIORITY {0} \
   CONFIG.S00_HAS_DATA_FIFO {0} \
   CONFIG.S00_HAS_REGSLICE {0} \
   CONFIG.S01_ARB_PRIORITY {0} \
   CONFIG.S01_HAS_DATA_FIFO {0} \
   CONFIG.S01_HAS_REGSLICE {0} \
   CONFIG.S02_ARB_PRIORITY {0} \
   CONFIG.S02_HAS_DATA_FIFO {0} \
   CONFIG.S02_HAS_REGSLICE {0} \
   CONFIG.S03_ARB_PRIORITY {0} \
   CONFIG.S03_HAS_DATA_FIFO {0} \
   CONFIG.S03_HAS_REGSLICE {0} \
   CONFIG.S04_ARB_PRIORITY {0} \
   CONFIG.S04_HAS_DATA_FIFO {0} \
   CONFIG.S04_HAS_REGSLICE {0} \
   CONFIG.S05_ARB_PRIORITY {0} \
   CONFIG.S05_HAS_DATA_FIFO {0} \
   CONFIG.S05_HAS_REGSLICE {0} \
   CONFIG.S06_ARB_PRIORITY {0} \
   CONFIG.S06_HAS_DATA_FIFO {0} \
   CONFIG.S06_HAS_REGSLICE {0} \
   CONFIG.S07_ARB_PRIORITY {0} \
   CONFIG.S07_HAS_DATA_FIFO {0} \
   CONFIG.S07_HAS_REGSLICE {0} \
   CONFIG.S08_ARB_PRIORITY {0} \
   CONFIG.S08_HAS_DATA_FIFO {0} \
   CONFIG.S08_HAS_REGSLICE {0} \
   CONFIG.S09_ARB_PRIORITY {0} \
   CONFIG.S09_HAS_DATA_FIFO {0} \
   CONFIG.S09_HAS_REGSLICE {0} \
   CONFIG.S10_ARB_PRIORITY {0} \
   CONFIG.S10_HAS_DATA_FIFO {0} \
   CONFIG.S10_HAS_REGSLICE {0} \
   CONFIG.S11_ARB_PRIORITY {0} \
   CONFIG.S11_HAS_DATA_FIFO {0} \
   CONFIG.S11_HAS_REGSLICE {0} \
   CONFIG.S12_ARB_PRIORITY {0} \
   CONFIG.S12_HAS_DATA_FIFO {0} \
   CONFIG.S12_HAS_REGSLICE {0} \
   CONFIG.S13_ARB_PRIORITY {0} \
   CONFIG.S13_HAS_DATA_FIFO {0} \
   CONFIG.S13_HAS_REGSLICE {0} \
   CONFIG.S14_ARB_PRIORITY {0} \
   CONFIG.S14_HAS_DATA_FIFO {0} \
   CONFIG.S14_HAS_REGSLICE {0} \
   CONFIG.S15_ARB_PRIORITY {0} \
   CONFIG.S15_HAS_DATA_FIFO {0} \
   CONFIG.S15_HAS_REGSLICE {0} \
   CONFIG.STRATEGY {0} \
   CONFIG.SYNCHRONIZATION_STAGES {3} \
   CONFIG.XBAR_DATA_WIDTH {32} \
 ] $axi_mem_intercon

  # Create instance: axi_quad_spi_0, and set properties
  set axi_quad_spi_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_quad_spi:3.2 axi_quad_spi_0 ]
  set_property -dict [ list \
   CONFIG.C_USE_STARTUP {0} \
 ] $axi_quad_spi_0

  # Create instance: axis_broadcaster_0, and set properties
  set axis_broadcaster_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_broadcaster:1.1 axis_broadcaster_0 ]

  # Create instance: axis_data_fifo_0, and set properties
  set axis_data_fifo_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_data_fifo:2.0 axis_data_fifo_0 ]
  set_property -dict [ list \
   CONFIG.IS_ACLK_ASYNC {1} \
 ] $axis_data_fifo_0

  # Create instance: bpsk_mapper_0, and set properties
  set block_name bpsk_mapper
  set block_cell_name bpsk_mapper_0
  if { [catch {set bpsk_mapper_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bpsk_mapper_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: cic_compiler_0, and set properties
  set cic_compiler_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:cic_compiler:4.0 cic_compiler_0 ]
  set_property -dict [ list \
   CONFIG.Clock_Frequency {200} \
   CONFIG.Fixed_Or_Initial_Rate {40} \
   CONFIG.HAS_DOUT_TREADY {false} \
   CONFIG.Input_Data_Width {32} \
   CONFIG.Input_Sample_Frequency {5} \
   CONFIG.Maximum_Rate {40} \
   CONFIG.Minimum_Rate {40} \
   CONFIG.Output_Data_Width {43} \
   CONFIG.Quantization {Truncation} \
   CONFIG.SamplePeriod {40} \
   CONFIG.Sample_Rate_Changes {Fixed} \
 ] $cic_compiler_0

  # Create instance: dds_compiler_0, and set properties
  set dds_compiler_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:dds_compiler:6.0 dds_compiler_0 ]
  set_property -dict [ list \
   CONFIG.DATA_Has_TLAST {Not_Required} \
   CONFIG.Latency {9} \
   CONFIG.Latency_Configuration {Auto} \
   CONFIG.Noise_Shaping {Auto} \
   CONFIG.Optimization_Goal {Speed} \
   CONFIG.Output_Frequency1 {0} \
   CONFIG.Output_Selection {Sine} \
   CONFIG.Output_Width {12} \
   CONFIG.PINC1 {0} \
   CONFIG.Phase_Increment {Streaming} \
   CONFIG.Phase_Width {28} \
   CONFIG.S_PHASE_Has_TUSER {Not_Required} \
   CONFIG.Spurious_Free_Dynamic_Range {72} \
 ] $dds_compiler_0

  # Create instance: fir_compiler_0, and set properties
  set fir_compiler_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:fir_compiler:7.2 fir_compiler_0 ]
  set_property -dict [ list \
   CONFIG.Clock_Frequency {50} \
   CONFIG.CoefficientSource {COE_File} \
   CONFIG.CoefficientVector {6,0,-4,-3,5,6,-6,-13,7,44,64,44,7,-13,-6,6,5,-3,-4,0,6} \
   CONFIG.Coefficient_File {D:/XilinxProjects/project_3/rrc_filter.coe} \
   CONFIG.Coefficient_Fractional_Bits {0} \
   CONFIG.Coefficient_Sets {1} \
   CONFIG.Coefficient_Sign {Signed} \
   CONFIG.Coefficient_Structure {Inferred} \
   CONFIG.Coefficient_Width {16} \
   CONFIG.ColumnConfig {5} \
   CONFIG.Decimation_Rate {1} \
   CONFIG.Filter_Architecture {Systolic_Multiply_Accumulate} \
   CONFIG.Filter_Type {Interpolation} \
   CONFIG.Interpolation_Rate {4} \
   CONFIG.Number_Channels {1} \
   CONFIG.Output_Rounding_Mode {Full_Precision} \
   CONFIG.Output_Width {32} \
   CONFIG.Quantization {Integer_Coefficients} \
   CONFIG.RateSpecification {Frequency_Specification} \
   CONFIG.Sample_Frequency {12.5} \
   CONFIG.Zero_Pack_Factor {1} \
 ] $fir_compiler_0

  # Create instance: fir_compiler_1, and set properties
  set fir_compiler_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:fir_compiler:7.2 fir_compiler_1 ]
  set_property -dict [ list \
   CONFIG.CoefficientSource {Vector} \
   CONFIG.CoefficientVector {70, 95, 115, 90, 6, -129, -280, -390, -398, -267, -10, 301, 551, 615, 412, -48, -645, -1160, -1341, -976, 21, 1560, 3379, 5098, 6328, 6774, 6328, 5098, 3379, 1560, 21, -976, -1341, -1160, -645, -48, 412, 615, 551, 301, -10, -267, -398, -390, -280, -129, 6, 90, 115, 95, 70} \
   CONFIG.Coefficient_File {no_coe_file_loaded} \
   CONFIG.Coefficient_Fractional_Bits {2} \
   CONFIG.Coefficient_Sets {1} \
   CONFIG.Coefficient_Sign {Signed} \
   CONFIG.Coefficient_Structure {Inferred} \
   CONFIG.Coefficient_Width {16} \
   CONFIG.DATA_Has_TLAST {Packet_Framing} \
   CONFIG.Data_Width {32} \
   CONFIG.M_DATA_Has_TREADY {true} \
   CONFIG.Output_Rounding_Mode {Truncate_LSBs} \
   CONFIG.Output_Width {32} \
   CONFIG.Quantization {Quantize_Only} \
 ] $fir_compiler_1

  # Create instance: hop_ila_dst, and set properties
  set hop_ila_dst [ create_bd_cell -type ip -vlnv xilinx.com:ip:ila:6.2 hop_ila_dst ]
  set_property -dict [ list \
   CONFIG.C_DATA_DEPTH {1024} \
   CONFIG.C_EN_STRG_QUAL {1} \
   CONFIG.C_NUM_OF_PROBES {2} \
   CONFIG.C_PROBE0_WIDTH {128} \
   CONFIG.C_PROBE1_WIDTH {1} \
 ] $hop_ila_dst

  # Create instance: hop_ila_src, and set properties
  set hop_ila_src [ create_bd_cell -type ip -vlnv xilinx.com:ip:ila:6.2 hop_ila_src ]
  set_property -dict [ list \
   CONFIG.C_DATA_DEPTH {1024} \
   CONFIG.C_EN_STRG_QUAL {1} \
   CONFIG.C_NUM_OF_PROBES {2} \
   CONFIG.C_PROBE0_WIDTH {128} \
   CONFIG.C_PROBE1_WIDTH {1} \
 ] $hop_ila_src

  # Create instance: hop_monitor_ready_1, and set properties
  set hop_monitor_ready_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 hop_monitor_ready_1 ]
  set_property -dict [ list \
   CONFIG.CONST_VAL {1} \
   CONFIG.CONST_WIDTH {1} \
 ] $hop_monitor_ready_1

  # Create instance: hop_test_observer_0, and set properties
  set block_name hop_test_observer
  set block_cell_name hop_test_observer_0
  if { [catch {set hop_test_observer_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $hop_test_observer_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: loopback_rx_wrapper_0, and set properties
  set block_name loopback_rx_wrapper_v3
  set block_cell_name loopback_rx_wrapper_0
  if { [catch {set loopback_rx_wrapper_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $loopback_rx_wrapper_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: mult_gen_0, and set properties
  set mult_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:mult_gen:12.0 mult_gen_0 ]
  set_property -dict [ list \
   CONFIG.MultType {Parallel_Multiplier} \
   CONFIG.Multiplier_Construction {Use_Mults} \
   CONFIG.PipeStages {4} \
   CONFIG.PortAWidth {16} \
   CONFIG.PortBWidth {32} \
 ] $mult_gen_0

  # Create instance: prf_hopper_top_0, and set properties
  set block_name prf_hopper_top
  set block_cell_name prf_hopper_top_0
  if { [catch {set prf_hopper_top_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $prf_hopper_top_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: proc_sys_reset_0, and set properties
  set proc_sys_reset_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 proc_sys_reset_0 ]

  # Create instance: processing_system7_0, and set properties
  set processing_system7_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:processing_system7:5.5 processing_system7_0 ]
  set_property -dict [ list \
   CONFIG.PCW_ACT_APU_PERIPHERAL_FREQMHZ {666.666687} \
   CONFIG.PCW_ACT_CAN_PERIPHERAL_FREQMHZ {23.809523} \
   CONFIG.PCW_ACT_DCI_PERIPHERAL_FREQMHZ {10.158730} \
   CONFIG.PCW_ACT_ENET0_PERIPHERAL_FREQMHZ {25.000000} \
   CONFIG.PCW_ACT_ENET1_PERIPHERAL_FREQMHZ {10.000000} \
   CONFIG.PCW_ACT_FPGA0_PERIPHERAL_FREQMHZ {20.000000} \
   CONFIG.PCW_ACT_FPGA1_PERIPHERAL_FREQMHZ {200.000000} \
   CONFIG.PCW_ACT_FPGA2_PERIPHERAL_FREQMHZ {10.000000} \
   CONFIG.PCW_ACT_FPGA3_PERIPHERAL_FREQMHZ {10.000000} \
   CONFIG.PCW_ACT_PCAP_PERIPHERAL_FREQMHZ {200.000000} \
   CONFIG.PCW_ACT_QSPI_PERIPHERAL_FREQMHZ {200.000000} \
   CONFIG.PCW_ACT_SDIO_PERIPHERAL_FREQMHZ {50.000000} \
   CONFIG.PCW_ACT_SMC_PERIPHERAL_FREQMHZ {10.000000} \
   CONFIG.PCW_ACT_SPI_PERIPHERAL_FREQMHZ {166.666672} \
   CONFIG.PCW_ACT_TPIU_PERIPHERAL_FREQMHZ {200.000000} \
   CONFIG.PCW_ACT_TTC0_CLK0_PERIPHERAL_FREQMHZ {111.111115} \
   CONFIG.PCW_ACT_TTC0_CLK1_PERIPHERAL_FREQMHZ {111.111115} \
   CONFIG.PCW_ACT_TTC0_CLK2_PERIPHERAL_FREQMHZ {111.111115} \
   CONFIG.PCW_ACT_TTC1_CLK0_PERIPHERAL_FREQMHZ {111.111115} \
   CONFIG.PCW_ACT_TTC1_CLK1_PERIPHERAL_FREQMHZ {111.111115} \
   CONFIG.PCW_ACT_TTC1_CLK2_PERIPHERAL_FREQMHZ {111.111115} \
   CONFIG.PCW_ACT_UART_PERIPHERAL_FREQMHZ {50.000000} \
   CONFIG.PCW_ACT_WDT_PERIPHERAL_FREQMHZ {111.111115} \
   CONFIG.PCW_APU_PERIPHERAL_FREQMHZ {666.666666} \
   CONFIG.PCW_ARMPLL_CTRL_FBDIV {40} \
   CONFIG.PCW_CAN0_CAN0_IO {MIO 46 .. 47} \
   CONFIG.PCW_CAN0_GRP_CLK_ENABLE {0} \
   CONFIG.PCW_CAN0_PERIPHERAL_ENABLE {1} \
   CONFIG.PCW_CAN_PERIPHERAL_DIVISOR0 {7} \
   CONFIG.PCW_CAN_PERIPHERAL_DIVISOR1 {6} \
   CONFIG.PCW_CAN_PERIPHERAL_FREQMHZ {23.8095} \
   CONFIG.PCW_CAN_PERIPHERAL_VALID {1} \
   CONFIG.PCW_CLK0_FREQ {20000000} \
   CONFIG.PCW_CLK1_FREQ {200000000} \
   CONFIG.PCW_CLK2_FREQ {10000000} \
   CONFIG.PCW_CLK3_FREQ {10000000} \
   CONFIG.PCW_CPU_CPU_PLL_FREQMHZ {1333.333} \
   CONFIG.PCW_CPU_PERIPHERAL_DIVISOR0 {2} \
   CONFIG.PCW_DCI_PERIPHERAL_DIVISOR0 {15} \
   CONFIG.PCW_DCI_PERIPHERAL_DIVISOR1 {7} \
   CONFIG.PCW_DDRPLL_CTRL_FBDIV {32} \
   CONFIG.PCW_DDR_DDR_PLL_FREQMHZ {1066.667} \
   CONFIG.PCW_DDR_PERIPHERAL_DIVISOR0 {2} \
   CONFIG.PCW_DDR_RAM_HIGHADDR {0x3FFFFFFF} \
   CONFIG.PCW_ENET0_ENET0_IO {MIO 16 .. 27} \
   CONFIG.PCW_ENET0_GRP_MDIO_ENABLE {1} \
   CONFIG.PCW_ENET0_GRP_MDIO_IO {MIO 52 .. 53} \
   CONFIG.PCW_ENET0_PERIPHERAL_DIVISOR0 {8} \
   CONFIG.PCW_ENET0_PERIPHERAL_DIVISOR1 {5} \
   CONFIG.PCW_ENET0_PERIPHERAL_ENABLE {1} \
   CONFIG.PCW_ENET0_PERIPHERAL_FREQMHZ {100 Mbps} \
   CONFIG.PCW_ENET0_RESET_ENABLE {1} \
   CONFIG.PCW_ENET0_RESET_IO {MIO 11} \
   CONFIG.PCW_ENET1_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_ENET1_PERIPHERAL_DIVISOR1 {1} \
   CONFIG.PCW_ENET1_RESET_ENABLE {0} \
   CONFIG.PCW_ENET_RESET_ENABLE {1} \
   CONFIG.PCW_ENET_RESET_SELECT {Share reset pin} \
   CONFIG.PCW_EN_CAN0 {1} \
   CONFIG.PCW_EN_CLK1_PORT {1} \
   CONFIG.PCW_EN_EMIO_SPI0 {1} \
   CONFIG.PCW_EN_EMIO_SPI1 {1} \
   CONFIG.PCW_EN_EMIO_TTC0 {1} \
   CONFIG.PCW_EN_ENET0 {1} \
   CONFIG.PCW_EN_GPIO {1} \
   CONFIG.PCW_EN_I2C0 {1} \
   CONFIG.PCW_EN_QSPI {1} \
   CONFIG.PCW_EN_SDIO0 {1} \
   CONFIG.PCW_EN_SPI0 {1} \
   CONFIG.PCW_EN_SPI1 {1} \
   CONFIG.PCW_EN_TTC0 {1} \
   CONFIG.PCW_EN_UART1 {1} \
   CONFIG.PCW_EN_USB0 {1} \
   CONFIG.PCW_FCLK0_PERIPHERAL_DIVISOR0 {10} \
   CONFIG.PCW_FCLK0_PERIPHERAL_DIVISOR1 {5} \
   CONFIG.PCW_FCLK1_PERIPHERAL_DIVISOR0 {5} \
   CONFIG.PCW_FCLK1_PERIPHERAL_DIVISOR1 {1} \
   CONFIG.PCW_FCLK2_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_FCLK2_PERIPHERAL_DIVISOR1 {1} \
   CONFIG.PCW_FCLK3_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_FCLK3_PERIPHERAL_DIVISOR1 {1} \
   CONFIG.PCW_FCLK_CLK1_BUF {TRUE} \
   CONFIG.PCW_FPGA0_PERIPHERAL_FREQMHZ {20} \
   CONFIG.PCW_FPGA1_PERIPHERAL_FREQMHZ {200} \
   CONFIG.PCW_FPGA_FCLK0_ENABLE {1} \
   CONFIG.PCW_FPGA_FCLK1_ENABLE {1} \
   CONFIG.PCW_FPGA_FCLK2_ENABLE {0} \
   CONFIG.PCW_FPGA_FCLK3_ENABLE {0} \
   CONFIG.PCW_GPIO_MIO_GPIO_ENABLE {1} \
   CONFIG.PCW_GPIO_MIO_GPIO_IO {MIO} \
   CONFIG.PCW_I2C0_GRP_INT_ENABLE {0} \
   CONFIG.PCW_I2C0_I2C0_IO {MIO 50 .. 51} \
   CONFIG.PCW_I2C0_PERIPHERAL_ENABLE {1} \
   CONFIG.PCW_I2C0_RESET_ENABLE {1} \
   CONFIG.PCW_I2C0_RESET_IO {MIO 13} \
   CONFIG.PCW_I2C1_RESET_ENABLE {0} \
   CONFIG.PCW_I2C_PERIPHERAL_FREQMHZ {111.111115} \
   CONFIG.PCW_I2C_RESET_ENABLE {1} \
   CONFIG.PCW_I2C_RESET_SELECT {Share reset pin} \
   CONFIG.PCW_IOPLL_CTRL_FBDIV {30} \
   CONFIG.PCW_IO_IO_PLL_FREQMHZ {1000.000} \
   CONFIG.PCW_IRQ_F2P_INTR {1} \
   CONFIG.PCW_MIO_0_DIRECTION {in} \
   CONFIG.PCW_MIO_0_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_0_PULLUP {enabled} \
   CONFIG.PCW_MIO_0_SLEW {slow} \
   CONFIG.PCW_MIO_10_DIRECTION {inout} \
   CONFIG.PCW_MIO_10_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_10_PULLUP {enabled} \
   CONFIG.PCW_MIO_10_SLEW {slow} \
   CONFIG.PCW_MIO_11_DIRECTION {out} \
   CONFIG.PCW_MIO_11_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_11_PULLUP {enabled} \
   CONFIG.PCW_MIO_11_SLEW {slow} \
   CONFIG.PCW_MIO_12_DIRECTION {inout} \
   CONFIG.PCW_MIO_12_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_12_PULLUP {enabled} \
   CONFIG.PCW_MIO_12_SLEW {slow} \
   CONFIG.PCW_MIO_13_DIRECTION {out} \
   CONFIG.PCW_MIO_13_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_13_PULLUP {enabled} \
   CONFIG.PCW_MIO_13_SLEW {slow} \
   CONFIG.PCW_MIO_14_DIRECTION {inout} \
   CONFIG.PCW_MIO_14_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_14_PULLUP {enabled} \
   CONFIG.PCW_MIO_14_SLEW {slow} \
   CONFIG.PCW_MIO_15_DIRECTION {in} \
   CONFIG.PCW_MIO_15_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_15_PULLUP {enabled} \
   CONFIG.PCW_MIO_15_SLEW {slow} \
   CONFIG.PCW_MIO_16_DIRECTION {out} \
   CONFIG.PCW_MIO_16_IOTYPE {HSTL 1.8V} \
   CONFIG.PCW_MIO_16_PULLUP {disabled} \
   CONFIG.PCW_MIO_16_SLEW {slow} \
   CONFIG.PCW_MIO_17_DIRECTION {out} \
   CONFIG.PCW_MIO_17_IOTYPE {HSTL 1.8V} \
   CONFIG.PCW_MIO_17_PULLUP {disabled} \
   CONFIG.PCW_MIO_17_SLEW {slow} \
   CONFIG.PCW_MIO_18_DIRECTION {out} \
   CONFIG.PCW_MIO_18_IOTYPE {HSTL 1.8V} \
   CONFIG.PCW_MIO_18_PULLUP {disabled} \
   CONFIG.PCW_MIO_18_SLEW {slow} \
   CONFIG.PCW_MIO_19_DIRECTION {out} \
   CONFIG.PCW_MIO_19_IOTYPE {HSTL 1.8V} \
   CONFIG.PCW_MIO_19_PULLUP {disabled} \
   CONFIG.PCW_MIO_19_SLEW {slow} \
   CONFIG.PCW_MIO_1_DIRECTION {out} \
   CONFIG.PCW_MIO_1_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_1_PULLUP {enabled} \
   CONFIG.PCW_MIO_1_SLEW {slow} \
   CONFIG.PCW_MIO_20_DIRECTION {out} \
   CONFIG.PCW_MIO_20_IOTYPE {HSTL 1.8V} \
   CONFIG.PCW_MIO_20_PULLUP {disabled} \
   CONFIG.PCW_MIO_20_SLEW {slow} \
   CONFIG.PCW_MIO_21_DIRECTION {out} \
   CONFIG.PCW_MIO_21_IOTYPE {HSTL 1.8V} \
   CONFIG.PCW_MIO_21_PULLUP {disabled} \
   CONFIG.PCW_MIO_21_SLEW {slow} \
   CONFIG.PCW_MIO_22_DIRECTION {in} \
   CONFIG.PCW_MIO_22_IOTYPE {HSTL 1.8V} \
   CONFIG.PCW_MIO_22_PULLUP {disabled} \
   CONFIG.PCW_MIO_22_SLEW {slow} \
   CONFIG.PCW_MIO_23_DIRECTION {in} \
   CONFIG.PCW_MIO_23_IOTYPE {HSTL 1.8V} \
   CONFIG.PCW_MIO_23_PULLUP {disabled} \
   CONFIG.PCW_MIO_23_SLEW {slow} \
   CONFIG.PCW_MIO_24_DIRECTION {in} \
   CONFIG.PCW_MIO_24_IOTYPE {HSTL 1.8V} \
   CONFIG.PCW_MIO_24_PULLUP {disabled} \
   CONFIG.PCW_MIO_24_SLEW {slow} \
   CONFIG.PCW_MIO_25_DIRECTION {in} \
   CONFIG.PCW_MIO_25_IOTYPE {HSTL 1.8V} \
   CONFIG.PCW_MIO_25_PULLUP {disabled} \
   CONFIG.PCW_MIO_25_SLEW {slow} \
   CONFIG.PCW_MIO_26_DIRECTION {in} \
   CONFIG.PCW_MIO_26_IOTYPE {HSTL 1.8V} \
   CONFIG.PCW_MIO_26_PULLUP {disabled} \
   CONFIG.PCW_MIO_26_SLEW {slow} \
   CONFIG.PCW_MIO_27_DIRECTION {in} \
   CONFIG.PCW_MIO_27_IOTYPE {HSTL 1.8V} \
   CONFIG.PCW_MIO_27_PULLUP {disabled} \
   CONFIG.PCW_MIO_27_SLEW {slow} \
   CONFIG.PCW_MIO_28_DIRECTION {inout} \
   CONFIG.PCW_MIO_28_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_28_PULLUP {disabled} \
   CONFIG.PCW_MIO_28_SLEW {slow} \
   CONFIG.PCW_MIO_29_DIRECTION {in} \
   CONFIG.PCW_MIO_29_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_29_PULLUP {disabled} \
   CONFIG.PCW_MIO_29_SLEW {slow} \
   CONFIG.PCW_MIO_2_DIRECTION {inout} \
   CONFIG.PCW_MIO_2_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_2_PULLUP {disabled} \
   CONFIG.PCW_MIO_2_SLEW {slow} \
   CONFIG.PCW_MIO_30_DIRECTION {out} \
   CONFIG.PCW_MIO_30_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_30_PULLUP {disabled} \
   CONFIG.PCW_MIO_30_SLEW {slow} \
   CONFIG.PCW_MIO_31_DIRECTION {in} \
   CONFIG.PCW_MIO_31_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_31_PULLUP {disabled} \
   CONFIG.PCW_MIO_31_SLEW {slow} \
   CONFIG.PCW_MIO_32_DIRECTION {inout} \
   CONFIG.PCW_MIO_32_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_32_PULLUP {disabled} \
   CONFIG.PCW_MIO_32_SLEW {slow} \
   CONFIG.PCW_MIO_33_DIRECTION {inout} \
   CONFIG.PCW_MIO_33_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_33_PULLUP {disabled} \
   CONFIG.PCW_MIO_33_SLEW {slow} \
   CONFIG.PCW_MIO_34_DIRECTION {inout} \
   CONFIG.PCW_MIO_34_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_34_PULLUP {disabled} \
   CONFIG.PCW_MIO_34_SLEW {slow} \
   CONFIG.PCW_MIO_35_DIRECTION {inout} \
   CONFIG.PCW_MIO_35_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_35_PULLUP {disabled} \
   CONFIG.PCW_MIO_35_SLEW {slow} \
   CONFIG.PCW_MIO_36_DIRECTION {in} \
   CONFIG.PCW_MIO_36_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_36_PULLUP {disabled} \
   CONFIG.PCW_MIO_36_SLEW {slow} \
   CONFIG.PCW_MIO_37_DIRECTION {inout} \
   CONFIG.PCW_MIO_37_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_37_PULLUP {disabled} \
   CONFIG.PCW_MIO_37_SLEW {slow} \
   CONFIG.PCW_MIO_38_DIRECTION {inout} \
   CONFIG.PCW_MIO_38_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_38_PULLUP {disabled} \
   CONFIG.PCW_MIO_38_SLEW {slow} \
   CONFIG.PCW_MIO_39_DIRECTION {inout} \
   CONFIG.PCW_MIO_39_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_39_PULLUP {disabled} \
   CONFIG.PCW_MIO_39_SLEW {slow} \
   CONFIG.PCW_MIO_3_DIRECTION {inout} \
   CONFIG.PCW_MIO_3_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_3_PULLUP {disabled} \
   CONFIG.PCW_MIO_3_SLEW {slow} \
   CONFIG.PCW_MIO_40_DIRECTION {inout} \
   CONFIG.PCW_MIO_40_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_40_PULLUP {disabled} \
   CONFIG.PCW_MIO_40_SLEW {slow} \
   CONFIG.PCW_MIO_41_DIRECTION {inout} \
   CONFIG.PCW_MIO_41_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_41_PULLUP {disabled} \
   CONFIG.PCW_MIO_41_SLEW {slow} \
   CONFIG.PCW_MIO_42_DIRECTION {inout} \
   CONFIG.PCW_MIO_42_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_42_PULLUP {disabled} \
   CONFIG.PCW_MIO_42_SLEW {slow} \
   CONFIG.PCW_MIO_43_DIRECTION {inout} \
   CONFIG.PCW_MIO_43_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_43_PULLUP {disabled} \
   CONFIG.PCW_MIO_43_SLEW {slow} \
   CONFIG.PCW_MIO_44_DIRECTION {inout} \
   CONFIG.PCW_MIO_44_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_44_PULLUP {disabled} \
   CONFIG.PCW_MIO_44_SLEW {slow} \
   CONFIG.PCW_MIO_45_DIRECTION {inout} \
   CONFIG.PCW_MIO_45_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_45_PULLUP {disabled} \
   CONFIG.PCW_MIO_45_SLEW {slow} \
   CONFIG.PCW_MIO_46_DIRECTION {in} \
   CONFIG.PCW_MIO_46_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_46_PULLUP {enabled} \
   CONFIG.PCW_MIO_46_SLEW {slow} \
   CONFIG.PCW_MIO_47_DIRECTION {out} \
   CONFIG.PCW_MIO_47_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_47_PULLUP {enabled} \
   CONFIG.PCW_MIO_47_SLEW {slow} \
   CONFIG.PCW_MIO_48_DIRECTION {out} \
   CONFIG.PCW_MIO_48_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_48_PULLUP {disabled} \
   CONFIG.PCW_MIO_48_SLEW {slow} \
   CONFIG.PCW_MIO_49_DIRECTION {in} \
   CONFIG.PCW_MIO_49_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_49_PULLUP {disabled} \
   CONFIG.PCW_MIO_49_SLEW {slow} \
   CONFIG.PCW_MIO_4_DIRECTION {inout} \
   CONFIG.PCW_MIO_4_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_4_PULLUP {disabled} \
   CONFIG.PCW_MIO_4_SLEW {slow} \
   CONFIG.PCW_MIO_50_DIRECTION {inout} \
   CONFIG.PCW_MIO_50_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_50_PULLUP {enabled} \
   CONFIG.PCW_MIO_50_SLEW {slow} \
   CONFIG.PCW_MIO_51_DIRECTION {inout} \
   CONFIG.PCW_MIO_51_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_51_PULLUP {enabled} \
   CONFIG.PCW_MIO_51_SLEW {slow} \
   CONFIG.PCW_MIO_52_DIRECTION {out} \
   CONFIG.PCW_MIO_52_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_52_PULLUP {disabled} \
   CONFIG.PCW_MIO_52_SLEW {slow} \
   CONFIG.PCW_MIO_53_DIRECTION {inout} \
   CONFIG.PCW_MIO_53_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_53_PULLUP {disabled} \
   CONFIG.PCW_MIO_53_SLEW {slow} \
   CONFIG.PCW_MIO_5_DIRECTION {inout} \
   CONFIG.PCW_MIO_5_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_5_PULLUP {disabled} \
   CONFIG.PCW_MIO_5_SLEW {slow} \
   CONFIG.PCW_MIO_6_DIRECTION {out} \
   CONFIG.PCW_MIO_6_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_6_PULLUP {disabled} \
   CONFIG.PCW_MIO_6_SLEW {slow} \
   CONFIG.PCW_MIO_7_DIRECTION {out} \
   CONFIG.PCW_MIO_7_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_7_PULLUP {disabled} \
   CONFIG.PCW_MIO_7_SLEW {slow} \
   CONFIG.PCW_MIO_8_DIRECTION {out} \
   CONFIG.PCW_MIO_8_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_8_PULLUP {disabled} \
   CONFIG.PCW_MIO_8_SLEW {slow} \
   CONFIG.PCW_MIO_9_DIRECTION {inout} \
   CONFIG.PCW_MIO_9_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_9_PULLUP {enabled} \
   CONFIG.PCW_MIO_9_SLEW {slow} \
   CONFIG.PCW_MIO_TREE_PERIPHERALS { \
     0#CAN 0#UART \
     0#Enet 0 \
     0#Enet 0 \
     0#Enet 0 \
     0#Enet 0 \
     0#Enet 0 \
     0#Enet 0 \
     0#Enet 0 \
     0#I2C 0#Enet \
     0#SD 0#CAN \
     0#SD 0#CAN \
     0#SD 0#CAN \
     0#USB 0#SD \
     0#USB 0#SD \
     0#USB 0#SD \
     0#USB 0#SD \
     0#USB 0#SD \
     0#USB 0#SD \
     1#UART 1#I2C \
     Flash#GPIO#GPIO#ENET Reset#GPIO#I2C \
     Reset#GPIO#SD 0#Enet \
     Reset#Quad SPI \
     SD 0#Quad \
     SPI Flash#USB \
     SPI Flash#USB \
     SPI Flash#USB \
     SPI Flash#USB \
     SPI Flash#USB \
     SPI Flash#USB \
   } \
   CONFIG.PCW_MIO_TREE_SIGNALS {cd#qspi0_ss_b#qspi0_io[0]#qspi0_io[1]#qspi0_io[2]#qspi0_io[3]/HOLD_B#qspi0_sclk#reset#qspi_fbclk#gpio[9]#gpio[10]#reset#gpio[12]#reset#gpio[14]#wp#tx_clk#txd[0]#txd[1]#txd[2]#txd[3]#tx_ctl#rx_clk#rxd[0]#rxd[1]#rxd[2]#rxd[3]#rx_ctl#data[4]#dir#stp#nxt#data[0]#data[1]#data[2]#data[3]#clk#data[5]#data[6]#data[7]#clk#cmd#data[0]#data[1]#data[2]#data[3]#rx#tx#tx#rx#scl#sda#mdc#mdio} \
   CONFIG.PCW_NAND_GRP_D8_ENABLE {0} \
   CONFIG.PCW_NAND_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_NOR_GRP_A25_ENABLE {0} \
   CONFIG.PCW_NOR_GRP_CS0_ENABLE {0} \
   CONFIG.PCW_NOR_GRP_CS1_ENABLE {0} \
   CONFIG.PCW_NOR_GRP_SRAM_CS0_ENABLE {0} \
   CONFIG.PCW_NOR_GRP_SRAM_CS1_ENABLE {0} \
   CONFIG.PCW_NOR_GRP_SRAM_INT_ENABLE {0} \
   CONFIG.PCW_NOR_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_PCAP_PERIPHERAL_DIVISOR0 {5} \
   CONFIG.PCW_PJTAG_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_PRESET_BANK0_VOLTAGE {LVCMOS 1.8V} \
   CONFIG.PCW_PRESET_BANK1_VOLTAGE {LVCMOS 1.8V} \
   CONFIG.PCW_QSPI_GRP_FBCLK_ENABLE {1} \
   CONFIG.PCW_QSPI_GRP_FBCLK_IO {MIO 8} \
   CONFIG.PCW_QSPI_GRP_IO1_ENABLE {0} \
   CONFIG.PCW_QSPI_GRP_SINGLE_SS_ENABLE {1} \
   CONFIG.PCW_QSPI_GRP_SINGLE_SS_IO {MIO 1 .. 6} \
   CONFIG.PCW_QSPI_GRP_SS1_ENABLE {0} \
   CONFIG.PCW_QSPI_PERIPHERAL_DIVISOR0 {5} \
   CONFIG.PCW_QSPI_PERIPHERAL_ENABLE {1} \
   CONFIG.PCW_QSPI_PERIPHERAL_FREQMHZ {200} \
   CONFIG.PCW_QSPI_QSPI_IO {MIO 1 .. 6} \
   CONFIG.PCW_SD0_GRP_CD_ENABLE {1} \
   CONFIG.PCW_SD0_GRP_CD_IO {MIO 0} \
   CONFIG.PCW_SD0_GRP_POW_ENABLE {0} \
   CONFIG.PCW_SD0_GRP_WP_ENABLE {1} \
   CONFIG.PCW_SD0_GRP_WP_IO {MIO 15} \
   CONFIG.PCW_SD0_PERIPHERAL_ENABLE {1} \
   CONFIG.PCW_SD0_SD0_IO {MIO 40 .. 45} \
   CONFIG.PCW_SDIO_PERIPHERAL_DIVISOR0 {20} \
   CONFIG.PCW_SDIO_PERIPHERAL_FREQMHZ {50} \
   CONFIG.PCW_SDIO_PERIPHERAL_VALID {1} \
   CONFIG.PCW_SINGLE_QSPI_DATA_MODE {x4} \
   CONFIG.PCW_SMC_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_SPI0_GRP_SS0_ENABLE {1} \
   CONFIG.PCW_SPI0_GRP_SS0_IO {EMIO} \
   CONFIG.PCW_SPI0_GRP_SS1_ENABLE {1} \
   CONFIG.PCW_SPI0_GRP_SS1_IO {EMIO} \
   CONFIG.PCW_SPI0_GRP_SS2_ENABLE {1} \
   CONFIG.PCW_SPI0_GRP_SS2_IO {EMIO} \
   CONFIG.PCW_SPI0_PERIPHERAL_ENABLE {1} \
   CONFIG.PCW_SPI0_SPI0_IO {EMIO} \
   CONFIG.PCW_SPI1_GRP_SS0_ENABLE {1} \
   CONFIG.PCW_SPI1_GRP_SS0_IO {EMIO} \
   CONFIG.PCW_SPI1_GRP_SS1_ENABLE {1} \
   CONFIG.PCW_SPI1_GRP_SS1_IO {EMIO} \
   CONFIG.PCW_SPI1_GRP_SS2_ENABLE {1} \
   CONFIG.PCW_SPI1_GRP_SS2_IO {EMIO} \
   CONFIG.PCW_SPI1_PERIPHERAL_ENABLE {1} \
   CONFIG.PCW_SPI1_SPI1_IO {EMIO} \
   CONFIG.PCW_SPI_PERIPHERAL_DIVISOR0 {6} \
   CONFIG.PCW_SPI_PERIPHERAL_FREQMHZ {166.666666} \
   CONFIG.PCW_SPI_PERIPHERAL_VALID {1} \
   CONFIG.PCW_TPIU_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_TTC0_CLK0_PERIPHERAL_FREQMHZ {133.333333} \
   CONFIG.PCW_TTC0_CLK1_PERIPHERAL_FREQMHZ {133.333333} \
   CONFIG.PCW_TTC0_CLK2_PERIPHERAL_FREQMHZ {133.333333} \
   CONFIG.PCW_TTC0_PERIPHERAL_ENABLE {1} \
   CONFIG.PCW_TTC0_TTC0_IO {EMIO} \
   CONFIG.PCW_TTC_PERIPHERAL_FREQMHZ {50} \
   CONFIG.PCW_UART1_GRP_FULL_ENABLE {0} \
   CONFIG.PCW_UART1_PERIPHERAL_ENABLE {1} \
   CONFIG.PCW_UART1_UART1_IO {MIO 48 .. 49} \
   CONFIG.PCW_UART_PERIPHERAL_DIVISOR0 {20} \
   CONFIG.PCW_UART_PERIPHERAL_FREQMHZ {50} \
   CONFIG.PCW_UART_PERIPHERAL_VALID {1} \
   CONFIG.PCW_UIPARAM_ACT_DDR_FREQ_MHZ {533.333374} \
   CONFIG.PCW_UIPARAM_DDR_BANK_ADDR_COUNT {3} \
   CONFIG.PCW_UIPARAM_DDR_BL {8} \
   CONFIG.PCW_UIPARAM_DDR_BOARD_DELAY0 {0.537} \
   CONFIG.PCW_UIPARAM_DDR_BOARD_DELAY1 {0.442} \
   CONFIG.PCW_UIPARAM_DDR_BOARD_DELAY2 {0.464} \
   CONFIG.PCW_UIPARAM_DDR_BOARD_DELAY3 {0.521} \
   CONFIG.PCW_UIPARAM_DDR_CL {7} \
   CONFIG.PCW_UIPARAM_DDR_COL_ADDR_COUNT {10} \
   CONFIG.PCW_UIPARAM_DDR_CWL {5.000000} \
   CONFIG.PCW_UIPARAM_DDR_DEVICE_CAPACITY {8192 MBits} \
   CONFIG.PCW_UIPARAM_DDR_DQS_TO_CLK_DELAY_0 {0.217} \
   CONFIG.PCW_UIPARAM_DDR_DQS_TO_CLK_DELAY_1 {0.133} \
   CONFIG.PCW_UIPARAM_DDR_DQS_TO_CLK_DELAY_2 {0.089} \
   CONFIG.PCW_UIPARAM_DDR_DQS_TO_CLK_DELAY_3 {0.248} \
   CONFIG.PCW_UIPARAM_DDR_DRAM_WIDTH {32 Bits} \
   CONFIG.PCW_UIPARAM_DDR_FREQ_MHZ {533.333333} \
   CONFIG.PCW_UIPARAM_DDR_MEMORY_TYPE {DDR 3 (Low Voltage)} \
   CONFIG.PCW_UIPARAM_DDR_PARTNO {Custom} \
   CONFIG.PCW_UIPARAM_DDR_ROW_ADDR_COUNT {15} \
   CONFIG.PCW_UIPARAM_DDR_SPEED_BIN {DDR3_1600K} \
   CONFIG.PCW_UIPARAM_DDR_TRAIN_DATA_EYE {1} \
   CONFIG.PCW_UIPARAM_DDR_TRAIN_READ_GATE {1} \
   CONFIG.PCW_UIPARAM_DDR_TRAIN_WRITE_LEVEL {1} \
   CONFIG.PCW_UIPARAM_DDR_T_FAW {25} \
   CONFIG.PCW_UIPARAM_DDR_T_RAS_MIN {34.0} \
   CONFIG.PCW_UIPARAM_DDR_T_RC {48.91} \
   CONFIG.PCW_UIPARAM_DDR_T_RCD {7} \
   CONFIG.PCW_UIPARAM_DDR_T_RP {7} \
   CONFIG.PCW_UIPARAM_DDR_USE_INTERNAL_VREF {1} \
   CONFIG.PCW_USB0_PERIPHERAL_ENABLE {1} \
   CONFIG.PCW_USB0_PERIPHERAL_FREQMHZ {60} \
   CONFIG.PCW_USB0_RESET_ENABLE {1} \
   CONFIG.PCW_USB0_RESET_IO {MIO 7} \
   CONFIG.PCW_USB0_USB0_IO {MIO 28 .. 39} \
   CONFIG.PCW_USB1_RESET_ENABLE {0} \
   CONFIG.PCW_USB_RESET_ENABLE {1} \
   CONFIG.PCW_USB_RESET_SELECT {Share reset pin} \
   CONFIG.PCW_USE_FABRIC_INTERRUPT {1} \
   CONFIG.PCW_USE_S_AXI_HP0 {1} \
   CONFIG.preset {ZC702} \
 ] $processing_system7_0

  # Create instance: ps7_0_axi_periph, and set properties
  set ps7_0_axi_periph [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_interconnect:2.1 ps7_0_axi_periph ]
  set_property -dict [ list \
   CONFIG.ENABLE_ADVANCED_OPTIONS {0} \
   CONFIG.ENABLE_PROTOCOL_CHECKERS {0} \
   CONFIG.M00_HAS_DATA_FIFO {0} \
   CONFIG.M00_HAS_REGSLICE {0} \
   CONFIG.M00_ISSUANCE {0} \
   CONFIG.M00_SECURE {0} \
   CONFIG.M01_HAS_DATA_FIFO {0} \
   CONFIG.M01_HAS_REGSLICE {0} \
   CONFIG.M01_ISSUANCE {0} \
   CONFIG.M01_SECURE {0} \
   CONFIG.M02_HAS_DATA_FIFO {0} \
   CONFIG.M02_HAS_REGSLICE {0} \
   CONFIG.M02_ISSUANCE {0} \
   CONFIG.M02_SECURE {0} \
   CONFIG.M03_HAS_DATA_FIFO {0} \
   CONFIG.M03_HAS_REGSLICE {0} \
   CONFIG.M03_ISSUANCE {0} \
   CONFIG.M03_SECURE {0} \
   CONFIG.M04_HAS_DATA_FIFO {0} \
   CONFIG.M04_HAS_REGSLICE {0} \
   CONFIG.M04_ISSUANCE {0} \
   CONFIG.M04_SECURE {0} \
   CONFIG.M05_HAS_DATA_FIFO {0} \
   CONFIG.M05_HAS_REGSLICE {0} \
   CONFIG.M05_ISSUANCE {0} \
   CONFIG.M05_SECURE {0} \
   CONFIG.M06_HAS_DATA_FIFO {0} \
   CONFIG.M06_HAS_REGSLICE {0} \
   CONFIG.M06_ISSUANCE {0} \
   CONFIG.M06_SECURE {0} \
   CONFIG.M07_HAS_DATA_FIFO {0} \
   CONFIG.M07_HAS_REGSLICE {0} \
   CONFIG.M07_ISSUANCE {0} \
   CONFIG.M07_SECURE {0} \
   CONFIG.M08_HAS_DATA_FIFO {0} \
   CONFIG.M08_HAS_REGSLICE {0} \
   CONFIG.M08_ISSUANCE {0} \
   CONFIG.M08_SECURE {0} \
   CONFIG.M09_HAS_DATA_FIFO {0} \
   CONFIG.M09_HAS_REGSLICE {0} \
   CONFIG.M09_ISSUANCE {0} \
   CONFIG.M09_SECURE {0} \
   CONFIG.M10_HAS_DATA_FIFO {0} \
   CONFIG.M10_HAS_REGSLICE {0} \
   CONFIG.M10_ISSUANCE {0} \
   CONFIG.M10_SECURE {0} \
   CONFIG.M11_HAS_DATA_FIFO {0} \
   CONFIG.M11_HAS_REGSLICE {0} \
   CONFIG.M11_ISSUANCE {0} \
   CONFIG.M11_SECURE {0} \
   CONFIG.M12_HAS_DATA_FIFO {0} \
   CONFIG.M12_HAS_REGSLICE {0} \
   CONFIG.M12_ISSUANCE {0} \
   CONFIG.M12_SECURE {0} \
   CONFIG.M13_HAS_DATA_FIFO {0} \
   CONFIG.M13_HAS_REGSLICE {0} \
   CONFIG.M13_ISSUANCE {0} \
   CONFIG.M13_SECURE {0} \
   CONFIG.M14_HAS_DATA_FIFO {0} \
   CONFIG.M14_HAS_REGSLICE {0} \
   CONFIG.M14_ISSUANCE {0} \
   CONFIG.M14_SECURE {0} \
   CONFIG.M15_HAS_DATA_FIFO {0} \
   CONFIG.M15_HAS_REGSLICE {0} \
   CONFIG.M15_ISSUANCE {0} \
   CONFIG.M15_SECURE {0} \
   CONFIG.M16_HAS_DATA_FIFO {0} \
   CONFIG.M16_HAS_REGSLICE {0} \
   CONFIG.M16_ISSUANCE {0} \
   CONFIG.M16_SECURE {0} \
   CONFIG.M17_HAS_DATA_FIFO {0} \
   CONFIG.M17_HAS_REGSLICE {0} \
   CONFIG.M17_ISSUANCE {0} \
   CONFIG.M17_SECURE {0} \
   CONFIG.M18_HAS_DATA_FIFO {0} \
   CONFIG.M18_HAS_REGSLICE {0} \
   CONFIG.M18_ISSUANCE {0} \
   CONFIG.M18_SECURE {0} \
   CONFIG.M19_HAS_DATA_FIFO {0} \
   CONFIG.M19_HAS_REGSLICE {0} \
   CONFIG.M19_ISSUANCE {0} \
   CONFIG.M19_SECURE {0} \
   CONFIG.M20_HAS_DATA_FIFO {0} \
   CONFIG.M20_HAS_REGSLICE {0} \
   CONFIG.M20_ISSUANCE {0} \
   CONFIG.M20_SECURE {0} \
   CONFIG.M21_HAS_DATA_FIFO {0} \
   CONFIG.M21_HAS_REGSLICE {0} \
   CONFIG.M21_ISSUANCE {0} \
   CONFIG.M21_SECURE {0} \
   CONFIG.M22_HAS_DATA_FIFO {0} \
   CONFIG.M22_HAS_REGSLICE {0} \
   CONFIG.M22_ISSUANCE {0} \
   CONFIG.M22_SECURE {0} \
   CONFIG.M23_HAS_DATA_FIFO {0} \
   CONFIG.M23_HAS_REGSLICE {0} \
   CONFIG.M23_ISSUANCE {0} \
   CONFIG.M23_SECURE {0} \
   CONFIG.M24_HAS_DATA_FIFO {0} \
   CONFIG.M24_HAS_REGSLICE {0} \
   CONFIG.M24_ISSUANCE {0} \
   CONFIG.M24_SECURE {0} \
   CONFIG.M25_HAS_DATA_FIFO {0} \
   CONFIG.M25_HAS_REGSLICE {0} \
   CONFIG.M25_ISSUANCE {0} \
   CONFIG.M25_SECURE {0} \
   CONFIG.M26_HAS_DATA_FIFO {0} \
   CONFIG.M26_HAS_REGSLICE {0} \
   CONFIG.M26_ISSUANCE {0} \
   CONFIG.M26_SECURE {0} \
   CONFIG.M27_HAS_DATA_FIFO {0} \
   CONFIG.M27_HAS_REGSLICE {0} \
   CONFIG.M27_ISSUANCE {0} \
   CONFIG.M27_SECURE {0} \
   CONFIG.M28_HAS_DATA_FIFO {0} \
   CONFIG.M28_HAS_REGSLICE {0} \
   CONFIG.M28_ISSUANCE {0} \
   CONFIG.M28_SECURE {0} \
   CONFIG.M29_HAS_DATA_FIFO {0} \
   CONFIG.M29_HAS_REGSLICE {0} \
   CONFIG.M29_ISSUANCE {0} \
   CONFIG.M29_SECURE {0} \
   CONFIG.M30_HAS_DATA_FIFO {0} \
   CONFIG.M30_HAS_REGSLICE {0} \
   CONFIG.M30_ISSUANCE {0} \
   CONFIG.M30_SECURE {0} \
   CONFIG.M31_HAS_DATA_FIFO {0} \
   CONFIG.M31_HAS_REGSLICE {0} \
   CONFIG.M31_ISSUANCE {0} \
   CONFIG.M31_SECURE {0} \
   CONFIG.M32_HAS_DATA_FIFO {0} \
   CONFIG.M32_HAS_REGSLICE {0} \
   CONFIG.M32_ISSUANCE {0} \
   CONFIG.M32_SECURE {0} \
   CONFIG.M33_HAS_DATA_FIFO {0} \
   CONFIG.M33_HAS_REGSLICE {0} \
   CONFIG.M33_ISSUANCE {0} \
   CONFIG.M33_SECURE {0} \
   CONFIG.M34_HAS_DATA_FIFO {0} \
   CONFIG.M34_HAS_REGSLICE {0} \
   CONFIG.M34_ISSUANCE {0} \
   CONFIG.M34_SECURE {0} \
   CONFIG.M35_HAS_DATA_FIFO {0} \
   CONFIG.M35_HAS_REGSLICE {0} \
   CONFIG.M35_ISSUANCE {0} \
   CONFIG.M35_SECURE {0} \
   CONFIG.M36_HAS_DATA_FIFO {0} \
   CONFIG.M36_HAS_REGSLICE {0} \
   CONFIG.M36_ISSUANCE {0} \
   CONFIG.M36_SECURE {0} \
   CONFIG.M37_HAS_DATA_FIFO {0} \
   CONFIG.M37_HAS_REGSLICE {0} \
   CONFIG.M37_ISSUANCE {0} \
   CONFIG.M37_SECURE {0} \
   CONFIG.M38_HAS_DATA_FIFO {0} \
   CONFIG.M38_HAS_REGSLICE {0} \
   CONFIG.M38_ISSUANCE {0} \
   CONFIG.M38_SECURE {0} \
   CONFIG.M39_HAS_DATA_FIFO {0} \
   CONFIG.M39_HAS_REGSLICE {0} \
   CONFIG.M39_ISSUANCE {0} \
   CONFIG.M39_SECURE {0} \
   CONFIG.M40_HAS_DATA_FIFO {0} \
   CONFIG.M40_HAS_REGSLICE {0} \
   CONFIG.M40_ISSUANCE {0} \
   CONFIG.M40_SECURE {0} \
   CONFIG.M41_HAS_DATA_FIFO {0} \
   CONFIG.M41_HAS_REGSLICE {0} \
   CONFIG.M41_ISSUANCE {0} \
   CONFIG.M41_SECURE {0} \
   CONFIG.M42_HAS_DATA_FIFO {0} \
   CONFIG.M42_HAS_REGSLICE {0} \
   CONFIG.M42_ISSUANCE {0} \
   CONFIG.M42_SECURE {0} \
   CONFIG.M43_HAS_DATA_FIFO {0} \
   CONFIG.M43_HAS_REGSLICE {0} \
   CONFIG.M43_ISSUANCE {0} \
   CONFIG.M43_SECURE {0} \
   CONFIG.M44_HAS_DATA_FIFO {0} \
   CONFIG.M44_HAS_REGSLICE {0} \
   CONFIG.M44_ISSUANCE {0} \
   CONFIG.M44_SECURE {0} \
   CONFIG.M45_HAS_DATA_FIFO {0} \
   CONFIG.M45_HAS_REGSLICE {0} \
   CONFIG.M45_ISSUANCE {0} \
   CONFIG.M45_SECURE {0} \
   CONFIG.M46_HAS_DATA_FIFO {0} \
   CONFIG.M46_HAS_REGSLICE {0} \
   CONFIG.M46_ISSUANCE {0} \
   CONFIG.M46_SECURE {0} \
   CONFIG.M47_HAS_DATA_FIFO {0} \
   CONFIG.M47_HAS_REGSLICE {0} \
   CONFIG.M47_ISSUANCE {0} \
   CONFIG.M47_SECURE {0} \
   CONFIG.M48_HAS_DATA_FIFO {0} \
   CONFIG.M48_HAS_REGSLICE {0} \
   CONFIG.M48_ISSUANCE {0} \
   CONFIG.M48_SECURE {0} \
   CONFIG.M49_HAS_DATA_FIFO {0} \
   CONFIG.M49_HAS_REGSLICE {0} \
   CONFIG.M49_ISSUANCE {0} \
   CONFIG.M49_SECURE {0} \
   CONFIG.M50_HAS_DATA_FIFO {0} \
   CONFIG.M50_HAS_REGSLICE {0} \
   CONFIG.M50_ISSUANCE {0} \
   CONFIG.M50_SECURE {0} \
   CONFIG.M51_HAS_DATA_FIFO {0} \
   CONFIG.M51_HAS_REGSLICE {0} \
   CONFIG.M51_ISSUANCE {0} \
   CONFIG.M51_SECURE {0} \
   CONFIG.M52_HAS_DATA_FIFO {0} \
   CONFIG.M52_HAS_REGSLICE {0} \
   CONFIG.M52_ISSUANCE {0} \
   CONFIG.M52_SECURE {0} \
   CONFIG.M53_HAS_DATA_FIFO {0} \
   CONFIG.M53_HAS_REGSLICE {0} \
   CONFIG.M53_ISSUANCE {0} \
   CONFIG.M53_SECURE {0} \
   CONFIG.M54_HAS_DATA_FIFO {0} \
   CONFIG.M54_HAS_REGSLICE {0} \
   CONFIG.M54_ISSUANCE {0} \
   CONFIG.M54_SECURE {0} \
   CONFIG.M55_HAS_DATA_FIFO {0} \
   CONFIG.M55_HAS_REGSLICE {0} \
   CONFIG.M55_ISSUANCE {0} \
   CONFIG.M55_SECURE {0} \
   CONFIG.M56_HAS_DATA_FIFO {0} \
   CONFIG.M56_HAS_REGSLICE {0} \
   CONFIG.M56_ISSUANCE {0} \
   CONFIG.M56_SECURE {0} \
   CONFIG.M57_HAS_DATA_FIFO {0} \
   CONFIG.M57_HAS_REGSLICE {0} \
   CONFIG.M57_ISSUANCE {0} \
   CONFIG.M57_SECURE {0} \
   CONFIG.M58_HAS_DATA_FIFO {0} \
   CONFIG.M58_HAS_REGSLICE {0} \
   CONFIG.M58_ISSUANCE {0} \
   CONFIG.M58_SECURE {0} \
   CONFIG.M59_HAS_DATA_FIFO {0} \
   CONFIG.M59_HAS_REGSLICE {0} \
   CONFIG.M59_ISSUANCE {0} \
   CONFIG.M59_SECURE {0} \
   CONFIG.M60_HAS_DATA_FIFO {0} \
   CONFIG.M60_HAS_REGSLICE {0} \
   CONFIG.M60_ISSUANCE {0} \
   CONFIG.M60_SECURE {0} \
   CONFIG.M61_HAS_DATA_FIFO {0} \
   CONFIG.M61_HAS_REGSLICE {0} \
   CONFIG.M61_ISSUANCE {0} \
   CONFIG.M61_SECURE {0} \
   CONFIG.M62_HAS_DATA_FIFO {0} \
   CONFIG.M62_HAS_REGSLICE {0} \
   CONFIG.M62_ISSUANCE {0} \
   CONFIG.M62_SECURE {0} \
   CONFIG.M63_HAS_DATA_FIFO {0} \
   CONFIG.M63_HAS_REGSLICE {0} \
   CONFIG.M63_ISSUANCE {0} \
   CONFIG.M63_SECURE {0} \
   CONFIG.NUM_MI {8} \
   CONFIG.NUM_SI {1} \
   CONFIG.PCHK_MAX_RD_BURSTS {2} \
   CONFIG.PCHK_MAX_WR_BURSTS {2} \
   CONFIG.PCHK_WAITS {0} \
   CONFIG.S00_ARB_PRIORITY {0} \
   CONFIG.S00_HAS_DATA_FIFO {0} \
   CONFIG.S00_HAS_REGSLICE {0} \
   CONFIG.S01_ARB_PRIORITY {0} \
   CONFIG.S01_HAS_DATA_FIFO {0} \
   CONFIG.S01_HAS_REGSLICE {0} \
   CONFIG.S02_ARB_PRIORITY {0} \
   CONFIG.S02_HAS_DATA_FIFO {0} \
   CONFIG.S02_HAS_REGSLICE {0} \
   CONFIG.S03_ARB_PRIORITY {0} \
   CONFIG.S03_HAS_DATA_FIFO {0} \
   CONFIG.S03_HAS_REGSLICE {0} \
   CONFIG.S04_ARB_PRIORITY {0} \
   CONFIG.S04_HAS_DATA_FIFO {0} \
   CONFIG.S04_HAS_REGSLICE {0} \
   CONFIG.S05_ARB_PRIORITY {0} \
   CONFIG.S05_HAS_DATA_FIFO {0} \
   CONFIG.S05_HAS_REGSLICE {0} \
   CONFIG.S06_ARB_PRIORITY {0} \
   CONFIG.S06_HAS_DATA_FIFO {0} \
   CONFIG.S06_HAS_REGSLICE {0} \
   CONFIG.S07_ARB_PRIORITY {0} \
   CONFIG.S07_HAS_DATA_FIFO {0} \
   CONFIG.S07_HAS_REGSLICE {0} \
   CONFIG.S08_ARB_PRIORITY {0} \
   CONFIG.S08_HAS_DATA_FIFO {0} \
   CONFIG.S08_HAS_REGSLICE {0} \
   CONFIG.S09_ARB_PRIORITY {0} \
   CONFIG.S09_HAS_DATA_FIFO {0} \
   CONFIG.S09_HAS_REGSLICE {0} \
   CONFIG.S10_ARB_PRIORITY {0} \
   CONFIG.S10_HAS_DATA_FIFO {0} \
   CONFIG.S10_HAS_REGSLICE {0} \
   CONFIG.S11_ARB_PRIORITY {0} \
   CONFIG.S11_HAS_DATA_FIFO {0} \
   CONFIG.S11_HAS_REGSLICE {0} \
   CONFIG.S12_ARB_PRIORITY {0} \
   CONFIG.S12_HAS_DATA_FIFO {0} \
   CONFIG.S12_HAS_REGSLICE {0} \
   CONFIG.S13_ARB_PRIORITY {0} \
   CONFIG.S13_HAS_DATA_FIFO {0} \
   CONFIG.S13_HAS_REGSLICE {0} \
   CONFIG.S14_ARB_PRIORITY {0} \
   CONFIG.S14_HAS_DATA_FIFO {0} \
   CONFIG.S14_HAS_REGSLICE {0} \
   CONFIG.S15_ARB_PRIORITY {0} \
   CONFIG.S15_HAS_DATA_FIFO {0} \
   CONFIG.S15_HAS_REGSLICE {0} \
   CONFIG.STRATEGY {0} \
   CONFIG.SYNCHRONIZATION_STAGES {3} \
   CONFIG.XBAR_DATA_WIDTH {32} \
 ] $ps7_0_axi_periph

  # Create instance: rst_ps7_0_50M, and set properties
  set rst_ps7_0_50M [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 rst_ps7_0_50M ]

  # Create instance: security_trng_axi_0, and set properties
  set block_name security_trng_axi
  set block_cell_name security_trng_axi_0
  if { [catch {set security_trng_axi_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $security_trng_axi_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.SAMPLE_DIV {2000} \
   CONFIG.SIM_MODE {0} \
 ] $security_trng_axi_0

  # Create instance: selectio_wiz_0, and set properties
  set selectio_wiz_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:selectio_wiz:5.1 selectio_wiz_0 ]
  set_property -dict [ list \
   CONFIG.BUS_DIR {OUTPUTS} \
   CONFIG.BUS_IO_STD {LVDS_25} \
   CONFIG.BUS_SIG_TYPE {DIFF} \
   CONFIG.CLK_FWD_IO_STD {LVDS_25} \
   CONFIG.CLK_FWD_SIG_TYPE {DIFF} \
   CONFIG.SELIO_BUS_IN_DELAY {NONE} \
   CONFIG.SELIO_CLK_BUF {MMCM} \
   CONFIG.SELIO_CLK_IO_STD {LVDS_25} \
   CONFIG.SELIO_CLK_SIG_TYPE {DIFF} \
   CONFIG.SELIO_INTERFACE_TYPE {NETWORKING} \
   CONFIG.SERIALIZATION_FACTOR {4} \
   CONFIG.SYSTEM_DATA_WIDTH {14} \
   CONFIG.USE_SERIALIZATION {false} \
 ] $selectio_wiz_0

  # Create instance: system_ila_0, and set properties
  set system_ila_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:system_ila:1.1 system_ila_0 ]
  set_property -dict [ list \
   CONFIG.C_MON_TYPE {INTERFACE} \
   CONFIG.C_NUM_MONITOR_SLOTS {4} \
   CONFIG.C_SLOT_0_APC_EN {0} \
   CONFIG.C_SLOT_0_AXI_DATA_SEL {1} \
   CONFIG.C_SLOT_0_AXI_TRIG_SEL {1} \
   CONFIG.C_SLOT_0_INTF_TYPE {xilinx.com:interface:axis_rtl:1.0} \
   CONFIG.C_SLOT_1_APC_EN {0} \
   CONFIG.C_SLOT_1_AXI_DATA_SEL {1} \
   CONFIG.C_SLOT_1_AXI_TRIG_SEL {1} \
   CONFIG.C_SLOT_1_INTF_TYPE {xilinx.com:interface:axis_rtl:1.0} \
   CONFIG.C_SLOT_2_APC_EN {0} \
   CONFIG.C_SLOT_2_AXI_DATA_SEL {1} \
   CONFIG.C_SLOT_2_AXI_TRIG_SEL {1} \
   CONFIG.C_SLOT_2_INTF_TYPE {xilinx.com:interface:axis_rtl:1.0} \
   CONFIG.C_SLOT_3_APC_EN {0} \
   CONFIG.C_SLOT_3_AXI_DATA_SEL {1} \
   CONFIG.C_SLOT_3_AXI_TRIG_SEL {1} \
   CONFIG.C_SLOT_3_INTF_TYPE {xilinx.com:interface:axis_rtl:1.0} \
 ] $system_ila_0

  # Create instance: system_ila_1, and set properties
  set system_ila_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:system_ila:1.1 system_ila_1 ]
  set_property -dict [ list \
   CONFIG.C_MON_TYPE {NATIVE} \
   CONFIG.C_NUM_OF_PROBES {2} \
   CONFIG.C_PROBE0_TYPE {0} \
   CONFIG.C_PROBE1_TYPE {0} \
 ] $system_ila_1

  # Create instance: system_ila_2, and set properties
  set system_ila_2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:system_ila:1.1 system_ila_2 ]
  set_property -dict [ list \
   CONFIG.C_MON_TYPE {NATIVE} \
   CONFIG.C_NUM_OF_PROBES {1} \
   CONFIG.C_PROBE0_TYPE {0} \
 ] $system_ila_2

  # Create instance: util_ds_buf_0, and set properties
  set util_ds_buf_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 util_ds_buf_0 ]
  set_property -dict [ list \
   CONFIG.C_BUF_TYPE {BUFG} \
 ] $util_ds_buf_0

  # Create instance: util_ds_buf_1, and set properties
  set util_ds_buf_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 util_ds_buf_1 ]
  set_property -dict [ list \
   CONFIG.C_BUF_TYPE {OBUFDS} \
 ] $util_ds_buf_1

  # Create instance: util_ds_buf_2, and set properties
  set util_ds_buf_2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 util_ds_buf_2 ]
  set_property -dict [ list \
   CONFIG.C_BUF_TYPE {OBUFDS} \
 ] $util_ds_buf_2

  # Create instance: util_ds_buf_3, and set properties
  set util_ds_buf_3 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 util_ds_buf_3 ]
  set_property -dict [ list \
   CONFIG.C_BUF_TYPE {OBUFDS} \
 ] $util_ds_buf_3

  # Create instance: util_ds_buf_4, and set properties
  set util_ds_buf_4 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 util_ds_buf_4 ]
  set_property -dict [ list \
   CONFIG.C_BUF_TYPE {OBUFDS} \
 ] $util_ds_buf_4

  # Create instance: util_ds_buf_5, and set properties
  set util_ds_buf_5 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 util_ds_buf_5 ]
  set_property -dict [ list \
   CONFIG.C_BUF_TYPE {BUFG} \
 ] $util_ds_buf_5

  # Create instance: xlconcat_0, and set properties
  set xlconcat_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat:2.1 xlconcat_0 ]

  # Create instance: xlconstant_1, and set properties
  set xlconstant_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 xlconstant_1 ]

  # Create instance: xlslice_0, and set properties
  set xlslice_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 xlslice_0 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {41} \
   CONFIG.DIN_TO {28} \
   CONFIG.DIN_WIDTH {48} \
   CONFIG.DOUT_WIDTH {14} \
 ] $xlslice_0

  # Create instance: xlslice_1, and set properties
  set xlslice_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 xlslice_1 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {47} \
   CONFIG.DIN_TO {16} \
   CONFIG.DIN_WIDTH {48} \
   CONFIG.DOUT_WIDTH {32} \
 ] $xlslice_1

  # Create interface connections
  connect_bd_intf_net -intf_net ADPCMDeco_ip_0_AXI4_Stream_Master [get_bd_intf_pins ADPCMDeco_ip_0/AXI4_Stream_Master] [get_bd_intf_pins fir_compiler_1/S_AXIS_DATA]
  connect_bd_intf_net -intf_net ADPCMEnco_ip_0_AXI4_Stream_Master [get_bd_intf_pins ADPCMEnco_ip_0/AXI4_Stream_Master] [get_bd_intf_pins aes_ccm_stream_wrapp_0/s_axis]
  connect_bd_intf_net -intf_net aes_ccm_stream_wrapp_0_m_axis [get_bd_intf_pins aes_ccm_stream_wrapp_0/m_axis] [get_bd_intf_pins axis_broadcaster_0/S_AXIS]
  connect_bd_intf_net -intf_net axi_dma_0_M_AXIS_MM2S [get_bd_intf_pins ADPCMEnco_ip_0/AXI4_Stream_Slave] [get_bd_intf_pins axi_dma_0/M_AXIS_MM2S]
connect_bd_intf_net -intf_net [get_bd_intf_nets axi_dma_0_M_AXIS_MM2S] [get_bd_intf_pins ADPCMEnco_ip_0/AXI4_Stream_Slave] [get_bd_intf_pins system_ila_0/SLOT_0_AXIS]
  set_property HDL_ATTRIBUTE.DEBUG {true} [get_bd_intf_nets axi_dma_0_M_AXIS_MM2S]
  connect_bd_intf_net -intf_net axi_dma_0_M_AXI_MM2S [get_bd_intf_pins axi_dma_0/M_AXI_MM2S] [get_bd_intf_pins axi_mem_intercon/S00_AXI]
  connect_bd_intf_net -intf_net axi_dma_0_M_AXI_S2MM [get_bd_intf_pins axi_dma_0/M_AXI_S2MM] [get_bd_intf_pins axi_mem_intercon/S01_AXI]
  connect_bd_intf_net -intf_net axi_dma_0_M_AXI_SG [get_bd_intf_pins axi_dma_0/M_AXI_SG] [get_bd_intf_pins axi_mem_intercon/S02_AXI]
  connect_bd_intf_net -intf_net axi_mem_intercon_M00_AXI [get_bd_intf_pins axi_mem_intercon/M00_AXI] [get_bd_intf_pins processing_system7_0/S_AXI_HP0]
  connect_bd_intf_net -intf_net axis_broadcaster_0_M00_AXIS [get_bd_intf_pins axis_broadcaster_0/M00_AXIS] [get_bd_intf_pins loopback_rx_wrapper_0/s_axis]
  connect_bd_intf_net -intf_net axis_broadcaster_0_M01_AXIS [get_bd_intf_pins axis_broadcaster_0/M01_AXIS] [get_bd_intf_pins bpsk_mapper_0/s_axis]
connect_bd_intf_net -intf_net [get_bd_intf_nets axis_broadcaster_0_M01_AXIS] [get_bd_intf_pins axis_broadcaster_0/M01_AXIS] [get_bd_intf_pins system_ila_0/SLOT_3_AXIS]
  set_property HDL_ATTRIBUTE.DEBUG {true} [get_bd_intf_nets axis_broadcaster_0_M01_AXIS]
  connect_bd_intf_net -intf_net axis_data_fifo_0_M_AXIS [get_bd_intf_pins axis_data_fifo_0/M_AXIS] [get_bd_intf_pins cic_compiler_0/S_AXIS_DATA]
  connect_bd_intf_net -intf_net bpsk_mapper_0_m_axis [get_bd_intf_pins bpsk_mapper_0/m_axis] [get_bd_intf_pins fir_compiler_0/S_AXIS_DATA]
connect_bd_intf_net -intf_net [get_bd_intf_nets bpsk_mapper_0_m_axis] [get_bd_intf_pins fir_compiler_0/S_AXIS_DATA] [get_bd_intf_pins system_ila_0/SLOT_1_AXIS]
  set_property HDL_ATTRIBUTE.DEBUG {true} [get_bd_intf_nets bpsk_mapper_0_m_axis]
  connect_bd_intf_net -intf_net fir_compiler_0_M_AXIS_DATA [get_bd_intf_pins axis_data_fifo_0/S_AXIS] [get_bd_intf_pins fir_compiler_0/M_AXIS_DATA]
connect_bd_intf_net -intf_net [get_bd_intf_nets fir_compiler_0_M_AXIS_DATA] [get_bd_intf_pins fir_compiler_0/M_AXIS_DATA] [get_bd_intf_pins system_ila_0/SLOT_2_AXIS]
  set_property HDL_ATTRIBUTE.DEBUG {true} [get_bd_intf_nets fir_compiler_0_M_AXIS_DATA]
  connect_bd_intf_net -intf_net fir_compiler_1_M_AXIS_DATA [get_bd_intf_pins axi_dma_0/S_AXIS_S2MM] [get_bd_intf_pins fir_compiler_1/M_AXIS_DATA]
  connect_bd_intf_net -intf_net loopback_rx_wrapper_0_m_axis [get_bd_intf_pins ADPCMDeco_ip_0/AXI4_Stream_Slave] [get_bd_intf_pins loopback_rx_wrapper_0/m_axis]
  connect_bd_intf_net -intf_net processing_system7_0_DDR [get_bd_intf_ports DDR] [get_bd_intf_pins processing_system7_0/DDR]
  connect_bd_intf_net -intf_net processing_system7_0_FIXED_IO [get_bd_intf_ports FIXED_IO] [get_bd_intf_pins processing_system7_0/FIXED_IO]
  connect_bd_intf_net -intf_net processing_system7_0_M_AXI_GP0 [get_bd_intf_pins processing_system7_0/M_AXI_GP0] [get_bd_intf_pins ps7_0_axi_periph/S00_AXI]
  connect_bd_intf_net -intf_net ps7_0_axi_periph_M00_AXI [get_bd_intf_pins ADPCMDeco_ip_0/AXI4_Lite] [get_bd_intf_pins ps7_0_axi_periph/M00_AXI]
  connect_bd_intf_net -intf_net ps7_0_axi_periph_M01_AXI [get_bd_intf_pins ADPCMEnco_ip_0/AXI4_Lite] [get_bd_intf_pins ps7_0_axi_periph/M01_AXI]
  connect_bd_intf_net -intf_net ps7_0_axi_periph_M02_AXI [get_bd_intf_pins loopback_rx_wrapper_0/s_axi_lite] [get_bd_intf_pins ps7_0_axi_periph/M02_AXI]
  connect_bd_intf_net -intf_net ps7_0_axi_periph_M03_AXI [get_bd_intf_pins aes_ccm_stream_wrapp_0/s_axi_lite] [get_bd_intf_pins ps7_0_axi_periph/M03_AXI]
  connect_bd_intf_net -intf_net ps7_0_axi_periph_M04_AXI [get_bd_intf_pins axi_dma_0/S_AXI_LITE] [get_bd_intf_pins ps7_0_axi_periph/M04_AXI]
  connect_bd_intf_net -intf_net ps7_0_axi_periph_M05_AXI [get_bd_intf_pins prf_hopper_top_0/S_AXI] [get_bd_intf_pins ps7_0_axi_periph/M05_AXI]
  connect_bd_intf_net -intf_net ps7_0_axi_periph_M06_AXI [get_bd_intf_pins axi_quad_spi_0/AXI_LITE] [get_bd_intf_pins ps7_0_axi_periph/M06_AXI]
  connect_bd_intf_net -intf_net ps7_0_axi_periph_M07_AXI [get_bd_intf_pins ps7_0_axi_periph/M07_AXI] [get_bd_intf_pins security_trng_axi_0/s_axi]

  # Create port connections
  connect_bd_net -net GND1_dout [get_bd_pins GND1/dout] [get_bd_pins util_ds_buf_3/OBUF_IN]
  connect_bd_net -net GND2_dout [get_bd_pins GND2/dout] [get_bd_pins util_ds_buf_2/OBUF_IN]
  connect_bd_net -net GND_dout [get_bd_pins GND/dout] [get_bd_pins selectio_wiz_0/io_reset]
  connect_bd_net -net SPI0_MISO_I_0_1 [get_bd_ports SPI0_MISO_I_0] [get_bd_pins processing_system7_0/SPI0_MISO_I]
  connect_bd_net -net SPI1_MISO_I_0_1 [get_bd_ports SPI1_MISO_I_0] [get_bd_pins processing_system7_0/SPI1_MISO_I]
  connect_bd_net -net aes_ccm_stream_wrapp_0_hop_index [get_bd_pins aes_ccm_stream_wrapp_0/hop_index] [get_bd_pins hop_test_observer_0/src_index] [get_bd_pins prf_hopper_top_0/hop_index]
  connect_bd_net -net aes_ccm_stream_wrapp_0_hop_valid [get_bd_pins aes_ccm_stream_wrapp_0/hop_valid] [get_bd_pins hop_test_observer_0/src_valid] [get_bd_pins prf_hopper_top_0/hop_valid]
  connect_bd_net -net axi_dma_0_mm2s_introut [get_bd_pins axi_dma_0/mm2s_introut] [get_bd_pins xlconcat_0/In0]
  connect_bd_net -net axi_dma_0_s2mm_introut [get_bd_pins axi_dma_0/s2mm_introut] [get_bd_pins xlconcat_0/In1]
  connect_bd_net -net axi_quad_spi_0_io0_o [get_bd_ports DAC_SDI] [get_bd_pins axi_quad_spi_0/io0_o]
  connect_bd_net -net axi_quad_spi_0_sck_o [get_bd_ports DAC_SCK] [get_bd_pins axi_quad_spi_0/sck_o]
  connect_bd_net -net axi_quad_spi_0_ss_o [get_bd_ports DAC_CS] [get_bd_pins axi_quad_spi_0/ss_o]
  connect_bd_net -net cic_compiler_0_m_axis_data_tdata [get_bd_pins cic_compiler_0/m_axis_data_tdata] [get_bd_pins xlslice_1/Din]
  connect_bd_net -net dds_compiler_0_m_axis_data_tdata [get_bd_pins dds_compiler_0/m_axis_data_tdata] [get_bd_pins mult_gen_0/A] [get_bd_pins system_ila_1/probe0]
  set_property HDL_ATTRIBUTE.DEBUG {true} [get_bd_nets dds_compiler_0_m_axis_data_tdata]
  connect_bd_net -net hop_monitor_ready_1_dout [get_bd_pins hop_monitor_ready_1/dout] [get_bd_pins hop_test_observer_0/phase_ready]
  connect_bd_net -net hop_test_observer_0_dst_event [get_bd_pins hop_ila_dst/probe1] [get_bd_pins hop_test_observer_0/dst_event]
  connect_bd_net -net hop_test_observer_0_dst_record [get_bd_pins hop_ila_dst/probe0] [get_bd_pins hop_test_observer_0/dst_record]
  connect_bd_net -net hop_test_observer_0_src_event [get_bd_pins hop_ila_src/probe1] [get_bd_pins hop_test_observer_0/src_event]
  connect_bd_net -net hop_test_observer_0_src_record [get_bd_pins hop_ila_src/probe0] [get_bd_pins hop_test_observer_0/src_record]
  connect_bd_net -net io1_i_0_1 [get_bd_ports DAC_SDO] [get_bd_pins axi_quad_spi_0/io1_i]
  connect_bd_net -net mult_gen_0_P [get_bd_pins mult_gen_0/P] [get_bd_pins xlslice_0/Din]
  connect_bd_net -net prf_hopper_top_0_center_bw [get_bd_pins dds_compiler_0/s_axis_phase_tdata] [get_bd_pins hop_test_observer_0/dst_ftw] [get_bd_pins prf_hopper_top_0/center_bw] [get_bd_pins system_ila_1/probe1]
  set_property HDL_ATTRIBUTE.DEBUG {true} [get_bd_nets prf_hopper_top_0_center_bw]
  connect_bd_net -net prf_hopper_top_0_valid [get_bd_pins hop_test_observer_0/dst_valid] [get_bd_pins prf_hopper_top_0/valid]
  connect_bd_net -net proc_sys_reset_0_peripheral_aresetn [get_bd_pins hop_test_observer_0/dst_resetn] [get_bd_pins prf_hopper_top_0/S_AXI_ARESETN] [get_bd_pins proc_sys_reset_0/peripheral_aresetn] [get_bd_pins ps7_0_axi_periph/M05_ARESETN]
  connect_bd_net -net processing_system7_0_FCLK_CLK0 [get_bd_pins ADPCMDeco_ip_0/AXI4_Lite_ACLK] [get_bd_pins ADPCMDeco_ip_0/IPCORE_CLK] [get_bd_pins ADPCMEnco_ip_0/AXI4_Lite_ACLK] [get_bd_pins ADPCMEnco_ip_0/IPCORE_CLK] [get_bd_pins aes_ccm_stream_wrapp_0/aclk] [get_bd_pins axi_dma_0/m_axi_mm2s_aclk] [get_bd_pins axi_dma_0/m_axi_s2mm_aclk] [get_bd_pins axi_dma_0/m_axi_sg_aclk] [get_bd_pins axi_dma_0/s_axi_lite_aclk] [get_bd_pins axi_mem_intercon/ACLK] [get_bd_pins axi_mem_intercon/M00_ACLK] [get_bd_pins axi_mem_intercon/S00_ACLK] [get_bd_pins axi_mem_intercon/S01_ACLK] [get_bd_pins axi_mem_intercon/S02_ACLK] [get_bd_pins axi_quad_spi_0/ext_spi_clk] [get_bd_pins axi_quad_spi_0/s_axi_aclk] [get_bd_pins axis_broadcaster_0/aclk] [get_bd_pins axis_data_fifo_0/s_axis_aclk] [get_bd_pins bpsk_mapper_0/aclk] [get_bd_pins fir_compiler_0/aclk] [get_bd_pins fir_compiler_1/aclk] [get_bd_pins hop_ila_src/clk] [get_bd_pins hop_test_observer_0/src_clk] [get_bd_pins loopback_rx_wrapper_0/aclk] [get_bd_pins prf_hopper_top_0/hop_src_clk] [get_bd_pins processing_system7_0/FCLK_CLK0] [get_bd_pins processing_system7_0/M_AXI_GP0_ACLK] [get_bd_pins processing_system7_0/S_AXI_HP0_ACLK] [get_bd_pins ps7_0_axi_periph/ACLK] [get_bd_pins ps7_0_axi_periph/M00_ACLK] [get_bd_pins ps7_0_axi_periph/M01_ACLK] [get_bd_pins ps7_0_axi_periph/M02_ACLK] [get_bd_pins ps7_0_axi_periph/M03_ACLK] [get_bd_pins ps7_0_axi_periph/M04_ACLK] [get_bd_pins ps7_0_axi_periph/M06_ACLK] [get_bd_pins ps7_0_axi_periph/M07_ACLK] [get_bd_pins ps7_0_axi_periph/S00_ACLK] [get_bd_pins rst_ps7_0_50M/slowest_sync_clk] [get_bd_pins security_trng_axi_0/s_axi_aclk] [get_bd_pins system_ila_0/clk]
  connect_bd_net -net processing_system7_0_FCLK_CLK1 [get_bd_pins axis_data_fifo_0/m_axis_aclk] [get_bd_pins cic_compiler_0/aclk] [get_bd_pins dds_compiler_0/aclk] [get_bd_pins hop_ila_dst/clk] [get_bd_pins hop_test_observer_0/dst_clk] [get_bd_pins mult_gen_0/CLK] [get_bd_pins prf_hopper_top_0/S_AXI_ACLK] [get_bd_pins proc_sys_reset_0/slowest_sync_clk] [get_bd_pins processing_system7_0/FCLK_CLK1] [get_bd_pins ps7_0_axi_periph/M05_ACLK] [get_bd_pins selectio_wiz_0/clk_in] [get_bd_pins system_ila_1/clk] [get_bd_pins system_ila_2/clk] [get_bd_pins util_ds_buf_0/BUFG_I] [get_bd_pins util_ds_buf_5/BUFG_I]
  connect_bd_net -net processing_system7_0_FCLK_RESET0_N [get_bd_pins proc_sys_reset_0/ext_reset_in] [get_bd_pins processing_system7_0/FCLK_RESET0_N] [get_bd_pins rst_ps7_0_50M/ext_reset_in]
  connect_bd_net -net processing_system7_0_SPI0_MOSI_O [get_bd_ports SPI0_MOSI_O_0] [get_bd_pins processing_system7_0/SPI0_MOSI_O]
  connect_bd_net -net processing_system7_0_SPI0_SCLK_O [get_bd_ports SPI0_SCLK_O_0] [get_bd_pins processing_system7_0/SPI0_SCLK_O]
  connect_bd_net -net processing_system7_0_SPI0_SS_O [get_bd_ports SPI0_SS_O_0] [get_bd_pins processing_system7_0/SPI0_SS_O]
  connect_bd_net -net processing_system7_0_SPI1_MOSI_O [get_bd_ports SPI1_MOSI_O_0] [get_bd_pins processing_system7_0/SPI1_MOSI_O]
  connect_bd_net -net processing_system7_0_SPI1_SCLK_O [get_bd_ports SPI1_SCLK_O_0] [get_bd_pins processing_system7_0/SPI1_SCLK_O]
  connect_bd_net -net processing_system7_0_SPI1_SS_O [get_bd_ports SPI1_SS_O_0] [get_bd_pins processing_system7_0/SPI1_SS_O]
  connect_bd_net -net rst_ps7_0_50M_peripheral_aresetn [get_bd_pins ADPCMDeco_ip_0/AXI4_Lite_ARESETN] [get_bd_pins ADPCMDeco_ip_0/IPCORE_RESETN] [get_bd_pins ADPCMEnco_ip_0/AXI4_Lite_ARESETN] [get_bd_pins ADPCMEnco_ip_0/IPCORE_RESETN] [get_bd_pins aes_ccm_stream_wrapp_0/aresetn] [get_bd_pins axi_dma_0/axi_resetn] [get_bd_pins axi_mem_intercon/ARESETN] [get_bd_pins axi_mem_intercon/M00_ARESETN] [get_bd_pins axi_mem_intercon/S00_ARESETN] [get_bd_pins axi_mem_intercon/S01_ARESETN] [get_bd_pins axi_mem_intercon/S02_ARESETN] [get_bd_pins axi_quad_spi_0/s_axi_aresetn] [get_bd_pins axis_broadcaster_0/aresetn] [get_bd_pins axis_data_fifo_0/s_axis_aresetn] [get_bd_pins bpsk_mapper_0/aresetn] [get_bd_pins hop_test_observer_0/src_resetn] [get_bd_pins loopback_rx_wrapper_0/aresetn] [get_bd_pins prf_hopper_top_0/hop_src_aresetn] [get_bd_pins ps7_0_axi_periph/ARESETN] [get_bd_pins ps7_0_axi_periph/M00_ARESETN] [get_bd_pins ps7_0_axi_periph/M01_ARESETN] [get_bd_pins ps7_0_axi_periph/M02_ARESETN] [get_bd_pins ps7_0_axi_periph/M03_ARESETN] [get_bd_pins ps7_0_axi_periph/M04_ARESETN] [get_bd_pins ps7_0_axi_periph/M06_ARESETN] [get_bd_pins ps7_0_axi_periph/M07_ARESETN] [get_bd_pins ps7_0_axi_periph/S00_ARESETN] [get_bd_pins rst_ps7_0_50M/peripheral_aresetn] [get_bd_pins security_trng_axi_0/s_axi_aresetn] [get_bd_pins system_ila_0/resetn]
  connect_bd_net -net selectio_wiz_0_data_out_to_pins_n [get_bd_ports DAC_DATA_N] [get_bd_pins selectio_wiz_0/data_out_to_pins_n]
  connect_bd_net -net selectio_wiz_0_data_out_to_pins_p [get_bd_ports DAC_DATA_P] [get_bd_pins selectio_wiz_0/data_out_to_pins_p]
  connect_bd_net -net util_ds_buf_0_BUFG_O [get_bd_pins util_ds_buf_0/BUFG_O] [get_bd_pins util_ds_buf_1/OBUF_IN]
  connect_bd_net -net util_ds_buf_1_OBUF_DS_N [get_bd_ports DAC_CLK_N] [get_bd_pins util_ds_buf_1/OBUF_DS_N]
  connect_bd_net -net util_ds_buf_1_OBUF_DS_P [get_bd_ports DAC_CLK_P] [get_bd_pins util_ds_buf_1/OBUF_DS_P]
  connect_bd_net -net util_ds_buf_2_OBUF_DS_N [get_bd_ports DAC_ALIGN_N] [get_bd_pins util_ds_buf_2/OBUF_DS_N]
  connect_bd_net -net util_ds_buf_2_OBUF_DS_P [get_bd_ports DAC_ALIGN_P] [get_bd_pins util_ds_buf_2/OBUF_DS_P]
  connect_bd_net -net util_ds_buf_3_OBUF_DS_N [get_bd_ports DAC_SYNC_N] [get_bd_pins util_ds_buf_3/OBUF_DS_N]
  connect_bd_net -net util_ds_buf_3_OBUF_DS_P [get_bd_ports DAC_SYNC_P] [get_bd_pins util_ds_buf_3/OBUF_DS_P]
  connect_bd_net -net util_ds_buf_4_OBUF_DS_N [get_bd_ports DAC_DATACLK_N] [get_bd_pins util_ds_buf_4/OBUF_DS_N]
  connect_bd_net -net util_ds_buf_4_OBUF_DS_P [get_bd_ports DAC_DATACLK_P] [get_bd_pins util_ds_buf_4/OBUF_DS_P]
  connect_bd_net -net util_ds_buf_5_BUFG_O [get_bd_pins util_ds_buf_4/OBUF_IN] [get_bd_pins util_ds_buf_5/BUFG_O]
  connect_bd_net -net xlconcat_0_dout [get_bd_pins processing_system7_0/IRQ_F2P] [get_bd_pins xlconcat_0/dout]
  connect_bd_net -net xlconstant_1_dout [get_bd_pins dds_compiler_0/s_axis_phase_tvalid] [get_bd_pins hop_test_observer_0/phase_valid] [get_bd_pins xlconstant_1/dout]
  connect_bd_net -net xlslice_0_Dout [get_bd_pins selectio_wiz_0/data_out_from_device] [get_bd_pins system_ila_2/probe0] [get_bd_pins xlslice_0/Dout]
  set_property HDL_ATTRIBUTE.DEBUG {true} [get_bd_nets xlslice_0_Dout]
  connect_bd_net -net xlslice_1_Dout [get_bd_pins mult_gen_0/B] [get_bd_pins xlslice_1/Dout]

  # Create address segments
  assign_bd_address -offset 0x00000000 -range 0x40000000 -target_address_space [get_bd_addr_spaces axi_dma_0/Data_SG] [get_bd_addr_segs processing_system7_0/S_AXI_HP0/HP0_DDR_LOWOCM] -force
  assign_bd_address -offset 0x00000000 -range 0x40000000 -target_address_space [get_bd_addr_spaces axi_dma_0/Data_MM2S] [get_bd_addr_segs processing_system7_0/S_AXI_HP0/HP0_DDR_LOWOCM] -force
  assign_bd_address -offset 0x00000000 -range 0x40000000 -target_address_space [get_bd_addr_spaces axi_dma_0/Data_S2MM] [get_bd_addr_segs processing_system7_0/S_AXI_HP0/HP0_DDR_LOWOCM] -force
  assign_bd_address -offset 0x40040000 -range 0x00010000 -target_address_space [get_bd_addr_spaces processing_system7_0/Data] [get_bd_addr_segs ADPCMDeco_ip_0/AXI4_Lite/reg0] -force
  assign_bd_address -offset 0x40010000 -range 0x00010000 -target_address_space [get_bd_addr_spaces processing_system7_0/Data] [get_bd_addr_segs ADPCMEnco_ip_0/AXI4_Lite/reg0] -force
  assign_bd_address -offset 0x40020000 -range 0x00010000 -target_address_space [get_bd_addr_spaces processing_system7_0/Data] [get_bd_addr_segs aes_ccm_stream_wrapp_0/s_axi_lite/reg0] -force
  assign_bd_address -offset 0x40000000 -range 0x00010000 -target_address_space [get_bd_addr_spaces processing_system7_0/Data] [get_bd_addr_segs axi_dma_0/S_AXI_LITE/Reg] -force
  assign_bd_address -offset 0x41E00000 -range 0x00010000 -target_address_space [get_bd_addr_spaces processing_system7_0/Data] [get_bd_addr_segs axi_quad_spi_0/AXI_LITE/Reg] -force
  assign_bd_address -offset 0x40030000 -range 0x00010000 -target_address_space [get_bd_addr_spaces processing_system7_0/Data] [get_bd_addr_segs loopback_rx_wrapper_0/s_axi_lite/reg0] -force
  assign_bd_address -offset 0x43C00000 -range 0x00010000 -target_address_space [get_bd_addr_spaces processing_system7_0/Data] [get_bd_addr_segs prf_hopper_top_0/S_AXI/reg0] -force
  assign_bd_address -offset 0x40050000 -range 0x00010000 -target_address_space [get_bd_addr_spaces processing_system7_0/Data] [get_bd_addr_segs security_trng_axi_0/s_axi/reg0] -force


  # Restore current instance
  current_bd_instance $oldCurInst

  validate_bd_design
  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""


