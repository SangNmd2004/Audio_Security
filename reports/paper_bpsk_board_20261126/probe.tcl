connect -url tcp:127.0.0.1:3121
puts "JTAG_TARGETS_BEGIN"
puts [targets]
puts "JTAG_TARGETS_END"
disconnect
exit
