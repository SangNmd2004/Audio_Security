# Read an existing routed checkpoint; never launch synthesis or implementation.
set_param general.maxThreads 1
set audit_out [file normalize [lindex $argv 0]]
set audit_checkpoint [file normalize [lindex $argv 1]]
file mkdir $audit_out
open_checkpoint $audit_checkpoint
set audit_metrics [open [file join $audit_out metrics.tsv] w]
puts $audit_metrics "part\t[get_property PART [current_design]]"
foreach audit_kind {max min} {
    set audit_path [get_timing_paths -quiet -delay_type $audit_kind -max_paths 1]
    if {![llength $audit_path]} {error "No constrained timing path for $audit_kind"}
    puts $audit_metrics "slack_$audit_kind\t[get_property SLACK $audit_path]"
}
foreach audit_clock [get_clocks -quiet] {
    puts $audit_metrics "clock\t$audit_clock\t[get_property PERIOD $audit_clock]"
}
foreach audit_property {BITSTREAM.CONFIG.USR_ACCESS BITSTREAM.GENERAL.COMPRESS} {
    puts $audit_metrics "property\t$audit_property\t[get_property $audit_property [current_design]]"
}
report_timing_summary -delay_type min_max -report_unconstrained -max_paths 10 -file [file join $audit_out timing_summary.rpt]
check_timing -verbose -file [file join $audit_out check_timing.rpt]
report_drc -file [file join $audit_out drc.rpt]
foreach audit_violation [get_drc_violations -quiet] {
    puts $audit_metrics "drc\t[get_property SEVERITY $audit_violation]\t[get_property NAME $audit_violation]"
}
report_cdc -details -file [file join $audit_out cdc.rpt]
report_clock_interaction -file [file join $audit_out clock_interaction.rpt]
report_utilization -file [file join $audit_out utilization.rpt]
close $audit_metrics
# Export only: payload comparison binds this checkpoint to the archived image.
# The original checkpoint/bit are never overwritten or programmed.
write_bitstream -force [file join $audit_out checkpoint_reexport.bit]
set audit_marker [open [file join $audit_out complete.txt] w]
puts $audit_marker "EXISTING_CHECKPOINT_AUDIT_COMPLETE"
close $audit_marker
close_design
