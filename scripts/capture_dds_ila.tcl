# Optional continuous DDS waveform capture using the EXISTING system_ila_1.
# Use mode1, after G, so a 1024-cycle window is short relative to hop dwell.
set dds_root [file normalize [file join [file dirname [info script]] ..]]
source [file join $dds_root scripts hop_ila_common.tcl]
set dds_ila {}
foreach ila [get_hw_ilas -of_objects [current_hw_device]] {
    if {[string match *system_ila_1/* [get_property CELL_NAME $ila]]} { lappend dds_ila $ila }
}
if {[llength $dds_ila]!=1} { error "Expected the existing system_ila_1 DDS/FTW ILA" }
set_property CONTROL.DATA_DEPTH 1024 $dds_ila
set_property CONTROL.TRIGGER_POSITION 0 $dds_ila
# Legacy ILA without storage qualification can expose this as read-only ALWAYS.
if {[get_property CONTROL.CAPTURE_MODE $dds_ila] ne "ALWAYS"} {
    set_property CONTROL.CAPTURE_MODE ALWAYS $dds_ila
}
if {[get_property CONTROL.CAPTURE_MODE $dds_ila] ne "ALWAYS"} {
    error "DDS capture requires continuous ALWAYS mode"
}
set_property CONTROL.TRIGGER_CONDITION AND $dds_ila
foreach p [get_hw_probes -of_objects $dds_ila] {
    set width [hop_probe_width $p]
    set_property TRIGGER_COMPARE_VALUE "eq${width}'b[string repeat X $width]" $p
}
# All-X basic trigger is immediately true; no trigger_now syntax dependency.
run_hw_ila $dds_ila
wait_on_hw_ila -timeout 0.25 $dds_ila
set dds_capture_dir [file join $dds_root build security hop_captures dds_[clock format [clock seconds] -format %Y%m%d_%H%M%S]_[clock clicks]]
file mkdir $dds_capture_dir
write_hw_ila_data -csv_file [file join $dds_capture_dir dds.csv] [upload_hw_ila_data $dds_ila]
puts "DDS_CAPTURE_EXPORTED: $dds_capture_dir/dds.csv"
