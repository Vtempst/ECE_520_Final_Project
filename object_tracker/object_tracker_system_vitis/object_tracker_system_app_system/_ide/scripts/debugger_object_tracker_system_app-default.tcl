# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: C:\Users\gilst\Documents\FPGAProject\object_tracker\object_tracker_system_vitis\object_tracker_system_app_system\_ide\scripts\debugger_object_tracker_system_app-default.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source C:\Users\gilst\Documents\FPGAProject\object_tracker\object_tracker_system_vitis\object_tracker_system_app_system\_ide\scripts\debugger_object_tracker_system_app-default.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -nocase -filter {name =~"APU*"}
rst -system
after 3000
targets -set -filter {jtag_cable_name =~ "Digilent Zybo Z7 210351BE7AA3A" && level==0 && jtag_device_ctx=="jsn-Zybo Z7-210351BE7AA3A-13722093-0"}
fpga -file C:/Users/gilst/Documents/FPGAProject/object_tracker/object_tracker_system_vitis/object_tracker_system_app/_ide/bitstream/object_tracker_system.bit
targets -set -nocase -filter {name =~"APU*"}
loadhw -hw C:/Users/gilst/Documents/FPGAProject/object_tracker/object_tracker_system_vitis/object_tracker_system_plat/export/object_tracker_system_plat/hw/object_tracker_system.xsa -mem-ranges [list {0x40000000 0xbfffffff}] -regs
configparams force-mem-access 1
targets -set -nocase -filter {name =~"APU*"}
source C:/Users/gilst/Documents/FPGAProject/object_tracker/object_tracker_system_vitis/object_tracker_system_app/_ide/psinit/ps7_init.tcl
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0"}
dow C:/Users/gilst/Documents/FPGAProject/object_tracker/object_tracker_system_vitis/object_tracker_system_app/Debug/object_tracker_system_app.elf
configparams force-mem-access 0
targets -set -nocase -filter {name =~ "*A9*#0"}
con
