# Inspect the user's completed run; no launches, resets or board programming.
set_param general.maxThreads 1
set root [file dirname [file dirname [file dirname [file normalize [info script]]]]]
set out [file join $root reports paper_bpsk_board_20261126]
if {[file exists [file join $out build_ready.txt]]} {error "Export already sealed"}
open_project -read_only D:/FHBpsk_20261126/fhbpsk.xpr
set run [get_runs impl_1]
set status [get_property STATUS $run]
if {![string match *write_bitstream*Complete* $status]} {error "Bitstream incomplete: $status"}
open_run impl_1
report_timing_summary -file [file join $out export_timing.rpt]
report_bus_skew -file [file join $out export_bus_skew.rpt]
set setup [get_timing_paths -quiet -delay_type max -max_paths 1]
set hold [get_timing_paths -quiet -delay_type min -max_paths 1]
if {![llength $setup] || ![llength $hold]} {error "Missing timing paths"}
set wns [get_property SLACK [lindex $setup 0]]
set whs [get_property SLACK [lindex $hold 0]]
set f [open [file join $out critical_paths.tsv] w]
puts $f "type\tslack_ns\tstart\tend\tlevels\tdelay_ns"
foreach kind {max min} {
    foreach p [get_timing_paths -quiet -delay_type $kind -max_paths 10 -nworst 1] {
        puts $f "$kind\t[get_property SLACK $p]\t[get_property STARTPOINT_PIN $p]\t[get_property ENDPOINT_PIN $p]\t[get_property LOGIC_LEVELS $p]\t[get_property DATAPATH_DELAY $p]"
    }
}
close $f
report_drc -quiet -file [file join $out export_drc.rpt]
set errors [get_drc_violations -quiet -filter {SEVERITY == Error}]
if {[llength $errors]} {error "DRC errors present"}
set f [open [file join $out timing.tsv] w]
puts $f "setup_slack_ns\t$wns\nhold_slack_ns\t$whs"
puts $f "DRC_errors\t0"
foreach p [list_property $run] {if {[string match STATS.* $p]} {puts $f "$p\t[get_property $p $run]"}}
foreach clk [get_clocks] {puts $f "clock_[get_property NAME $clk]_period_ns\t[get_property PERIOD $clk]"}
close $f
if {$wns<0 || $whs<0} {error "Negative timing slack: setup=$wns hold=$whs; see critical_paths.tsv"}
foreach p {STATS.TNS STATS.THS STATS.TPWS} {
    set v [get_property $p $run]
    if {![string is double -strict $v] || $v<0} {error "Timing statistic not closed: $p=$v"}
}
set f [open [file join $out fixture_resources.tsv] w]
foreach {name pattern} {LUT {LUT[1-6]*} FF {FD*} RAMB18 {RAMB18*} RAMB36 {RAMB36*} DSP {DSP48*} BUFG {BUFG*}} {
    set n 0
    foreach c [get_cells -hier -quiet] {if {[string match $pattern [get_property REF_NAME $c]]} {incr n}}
    puts $f "$name\t$n"
}
close $f
write_debug_probes -force [file join $out bench.ltx]
file copy [file join [get_property DIRECTORY $run] bench_wrapper.bit] [file join $out bench.bit]
write_hw_platform -fixed -include_bit -force -file [file join $out bench.xsa]
write_checkpoint -force [file join $out board_routed.dcp]
set f [open [file join $out build_ready.txt] w]
puts $f "BOARD_BUILD_READY; manual build verified; setup=$wns ns; hold=$whs ns; DRC errors=0; not programmed"
close $f
puts "PAPER_BOARD_EXPORT_PASS setup=$wns hold=$whs"
close_project
