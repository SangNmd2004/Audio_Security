# Source from Vivado Tcl Console with the zc702_trng project already open.
# Refreshes RTL module reference/output products ONLY; does not launch runs.
set trng_project_dir [file normalize [get_property DIRECTORY [current_project]]]
if {![string match */build/security/zc702_trng $trng_project_dir]} {
    error "Open build/security/zc702_trng/zc702_trng.xpr first"
}
open_bd_design [get_files */design_1.bd]
current_bd_instance /
update_module_reference -verbose [get_ips -all *security_trng_axi*]
validate_bd_design
save_bd_design
generate_target all [get_files */design_1.bd]
update_compile_order -fileset sources_1
puts "TRNG_SOURCE_REFRESHED: reset/rerun TRNG synthesis and dependent top runs yourself."
