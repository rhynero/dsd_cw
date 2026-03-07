set_global_assignment -entity "conv_to_single" -library "lib_conv_to_single" -name IP_TOOL_NAME "altera_fp_functions"
set_global_assignment -entity "conv_to_single" -library "lib_conv_to_single" -name IP_TOOL_VERSION "23.1"
set_global_assignment -entity "conv_to_single" -library "lib_conv_to_single" -name IP_TOOL_ENV "mwpim"
set_global_assignment -library "lib_conv_to_single" -name SPD_FILE [file join $::quartus(sip_path) "conv_to_single.spd"]

set_global_assignment -library "lib_conv_to_single" -name MISC_FILE [file join $::quartus(sip_path) "conv_to_single_sim/conv_to_single.vo"]
