# Inspect the currently opened implementation; do not launch a run or program HW.
set he_root {D:/XilinxProjects/project_3}
set he_out [file join $he_root reports hop_v3_integration_20261125 "export_check_[clock seconds]"]
file mkdir $he_out
set he_pointer [open [file join $he_root reports hop_v3_integration_20261125 export_check_latest.txt] w]
puts $he_pointer $he_out;close $he_pointer
set he_file [open [file join $he_out state.txt] w]
if {[catch {
    puts $he_file "PROJECT=[get_property DIRECTORY [current_project]]"
    foreach run {synth_1 impl_1} {
        foreach prop {STATUS NEEDS_REFRESH STATS.WNS STATS.WHS STATS.TNS STATS.THS STATS.TPWS} {
            if {$prop in [list_property [get_runs $run]]} {puts $he_file "$run.$prop=[get_property $prop [get_runs $run]]"}
        }
    }
    open_run impl_1
    foreach core [get_debug_cores -quiet] {
        set name [format %s $core]
        if {![string match *hop_ila_src $name] && ![string match *hop_ila_dst $name]} {continue}
        puts $he_file "CORE=$name"
        foreach port [get_debug_ports -of_objects $core] {
            if {[string match */probe* $port]} {puts $he_file "PORT=$port WIDTH=[get_property PORT_WIDTH $port]"}
        }
    }
    foreach {label type} {SETUP max HOLD min} {
        set p [get_timing_paths -quiet -delay_type $type -max_paths 1]
        if {[llength $p]} {puts $he_file "$label.SLACK_NS=[get_property SLACK [lindex $p 0]]"}
    }
    set he_bd [get_files -quiet */design_1.bd]
    if {[llength $he_bd]==1} {
        open_bd_design $he_bd
        foreach name {hop_ila_src hop_ila_dst} {
            set cell [get_bd_cells $name]
            puts $he_file "BD.CELL=$name VLNV=[get_property VLNV $cell]"
            foreach prop [list_property $cell] {
                if {[regexp {^CONFIG\..*(MONITOR|SLOT|NUM_OF_PROBES|PROBE[012]_WIDTH)} $prop]} {
                    puts $he_file "BD.$name.$prop=[get_property $prop $cell]"
                }
            }
        }
    }
    puts $he_file "STATUS=INSPECTION_COMPLETE"
} he_error]} {puts $he_file "STATUS=FAILED\nERROR=$he_error"}
close $he_file
puts "HOP_EXPORT_INSPECTION=$he_out"
