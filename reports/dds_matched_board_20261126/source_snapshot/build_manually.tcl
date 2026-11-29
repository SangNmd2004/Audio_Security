# User runs in the GUI after opening D:/FHMatch_20261126/fhmatch.xpr.
if {[llength [get_projects -quiet]]!=1} {error "Open matched project first"}
set dir [string tolower [file normalize [get_property DIRECTORY [current_project]]]]
if {$dir ne "d:/fhmatch_20261126"} {error "Wrong project: $dir"}
if {[get_property STATUS [get_runs synth_1]] ne "Not started"} {error "Inspect existing run before relaunch"}
set_param general.maxThreads 1
set_property STRATEGY Performance_ExplorePostRoutePhysOpt [get_runs impl_1]
launch_runs synth_1 -jobs 1
wait_on_run synth_1
if {![string match *Complete* [get_property STATUS [get_runs synth_1]]]} {error "Matched synthesis failed"}
launch_runs impl_1 -to_step write_bitstream -jobs 1
puts "MATCHED_IMPLEMENTATION_LAUNCHED jobs=1; report bitstream/timing result before programming"
