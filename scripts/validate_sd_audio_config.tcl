# Called with the audio BD open; checks the FIR assumed by SD conversion/model.
set sd_fir [get_bd_cells -quiet fir_compiler_1]
if {[llength $sd_fir] != 1} { error "SD audio requires fir_compiler_1" }
foreach {sd_property sd_expected} {
    CoefficientSource Vector Coefficient_Width 16 Coefficient_Fractional_Bits 2
    Quantization Quantize_Only Coefficient_Sign Signed Coefficient_Sets 1
    Data_Width 32 Output_Width 32 Output_Rounding_Mode Truncate_LSBs
    DATA_Has_TLAST Packet_Framing M_DATA_Has_TREADY true
} {
    set sd_actual [get_property CONFIG.$sd_property $sd_fir]
    if {$sd_actual ne $sd_expected} {
        error "SD audio FIR $sd_property=$sd_actual; expected $sd_expected. Re-derive scaling/model before proceeding."
    }
}
set sd_coefficients {70,95,115,90,6,-129,-280,-390,-398,-267,-10,301,551,615,412,-48,-645,-1160,-1341,-976,21,1560,3379,5098,6328,6774,6328,5098,3379,1560,21,-976,-1341,-1160,-645,-48,412,615,551,301,-10,-267,-398,-390,-280,-129,6,90,115,95,70}
set sd_actual [get_property CONFIG.CoefficientVector $sd_fir]
regsub -all {\s+} $sd_actual {} sd_actual
if {$sd_actual ne $sd_coefficients} { error "SD FIR coefficients differ from the verified integer model" }
set sd_decoder_net [get_bd_intf_nets -of_objects [get_bd_intf_pins ADPCMDeco_ip_0/AXI4_Stream_Master]]
set sd_fir_net [get_bd_intf_nets -of_objects [get_bd_intf_pins fir_compiler_1/S_AXIS_DATA]]
if {$sd_decoder_net eq "" || $sd_decoder_net ne $sd_fir_net} {
    error "Expected decoder AXI stream connected directly to FIR S_AXIS_DATA"
}
puts "SD_AUDIO_CONFIG_VERIFIED: signed symbols, 51-tap FIR, PCM divisor16, delay28 samples."
