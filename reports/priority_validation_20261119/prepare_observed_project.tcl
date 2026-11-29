# Prepare a separate observed SG project; never launch synth/implementation.
set root {D:/XilinxProjects/project_3}
set out [file join $root build security sg_hop_observed_20261119]
if {[file exists $out]} {error "Fresh output directory required"}
open_project -read_only [file join $root build security streaming_sg streaming_sg.xpr]
save_project_as -exclude_run_results sg_hop_observed $out
set bd [get_files -quiet *.bd]
if {[llength $bd]!=1 || [string first "$out/" [file normalize $bd]]!=0} {error "Observed BD is not isolated"}
open_bd_design $bd
set frozen {}
foreach pin {aes_ccm_stream_wrapp_0/hop_index aes_ccm_stream_wrapp_0/hop_valid prf_hopper_top_0/center_bw prf_hopper_top_0/valid dds_compiler_0/s_axis_phase_tdata dds_compiler_0/s_axis_phase_tvalid} {
 set p [get_bd_pins $pin];set net [get_bd_nets -of_objects $p]
 lappend frozen [list $pin [lsort [get_bd_pins -of_objects $net]]]
}
source [file join $root scripts prepare_hop_ila.tcl]
foreach entry $frozen {
 lassign $entry pin old
 set net [get_bd_nets -of_objects [get_bd_pins $pin]];set now [get_bd_pins -of_objects $net]
 foreach endpoint $old {if {$endpoint ni $now} {error "Lost original endpoint $endpoint on $pin"}}
}
if {[get_property CONFIG.c_include_sg [get_bd_cells axi_dma_0]]!=1 || [get_property CONFIG.c_sg_include_stscntrl_strm [get_bd_cells axi_dma_0]]!=0} {error "SG configuration changed"}
validate_bd_design
save_bd_design
set f [open [file join $root reports priority_validation_20261119 observed_project_ready.txt] w]
puts $f "PROJECT=[current_project]"
puts $f "PATH=$out/sg_hop_observed.xpr"
puts $f "STATUS=PREPARED_NO_SYNTH_NO_IMPLEMENTATION"
puts $f "ORIGINAL_DATA_ENDPOINTS_PRESERVED=1"
puts $f "SG_CONTROL_STATUS_DISABLED=1"
puts $f "CLOCKS=20/200MHz"
close $f
close_project
puts "PV_OBSERVED_PROJECT_PREPARED"
exit 0
