transcript on
if ![file isdirectory task7_iputf_libs] {
	file mkdir task7_iputf_libs
}

if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

###### Libraries for IPUTF cores 
###### End libraries for IPUTF cores 
###### MIF file copy and HDL compilation commands for IPUTF cores 


vlog "D:/Imperial/2025-2026/DSD/DSD_CW_Material_Students/DE1-SoC/task7/conv_to_23_sim/conv_to_23.vo"           
vlog "D:/Imperial/2025-2026/DSD/DSD_CW_Material_Students/DE1-SoC/task7/IP/conv_to_single_sim/conv_to_single.vo"

vlog -vlog01compat -work work +incdir+D:/Imperial/2025-2026/DSD/DSD_CW_Material_Students/DE1-SoC/task7 {D:/Imperial/2025-2026/DSD/DSD_CW_Material_Students/DE1-SoC/task7/cordic_top.v}
vlog -sv -work work +incdir+D:/Imperial/2025-2026/DSD/DSD_CW_Material_Students/DE1-SoC/task7/IP {D:/Imperial/2025-2026/DSD/DSD_CW_Material_Students/DE1-SoC/task7/IP/cordic.sv}

vlog -vlog01compat -work work +incdir+D:/Imperial/2025-2026/DSD/DSD_CW_Material_Students/DE1-SoC/task7/../.. {D:/Imperial/2025-2026/DSD/DSD_CW_Material_Students/DE1-SoC/task7/../../tb_task7.v}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cyclonev_ver -L cyclonev_hssi_ver -L cyclonev_pcie_hip_ver -L rtl_work -L work -voptargs="+acc"  tb

add wave *
view structure
view signals
run -all
