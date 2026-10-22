# Run from workspace root: vivado -mode batch -source scripts/build_vivado_security.tcl
# Saves an independent project; existing project runs/XSA remain untouched.
set root [file normalize [pwd]]
set out [file join $root build security vivado]
if {[file exists [file join $out security_v2.xpr]]} {
    open_project [file join $out security_v2.xpr]
} else {
    open_project [file join $root project_3.xpr]
    save_project_as security_v2 $out
}
foreach name {aes_ccm_stream_wrapper.v loopback_rx_wrapper.v bpsk_mapper.v key_expansion.v prf_hopper_top.v} {
    file copy -force [file join $root project_3.srcs sources_1 new $name] [get_files */$name]
}
set xdc [get_files *dac3171_constraints.xdc]
if {[file normalize $xdc] ne [file join $root dac3171_constraints.xdc]} {
    file copy -force [file join $root dac3171_constraints.xdc] $xdc
}
update_compile_order -fileset sources_1
set_property top design_1_wrapper [current_fileset]
open_bd_design [get_files */design_1.bd]
foreach pattern {*aes_ccm_stream_wrapp* *loopback_rx_wrapper* *bpsk_mapper* *prf_hopper_top*} {
    update_module_reference -verbose [get_ips -all $pattern]
}
current_bd_instance /
connect_bd_net [get_bd_pins /processing_system7_0/FCLK_CLK0] [get_bd_pins /prf_hopper_top_0/hop_src_clk]
connect_bd_net [get_bd_pins /aes_ccm_stream_wrapp_0/aresetn] [get_bd_pins /prf_hopper_top_0/hop_src_aresetn]
validate_bd_design
save_bd_design
generate_target all [get_files */design_1.bd]
update_compile_order -fileset sources_1
reset_run synth_1
launch_runs synth_1 -jobs 4
wait_on_run synth_1
if {[get_property PROGRESS [get_runs synth_1]] ne "100%"} { error "Synthesis failed" }
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} { error "Implementation failed" }
open_run impl_1
report_timing_summary -delay_type min_max -report_unconstrained -file [file join $out timing_summary.rpt]
report_utilization -file [file join $out utilization.rpt]
report_drc -file [file join $out drc.rpt]
report_cdc -file [file join $out cdc.rpt]
report_cdc -details -file [file join $out cdc_details.rpt]
set bad [get_timing_paths -quiet -slack_lesser_than 0 -max_paths 1]
if {[llength $bad]} { error "Negative setup slack: inspect timing report before exporting" }
set bad_hold [get_timing_paths -quiet -delay_type min -slack_lesser_than 0 -max_paths 1]
if {[llength $bad_hold]} { error "Negative hold slack: inspect timing report before exporting" }
write_hw_platform -fixed -include_bit -force -file [file join $root build security security_v2.xsa]
puts "SECURITY_BUILD_PASS"
close_project
