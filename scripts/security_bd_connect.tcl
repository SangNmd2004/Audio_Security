# Connect a source pin to sinks only when needed. Vivado 2020.2 reports an
# error if every requested pin already belongs to the same net.
proc security_connect_pins {source_path args} {
    set source [get_bd_pins $source_path]
    if {[llength $source] != 1} { error "Expected one source pin: $source_path" }
    set source_net [get_bd_nets -quiet -of_objects $source]
    foreach sink_path $args {
        set sink [get_bd_pins $sink_path]
        if {[llength $sink] != 1} { error "Expected one sink pin: $sink_path" }
        set sink_net [get_bd_nets -quiet -of_objects $sink]
        if {[llength $source_net] && $source_net eq $sink_net} {
            puts "SECURITY_CONNECT_SKIP: $sink_path already on $source_net"
            continue
        }
        if {[llength $sink_net]} {
            error "Refusing to move $sink_path from $sink_net to $source_net"
        }
        connect_bd_net $source $sink
        set source_net [get_bd_nets -quiet -of_objects $source]
    }
}
