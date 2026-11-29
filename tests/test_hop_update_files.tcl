# Exercise the exact production update_files lines in a tiny isolated project.
# No synthesis, BD generation, FPGA programming or access to PVHop.
if {$argc!=1} {error "Pass a fresh test output directory"}
set test_out [file normalize [lindex $argv 0]]
if {[file exists $test_out]} {error "Fresh test directory required"}
file mkdir $test_out
set root [file normalize [file join [file dirname [info script]] ..]]
set hv_root [file join $test_out fixture]
file mkdir [file join $hv_root rtl]
set old_dir [file join $test_out original]
file mkdir $old_dir
foreach name {aes_ccm_stream_wrapper_v3 hop_test_observer} {
    set f [open [file join $old_dir $name.v] w]
    puts $f "module ${name}(output wire q); assign q=1'b0; endmodule"
    close $f
    set f [open [file join $hv_root rtl $name.v] w]
    puts $f "module ${name}(output wire q); assign q=1'b1; endmodule"
    close $f
}
create_project api_test [file join $test_out project] -part xc7z020clg484-1
import_files -fileset sources_1 [glob -directory $old_dir *.v]
set hv_source [file join $hv_root rtl aes_ccm_stream_wrapper_v3.v]
set hv_target [get_files -all -quiet *aes_ccm_stream_wrapper_v3.v]
set hv_obs_target [get_files -all -quiet *hop_test_observer.v]
set f [open [file join $root scripts integrate_hop_v3_observation.tcl] r]
set script_text [read $f];close $f
set commands {}
foreach line [split $script_text \n] {
    if {[string match "update_files *" $line]} {lappend commands $line}
}
if {[llength $commands]!=2} {error "Expected two production update commands"}
if {[catch {
    foreach command $commands {eval $command}
    foreach name {aes_ccm_stream_wrapper_v3 hop_test_observer} {
        set target [get_files -all -quiet *$name.v]
        set f [open $target r];set actual [read $f];close $f
        set f [open [file join $hv_root rtl $name.v] r];set expected [read $f];close $f
        if {$actual ne $expected} {error "Update did not change imported $name"}
    }
    # The same updates must also work when re-sourced after the first update.
    foreach command $commands {eval $command}
} message]} {
    set f [open [file join $test_out result.txt] w];puts $f "FAIL: $message";close $f
    puts "UPDATE_API_TEST_FAIL=$message"
    close_project
    exit 1
}
set f [open [file join $test_out result.txt] w]
puts $f "PASS: both imported files updated using exact production commands, repeat succeeded"
close $f
puts "UPDATE_API_TEST_PASS"
close_project
exit 0
