# Generate the production DDS IP and run behavioral simulation. No synthesis/build.
set_param general.maxThreads 1
set here [file dirname [file normalize [info script]]]
set root [file dirname [file dirname $here]]
set out [file join $root reports dds_paired_20261126]
set build D:/FHPair_20261126
if {[file exists $build]} {error "Fresh simulation project required"}
create_project fhpair $build -part xc7z020clg484-1
source [file join $out production_dds_recreate.tcl]
set ip [get_ips design_1_dds_compiler_0_0]
set f [open [file join $out cloned_dds_configuration.tsv] w]
foreach {p expected} $paired_dds_config {
    set actual [get_property $p $ip]
    puts $f "$p\t$actual"
    if {$actual ne $expected} {error "DDS clone differs: $p expected=$expected actual=$actual"}
}
close $f
set_property CONFIG.ACLK_INTF.FREQ_HZ 200000000 $ip
add_files -norecurse [list [file join $here paired_harness.v] [file join $here beritelli_bpsk.v] [file join $out sine10.mem]]
add_files -fileset sim_1 -norecurse [file join $out tb_paired.sv]
set_property top paired_harness [get_filesets sources_1]
set_property top tb_paired [get_filesets sim_1]
generate_target all $ip
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1
set_property xsim.simulate.runtime all [get_filesets sim_1]
launch_simulation -simset sim_1 -mode behavioral
close_sim
puts "REAL_IP_PAIRED_SIM_COMPLETE"
close_project
