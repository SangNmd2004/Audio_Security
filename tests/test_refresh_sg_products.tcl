# Output-product repair must not launch builds or touch a different project.
set root [file normalize [file join [file dirname [info script]] ..]]
set expected [file join $root build security streaming_sg]
set scratch [file join $root build security sg_products_tests]
file mkdir $scratch
set fake_xdc [file join $scratch processing_system7_mock.xdc]
set fault 0;set generated 0;set resets 0;set target_resets 0;set launched 0
proc current_project args {return project}
proc get_property {prop obj} {
 global fault expected
 if {$prop eq "DIRECTORY"} {return [expr {$fault==1?"D:/wrong_project":$expected}]}
 if {$prop eq "STATUS"} {return [expr {$fault==2?"Running synth_design":"synth_design ERROR"}]}
 error "Unexpected property $prop"
}
proc get_runs args {return synth_1}
proc get_files args {
 global expected fake_xdc
 if {[lindex $args end] eq "*/design_1.bd"} {return [file join $expected streaming_sg.srcs sources_1 bd design_1 design_1.bd]}
 return $fake_xdc
}
proc reset_target args {global target_resets;incr target_resets}
proc generate_target args {
 global generated fault fake_xdc
 incr generated
 if {$fault==3} {return}
 set f [open $fake_xdc w];puts $f "# mock";close $f
}
proc export_ip_user_files args {}
proc update_compile_order args {}
proc reset_run args {global resets;incr resets}
proc launch_runs args {global launched;incr launched;error "Repair must not launch synthesis"}
proc check {ok message} {if {![uplevel 1 [list expr $ok]]} {error $message}}
file delete -force $fake_xdc
set target [file join $root scripts refresh_streaming_sg_products.tcl]
source $target
check {$generated==1 && $resets==1 && $target_resets==1 && $launched==0} "Missing products not regenerated/reset"
source $target
check {$target_resets==1 && $resets==2} "Existing products unnecessarily reset"
foreach fault {1 2 3} {
 if {$fault==3} {file delete -force $fake_xdc}
 set before $resets
 check {[catch {source $target}]} "Unsafe repair accepted"
 check {$resets==$before && $launched==0} "Reset/launched despite failed preflight"
}
puts "PASS: SG products repair, missing/existing XDC, wrong project, active run and failed generation guards"
