# Apply in D:/PVHop/pvhop.xpr. Updates this system; no clone, build or programming.
set hv_root {D:/XilinxProjects/project_3}
if {[llength [get_projects -quiet]]!=1} {error "Open D:/PVHop/pvhop.xpr first"}
set hv_dir [file normalize [get_property DIRECTORY [current_project]]]
if {![string equal -nocase $hv_dir [file normalize {D:/PVHop}]]} {
    error "Expected editable PVHop project, not a checkpoint or another project"
}
if {[get_property PART [current_project]] ne "xc7z020clg484-1"} {error "Unexpected FPGA part"}
set hv_bd [get_files -quiet */design_1.bd]
if {[llength $hv_bd]!=1} {error "Expected exactly one design_1 Block Design"}
open_bd_design $hv_bd
current_bd_instance /
foreach hv_cell {aes_ccm_stream_wrapp_0 hop_test_observer_0 hop_ila_src hop_ila_dst axi_dma_0} {
    if {[llength [get_bd_cells -quiet $hv_cell]]!=1} {error "Missing $hv_cell"}
}
if {[get_property CONFIG.c_include_sg [get_bd_cells axi_dma_0]]!=1 ||
    [get_property CONFIG.c_sg_include_stscntrl_strm [get_bd_cells axi_dma_0]]!=0} {
    error "Expected SG without status/control stream"
}
set hv_file [get_files -all -quiet *aes_ccm_stream_wrapper_v3.v]
if {[llength $hv_file]!=1} {error "Expected one imported V3 TX source"}
set hv_target [file normalize $hv_file]
if {[string first "[string tolower $hv_dir]/" [string tolower $hv_target]]!=0} {error "TX source must be local to PVHop"}
set hv_source [file join $hv_root rtl aes_ccm_stream_wrapper_v3.v]
set hv_in [open $hv_source r];set hv_text [read $hv_in];close $hv_in
foreach hv_port {hop_epoch_observed hop_slot_observed} {
    if {[string first $hv_port $hv_text]<0} {error "Missing tested source port $hv_port"}
}
# Record every connected functional endpoint before updating the module reference.
set hv_frozen {}
set hv_intf_frozen {}
foreach hv_pin [get_bd_intf_pins -quiet aes_ccm_stream_wrapp_0/*] {
    set hv_net [get_bd_intf_nets -quiet -of_objects $hv_pin]
    if {[llength $hv_net]} {lappend hv_intf_frozen [list $hv_pin [get_bd_intf_pins -of_objects $hv_net]]}
}
foreach hv_pin [get_bd_pins aes_ccm_stream_wrapp_0/*] {
    if {[file tail $hv_pin] in {hop_epoch_observed hop_slot_observed}} {continue}
    set hv_net [get_bd_nets -quiet -of_objects $hv_pin]
    if {[llength $hv_net]} {
        lappend hv_frozen [list $hv_pin [get_bd_pins -of_objects $hv_net]]
    }
}
set hv_report [file join $hv_root reports hop_v3_integration_20261125]
file mkdir $hv_report
set hv_stamp "[clock seconds]_[pid]"
file copy $hv_target [file join $hv_report "tx_imported_before_${hv_stamp}.snapshot"]
set hv_obs [get_files -all -quiet *hop_test_observer.v]
if {[llength $hv_obs]!=1} {error "Expected one imported observer source"}
set hv_obs_target [file normalize $hv_obs]
if {[string first "[string tolower $hv_dir]/" [string tolower $hv_obs_target]]!=0} {error "Observer must be local to PVHop"}
file copy $hv_obs_target [file join $hv_report "observer_imported_before_${hv_stamp}.snapshot"]
file copy $hv_bd [file join $hv_report "design_before_${hv_stamp}.bd.snapshot"]
file copy [file join $hv_dir pvhop.xpr] [file join $hv_report "project_before_${hv_stamp}.xpr.snapshot"]
# Exact -to_files targets already limit the update; omit the optional -filesets.
update_files -from_files $hv_source -to_files $hv_target -force
update_files -from_files [file join $hv_root rtl hop_test_observer.v] -to_files $hv_obs_target -force
update_compile_order -fileset sources_1
foreach hv_name {aes_ccm_stream_wrapp_0 hop_test_observer_0} {
    set hv_ip [get_ips -all -quiet *${hv_name}*]
    if {[llength $hv_ip]!=1} {error "Expected one module-reference IP for $hv_name"}
    update_module_reference $hv_ip
}
foreach hv_port {hop_epoch_observed hop_slot_observed} {
    if {[llength [get_bd_pins -quiet aes_ccm_stream_wrapp_0/$hv_port]]!=1} {
        error "Module update failed to expose $hv_port; do not build"
    }
}
set_property CONFIG.C_NUM_OF_PROBES 3 [get_bd_cells hop_ila_src]
set_property CONFIG.C_PROBE2_WIDTH 64 [get_bd_cells hop_ila_src]
proc hv_connect {source sink} {
    set a [get_bd_pins $source];set b [get_bd_pins $sink]
    set an [get_bd_nets -quiet -of_objects $a];set bn [get_bd_nets -quiet -of_objects $b]
    if {[llength $an] && $an eq $bn} {return}
    if {[llength $bn]} {error "Refuse to replace existing connection on $sink"}
    if {[llength $an]} {connect_bd_net -net $an $b} else {connect_bd_net $a $b}
}
# Latch metadata with source_record/event, including a last event around CLEAR.
hv_connect aes_ccm_stream_wrapp_0/hop_slot_observed hop_test_observer_0/src_slot
hv_connect aes_ccm_stream_wrapp_0/hop_epoch_observed hop_test_observer_0/src_epoch
hv_connect hop_test_observer_0/src_metadata hop_ila_src/probe2
foreach hv_entry $hv_frozen {
    lassign $hv_entry hv_pin hv_old
    set hv_net [get_bd_nets -quiet -of_objects [get_bd_pins $hv_pin]]
    set hv_now [get_bd_pins -of_objects $hv_net]
    foreach hv_endpoint $hv_old {
        if {$hv_endpoint ni $hv_now} {error "Lost functional endpoint $hv_endpoint"}
    }
}
foreach hv_entry $hv_intf_frozen {
    lassign $hv_entry hv_pin hv_old
    set hv_net [get_bd_intf_nets -of_objects [get_bd_intf_pins $hv_pin]]
    set hv_now [get_bd_intf_pins -of_objects $hv_net]
    foreach hv_endpoint $hv_old {
        if {$hv_endpoint ni $hv_now} {error "Lost AXI interface endpoint $hv_endpoint"}
    }
}
set_param general.maxThreads 1
validate_bd_design
save_bd_design
generate_target all $hv_bd
update_compile_order -fileset sources_1
puts "HOP_V3_INTEGRATED_READY_NO_BUILD"
puts "PROJECT=[get_property DIRECTORY [current_project]]"
puts "ABI: hop_ila_src probe0=record128, probe1=event, probe2={epoch32,slot32}"
puts "Existing hop_ila_dst and DDS probes retained; recheck timing after rebuild."
