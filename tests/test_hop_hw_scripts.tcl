# Hardware API contract mocks only. Does not connect to or program a board.
set test_root [file normalize [file join [file dirname [info script]] ..]]
proc current_hw_device {args} { return dev0 }
proc get_hw_ilas {args} { return {src_ila dst_ila dds_ila} }
proc get_hw_probes {args} {
    switch [lindex $args end] {
        src_ila {
            set probes {src_record src_event src_const0 src_embedded_event}
            for {set bit 1} {$bit<32} {incr bit} {lappend probes src_event_alias_$bit}
            if {[info exists ::extra_event] && $::extra_event} {lappend probes src_extra_event}
            return $probes
        }
        dst_ila { return {dst_record dst_event dst_const0 dst_embedded_event} }
        dds_ila { return {dds_data dds_ftw} }
    }
    error "Unknown mock ILA"
}
proc get_property {key object} {
    if {$key eq "PART"} {return xc7z020}
    if {$key eq "CONTROL.CAPTURE_MODE" && $object eq "dds_ila"} {
        if {[info exists ::dds_mode]} {return $::dds_mode}
        return ALWAYS
    }
    if {$key eq "CELL_NAME"} {
        switch $object {
            src_ila {return design_1_i/hop_ila_src/inst/ila_core_inst}
            dst_ila {return design_1_i/hop_ila_dst/inst/ila_core_inst}
            dds_ila {return design_1_i/system_ila_1/inst/ila_core_inst}
        }
    }
    if {$key eq "WIDTH"} {error "WIDTH is not an ILA hw_probe property"}
    if {$key eq "PROBE_PORT"} {
        if {$object in {src_event dst_event src_extra_event} ||
            [string match src_event_alias_* $object] || $object eq "dds_ftw"} {return 1}
        if {[string match *_const0 $object]} {return 2}
        return 0
    }
    if {$key eq "PROBE_PORT_BITS"} {
        if {[regexp {src_event_alias_([0-9]+)$} $object -> bit]} {return $bit}
        if {[info exists ::event_bit] && $object in {src_event dst_event}} {return $::event_bit}
        return 0
    }
    if {$key eq "PROBE_PORT_BIT_COUNT"} {
        if {[string match *_event* $object]} {
            if {[info exists ::event_width]} {return $::event_width}
            return 1
        }
        if {[string match *_const0 $object]} {return 1}
        if {[string match *_record $object]} {return 128}
        if {$object eq "dds_data"} {return 16}
        return 32
    }
    error "Unsupported property $key"
}
proc set_property {key value object} {
    if {$key eq "CONTROL.CAPTURE_MODE" && $object eq "dds_ila" &&
        (![info exists ::dds_mode_writable] || !$::dds_mode_writable)} {
        error "hw_ila CONTROL.CAPTURE_MODE is read-only"
    }
    if {$key eq "CONTROL.CAPTURE_MODE" && $object eq "dds_ila"} {set ::dds_mode $value}
    set ::settings($object,$key) $value
}
proc run_hw_ila {objects} {
    foreach object $objects {
        if {$object ne "dds_ila"} {
            set p [hop_event_probe $object]
            if {[get_property PROBE_PORT $p]!=1 || [get_property PROBE_PORT_BITS $p]!=0} {
                error "Must select dedicated probe1 bit0, not a record bit or event replica"
            }
            if {$::settings($p,CAPTURE_COMPARE_VALUE) ne "eq1'b1"} {error "Missing capture qualifier"}
            if {$::settings($object,CONTROL.TRIGGER_POSITION)!=0} {error "Missing first-event trigger position"}
        }
    }
}
proc wait_on_hw_ila {args} {
    if {[info exists ::wait_fail] && $::wait_fail} {error "Mock capture timeout"}
    if {[lindex $args 0] ne "-timeout" || [lindex $args 1]!=0.25} { error "Unexpected/unbounded wait" }
}
proc upload_hw_ila_data {object} {return data_$object}
proc write_hw_ila_data {args} {
    set path [lindex $args end-1]
    file mkdir [file dirname $path]
    set out [open $path w]; puts $out MOCK_ONLY; close $out
    set out [open [file join [file dirname $path] MOCK_ONLY.txt] w]
    puts $out "Synthetic Hardware Manager contract test, not board evidence"; close $out
    return $path
}
source [file join $test_root scripts arm_hop_ila.tcl]
if {$::settings(src_record,TRIGGER_COMPARE_VALUE) ne "eq128'b[string repeat X 128]"} {
    error "Record comparator width must use PROBE_PORT_BIT_COUNT"
}
if {$::settings(dst_record,CAPTURE_COMPARE_VALUE) ne "eq128'b[string repeat X 128]"} {
    error "Record capture width must be 128"
}
set ::extra_event 1
if {![catch {source [file join $test_root scripts arm_hop_ila.tcl]} message] ||
    ![string match {*exactly one one-bit event probe*} $message]} {
    error "Ambiguous event probes must be rejected: $message"
}
set ::extra_event 0
set ::event_bit 1
if {![catch {source [file join $test_root scripts arm_hop_ila.tcl]} message] ||
    ![string match {*exactly one one-bit event probe*} $message]} {error "Missing bit0 must fail"}
unset ::event_bit
foreach {width expected} {{} {*Invalid*PROBE_PORT_BIT_COUNT*} 0 {*Invalid*PROBE_PORT_BIT_COUNT*} 
                         invalid {*Invalid*PROBE_PORT_BIT_COUNT*} 2 {*exactly one one-bit event probe*}} {
    set ::event_width $width
    if {![catch {source [file join $test_root scripts arm_hop_ila.tcl]} message] ||
        ![string match $expected $message]} {error "Invalid/missing event width accepted: $message"}
}
unset ::event_width
source [file join $test_root scripts arm_hop_ila.tcl]
source [file join $test_root scripts export_hop_ila.tcl]
source [file join $test_root scripts capture_dds_ila.tcl]
set ::dds_mode BASIC; set ::dds_mode_writable 1
source [file join $test_root scripts capture_dds_ila.tcl]
if {$::dds_mode ne "ALWAYS"} {error "Writable BASIC must switch to ALWAYS"}
set ::dds_mode BASIC; set ::dds_mode_writable 0
if {![catch {source [file join $test_root scripts capture_dds_ila.tcl]} message] ||
    ![string match {*read-only*} $message]} {error "Read-only BASIC must fail"}
set ::dds_mode ALWAYS
if {$::settings(dds_data,TRIGGER_COMPARE_VALUE) ne "eq16'b[string repeat X 16]" ||
    $::settings(dds_ftw,TRIGGER_COMPARE_VALUE) ne "eq32'b[string repeat X 32]"} {
    error "DDS trigger comparator widths must use hw_probe metadata"
}
proc open_hw_manager {} {}
proc get_hw_servers {args} {return {}}
proc connect_hw_server {args} {}
proc get_hw_targets {args} {return target0}
proc current_hw_target {args} {return target0}
proc open_hw_target {args} {}
proc get_hw_devices {args} {return $::mock_devices}
proc refresh_hw_device {args} {}
proc program_hw_devices {args} {error "Programming is forbidden in capture scripts"}
if {[llength [info commands exit]]} {rename exit saved_exit}
proc exit {code} {set ::auto_exit $code}
set ::mock_devices {dev0}
set ::env(HOP_AUTO_RUN) 1
set ::env(HOP_AUTO_OUTPUT) [file join $test_root build security hop_auto_mock_[clock clicks]]
file mkdir $::env(HOP_AUTO_OUTPUT)
set ::env(HOP_AUTO_LTX) [file join $::env(HOP_AUTO_OUTPUT) mock.ltx]
set out [open $::env(HOP_AUTO_LTX) w]; puts $out MOCK_ONLY; close $out
set ::env(HOP_AUTO_DDS) 2
source [file join $test_root scripts capture_hop_auto.tcl]
if {$::auto_exit!=0} {error "Automatic capture failed"}
foreach name {src.csv dst.csv src.ila dst.ila dds_1.csv dds_2.csv capture_status.txt} {
    if {![file exists [file join $::env(HOP_AUTO_OUTPUT) $name]]} {error "Missing $name"}
}
set ::env(HOP_AUTO_OUTPUT) [file join $test_root build security hop_auto_ambiguous_mock_[clock clicks]]
set ::mock_devices {dev0 dev1}
source [file join $test_root scripts capture_hop_auto.tcl]
if {$::auto_exit!=1} {error "Ambiguous device must be rejected"}
set ::env(HOP_AUTO_OUTPUT) [file join $test_root build security hop_auto_timeout_mock_[clock clicks]]
set ::mock_devices {dev0}; set ::wait_fail 1
source [file join $test_root scripts capture_hop_auto.tcl]
if {$::auto_exit!=1} {error "Capture timeout must fail"}
puts HOP_HW_SCRIPT_MOCK_PASS
