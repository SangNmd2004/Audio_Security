# Recreate only: no synthesis, implementation, programming, or deletion.
set pv_recipe [file normalize [file dirname [info script]]]
set pv_dest {D:/PVHop}
if {[llength [get_projects -quiet]]} {error "Save and close the current project, then source this script again"}
if {[file exists $pv_dest]} {error "D:/PVHop already exists; preserve it and report the status before retrying"}
if {[string first 2020.2 [version -short]]<0} {error "Vivado 2020.2 required"}
source [file join $pv_recipe inputs.tcl]
set pv_bd_script [file join $pv_recipe design_1_clean.tcl]
foreach pv_row [concat $pv_sources $pv_constraints] {
 if {![file isfile [lindex $pv_row 0]]} {error "Missing input: [lindex $pv_row 0]"}
}
foreach pv_repo $pv_repos {if {![file isdirectory $pv_repo]} {error "Missing IP repository: $pv_repo"}}
if {![file isfile $pv_bd_script]} {error "Missing clean BD Tcl"}
if {[info exists ::pv_clean_preflight_only] && $::pv_clean_preflight_only} {puts "PV_CLEAN_INPUT_PREFLIGHT_PASS";return}
set_param general.maxThreads 1
create_project pvhop $pv_dest -part xc7z020clg484-1
set_property board_part xilinx.com:zc702:part0:1.4 [current_project]
set_property target_language Verilog [current_project]
set_property default_lib xil_defaultlib [current_project]
set_property source_mgmt_mode All [current_project]
set_property xpm_libraries {XPM_CDC XPM_FIFO XPM_MEMORY} [current_project]
set_property ip_repo_paths $pv_repos [current_project]
update_ip_catalog
source [file join $pv_recipe setup_helpers.tcl]
source [file join $pv_recipe finish_setup.tcl]
