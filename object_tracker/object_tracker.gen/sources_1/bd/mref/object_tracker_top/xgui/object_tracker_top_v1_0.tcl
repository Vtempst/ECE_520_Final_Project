# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "BOX_COLOR" -parent ${Page_0}
  ipgui::add_param $IPINST -name "CROSSHAIR_COLOR" -parent ${Page_0}
  ipgui::add_param $IPINST -name "CROSSHAIR_SIZE" -parent ${Page_0}
  ipgui::add_param $IPINST -name "H_ACTIVE" -parent ${Page_0}
  ipgui::add_param $IPINST -name "VSYNC_POLARITY" -parent ${Page_0}
  ipgui::add_param $IPINST -name "V_ACTIVE" -parent ${Page_0}


}

proc update_PARAM_VALUE.BOX_COLOR { PARAM_VALUE.BOX_COLOR } {
	# Procedure called to update BOX_COLOR when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.BOX_COLOR { PARAM_VALUE.BOX_COLOR } {
	# Procedure called to validate BOX_COLOR
	return true
}

proc update_PARAM_VALUE.CROSSHAIR_COLOR { PARAM_VALUE.CROSSHAIR_COLOR } {
	# Procedure called to update CROSSHAIR_COLOR when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.CROSSHAIR_COLOR { PARAM_VALUE.CROSSHAIR_COLOR } {
	# Procedure called to validate CROSSHAIR_COLOR
	return true
}

proc update_PARAM_VALUE.CROSSHAIR_SIZE { PARAM_VALUE.CROSSHAIR_SIZE } {
	# Procedure called to update CROSSHAIR_SIZE when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.CROSSHAIR_SIZE { PARAM_VALUE.CROSSHAIR_SIZE } {
	# Procedure called to validate CROSSHAIR_SIZE
	return true
}

proc update_PARAM_VALUE.H_ACTIVE { PARAM_VALUE.H_ACTIVE } {
	# Procedure called to update H_ACTIVE when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.H_ACTIVE { PARAM_VALUE.H_ACTIVE } {
	# Procedure called to validate H_ACTIVE
	return true
}

proc update_PARAM_VALUE.VSYNC_POLARITY { PARAM_VALUE.VSYNC_POLARITY } {
	# Procedure called to update VSYNC_POLARITY when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.VSYNC_POLARITY { PARAM_VALUE.VSYNC_POLARITY } {
	# Procedure called to validate VSYNC_POLARITY
	return true
}

proc update_PARAM_VALUE.V_ACTIVE { PARAM_VALUE.V_ACTIVE } {
	# Procedure called to update V_ACTIVE when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.V_ACTIVE { PARAM_VALUE.V_ACTIVE } {
	# Procedure called to validate V_ACTIVE
	return true
}


proc update_MODELPARAM_VALUE.H_ACTIVE { MODELPARAM_VALUE.H_ACTIVE PARAM_VALUE.H_ACTIVE } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.H_ACTIVE}] ${MODELPARAM_VALUE.H_ACTIVE}
}

proc update_MODELPARAM_VALUE.V_ACTIVE { MODELPARAM_VALUE.V_ACTIVE PARAM_VALUE.V_ACTIVE } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.V_ACTIVE}] ${MODELPARAM_VALUE.V_ACTIVE}
}

proc update_MODELPARAM_VALUE.VSYNC_POLARITY { MODELPARAM_VALUE.VSYNC_POLARITY PARAM_VALUE.VSYNC_POLARITY } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.VSYNC_POLARITY}] ${MODELPARAM_VALUE.VSYNC_POLARITY}
}

proc update_MODELPARAM_VALUE.CROSSHAIR_SIZE { MODELPARAM_VALUE.CROSSHAIR_SIZE PARAM_VALUE.CROSSHAIR_SIZE } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.CROSSHAIR_SIZE}] ${MODELPARAM_VALUE.CROSSHAIR_SIZE}
}

proc update_MODELPARAM_VALUE.BOX_COLOR { MODELPARAM_VALUE.BOX_COLOR PARAM_VALUE.BOX_COLOR } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.BOX_COLOR}] ${MODELPARAM_VALUE.BOX_COLOR}
}

proc update_MODELPARAM_VALUE.CROSSHAIR_COLOR { MODELPARAM_VALUE.CROSSHAIR_COLOR PARAM_VALUE.CROSSHAIR_COLOR } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.CROSSHAIR_COLOR}] ${MODELPARAM_VALUE.CROSSHAIR_COLOR}
}

