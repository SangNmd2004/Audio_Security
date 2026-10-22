# Hardware Manager, after diagnostic ELF prints READY, before pressing G.
# Does not program FPGA or launch firmware.
source [file join [file dirname [info script]] hop_ila_common.tcl]
set hop_ilas {}
foreach side {src dst} {
    set ila [hop_find_ila $side]
    set_property CONTROL.DATA_DEPTH 1024 $ila
    set_property CONTROL.TRIGGER_POSITION 0 $ila
    set_property CONTROL.CAPTURE_MODE BASIC $ila
    set_property CONTROL.CAPTURE_CONDITION AND $ila
    set_property CONTROL.TRIGGER_CONDITION AND $ila
    foreach p [get_hw_probes -of_objects $ila] {
        set width [hop_probe_width $p]
        set all_x "eq${width}'b[string repeat X $width]"
        set_property TRIGGER_COMPARE_VALUE $all_x $p
        set_property CAPTURE_COMPARE_VALUE $all_x $p
    }
    set event [hop_event_probe $ila]
    set_property TRIGGER_COMPARE_VALUE "eq1'b1" $event
    set_property CAPTURE_COMPARE_VALUE "eq1'b1" $event
    lappend hop_ilas $ila
}
run_hw_ila $hop_ilas
puts "HOP_ILAS_ARMED: now press G in diagnostic UART. Wait for both ILA buffers to fill; then export_hop_ila.tcl."
