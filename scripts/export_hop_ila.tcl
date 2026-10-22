# Run only when BOTH ILA buffers show Full. No re-arming or FPGA programming.
set hop_export_root [file normalize [file join [file dirname [info script]] ..]]
source [file join $hop_export_root scripts hop_ila_common.tcl]
set hop_capture_dir [file join $hop_export_root build security hop_captures [clock format [clock seconds] -format %Y%m%d_%H%M%S]_[clock clicks]]
file mkdir $hop_capture_dir
set hop_export_ilas [list [hop_find_ila src] [hop_find_ila dst]]
# Vivado timeout is in MINUTES: 0.25 = 15 seconds, never an unbounded wait.
wait_on_hw_ila -timeout 0.25 $hop_export_ilas
foreach side {src dst} {
    set ila [hop_find_ila $side]
    set data [upload_hw_ila_data $ila]
    write_hw_ila_data -csv_file [file join $hop_capture_dir ${side}.csv] $data
    write_hw_ila_data [file join $hop_capture_dir ${side}.ila] $data
}
puts "HOP_CAPTURE_EXPORTED: $hop_capture_dir"
