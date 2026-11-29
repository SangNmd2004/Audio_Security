# Read-only acquisition after XSCT programs the matching fixture bit/init.
set root [file dirname [file dirname [file dirname [file normalize [info script]]]]]
set out [file join $root reports paper_bpsk_board_20261126]
if {[file exists [file join $out capture_complete.txt]]} {error "Acquisition already sealed"}
if {[catch {
    open_hw_manager
    connect_hw_server -url localhost:3121
    set ts [get_hw_targets -quiet]
    if {[llength $ts]!=1} {error "Expected one physical JTAG target"}
    current_hw_target [lindex $ts 0]
    open_hw_target
    set ds {}
    foreach d [get_hw_devices] {if {[string match xc7z020* [get_property PART $d]]} {lappend ds $d}}
    if {[llength $ds]!=1} {error "Expected one xc7z020"}
    set d [lindex $ds 0]
    current_hw_device $d
    set_property PROBES.FILE [file join $out bench.ltx] $d
    refresh_hw_device $d
    set ilas [get_hw_ilas -of_objects $d]
    if {[llength $ilas]!=1} {error "Expected one fixture ILA"}
    set ila [lindex $ilas 0]
    set record {};set event {}
    set f [open [file join $out live_probes.tsv] w]
    puts $f "name\tport\tbits\twidth"
    foreach p [get_hw_probes -of_objects $ila] {
        set port [get_property PROBE_PORT $p]
        set bits [get_property PROBE_PORT_BITS $p]
        set width [get_property PROBE_PORT_BIT_COUNT $p]
        puts $f "[get_property NAME $p]\t$port\t$bits\t$width"
        if {$port==0 && $width==64} {lappend record $p}
        if {$port==1 && $width==1 && $bits==0} {lappend event $p}
    }
    close $f
    if {[llength $record]!=1 || [llength $event]!=1} {error "Physical probe0/64 or probe1/1 mismatch"}
    set_property CONTROL.DATA_DEPTH 4096 $ila
    set_property CONTROL.TRIGGER_POSITION 0 $ila
    set_property CONTROL.TRIGGER_CONDITION AND $ila
    foreach mode {qualified dense qualified_repeat} {
        set csv [file join $out ${mode}.csv]
        if {[file exists $csv]} {error "Refuse to overwrite $csv"}
        foreach p [get_hw_probes -of_objects $ila] {
            set width [get_property PROBE_PORT_BIT_COUNT $p]
            set x "eq${width}'b[string repeat X $width]"
            set_property TRIGGER_COMPARE_VALUE $x $p
            set_property CAPTURE_COMPARE_VALUE $x $p
        }
        if {$mode eq "dense"} {
            set_property CONTROL.CAPTURE_MODE ALWAYS $ila
        } else {
            set_property CONTROL.CAPTURE_MODE BASIC $ila
            set_property CONTROL.CAPTURE_CONDITION AND $ila
            set_property CAPTURE_COMPARE_VALUE "eq1'b1" $event
        }
        run_hw_ila $ila
        wait_on_hw_ila -timeout 0.25 $ila
        write_hw_ila_data -csv_file $csv [upload_hw_ila_data $ila]
        puts "PAPER_CAPTURE_EXPORTED=$mode"
    }
    set f [open [file join $out capture_complete.txt] w]
    puts $f "DIGITAL_CAPTURE_COMPLETE; physical probe0/64bit, probe1/1bit"
    close $f
} message]} {
    puts "PAPER_CAPTURE_ERROR=$message"
    catch {close_hw_target};catch {disconnect_hw_server};catch {close_hw_manager}
    exit 1
}
catch {close_hw_target};catch {disconnect_hw_server};catch {close_hw_manager}
exit 0
