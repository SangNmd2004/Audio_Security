# Property contract tests. HDL intentionally lacks USED_IN_IMPLEMENTATION.
set here [file normalize [file dirname [info script]]]
set changes {}
proc list_property {f} {
 if {$f eq "hdl"} {return {FILE_TYPE USED_IN_SYNTHESIS USED_IN_SIMULATION}}
 if {$f eq "coeff"} {return {FILE_TYPE}}
 if {$f eq "xdc_no_enable"} {return {FILE_TYPE USED_IN_SYNTHESIS USED_IN_IMPLEMENTATION PROCESSING_ORDER}}
 return {FILE_TYPE USED_IN_SYNTHESIS USED_IN_IMPLEMENTATION USED_IN_SIMULATION IS_ENABLED PROCESSING_ORDER}
}
proc set_property {p v f} {
 global changes
 if {[lsearch -nocase -exact [list_property $f] $p]<0} {error "Unsupported property $p on $f"}
 dict set changes $f $p $v
}
source [file join $here setup_helpers.tcl]
pv_apply_input_properties hdl {VHDL 2008} {synthesis implementation simulation} 0 {} 0
if {[dict exists $changes hdl USED_IN_IMPLEMENTATION]} {error "HDL implementation flag incorrectly set"}
if {[dict get $changes hdl FILE_TYPE] ne {VHDL 2008}} {error "VHDL2008 not preserved"}
pv_apply_input_properties coeff {} {synthesis simulation} 0 {} 0
pv_apply_input_properties xdc {} {synthesis implementation} 1 LATE 1
if {[dict get $changes xdc IS_ENABLED]!=0 || [dict get $changes xdc USED_IN_IMPLEMENTATION]!=1} {error "Constraint flags not preserved"}
pv_apply_input_properties script Tcl {synthesis implementation simulation} 0 LATE 1
if {[dict get $changes script FILE_TYPE] ne {Tcl}} {error "Tcl constraints type lost"}
if {![catch {pv_apply_input_properties xdc_no_enable {} {synthesis implementation} 1 LATE 1}]} {error "Missing disable property silently accepted"}
puts "PV_PROPERTY_CONTRACT_PASS: HDL/coefficient optional flags, VHDL2008, Tcl constraints, disabled XDC"
