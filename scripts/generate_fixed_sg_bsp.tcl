# Generate fixed SG platform and BSP from streaming_sg.xsa
set root [file normalize [file join [file dirname [info script]] ..]]
set ws [file join $root build security vitis_sg_20261020_fixed]
set xsa [file join $root build security streaming_sg streaming_sg.xsa]

if {![file exists $xsa]} {
    error "XSA not found at $xsa"
}

setws $ws
platform create -name streaming_sg_platform -hw $xsa -proc ps7_cortexa9_0 -os standalone
bsp setlib -name xilffs
bsp config stdin ps7_uart_1
bsp config stdout ps7_uart_1
platform write
platform generate
puts "BSP_GENERATION_COMPLETE"
