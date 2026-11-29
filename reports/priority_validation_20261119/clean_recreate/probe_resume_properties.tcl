set here [file normalize [file dirname [info script]]]
set f [open [file join $here property_resume_result.txt] w]
if {[catch {
open_project [file join $here property_probe_retry pvprop.xpr]
source [file join $here inputs.tcl]
source [file join $here setup_helpers.tcl]
foreach pass {1 2} {
 pv_import_inputs sources_1 $pv_sources
 pv_import_inputs constrs_1 $pv_constraints
 if {[llength [get_files -of_objects [get_filesets sources_1]]]!=19 || [llength [get_files -of_objects [get_filesets constrs_1]]]!=3} {error "Duplicate/missing imports on resume"}
}
close_project
puts $f "PV_REAL_VIVADO_RESUME_PROPERTIES_PASS two passes,19/3 files,no duplicate imports,no build"
} message]} {puts $f "PV_REAL_VIVADO_RESUME_FAIL=$message";close $f;catch {close_project};exit 1}
close $f
exit 0
