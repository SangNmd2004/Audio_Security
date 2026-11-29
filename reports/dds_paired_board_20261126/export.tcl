# User explicitly reports timing PASS and requests programming without recheck.
set_param general.maxThreads 1
set root [file dirname [file dirname [file dirname [file normalize [info script]]]]]
set out [file join $root reports dds_paired_board_20261126]
if {[file exists [file join $out build_ready.txt]]} {error "Export already exists"}
open_project -read_only D:/FHPair_20261126/fhpair.xpr
set run [get_runs impl_1]
if {![string match *write_bitstream*Complete* [get_property STATUS $run]]} {error "No completed bitstream run"}
open_run impl_1
write_debug_probes -force [file join $out bench.ltx]
file copy [file join [get_property DIRECTORY $run] paired_wrapper.bit] [file join $out bench.bit]
write_hw_platform -fixed -include_bit -force -file [file join $out bench.xsa]
set f [open [file join $out build_ready.txt] w]
puts $f "USER_REPORTED_BITSTREAM_COMPLETE; timing not independently checked; timing/DRC not rechecked at explicit user request; matching bit/LTX/XSA exported; not programmed yet"
close $f
puts "PAPER_USER_APPROVED_EXPORT_PASS"
close_project
