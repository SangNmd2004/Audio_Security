# Run in the open SG project's Tcl Console. No synthesis/implementation launch.
set root [file normalize [file join [file dirname [info script]] ..]]
set expected [file normalize [file join $root build security streaming_sg]]
if {[catch {current_project} project] || $project eq ""} {error "Open streaming_sg.xpr first"}
set actual [file normalize [get_property DIRECTORY $project]]
if {![string equal -nocase $actual $expected]} {error "Refusing non-SG project: $actual"}
foreach run [get_runs] {
 if {[regexp -nocase {running|queued|launching} [get_property STATUS $run]]} {
  error "Wait for active run $run before refreshing products"
 }
}
set bd [get_files -quiet */design_1.bd]
if {[llength $bd]!=1 || [string first [string tolower "$expected/"] [string tolower [file normalize $bd]]]!=0} {
 error "Expected one local SG block design"
}
proc sg_missing_synthesis_xdc {} {
 set missing {}
 foreach f [get_files -all -quiet -filter {FILE_TYPE == XDC && USED_IN_SYNTHESIS == 1}] {
  if {![file exists $f]} {lappend missing $f}
 }
 return $missing
}
set missing [sg_missing_synthesis_xdc]
foreach f $missing {puts "SG_MISSING_XDC=$f"}
if {[llength $missing]} {reset_target all $bd}
generate_target all $bd
export_ip_user_files -of_objects $bd -no_script -sync -force
update_compile_order -fileset sources_1
set missing [sg_missing_synthesis_xdc]
if {[llength $missing]} {error "Generated synthesis constraints still missing: $missing"}
set ps_xdc {}
foreach f [get_files -all -quiet -filter {FILE_TYPE == XDC && USED_IN_SYNTHESIS == 1}] {
 if {[string match *processing_system7* $f]} {lappend ps_xdc $f}
}
if {![llength $ps_xdc]} {error "No PS7 synthesis XDC registered; do not launch synthesis"}
foreach f $ps_xdc {puts "SG_PS_XDC_READY=$f"}
reset_run synth_1
puts "SG_PRODUCTS_READY: synthesis reset; launch synth_1 manually (jobs 2)"
