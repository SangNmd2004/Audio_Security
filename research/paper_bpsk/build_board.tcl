# Isolated ZC702 measurement bitstream. No production project edits/programming.
set_param general.maxThreads 1
set here [file dirname [file normalize [info script]]]
set root [file dirname [file dirname $here]]
set evidence [file join $root reports paper_bpsk_board_20261126]
set build D:/FHBpsk_20261126
if {[file exists $build]} {error "Fresh build directory required: $build"}
set f [open [file join $evidence latest_harness_sim.json] r]
set pointer [read $f];close $f
if {![regexp {"directory":\s*"([^"]+)"} $pointer -> sim]} {error "Missing harness simulation"}
set sim [string map [list {\\} /] $sim]
set f [open [file join $sim result.json] r];set receipt [read $f];close $f
if {![string match *HARNESS_SIM_PASS* $receipt]} {error "Harness simulation has not passed"}
create_project fhbpsk $build -part xc7z020clg484-1
set board [get_board_parts -quiet xilinx.com:zc702:part0:1.4]
if {[llength $board]!=1} {error "Installed ZC702 board preset required"}
set_property board_part $board [current_project]
file copy [file join $sim sine10.mem] [file join $build sine10.mem]
add_files -norecurse [list [file join $here beritelli_bpsk.v] [file join $here paper_bpsk_harness.v] [file join $build sine10.mem]]
create_bd_design bench
set ps [create_bd_cell -type ip -vlnv xilinx.com:ip:processing_system7:5.5 processing_system7_0]
apply_bd_automation -rule xilinx.com:bd_rule:processing_system7 -config {make_external "FIXED_IO, DDR" apply_board_preset "1" Master "Disable" Slave "Disable"} $ps
set_property -dict [list CONFIG.PCW_USE_M_AXI_GP0 0 CONFIG.PCW_EN_CLK1_PORT 1 CONFIG.PCW_EN_RST1_PORT 1 CONFIG.PCW_FPGA1_PERIPHERAL_FREQMHZ 200.000000] $ps
set harness [create_bd_cell -type module -reference paper_bpsk_harness harness]
set ila [create_bd_cell -type ip -vlnv xilinx.com:ip:ila:6.2 capture]
set_property -dict [list CONFIG.C_NUM_OF_PROBES 2 CONFIG.C_PROBE0_WIDTH 64 CONFIG.C_PROBE1_WIDTH 1 CONFIG.C_DATA_DEPTH 4096 CONFIG.C_EN_STRG_QUAL 1 CONFIG.C_INPUT_PIPE_STAGES 0] $ila
connect_bd_net [get_bd_pins $ps/FCLK_CLK1] [get_bd_pins $harness/clk] [get_bd_pins $ila/clk]
connect_bd_net [get_bd_pins $ps/FCLK_RESET1_N] [get_bd_pins $harness/resetn]
connect_bd_net [get_bd_pins $harness/record] [get_bd_pins $ila/probe0]
connect_bd_net [get_bd_pins $harness/tick] [get_bd_pins $ila/probe1]
validate_bd_design
save_bd_design
set f [open [file join $evidence board_configuration.tsv] w]
puts $f "board_part\t[get_property BOARD_PART [current_project]]"
puts $f "part\t[get_property PART [current_project]]"
puts $f "FCLK1_requested_MHz\t[get_property CONFIG.PCW_FPGA1_PERIPHERAL_FREQMHZ $ps]"
puts $f "PS_clock_input_MHz\t[get_property CONFIG.PCW_CRYSTAL_PERIPHERAL_FREQMHZ $ps]"
puts $f "preset\tInstalled Xilinx ZC702 board preset; no fabricated pin assignments"
close $f
set bd [get_files */bench.bd]
generate_target all $bd
set wrapper [make_wrapper -files $bd -top]
add_files -norecurse $wrapper
set_property top bench_wrapper [current_fileset]
update_compile_order -fileset sources_1
launch_runs synth_1 -jobs 1
wait_on_run synth_1
if {![string match *Complete* [get_property STATUS [get_runs synth_1]]]} {error "Board synthesis failed"}
launch_runs impl_1 -to_step write_bitstream -jobs 1
wait_on_run impl_1
if {![string match *Complete* [get_property STATUS [get_runs impl_1]]]} {error "Board implementation failed"}
open_run impl_1
set setup [get_timing_paths -quiet -delay_type max -max_paths 1]
set hold [get_timing_paths -quiet -delay_type min -max_paths 1]
if {![llength $setup] || ![llength $hold]} {error "No timing paths"}
set wns [get_property SLACK [lindex $setup 0]]
set whs [get_property SLACK [lindex $hold 0]]
set f [open [file join $evidence timing.tsv] w]
puts $f "setup_slack_ns\t$wns\nhold_slack_ns\t$whs"
foreach clk [get_clocks] {puts $f "clock_[get_property NAME $clk]_period_ns\t[get_property PERIOD $clk]"}
close $f
if {$wns<0 || $whs<0} {error "Board timing failed"}
write_debug_probes -force [file join $evidence bench.ltx]
set bit [file join [get_property DIRECTORY [get_runs impl_1]] bench_wrapper.bit]
file copy $bit [file join $evidence bench.bit]
write_hw_platform -fixed -include_bit -force -file [file join $evidence bench.xsa]
write_checkpoint -force [file join $evidence board_routed.dcp]
set f [open [file join $evidence build_ready.txt] w]
puts $f "BOARD_BUILD_READY; setup=$wns ns; hold=$whs ns; not programmed"
close $f
puts "PAPER_BOARD_BUILD_READY"
close_project
