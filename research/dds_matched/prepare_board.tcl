# Prepare project only; user owns synthesis/implementation launches.
set_param general.maxThreads 1
set here [file dirname [file normalize [info script]]]
set root [file dirname [file dirname $here]]
set out [file join $root reports dds_matched_20261126]
set ready [file join $out board_project_ready.txt]
if {[file exists $ready]} {error "Board preparation already sealed"}
set f [open [file join $out simulation_result.json] r];set receipt [read $f];close $f
if {![string match *MATCHED_REAL_IP_SIM_PASS* $receipt]} {error "Real-IP simulation PASS required"}
open_project D:/FHMatch_20261126/fhmatch.xpr
set_property board_part xilinx.com:zc702:part0:1.4 [current_project]
set eq_dds_config {}
set f [open [file join $out matched_ip_configuration.tsv] r]
while {[gets $f line]>=0} {
    lassign [split $line \t] key value
    if {$key ne "" && $key ne "CONFIG.Latency"} {lappend eq_dds_config $key $value}
}
close $f
set stale [get_files -quiet */matched.bd]
if {[llength $stale]} {remove_files $stale}
create_bd_design matched_eq
set ps [create_bd_cell -type ip -vlnv xilinx.com:ip:processing_system7:5.5 ps7]
apply_bd_automation -rule xilinx.com:bd_rule:processing_system7 -config {make_external "FIXED_IO, DDR" apply_board_preset "1" Master "Disable" Slave "Disable"} $ps
set_property -dict [list CONFIG.PCW_USE_M_AXI_GP0 0 CONFIG.PCW_EN_CLK1_PORT 1 CONFIG.PCW_EN_RST1_PORT 1 CONFIG.PCW_FPGA1_PERIPHERAL_FREQMHZ 200.000000] $ps
set h [create_bd_cell -type module -reference matched_harness stimulus]
set dds [create_bd_cell -type ip -vlnv xilinx.com:ip:dds_compiler:6.0 matched_dds]
set_property CONFIG.Parameter_Entry Hardware_Parameters $dds
set_property -dict $eq_dds_config $dds
set ila [create_bd_cell -type ip -vlnv xilinx.com:ip:ila:6.2 capture]
set_property CONFIG.C_MONITOR_TYPE Native $ila
set_property CONFIG.C_NUM_OF_PROBES 3 $ila
foreach {key value} {C_PROBE0_WIDTH 64 C_PROBE1_WIDTH 64 C_PROBE2_WIDTH 1 C_DATA_DEPTH 4096 C_EN_STRG_QUAL 1 C_INPUT_PIPE_STAGES 1} {set_property CONFIG.$key $value $ila}
connect_bd_net [get_bd_pins $ps/FCLK_CLK1] [get_bd_pins $h/clk] [get_bd_pins $dds/aclk] [get_bd_pins $ila/clk]
connect_bd_net [get_bd_pins $ps/FCLK_RESET1_N] [get_bd_pins $h/resetn]
foreach {from to} {increment s_axis_phase_tdata input_valid s_axis_phase_tvalid} {connect_bd_net [get_bd_pins $h/$from] [get_bd_pins $dds/$to]}
foreach {from to} {m_axis_data_tdata dds_sample m_axis_data_tvalid data_valid m_axis_phase_tdata dds_phase m_axis_phase_tvalid phase_valid} {connect_bd_net [get_bd_pins $dds/$from] [get_bd_pins $h/$to]}
foreach {from to} {record_a probe0 record_b probe1 tick probe2} {connect_bd_net [get_bd_pins $h/$from] [get_bd_pins $ila/$to]}
validate_bd_design
set f [open [file join $out board_configuration.tsv] w]
foreach {key expected} $eq_dds_config {
    set actual [get_property $key $dds];puts $f "$key\t$actual"
    if {$actual ne $expected} {error "Board/simulation configuration mismatch: $key=$actual expected=$expected"}
}
puts $f "CONFIG.Latency\t[get_property CONFIG.Latency $dds]"
if {[get_property CONFIG.Latency $dds]!=3} {error "DDS latency differs from simulation"}
foreach {name expected} {probe0 64 probe1 64 probe2 1} {
    set p [get_bd_pins $ila/$name];set left [get_property LEFT $p];set right [get_property RIGHT $p]
    set width 1
    if {$left ne "" && $right ne ""} {set width [expr {abs($left-$right)+1}]}
    puts $f "ILA_$name\t$width"
    if {$width!=$expected} {error "Actual ILA pin width wrong: $name=$width"}
}
close $f
save_bd_design
set bd [get_files */matched_eq.bd]
generate_target all $bd
add_files -norecurse [make_wrapper -files $bd -top]
set_property top matched_eq_wrapper [get_filesets sources_1]
update_compile_order -fileset sources_1
set_property STRATEGY Performance_ExplorePostRoutePhysOpt [get_runs impl_1]
set f [open $ready w]
puts $f "MATCHED_BOARD_PROJECT_READY: D:/FHMatch_20261126/fhmatch.xpr"
puts $f "Real IP P10/W10; Native ILA64/64/1; source clock200MHz nominal; no build launched"
puts $f "synth_1=[get_property STATUS [get_runs synth_1]];impl_1=[get_property STATUS [get_runs impl_1]]"
close $f
puts "MATCHED_BOARD_PROJECT_READY_NO_BUILD_LAUNCHED"
close_project
