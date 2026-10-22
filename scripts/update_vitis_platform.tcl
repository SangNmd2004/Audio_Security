# Run only after successful implementation/export. No board/JTAG connection.
# xsct scripts/update_vitis_platform.tcl
set root [file normalize [pwd]]
set xsa [file join $root build security security_v2.xsa]
if {![file exists $xsa]} { error "Build security_v2.xsa first" }
setws D:/VitisFinal
platform active final
platform config -updatehw $xsa
platform generate
app clean -name final1
app build -name final1
puts "SECURITY_VITIS_BUILD_PASS"
