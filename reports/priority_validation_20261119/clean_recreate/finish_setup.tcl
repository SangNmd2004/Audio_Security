# Shared continuation; expects validated pv_recipe/pv_dest/inputs/helper.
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
