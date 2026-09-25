# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct D:\CISP_Lite_Root\cisp_lite_fpga\cisp_lite_kv260_vitis\cisp_lite_kv260_wrapper\platform.tcl
# 
# OR launch xsct and run below command.
# source D:\CISP_Lite_Root\cisp_lite_fpga\cisp_lite_kv260_vitis\cisp_lite_kv260_wrapper\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {cisp_lite_kv260_wrapper}\
-hw {D:\CISP_Lite_Root\cisp_lite_fpga\cisp_lite_kv260_vitis.bak\cisp_lite_kv260_wrapper\hw\cisp_lite_kv260_wrapper.xsa}\
-arch {64-bit} -fsbl-target {psu_cortexa53_0} -out {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis}

platform write
domain create -name {standalone_psu_cortexa53_0} -display-name {standalone_psu_cortexa53_0} -os {standalone} -proc {psu_cortexa53_0} -runtime {cpp} -arch {64-bit} -support-app {empty_application}
platform generate -domains 
platform active {cisp_lite_kv260_wrapper}
domain active {zynqmp_fsbl}
domain active {zynqmp_pmufw}
domain active {standalone_psu_cortexa53_0}
platform generate -quick
bsp reload
bsp setlib -name xilffs -ver 4.7
bsp config use_lfn "1"
bsp write
bsp reload
catch {bsp regenerate}
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vivado/cisp_lite_kv260_wrapper.xsa}
platform clean
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform generate
platform clean
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform generate
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform generate -domains 
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform generate
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform generate
platform clean
platform clean
platform clean
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform clean
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform clean
platform clean
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform clean
platform generate
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform clean
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform clean
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform clean
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform clean
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform clean
platform generate
platform generate -domains standalone_psu_cortexa53_0,zynqmp_fsbl,zynqmp_pmufw 
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform clean
platform generate
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform clean
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform clean
platform generate
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform clean
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
bsp reload
bsp reload
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform clean
platform generate
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform clean
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform clean
platform generate
platform generate
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform clean
platform clean
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform clean
platform generate
platform active {cisp_lite_kv260_wrapper}
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform clean
platform generate
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform clean
platform clean
platform generate
