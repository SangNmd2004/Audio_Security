# Mock guards only; no real Vivado/project changes.
set here [file normalize [file dirname [info script]]]
set expected [file normalize {D:/XilinxProjects/project_3/build/security/sg_hop_observed_20261119}]
set fake [file join $here processing_system7_mock.xdc]
set fault 0;set regenerated 0;set resets 0;set target_resets 0;set launched 0
proc current_project args {return observed}
proc get_property {p o} {
 global fault expected
 if {$p eq "DIRECTORY"} {return [expr {$fault==1?"D:/wrong_project":$expected}]}
 if {$p eq "STATUS"} {return [expr {$fault==2?"Running synth_design":"synth_design ERROR"}]}
 error "Unexpected property $p"
}
proc get_runs args {return synth_1}
proc get_files args {
 global expected fake fault
 if {[lindex $args end] eq "*/design_1.bd"} {return [file join $expected sg_hop_observed.srcs sources_1 bd design_1 design_1.bd]}
 if {$fault==4} {return {}}
 return $fake
}
proc reset_target args {global target_resets;incr target_resets}
proc generate_target args {
 global fault fake regenerated
 incr regenerated
 if {$fault==3} {return}
 set f [open $fake w];puts $f {# mock generated constraint};close $f
}
proc export_ip_user_files args {}
proc update_compile_order args {}
proc reset_run args {global resets;incr resets}
proc launch_runs args {global launched;incr launched;error "Repair must not launch a build"}
proc check {x message} {if {![uplevel 1 [list expr $x]]} {error $message}}
if {[file exists $fake]} {file delete $fake}
set target [file join $here refresh_observed_products.tcl]
source $target
check {$regenerated==1 && $resets==1 && $target_resets==1 && $launched==0} "Product regeneration not guarded"
foreach fault {1 2 3 4} {
 if {$fault==3 && [file exists $fake]} {file delete $fake}
 set before $resets
 check {[catch {source $target}]} "Unsafe repair accepted"
 check {$resets==$before && $launched==0} "Reset/build despite a failed guard"
}
puts "PV_REPAIR_GUARDS_PASS: regeneration, wrong project, active run, missing XDC, missing PS7 registry"
