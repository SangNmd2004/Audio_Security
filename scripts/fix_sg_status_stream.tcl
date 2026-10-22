# Apply inside the existing SG GUI project; no synthesis/implementation launch.
set root [file normalize [file join [file dirname [info script]] ..]]
set expected [file normalize [file join $root build security streaming_sg]]
if {![string equal -nocase [file normalize [get_property DIRECTORY [current_project]]] $expected]} {
 error "Open build/security/streaming_sg/streaming_sg.xpr first"
}
set bd [get_files -quiet */design_1.bd]
if {[llength $bd]!=1 || [string first [string tolower "$expected/"] [string tolower [file normalize $bd]]]!=0} {error "Expected local SG BD"}
open_bd_design $bd
current_bd_instance /
set dma [get_bd_cells axi_dma_0]
if {[get_property CONFIG.c_include_sg $dma]!=1} {error "SG required"}
foreach n {0 1} hz {20 200} {
 if {[get_property CONFIG.PCW_FPGA${n}_PERIPHERAL_FREQMHZ [get_bd_cells processing_system7_0]]!=$hz} {error "Clock profile changed"}
}
foreach name {M_AXIS_CNTRL S_AXIS_STS} {
 set p [get_bd_intf_pins -quiet axi_dma_0/$name]
 if {[llength $p] && [llength [get_bd_intf_nets -quiet -of_objects $p]]} {error "Refusing to remove connected $name"}
}
set_property CONFIG.c_sg_include_stscntrl_strm 0 $dma
validate_bd_design
save_bd_design
puts "SG_STATUS_STREAM_FIXED: regenerate products/bit/XSA/BSP; old bit remains incompatible"
