# Refresh the original project BD and connect the source side of hop CDC.
# Does not launch/reset original synthesis or implementation runs.
open_project [file normalize project_3.xpr]
update_compile_order -fileset sources_1
open_bd_design [get_files */design_1.bd]
foreach pattern {*aes_ccm_stream_wrapp* *loopback_rx_wrapper* *bpsk_mapper* *prf_hopper_top*} {
    update_module_reference -verbose [get_ips -all $pattern]
}
current_bd_instance /
connect_bd_net [get_bd_pins /processing_system7_0/FCLK_CLK0] [get_bd_pins /prf_hopper_top_0/hop_src_clk]
connect_bd_net [get_bd_pins /aes_ccm_stream_wrapp_0/aresetn] [get_bd_pins /prf_hopper_top_0/hop_src_aresetn]
validate_bd_design
save_bd_design
puts "SECURITY_BD_REFRESH_PASS"
close_project
