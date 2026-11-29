# Read-only probe. Do not reset, halt, program, or start DMA.
connect -url tcp:127.0.0.1:3121
set final_targets [targets -target-properties -filter {name =~ "ARM*#0"}]
if {[llength $final_targets] != 1} {error "Expected exactly one ARM core0"}
puts "FINAL_TARGET=$final_targets"
targets -set -nocase -filter {name =~ "ARM*#0"}
configparams force-mem-access 1
foreach final_address {0x40000004 0x40000034} {
    if {[catch {mrd $final_address 1} final_value]} {
        puts "FINAL_DMA_UNREADABLE=$final_address"
    } else {
        puts "FINAL_DMA_STATUS=$final_value"
    }
}
configparams force-mem-access 0
disconnect
