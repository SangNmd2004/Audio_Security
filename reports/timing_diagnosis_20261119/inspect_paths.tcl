set out {D:/XilinxProjects/project_3/reports/timing_diagnosis_20261119}
set fh [open "$out/path_summary.txt" w]
proc emit {s} {global fh;puts $fh $s;flush $fh;puts $s}
proc value {obj name} {
 if {[lsearch -nocase -exact [list_property $obj] $name]<0} {return {}}
 return [get_property $name $obj]
}
if {[catch {
open_project -read_only {D:/PVHop/pvhop.xpr}
set active 0
foreach r [get_runs] {
 set s [get_property STATUS $r]
 if {$r in {synth_1 impl_1}} {emit "PV_RUN_STATUS $r $s"}
 if {[regexp -nocase {running|queued|launching} $s]} {set active 1}
}
if {$active} {
 emit "PV_TIMING_QUERY_DEFERRED_ACTIVE_RUN"
} elseif {![string match {*Complete*} [get_property STATUS [get_runs impl_1]]]} {
 emit "PV_TIMING_QUERY_NO_COMPLETED_IMPLEMENTATION"
} else {
 open_run impl_1
 foreach r [get_runs impl_1] {
  foreach property {STATUS NEEDS_REFRESH STATS.WNS STATS.TNS STATS.WHS STATS.THS} {emit "PV_RUN_PROPERTY $property=[get_property $property $r]"}
 }
 set clock [get_clocks -quiet clk_fpga_1]
 if {[llength $clock]!=1} {error "Expected clk_fpga_1"}
 set paths [get_timing_paths -delay_type max -from $clock -to $clock -max_paths 10 -nworst 1]
 set number 0
 foreach p $paths {
  incr number
  emit "PV_PATH $number SLACK=[value $p SLACK] START=[value $p STARTPOINT_PIN] END=[value $p ENDPOINT_PIN] DELAY=[value $p DATAPATH_DELAY] LEVELS=[value $p LOGIC_LEVELS]"
  if {$number>2} {continue}
  set points [value $p TIMING_POINTS]
  foreach point $points {
   set pin [value $point PIN]
   if {$pin eq {}} {continue}
   foreach net [get_nets -quiet -of_objects [get_pins -quiet $pin]] {
    set loads [get_pins -quiet -leaf -of_objects $net -filter {DIRECTION==IN}]
    emit "PV_PATH_NET $number FANOUT=[llength $loads] PIN=$pin NET=$net"
   }
  }
 }
 emit "PV_TIMING_READ_ONLY_DIAGNOSIS_COMPLETE"
}
close_project
} message]} {emit "PV_TIMING_DIAGNOSIS_ERROR=$message";catch {close_project};close $fh;exit 1}
close $fh
exit 0
