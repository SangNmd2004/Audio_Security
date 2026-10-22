# Source in the current validated audio/TRNG project. Adds passive probes only.
# Does not launch synthesis/implementation or change radio/data connections.
set hop_root [file normalize [file join [file dirname [info script]] ..]]
source [file join $hop_root scripts security_bd_connect.tcl]
set hop_bd [get_files -quiet *.bd]
if {[llength $hop_bd]!=1} { error "Open the validated project with one Block Design" }
open_bd_design $hop_bd
current_bd_instance /
foreach cell {processing_system7_0 aes_ccm_stream_wrapp_0 prf_hopper_top_0 dds_compiler_0} {
    if {[llength [get_bd_cells -quiet $cell]]!=1} { error "Missing expected cell $cell" }
}
# Verify the data actually observed is the word wired to the DDS phase input.
set hop_ftw_net [get_bd_nets -of_objects [get_bd_pins prf_hopper_top_0/center_bw]]
if {$hop_ftw_net eq "" || $hop_ftw_net ne [get_bd_nets -of_objects [get_bd_pins dds_compiler_0/s_axis_phase_tdata]]} {
    error "DDS phase input is not directly connected to hopper center_bw"
}
if {[get_property CONFIG.Phase_Width [get_bd_cells dds_compiler_0]]!=28 ||
    [get_property CONFIG.Phase_Increment [get_bd_cells dds_compiler_0]] ne "Streaming"} {
    error "Expected 28-bit streaming DDS increment"
}
set hop_source [file join $hop_root rtl hop_test_observer.v]
if {![llength [get_files -quiet $hop_source]]} { add_files -norecurse $hop_source }
update_compile_order -fileset sources_1
if {![llength [get_bd_cells -quiet hop_test_observer_0]]} {
    create_bd_cell -type module -reference hop_test_observer hop_test_observer_0
} else {
    update_module_reference -verbose [get_ips -all *hop_test_observer_0*]
}
foreach side {src dst} {
    if {![llength [get_bd_cells -quiet hop_ila_$side]]} {
        create_bd_cell -type ip -vlnv xilinx.com:ip:ila:6.2 hop_ila_$side
    }
    set_property -dict [list CONFIG.C_NUM_OF_PROBES 2 CONFIG.C_PROBE0_WIDTH 128 CONFIG.C_PROBE1_WIDTH 1 CONFIG.C_DATA_DEPTH 1024 CONFIG.C_EN_STRG_QUAL 1] [get_bd_cells hop_ila_$side]
    security_connect_pins hop_test_observer_0/${side}_record hop_ila_$side/probe0
    security_connect_pins hop_test_observer_0/${side}_event hop_ila_$side/probe1
}
security_connect_pins processing_system7_0/FCLK_CLK0 hop_test_observer_0/src_clk hop_ila_src/clk
security_connect_pins aes_ccm_stream_wrapp_0/aresetn hop_test_observer_0/src_resetn
security_connect_pins aes_ccm_stream_wrapp_0/hop_index hop_test_observer_0/src_index
security_connect_pins aes_ccm_stream_wrapp_0/hop_valid hop_test_observer_0/src_valid
security_connect_pins processing_system7_0/FCLK_CLK1 hop_test_observer_0/dst_clk hop_ila_dst/clk
security_connect_pins prf_hopper_top_0/S_AXI_ARESETN hop_test_observer_0/dst_resetn
security_connect_pins prf_hopper_top_0/center_bw hop_test_observer_0/dst_ftw
security_connect_pins prf_hopper_top_0/valid hop_test_observer_0/dst_valid
security_connect_pins dds_compiler_0/s_axis_phase_tvalid hop_test_observer_0/phase_valid
if {[llength [get_bd_pins -quiet dds_compiler_0/s_axis_phase_tready]]} {
    security_connect_pins dds_compiler_0/s_axis_phase_tready hop_test_observer_0/phase_ready
} else {
    if {![llength [get_bd_cells -quiet hop_monitor_ready_1]]} {
        create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 hop_monitor_ready_1
    }
    set_property -dict [list CONFIG.CONST_WIDTH 1 CONFIG.CONST_VAL 1] [get_bd_cells hop_monitor_ready_1]
    security_connect_pins hop_monitor_ready_1/dout hop_test_observer_0/phase_ready
}
validate_bd_design
save_bd_design
generate_target all $hop_bd
update_compile_order -fileset sources_1
puts "HOP_ILA_PREPARED: source20MHz/destination200MHz, 1024 events each. Rebuild bitstream and matching LTX yourself."
