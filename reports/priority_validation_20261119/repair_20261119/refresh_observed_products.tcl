# Guard the observed clone and require valid generated PS7 constraints before reset.
set pv_expected [file normalize {D:/XilinxProjects/project_3/build/security/sg_hop_observed_20261119}]
if {[catch {current_project} pv_project] || $pv_project eq {}} {error "Open observed clone first"}
set pv_actual [file normalize [get_property DIRECTORY $pv_project]]
if {![string equal -nocase $pv_expected $pv_actual]} {error "Refusing project outside observed clone: $pv_actual"}
foreach pv_run [get_runs] {
 if {[regexp -nocase {running|queued|launching} [get_property STATUS $pv_run]]} {error "Active run $pv_run; refuse product repair"}
}
set pv_bd [get_files -quiet */design_1.bd]
if {[llength $pv_bd]!=1 || [string first [string tolower "$pv_expected/"] [string tolower [file normalize $pv_bd]]]!=0} {error "Expected one isolated observed BD"}
reset_target all $pv_bd
generate_target all $pv_bd
export_ip_user_files -of_objects $pv_bd -no_script -sync -force
update_compile_order -fileset sources_1
set pv_missing {};set pv_ps7 {}
foreach pv_f [get_files -all -quiet -filter {FILE_TYPE == XDC && USED_IN_SYNTHESIS == 1}] {
 if {![file exists $pv_f]} {lappend pv_missing $pv_f}
 if {[string match *processing_system7* $pv_f]} {lappend pv_ps7 $pv_f}
}
if {[llength $pv_missing]} {error "Missing synthesis XDC after regeneration: $pv_missing"}
if {![llength $pv_ps7]} {error "PS7 synthesis constraints not registered"}
foreach pv_f $pv_ps7 {puts "PV_REPAIR_PS7_XDC_READY=$pv_f"}
reset_run synth_1
puts "PV_REPAIR_PRODUCTS_READY_NO_BUILD_LAUNCHED"
