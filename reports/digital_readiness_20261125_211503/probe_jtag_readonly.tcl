if {[catch {
connect -url tcp:127.0.0.1:3121
puts "READONLY_TARGETS_BEGIN"
puts [targets]
puts "READONLY_TARGETS_END"
disconnect
} msg]} {puts "PROBE_ERROR=$msg";exit 1}
exit 0
