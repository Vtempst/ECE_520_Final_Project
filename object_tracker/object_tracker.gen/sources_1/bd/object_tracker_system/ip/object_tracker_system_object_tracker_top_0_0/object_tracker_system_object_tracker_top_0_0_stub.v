// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Mon Dec  7 03:10:13 2026
// Host        : GilsLaptop running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/gilst/Documents/FPGAProject/object_tracker/object_tracker.gen/sources_1/bd/object_tracker_system/ip/object_tracker_system_object_tracker_top_0_0/object_tracker_system_object_tracker_top_0_0_stub.v
// Design      : object_tracker_system_object_tracker_top_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "object_tracker_top,Vivado 2023.1" *)
module object_tracker_system_object_tracker_top_0_0(pixel_clk, rst_n, rgb_in, de_in, vsync_in, 
  hsync_in, r_min, r_max, g_min, g_max, b_min, b_max, tracker_en, overlay_en, rgb_out, de_out, vsync_out, 
  hsync_out, x_min, x_max, y_min, y_max, object_valid, x_center, y_center, center_valid, frame_count, 
  pixel_result_valid)
/* synthesis syn_black_box black_box_pad_pin="rst_n,rgb_in[23:0],de_in,vsync_in,hsync_in,r_min[7:0],r_max[7:0],g_min[7:0],g_max[7:0],b_min[7:0],b_max[7:0],tracker_en,overlay_en,rgb_out[23:0],de_out,vsync_out,hsync_out,x_min[10:0],x_max[10:0],y_min[9:0],y_max[9:0],object_valid,x_center[10:0],y_center[9:0],center_valid,frame_count[31:0],pixel_result_valid" */
/* synthesis syn_force_seq_prim="pixel_clk" */;
  input pixel_clk /* synthesis syn_isclock = 1 */;
  input rst_n;
  input [23:0]rgb_in;
  input de_in;
  input vsync_in;
  input hsync_in;
  input [7:0]r_min;
  input [7:0]r_max;
  input [7:0]g_min;
  input [7:0]g_max;
  input [7:0]b_min;
  input [7:0]b_max;
  input tracker_en;
  input overlay_en;
  output [23:0]rgb_out;
  output de_out;
  output vsync_out;
  output hsync_out;
  output [10:0]x_min;
  output [10:0]x_max;
  output [9:0]y_min;
  output [9:0]y_max;
  output object_valid;
  output [10:0]x_center;
  output [9:0]y_center;
  output center_valid;
  output [31:0]frame_count;
  output pixel_result_valid;
endmodule
