# Metadata only, read-only project; no generation/synthesis or source changes.
set hi_out [lindex $argv 0]
file mkdir $hi_out
set hi_f [open [file join $hi_out ip_config.txt] w]
if {[catch {
    set_param general.maxThreads 1
    open_project -read_only {D:/PVHop/pvhop.xpr}
    open_bd_design [get_files -quiet */design_1.bd]
    foreach name {hop_ila_src hop_ila_dst} {
        set cell [get_bd_cells $name]
        puts $hi_f "CELL=$name VLNV=[get_property VLNV $cell]"
        foreach prop [list_property $cell] {
            if {[regexp {^CONFIG\..*(MONITOR|SLOT|NUM_OF_PROBES|PROBE[012]_WIDTH)} $prop]} {
                puts $hi_f "$name.$prop=[get_property $prop $cell]"
            }
        }
        foreach ip [get_ips -all -quiet *${name}*] {
            puts $hi_f "IP=$ip"
            foreach prop [list_property $ip] {
                if {[regexp {(MONITOR|SLOT|NUM_OF_PROBES|PROBE[012]_WIDTH|IS_LOCKED|GENERATE_SYNTH_CHECKPOINT)} $prop]} {
                    puts $hi_f "$ip.$prop=[get_property $prop $ip]"
                }
            }
        }
    }
    puts $hi_f "STATUS=PASS"
    close_project
} message]} {puts $hi_f "STATUS=FAILED\nERROR=$message"}
close $hi_f
exit 0
