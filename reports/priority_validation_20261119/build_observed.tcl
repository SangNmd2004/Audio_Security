# Build only the prepared observed clone, one heavy job at a time.
set root {D:/XilinxProjects/project_3}
set project [file join $root build security sg_hop_observed_20261119 sg_hop_observed.xpr]
set export [file join $root reports priority_validation_20261119 observed_export]
if {[file exists $export]} {error "Export already exists; preserve prior build"}
file mkdir $export
set_param general.maxThreads 1
open_project $project
launch_runs synth_1 -jobs 1
wait_on_run synth_1
if {![string match {*Complete*} [get_property STATUS [get_runs synth_1]]]} {error "Observed synthesis failed"}
launch_runs impl_1 -to_step write_bitstream -jobs 1
wait_on_run impl_1
set run [get_runs impl_1]
if {![string match {*Complete*} [get_property STATUS $run]] || [get_property NEEDS_REFRESH $run]} {error "Observed implementation incomplete or stale"}
set fh [open "$export/timing_summary.txt" w]
foreach p {STATUS NEEDS_REFRESH STATS.WNS STATS.TNS STATS.WHS STATS.THS STATS.TPWS} {puts $fh "$p=[get_property $p $run]"}
close $fh
if {[get_property STATS.WNS $run]<0 || [get_property STATS.WHS $run]<0 || [get_property STATS.TNS $run]!=0 || [get_property STATS.THS $run]!=0} {error "Observed timing failed; do not program"}
open_run impl_1
write_debug_probes -force "$export/observed_sg.ltx"
write_hw_platform -fixed -include_bit -force -file "$export/observed_sg.xsa"
close_project
puts "PV_OBSERVED_BIT_XSA_LTX_EXPORTED $export"
exit 0
