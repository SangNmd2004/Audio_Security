# Fresh normalized DDS benchmark. Generates IP/simulation only, never synthesis.
set_param general.maxThreads 1
set here [file dirname [file normalize [info script]]]
set root [file dirname [file dirname $here]]
set out [file join $root reports dds_matched_20261126]
set build D:/FHMatch_20261126
if {[file exists $build]} {error "Fresh project directory required"}
create_project fhmatch $build -part xc7z020clg484-1
create_ip -name dds_compiler -vendor xilinx.com -library ip -version 6.0 -module_name matched_dds
set ip [get_ips matched_dds]
set_property CONFIG.Parameter_Entry Hardware_Parameters $ip
set config [list CONFIG.Parameter_Entry Hardware_Parameters CONFIG.PartsPresent Phase_Generator_and_SIN_COS_LUT CONFIG.Phase_Width 10 CONFIG.Output_Width 10 CONFIG.Noise_Shaping None CONFIG.Output_Selection Sine CONFIG.Has_Phase_Out true CONFIG.Phase_Increment Streaming CONFIG.Phase_offset None CONFIG.OUTPUT_FORM Twos_Complement CONFIG.Mode_of_Operation Standard CONFIG.Amplitude_Mode Full_Range CONFIG.Memory_Type Auto CONFIG.Optimization_Goal Speed CONFIG.DDS_Clock_Rate 200 CONFIG.DSP48_Use Minimal CONFIG.Has_ARESETn false CONFIG.Has_ACLKEN false CONFIG.Has_TREADY false CONFIG.Resync false CONFIG.Latency_Configuration Auto]
set_property -dict $config $ip
set_property CONFIG.ACLK_INTF.FREQ_HZ 200000000 $ip
set f [open [file join $out matched_ip_configuration.tsv] w]
foreach {key expected} $config {
    set actual [get_property $key $ip]
    puts $f "$key\t$actual"
    if {$actual ne $expected} {error "Normalized DDS differs: $key expected=$expected actual=$actual"}
}
puts $f "CONFIG.Latency\t[get_property CONFIG.Latency $ip]"
close $f
add_files -norecurse [list [file join $here matched_harness.v] [file join $root research paper_bpsk beritelli_bpsk.v] [file join $out sine10.mem]]
add_files -fileset sim_1 -norecurse [file join $out tb_equal.sv]
set_property top matched_harness [get_filesets sources_1]
set_property top tb_equal [get_filesets sim_1]
generate_target all $ip
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1
set_property xsim.simulate.runtime all [get_filesets sim_1]
launch_simulation -simset sim_1 -mode behavioral
close_sim
puts "MATCHED_REAL_IP_SIMULATION_COMPLETE"
close_project
