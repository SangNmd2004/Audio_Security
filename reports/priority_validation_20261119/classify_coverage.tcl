set out {D:/XilinxProjects/project_3/reports/priority_validation_20261119}
set fh [open "$out/coverage_classification.txt" w]
proc emit {s} {global fh; puts $fh $s; flush $fh; puts $s}
if {[catch {
open_project -read_only {D:/XilinxProjects/project_3/build/security/streaming_sg/streaming_sg.xpr}
open_run impl_1
set text [check_timing -verbose -return_string]
set section {};array set found {}
foreach line [split $text \n] {
 if {[regexp {checking ([a-z_]+) \([0-9]+\)} $line unused category]} {set section $category;continue}
 if {$section ne {} && [string first / $line]>=0} {lappend found($section) [string trim $line]}
}
foreach category [array names found] {
 set lines [lsort -unique $found($category)];set trng 0;set other {}
 foreach line $lines {if {[regexp -nocase {trng|neotrng} $line]} {incr trng} else {lappend other $line}}
 emit "PV_CLASS $category UNIQUE_PATH_LINES=[llength $lines] TRNG_LINES=$trng OTHER_LINES=[llength $other]"
 foreach line [lrange $lines 0 4] {emit "PV_EXAMPLE $category $line"}
 foreach line [lrange $other 0 4] {emit "PV_OTHER_EXAMPLE $category $line"}
}
foreach pattern {*system_ila_0*net_slot_0_axis_tdata* *system_ila_0*net_slot_2_axis_tdata* *system_ila_0*net_slot_3_axis_tdata* *system_ila_1*probe1_1*} {
 set nets [get_nets -hier -quiet $pattern]
 emit "PV_ALIAS_PATTERN $pattern COUNT=[llength $nets]"
 foreach net [lrange $nets 0 0] {
  set segments [get_nets -segments -quiet $net]
  emit "PV_ALIAS_NETS $segments"
  emit "PV_ALIAS_DRIVERS [get_pins -quiet -leaf -of_objects $segments -filter {DIRECTION==OUT}]"
 }
}
close_project
} message]} {emit "PV_COVERAGE_ERROR $message";close $fh;exit 1}
close $fh
exit 0
