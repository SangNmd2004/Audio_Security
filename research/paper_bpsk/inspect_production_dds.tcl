set_param general.maxThreads 1
set root [file dirname [file dirname [file dirname [file normalize [info script]]]]]
set out [file join $root reports dds_paired_20261126]
file mkdir $out
open_project -read_only D:/PVHop/pvhop.xpr
set f [open [file join $out production_dds_configuration.tsv] w]
foreach ip [get_ips -quiet *dds*] {
    puts $f "IP\t$ip"
    foreach p [list_property $ip] {
        if {[string match CONFIG.* $p]} {puts $f "$p\t[get_property $p $ip]"}
    }
}
close $f
write_ip_tcl -force [get_ips -quiet *dds*] [file join $out production_dds_recreate.tcl]
puts "PRODUCTION_DDS_INSPECTION_EXPORTED"
close_project

