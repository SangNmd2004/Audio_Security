# Host mock checks preservation, idempotence and rejection before saving a bad clone.
set root [file normalize [file join [file dirname [info script]] ..]]
set target [file join $root scripts prepare_streaming_sg.tcl]
set out [file join $root build security streaming_sg]
set sg_enabled 0;set status_stream 1;set si 2;set saves 0;set fault 0;set calls {}
set recreated 0
array set links {
 /axi_dma_0/M_AXI_MM2S mm2s /axi_dma_0/M_AXI_S2MM s2mm
 /axi_dma_0/mm2s_introut irq0 /axi_dma_0/s2mm_introut irq1
 /axi_dma_0/m_axi_mm2s_aclk clk /axi_dma_0/m_axi_s2mm_aclk clk
 /axi_dma_0/axi_resetn rst
}
proc set_param args {}
proc open_project args {}
proc save_project_as args {error "Mock expects existing clone"}
proc get_files args {global out;return [file join $out streaming_sg.srcs sources_1 bd design_1 design_1.bd]}
proc open_bd_design args {}
proc current_bd_instance args {}
proc get_bd_cells args {return /[lindex $args end]}
proc get_bd_pins args {return /[string trimleft [lindex $args end] /]}
proc get_bd_intf_pins args {
 if {[lindex $args 0] eq "-of_objects"} {
  set cell [lindex $args end];return [list $cell/S00_AXI $cell/M00_AXI]
 }
 return /[string trimleft [lindex $args end] /]
}
proc get_bd_addr_spaces args {return /axi_dma_0/Data_SG}
proc get_property {prop obj} {
 global sg_enabled status_stream si fault
 switch $prop {
  VLNV {return xilinx.com:ip:axi_interconnect:2.1}
  CONFIG.c_include_sg {return $sg_enabled}
  CONFIG.c_sg_include_stscntrl_strm {return $status_stream}
  CONFIG.c_sg_length_width {return 26}
  CONFIG.NUM_SI {return $si}
  CONFIG.PCW_FPGA0_PERIPHERAL_FREQMHZ {return [expr {$fault==1?50:20}]}
  CONFIG.PCW_FPGA1_PERIPHERAL_FREQMHZ {return 200}
 }
 error "Unexpected property $prop"
}
proc list_property args {return {CONFIG.NUM_SI}}
proc create_bd_cell args {return /[lindex $args end]}
proc replace_bd_cell args {global recreated;incr recreated}
proc delete_bd_objs args {}
proc set_property {prop value obj} {
 global sg_enabled status_stream si associations
 switch $prop {
  CONFIG.c_include_sg {set sg_enabled $value}
  CONFIG.c_sg_include_stscntrl_strm {set status_stream $value}
  CONFIG.NUM_SI {set si $value}
  -dict {if {[lindex $value 0] ne "CONFIG.NUM_SI"} {error "Missing IP configuration"}}
  default {error "Unexpected property override $prop"}
 }
}
proc get_bd_nets args {
 global links fault
 set p [lindex $args end]
 if {$fault==2 && $p eq "/axi_dma_0/mm2s_introut"} {return broken}
 if {[info exists links($p)]} {return $links($p)}
 return {}
}
proc get_bd_intf_nets args {get_bd_nets {*}$args}
proc connect_bd_net {option net pin} {
 global links calls
 if {$option ne "-net"} {error "Existing BD net requires -net"}
 set links($pin) $net;lappend calls $pin
}
proc connect_bd_intf_net {a b} {
 global links calls
 set links($a) sg;set links($b) sg;lappend calls $a
}
proc assign_bd_address args {global calls;lappend calls address}
proc validate_bd_design args {
 global fault recreated
 if {$recreated<2} {error "Stale appcore metadata not recreated"}
 if {$fault==3} {error "Injected validation failure"}
}
proc save_bd_design args {global saves;incr saves}
proc close_project args {}
proc check {ok message} {if {![uplevel 1 [list expr $ok]]} {error $message}}
source $target
check {$sg_enabled==1 && $status_stream==0 && $si==3 && $saves==1} "SG topology/status stream not prepared"
check {$links(/axi_dma_0/M_AXI_SG) eq "sg"} "Descriptor master absent"
check {$links(/axi_dma_0/m_axi_sg_aclk) eq "clk"} "Descriptor clock absent"
check {$links(/axi_mem_intercon/S02_ARESETN) eq "rst"} "Reset absent"
set call_count [llength $calls];source $target
check {[llength $calls]==$call_count+1} "Second preparation reconnected existing nets"
foreach fault {1 3} {
 set before $saves
 check {[catch {source $target}]} "Invalid design accepted"
 check {$saves==$before} "Saved failing design"
}
puts "PASS: SG prepare clone guard, clock profile, connections, idempotence and validation refusal"
