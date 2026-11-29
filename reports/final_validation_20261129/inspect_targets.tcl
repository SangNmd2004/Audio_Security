connect -url tcp:127.0.0.1:3121
foreach t [targets -target-properties] {puts "TARGET_NAME=[dict get $t name];ID=[dict get $t target_id]"}
puts "APU_COUNT=[llength [targets -target-properties -filter {name =~ "APU*"}]]"
puts "ARM0_COUNT=[llength [targets -target-properties -filter {name =~ "ARM*#0"}]]"
disconnect
