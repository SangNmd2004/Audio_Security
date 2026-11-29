# ONLY the experimental RO source. Never downgrade global LUTLP/CDC checks.
# Late processing: inspect actual synthesized cells/nets before accepting route.
set ro_cells [get_cells -hier -quiet -filter {NAME =~ *security_trng_axi_0*raw_source*cells*source_cell*}]
if {[llength $ro_cells]} { set_property DONT_TOUCH true $ro_cells }
set ro_nets [get_nets -hier -quiet -filter {NAME =~ *security_trng_axi_0*raw_source*cells*source_cell*latch*}]
if {[llength $ro_nets]} { set_property ALLOW_COMBINATORIAL_LOOPS true $ro_nets }
# ASYNC_REG is applied to the two-stage RO sampler, not to enable shift registers.
set samplers [get_cells -hier -quiet -filter {NAME =~ *security_trng_axi_0*raw_source*cells*source_cell*sync_reg*}]
if {[llength $samplers]} { set_property ASYNC_REG true $samplers }
# A timing cut terminates ONLY at first sampler stages of asynchronous oscillators.
set first_sample [get_cells -hier -regexp -quiet {.*security_trng_axi_0.*raw_source.*source_cell.*sync_reg\[0\]}]
if {[llength $first_sample]} { set_false_path -to [get_pins -of_objects $first_sample -filter {REF_PIN_NAME == D}] }
puts "TRNG_CONSTRAINTS: cells=[llength $ro_cells] nets=[llength $ro_nets] samplers=[llength $samplers] first_stage=[llength $first_sample]"
# Top synthesis may contain an OOC black box. At implementation, require the
# source and all 16 sampler FFs/8 first stages instead of silently skipping them.
if {[llength [get_cells -hier -quiet -filter {NAME =~ *security_trng_axi_0*raw_source*}]]} {
    if {![llength $ro_nets] || [llength $samplers] != 16 || [llength $first_sample] != 8} {
        error "TRNG constraints do not match the expanded netlist; inspect RO/sampler names."
    }
}
