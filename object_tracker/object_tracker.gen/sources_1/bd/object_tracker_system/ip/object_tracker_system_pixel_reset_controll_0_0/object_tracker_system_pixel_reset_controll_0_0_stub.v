// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Mon Dec  7 03:46:50 2026
// Host        : GilsLaptop running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/gilst/Documents/FPGAProject/object_tracker/object_tracker.gen/sources_1/bd/object_tracker_system/ip/object_tracker_system_pixel_reset_controll_0_0/object_tracker_system_pixel_reset_controll_0_0_stub.v
// Design      : object_tracker_system_pixel_reset_controll_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "pixel_reset_controller,Vivado 2023.1" *)
module object_tracker_system_pixel_reset_controll_0_0(pixel_clk, sys_rst_n, pixel_clk_locked, 
  pixel_rst_n)
/* synthesis syn_black_box black_box_pad_pin="sys_rst_n,pixel_clk_locked,pixel_rst_n" */
/* synthesis syn_force_seq_prim="pixel_clk" */;
  input pixel_clk /* synthesis syn_isclock = 1 */;
  input sys_rst_n;
  input pixel_clk_locked;
  output pixel_rst_n;
endmodule
