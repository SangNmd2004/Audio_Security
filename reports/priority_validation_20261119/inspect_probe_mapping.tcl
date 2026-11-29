set out {D:/XilinxProjects/project_3/reports/priority_validation_20261119}
set fh [open "$out/probe_mapping_summary.txt" w]
proc emit {s} {global fh; puts $fh $s; flush $fh; puts $s}
if {[catch {
open_project -read_only {D:/XilinxProjects/project_3/build/security/streaming_sg/streaming_sg.xpr}
open_run impl_1
foreach core [get_debug_cores -quiet] {
 if {![string match *system_ila* $core]} {continue}
 foreach number {0 5 9 12 1} {
  set pin [get_pins -quiet [format {%s/probe%d[0]} $core $number]]
  if {![llength $pin]} {continue}
  set nets [get_nets -quiet -segments -of_objects $pin]
  emit "PV_PROBE $core/$number NETS=$nets"
  set drivers [get_pins -quiet -leaf -of_objects $nets -filter {DIRECTION==OUT}]
  emit "PV_DRIVERS $core/$number $drivers"
 }
}
if {[catch {set ct [check_timing -return_string]} err]} {emit "PV_COVERAGE_UNAVAILABLE $err"} else {
 foreach line [split $ct \n] {if {[regexp {checking .*\([0-9]+\)} $line]} {emit "PV_COVERAGE $line"}}
}
close_project
} message]} {emit "PV_MAPPING_ERROR $message";close $fh;exit 1}
close $fh
exit 0
