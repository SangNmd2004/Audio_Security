set out {D:/XilinxProjects/project_3/reports/timing_diagnosis_20261119/debughub100_trial}
set fh [open "$out/status.txt" w]
proc emit {s} {global fh;puts $fh $s;flush $fh;puts $s}
if {[catch {
set_param general.maxThreads 1
open_project {D:/PVHop/pvhop.xpr}
open_run synth_1
emit "DEBUG_CORES=[get_debug_cores -quiet]"
set core [get_debug_cores -quiet dbg_hub]
if {[llength $core]!=1} {error "Expected one dbg_hub"}
set slow [get_clocks -quiet clk_fpga_0]
if {[llength $slow]!=1 || abs([get_property PERIOD $slow]-50.0)>0.001} {error "Expected 20MHz clk_fpga_0"}
set fast [get_clocks -quiet clk_fpga_1]
if {[llength $fast]!=1 || abs([get_property PERIOD $fast]-5.0)>0.001} {error "Expected unchanged 200MHz clk_fpga_1"}
set candidates {}
foreach buffer [get_cells -hierarchical -filter {REF_NAME =~ BUFG*}] {
 foreach pin [get_pins -of_objects $buffer -filter {DIRECTION == OUT}] {
  foreach net [get_nets -of_objects $pin] {
   if {[lsearch -exact [get_clocks -of_objects $net] clk_fpga_1]>=0} {lappend candidates $net}
  }
 }
}
set candidates [lsort -unique $candidates]
emit "DEBUG_HUB_100MHZ_CANDIDATES=$candidates"
set expected_net {design_1_i/processing_system7_0/inst/FCLK_CLK1}
if {[lsearch -exact $candidates $expected_net]<0} {error "Verified PS7 buffered 200MHz net not found"}
set candidates [get_nets $expected_net]
connect_debug_port dbg_hub/clk $candidates
set_property C_CLK_INPUT_FREQ_HZ 200000000 $core
set_property C_ENABLE_CLK_DIVIDER true $core
emit "DEBUG_HUB_CONNECTION_CONFIGURED; processing/sample clocks unchanged"
opt_design
set cells [get_cells -hierarchical -filter {NAME =~ *G_1PIPE_IFACE.s_daddr_r_reg*}]
set clocknames {}
foreach pin [get_pins -of_objects $cells -filter {REF_PIN_NAME == C}] {
 foreach clock [get_clocks -of_objects $pin] {lappend clocknames $clock}
}
set clocknames [lsort -unique $clocknames]
emit "XSDB_ADDRESS_REGISTERS=[llength $cells] CLOCKS=$clocknames"
if {![llength $cells] || ![llength $clocknames]} {error "Missing XSDB clock/registers"}
foreach clock $clocknames {
 emit "XSDB_CLOCK=$clock PERIOD=[get_property PERIOD [get_clocks $clock]]"
 if {abs([get_property PERIOD [get_clocks $clock]]-10.0)>0.001} {error "XSDB must use real 100MHz divided clock; no placement launched"}
}
write_checkpoint -force "$out/debughub100_opt.dcp"
emit "DEBUG_HUB_100MHZ_NETLIST_PREFLIGHT_PASS"
place_design -directive Explore
phys_opt_design -directive AggressiveFanoutOpt
route_design -directive Explore
phys_opt_design -directive AggressiveExplore
set setup [get_property SLACK [get_timing_paths -delay_type max -max_paths 1]]
set hold [get_property SLACK [get_timing_paths -delay_type min -max_paths 1]]
emit "FINAL SETUP=$setup HOLD=$hold"
foreach clock [get_clocks] {emit "FINAL CLOCK=$clock PERIOD=[get_property PERIOD $clock]"}
report_timing_summary -file "$out/final_timing.rpt"
report_utilization -file "$out/final_utilization.rpt"
report_drc -file "$out/final_drc.rpt"
write_checkpoint -force "$out/pvhop_debughub100_routed.dcp"
write_debug_probes -force "$out/pvhop_debughub20.ltx"
if {$setup>=0 && $hold>=0} {
 emit "SETUP_HOLD_PASS; review pulse-width, constraints coverage and DRC before bitstream"
} else {emit "DEBUG_HUB100_TIMING_NOT_CLOSED"}
close_project
} message]} {emit "DEBUG_HUB100_ERROR=$message";catch {close_project};close $fh;exit 1}
close $fh
exit 0