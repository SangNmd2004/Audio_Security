# Run in the Vivado Tcl Console. No synthesis/implementation is launched.
set security_root [file normalize [file join [file dirname [info script]] ..]]
set security_repo [file join $security_root ip_repo]
set security_repos [get_property IP_REPO_PATHS [current_project]]
if {[lsearch -exact $security_repos $security_repo] < 0} {
    set_property IP_REPO_PATHS [linsert $security_repos 0 $security_repo] [current_project]
}
# This repository may already have been registered when it contained only 1.1.
# A normal refresh can leave that session's catalog stale after adding 1.2.
update_ip_catalog -rebuild
set security_target xilinx.com:ip:ADPCMDeco_ip:1.2
set security_defs [get_ipdefs -all -quiet $security_target]
if {[llength $security_defs] != 1} {
    error "Decoder 1.2 was not found uniquely after catalog rebuild. Repository: $security_repo; definitions: $security_defs"
}
puts "ADPCM_CATALOG_TARGET: $security_defs"
set security_bd [get_files -quiet *.bd]
if {[llength $security_bd] != 1} { error "Expected one Block Design in the open project" }
open_bd_design $security_bd
current_bd_instance /
set security_decoder [get_bd_cells -quiet ADPCMDeco_ip_0]
if {[llength $security_decoder] != 1} { error "ADPCMDeco_ip_0 was not found" }
set security_before [get_property VLNV $security_decoder]
puts "ADPCM_UPGRADE_BEFORE: $security_before; BD=$security_bd"
if {$security_before ne $security_target} {
    set security_decoder_ips [get_ips -all -filter {IPDEF =~ xilinx.com:ip:ADPCMDeco_ip:*}]
    if {[llength $security_decoder_ips] != 1} { error "Expected one decoder IP to upgrade" }
    puts "ADPCM_UPGRADE_IP: $security_decoder_ips; IPDEF=[get_property IPDEF $security_decoder_ips]"
    upgrade_ip -vlnv $security_target $security_decoder_ips
}
set security_after [get_property VLNV [get_bd_cells ADPCMDeco_ip_0]]
puts "ADPCM_UPGRADE_AFTER: $security_after"
if {$security_after ne $security_target} {
    report_ip_status
    error "Decoder upgrade did not take effect: before=$security_before after=$security_after target=$security_target. Retain the ADPCM_CATALOG_TARGET/ADPCM_UPGRADE lines and preceding Vivado warnings."
}
source [file join $security_root scripts validate_sd_audio_config.tcl]
validate_bd_design
save_bd_design
generate_target all $security_bd
update_compile_order -fileset sources_1
report_ip_status
puts "ADPCM_STREAM_FIX_PREPARED: decoder 1.2. Reset/rebuild decoder OOC and dependent top runs yourself."
