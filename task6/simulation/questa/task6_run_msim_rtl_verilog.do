transcript on
if ![file isdirectory task6_iputf_libs] {
	file mkdir task6_iputf_libs
}

if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

###### Libraries for IPUTF cores 
###### End libraries for IPUTF cores 
###### MIF file copy and HDL compilation commands for IPUTF cores 


vlog "D:/Imperial/2025-2026/DSD/DSD_CW_Material_Students/DE1-SoC/task6/IP/fp_add_sim/fp_add.vo"
vlog "D:/Imperial/2025-2026/DSD/DSD_CW_Material_Students/DE1-SoC/task6/IP/fp_sub_sim/fp_sub.vo"
vlog "D:/Imperial/2025-2026/DSD/DSD_CW_Material_Students/DE1-SoC/task6/IP/fp_mul_sim/fp_mul.vo"

vlog -vlog01compat -work work +incdir+D:/Imperial/2025-2026/DSD/DSD_CW_Material_Students/DE1-SoC/task6 {D:/Imperial/2025-2026/DSD/DSD_CW_Material_Students/DE1-SoC/task6/task6.v}

vlog -vlog01compat -work work +incdir+D:/Imperial/2025-2026/DSD/DSD_CW_Material_Students/DE1-SoC/task6/../.. {D:/Imperial/2025-2026/DSD/DSD_CW_Material_Students/DE1-SoC/task6/../../tb_task6.v}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cyclonev_ver -L cyclonev_hssi_ver -L cyclonev_pcie_hip_ver -L rtl_work -L work -voptargs="+acc"  tb

add wave *
view structure
view signals
run -all
