# Real Vivado module-refresh regression; tiny project, no synth or board access.
if {$argc!=1} {error "Pass fresh test directory"}
set out [file normalize [lindex $argv 0]]
if {[file exists $out]} {error "Fresh output required"}
file mkdir $out
set root [file normalize [file join [file dirname [info script]] ..]]
source [file join $root scripts hop_v3_connections.tcl]
set old [file join $out old];set new [file join $out new]
file mkdir $old;file mkdir $new
set f [open [file join $old txprobe.v] w]
puts $f {module txprobe(input wire aclk,input wire din,output wire dout);assign dout=din;endmodule}
close $f
set f [open [file join $new txprobe.v] w]
puts $f {module txprobe(input wire aclk,input wire din,output wire dout,output wire [31:0] meta);assign dout=din;assign meta=32'd7;endmodule}
close $f
set f [open [file join $old sinkprobe.v] w]
puts $f {module sinkprobe(input wire aclk,input wire din,output wire dout);assign dout=din;endmodule}
close $f
create_project connection_test [file join $out project] -part xc7z020clg484-1
import_files [glob -directory $old *.v]
update_compile_order -fileset sources_1
create_bd_design design_1
create_bd_cell -type module -reference txprobe tx_0
create_bd_cell -type module -reference sinkprobe sink_0
create_bd_port -dir I -type clk clk
set_property CONFIG.FREQ_HZ 20000000 [get_bd_ports clk]
create_bd_port -dir I din
connect_bd_net [get_bd_ports clk] [get_bd_pins tx_0/aclk] [get_bd_pins sink_0/aclk]
connect_bd_net [get_bd_ports din] [get_bd_pins tx_0/din]
connect_bd_net [get_bd_pins tx_0/dout] [get_bd_pins sink_0/din]
create_bd_cell -type hier busbox
create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 busbox/S_AXI
create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 S_AXI
connect_bd_intf_net [get_bd_intf_pins busbox/S_AXI] [get_bd_intf_ports S_AXI]
set frozen [concat [hv_snapshot_connections tx_0] [hv_snapshot_connections busbox]]
set old_handle [get_bd_pins tx_0/aclk]
set target [get_files -all -quiet *txprobe.v]
update_files -from_files [file join $new txprobe.v] -to_files $target -force
update_compile_order -fileset sources_1
update_module_reference [get_ips -all *tx_0*]
puts "CONNECTION_TEST_OLD_HANDLE=$old_handle"
if {[catch {
    if {[llength [get_bd_pins -quiet tx_0/meta]]!=1} {error "New output not exposed"}
    hv_assert_connections $frozen
    # Positive rerun with an already-refreshed interface.
    set again [hv_snapshot_connections tx_0]
    update_module_reference [get_ips -all *tx_0*]
    hv_assert_connections $again
    # True disconnection must still fail; never mask this as a stale-handle fix.
    set pin [get_bd_pins tx_0/aclk]
    set net [get_bd_nets -of_objects $pin]
    disconnect_bd_net $net $pin
    if {![catch {hv_assert_connections $frozen} message]} {error "Missed disconnected clock"}
    if {![string match "Unconnected*" $message]} {error "Unexpected clock error: $message"}
    connect_bd_net -net $net [get_bd_pins tx_0/aclk]
    hv_assert_connections $frozen
    # Exercise the exact read-only check procedures against these live BD objects.
    set f [open [file join $root scripts check_hop_v3_current.tcl] r]
    set checker [read $f];close $f
    set first [string first "namespace eval hvcheck \{" $checker]
    set last [string last "\nhvcheck::run" $checker]
    if {$first<0 || $last<$first} {error "Cannot locate checker procedures"}
    eval [string range $checker $first [expr {$last-1}]]
    hvcheck::pair tx_0/aclk sink_0/aclk
    if {$hvcheck::good!=1 || $hvcheck::bad!=0} {error "Checker missed connected clock"}
    hvcheck::pair tx_0/aclk tx_0/din
    hvcheck::pair nonexistent/aclk tx_0/aclk
    hvcheck::property nonexistent CONFIG.any 0
    if {$hvcheck::bad!=3} {error "Checker missed wrong net/missing pin/cell"}
    set prior $hvcheck::bad
    hvcheck::inputs tx_0
    if {$hvcheck::bad!=$prior} {error "Checker rejected connected module inputs"}
    # Real bundled AXI/GPIO member pins have interface nets, not scalar nets.
    create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio:2.0 gpio_0
    create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 AXIL
    set_property CONFIG.PROTOCOL AXI4LITE [get_bd_intf_ports AXIL]
    connect_bd_intf_net [get_bd_intf_ports AXIL] [get_bd_intf_pins gpio_0/S_AXI]
    make_bd_intf_pins_external [get_bd_intf_pins gpio_0/GPIO]
    create_bd_port -dir I -type rst resetn
    connect_bd_net [get_bd_ports clk] [get_bd_pins gpio_0/s_axi_aclk]
    connect_bd_net [get_bd_ports resetn] [get_bd_pins gpio_0/s_axi_aresetn]
    if {![llength [get_bd_intf_pins -quiet -of_objects [get_bd_pins gpio_0/s_axi_awaddr]]]} {error "AXI member association missing"}
    hvcheck::inputs gpio_0
    if {$hvcheck::bad!=$prior} {error "Checker rejected bundled AXI/GPIO inputs"}
    set pin [get_bd_intf_pins gpio_0/S_AXI]
    disconnect_bd_intf_net [get_bd_intf_nets -of_objects $pin] $pin
    hvcheck::inputs gpio_0
    if {$hvcheck::bad==$prior} {error "Checker missed disconnected bundled AXI"}
    create_bd_cell -type ip -vlnv xilinx.com:ip:ila:6.2 ila_test
    set_property CONFIG.C_NUM_OF_PROBES 3 [get_bd_cells ila_test]
    set_property -dict [list CONFIG.C_PROBE0_WIDTH 128 CONFIG.C_PROBE1_WIDTH 1 CONFIG.C_PROBE2_WIDTH 64] [get_bd_cells ila_test]
    foreach {n width} {0 128 1 1 2 64} {
        if {[get_property CONFIG.C_PROBE${n}_WIDTH [get_bd_cells ila_test]]!=$width} {error "ILA width correction failed"}
    }
    set pin [get_bd_intf_pins busbox/S_AXI]
    set net [get_bd_intf_nets -of_objects $pin]
    disconnect_bd_intf_net $net $pin
    if {![catch {hv_assert_connections $frozen} message]} {error "Missed AXI disconnection"}
    if {![string match "Unconnected*" $message]} {error "Unexpected AXI error: $message"}
} message]} {
    set f [open [file join $out result.txt] w];puts $f "FAIL: $message";close $f
    puts "CONNECTION_TEST_FAIL=$message";close_project;exit 1
}
set f [open [file join $out result.txt] w]
puts $f "PASS: actual module refresh and repeated refresh preserve named scalar/AXI/port endpoints; true clock/AXI disconnect rejected"
close $f
puts "CONNECTION_TEST_PASS"
close_project
exit 0
