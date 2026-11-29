set out {D:/XilinxProjects/project_3/reports/timing_diagnosis_20261119/debughub100_trial}
set fh [open "$out/export_status.txt" w]
proc emit {s} {global fh;puts $fh $s;flush $fh;puts $s}
if {[catch {
set_param general.maxThreads 1
open_checkpoint "$out/pvhop_debughub100_routed.dcp"
set summary [report_timing_summary -return_string]
set rf [open "$out/verified_timing.rpt" w];puts $rf $summary;close $rf
set rows [split $summary "\n"]
set metrics {}
for {set i 0} {$i<[llength $rows]} {incr i} {
 set row [lindex $rows $i]
 if {[string first {WNS(ns)} $row]>=0 && [string first {WPWS(ns)} $row]>=0} {
  set metrics [regexp -all -inline {[-+]?[0-9]+(?:\.[0-9]+)?} [lindex $rows [expr {$i+2}]]]
  break
 }
}
if {[llength $metrics]!=12} {error "Cannot parse 12-field Design Timing Summary; do not export"}
emit "TIMING_METRICS WNS=[lindex $metrics 0] TNS=[lindex $metrics 1] SETUP_FAIL=[lindex $metrics 2] WHS=[lindex $metrics 4] THS=[lindex $metrics 5] HOLD_FAIL=[lindex $metrics 6] WPWS=[lindex $metrics 8] TPWS=[lindex $metrics 9] PULSE_FAIL=[lindex $metrics 10]"
foreach index {0 4 8} {if {[lindex $metrics $index]<0} {error "Negative timing slack; do not export"}}
foreach index {1 2 5 6 9 10} {if {[lindex $metrics $index]!=0} {error "Timing violation; do not export"}}
# Coverage is included in verified_timing.rpt and final_timing.rpt.
report_drc -file "$out/verified_drc.rpt"
set errors 0
set critical 0
foreach violation [get_drc_violations -quiet] {
 set severity [get_property SEVERITY $violation]
 if {[string equal -nocase $severity Error]} {incr errors;emit "DRC_ERROR=$violation"}
 if {[string match -nocase {*Critical*} $severity]} {incr critical;emit "DRC_CRITICAL_WARNING=$violation"}
}
emit "DRC_ERRORS=$errors DRC_CRITICAL_WARNINGS=$critical"
if {$errors || $critical} {error "Review DRC errors/critical warnings before export"}
write_debug_probes -force "$out/pvhop_debughub100.ltx"
write_bitstream -force "$out/pvhop_debughub100.bit"
emit "VERIFIED_TIMING_DRC_BITSTREAM_PASS; unconstrained/IO coverage recorded separately; board not programmed"
close_design
} message]} {emit "EXPORT_ERROR=$message";catch {close_design};close $fh;exit 1}
close $fh
exit 0