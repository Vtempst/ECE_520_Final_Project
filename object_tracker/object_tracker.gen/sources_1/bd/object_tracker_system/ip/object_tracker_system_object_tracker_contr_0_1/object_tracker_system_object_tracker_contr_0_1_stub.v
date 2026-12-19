// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Mon Dec  7 03:10:10 2026
// Host        : GilsLaptop running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/gilst/Documents/FPGAProject/object_tracker/object_tracker.gen/sources_1/bd/object_tracker_system/ip/object_tracker_system_object_tracker_contr_0_1/object_tracker_system_object_tracker_contr_0_1_stub.v
// Design      : object_tracker_system_object_tracker_contr_0_1
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "object_tracker_controller_v1_0,Vivado 2023.1" *)
module object_tracker_system_object_tracker_contr_0_1(pixel_clk, pixel_rst_n, pixel_clk_locked_in, 
  vsync_pixel, de_pixel, pixel_result_valid, x_min_pixel, x_max_pixel, y_min_pixel, 
  y_max_pixel, x_center_pixel, y_center_pixel, object_valid_pixel, center_valid_pixel, 
  frame_count_pixel, tracker_en_pixel, overlay_en_pixel, r_min_pixel, r_max_pixel, 
  g_min_pixel, g_max_pixel, b_min_pixel, b_max_pixel, s00_axi_aclk, s00_axi_aresetn, 
  s00_axi_awaddr, s00_axi_awprot, s00_axi_awvalid, s00_axi_awready, s00_axi_wdata, 
  s00_axi_wstrb, s00_axi_wvalid, s00_axi_wready, s00_axi_bresp, s00_axi_bvalid, 
  s00_axi_bready, s00_axi_araddr, s00_axi_arprot, s00_axi_arvalid, s00_axi_arready, 
  s00_axi_rdata, s00_axi_rresp, s00_axi_rvalid, s00_axi_rready)
/* synthesis syn_black_box black_box_pad_pin="pixel_rst_n,pixel_clk_locked_in,vsync_pixel,de_pixel,pixel_result_valid,x_min_pixel[10:0],x_max_pixel[10:0],y_min_pixel[9:0],y_max_pixel[9:0],x_center_pixel[10:0],y_center_pixel[9:0],object_valid_pixel,center_valid_pixel,frame_count_pixel[31:0],tracker_en_pixel,overlay_en_pixel,r_min_pixel[7:0],r_max_pixel[7:0],g_min_pixel[7:0],g_max_pixel[7:0],b_min_pixel[7:0],b_max_pixel[7:0],s00_axi_aresetn,s00_axi_awaddr[5:0],s00_axi_awprot[2:0],s00_axi_awvalid,s00_axi_awready,s00_axi_wdata[31:0],s00_axi_wstrb[3:0],s00_axi_wvalid,s00_axi_wready,s00_axi_bresp[1:0],s00_axi_bvalid,s00_axi_bready,s00_axi_araddr[5:0],s00_axi_arprot[2:0],s00_axi_arvalid,s00_axi_arready,s00_axi_rdata[31:0],s00_axi_rresp[1:0],s00_axi_rvalid,s00_axi_rready" */
/* synthesis syn_force_seq_prim="pixel_clk" */
/* synthesis syn_force_seq_prim="s00_axi_aclk" */;
  input pixel_clk /* synthesis syn_isclock = 1 */;
  input pixel_rst_n;
  input pixel_clk_locked_in;
  input vsync_pixel;
  input de_pixel;
  input pixel_result_valid;
  input [10:0]x_min_pixel;
  input [10:0]x_max_pixel;
  input [9:0]y_min_pixel;
  input [9:0]y_max_pixel;
  input [10:0]x_center_pixel;
  input [9:0]y_center_pixel;
  input object_valid_pixel;
  input center_valid_pixel;
  input [31:0]frame_count_pixel;
  output tracker_en_pixel;
  output overlay_en_pixel;
  output [7:0]r_min_pixel;
  output [7:0]r_max_pixel;
  output [7:0]g_min_pixel;
  output [7:0]g_max_pixel;
  output [7:0]b_min_pixel;
  output [7:0]b_max_pixel;
  input s00_axi_aclk /* synthesis syn_isclock = 1 */;
  input s00_axi_aresetn;
  input [5:0]s00_axi_awaddr;
  input [2:0]s00_axi_awprot;
  input s00_axi_awvalid;
  output s00_axi_awready;
  input [31:0]s00_axi_wdata;
  input [3:0]s00_axi_wstrb;
  input s00_axi_wvalid;
  output s00_axi_wready;
  output [1:0]s00_axi_bresp;
  output s00_axi_bvalid;
  input s00_axi_bready;
  input [5:0]s00_axi_araddr;
  input [2:0]s00_axi_arprot;
  input s00_axi_arvalid;
  output s00_axi_arready;
  output [31:0]s00_axi_rdata;
  output [1:0]s00_axi_rresp;
  output s00_axi_rvalid;
  input s00_axi_rready;
endmodule
