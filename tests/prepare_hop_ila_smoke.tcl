# Read-only inventory, then a disposable copy; never synthesize or program.
set hop_test_root [file normalize [file join [file dirname [info script]] ..]]
set hop_project [file join $hop_test_root build security zc702_trng zc702_trng.xpr]
if {[info exists ::env(HOP_TEST_PROJECT)]} { set hop_project $::env(HOP_TEST_PROJECT) }
set hop_test_dir [file join $hop_test_root build security hop_ila_review_[clock seconds]_[pid]]
file mkdir $hop_test_dir
proc hop_connections {} {
    set result [dict create]
    foreach net [get_bd_nets -hier -quiet] {
        # Ignore invalid API objects; snapshot only actual connections.
        if {$net eq "null"} { continue }
        # Freeze names as strings: Vivado handles become null after a refresh.
        set name [string range "${net}#" 0 end-1]
        set pins {}
        foreach pin [concat [get_bd_pins -quiet -of_objects $net] [get_bd_ports -quiet -of_objects $net]] {
            lappend pins [string range "${pin}#" 0 end-1]
        }
        if {[llength $pins]} { dict set result $name [lsort $pins] }
    }
    return $result
}
proc hop_inventory {path} {
    set out [open $path w]
    puts $out "PROJECT [get_property DIRECTORY [current_project]]"
    foreach clock {PCW_FPGA0_PERIPHERAL_FREQMHZ PCW_FPGA1_PERIPHERAL_FREQMHZ} {
        puts $out "$clock [get_property CONFIG.$clock [get_bd_cells processing_system7_0]]"
    }
    foreach cell [get_bd_cells -hier -quiet] {
        set vlnv [get_property VLNV $cell]
        if {![regexp {:(ila|system_ila):} $vlnv]} { continue }
        puts $out "ILA $cell $vlnv"
        foreach prop {CONFIG.C_DATA_DEPTH CONFIG.C_NUM_OF_PROBES CONFIG.C_EN_STRG_QUAL CONFIG.C_NUM_MONITOR_SLOTS} {
            if {[lsearch -exact [list_property $cell] $prop]>=0} { puts $out "  $prop [get_property $prop $cell]" }
        }
        foreach pin [get_bd_pins -quiet -of_objects $cell] {
            if {![regexp {/(clk|probe[0-9]+)$} $pin]} { continue }
            set net [get_bd_nets -quiet -of_objects $pin]
            puts $out "  PIN $pin -> [get_bd_pins -quiet -of_objects $net]"
        }
        foreach pin [get_bd_intf_pins -quiet -of_objects $cell] {
            set net [get_bd_intf_nets -quiet -of_objects $pin]
            puts $out "  INTERFACE $pin -> [get_bd_intf_pins -quiet -of_objects $net]"
        }
    }
    close $out
}
proc hop_assert_same_net {source sink} {
    set net [get_bd_nets -quiet -of_objects [get_bd_pins $source]]
    if {$net eq "" || $net ne [get_bd_nets -quiet -of_objects [get_bd_pins $sink]]} {
        error "Probe wiring mismatch: $source / $sink"
    }
}
open_project -read_only $hop_project
set hop_original_bd [get_files -quiet *.bd]
if {[llength $hop_original_bd]!=1} { error "Expected one BD" }
# Vivado 2020.2 initializes BD rules on open and rejects a read-only project.
# Isolate first, as in the original smoke test, then query the copied BD.
save_project_as hop_ila_review $hop_test_dir -force -exclude_run_results
set hop_copy_bd [get_files -quiet *.bd]
# External BD references remain shared after Save As. Import into the copy.
if {[file normalize $hop_copy_bd] eq [file normalize $hop_original_bd]} {
    remove_files $hop_copy_bd
    import_files -fileset sources_1 -force -norecurse $hop_original_bd
    set hop_copy_bd [get_files -quiet *.bd]
}
if {![string match "[file normalize $hop_test_dir]/*" [file normalize $hop_copy_bd]]} {
    error "Refusing test: copied BD is outside the disposable project"
}
open_bd_design $hop_copy_bd
current_bd_instance /
hop_inventory [file join $hop_test_dir before.txt]
set hop_before [hop_connections]
if {![info exists ::env(HOP_AUDIT_ONLY)] || !$::env(HOP_AUDIT_ONLY)} {
    source [file join $hop_test_root scripts prepare_hop_ila.tcl]
    source [file join $hop_test_root scripts prepare_hop_ila.tcl]
    set hop_after [hop_connections]
    dict for {net pins} $hop_before {
        if {![dict exists $hop_after $net]} { error "Original net removed: $net" }
        foreach pin $pins {
            if {[lsearch -exact [dict get $hop_after $net] $pin]<0} { error "Original endpoint moved: $pin" }
        }
    }
    foreach side {src dst} {
        set cell [get_bd_cells hop_ila_$side]
        foreach {prop expected} {C_NUM_OF_PROBES 2 C_PROBE0_WIDTH 128 C_PROBE1_WIDTH 1 C_DATA_DEPTH 1024 C_EN_STRG_QUAL 1} {
            if {[get_property CONFIG.$prop $cell]!=$expected} { error "$side $prop mismatch" }
        }
        hop_assert_same_net hop_test_observer_0/${side}_record hop_ila_$side/probe0
        hop_assert_same_net hop_test_observer_0/${side}_event hop_ila_$side/probe1
    }
    hop_assert_same_net processing_system7_0/FCLK_CLK0 hop_ila_src/clk
    hop_assert_same_net processing_system7_0/FCLK_CLK1 hop_ila_dst/clk
    hop_assert_same_net aes_ccm_stream_wrapp_0/hop_index hop_test_observer_0/src_index
    hop_assert_same_net aes_ccm_stream_wrapp_0/hop_valid hop_test_observer_0/src_valid
    hop_assert_same_net dds_compiler_0/s_axis_phase_tdata hop_test_observer_0/dst_ftw
    hop_assert_same_net dds_compiler_0/s_axis_phase_tvalid hop_test_observer_0/phase_valid
    hop_inventory [file join $hop_test_dir after.txt]
    puts HOP_PREPARE_SMOKE_PASS
} else { puts HOP_AUDIT_PASS }
puts "HOP_AUDIT_REPORT=$hop_test_dir"
close_project
