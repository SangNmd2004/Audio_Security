if {[catch {
connect -url tcp:127.0.0.1:3121
if {[llength [targets -target-properties -filter {name =~ "APU*"}]]!=1} {error "Expected one APU"}
targets -set -nocase -filter {name =~ "APU*"}
rst -system
after 1000
targets -set -nocase -filter {name =~ "ARM*#1"}
catch {stop}
targets -set -nocase -filter {name =~ "ARM*#0"}
catch {stop}
fpga -file {D:/XilinxProjects/project_3/reports/dds_matched_board_20261126/bench.bit}
source {D:/XilinxProjects/project_3/reports/dds_matched_board_20261126/ps7_init.tcl}
ps7_init
ps7_post_config
puts "PAPER_FIXTURE_PROGRAMMED"
disconnect
} msg]} {puts "PAPER_PROGRAM_ERROR=$msg";exit 1}
exit 0
