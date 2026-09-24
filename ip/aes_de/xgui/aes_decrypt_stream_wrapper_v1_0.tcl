# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "INPUT_DMA_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "OUTPUT_AUDIO_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "SAMPLES_PER_BLOCK" -parent ${Page_0}
  ipgui::add_param $IPINST -name "WORDS_PER_BLOCK" -parent ${Page_0}


}

proc update_PARAM_VALUE.INPUT_DMA_WIDTH { PARAM_VALUE.INPUT_DMA_WIDTH } {
	# Procedure called to update INPUT_DMA_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.INPUT_DMA_WIDTH { PARAM_VALUE.INPUT_DMA_WIDTH } {
	# Procedure called to validate INPUT_DMA_WIDTH
	return true
}

proc update_PARAM_VALUE.OUTPUT_AUDIO_WIDTH { PARAM_VALUE.OUTPUT_AUDIO_WIDTH } {
	# Procedure called to update OUTPUT_AUDIO_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.OUTPUT_AUDIO_WIDTH { PARAM_VALUE.OUTPUT_AUDIO_WIDTH } {
	# Procedure called to validate OUTPUT_AUDIO_WIDTH
	return true
}

proc update_PARAM_VALUE.SAMPLES_PER_BLOCK { PARAM_VALUE.SAMPLES_PER_BLOCK } {
	# Procedure called to update SAMPLES_PER_BLOCK when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.SAMPLES_PER_BLOCK { PARAM_VALUE.SAMPLES_PER_BLOCK } {
	# Procedure called to validate SAMPLES_PER_BLOCK
	return true
}

proc update_PARAM_VALUE.WORDS_PER_BLOCK { PARAM_VALUE.WORDS_PER_BLOCK } {
	# Procedure called to update WORDS_PER_BLOCK when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.WORDS_PER_BLOCK { PARAM_VALUE.WORDS_PER_BLOCK } {
	# Procedure called to validate WORDS_PER_BLOCK
	return true
}


proc update_MODELPARAM_VALUE.INPUT_DMA_WIDTH { MODELPARAM_VALUE.INPUT_DMA_WIDTH PARAM_VALUE.INPUT_DMA_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.INPUT_DMA_WIDTH}] ${MODELPARAM_VALUE.INPUT_DMA_WIDTH}
}

proc update_MODELPARAM_VALUE.OUTPUT_AUDIO_WIDTH { MODELPARAM_VALUE.OUTPUT_AUDIO_WIDTH PARAM_VALUE.OUTPUT_AUDIO_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.OUTPUT_AUDIO_WIDTH}] ${MODELPARAM_VALUE.OUTPUT_AUDIO_WIDTH}
}

proc update_MODELPARAM_VALUE.WORDS_PER_BLOCK { MODELPARAM_VALUE.WORDS_PER_BLOCK PARAM_VALUE.WORDS_PER_BLOCK } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.WORDS_PER_BLOCK}] ${MODELPARAM_VALUE.WORDS_PER_BLOCK}
}

proc update_MODELPARAM_VALUE.SAMPLES_PER_BLOCK { MODELPARAM_VALUE.SAMPLES_PER_BLOCK PARAM_VALUE.SAMPLES_PER_BLOCK } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.SAMPLES_PER_BLOCK}] ${MODELPARAM_VALUE.SAMPLES_PER_BLOCK}
}

