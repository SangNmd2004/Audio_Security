# User runs this in GUI with D:/FHPair_20261126/fhpair.xpr open.
if {[llength [get_projects -quiet]]!=1} {error "Open paired project first"}
set actual [string tolower [file normalize [get_property DIRECTORY [current_project]]]]
if {$actual ne "d:/fhpair_20261126"} {error "Wrong project: $actual"}
if {[get_property STATUS [get_runs synth_1]] ne "Not started"} {error "Inspect existing run before relaunch"}
set_param general.maxThreads 1
set_property STRATEGY Performance_ExplorePostRoutePhysOpt [get_runs impl_1]
launch_runs synth_1 -jobs 1
wait_on_run synth_1
if {![string match *Complete* [get_property STATUS [get_runs synth_1]]]} {error "Paired synthesis failed"}
launch_runs impl_1 -to_step write_bitstream -jobs 1
puts "PAIRED_IMPLEMENTATION_LAUNCHED jobs=1; check timing before export/programming"
