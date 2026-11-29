# Repair/verify generated BD pin widths; no synthesis, implementation or board IO.
set_param general.maxThreads 1
set root [file dirname [file dirname [file dirname [file normalize [info script]]]]]
set out [file join $root reports dds_paired_20261126]
set ready [file join $out board_project_ready.txt]
if {[file exists $ready]} {file rename $ready [file join $out board_project_ready_before_probe_fix.txt]}
open_project D:/FHPair_20261126/fhpair.xpr
open_bd_design [get_files */paired.bd]
set ila [get_bd_cells capture]
set_property CONFIG.C_MONITOR_TYPE Native $ila
set_property CONFIG.C_NUM_OF_PROBES 3 $ila
set_property CONFIG.C_PROBE0_WIDTH 64 $ila
set_property CONFIG.C_PROBE1_WIDTH 64 $ila
set_property CONFIG.C_PROBE2_WIDTH 1 $ila
set_property CONFIG.C_DATA_DEPTH 4096 $ila
set_property CONFIG.C_EN_STRG_QUAL 1 $ila
set_property CONFIG.C_INPUT_PIPE_STAGES 1 $ila
foreach {from to} {record_a probe0 record_b probe1 tick probe2} {
    set source [get_bd_pins stimulus/$from]
    set target [get_bd_pins $ila/$to]
    set sn [get_bd_nets -quiet -of_objects $source]
    set tn [get_bd_nets -quiet -of_objects $target]
    if {![llength $tn]} {
        connect_bd_net $source $target
    } elseif {$sn ne $tn} {error "Probe connected to unexpected net: $to"}
}
validate_bd_design
set f [open [file join $out ila_widths.tsv] w]
foreach {name expected} {probe0 64 probe1 64 probe2 1} {
    set p [get_bd_pins $ila/$name]
    set left [get_property LEFT $p];set right [get_property RIGHT $p]
    set width 1
    if {$left ne "" && $right ne ""} {set width [expr {abs($left-$right)+1}]}
    puts $f "$name\t$width"
    if {$width!=$expected} {error "Actual ILA pin width wrong: $name=$width expected=$expected"}
}
close $f
save_bd_design
generate_target all [get_files */paired.bd]
set f [open $ready w]
puts $f "PAIRED_BOARD_PROJECT_READY: D:/FHPair_20261126/fhpair.xpr"
puts $f "probe0=64;probe1=64;probe2=1; actual BD pin widths verified"
puts $f "synth_1=[get_property STATUS [get_runs synth_1]];impl_1=[get_property STATUS [get_runs impl_1]]; no build launched"
close $f
puts "PAIRED_PROBE_WIDTHS_VERIFIED_NO_BUILD_LAUNCHED"
close_project
