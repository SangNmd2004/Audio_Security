# Standalone component experiment; no board programming and no production edits.
set_param general.maxThreads 1
if {[llength $argv] != 2} {error "Usage: build_component.tcl OUTPUT_DIR PERIOD_NS"}
set out [file normalize [lindex $argv 0]]
set period [lindex $argv 1]
if {[file exists $out]} {error "Output directory must be fresh: $out"}
file mkdir $out
set here [file dirname [file normalize [info script]]]
set root [file dirname [file dirname $here]]
set pointer [open [file join $root reports paper_bpsk_reconstruction_20261125 latest_simulation.json] r]
set sim_json [read $pointer]
close $pointer
if {![regexp {"directory":\s*"([^"]+)"} $sim_json -> sim]} {error "No simulation receipt"}
set sim [string map [list {\\} /] $sim]
file copy [file join $sim sine10.mem] [file join $out sine10.mem]
cd $out
read_verilog [file join $here beritelli_bpsk.v]
synth_design -top beritelli_bpsk -part xc7z020clg484-1 -mode out_of_context
create_clock -name component_clk -period $period [get_ports clk]
# OOC has no package pins/IOB and deliberately no fabricated external IO budget.
# Metrics below select register-to-register paths only; external IO timing pending.
opt_design
place_design
route_design
write_checkpoint -force [file join $out routed.dcp]
report_utilization -file [file join $out utilization.rpt]
report_timing_summary -file [file join $out timing.rpt]
set receipt [open [file join $out metrics.tsv] w]
puts $receipt "metric\tvalue"
puts $receipt "part\txc7z020clg484-1"
puts $receipt "vivado\t[version -short]"
puts $receipt "period_ns\t$period"
puts $receipt "scope\tOOC component; no IOB or physical board measurement"
puts $receipt "external_io_timing\tnot constrained; not a complete board timing signoff"
foreach {name pattern} {LUT {LUT[1-6]*} FF {FD*} RAMB18 {RAMB18*} RAMB36 {RAMB36*} DSP {DSP48*} BUFG {BUFG*} CARRY4 {CARRY4}} {
    set n 0
    foreach c [get_cells -hier -quiet] {
        if {[string match $pattern [get_property REF_NAME $c]]} {incr n}
    }
    puts $receipt "$name\t$n"
}
set regs [all_registers]
foreach kind {max min} {
    set paths [get_timing_paths -quiet -from $regs -to $regs -delay_type $kind -max_paths 1]
    if {[llength $paths]} {
        puts $receipt "reg_to_reg_${kind}_slack_ns\t[get_property SLACK [lindex $paths 0]]"
    } else {
        puts $receipt "reg_to_reg_${kind}_slack_ns\tNO_PATH"
    }
}
puts $receipt "route_design_returned_success\ttrue"
close $receipt
puts "COMPONENT_METRICS_READY=[file join $out metrics.tsv]"
