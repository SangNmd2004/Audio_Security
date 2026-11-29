set f [open {D:/XilinxProjects/project_3/reports/hop_capture_20261125_233119/hardware_current_state.txt} w]
if {[catch {
 open_hw_manager
 connect_hw_server -url localhost:3121
 set ts [get_hw_targets -quiet]
 if {[llength $ts]!=1} {error "Expected one JTAG target"}
 current_hw_target [lindex $ts 0]
 open_hw_target
 set ds {}
 foreach d [get_hw_devices -quiet] {if {[string match xc7z020* [get_property PART $d]]} {lappend ds $d}}
 if {[llength $ds]!=1} {error "Expected one ZC702 device"}
 set d [lindex $ds 0]
 current_hw_device $d
 set_property PROBES.FILE {D:/XilinxProjects/project_3/reports/hop_capture_20261125_233119/actual_run.ltx} $d
 refresh_hw_device $d
 source {D:/XilinxProjects/project_3/scripts/hop_ila_common.tcl}
 foreach side {src dst} {
  set ila [hop_find_ila $side]
  puts $f "ILA_${side}=[get_property CELL_NAME $ila]"
  set event [hop_event_probe $ila]
  puts $f "EVENT_${side}=$event"
  if {$side eq "src"} {
   set found {}
   foreach p [get_hw_probes -of_objects $ila] {
    if {[get_property PROBE_PORT $p]==2 && [string match *src_metadata* $p]} {lappend found $p}
   }
   if {[llength $found]!=1} {error "Expected one source metadata probe"}
   set width [hop_probe_width [lindex $found 0]]
   puts $f "METADATA_WIDTH=$width"
   if {$width!=64} {error "Live metadata probe is not 64 bits"}
  }
 }
 puts $f "STATUS=HARDWARE_ILA_READY"
} message]} {puts $f "STATUS=FAILED\nERROR=$message"}
close $f
catch {close_hw_target}
catch {disconnect_hw_server}
catch {close_hw_manager}
exit 0
