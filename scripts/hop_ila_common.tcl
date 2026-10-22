proc hop_find_ila {side} {
    set found {}
    foreach ila [get_hw_ilas -of_objects [current_hw_device]] {
        if {[string match *hop_ila_${side}/* [get_property CELL_NAME $ila]] ||
            [string match */hop_ila_${side} [get_property CELL_NAME $ila]]} { lappend found $ila }
    }
    if {[llength $found]!=1} { error "Expected one hop_ila_$side. Load the matching diagnostic bitstream AND LTX. Found: $found" }
    return [lindex $found 0]
}
proc hop_probe_width {probe} {
    # hw_probe uses PROBE_PORT_BIT_COUNT, not the RTL/debug-port WIDTH property.
    set bits unavailable
    if {[catch {get_property PROBE_PORT_BIT_COUNT $probe} bits] ||
        ![string is integer -strict $bits] || $bits < 1} {
        error "Invalid PROBE_PORT_BIT_COUNT for $probe: $bits. Check the matching LTX and hw_probe properties."
    }
    return $bits
}
proc hop_event_probe {ila} {
    set found {}
    foreach p [get_hw_probes -of_objects $ila] {
        # LTX may expose constants, record bits and 32 event replicas as 1-bit
        # logical probes. Use the dedicated physical port/bit, never net names.
        set port [get_property PROBE_PORT $p]
        if {![string is integer -strict $port]} {error "Invalid PROBE_PORT for $p: $port"}
        if {$port!=1} {continue}
        if {[hop_probe_width $p]!=1} {continue}
        set bit [get_property PROBE_PORT_BITS $p]
        if {[string is integer -strict $bit] && $bit==0} {lappend found $p}
    }
    if {[llength $found]!=1} {
        error "Expected exactly one one-bit event probe at physical probe1 bit0 in $ila; found: $found. Check LTX port/bit mapping."
    }
    return [lindex $found 0]
}
