# Finish the already-refreshed PVHop design in the active GUI; never launch runs.
namespace eval hvprep {
    variable root {D:/XilinxProjects/project_3}
    variable out {}
    variable validated 0
    variable generated 0
    variable saved 0
    proc record {stage {detail {}}} {
        variable out;variable validated;variable generated;variable saved
        if {$out eq ""} {puts "HOP_PREFLIGHT_STATUS=$stage $detail";return}
        set f [open [file join $out state.txt] w]
        puts $f "STATUS=$stage"
        puts $f "DETAIL=[string map [list \n { } \r { }] $detail]"
        puts $f "VALIDATED=$validated"
        puts $f "OUTPUT_PRODUCTS_GENERATED=$generated"
        puts $f "BD_SAVED=$saved"
        puts $f "SYNTHESIS_LAUNCHED=0"
        if {[info exists ::hvcheck::bad]} {
            puts $f "CHECK_PASS=$::hvcheck::good"
            puts $f "CHECK_FAIL=$::hvcheck::bad"
        }
        close $f
        puts "HOP_PREFLIGHT_STATUS=$stage"
    }
    proc run {} {
        variable root;variable out;variable validated;variable generated;variable saved
        if {[llength [get_projects -quiet]]!=1} {error "Open PVHop project first"}
        set dir [file normalize [get_property DIRECTORY [current_project]]]
        if {![string equal -nocase $dir [file normalize {D:/PVHop}]]} {error "Expected PVHop, not checkpoint"}
        if {[get_property PART [current_project]] ne "xc7z020clg484-1"} {error "Wrong FPGA part"}
        set bd [get_files -quiet */design_1.bd]
        if {[llength $bd]!=1 || [llength [get_bd_designs -quiet design_1]]!=1} {error "Open current design_1 first"}
        current_bd_instance /
        set out [file join $root reports hop_v3_integration_20261125 "gui_preflight_[clock seconds]_[pid]"]
        file mkdir $out
        set f [open [file join $root reports hop_v3_integration_20261125 gui_preflight_latest.txt] w]
        puts $f $out;close $f
        set validated 0;set generated 0;set saved 0
        record STARTED
        file copy $bd [file join $out design_before.bd.snapshot]
        file copy [file join $dir pvhop.xpr] [file join $out project_before.xpr.snapshot]
        # Check the registered imported source contents against tested canonical RTL.
        foreach name {aes_ccm_stream_wrapper_v3 hop_test_observer} {
            set imported [get_files -all -quiet *${name}.v]
            if {[llength $imported]!=1} {error "Expected one registered source for $name"}
            set f [open $imported r];set actual [read $f];close $f
            set f [open [file join $root rtl ${name}.v] r];set expected [read $f];close $f
            if {$actual ne $expected} {error "Imported $name differs from tested RTL; no automatic refresh"}
        }
        set ila [get_bd_cells -quiet hop_ila_src]
        if {[llength $ila]!=1 || [get_property CONFIG.C_NUM_OF_PROBES $ila]!=3} {error "Expected existing 3-probe source ILA"}
        set f [open [file join $out ila_before.txt] w]
        foreach n {0 1 2} {puts $f "probe${n}=[get_property CONFIG.C_PROBE${n}_WIDTH $ila]"}
        close $f
        set_property -dict [list CONFIG.C_PROBE0_WIDTH 128 CONFIG.C_PROBE1_WIDTH 1 CONFIG.C_PROBE2_WIDTH 64] $ila
        set_param general.maxThreads 1
        record CHECKING
        uplevel #0 [list source [file join $root scripts check_hop_v3_current.tcl]]
        if {$::hvcheck::bad} {error "Structural checks failed; inspect HV_FAIL lines"}
        record VALIDATING
        validate_bd_design
        set validated 1
        # Validation/parameter propagation must not silently change probe widths.
        ::hvcheck::run
        if {$::hvcheck::bad} {error "Checks failed after validation"}
        save_bd_design
        set saved 1
        record GENERATING
        generate_target all $bd
        update_compile_order -fileset sources_1
        set generated 1
        ::hvcheck::run
        if {$::hvcheck::bad} {error "Checks failed after output product generation"}
        set ps7_count 0
        foreach f [get_files -all -quiet -filter {FILE_TYPE == XDC}] {
            if {[string match *processing_system7* $f]} {
                if {![file exists $f]} {error "Registered PS7 XDC missing: $f"}
                incr ps7_count
            }
        }
        if {!$ps7_count} {error "PS7 XDC not registered; do not launch synthesis"}
        foreach name {synth_1 impl_1} {
            if {[llength [get_runs -quiet $name]]!=1} {error "Missing run $name"}
            if {[string match *Running* [get_property STATUS [get_runs $name]]]} {error "Run already active: $name"}
        }
        set f [open [file join $out details.txt] w]
        puts $f "PROJECT=$dir/pvhop.xpr"
        puts $f "PS7_XDC_COUNT=$ps7_count"
        puts $f "SYNTH_STATUS=[get_property STATUS [get_runs synth_1]]"
        puts $f "IMPL_STATUS=[get_property STATUS [get_runs impl_1]]"
        puts $f "SCOPE=Ready to launch synthesis; new timing/DRC/board behavior unverified"
        close $f
        record READY_FOR_BUILD
    }
}
if {[catch {hvprep::run} message options]} {
    hvprep::record FAILED $message
    return -options $options $message
}
