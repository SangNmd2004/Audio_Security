set root [file normalize [pwd]]
open_project [file join $root build security vivado security_v2.xpr]
open_run impl_1
report_cdc -details -file [file join $root build security vivado cdc_details.rpt]
set hold_bad [get_timing_paths -quiet -delay_type min -slack_lesser_than 0 -max_paths 1]
if {[llength $hold_bad]} {error "Hold violation remains"}
puts "HOLD_CHECK_PASS"
close_project
