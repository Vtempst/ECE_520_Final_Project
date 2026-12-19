# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct C:\Users\gilst\Documents\FPGAProject\object_tracker\object_tracker_system_vitis\object_tracker_system_plat\platform.tcl
# 
# OR launch xsct and run below command.
# source C:\Users\gilst\Documents\FPGAProject\object_tracker\object_tracker_system_vitis\object_tracker_system_plat\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {object_tracker_system_plat}\
-hw {C:\Users\gilst\Documents\FPGAProject\object_tracker\object_tracker_system.xsa}\
-proc {ps7_cortexa9_0} -os {standalone} -out {C:/Users/gilst/Documents/FPGAProject/object_tracker/object_tracker_system_vitis}

platform write
platform generate -domains 
platform active {object_tracker_system_plat}
domain active {zynq_fsbl}
bsp reload
bsp setdriver -ip object_tracker_contr_0 -driver none -ver {}
bsp write
bsp reload
catch {bsp regenerate}
domain active {standalone_domain}
bsp reload
bsp setdriver -ip object_tracker_contr_0 -driver none -ver {}
bsp write
bsp reload
catch {bsp regenerate}
platform generate
platform generate
