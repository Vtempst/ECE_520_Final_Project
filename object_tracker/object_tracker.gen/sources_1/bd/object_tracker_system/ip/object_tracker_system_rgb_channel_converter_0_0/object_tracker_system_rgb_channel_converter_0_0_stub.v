// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Sat Dec  5 20:31:18 2026
// Host        : GilsLaptop running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/gilst/Documents/FPGAProject/object_tracker/object_tracker.gen/sources_1/bd/object_tracker_system/ip/object_tracker_system_rgb_channel_converter_0_0/object_tracker_system_rgb_channel_converter_0_0_stub.v
// Design      : object_tracker_system_rgb_channel_converter_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "rgb_channel_converter,Vivado 2023.1" *)
module object_tracker_system_rgb_channel_converter_0_0(rgb_in, rgb_out)
/* synthesis syn_black_box black_box_pad_pin="rgb_in[23:0],rgb_out[23:0]" */;
  input [23:0]rgb_in;
  output [23:0]rgb_out;
endmodule
