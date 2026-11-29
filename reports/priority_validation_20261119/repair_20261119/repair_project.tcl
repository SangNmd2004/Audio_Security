set root {D:/XilinxProjects/project_3}
set out [file join $root reports priority_validation_20261119 repair_20261119]
set fh [open "$out/repair_result.txt" w]
proc emit {s} {global fh;puts $fh $s;flush $fh;puts $s}
set_param general.maxThreads 1
if {[catch {
open_project [file join $root build security sg_hop_observed_20261119 sg_hop_observed.xpr]
foreach run [get_runs] {emit "PV_BEFORE_RUN $run STATUS=[get_property STATUS $run]"}
set before_missing 0
foreach f [get_files -all -quiet -filter {FILE_TYPE == XDC && USED_IN_SYNTHESIS == 1}] {
 if {![file exists $f]} {incr before_missing;emit "PV_BEFORE_MISSING_XDC $f"}
}
emit "PV_BEFORE_MISSING_COUNT=$before_missing"
source "$out/refresh_observed_products.tcl"
set bd [get_files -quiet */design_1.bd]
open_bd_design $bd
if {[get_property CONFIG.c_include_sg [get_bd_cells axi_dma_0]]!=1 || [get_property CONFIG.c_sg_include_stscntrl_strm [get_bd_cells axi_dma_0]]!=0} {error "SG config changed"}
foreach n {0 1} expected {20 200} {
 if {[get_property CONFIG.PCW_FPGA${n}_PERIPHERAL_FREQMHZ [get_bd_cells processing_system7_0]]!=$expected} {error "Clock profile changed"}
}
foreach side {src dst} {if {[llength [get_bd_cells -quiet hop_ila_$side]]!=1} {error "Observer ILA missing"}}
validate_bd_design
set count 0
foreach f [get_files -all -quiet -filter {FILE_TYPE == XDC && USED_IN_SYNTHESIS == 1}] {
 incr count
 if {![file exists $f]} {error "Preflight missing $f"}
 if {[string match *processing_system7* $f]} {emit "PV_VERIFIED_PS7_XDC $f"}
}
emit "PV_VERIFIED_SYNTH_XDC_COUNT=$count"
emit "PV_REPAIR_PASS: XDC present, clocks20/200, SG configuration and observers preserved"
close_project
} message]} {emit "PV_REPAIR_FAIL=$message";catch {close_project};close $fh;exit 1}
close $fh
exit 0
