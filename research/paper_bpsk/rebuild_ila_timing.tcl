# Run by the user in the GUI after opening D:/FHBpsk_20261126/fhbpsk.xpr.
# Does not modify/rebuild RTL or program the board. Relaunches implementation.
set expected [string tolower [file normalize D:/FHBpsk_20261126]]
if {[llength [get_projects -quiet]]!=1} {error "Open the FHBpsk project first"}
set actual [string tolower [file normalize [get_property DIRECTORY [current_project]]]]
if {$actual ne $expected} {error "Wrong project: $actual"}
set synth [get_runs synth_1]
set impl [get_runs impl_1]
if {![string match *Complete* [get_property STATUS $synth]]} {error "Completed synthesis required"}
set status [get_property STATUS $impl]
if {[string match *Running* $status] || [string match *Queued* $status]} {error "Implementation already active"}
set_param general.maxThreads 1
set_property STRATEGY Performance_ExplorePostRoutePhysOpt $impl
if {[get_property STRATEGY $impl] ne "Performance_ExplorePostRoutePhysOpt"} {error "Strategy change failed"}
puts "STRATEGY=[get_property STRATEGY $impl]"
puts "Purpose: close ILA XSDB register-read mux paths; production/BPSK RTL unchanged."
reset_run impl_1
launch_runs impl_1 -to_step write_bitstream -jobs 1
puts "MANUAL_BUILD_LAUNCHED jobs=1; recheck timing before board programming."
