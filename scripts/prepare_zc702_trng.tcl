# Source in Vivado from the workspace root. PREPARATION ONLY: no synth/impl.
# Clone original design and add TRNG. Retain DAC/PLL IP, ports and constraints:
# user has already programmed this configuration successfully on both boards.
set root [file normalize [pwd]]
source [file join $root scripts security_bd_connect.tcl]
set out [file join $root build security zc702_trng]
if {[file exists [file join $out zc702_trng.xpr]]} {
    open_project [file join $out zc702_trng.xpr]
    puts "Resuming existing ZC702 TRNG project; original project remains untouched."
} else {
    open_project [file join $root project_3.xpr]
    save_project_as zc702_trng $out
}
foreach src [list [file join $root third_party neoTRNG neoTRNG.vhd] \
    [file join $root rtl security_trng_raw.vhd] [file join $root rtl security_trng_axi.v]] {
    if {![llength [get_files -quiet $src]]} { add_files -norecurse $src }
}
set_property FILE_TYPE {VHDL 2008} [get_files *neoTRNG.vhd]
set_property FILE_TYPE {VHDL 2008} [get_files *security_trng_raw.vhd]
source [file join $root scripts register_trng_constraints.tcl]
# Keep the existing external IO constraints in this profile.
update_compile_order -fileset sources_1
open_bd_design [get_files */design_1.bd]
current_bd_instance /
foreach pattern {*aes_ccm_stream_wrapp* *loopback_rx_wrapper* *bpsk_mapper* *prf_hopper_top*} {
    update_module_reference -verbose [get_ips -all $pattern]
}
security_connect_pins processing_system7_0/FCLK_CLK0 prf_hopper_top_0/hop_src_clk
security_connect_pins aes_ccm_stream_wrapp_0/aresetn prf_hopper_top_0/hop_src_aresetn
if {![llength [get_bd_cells -quiet security_trng_axi_0]]} {
    create_bd_cell -type module -reference security_trng_axi security_trng_axi_0
}
set_property -dict [list CONFIG.SIM_MODE 0 CONFIG.SAMPLE_DIV 2000] [get_bd_cells security_trng_axi_0]
set ic [get_bd_cells ps7_0_axi_periph]
set old_count [get_property CONFIG.NUM_MI $ic]
set trng_net [get_bd_intf_nets -quiet -of_objects [get_bd_intf_pins security_trng_axi_0/s_axi]]
set mp ""
set free_mp ""
for {set i 0} {$i < $old_count} {incr i} {
    set candidate [format "M%02d" $i]
    set net [get_bd_intf_nets -quiet -of_objects [get_bd_intf_pins ps7_0_axi_periph/${candidate}_AXI]]
    if {[llength $trng_net] && $net eq $trng_net} { set mp $candidate; break }
    if {![llength $net] && $free_mp eq ""} { set free_mp $candidate }
}
if {$mp eq ""} {
    if {[llength $trng_net]} { error "TRNG AXI already connected outside ps7_0_axi_periph" }
    if {$free_mp ne ""} {
        set mp $free_mp
    } else {
        set_property CONFIG.NUM_MI [expr {$old_count+1}] $ic
        set mp [format "M%02d" $old_count]
    }
    connect_bd_intf_net [get_bd_intf_pins ps7_0_axi_periph/${mp}_AXI] [get_bd_intf_pins security_trng_axi_0/s_axi]
}
security_connect_pins processing_system7_0/FCLK_CLK0 \
    security_trng_axi_0/s_axi_aclk ps7_0_axi_periph/${mp}_ACLK
security_connect_pins aes_ccm_stream_wrapp_0/aresetn \
    security_trng_axi_0/s_axi_aresetn ps7_0_axi_periph/${mp}_ARESETN
assign_bd_address -offset 0x40050000 -range 64K -target_address_space \
    [get_bd_addr_spaces processing_system7_0/Data] \
    [get_bd_addr_segs -of_objects [get_bd_intf_pins security_trng_axi_0/s_axi]]
validate_bd_design
save_bd_design
set wrappers [make_wrapper -files [get_files */design_1.bd] -top]
add_files -norecurse $wrappers
set_property top design_1_wrapper [current_fileset]
update_compile_order -fileset sources_1
puts "ZC702_TRNG_PREPARED: review BD, then run synthesis/implementation yourself."
close_project
