if {[catch {
connect -url tcp:127.0.0.1:3121
if {[llength [targets -target-properties -filter {name =~ "APU*"}]]!=1} {error "Expected exactly one APU"}
targets -set -nocase -filter {name =~ "APU*"}
rst -system
after 1000
targets -set -nocase -filter {name =~ "ARM*#0"}
catch {stop}
fpga -file {D:/XilinxProjects/project_3/build/security/streaming_hardened_deploy_20261118_171742/rekey_v3.bit}
uplevel #0 [list source {D:/XilinxProjects/project_3/build/security/streaming_hardened_deploy_20261118_171742/ps7_init.tcl}]
ps7_init
ps7_post_config
rst -processor
bpremove -all
configparams force-mem-access 1
foreach address {0x40020000 0x40030000 0x4004000c} expected {53454333 53454333 41443132} {
 set value [mrd $address 1]
 puts "V3_REGISTER $value"
 if {![regexp [format {:\s+%s} $expected] $value]} {error "ID mismatch at $address"}
}
set sg_value [mrd 0x40000004 1]
if {![regexp {:\s+([0-9a-fA-F]+)} $sg_value unused hex]} {error "Cannot read DMA SG capability"}
scan $hex %x sg_status
if {!($sg_status & 8)} {error "SG hardware required; refuse Simple bit"}
puts "SG_HARDWARE_VERIFIED"
configparams force-mem-access 0
dow {D:/XilinxProjects/project_3/build/security/streaming_hardened_deploy_20261118_171742/rekey_v3.elf}
con
after 1000
puts "V3_PROGRAM_PASS"
disconnect

} message]} {puts "V3_PROGRAM_ERROR=$message";exit 1}
exit 0
