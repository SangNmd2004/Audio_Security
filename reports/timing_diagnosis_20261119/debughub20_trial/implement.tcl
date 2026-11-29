set out {D:/XilinxProjects/project_3/reports/timing_diagnosis_20261119/debughub20_trial}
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
   if {[lsearch -exact [get_clocks -of_objects $net] clk_fpga_0]>=0} {lappend candidates $net}
  }
 }
}
set candidates [lsort -unique $candidates]
emit "DEBUG_HUB_20MHZ_CANDIDATES=$candidates"
if {[llength $candidates]!=1} {error "Expected one buffered 20MHz net"}
connect_debug_port dbg_hub/clk $candidates
set_property C_CLK_INPUT_FREQ_HZ 20000000 $core
set_property C_ENABLE_CLK_DIVIDER false $core
emit "DEBUG_HUB_CONNECTION_CONFIGURED; processing/sample clocks unchanged"
opt_design
set cells [get_cells -hierarchical -filter {NAME =~ *G_1PIPE_IFACE.s_daddr_r_reg*}]
set clocknames {}
foreach pin [get_pins -of_objects $cells -filter {REF_PIN_NAME == C}] {
 foreach clock [get_clocks -of_objects $pin] {lappend clocknames $clock}
}
set clocknames [lsort -unique $clocknames]
emit "XSDB_ADDRESS_REGISTERS=[llength $cells] CLOCKS=$clocknames"
if {![llength $cells] || $clocknames ne {clk_fpga_0}} {error "XSDB clock preflight failed; no placement launched"}
write_checkpoint -force "$out/debughub20_opt.dcp"
emit "DEBUG_HUB_20MHZ_NETLIST_PREFLIGHT_PASS"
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
write_checkpoint -force "$out/pvhop_debughub20_routed.dcp"
write_debug_probes -force "$out/pvhop_debughub20.ltx"
if {$setup>=0 && $hold>=0} {
 emit "SETUP_HOLD_PASS; review pulse-width, constraints coverage and DRC before bitstream"
} else {emit "DEBUG_HUB20_TIMING_NOT_CLOSED"}
close_project
} message]} {emit "DEBUG_HUB20_ERROR=$message";catch {close_project};close $fh;exit 1}
close $fh
exit 0