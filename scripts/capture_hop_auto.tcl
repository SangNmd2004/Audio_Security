# Batch backend for run_hop_capture.py. Never program FPGA or start firmware.
if {![info exists ::env(HOP_AUTO_RUN)] || $::env(HOP_AUTO_RUN) ne "1"} {
    error "Launch through python scripts/run_hop_capture.py"
}
set hop_auto_root [file normalize [file join [file dirname [info script]] ..]]
proc hop_auto_capture {root} {
    set output $::env(HOP_AUTO_OUTPUT)
    set ltx $::env(HOP_AUTO_LTX)
    if {![file isfile $ltx]} {error "Missing matching LTX: $ltx"}
    open_hw_manager
    if {![llength [get_hw_servers -quiet]]} {
        set url localhost:3121
        if {[info exists ::env(HOP_AUTO_HW_URL)]} {set url $::env(HOP_AUTO_HW_URL)}
        connect_hw_server -url $url
    }
    set targets [get_hw_targets -quiet]
    if {[info exists ::env(HOP_AUTO_TARGET)] && $::env(HOP_AUTO_TARGET) ne ""} {
        set selected {}
        foreach target $targets {
            if {$target eq $::env(HOP_AUTO_TARGET)} {lappend selected $target}
        }
        set targets $selected
    }
    if {[llength $targets]!=1} {error "Expected one hardware target; specify --target if needed"}
    current_hw_target [lindex $targets 0]
    open_hw_target
    set devices {}
    foreach device [get_hw_devices -quiet] {
        if {[info exists ::env(HOP_AUTO_DEVICE)] && $::env(HOP_AUTO_DEVICE) ne ""} {
            if {$device eq $::env(HOP_AUTO_DEVICE)} {lappend devices $device}
        } elseif {[string match xc7z020* [get_property PART $device]]} {
            lappend devices $device
        }
    }
    if {[llength $devices]!=1} {error "Expected one Zynq-7020 device; specify --device if needed"}
    set device [lindex $devices 0]
    current_hw_device $device
    set_property PROBES.FILE $ltx $device
    refresh_hw_device $device
    source [file join $root scripts arm_hop_ila.tcl]
    puts HOP_AUTO_ARMED
    flush stdout
    source [file join $root scripts export_hop_ila.tcl]
    foreach side {src dst} {
        foreach ext {csv ila} {
            file copy [file join $hop_capture_dir ${side}.${ext}] [file join $output ${side}.${ext}]
        }
    }
    puts HOP_AUTO_HOPS_EXPORTED
    flush stdout
    set attempts 0
    if {[info exists ::env(HOP_AUTO_DDS)]} {set attempts $::env(HOP_AUTO_DDS)}
    if {![string is integer -strict $attempts] || $attempts<0 || $attempts>5} {
        error "DDS capture attempts must be 0..5"
    }
    for {set attempt 1} {$attempt<=$attempts} {incr attempt} {
        source [file join $root scripts capture_dds_ila.tcl]
        file copy [file join $dds_capture_dir dds.csv] [file join $output dds_${attempt}.csv]
    }
}
file mkdir $::env(HOP_AUTO_OUTPUT)
set hop_auto_status [open [file join $::env(HOP_AUTO_OUTPUT) capture_status.txt] w]
if {[catch {hop_auto_capture $hop_auto_root} hop_auto_error]} {
    puts $hop_auto_status "FAIL: $hop_auto_error"
    close $hop_auto_status
    puts "HOP_AUTO_ERROR=[string map [list \n { } \r { }] $hop_auto_error]"
    flush stdout
    exit 1
} else {
    puts $hop_auto_status COMPLETE
    close $hop_auto_status
    puts HOP_AUTO_COMPLETE
    flush stdout
    exit 0
}
