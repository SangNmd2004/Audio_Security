set out {D:/XilinxProjects/project_3/reports/timing_diagnosis_20261119/postroute_trial}
set fh [open "$out/status.txt" w]
proc emit {s} {global fh; puts $fh $s;flush $fh;puts $s}
proc snapshot {label} {
 global out
 set setup [get_timing_paths -delay_type max -max_paths 1]
 set hold [get_timing_paths -delay_type min -max_paths 1]
 emit "$label SETUP=[get_property SLACK $setup] HOLD=[get_property SLACK $hold]"
 foreach clock [get_clocks] {emit "$label CLOCK=$clock PERIOD=[get_property PERIOD $clock]"}
 foreach p [get_timing_paths -delay_type max -max_paths 10] {
  emit "$label PATH SLACK=[get_property SLACK $p] FROM=[get_property STARTPOINT_PIN $p] TO=[get_property ENDPOINT_PIN $p]"
 }
 report_timing_summary -file "$out/${label}_timing.rpt"
 return [list [get_property SLACK $setup] [get_property SLACK $hold]]
}
if {[catch {
 set_param general.maxThreads 1
 open_project -read_only {D:/PVHop/pvhop.xpr}
 if {[get_property NEEDS_REFRESH [get_runs impl_1]]} {error "Implementation needs refresh"}
 if {![string match {*Complete*} [get_property STATUS [get_runs impl_1]]]} {error "Implementation is not complete"}
 open_run impl_1
 snapshot BEFORE
 emit "PHYS_OPT_STARTED AggressiveExplore"
 phys_opt_design -directive AggressiveExplore
 set result [snapshot AFTER]
 write_checkpoint -force "$out/pvhop_postroute_opt.dcp"
 if {[lindex $result 0]>=0 && [lindex $result 1]>=0} {
  emit "POSTROUTE_SETUP_HOLD_PASS; pulse-width/coverage/DRC and artifact export still require review"
 } else {emit "POSTROUTE_TIMING_NOT_CLOSED"}
 close_project
} message]} {emit "POSTROUTE_ERROR=$message";catch {close_project};close $fh;exit 1}
close $fh
exit 0
