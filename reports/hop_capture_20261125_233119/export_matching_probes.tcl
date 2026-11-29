set f [open {D:/XilinxProjects/project_3/reports/hop_capture_20261125_233119/probes_export_state.txt} w]
if {[catch {
 set_param general.maxThreads 1
 open_project -read_only {D:/PVHop/pvhop.xpr}
 open_run impl_1
 write_debug_probes -force {D:/XilinxProjects/project_3/reports/hop_capture_20261125_233119/actual_run.ltx}
 puts $f "STATUS=PROBES_EXPORTED"
 close_project
} message]} {puts $f "STATUS=FAILED\nERROR=$message"}
close $f
exit 0
