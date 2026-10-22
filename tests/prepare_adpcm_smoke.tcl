# Isolated BD/catalog smoke test. Does not open or change the user's project.
set root [file normalize [file join [file dirname [info script]] ..]]
create_project -force adpcm_prepare_smoke [file join $root build security adpcm_prepare_smoke] -part xc7z020clg484-1
set_property IP_REPO_PATHS [list {D:/DownloadD/New folder/adpcm_de/ipcore} [file join $root ip_repo]] [current_project]
update_ip_catalog
create_bd_design design_1
create_bd_cell -type ip -vlnv xilinx.com:ip:ADPCMDeco_ip:1.1 ADPCMDeco_ip_0
create_bd_cell -type ip -vlnv xilinx.com:ip:fir_compiler:7.2 fir_compiler_1
set_property -dict [list CONFIG.CoefficientSource Vector CONFIG.CoefficientVector {70,95,115,90,6,-129,-280,-390,-398,-267,-10,301,551,615,412,-48,-645,-1160,-1341,-976,21,1560,3379,5098,6328,6774,6328,5098,3379,1560,21,-976,-1341,-1160,-645,-48,412,615,551,301,-10,-267,-398,-390,-280,-129,6,90,115,95,70} CONFIG.Coefficient_Fractional_Bits 2 CONFIG.Coefficient_Width 16 CONFIG.Quantization Quantize_Only CONFIG.Data_Width 32 CONFIG.Output_Width 32 CONFIG.Output_Rounding_Mode Truncate_LSBs CONFIG.DATA_Has_TLAST Packet_Framing CONFIG.M_DATA_Has_TREADY true] [get_bd_cells fir_compiler_1]
connect_bd_intf_net [get_bd_intf_pins ADPCMDeco_ip_0/AXI4_Stream_Master] [get_bd_intf_pins fir_compiler_1/S_AXIS_DATA]
foreach p {IPCORE_CLK AXI4_Lite_ACLK IPCORE_RESETN AXI4_Lite_ARESETN} {
    make_bd_pins_external [get_bd_pins ADPCMDeco_ip_0/$p]
}
foreach p [get_bd_ports -filter {TYPE == clk}] { set_property CONFIG.FREQ_HZ 20000000 $p }
connect_bd_net [get_bd_pins ADPCMDeco_ip_0/IPCORE_CLK] [get_bd_pins fir_compiler_1/aclk]
make_bd_intf_pins_external [get_bd_intf_pins ADPCMDeco_ip_0/AXI4_Lite] [get_bd_intf_pins ADPCMDeco_ip_0/AXI4_Stream_Slave] [get_bd_intf_pins fir_compiler_1/M_AXIS_DATA]
assign_bd_address -offset 0x0 -range 64K [get_bd_addr_segs ADPCMDeco_ip_0/AXI4_Lite/reg0]
save_bd_design
set smoke_wrapper [make_wrapper -files [get_files */design_1.bd] -top]
add_files -norecurse $smoke_wrapper
set_property top design_1_wrapper [current_fileset]
source [file join $root scripts refresh_adpcm_stream_fix.tcl]
source [file join $root scripts refresh_adpcm_stream_fix.tcl]
puts ADPCM_PREPARE_SMOKE_PASS
close_project
