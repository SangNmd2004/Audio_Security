set root [file normalize [file join [file dirname [info script]] ..]]
set expected [file join $root build security streaming_sg]
set enabled 1;set saved 0;set fault 0
proc current_project args {return project}
proc get_property {p o} {
 global expected enabled fault
 switch $p {
  DIRECTORY {return [expr {$fault==1?"D:/other":$expected}]}
  CONFIG.c_include_sg {return 1}
  CONFIG.c_sg_include_stscntrl_strm {return $enabled}
  CONFIG.PCW_FPGA0_PERIPHERAL_FREQMHZ {return 20}
  CONFIG.PCW_FPGA1_PERIPHERAL_FREQMHZ {return 200}
 }
 error $p
}
proc get_files args {global expected;return $expected/streaming_sg.srcs/sources_1/bd/design_1/design_1.bd}
proc open_bd_design args {}
proc current_bd_instance args {}
proc get_bd_cells args {return [lindex $args end]}
proc get_bd_intf_pins args {return [lindex $args end]}
proc get_bd_intf_nets args {global fault;if {$fault==2} {return connected};return {}}
proc set_property {p v o} {global enabled;if {$p ne "CONFIG.c_sg_include_stscntrl_strm" || $v!=0} {error "Unexpected change"};set enabled $v}
proc validate_bd_design args {global fault;if {$fault==3} {error "validation failed"}}
proc save_bd_design args {global saved;incr saved}
set script [file join $root scripts fix_sg_status_stream.tcl]
source $script
if {$enabled || $saved!=1} {error "Unused status stream not disabled"}
foreach fault {1 2 3} {
 set before $saved
 if {![catch {source $script}]} {error "Unsafe case $fault accepted"}
 if {$saved!=$before} {error "Saved invalid design"}
}
puts "PASS: SG no-status hardware patch and project/connected-interface/validation guards"
