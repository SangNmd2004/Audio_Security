# Read-only implementation inspection; no launch_runs/reset_run/save_project.
set out {D:/XilinxProjects/project_3/reports/priority_validation_20261119}
set fh [open "$out/implementation_summary.txt" w]
proc emit {s} {global fh; puts $fh $s; flush $fh; puts $s}
if {[catch {
open_project -read_only {D:/XilinxProjects/project_3/build/security/streaming_sg/streaming_sg.xpr}
set run [get_runs impl_1]
foreach p {STATUS NEEDS_REFRESH STATS.WNS STATS.TNS STATS.WHS STATS.THS STATS.TPWS} {emit "PV_TIMING $p=[get_property $p $run]"}
open_run impl_1
emit "PV_PART [get_property PART [current_design]]"
set text [report_utilization -return_string -quiet]
foreach line [split $text \n] {
 if {[regexp {^\|\s*(Slice LUTs\*?|Slice Registers|Block RAM Tile|DSPs|Bonded IOB|BUFGCTRL)\s*\|} $line]} {emit "PV_UTIL $line"}
}
foreach clock [get_clocks] {emit "PV_CLOCK [get_property NAME $clock] PERIOD=[get_property PERIOD $clock]"}
set cores [get_debug_cores -quiet]
emit "PV_DEBUG_CORE_COUNT [llength $cores]"
foreach core $cores {
 emit "PV_DEBUG_CORE $core"
 foreach port [get_debug_ports -of_objects $core -quiet] {
  emit "PV_DEBUG_PORT $port WIDTH=[get_property PORT_WIDTH $port]"
 }
}
write_debug_probes -force "$out/current_sg.ltx"
emit "PV_LTX_EXPORTED current_sg.ltx"
close_project
} message]} {emit "PV_INSPECTION_ERROR $message";close $fh;exit 1}
close $fh
exit 0
