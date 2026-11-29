set here [file normalize [file dirname [info script]]]
set dest [file join $here property_probe_retry]
set fh [open [file join $here property_probe_retry_result.txt] w]
if {[file exists $dest]} {error "Property probe already exists"}
if {[catch {
create_project pvprop $dest -part xc7z020clg484-1
source [file join $here inputs.tcl]
source [file join $here setup_helpers.tcl]
pv_import_inputs sources_1 $pv_sources
pv_import_inputs constrs_1 $pv_constraints
set nsrc [llength [get_files -quiet -of_objects [get_filesets sources_1]]]
set ncon [llength [get_files -quiet -of_objects [get_filesets constrs_1]]]
if {$nsrc!=19 || $ncon!=3} {error "Unexpected import counts $nsrc/$ncon"}
foreach name {neoTRNG.vhd security_trng_raw.vhd} {
 set f [get_files -quiet -all */$name]
 if {[get_property FILE_TYPE $f] ne {VHDL 2008}} {error "VHDL2008 lost: $name"}
}
set legacy [get_files -quiet -all */security_trng.xdc]
if {[get_property IS_ENABLED $legacy]} {error "Legacy XDC incorrectly enabled"}
set script [get_files -quiet -all */security_trng_constraints.tcl]
if {![string equal -nocase [get_property FILE_TYPE $script] {Tcl}]} {error "Tcl constraint type lost"}
puts $fh "PV_REAL_VIVADO_PROPERTY_PASS sources=$nsrc constraints=$ncon VHDL2008/Tcl/disabledXDC preserved; no build"
flush $fh
close_project
} msg]} {puts $fh "PV_REAL_VIVADO_PROPERTY_FAIL=$msg";close $fh;catch {close_project};exit 1}
close $fh
exit 0

