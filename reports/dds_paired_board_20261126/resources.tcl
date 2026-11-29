set_param general.maxThreads 1
open_project -read_only D:/FHPair_20261126/fhpair.xpr
open_run impl_1
set f [open D:/XilinxProjects/project_3/reports/dds_paired_board_20261126/resource_counts.tsv w]
puts $f "scope\tLUT\tFF\tRAMB18\tRAMB36\tDSP\tCARRY4"
foreach scope {paper production_dds entire_fixture} {
 set counts [dict create LUT 0 FF 0 RAMB18 0 RAMB36 0 DSP 0 CARRY4 0]
 foreach c [get_cells -hier -quiet] {
  set name [get_property NAME $c]
  if {$scope eq "paper" && ![regexp {(^|/)paper/} $name]} {continue}
  if {$scope eq "production_dds" && ![regexp {(^|/)production_dds/} $name]} {continue}
  set ref [get_property REF_NAME $c]
  foreach {key pattern} {LUT {LUT[1-6]*} FF {FD*} RAMB18 {RAMB18*} RAMB36 {RAMB36*} DSP {DSP48*} CARRY4 {CARRY4}} {
   if {[string match $pattern $ref]} {dict incr counts $key}
  }
 }
 puts $f "$scope\t[dict get $counts LUT]\t[dict get $counts FF]\t[dict get $counts RAMB18]\t[dict get $counts RAMB36]\t[dict get $counts DSP]\t[dict get $counts CARRY4]"
}
close $f
puts "RESOURCE_COUNTS_READY; no timing analysis or build launched"
close_project
