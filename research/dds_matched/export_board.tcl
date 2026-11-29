# Export completed run, resources and existing run statistics; no build/STA launch.
set_param general.maxThreads 1
set root [file dirname [file dirname [file dirname [file normalize [info script]]]]]
set out [file join $root reports dds_matched_board_20261126]
if {[file exists [file join $out build_ready.txt]]} {error "Export already exists"}
open_project -read_only D:/FHMatch_20261126/fhmatch.xpr
set run [get_runs impl_1]
if {![string match *write_bitstream*Complete* [get_property STATUS $run]]} {error "Bitstream not completed"}
set f [open [file join $out existing_run_statistics.tsv] w]
puts $f "run_status\t[get_property STATUS $run]"
foreach key [list_property $run] {if {[string match STATS.* $key]} {puts $f "$key\t[get_property $key $run]"}}
puts $f "timing_recomputed\tfalse\npart\t[get_property PART [current_project]]"
close $f
foreach key {STATS.WNS STATS.WHS STATS.WPWS} {
    if {$key in [list_property $run]} {
        set value [get_property $key $run]
        if {[string is double -strict $value] && $value<0} {error "Existing run reports violation: $key=$value"}
    }
}
open_run impl_1
set f [open [file join $out resource_counts.tsv] w]
puts $f "scope\tLUT\tFF\tRAMB18\tRAMB36\tDSP\tCARRY4"
foreach scope {paper matched_dds entire_fixture} {
    set count [dict create LUT 0 FF 0 RAMB18 0 RAMB36 0 DSP 0 CARRY4 0]
    foreach c [get_cells -hier -quiet] {
        set name [get_property NAME $c]
        if {$scope eq "paper" && ![regexp {(^|/)paper/} $name]} {continue}
        if {$scope eq "matched_dds" && ![regexp {(^|/)matched_dds/} $name]} {continue}
        set ref [get_property REF_NAME $c]
        foreach {key pattern} {LUT {LUT[1-6]*} FF {FD*} RAMB18 {RAMB18*} RAMB36 {RAMB36*} DSP {DSP48*} CARRY4 {CARRY4}} {
            if {[string match $pattern $ref]} {dict incr count $key}
        }
    }
    puts $f "$scope\t[dict get $count LUT]\t[dict get $count FF]\t[dict get $count RAMB18]\t[dict get $count RAMB36]\t[dict get $count DSP]\t[dict get $count CARRY4]"
}
close $f
set top [get_property TOP [get_filesets sources_1]]
if {$top ne "matched_eq_wrapper"} {error "Unexpected project top: $top"}
write_debug_probes -force [file join $out bench.ltx]
file copy [file join [get_property DIRECTORY $run] ${top}.bit] [file join $out bench.bit]
write_hw_platform -fixed -include_bit -force -file [file join $out bench.xsa]
set f [open [file join $out build_ready.txt] w]
puts $f "MATCHED_EXPORT_READY; same-run bit/LTX/XSA; resource counts and existing stats saved; no build/timing recomputation"
close $f
puts "MATCHED_EXPORT_READY"
close_project
