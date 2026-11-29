# Diagnostic: stop the RX DMA through its verified MMIO control register.
set out {D:/XilinxProjects/project_3/reports/priority_validation_20261119/dma_halt}
proc reg {addr} {set v [mrd $addr 1];if {![regexp {:\s+([0-9a-fA-F]+)} $v unused h]} {error "Cannot read register"};scan $h %x n;return $n}
if {[catch {
connect -url tcp:127.0.0.1:3121
targets -set -nocase -filter {name =~ "ARM*#0"}
configparams force-mem-access 1
set f [open "$out/injector_ready" w];puts $f ready;close $f
set until [expr {[clock milliseconds]+15000}]
while {![file exists "$out/inject_go"]} {if {[clock milliseconds]>$until} {error "No trigger"};after 10}
set before [reg 0x40000034]
puts [format {PV_DMA_BEFORE_RX_DMASR=%08x} $before]
if {$before & 3} {error "RX DMA not active; refuse late injection"}
mwr 0x40000030 0
set halted 0
for {set i 0} {$i<100} {incr i} {set after [reg 0x40000034];if {$after & 1} {set halted 1;break};after 10}
puts [format {PV_DMA_AFTER_RX_DMASR=%08x} $after]
if {!$halted} {error "RX halt not confirmed"}
puts "PV_DMA_HARDWARE_HALT_CONFIRMED"
configparams force-mem-access 0
disconnect
} message]} {puts "PV_DMA_INJECTION_ERROR=$message";exit 1}
exit 0
