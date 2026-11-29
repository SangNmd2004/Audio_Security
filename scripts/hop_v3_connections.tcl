# Freeze full path strings, never Vivado handles which die on module refresh.
proc hv_names {objects} {
    set result {}
    # NAME is only the leaf name for BD pins. Copy the full path into a plain
    # Tcl string via UTF-8 roundtrip so no live Vivado object handle is retained.
    foreach object $objects {
        lappend result [encoding convertfrom utf-8 [encoding convertto utf-8 $object]]
    }
    return [lsort -unique $result]
}
proc hv_snapshot_connections {cell} {
    set records {}
    foreach kind {scalar interface} {
        if {$kind eq "scalar"} {
            set pins get_bd_pins;set nets get_bd_nets;set ports get_bd_ports
        } else {
            set pins get_bd_intf_pins;set nets get_bd_intf_nets;set ports get_bd_intf_ports
        }
        foreach pin [$pins -quiet ${cell}/*] {
            set name [lindex [hv_names [list $pin]] 0]
            if {[file tail $name] in {hop_epoch_observed hop_slot_observed}} {continue}
            set net [$nets -quiet -of_objects $pin]
            if {![llength $net]} {continue}
            lappend records [list $kind $name [hv_names [$pins -quiet -of_objects $net]] [hv_names [$ports -quiet -of_objects $net]]]
        }
    }
    return $records
}
proc hv_assert_connections {records} {
    foreach record $records {
        lassign $record kind name peer_names port_names
        if {$kind eq "scalar"} {
            set pins get_bd_pins;set nets get_bd_nets;set ports get_bd_ports
        } else {
            set pins get_bd_intf_pins;set nets get_bd_intf_nets;set ports get_bd_intf_ports
        }
        set pin [$pins -quiet $name]
        if {[llength $pin]!=1} {error "Missing $kind pin $name after module refresh"}
        set net [$nets -quiet -of_objects $pin]
        if {[llength $net]!=1} {error "Unconnected $kind pin $name after module refresh"}
        set now [hv_names [$pins -quiet -of_objects $net]]
        foreach expected $peer_names {
            if {$expected ni $now} {error "Lost $kind endpoint $expected on $name"}
        }
        set now [hv_names [$ports -quiet -of_objects $net]]
        foreach expected $port_names {
            if {$expected ni $now} {error "Lost external $kind port $expected on $name"}
        }
    }
}
