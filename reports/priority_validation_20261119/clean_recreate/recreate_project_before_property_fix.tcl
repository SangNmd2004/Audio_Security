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
proc pv_import_inputs {fileset rows} {
 set paths {};foreach row $rows {lappend paths [lindex $row 0]}
 import_files -fileset $fileset -flat -norecurse $paths
 foreach row $rows {
  lassign $row path type used disabled order
  set matches {}
  foreach f [get_files -quiet -of_objects [get_filesets $fileset]] {
   if {[file tail $f] eq [file tail $path]} {lappend matches $f}
  }
  if {[llength $matches]!=1} {error "Imported input is missing or ambiguous: $path"}
  set f [lindex $matches 0]
  if {$type ne {}} {set_property FILE_TYPE $type $f}
  foreach stage {synthesis implementation simulation} {set_property USED_IN_[string toupper $stage] [expr {$stage in $used}] $f}
  set_property IS_ENABLED [expr {!$disabled}] $f
  if {$order ne {}} {set_property PROCESSING_ORDER $order $f}
 }
}
pv_import_inputs sources_1 $pv_sources
pv_import_inputs constrs_1 $pv_constraints
update_compile_order -fileset sources_1
source $pv_bd_script
foreach cell {processing_system7_0 axi_dma_0 aes_ccm_stream_wrapp_0 loopback_rx_wrapper_0 hop_test_observer_0 hop_ila_src hop_ila_dst} {
 if {[llength [get_bd_cells -quiet $cell]]!=1} {error "Recreated BD missing $cell"}
}
foreach n {0 1} expected {20 200} {
 if {[get_property CONFIG.PCW_FPGA${n}_PERIPHERAL_FREQMHZ [get_bd_cells processing_system7_0]]!=$expected} {error "Clock profile changed"}
}
if {[get_property CONFIG.c_include_sg [get_bd_cells axi_dma_0]]!=1 || [get_property CONFIG.c_sg_include_stscntrl_strm [get_bd_cells axi_dma_0]]!=0} {error "SG configuration changed"}
validate_bd_design
save_bd_design
set pv_bd [get_files -quiet */design_1.bd]
if {[llength $pv_bd]!=1} {error "Expected one local BD"}
generate_target all $pv_bd
export_ip_user_files -of_objects $pv_bd -no_script -sync -force
set pv_wrappers [make_wrapper -files $pv_bd -top]
if {![llength $pv_wrappers]} {error "Local HDL wrapper was not generated"}
foreach f $pv_wrappers {
 if {[string first [string tolower "$pv_dest/"] [string tolower [file normalize $f]]]!=0} {error "Wrapper points outside clean project: $f"}
}
add_files -norecurse $pv_wrappers
set_property top design_1_wrapper [get_filesets sources_1]
update_compile_order -fileset sources_1
set pv_ps7_count 0
foreach f [get_files -all -quiet -filter {FILE_TYPE == XDC}] {
 if {[string match *processing_system7* $f]} {
  incr pv_ps7_count
  if {![file isfile $f]} {error "Generated PS7 constraint missing: $f"}
  if {[string first [string tolower "$pv_dest/"] [string tolower [file normalize $f]]]!=0} {error "PS7 XDC outside clean project: $f"}
  puts "PV_CLEAN_PS7_XDC=$f"
 }
}
if {!$pv_ps7_count} {error "PS7 XDC not registered in clean project"}
puts "PV_CLEAN_PROJECT_READY: D:/PVHop/pvhop.xpr; no synthesis launched"
