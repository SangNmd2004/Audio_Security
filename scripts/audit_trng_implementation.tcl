# Read the existing routed checkpoint ONLY; no synthesis/implementation launch.
set root [file normalize [file join [file dirname [info script]] ..]]
set out [file join $root build security trng_audit]
file mkdir $out
set checkpoint [file join $root build security zc702_trng zc702_trng.runs impl_1 design_1_wrapper_routed.dcp]
open_checkpoint $checkpoint
set ro_scope {*security_trng_axi_0*raw_source*cells*source_cell*}
set source_cells [get_cells -hier -regexp -quiet {.*security_trng_axi_0.*raw_source.*source_cell$}]
set latches [get_cells -hier -quiet -filter {NAME =~ *security_trng_axi_0*raw_source*cells*source_cell* && REF_NAME =~ LD*}]
set samplers [get_cells -hier -quiet -filter {NAME =~ *security_trng_axi_0*raw_source*cells*source_cell*sync_reg* && IS_SEQUENTIAL == 1}]
set first [get_cells -hier -regexp -quiet {.*security_trng_axi_0.*raw_source.*source_cell.*sync_reg\[0\]}]
set f [open [file join $out cells.tsv] w]
puts $f "name\tref_name\tloc\tbel\tasync_reg\tdont_touch"
foreach cell [concat $source_cells $latches $samplers] {
    puts $f "[get_property NAME $cell]\t[get_property REF_NAME $cell]\t[get_property LOC $cell]\t[get_property BEL $cell]\t[get_property ASYNC_REG $cell]\t[get_property DONT_TOUCH $cell]"
}
close $f
set ro_nets [get_nets -hier -quiet -filter {NAME =~ *security_trng_axi_0*raw_source*cells*source_cell*latch*}]
set allowed 0
foreach net $ro_nets { if {[get_property ALLOW_COMBINATORIAL_LOOPS $net] eq "1"} {incr allowed} }
set async_count 0
foreach cell $samplers { if {[get_property ASYNC_REG $cell] eq "1"} {incr async_count} }
set setup_bad [get_timing_paths -quiet -slack_lesser_than 0 -max_paths 1]
set hold_bad [get_timing_paths -quiet -delay_type min -slack_lesser_than 0 -max_paths 1]
report_timing_summary -delay_type min_max -file [file join $out timing.rpt]
check_timing -verbose -file [file join $out check_timing_verbose.rpt]
set second [get_cells -hier -regexp -quiet {.*security_trng_axi_0.*raw_source.*source_cell.*sync_reg\[1\]}]
report_timing -from [get_pins -of_objects $first -filter {REF_PIN_NAME == Q}] \
    -to [get_pins -of_objects $second -filter {REF_PIN_NAME == D}] -max_paths 8 \
    -file [file join $out sampler_timing.rpt]
report_drc -file [file join $out drc.rpt]
report_cdc -details -file [file join $out cdc.rpt]
report_exceptions -file [file join $out exceptions.rpt]
set f [open [file join $out counts.txt] w]
puts $f "source_cells=[llength $source_cells]"
puts $f "ro_latches=[llength $latches]"
puts $f "samplers=[llength $samplers]"
puts $f "samplers_async_reg=$async_count"
puts $f "first_stage=[llength $first]"
puts $f "ro_nets=[llength $ro_nets]"
puts $f "allowed_ro_nets=$allowed"
puts $f "negative_setup=[llength $setup_bad]"
puts $f "negative_hold=[llength $hold_bad]"
close $f
puts "TRNG_AUDIT_COUNTS: source=[llength $source_cells] latch=[llength $latches] sampler=[llength $samplers] async=$async_count first=[llength $first]"
if {[llength $source_cells]!=8 || [llength $latches]!=96 || [llength $samplers]!=16 || $async_count!=16 || [llength $first]!=8} {
    error "TRNG netlist structure/attributes differ from expected source; inspect reports"
}
if {[llength $setup_bad] || [llength $hold_bad]} {error "Timing violation in routed checkpoint"}
puts "TRNG_IMPLEMENTATION_AUDIT_PASS"
close_design
