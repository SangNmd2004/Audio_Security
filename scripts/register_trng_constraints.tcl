# Source in an OPEN ZC702 TRNG project. Configuration only; no run is launched.
set trng_workspace [file normalize [file join [file dirname [info script]] ..]]
set old_trng_xdc [get_files -quiet *security_trng.xdc]
if {[llength $old_trng_xdc]} { set_property IS_ENABLED false $old_trng_xdc }
set trng_constraint_script [file join $trng_workspace rtl security_trng_constraints.tcl]
if {![llength [get_files -quiet $trng_constraint_script]]} {
    add_files -fileset constrs_1 -norecurse $trng_constraint_script
}
set trng_constraint_file [get_files $trng_constraint_script]
set_property FILE_TYPE Tcl $trng_constraint_file
set_property PROCESSING_ORDER LATE $trng_constraint_file
set_property USED_IN_SYNTHESIS true $trng_constraint_file
set_property USED_IN_IMPLEMENTATION true $trng_constraint_file
puts "TRNG_CONSTRAINTS_REGISTERED: Tcl constraints enabled; legacy XDC disabled."
