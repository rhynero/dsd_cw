set_global_assignment -entity "conv_to_23" -library "lib_conv_to_23" -name IP_TOOL_NAME "altera_fp_functions"
set_global_assignment -entity "conv_to_23" -library "lib_conv_to_23" -name IP_TOOL_VERSION "23.1"
set_global_assignment -entity "conv_to_23" -library "lib_conv_to_23" -name IP_TOOL_ENV "mwpim"
set_global_assignment -library "lib_conv_to_23" -name SPD_FILE [file join $::quartus(sip_path) "conv_to_23.spd"]

set_global_assignment -library "lib_conv_to_23" -name MISC_FILE [file join $::quartus(sip_path) "conv_to_23_sim/conv_to_23.vo"]
