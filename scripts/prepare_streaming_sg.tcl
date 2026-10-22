# Prepare a separate SG clone only; never launch synthesis/implementation.
set root [file normalize [file join [file dirname [info script]] ..]]
set out [file join $root build security streaming_sg]
set_param general.maxThreads 2
if {[file exists [file join $out streaming_sg.xpr]]} {
 open_project [file join $out streaming_sg.xpr]
} else {
 open_project -read_only [file join $root build security rekey_v3 rekey_v3.xpr]
 save_project_as -exclude_run_results streaming_sg $out
}
set bd [get_files */design_1.bd]
if {[llength $bd]!=1 || [string first "$out/" [file normalize $bd]]!=0} {error "SG BD must be local clone"}
open_bd_design $bd
current_bd_instance /
set dma [get_bd_cells axi_dma_0]
set mem [get_bd_cells axi_mem_intercon]
set ps [get_bd_cells processing_system7_0]
foreach n {0 1} expected {20 200} {
 if {[get_property CONFIG.PCW_FPGA${n}_PERIPHERAL_FREQMHZ $ps]!=$expected} {error "Clock profile changed"}
}
if {[get_property CONFIG.c_sg_length_width $dma]!=26} {error "DMA BTT width changed"}
set old {}
foreach leaf {M_AXI_MM2S M_AXI_S2MM} {
 set p [get_bd_intf_pins axi_dma_0/$leaf]
 set net [get_bd_intf_nets -of_objects $p]
 if {[llength $net]!=1} {error "Missing old DMA data interface $leaf"}
 lappend old [list intf $p $net]
}
foreach leaf {mm2s_introut s2mm_introut m_axi_mm2s_aclk m_axi_s2mm_aclk axi_resetn} {
 set p [get_bd_pins axi_dma_0/$leaf]
 set net [get_bd_nets -of_objects $p]
 if {[llength $net]!=1} {error "Missing old DMA clock/reset/interrupt $leaf"}
 lappend old [list pin $p $net]
}
set count [get_property CONFIG.NUM_SI $mem]
if {$count ni {2 3}} {error "Unexpected DDR interconnect topology"}
set_property CONFIG.c_include_sg 1 $dma
set_property CONFIG.c_sg_include_stscntrl_strm 0 $dma
set_property CONFIG.NUM_SI 3 $mem
set sg [get_bd_intf_pins axi_dma_0/M_AXI_SG]
set dest [get_bd_intf_pins axi_mem_intercon/S02_AXI]
set a [get_bd_intf_nets -quiet -of_objects $sg]
set b [get_bd_intf_nets -quiet -of_objects $dest]
if {![llength $a] && ![llength $b]} {connect_bd_intf_net $sg $dest} \
elseif {$a ne $b || [llength $a]!=1} {error "Unexpected SG interface connection"}
set clk [get_bd_nets -of_objects [get_bd_pins axi_dma_0/m_axi_mm2s_aclk]]
set rst [get_bd_nets -of_objects [get_bd_pins axi_dma_0/axi_resetn]]
foreach leaf {axi_dma_0/m_axi_sg_aclk axi_mem_intercon/S02_ACLK} {
 set p [get_bd_pins $leaf];set net [get_bd_nets -quiet -of_objects $p]
 if {![llength $net]} {connect_bd_net -net $clk $p} elseif {$net ne $clk} {error "SG clock mismatch"}
}
set p [get_bd_pins axi_mem_intercon/S02_ARESETN]
set net [get_bd_nets -quiet -of_objects $p]
if {![llength $net]} {connect_bd_net -net $rst $p} elseif {$net ne $rst} {error "SG reset mismatch"}
assign_bd_address -target_address_space [get_bd_addr_spaces axi_dma_0/Data_SG]
foreach entry $old {
 lassign $entry kind p expected
 if {$kind eq "pin"} {set net [get_bd_nets -of_objects $p]} else {set net [get_bd_intf_nets -of_objects $p]}
 if {$net ne $expected} {error "Existing data/clock/reset/IRQ connection changed: $p"}
}
# Recreate generated appcore metadata through the public parent IP API.
# Child pins are managed and cannot be edited; retain every CONFIG value/net.
foreach name {ps7_0_axi_periph axi_mem_intercon} {
 set cell [get_bd_cells $name];set config {};set connections {}
 foreach prop [list_property $cell] {
  if {[string match CONFIG.* $prop]} {lappend config $prop [get_property $prop $cell]}
 }
 foreach kind {pin intf} {
  if {$kind eq "pin"} {set pins [get_bd_pins -of_objects $cell]} else {set pins [get_bd_intf_pins -of_objects $cell]}
  foreach p $pins {
   if {$kind eq "pin"} {set net [get_bd_nets -quiet -of_objects $p]} else {set net [get_bd_intf_nets -quiet -of_objects $p]}
   if {[llength $net]} {lappend connections [list $kind [file tail $p] $net]}
  }
 }
 set replacement [create_bd_cell -type ip -vlnv [get_property VLNV $cell] ${name}_sg_fresh]
 set_property -dict $config $replacement
 replace_bd_cell -preserve_name $cell $replacement
 foreach stale [get_bd_cells -quiet ${name}_old*] {
  foreach p [get_bd_pins -of_objects $stale] {
   if {[llength [get_bd_nets -quiet -of_objects $p]]} {error "Old appcore still connected: $stale"}
  }
  foreach p [get_bd_intf_pins -of_objects $stale] {
   if {[llength [get_bd_intf_nets -quiet -of_objects $p]]} {error "Old appcore still connected: $stale"}
  }
  delete_bd_objs $stale
 }
 foreach entry $connections {
  lassign $entry kind leaf expected
  if {$kind eq "pin"} {set actual [get_bd_nets -quiet -of_objects [get_bd_pins $name/$leaf]]} \
  else {set actual [get_bd_intf_nets -quiet -of_objects [get_bd_intf_pins $name/$leaf]]}
  if {$actual ne $expected} {error "Recreated appcore lost connection: $name/$leaf"}
 }
}
validate_bd_design
save_bd_design
puts "STREAMING_SG_PREPARED PROJECT=[file join $out streaming_sg.xpr] CLOCKS=20,200 SG=1 DDR_SI=3 IRQ=preserved"
close_project
