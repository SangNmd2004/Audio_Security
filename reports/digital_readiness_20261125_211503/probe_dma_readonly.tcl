if {[catch {
connect -url tcp:127.0.0.1:3121
targets -set -filter {name =~ "APU*"}
foreach address {0x40000004 0x40000034 0x40020000 0x40030000} {puts "READONLY_MMIO $address [mrd $address 1]"}
disconnect
} msg]} {puts "PROBE_ERROR=$msg";exit 1}
exit 0
