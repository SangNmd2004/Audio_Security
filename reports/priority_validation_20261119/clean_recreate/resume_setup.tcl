# Continue the user's partially imported clean project; never recreate/delete it.
set pv_recipe [file normalize [file dirname [info script]]]
set pv_dest {D:/PVHop}
if {![llength [get_projects -quiet]]} {error "Open D:/PVHop/pvhop.xpr before resuming"}
if {![string equal -nocase [file normalize [get_property DIRECTORY [current_project]]] [file normalize $pv_dest]]} {error "Refusing project other than D:/PVHop"}
if {[get_property PART [current_project]] ne {xc7z020clg484-1}} {error "Unexpected FPGA part"}
foreach r [get_runs] {
 if {[regexp -nocase {running|queued|launching} [get_property STATUS $r]]} {error "Wait for active run $r"}
}
if {[llength [get_files -quiet */design_1.bd]]} {error "A BD already exists; report its status before repeating setup"}
source [file join $pv_recipe inputs.tcl]
source [file join $pv_recipe setup_helpers.tcl]
set pv_bd_script [file join $pv_recipe design_1_clean.tcl]
set_param general.maxThreads 1
set_property ip_repo_paths $pv_repos [current_project]
update_ip_catalog
source [file join $pv_recipe finish_setup.tcl]
