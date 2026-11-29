# Simultaneous paired DDS acquisition. No programming or firmware actions.
set root [file dirname [file dirname [file dirname [file normalize [info script]]]]]
set out [file join $root reports dds_matched_board_20261126]
proc maskbit {pattern bit value} {
    set pos [expr {63-$bit}]
    return [string replace $pattern $pos $pos $value]
}
if {[catch {
    open_hw_manager
    connect_hw_server -url localhost:3121
    set ts [get_hw_targets -quiet]
    if {[llength $ts]!=1} {error "Expected exactly one JTAG target"}
    current_hw_target [lindex $ts 0];open_hw_target
    set ds {}
    foreach d [get_hw_devices] {if {[string match xc7z020* [get_property PART $d]]} {lappend ds $d}}
    if {[llength $ds]!=1} {error "Expected one xc7z020"}
    set d [lindex $ds 0];current_hw_device $d
    set_property PROBES.FILE [file join $out bench.ltx] $d
    refresh_hw_device $d
    set ilas [get_hw_ilas -of_objects $d]
    if {[llength $ilas]!=1} {error "Expected one paired ILA"}
    set ila [lindex $ilas 0];set a {};set b {};set tick {}
    set f [open [file join $out live_probes.tsv] w]
    puts $f "name\tport\tbits\twidth"
    foreach p [get_hw_probes -of_objects $ila] {
        set port [get_property PROBE_PORT $p];set bits [get_property PROBE_PORT_BITS $p]
        set width [get_property PROBE_PORT_BIT_COUNT $p]
        puts $f "[get_property NAME $p]\t$port\t$bits\t$width"
        if {$port==0 && $width==64} {lappend a $p}
        if {$port==1 && $width==64} {lappend b $p}
        if {$port==2 && $width==1 && $bits==0} {lappend tick $p}
    }
    close $f
    if {[llength $a]!=1 || [llength $b]!=1 || [llength $tick]!=1} {error "Live paired probe widths differ from64/64/1"}
    set_property CONTROL.DATA_DEPTH 4096 $ila
    set_property CONTROL.TRIGGER_POSITION 0 $ila
    set_property CONTROL.TRIGGER_CONDITION AND $ila
    foreach name {sweep_a tone53_a tone73_a tone151_a sweep_b tone53_b tone73_b tone151_b} {
        set path [file join $out ${name}.csv]
        if {[file exists $path]} {error "Refuse to overwrite $path"}
        foreach p [get_hw_probes -of_objects $ila] {
            set x "eq[get_property PROBE_PORT_BIT_COUNT $p]'b[string repeat X [get_property PROBE_PORT_BIT_COUNT $p]]"
            set_property TRIGGER_COMPARE_VALUE $x $p
            set_property CAPTURE_COMPARE_VALUE $x $p
        }
        set pattern [maskbit [string repeat X 64] 53 1]
        if {[string match sweep* $name]} {
            set pattern [maskbit $pattern 38 1]
            set pattern [maskbit $pattern 39 1]
            set pattern [maskbit $pattern 40 0]
            set_property CONTROL.CAPTURE_MODE BASIC $ila
            set_property CONTROL.CAPTURE_CONDITION AND $ila
            set_property CAPTURE_COMPARE_VALUE "eq64'b$pattern" $a
            set_property CAPTURE_COMPARE_VALUE "eq1'b1" $tick
            set_property TRIGGER_COMPARE_VALUE "eq1'b1" $tick
        } else {
            set_property CONTROL.CAPTURE_MODE ALWAYS $ila
            set segment 0
            if {[string match tone73* $name]} {set segment 1}
            if {[string match tone151* $name]} {set segment 2}
            set target [expr {$segment*131072+1024}]
            for {set i 0} {$i<20} {incr i} {set pattern [maskbit $pattern [expr {21+$i}] [expr {($target>>$i)&1}]]}
        }
        set_property TRIGGER_COMPARE_VALUE "eq64'b$pattern" $a
        run_hw_ila $ila
        wait_on_hw_ila -timeout 0.25 $ila
        write_hw_ila_data -csv_file $path [upload_hw_ila_data $ila]
        puts "MATCHED_CAPTURE_EXPORTED=$name"
        flush stdout
    }
    set f [open [file join $out capture_complete.txt] w];puts $f "MATCHED_CAPTURE_COMPLETE";close $f
} message]} {
    puts "MATCHED_CAPTURE_ERROR=$message"
    catch {close_hw_target};catch {disconnect_hw_server};catch {close_hw_manager}
    exit 1
}
catch {close_hw_target};catch {disconnect_hw_server};catch {close_hw_manager}
exit 0
