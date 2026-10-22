# Preparation only. Existing V2 project/SD checkpoint stays untouched.
set root [file normalize [file join [file dirname [info script]] ..]]
set base [file join $root build security zc702_trng zc702_trng.xpr]
set out [file join $root build security rekey_v3]
set_param general.maxThreads 2
if {[file exists [file join $out rekey_v3.xpr]]} {
 open_project [file join $out rekey_v3.xpr]
} else {
 open_project -read_only $base
 save_project_as -exclude_run_results rekey_v3 $out
}
foreach name {rekey_v3_axi.v aes_ccm_stream_wrapper_v3.v loopback_rx_wrapper_v3.v} {
 set path [file join $root rtl $name]
 if {![llength [get_files -quiet $path]]} {add_files -norecurse $path}
}
update_compile_order -fileset sources_1
set bd [get_files */design_1.bd]
if {[llength $bd]!=1 || [string first "$out/" [file normalize $bd]]!=0} {
 error "V3 BD must be a local clone, not the baseline BD"
}
open_bd_design $bd
current_bd_instance /
set ps [get_bd_cells processing_system7_0]
foreach n {0 1} expected {20 200} {
 if {[get_property CONFIG.PCW_FPGA${n}_PERIPHERAL_FREQMHZ $ps]!=$expected} {error "Clock profile changed"}
}
set preserved 0
proc rv3_remove_disconnected_old {name} {
 foreach cell [get_bd_cells -quiet ${name}_old*] {
  foreach kind {pin intf_pin} {
   if {$kind eq "pin"} {set objects [get_bd_pins -of_objects $cell]} else {set objects [get_bd_intf_pins -of_objects $cell]}
   foreach p $objects {
    if {$kind eq "pin"} {set net [get_bd_nets -quiet -of_objects $p]} else {set net [get_bd_intf_nets -quiet -of_objects $p]}
    if {[llength $net]} {error "Refusing to remove a connected old cell: $cell/$p"}
   }
  }
  delete_bd_objs $cell
 }
}
foreach name {aes_ccm_stream_wrapp_0 loopback_rx_wrapper_0} ref {aes_ccm_stream_wrapper_v3 loopback_rx_wrapper_v3} offset {0x40020000 0x40030000} {
 rv3_remove_disconnected_old $name
 set old [get_bd_cells $name]
 set links {}
 foreach kind {pin intf_pin} {
  if {$kind eq "pin"} {set objects [get_bd_pins -of_objects $old]} else {set objects [get_bd_intf_pins -of_objects $old]}
  foreach p $objects {
   if {$kind eq "pin"} {set net [get_bd_nets -quiet -of_objects $p]} else {set net [get_bd_intf_nets -quiet -of_objects $p]}
   if {[llength $net]} {lappend links [list $kind [file tail $p] $net]}
  }
 }
 if {[get_property VLNV $old] ne "xilinx.com:module_ref:$ref:1.0"} {
  set replacement [create_bd_cell -type module -reference $ref ${name}_v3_new]
  replace_bd_cell -preserve_name $old $replacement
  rv3_remove_disconnected_old $name
 }
 foreach link $links {
  lassign $link kind leaf expected
  if {$kind eq "pin"} {set actual [get_bd_nets -quiet -of_objects [get_bd_pins $name/$leaf]]} \
  else {set actual [get_bd_intf_nets -quiet -of_objects [get_bd_intf_pins $name/$leaf]]}
  if {$actual ne $expected} {error "Connection lost: $name/$leaf ($expected -> $actual)"}
  incr preserved
 }
 foreach leaf {s_axi_lite_araddr s_axi_lite_arvalid s_axi_lite_arready s_axi_lite_rdata s_axi_lite_rresp s_axi_lite_rvalid s_axi_lite_rready s_axi_lite_wstrb} {
  if {[llength [get_bd_pins -quiet $name/$leaf]]!=1} {error "Missing full AXI pin: $name/$leaf"}
 }
 set segment [get_bd_addr_segs -of_objects [get_bd_intf_pins $name/s_axi_lite]]
 assign_bd_address -offset $offset -range 64K -target_address_space [get_bd_addr_spaces processing_system7_0/Data] $segment
 puts "RV3_PREP MODULE=$ref"
}
foreach clk [get_bd_pins -hierarchical -filter {TYPE == clk && DIR == I}] {
 if {![llength [get_bd_nets -quiet -of_objects $clk]]} {puts "RV3_PREP UNCONNECTED_CLOCK=$clk"}
}
save_bd_design
validate_bd_design
set segments [get_bd_addr_segs -of_objects [get_bd_addr_spaces processing_system7_0/Data]]
set offsets {}
foreach seg $segments {lappend offsets [format %08x [get_property OFFSET $seg]]}
foreach offset {40000000 40010000 40020000 40030000 40040000 40050000 41e00000 43c00000} {
 if {$offset ni $offsets} {error "Address missing: $offset"}
}
save_bd_design
set wrappers [make_wrapper -files $bd -top]
foreach wrapper $wrappers {if {![llength [get_files -quiet $wrapper]]} {add_files -norecurse $wrapper}}
set_property top design_1_wrapper [current_fileset]
update_compile_order -fileset sources_1
puts "RV3_PREP CONNECTIONS=$preserved"
puts "RV3_PREP SEGMENTS=[llength $segments]"
puts "RV3_PREP FULL_AXI=2"
puts "RV3_PREP CLOCKS=20,200"
puts "RV3_PREP PROJECT=[file join $out rekey_v3.xpr]"
puts "RV3_PREP BD_VALIDATED"
close_project
