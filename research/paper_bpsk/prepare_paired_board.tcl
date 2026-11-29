# Prepare only. User launches synthesis/implementation after simulation PASS.
set_param general.maxThreads 1
set here [file dirname [file normalize [info script]]]
set root [file dirname [file dirname $here]]
set out [file join $root reports dds_paired_20261126]
set f [open [file join $out simulation_result.json] r];set receipt [read $f];close $f
if {![string match *REAL_IP_PAIRED_SIM_PASS* $receipt]} {error "Real-IP simulation PASS required"}
if {[file exists [file join $out board_project_ready.txt]]} {error "Paired board project already prepared"}
open_project D:/FHPair_20261126/fhpair.xpr
set_property board_part xilinx.com:zc702:part0:1.4 [current_project]
set paired_dds_config {}
set f [open [file join $out cloned_dds_configuration.tsv] r]
while {[gets $f line]>=0} {
    lassign [split $line \t] key value
    if {$key ne ""} {lappend paired_dds_config $key $value}
}
close $f
# Standalone copy is kept for simulation; the BD gets the identical configuration.
create_bd_design paired
set ps [create_bd_cell -type ip -vlnv xilinx.com:ip:processing_system7:5.5 ps7]
apply_bd_automation -rule xilinx.com:bd_rule:processing_system7 -config {make_external "FIXED_IO, DDR" apply_board_preset "1" Master "Disable" Slave "Disable"} $ps
set_property -dict [list CONFIG.PCW_USE_M_AXI_GP0 0 CONFIG.PCW_EN_CLK1_PORT 1 CONFIG.PCW_EN_RST1_PORT 1 CONFIG.PCW_FPGA1_PERIPHERAL_FREQMHZ 200.000000] $ps
set h [create_bd_cell -type module -reference paired_harness stimulus]
set dds [create_bd_cell -type ip -vlnv xilinx.com:ip:dds_compiler:6.0 production_dds]
set_property -dict $paired_dds_config $dds
set ila [create_bd_cell -type ip -vlnv xilinx.com:ip:ila:6.2 capture]
set_property CONFIG.C_MONITOR_TYPE Native $ila
set_property -dict [list CONFIG.C_NUM_OF_PROBES 3 CONFIG.C_PROBE0_WIDTH 64 CONFIG.C_PROBE1_WIDTH 64 CONFIG.C_PROBE2_WIDTH 1 CONFIG.C_DATA_DEPTH 4096 CONFIG.C_EN_STRG_QUAL 1 CONFIG.C_INPUT_PIPE_STAGES 1] $ila
set_property CONFIG.C_PROBE1_WIDTH 64 $ila
connect_bd_net [get_bd_pins $ps/FCLK_CLK1] [get_bd_pins $h/clk] [get_bd_pins $dds/aclk] [get_bd_pins $ila/clk]
connect_bd_net [get_bd_pins $ps/FCLK_RESET1_N] [get_bd_pins $h/resetn]
foreach {from to} {increment s_axis_phase_tdata input_valid s_axis_phase_tvalid} {
    connect_bd_net [get_bd_pins $h/$from] [get_bd_pins $dds/$to]
}
foreach {from to} {m_axis_data_tdata dds_sample m_axis_data_tvalid data_valid m_axis_phase_tdata dds_phase m_axis_phase_tvalid phase_valid} {
    connect_bd_net [get_bd_pins $dds/$from] [get_bd_pins $h/$to]
}
foreach {from to} {record_a probe0 record_b probe1 tick probe2} {
    connect_bd_net [get_bd_pins $h/$from] [get_bd_pins $ila/$to]
}
set f [open [file join $out paired_board_dds_configuration.tsv] w]
foreach {p expected} $paired_dds_config {
    set actual [get_property $p $dds]
    puts $f "$p\t$actual"
    if {$actual ne $expected} {error "Board DDS differs: $p expected=$expected actual=$actual"}
}
close $f
validate_bd_design
foreach {pin expected} {probe0 64 probe1 64 probe2 1} {
    set p [get_bd_pins $ila/$pin]
    set left [get_property LEFT $p];set right [get_property RIGHT $p]
    set width 1
    if {$left ne "" && $right ne ""} {set width [expr {abs($left-$right)+1}]}
    if {$width!=$expected} {error "ILA width mismatch: $pin=$width expected=$expected"}
}
save_bd_design
set bd [get_files */paired.bd]
generate_target all $bd
add_files -norecurse [make_wrapper -files $bd -top]
set_property top paired_wrapper [get_filesets sources_1]
update_compile_order -fileset sources_1
set_property STRATEGY Performance_ExplorePostRoutePhysOpt [get_runs impl_1]
set f [open [file join $out board_project_ready.txt] w]
puts $f "PAIRED_BOARD_PROJECT_READY: D:/FHPair_20261126/fhpair.xpr"
puts $f "synth_1=[get_property STATUS [get_runs synth_1]]; impl_1=[get_property STATUS [get_runs impl_1]]; no build launched"
close $f
puts "PAIRED_BOARD_PROJECT_READY_NO_BUILD_LAUNCHED"
close_project
