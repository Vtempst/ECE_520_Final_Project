// (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// (c) Copyright 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


// IP VLNV: xilinx.com:module_ref:object_tracker_top:1.0
// IP Revision: 1

(* X_CORE_INFO = "object_tracker_top,Vivado 2023.1" *)
(* CHECK_LICENSE_TYPE = "object_tracker_system_object_tracker_top_0_0,object_tracker_top,{}" *)
(* CORE_GENERATION_INFO = "object_tracker_system_object_tracker_top_0_0,object_tracker_top,{x_ipProduct=Vivado 2023.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=object_tracker_top,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,H_ACTIVE=1280,V_ACTIVE=720,VSYNC_POLARITY=1,CROSSHAIR_SIZE=5,BOX_COLOR=0x00FF00,CROSSHAIR_COLOR=0xFFFFFF}" *)
(* IP_DEFINITION_SOURCE = "module_ref" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module object_tracker_system_object_tracker_top_0_0 (
  pixel_clk,
  rst_n,
  rgb_in,
  de_in,
  vsync_in,
  hsync_in,
  r_min,
  r_max,
  g_min,
  g_max,
  b_min,
  b_max,
  tracker_en,
  overlay_en,
  rgb_out,
  de_out,
  vsync_out,
  hsync_out,
  x_min,
  x_max,
  y_min,
  y_max,
  object_valid,
  x_center,
  y_center,
  center_valid,
  frame_count,
  pixel_result_valid
);

(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pixel_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN object_tracker_system_dvi2rgb_0_0_PixelClk, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 pixel_clk CLK" *)
input wire pixel_clk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *)
input wire rst_n;
input wire [23 : 0] rgb_in;
input wire de_in;
input wire vsync_in;
input wire hsync_in;
input wire [7 : 0] r_min;
input wire [7 : 0] r_max;
input wire [7 : 0] g_min;
input wire [7 : 0] g_max;
input wire [7 : 0] b_min;
input wire [7 : 0] b_max;
input wire tracker_en;
input wire overlay_en;
output wire [23 : 0] rgb_out;
output wire de_out;
output wire vsync_out;
output wire hsync_out;
output wire [10 : 0] x_min;
output wire [10 : 0] x_max;
output wire [9 : 0] y_min;
output wire [9 : 0] y_max;
output wire object_valid;
output wire [10 : 0] x_center;
output wire [9 : 0] y_center;
output wire center_valid;
output wire [31 : 0] frame_count;
output wire pixel_result_valid;

  object_tracker_top #(
    .H_ACTIVE(1280),
    .V_ACTIVE(720),
    .VSYNC_POLARITY(1'B1),
    .CROSSHAIR_SIZE(5),
    .BOX_COLOR(24'H00FF00),
    .CROSSHAIR_COLOR(24'HFFFFFF)
  ) inst (
    .pixel_clk(pixel_clk),
    .rst_n(rst_n),
    .rgb_in(rgb_in),
    .de_in(de_in),
    .vsync_in(vsync_in),
    .hsync_in(hsync_in),
    .r_min(r_min),
    .r_max(r_max),
    .g_min(g_min),
    .g_max(g_max),
    .b_min(b_min),
    .b_max(b_max),
    .tracker_en(tracker_en),
    .overlay_en(overlay_en),
    .rgb_out(rgb_out),
    .de_out(de_out),
    .vsync_out(vsync_out),
    .hsync_out(hsync_out),
    .x_min(x_min),
    .x_max(x_max),
    .y_min(y_min),
    .y_max(y_max),
    .object_valid(object_valid),
    .x_center(x_center),
    .y_center(y_center),
    .center_valid(center_valid),
    .frame_count(frame_count),
    .pixel_result_valid(pixel_result_valid)
  );
endmodule
