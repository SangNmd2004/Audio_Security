# Source in the selected project. Sets options only; never launches a run.
set hop_timing_root [file normalize [file join [file dirname [info script]] ..]]
set hop_timing_expected [file join $hop_timing_root build security zc702_trng]
if {![llength [get_projects -quiet]]} {error "Open build/security/zc702_trng/zc702_trng.xpr first"}
if {![string equal -nocase [file normalize [get_property DIRECTORY [current_project]]] $hop_timing_expected]} {
    error "Use the SD PASS project: $hop_timing_expected/zc702_trng.xpr"
}
set hop_timing_run [get_runs -quiet impl_1]
if {[llength $hop_timing_run]!=1} {error "Expected implementation run impl_1"}
proc hop_timing_paths {} {
    if {![llength [get_designs -quiet]]} {error "Open Implemented Design before querying paths"}
    foreach path [get_timing_paths -delay_type max -max_paths 10 -nworst 1] {
        puts "SETUP slack=[get_property SLACK $path] ns | [get_property STARTPOINT_PIN $path] -> [get_property ENDPOINT_PIN $path]"
    }
    foreach path [get_timing_paths -delay_type min -max_paths 1 -nworst 1] {
        puts "HOLD slack=[get_property SLACK $path] ns | [get_property STARTPOINT_PIN $path] -> [get_property ENDPOINT_PIN $path]"
    }
}
if {[llength [get_designs -quiet]]} {hop_timing_paths}
set_param general.maxThreads 1
set_property STEPS.PHYS_OPT_DESIGN.IS_ENABLED true $hop_timing_run
set_property STEPS.PHYS_OPT_DESIGN.ARGS.DIRECTIVE AggressiveFanoutOpt $hop_timing_run
set_property STEPS.POST_ROUTE_PHYS_OPT_DESIGN.IS_ENABLED true $hop_timing_run
set_property STEPS.POST_ROUTE_PHYS_OPT_DESIGN.ARGS.DIRECTIVE AggressiveExplore $hop_timing_run
puts "HOP_TIMING_OPTIONS_READY: pre-route AggressiveFanoutOpt, post-route AggressiveExplore, maxThreads=1. No run launched."
puts {NEXT_AFTER_RESET: launch_runs impl_1 -to_step {phys_opt_design (Post-Route)} -jobs 1}
