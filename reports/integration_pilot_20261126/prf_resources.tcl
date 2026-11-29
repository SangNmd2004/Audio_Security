set_param general.maxThreads 1
open_project -read_only D:/PVHop/pvhop.xpr
set run [get_runs impl_1]
if {![string match *write_bitstream*Complete* [get_property STATUS $run]]} {error "Production run not complete"}
set file [file join [get_property DIRECTORY $run] design_1_wrapper.bit]
set copy D:/XilinxProjects/project_3/reports/integration_pilot_20261126/production_candidate.bit
file copy $file $copy
set output [exec certutil -hashfile $copy SHA256]
set match 0
foreach line [split $output \n] {
 if {[string tolower [string trim $line]] eq "046b2ea1632202718acf1f06eee7cac03d1f332323aeab10f9fb0cc2c06ff42d"} {set match 1}
}
if {!$match} {error "Current production project bit differs from pilot bundle; do not attribute resources"}
open_run impl_1
set n 0
set counts [dict create LUT 0 FF 0 RAMB18 0 RAMB36 0 DSP 0]
foreach c [get_cells -hier -quiet] {
 set name [get_property NAME $c]
 if {![regexp {(^|/)hop_core/} $name]} {continue}
 incr n
 set ref [get_property REF_NAME $c]
 foreach {key pattern} {LUT {LUT[1-6]*} FF {FD*} RAMB18 {RAMB18*} RAMB36 {RAMB36*} DSP {DSP48*}} {
  if {[string match $pattern $ref]} {dict incr counts $key}
 }
}
set f [open D:/XilinxProjects/project_3/reports/integration_pilot_20261126/prf_resource_counts.tsv w]
puts $f "scope\tAES PRF hop_core hierarchy only; excludes scheduler/CDC/KDF"
puts $f "bit_match\ttrue\nmatched_cells\t$n"
foreach k [dict keys $counts] {puts $f "$k\t[dict get $counts $k]"}
close $f
if {$n==0} {error "No identifiable PRF hierarchy; no zero-resource claim"}
puts "PRF_RESOURCE_COUNTS_READY; not a causal bypass experiment"
close_project
