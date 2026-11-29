connect -url tcp:127.0.0.1:3121
puts "JTAG_TARGETS=[jtag targets]"
catch {jtag targets -set -filter {name =~ "xc7z020*"}}
if {[catch {jtag frequency 1000000} why]} {puts "FREQUENCY_CHANGE_ERROR=$why"} else {puts "JTAG_FREQUENCY_1MHZ"}
disconnect
connect -url tcp:127.0.0.1:3121
foreach t [targets -target-properties] {puts "TARGET_NAME=[dict get $t name]"}
disconnect
