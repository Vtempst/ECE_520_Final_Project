// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Mon Dec  7 03:10:13 2026
// Host        : GilsLaptop running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/gilst/Documents/FPGAProject/object_tracker/object_tracker.gen/sources_1/bd/object_tracker_system/ip/object_tracker_system_object_tracker_top_0_0/object_tracker_system_object_tracker_top_0_0_sim_netlist.v
// Design      : object_tracker_system_object_tracker_top_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "object_tracker_system_object_tracker_top_0_0,object_tracker_top,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "object_tracker_top,Vivado 2023.1" *) 
(* NotValidForBitStream *)
module object_tracker_system_object_tracker_top_0_0
   (pixel_clk,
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
    pixel_result_valid);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 pixel_clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pixel_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN object_tracker_system_dvi2rgb_0_0_PixelClk, INSERT_VIP 0" *) input pixel_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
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

  wire [7:0]b_max;
  wire [7:0]b_min;
  wire de_in;
  wire [31:0]frame_count;
  wire [7:0]g_max;
  wire [7:0]g_min;
  wire hsync_in;
  wire object_valid;
  wire overlay_en;
  wire pixel_clk;
  wire pixel_result_valid;
  wire [7:0]r_max;
  wire [7:0]r_min;
  wire [23:0]rgb_in;
  wire [23:0]rgb_out;
  wire rst_n;
  wire tracker_en;
  wire vsync_in;
  wire [10:0]x_center;
  wire [10:0]x_max;
  wire [10:0]x_min;
  wire [9:0]y_center;
  wire [9:0]y_max;
  wire [9:0]y_min;

  assign center_valid = object_valid;
  assign de_out = de_in;
  assign hsync_out = hsync_in;
  assign vsync_out = vsync_in;
  object_tracker_system_object_tracker_top_0_0_object_tracker_top inst
       (.Q(y_max),
        .b_max(b_max),
        .b_min(b_min),
        .de_in(de_in),
        .frame_count(frame_count),
        .g_max(g_max),
        .g_min(g_min),
        .object_valid_reg(object_valid),
        .object_valid_reg_0(y_center[8]),
        .object_valid_reg_1(y_center[9]),
        .object_valid_reg_2(y_center[6]),
        .object_valid_reg_3(y_center[7]),
        .object_valid_reg_4(y_center[4]),
        .object_valid_reg_5(y_center[5]),
        .object_valid_reg_6(y_center[2]),
        .object_valid_reg_7(y_center[3]),
        .overlay_en(overlay_en),
        .pixel_clk(pixel_clk),
        .pixel_result_valid(pixel_result_valid),
        .r_max(r_max),
        .r_min(r_min),
        .rgb_in(rgb_in),
        .rgb_out(rgb_out),
        .rst_n(rst_n),
        .tracker_en(tracker_en),
        .vsync_in(vsync_in),
        .x_center(x_center),
        .\x_max_reg[10] (x_max),
        .\x_min_reg[10] (x_min),
        .y_center(y_center[1:0]),
        .\y_min_reg[9] (y_min));
endmodule

(* ORIG_REF_NAME = "bounding_box_tracker" *) 
module object_tracker_system_object_tracker_top_0_0_bounding_box_tracker
   (object_found_reg_0,
    object_valid_reg_0,
    object_valid_reg_1,
    \y_max_reg[9]_0 ,
    \y_max_reg[9]_1 ,
    \y_min_reg[9]_0 ,
    \y_min_reg[9]_1 ,
    rgb_out,
    \b_max[6] ,
    \rgb_in[7] ,
    \g_max[6] ,
    \rgb_in[15] ,
    \r_max[6] ,
    \rgb_in[23] ,
    \rgb_in[14] ,
    \g_min[7] ,
    \rgb_in[6] ,
    \b_min[7] ,
    \rgb_in[22] ,
    \r_min[7] ,
    \x_min_work_reg[10]_0 ,
    \x_max_work_reg[10]_0 ,
    \y_min_work_reg[9]_0 ,
    \y_max_work_reg[9]_0 ,
    \x_max_reg[6]_0 ,
    \x_max_reg[10]_0 ,
    \x_max_reg[9]_0 ,
    \x_max_reg[10]_1 ,
    \x_min_reg[9]_0 ,
    \x_min_reg[10]_0 ,
    \y_max_reg[6]_0 ,
    \y_max_reg[8]_0 ,
    \pixel_y_reg[9] ,
    object_valid_reg_2,
    object_valid_reg_3,
    \pixel_y_reg[8] ,
    \pixel_y_reg[7] ,
    object_valid_reg_4,
    object_valid_reg_5,
    \pixel_y_reg[6] ,
    object_valid_reg_6,
    object_valid_reg_7,
    object_valid_reg_8,
    object_valid_reg_9,
    \pixel_y_reg[6]_0 ,
    \pixel_y_reg[7]_0 ,
    \pixel_y_reg[9]_0 ,
    \pixel_y_reg[8]_0 ,
    y_center,
    \pixel_x_reg[7] ,
    object_valid_reg_10,
    object_valid_reg_11,
    \pixel_x_reg[6] ,
    object_valid_reg_12,
    \pixel_x_reg[10] ,
    object_valid_reg_13,
    object_valid_reg_14,
    object_valid_reg_15,
    object_valid_reg_16,
    object_valid_reg_17,
    object_valid_reg_18,
    \pixel_x_reg[7]_0 ,
    \pixel_x_reg[6]_0 ,
    \pixel_x_reg[10]_0 ,
    object_valid_reg_19,
    x_center,
    \pixel_x_reg[9] ,
    \x_min_reg[10]_1 ,
    S,
    \x_min_work_reg[0]_0 ,
    DI,
    \x_max_work_reg[0]_0 ,
    y_min_work0_carry__0_0,
    \y_min_work_reg[0]_0 ,
    y_max_work0_carry__0_0,
    \y_max_work_reg[0]_0 ,
    object_found_reg_1,
    pixel_clk,
    frame_end_d_reg_0,
    Q,
    rgb_in,
    color_detected,
    frame_start,
    CO,
    \rgb_out[8] ,
    \rgb_out[8]_0 ,
    \rgb_out[8]_1 ,
    \rgb_out[8]_2 ,
    \rgb_out[8]_3 ,
    \rgb_out[8]_4 ,
    overlay_en,
    tracker_en,
    vsync_in,
    rst_n,
    pixel_x0,
    b_max,
    g_max,
    r_max,
    g_min,
    b_min,
    r_min,
    vertical_crosshair0_carry,
    \rgb_out[23]_INST_0_i_2_0 ,
    \rgb_out[23]_INST_0_i_2_1 ,
    \rgb_out[23]_INST_0_i_2_2 ,
    \rgb_out[23]_INST_0_i_1_0 ,
    \rgb_out[23]_INST_0_i_1_1 ,
    \rgb_out[23]_INST_0_i_1_2 ,
    \rgb_out[23]_INST_0_i_1_3 ,
    \y_center[2] ,
    \y_center[6] ,
    \y_center[9] ,
    \x_center[2] ,
    \x_center[6] ,
    \x_center[10] ,
    D,
    \y_min_work_reg[9]_1 );
  output object_found_reg_0;
  output object_valid_reg_0;
  output [0:0]object_valid_reg_1;
  output [3:0]\y_max_reg[9]_0 ;
  output [9:0]\y_max_reg[9]_1 ;
  output [3:0]\y_min_reg[9]_0 ;
  output [9:0]\y_min_reg[9]_1 ;
  output [23:0]rgb_out;
  output [3:0]\b_max[6] ;
  output [3:0]\rgb_in[7] ;
  output [3:0]\g_max[6] ;
  output [3:0]\rgb_in[15] ;
  output [3:0]\r_max[6] ;
  output [3:0]\rgb_in[23] ;
  output [3:0]\rgb_in[14] ;
  output [3:0]\g_min[7] ;
  output [3:0]\rgb_in[6] ;
  output [3:0]\b_min[7] ;
  output [3:0]\rgb_in[22] ;
  output [3:0]\r_min[7] ;
  output [10:0]\x_min_work_reg[10]_0 ;
  output [10:0]\x_max_work_reg[10]_0 ;
  output [9:0]\y_min_work_reg[9]_0 ;
  output [9:0]\y_max_work_reg[9]_0 ;
  output [3:0]\x_max_reg[6]_0 ;
  output [10:0]\x_max_reg[10]_0 ;
  output [3:0]\x_max_reg[9]_0 ;
  output [1:0]\x_max_reg[10]_1 ;
  output [3:0]\x_min_reg[9]_0 ;
  output [10:0]\x_min_reg[10]_0 ;
  output [3:0]\y_max_reg[6]_0 ;
  output [0:0]\y_max_reg[8]_0 ;
  output [0:0]\pixel_y_reg[9] ;
  output object_valid_reg_2;
  output object_valid_reg_3;
  output [0:0]\pixel_y_reg[8] ;
  output [3:0]\pixel_y_reg[7] ;
  output object_valid_reg_4;
  output object_valid_reg_5;
  output [3:0]\pixel_y_reg[6] ;
  output object_valid_reg_6;
  output object_valid_reg_7;
  output object_valid_reg_8;
  output object_valid_reg_9;
  output [3:0]\pixel_y_reg[6]_0 ;
  output [3:0]\pixel_y_reg[7]_0 ;
  output [0:0]\pixel_y_reg[9]_0 ;
  output [0:0]\pixel_y_reg[8]_0 ;
  output [1:0]y_center;
  output [3:0]\pixel_x_reg[7] ;
  output object_valid_reg_10;
  output object_valid_reg_11;
  output [3:0]\pixel_x_reg[6] ;
  output [1:0]object_valid_reg_12;
  output [1:0]\pixel_x_reg[10] ;
  output object_valid_reg_13;
  output object_valid_reg_14;
  output object_valid_reg_15;
  output object_valid_reg_16;
  output object_valid_reg_17;
  output object_valid_reg_18;
  output [3:0]\pixel_x_reg[7]_0 ;
  output [3:0]\pixel_x_reg[6]_0 ;
  output [1:0]\pixel_x_reg[10]_0 ;
  output [1:0]object_valid_reg_19;
  output [2:0]x_center;
  output [0:0]\pixel_x_reg[9] ;
  output [0:0]\x_min_reg[10]_1 ;
  input [3:0]S;
  input [1:0]\x_min_work_reg[0]_0 ;
  input [3:0]DI;
  input [1:0]\x_max_work_reg[0]_0 ;
  input [3:0]y_min_work0_carry__0_0;
  input [0:0]\y_min_work_reg[0]_0 ;
  input [3:0]y_max_work0_carry__0_0;
  input [0:0]\y_max_work_reg[0]_0 ;
  input object_found_reg_1;
  input pixel_clk;
  input frame_end_d_reg_0;
  input [9:0]Q;
  input [23:0]rgb_in;
  input color_detected;
  input frame_start;
  input [0:0]CO;
  input [0:0]\rgb_out[8] ;
  input [0:0]\rgb_out[8]_0 ;
  input [0:0]\rgb_out[8]_1 ;
  input [0:0]\rgb_out[8]_2 ;
  input [0:0]\rgb_out[8]_3 ;
  input [0:0]\rgb_out[8]_4 ;
  input overlay_en;
  input tracker_en;
  input vsync_in;
  input rst_n;
  input pixel_x0;
  input [7:0]b_max;
  input [7:0]g_max;
  input [7:0]r_max;
  input [7:0]g_min;
  input [7:0]b_min;
  input [7:0]r_min;
  input [10:0]vertical_crosshair0_carry;
  input [0:0]\rgb_out[23]_INST_0_i_2_0 ;
  input [0:0]\rgb_out[23]_INST_0_i_2_1 ;
  input [0:0]\rgb_out[23]_INST_0_i_2_2 ;
  input [0:0]\rgb_out[23]_INST_0_i_1_0 ;
  input [0:0]\rgb_out[23]_INST_0_i_1_1 ;
  input [0:0]\rgb_out[23]_INST_0_i_1_2 ;
  input [0:0]\rgb_out[23]_INST_0_i_1_3 ;
  input [3:0]\y_center[2] ;
  input [3:0]\y_center[6] ;
  input [1:0]\y_center[9] ;
  input [3:0]\x_center[2] ;
  input [3:0]\x_center[6] ;
  input [2:0]\x_center[10] ;
  input [10:0]D;
  input [9:0]\y_min_work_reg[9]_1 ;

  wire [0:0]CO;
  wire [10:0]D;
  wire [3:0]DI;
  wire [9:0]Q;
  wire [3:0]S;
  wire [7:0]b_max;
  wire [3:0]\b_max[6] ;
  wire [7:0]b_min;
  wire [3:0]\b_min[7] ;
  wire color_detected;
  wire crosshair_x_max1;
  wire crosshair_x_min1;
  wire crosshair_y_max1;
  wire crosshair_y_min1;
  wire frame_end_d;
  wire frame_end_d_reg_0;
  wire frame_start;
  wire [7:0]g_max;
  wire [3:0]\g_max[6] ;
  wire [7:0]g_min;
  wire [3:0]\g_min[7] ;
  wire horizontal_crosshair1__6_carry__0_i_5_n_0;
  wire horizontal_crosshair1__6_carry__0_i_6_n_0;
  wire horizontal_crosshair1__6_carry_i_11_n_0;
  wire horizontal_crosshair1__6_carry_i_12_n_0;
  wire horizontal_crosshair1__6_carry_i_13_n_0;
  wire horizontal_crosshair1__6_carry_i_14_n_0;
  wire horizontal_crosshair1__6_carry_i_15_n_0;
  wire horizontal_crosshair1__6_carry_i_9_n_0;
  wire horizontal_crosshair1_carry__0_i_5_n_0;
  wire horizontal_crosshair1_carry__0_i_6_n_0;
  wire horizontal_crosshair1_carry_i_11_n_0;
  wire horizontal_crosshair1_carry_i_12_n_0;
  wire horizontal_crosshair1_carry_i_13_n_0;
  wire horizontal_crosshair1_carry_i_14_n_0;
  wire horizontal_crosshair1_carry_i_15_n_0;
  wire horizontal_crosshair1_carry_i_9_n_0;
  wire object_found_reg_0;
  wire object_found_reg_1;
  wire object_valid_i_1_n_0;
  wire object_valid_reg_0;
  wire [0:0]object_valid_reg_1;
  wire object_valid_reg_10;
  wire object_valid_reg_11;
  wire [1:0]object_valid_reg_12;
  wire object_valid_reg_13;
  wire object_valid_reg_14;
  wire object_valid_reg_15;
  wire object_valid_reg_16;
  wire object_valid_reg_17;
  wire object_valid_reg_18;
  wire [1:0]object_valid_reg_19;
  wire object_valid_reg_2;
  wire object_valid_reg_3;
  wire object_valid_reg_4;
  wire object_valid_reg_5;
  wire object_valid_reg_6;
  wire object_valid_reg_7;
  wire object_valid_reg_8;
  wire object_valid_reg_9;
  wire overlay_en;
  wire pixel_clk;
  wire pixel_x0;
  wire [1:0]\pixel_x_reg[10] ;
  wire [1:0]\pixel_x_reg[10]_0 ;
  wire [3:0]\pixel_x_reg[6] ;
  wire [3:0]\pixel_x_reg[6]_0 ;
  wire [3:0]\pixel_x_reg[7] ;
  wire [3:0]\pixel_x_reg[7]_0 ;
  wire [0:0]\pixel_x_reg[9] ;
  wire [3:0]\pixel_y_reg[6] ;
  wire [3:0]\pixel_y_reg[6]_0 ;
  wire [3:0]\pixel_y_reg[7] ;
  wire [3:0]\pixel_y_reg[7]_0 ;
  wire [0:0]\pixel_y_reg[8] ;
  wire [0:0]\pixel_y_reg[8]_0 ;
  wire [0:0]\pixel_y_reg[9] ;
  wire [0:0]\pixel_y_reg[9]_0 ;
  wire [7:0]r_max;
  wire [3:0]\r_max[6] ;
  wire [7:0]r_min;
  wire [3:0]\r_min[7] ;
  wire [23:0]rgb_in;
  wire [3:0]\rgb_in[14] ;
  wire [3:0]\rgb_in[15] ;
  wire [3:0]\rgb_in[22] ;
  wire [3:0]\rgb_in[23] ;
  wire [3:0]\rgb_in[6] ;
  wire [3:0]\rgb_in[7] ;
  wire [23:0]rgb_out;
  wire [0:0]\rgb_out[23]_INST_0_i_1_0 ;
  wire [0:0]\rgb_out[23]_INST_0_i_1_1 ;
  wire [0:0]\rgb_out[23]_INST_0_i_1_2 ;
  wire [0:0]\rgb_out[23]_INST_0_i_1_3 ;
  wire [0:0]\rgb_out[23]_INST_0_i_2_0 ;
  wire [0:0]\rgb_out[23]_INST_0_i_2_1 ;
  wire [0:0]\rgb_out[23]_INST_0_i_2_2 ;
  wire \rgb_out[23]_INST_0_i_3_n_0 ;
  wire \rgb_out[23]_INST_0_i_4_n_0 ;
  wire \rgb_out[23]_INST_0_i_5_n_0 ;
  wire [0:0]\rgb_out[8] ;
  wire [0:0]\rgb_out[8]_0 ;
  wire [0:0]\rgb_out[8]_1 ;
  wire [0:0]\rgb_out[8]_2 ;
  wire [0:0]\rgb_out[8]_3 ;
  wire [0:0]\rgb_out[8]_4 ;
  wire rst_n;
  wire tracker_en;
  wire [10:0]vertical_crosshair0_carry;
  wire vertical_crosshair1__4_carry__0_i_3_n_0;
  wire vertical_crosshair1__4_carry_i_11_n_0;
  wire vertical_crosshair1__4_carry_i_12_n_0;
  wire vertical_crosshair1__4_carry_i_13_n_0;
  wire vertical_crosshair1__4_carry_i_14_n_0;
  wire vertical_crosshair1__4_carry_i_15_n_0;
  wire vertical_crosshair1__4_carry_i_9_n_0;
  wire vertical_crosshair1_carry__0_i_3_n_0;
  wire vertical_crosshair1_carry_i_11_n_0;
  wire vertical_crosshair1_carry_i_12_n_0;
  wire vertical_crosshair1_carry_i_13_n_0;
  wire vertical_crosshair1_carry_i_14_n_0;
  wire vertical_crosshair1_carry_i_9_n_0;
  wire \video_overlay_generator_insta/box_detected__7 ;
  wire \video_overlay_generator_insta/crosshair_detected__5 ;
  wire vsync_in;
  wire [2:0]x_center;
  wire [2:0]\x_center[10] ;
  wire \x_center[10]_INST_0_i_1_n_2 ;
  wire \x_center[10]_INST_0_i_1_n_3 ;
  wire [3:0]\x_center[2] ;
  wire \x_center[2]_INST_0_i_1_n_0 ;
  wire \x_center[2]_INST_0_i_1_n_1 ;
  wire \x_center[2]_INST_0_i_1_n_2 ;
  wire \x_center[2]_INST_0_i_1_n_3 ;
  wire [3:0]\x_center[6] ;
  wire \x_center[6]_INST_0_i_1_n_0 ;
  wire \x_center[6]_INST_0_i_1_n_1 ;
  wire \x_center[6]_INST_0_i_1_n_2 ;
  wire \x_center[6]_INST_0_i_1_n_3 ;
  wire [10:0]\x_max_reg[10]_0 ;
  wire [1:0]\x_max_reg[10]_1 ;
  wire [3:0]\x_max_reg[6]_0 ;
  wire [3:0]\x_max_reg[9]_0 ;
  wire x_max_work0_carry__0_i_3_n_0;
  wire x_max_work0_carry__0_i_4_n_0;
  wire x_max_work0_carry__0_n_2;
  wire x_max_work0_carry__0_n_3;
  wire x_max_work0_carry_i_5_n_0;
  wire x_max_work0_carry_i_6_n_0;
  wire x_max_work0_carry_i_7_n_0;
  wire x_max_work0_carry_i_8_n_0;
  wire x_max_work0_carry_n_0;
  wire x_max_work0_carry_n_1;
  wire x_max_work0_carry_n_2;
  wire x_max_work0_carry_n_3;
  wire \x_max_work[10]_i_1_n_0 ;
  wire [1:0]\x_max_work_reg[0]_0 ;
  wire [10:0]\x_max_work_reg[10]_0 ;
  wire \x_min[10]_i_1_n_0 ;
  wire [10:0]\x_min_reg[10]_0 ;
  wire [0:0]\x_min_reg[10]_1 ;
  wire [3:0]\x_min_reg[9]_0 ;
  wire x_min_work0;
  wire x_min_work0_carry__0_i_1_n_0;
  wire x_min_work0_carry__0_i_2_n_0;
  wire x_min_work0_carry__0_n_2;
  wire x_min_work0_carry__0_n_3;
  wire x_min_work0_carry_i_1_n_0;
  wire x_min_work0_carry_i_2_n_0;
  wire x_min_work0_carry_i_3_n_0;
  wire x_min_work0_carry_i_4_n_0;
  wire x_min_work0_carry_n_0;
  wire x_min_work0_carry_n_1;
  wire x_min_work0_carry_n_2;
  wire x_min_work0_carry_n_3;
  wire \x_min_work[10]_i_2_n_0 ;
  wire [1:0]\x_min_work_reg[0]_0 ;
  wire [10:0]\x_min_work_reg[10]_0 ;
  wire [11:1]x_sum;
  wire [1:0]y_center;
  wire [3:0]\y_center[2] ;
  wire \y_center[2]_INST_0_i_1_n_0 ;
  wire \y_center[2]_INST_0_i_1_n_1 ;
  wire \y_center[2]_INST_0_i_1_n_2 ;
  wire \y_center[2]_INST_0_i_1_n_3 ;
  wire [3:0]\y_center[6] ;
  wire \y_center[6]_INST_0_i_1_n_0 ;
  wire \y_center[6]_INST_0_i_1_n_1 ;
  wire \y_center[6]_INST_0_i_1_n_2 ;
  wire \y_center[6]_INST_0_i_1_n_3 ;
  wire [1:0]\y_center[9] ;
  wire \y_center[9]_INST_0_i_1_n_3 ;
  wire [3:0]\y_max_reg[6]_0 ;
  wire [0:0]\y_max_reg[8]_0 ;
  wire [3:0]\y_max_reg[9]_0 ;
  wire [9:0]\y_max_reg[9]_1 ;
  wire [3:0]y_max_work0_carry__0_0;
  wire y_max_work0_carry__0_i_2_n_0;
  wire y_max_work0_carry__0_n_3;
  wire y_max_work0_carry_i_5_n_0;
  wire y_max_work0_carry_i_6_n_0;
  wire y_max_work0_carry_i_7_n_0;
  wire y_max_work0_carry_i_8_n_0;
  wire y_max_work0_carry_n_0;
  wire y_max_work0_carry_n_1;
  wire y_max_work0_carry_n_2;
  wire y_max_work0_carry_n_3;
  wire \y_max_work[9]_i_1_n_0 ;
  wire [0:0]\y_max_work_reg[0]_0 ;
  wire [9:0]\y_max_work_reg[9]_0 ;
  wire [3:0]\y_min_reg[9]_0 ;
  wire [9:0]\y_min_reg[9]_1 ;
  wire [3:0]y_min_work0_carry__0_0;
  wire y_min_work0_carry__0_i_1_n_0;
  wire y_min_work0_carry__0_n_3;
  wire y_min_work0_carry_i_1_n_0;
  wire y_min_work0_carry_i_2_n_0;
  wire y_min_work0_carry_i_3_n_0;
  wire y_min_work0_carry_i_4_n_0;
  wire y_min_work0_carry_n_0;
  wire y_min_work0_carry_n_1;
  wire y_min_work0_carry_n_2;
  wire y_min_work0_carry_n_3;
  wire \y_min_work[9]_i_1_n_0 ;
  wire [0:0]\y_min_work_reg[0]_0 ;
  wire [9:0]\y_min_work_reg[9]_0 ;
  wire [9:0]\y_min_work_reg[9]_1 ;
  wire [10:1]y_sum;
  wire [2:2]\NLW_x_center[10]_INST_0_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_x_center[10]_INST_0_i_1_O_UNCONNECTED ;
  wire [0:0]\NLW_x_center[2]_INST_0_i_1_O_UNCONNECTED ;
  wire [3:0]NLW_x_max_work0_carry_O_UNCONNECTED;
  wire [3:2]NLW_x_max_work0_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_x_max_work0_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_x_min_work0_carry_O_UNCONNECTED;
  wire [3:2]NLW_x_min_work0_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_x_min_work0_carry__0_O_UNCONNECTED;
  wire [0:0]\NLW_y_center[2]_INST_0_i_1_O_UNCONNECTED ;
  wire [3:1]\NLW_y_center[9]_INST_0_i_1_CO_UNCONNECTED ;
  wire [3:2]\NLW_y_center[9]_INST_0_i_1_O_UNCONNECTED ;
  wire [3:0]NLW_y_max_work0_carry_O_UNCONNECTED;
  wire [3:1]NLW_y_max_work0_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_y_max_work0_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_y_min_work0_carry_O_UNCONNECTED;
  wire [3:1]NLW_y_min_work0_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_y_min_work0_carry__0_O_UNCONNECTED;

  LUT4 #(
    .INIT(16'h2F02)) 
    blue_match0__3_carry_i_1
       (.I0(rgb_in[6]),
        .I1(b_min[6]),
        .I2(b_min[7]),
        .I3(rgb_in[7]),
        .O(\rgb_in[6] [3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    blue_match0__3_carry_i_2
       (.I0(rgb_in[4]),
        .I1(b_min[4]),
        .I2(b_min[5]),
        .I3(rgb_in[5]),
        .O(\rgb_in[6] [2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    blue_match0__3_carry_i_3
       (.I0(rgb_in[2]),
        .I1(b_min[2]),
        .I2(b_min[3]),
        .I3(rgb_in[3]),
        .O(\rgb_in[6] [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    blue_match0__3_carry_i_4
       (.I0(rgb_in[0]),
        .I1(b_min[0]),
        .I2(b_min[1]),
        .I3(rgb_in[1]),
        .O(\rgb_in[6] [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    blue_match0__3_carry_i_5
       (.I0(b_min[7]),
        .I1(rgb_in[7]),
        .I2(b_min[6]),
        .I3(rgb_in[6]),
        .O(\b_min[7] [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    blue_match0__3_carry_i_6
       (.I0(b_min[5]),
        .I1(rgb_in[5]),
        .I2(b_min[4]),
        .I3(rgb_in[4]),
        .O(\b_min[7] [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    blue_match0__3_carry_i_7
       (.I0(b_min[3]),
        .I1(rgb_in[3]),
        .I2(b_min[2]),
        .I3(rgb_in[2]),
        .O(\b_min[7] [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    blue_match0__3_carry_i_8
       (.I0(b_min[1]),
        .I1(rgb_in[1]),
        .I2(b_min[0]),
        .I3(rgb_in[0]),
        .O(\b_min[7] [0]));
  LUT4 #(
    .INIT(16'h2F02)) 
    blue_match0_carry_i_1
       (.I0(b_max[6]),
        .I1(rgb_in[6]),
        .I2(rgb_in[7]),
        .I3(b_max[7]),
        .O(\b_max[6] [3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    blue_match0_carry_i_2
       (.I0(b_max[4]),
        .I1(rgb_in[4]),
        .I2(rgb_in[5]),
        .I3(b_max[5]),
        .O(\b_max[6] [2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    blue_match0_carry_i_3
       (.I0(b_max[2]),
        .I1(rgb_in[2]),
        .I2(rgb_in[3]),
        .I3(b_max[3]),
        .O(\b_max[6] [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    blue_match0_carry_i_4
       (.I0(b_max[0]),
        .I1(rgb_in[0]),
        .I2(rgb_in[1]),
        .I3(b_max[1]),
        .O(\b_max[6] [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    blue_match0_carry_i_5
       (.I0(rgb_in[7]),
        .I1(b_max[7]),
        .I2(rgb_in[6]),
        .I3(b_max[6]),
        .O(\rgb_in[7] [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    blue_match0_carry_i_6
       (.I0(rgb_in[5]),
        .I1(b_max[5]),
        .I2(rgb_in[4]),
        .I3(b_max[4]),
        .O(\rgb_in[7] [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    blue_match0_carry_i_7
       (.I0(rgb_in[3]),
        .I1(b_max[3]),
        .I2(rgb_in[2]),
        .I3(b_max[2]),
        .O(\rgb_in[7] [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    blue_match0_carry_i_8
       (.I0(rgb_in[1]),
        .I1(b_max[1]),
        .I2(rgb_in[0]),
        .I3(b_max[0]),
        .O(\rgb_in[7] [0]));
  LUT2 #(
    .INIT(4'h9)) 
    bottom_edge0_carry_i_1
       (.I0(\y_max_reg[9]_1 [9]),
        .I1(Q[9]),
        .O(\y_max_reg[9]_0 [3]));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    bottom_edge0_carry_i_2
       (.I0(\y_max_reg[9]_1 [8]),
        .I1(Q[8]),
        .I2(\y_max_reg[9]_1 [7]),
        .I3(Q[7]),
        .I4(Q[6]),
        .I5(\y_max_reg[9]_1 [6]),
        .O(\y_max_reg[9]_0 [2]));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    bottom_edge0_carry_i_3
       (.I0(\y_max_reg[9]_1 [5]),
        .I1(Q[5]),
        .I2(\y_max_reg[9]_1 [4]),
        .I3(Q[4]),
        .I4(Q[3]),
        .I5(\y_max_reg[9]_1 [3]),
        .O(\y_max_reg[9]_0 [1]));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    bottom_edge0_carry_i_4
       (.I0(\y_max_reg[9]_1 [2]),
        .I1(Q[2]),
        .I2(\y_max_reg[9]_1 [1]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\y_max_reg[9]_1 [0]),
        .O(\y_max_reg[9]_0 [0]));
  FDRE frame_end_d_reg
       (.C(pixel_clk),
        .CE(1'b1),
        .D(frame_end_d_reg_0),
        .Q(frame_end_d),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h2F02)) 
    green_match0__3_carry_i_1
       (.I0(rgb_in[14]),
        .I1(g_min[6]),
        .I2(g_min[7]),
        .I3(rgb_in[15]),
        .O(\rgb_in[14] [3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    green_match0__3_carry_i_2
       (.I0(rgb_in[12]),
        .I1(g_min[4]),
        .I2(g_min[5]),
        .I3(rgb_in[13]),
        .O(\rgb_in[14] [2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    green_match0__3_carry_i_3
       (.I0(rgb_in[10]),
        .I1(g_min[2]),
        .I2(g_min[3]),
        .I3(rgb_in[11]),
        .O(\rgb_in[14] [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    green_match0__3_carry_i_4
       (.I0(rgb_in[8]),
        .I1(g_min[0]),
        .I2(g_min[1]),
        .I3(rgb_in[9]),
        .O(\rgb_in[14] [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    green_match0__3_carry_i_5
       (.I0(g_min[7]),
        .I1(rgb_in[15]),
        .I2(g_min[6]),
        .I3(rgb_in[14]),
        .O(\g_min[7] [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    green_match0__3_carry_i_6
       (.I0(g_min[5]),
        .I1(rgb_in[13]),
        .I2(g_min[4]),
        .I3(rgb_in[12]),
        .O(\g_min[7] [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    green_match0__3_carry_i_7
       (.I0(g_min[3]),
        .I1(rgb_in[11]),
        .I2(g_min[2]),
        .I3(rgb_in[10]),
        .O(\g_min[7] [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    green_match0__3_carry_i_8
       (.I0(g_min[1]),
        .I1(rgb_in[9]),
        .I2(g_min[0]),
        .I3(rgb_in[8]),
        .O(\g_min[7] [0]));
  LUT4 #(
    .INIT(16'h2F02)) 
    green_match0_carry_i_1
       (.I0(g_max[6]),
        .I1(rgb_in[14]),
        .I2(rgb_in[15]),
        .I3(g_max[7]),
        .O(\g_max[6] [3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    green_match0_carry_i_2
       (.I0(g_max[4]),
        .I1(rgb_in[12]),
        .I2(rgb_in[13]),
        .I3(g_max[5]),
        .O(\g_max[6] [2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    green_match0_carry_i_3
       (.I0(g_max[2]),
        .I1(rgb_in[10]),
        .I2(rgb_in[11]),
        .I3(g_max[3]),
        .O(\g_max[6] [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    green_match0_carry_i_4
       (.I0(g_max[0]),
        .I1(rgb_in[8]),
        .I2(rgb_in[9]),
        .I3(g_max[1]),
        .O(\g_max[6] [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    green_match0_carry_i_5
       (.I0(rgb_in[15]),
        .I1(g_max[7]),
        .I2(g_max[6]),
        .I3(rgb_in[14]),
        .O(\rgb_in[15] [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    green_match0_carry_i_6
       (.I0(rgb_in[13]),
        .I1(g_max[5]),
        .I2(g_max[4]),
        .I3(rgb_in[12]),
        .O(\rgb_in[15] [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    green_match0_carry_i_7
       (.I0(rgb_in[11]),
        .I1(g_max[3]),
        .I2(g_max[2]),
        .I3(rgb_in[10]),
        .O(\rgb_in[15] [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    green_match0_carry_i_8
       (.I0(rgb_in[9]),
        .I1(g_max[1]),
        .I2(g_max[0]),
        .I3(rgb_in[8]),
        .O(\rgb_in[15] [0]));
  LUT3 #(
    .INIT(8'h87)) 
    horizontal_crosshair0_carry_i_1
       (.I0(y_sum[10]),
        .I1(object_valid_reg_0),
        .I2(Q[9]),
        .O(object_valid_reg_1));
  LUT6 #(
    .INIT(64'hA2AAA2AAA2A0A8A0)) 
    horizontal_crosshair1__6_carry__0_i_1
       (.I0(vertical_crosshair0_carry[10]),
        .I1(x_sum[11]),
        .I2(crosshair_x_min1),
        .I3(object_valid_reg_0),
        .I4(x_sum[10]),
        .I5(horizontal_crosshair1__6_carry__0_i_5_n_0),
        .O(\pixel_x_reg[10]_0 [1]));
  LUT6 #(
    .INIT(64'hFF2BFFFCAA00AA28)) 
    horizontal_crosshair1__6_carry__0_i_2
       (.I0(vertical_crosshair0_carry[8]),
        .I1(horizontal_crosshair1__6_carry__0_i_6_n_0),
        .I2(object_valid_reg_13),
        .I3(crosshair_x_min1),
        .I4(object_valid_reg_14),
        .I5(vertical_crosshair0_carry[9]),
        .O(\pixel_x_reg[10]_0 [0]));
  LUT6 #(
    .INIT(64'h20202313DFDFDCEC)) 
    horizontal_crosshair1__6_carry__0_i_3
       (.I0(x_sum[11]),
        .I1(crosshair_x_min1),
        .I2(object_valid_reg_0),
        .I3(x_sum[10]),
        .I4(horizontal_crosshair1__6_carry__0_i_5_n_0),
        .I5(vertical_crosshair0_carry[10]),
        .O(object_valid_reg_19[1]));
  LUT6 #(
    .INIT(64'h200110020220CDDC)) 
    horizontal_crosshair1__6_carry__0_i_4
       (.I0(object_valid_reg_14),
        .I1(crosshair_x_min1),
        .I2(object_valid_reg_13),
        .I3(horizontal_crosshair1__6_carry__0_i_6_n_0),
        .I4(vertical_crosshair0_carry[9]),
        .I5(vertical_crosshair0_carry[8]),
        .O(object_valid_reg_19[0]));
  LUT6 #(
    .INIT(64'hFFFFFFFEF0F0F0F0)) 
    horizontal_crosshair1__6_carry__0_i_5
       (.I0(x_sum[8]),
        .I1(x_sum[6]),
        .I2(horizontal_crosshair1__6_carry_i_13_n_0),
        .I3(x_sum[7]),
        .I4(x_sum[9]),
        .I5(object_valid_reg_0),
        .O(horizontal_crosshair1__6_carry__0_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'hFFFECCCC)) 
    horizontal_crosshair1__6_carry__0_i_6
       (.I0(x_sum[7]),
        .I1(horizontal_crosshair1__6_carry_i_13_n_0),
        .I2(x_sum[6]),
        .I3(x_sum[8]),
        .I4(object_valid_reg_0),
        .O(horizontal_crosshair1__6_carry__0_i_6_n_0));
  LUT6 #(
    .INIT(64'hFF2BFFFCAA00AA28)) 
    horizontal_crosshair1__6_carry_i_1
       (.I0(vertical_crosshair0_carry[6]),
        .I1(horizontal_crosshair1__6_carry_i_9_n_0),
        .I2(object_valid_reg_15),
        .I3(crosshair_x_min1),
        .I4(object_valid_reg_16),
        .I5(vertical_crosshair0_carry[7]),
        .O(\pixel_x_reg[6]_0 [3]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h007F)) 
    horizontal_crosshair1__6_carry_i_10
       (.I0(x_sum[3]),
        .I1(object_valid_reg_0),
        .I2(x_sum[2]),
        .I3(horizontal_crosshair1__6_carry_i_14_n_0),
        .O(crosshair_x_min1));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hFFE00000)) 
    horizontal_crosshair1__6_carry_i_11
       (.I0(x_sum[1]),
        .I1(x_sum[2]),
        .I2(x_sum[3]),
        .I3(x_sum[4]),
        .I4(object_valid_reg_0),
        .O(horizontal_crosshair1__6_carry_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hE0)) 
    horizontal_crosshair1__6_carry_i_12
       (.I0(x_sum[1]),
        .I1(x_sum[2]),
        .I2(object_valid_reg_0),
        .O(horizontal_crosshair1__6_carry_i_12_n_0));
  LUT6 #(
    .INIT(64'hFFFFEEEA00000000)) 
    horizontal_crosshair1__6_carry_i_13
       (.I0(x_sum[4]),
        .I1(x_sum[3]),
        .I2(x_sum[2]),
        .I3(x_sum[1]),
        .I4(x_sum[5]),
        .I5(object_valid_reg_0),
        .O(horizontal_crosshair1__6_carry_i_13_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFF0F0F0E0)) 
    horizontal_crosshair1__6_carry_i_14
       (.I0(x_sum[8]),
        .I1(x_sum[9]),
        .I2(object_valid_reg_0),
        .I3(x_sum[10]),
        .I4(x_sum[11]),
        .I5(horizontal_crosshair1__6_carry_i_15_n_0),
        .O(horizontal_crosshair1__6_carry_i_14_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hF0F0F0E0)) 
    horizontal_crosshair1__6_carry_i_15
       (.I0(x_sum[7]),
        .I1(x_sum[6]),
        .I2(object_valid_reg_0),
        .I3(x_sum[5]),
        .I4(x_sum[4]),
        .O(horizontal_crosshair1__6_carry_i_15_n_0));
  LUT6 #(
    .INIT(64'hCEEFFFFC88888AA8)) 
    horizontal_crosshair1__6_carry_i_2
       (.I0(vertical_crosshair0_carry[4]),
        .I1(crosshair_x_min1),
        .I2(object_valid_reg_17),
        .I3(horizontal_crosshair1__6_carry_i_11_n_0),
        .I4(object_valid_reg_18),
        .I5(vertical_crosshair0_carry[5]),
        .O(\pixel_x_reg[6]_0 [2]));
  LUT6 #(
    .INIT(64'hEFFFFCCE888AA888)) 
    horizontal_crosshair1__6_carry_i_3
       (.I0(vertical_crosshair0_carry[2]),
        .I1(crosshair_x_min1),
        .I2(horizontal_crosshair1__6_carry_i_12_n_0),
        .I3(object_valid_reg_10),
        .I4(object_valid_reg_11),
        .I5(vertical_crosshair0_carry[3]),
        .O(\pixel_x_reg[6]_0 [1]));
  LUT6 #(
    .INIT(64'hECFCFCCC88A88888)) 
    horizontal_crosshair1__6_carry_i_4
       (.I0(vertical_crosshair0_carry[0]),
        .I1(crosshair_x_min1),
        .I2(object_valid_reg_0),
        .I3(x_sum[2]),
        .I4(x_sum[1]),
        .I5(vertical_crosshair0_carry[1]),
        .O(\pixel_x_reg[6]_0 [0]));
  LUT6 #(
    .INIT(64'h200110020220CDDC)) 
    horizontal_crosshair1__6_carry_i_5
       (.I0(object_valid_reg_16),
        .I1(crosshair_x_min1),
        .I2(object_valid_reg_15),
        .I3(horizontal_crosshair1__6_carry_i_9_n_0),
        .I4(vertical_crosshair0_carry[7]),
        .I5(vertical_crosshair0_carry[6]),
        .O(\pixel_x_reg[7]_0 [3]));
  LUT6 #(
    .INIT(64'h4001014014AA00BE)) 
    horizontal_crosshair1__6_carry_i_6
       (.I0(crosshair_x_min1),
        .I1(horizontal_crosshair1__6_carry_i_11_n_0),
        .I2(object_valid_reg_17),
        .I3(vertical_crosshair0_carry[5]),
        .I4(object_valid_reg_18),
        .I5(vertical_crosshair0_carry[4]),
        .O(\pixel_x_reg[7]_0 [2]));
  LUT6 #(
    .INIT(64'h0014140040AB01EA)) 
    horizontal_crosshair1__6_carry_i_7
       (.I0(crosshair_x_min1),
        .I1(horizontal_crosshair1__6_carry_i_12_n_0),
        .I2(object_valid_reg_10),
        .I3(vertical_crosshair0_carry[3]),
        .I4(object_valid_reg_11),
        .I5(vertical_crosshair0_carry[2]),
        .O(\pixel_x_reg[7]_0 [1]));
  LUT6 #(
    .INIT(64'h001F00400080FF20)) 
    horizontal_crosshair1__6_carry_i_8
       (.I0(x_sum[1]),
        .I1(x_sum[2]),
        .I2(object_valid_reg_0),
        .I3(crosshair_x_min1),
        .I4(vertical_crosshair0_carry[1]),
        .I5(vertical_crosshair0_carry[0]),
        .O(\pixel_x_reg[7]_0 [0]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hEA)) 
    horizontal_crosshair1__6_carry_i_9
       (.I0(horizontal_crosshair1__6_carry_i_13_n_0),
        .I1(x_sum[6]),
        .I2(object_valid_reg_0),
        .O(horizontal_crosshair1__6_carry_i_9_n_0));
  LUT6 #(
    .INIT(64'h00000000BFEAAAAA)) 
    horizontal_crosshair1_carry__0_i_1
       (.I0(crosshair_x_max1),
        .I1(horizontal_crosshair1_carry__0_i_5_n_0),
        .I2(x_sum[10]),
        .I3(x_sum[11]),
        .I4(object_valid_reg_0),
        .I5(vertical_crosshair0_carry[10]),
        .O(object_valid_reg_12[1]));
  LUT6 #(
    .INIT(64'h0000000003717130)) 
    horizontal_crosshair1_carry__0_i_2
       (.I0(vertical_crosshair0_carry[8]),
        .I1(vertical_crosshair0_carry[9]),
        .I2(object_valid_reg_14),
        .I3(object_valid_reg_13),
        .I4(horizontal_crosshair1_carry__0_i_6_n_0),
        .I5(crosshair_x_max1),
        .O(object_valid_reg_12[0]));
  LUT6 #(
    .INIT(64'h9AAAA99999999999)) 
    horizontal_crosshair1_carry__0_i_3
       (.I0(vertical_crosshair0_carry[10]),
        .I1(crosshair_x_max1),
        .I2(horizontal_crosshair1_carry__0_i_5_n_0),
        .I3(x_sum[10]),
        .I4(x_sum[11]),
        .I5(object_valid_reg_0),
        .O(\pixel_x_reg[10] [1]));
  LUT6 #(
    .INIT(64'h0220011054466445)) 
    horizontal_crosshair1_carry__0_i_4
       (.I0(vertical_crosshair0_carry[9]),
        .I1(crosshair_x_max1),
        .I2(horizontal_crosshair1_carry__0_i_6_n_0),
        .I3(object_valid_reg_13),
        .I4(object_valid_reg_14),
        .I5(vertical_crosshair0_carry[8]),
        .O(\pixel_x_reg[10] [0]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    horizontal_crosshair1_carry__0_i_5
       (.I0(x_sum[9]),
        .I1(x_sum[7]),
        .I2(horizontal_crosshair1_carry_i_13_n_0),
        .I3(object_valid_reg_0),
        .I4(x_sum[6]),
        .I5(x_sum[8]),
        .O(horizontal_crosshair1_carry__0_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    horizontal_crosshair1_carry__0_i_6
       (.I0(x_sum[8]),
        .I1(x_sum[6]),
        .I2(object_valid_reg_0),
        .I3(horizontal_crosshair1_carry_i_13_n_0),
        .I4(x_sum[7]),
        .O(horizontal_crosshair1_carry__0_i_6_n_0));
  LUT6 #(
    .INIT(64'h7777777703717130)) 
    horizontal_crosshair1_carry_i_1
       (.I0(vertical_crosshair0_carry[6]),
        .I1(vertical_crosshair0_carry[7]),
        .I2(object_valid_reg_16),
        .I3(object_valid_reg_15),
        .I4(horizontal_crosshair1_carry_i_9_n_0),
        .I5(crosshair_x_max1),
        .O(\pixel_x_reg[6] [3]));
  LUT6 #(
    .INIT(64'hFF00FE0080000000)) 
    horizontal_crosshair1_carry_i_10
       (.I0(horizontal_crosshair1_carry_i_14_n_0),
        .I1(x_sum[10]),
        .I2(horizontal_crosshair1_carry__0_i_6_n_0),
        .I3(object_valid_reg_0),
        .I4(x_sum[9]),
        .I5(x_sum[11]),
        .O(crosshair_x_max1));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h88808080)) 
    horizontal_crosshair1_carry_i_11
       (.I0(x_sum[4]),
        .I1(object_valid_reg_0),
        .I2(x_sum[3]),
        .I3(x_sum[2]),
        .I4(x_sum[1]),
        .O(horizontal_crosshair1_carry_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'h80)) 
    horizontal_crosshair1_carry_i_12
       (.I0(x_sum[2]),
        .I1(x_sum[1]),
        .I2(object_valid_reg_0),
        .O(horizontal_crosshair1_carry_i_12_n_0));
  LUT6 #(
    .INIT(64'hAA80000000000000)) 
    horizontal_crosshair1_carry_i_13
       (.I0(x_sum[5]),
        .I1(x_sum[1]),
        .I2(x_sum[2]),
        .I3(x_sum[3]),
        .I4(object_valid_reg_0),
        .I5(x_sum[4]),
        .O(horizontal_crosshair1_carry_i_13_n_0));
  LUT6 #(
    .INIT(64'h0000800080000000)) 
    horizontal_crosshair1_carry_i_14
       (.I0(horizontal_crosshair1_carry_i_15_n_0),
        .I1(object_valid_reg_0),
        .I2(x_sum[8]),
        .I3(x_sum[7]),
        .I4(horizontal_crosshair1_carry_i_13_n_0),
        .I5(x_sum[6]),
        .O(horizontal_crosshair1_carry_i_14_n_0));
  LUT6 #(
    .INIT(64'h0000000000800000)) 
    horizontal_crosshair1_carry_i_15
       (.I0(object_valid_reg_0),
        .I1(x_sum[5]),
        .I2(x_sum[4]),
        .I3(x_sum[3]),
        .I4(x_sum[2]),
        .I5(x_sum[1]),
        .O(horizontal_crosshair1_carry_i_15_n_0));
  LUT6 #(
    .INIT(64'h7777777703717130)) 
    horizontal_crosshair1_carry_i_2
       (.I0(vertical_crosshair0_carry[4]),
        .I1(vertical_crosshair0_carry[5]),
        .I2(object_valid_reg_18),
        .I3(object_valid_reg_17),
        .I4(horizontal_crosshair1_carry_i_11_n_0),
        .I5(crosshair_x_max1),
        .O(\pixel_x_reg[6] [2]));
  LUT6 #(
    .INIT(64'h7777777717030371)) 
    horizontal_crosshair1_carry_i_3
       (.I0(vertical_crosshair0_carry[2]),
        .I1(vertical_crosshair0_carry[3]),
        .I2(object_valid_reg_11),
        .I3(horizontal_crosshair1_carry_i_12_n_0),
        .I4(object_valid_reg_10),
        .I5(crosshair_x_max1),
        .O(\pixel_x_reg[6] [1]));
  LUT6 #(
    .INIT(64'h7777777701317111)) 
    horizontal_crosshair1_carry_i_4
       (.I0(vertical_crosshair0_carry[0]),
        .I1(vertical_crosshair0_carry[1]),
        .I2(object_valid_reg_0),
        .I3(x_sum[2]),
        .I4(x_sum[1]),
        .I5(crosshair_x_max1),
        .O(\pixel_x_reg[6] [0]));
  LUT6 #(
    .INIT(64'h8AA8899810022001)) 
    horizontal_crosshair1_carry_i_5
       (.I0(vertical_crosshair0_carry[7]),
        .I1(crosshair_x_max1),
        .I2(horizontal_crosshair1_carry_i_9_n_0),
        .I3(object_valid_reg_15),
        .I4(object_valid_reg_16),
        .I5(vertical_crosshair0_carry[6]),
        .O(\pixel_x_reg[7] [3]));
  LUT6 #(
    .INIT(64'h8AA8899810022001)) 
    horizontal_crosshair1_carry_i_6
       (.I0(vertical_crosshair0_carry[5]),
        .I1(crosshair_x_max1),
        .I2(horizontal_crosshair1_carry_i_11_n_0),
        .I3(object_valid_reg_17),
        .I4(object_valid_reg_18),
        .I5(vertical_crosshair0_carry[4]),
        .O(\pixel_x_reg[7] [2]));
  LUT6 #(
    .INIT(64'h988AA88901100220)) 
    horizontal_crosshair1_carry_i_7
       (.I0(vertical_crosshair0_carry[3]),
        .I1(crosshair_x_max1),
        .I2(object_valid_reg_10),
        .I3(horizontal_crosshair1_carry_i_12_n_0),
        .I4(object_valid_reg_11),
        .I5(vertical_crosshair0_carry[2]),
        .O(\pixel_x_reg[7] [1]));
  LUT6 #(
    .INIT(64'h8A89999910200000)) 
    horizontal_crosshair1_carry_i_8
       (.I0(vertical_crosshair0_carry[1]),
        .I1(crosshair_x_max1),
        .I2(x_sum[1]),
        .I3(x_sum[2]),
        .I4(object_valid_reg_0),
        .I5(vertical_crosshair0_carry[0]),
        .O(\pixel_x_reg[7] [0]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h80)) 
    horizontal_crosshair1_carry_i_9
       (.I0(x_sum[6]),
        .I1(object_valid_reg_0),
        .I2(horizontal_crosshair1_carry_i_13_n_0),
        .O(horizontal_crosshair1_carry_i_9_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    left_edge0_carry_i_1
       (.I0(\x_min_reg[10]_0 [9]),
        .I1(vertical_crosshair0_carry[9]),
        .I2(\x_min_reg[10]_0 [10]),
        .I3(vertical_crosshair0_carry[10]),
        .O(\x_min_reg[9]_0 [3]));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    left_edge0_carry_i_2
       (.I0(\x_min_reg[10]_0 [8]),
        .I1(vertical_crosshair0_carry[8]),
        .I2(\x_min_reg[10]_0 [7]),
        .I3(vertical_crosshair0_carry[7]),
        .I4(vertical_crosshair0_carry[6]),
        .I5(\x_min_reg[10]_0 [6]),
        .O(\x_min_reg[9]_0 [2]));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    left_edge0_carry_i_3
       (.I0(\x_min_reg[10]_0 [5]),
        .I1(vertical_crosshair0_carry[5]),
        .I2(\x_min_reg[10]_0 [4]),
        .I3(vertical_crosshair0_carry[4]),
        .I4(vertical_crosshair0_carry[3]),
        .I5(\x_min_reg[10]_0 [3]),
        .O(\x_min_reg[9]_0 [1]));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    left_edge0_carry_i_4
       (.I0(\x_min_reg[10]_0 [2]),
        .I1(vertical_crosshair0_carry[2]),
        .I2(\x_min_reg[10]_0 [1]),
        .I3(vertical_crosshair0_carry[1]),
        .I4(vertical_crosshair0_carry[0]),
        .I5(\x_min_reg[10]_0 [0]),
        .O(\x_min_reg[9]_0 [0]));
  LUT4 #(
    .INIT(16'h2F02)) 
    left_edge1_carry__0_i_1
       (.I0(\y_max_reg[9]_1 [8]),
        .I1(Q[8]),
        .I2(Q[9]),
        .I3(\y_max_reg[9]_1 [9]),
        .O(\y_max_reg[8]_0 ));
  LUT4 #(
    .INIT(16'h2F02)) 
    left_edge1_carry_i_1
       (.I0(\y_max_reg[9]_1 [6]),
        .I1(Q[6]),
        .I2(Q[7]),
        .I3(\y_max_reg[9]_1 [7]),
        .O(\y_max_reg[6]_0 [3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    left_edge1_carry_i_2
       (.I0(\y_max_reg[9]_1 [4]),
        .I1(Q[4]),
        .I2(Q[5]),
        .I3(\y_max_reg[9]_1 [5]),
        .O(\y_max_reg[6]_0 [2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    left_edge1_carry_i_3
       (.I0(\y_max_reg[9]_1 [2]),
        .I1(Q[2]),
        .I2(Q[3]),
        .I3(\y_max_reg[9]_1 [3]),
        .O(\y_max_reg[6]_0 [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    left_edge1_carry_i_4
       (.I0(\y_max_reg[9]_1 [0]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\y_max_reg[9]_1 [1]),
        .O(\y_max_reg[6]_0 [0]));
  FDRE object_found_reg
       (.C(pixel_clk),
        .CE(1'b1),
        .D(object_found_reg_1),
        .Q(object_found_reg_0),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hE2000000)) 
    object_valid_i_1
       (.I0(object_valid_reg_0),
        .I1(frame_end_d),
        .I2(object_found_reg_0),
        .I3(tracker_en),
        .I4(rst_n),
        .O(object_valid_i_1_n_0));
  FDRE object_valid_reg
       (.C(pixel_clk),
        .CE(1'b1),
        .D(object_valid_i_1_n_0),
        .Q(object_valid_reg_0),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h2F02)) 
    red_match0__3_carry_i_1
       (.I0(rgb_in[22]),
        .I1(r_min[6]),
        .I2(r_min[7]),
        .I3(rgb_in[23]),
        .O(\rgb_in[22] [3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    red_match0__3_carry_i_2
       (.I0(rgb_in[20]),
        .I1(r_min[4]),
        .I2(r_min[5]),
        .I3(rgb_in[21]),
        .O(\rgb_in[22] [2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    red_match0__3_carry_i_3
       (.I0(rgb_in[18]),
        .I1(r_min[2]),
        .I2(r_min[3]),
        .I3(rgb_in[19]),
        .O(\rgb_in[22] [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    red_match0__3_carry_i_4
       (.I0(rgb_in[16]),
        .I1(r_min[0]),
        .I2(r_min[1]),
        .I3(rgb_in[17]),
        .O(\rgb_in[22] [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    red_match0__3_carry_i_5
       (.I0(r_min[7]),
        .I1(rgb_in[23]),
        .I2(r_min[6]),
        .I3(rgb_in[22]),
        .O(\r_min[7] [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    red_match0__3_carry_i_6
       (.I0(r_min[5]),
        .I1(rgb_in[21]),
        .I2(r_min[4]),
        .I3(rgb_in[20]),
        .O(\r_min[7] [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    red_match0__3_carry_i_7
       (.I0(r_min[3]),
        .I1(rgb_in[19]),
        .I2(r_min[2]),
        .I3(rgb_in[18]),
        .O(\r_min[7] [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    red_match0__3_carry_i_8
       (.I0(r_min[1]),
        .I1(rgb_in[17]),
        .I2(r_min[0]),
        .I3(rgb_in[16]),
        .O(\r_min[7] [0]));
  LUT4 #(
    .INIT(16'h2F02)) 
    red_match0_carry_i_1
       (.I0(r_max[6]),
        .I1(rgb_in[22]),
        .I2(rgb_in[23]),
        .I3(r_max[7]),
        .O(\r_max[6] [3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    red_match0_carry_i_2
       (.I0(r_max[4]),
        .I1(rgb_in[20]),
        .I2(rgb_in[21]),
        .I3(r_max[5]),
        .O(\r_max[6] [2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    red_match0_carry_i_3
       (.I0(r_max[2]),
        .I1(rgb_in[18]),
        .I2(rgb_in[19]),
        .I3(r_max[3]),
        .O(\r_max[6] [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    red_match0_carry_i_4
       (.I0(r_max[0]),
        .I1(rgb_in[16]),
        .I2(rgb_in[17]),
        .I3(r_max[1]),
        .O(\r_max[6] [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    red_match0_carry_i_5
       (.I0(rgb_in[23]),
        .I1(r_max[7]),
        .I2(r_max[6]),
        .I3(rgb_in[22]),
        .O(\rgb_in[23] [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    red_match0_carry_i_6
       (.I0(rgb_in[21]),
        .I1(r_max[5]),
        .I2(r_max[4]),
        .I3(rgb_in[20]),
        .O(\rgb_in[23] [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    red_match0_carry_i_7
       (.I0(rgb_in[19]),
        .I1(r_max[3]),
        .I2(r_max[2]),
        .I3(rgb_in[18]),
        .O(\rgb_in[23] [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    red_match0_carry_i_8
       (.I0(rgb_in[17]),
        .I1(r_max[1]),
        .I2(r_max[0]),
        .I3(rgb_in[16]),
        .O(\rgb_in[23] [0]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hF4)) 
    \rgb_out[0]_INST_0 
       (.I0(\video_overlay_generator_insta/box_detected__7 ),
        .I1(rgb_in[0]),
        .I2(\video_overlay_generator_insta/crosshair_detected__5 ),
        .O(rgb_out[0]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \rgb_out[10]_INST_0 
       (.I0(\video_overlay_generator_insta/crosshair_detected__5 ),
        .I1(\video_overlay_generator_insta/box_detected__7 ),
        .I2(rgb_in[10]),
        .O(rgb_out[10]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \rgb_out[11]_INST_0 
       (.I0(\video_overlay_generator_insta/crosshair_detected__5 ),
        .I1(\video_overlay_generator_insta/box_detected__7 ),
        .I2(rgb_in[11]),
        .O(rgb_out[11]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \rgb_out[12]_INST_0 
       (.I0(\video_overlay_generator_insta/crosshair_detected__5 ),
        .I1(\video_overlay_generator_insta/box_detected__7 ),
        .I2(rgb_in[12]),
        .O(rgb_out[12]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \rgb_out[13]_INST_0 
       (.I0(\video_overlay_generator_insta/crosshair_detected__5 ),
        .I1(\video_overlay_generator_insta/box_detected__7 ),
        .I2(rgb_in[13]),
        .O(rgb_out[13]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \rgb_out[14]_INST_0 
       (.I0(\video_overlay_generator_insta/crosshair_detected__5 ),
        .I1(\video_overlay_generator_insta/box_detected__7 ),
        .I2(rgb_in[14]),
        .O(rgb_out[14]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \rgb_out[15]_INST_0 
       (.I0(\video_overlay_generator_insta/crosshair_detected__5 ),
        .I1(\video_overlay_generator_insta/box_detected__7 ),
        .I2(rgb_in[15]),
        .O(rgb_out[15]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hF4)) 
    \rgb_out[16]_INST_0 
       (.I0(\video_overlay_generator_insta/box_detected__7 ),
        .I1(rgb_in[16]),
        .I2(\video_overlay_generator_insta/crosshair_detected__5 ),
        .O(rgb_out[16]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hF4)) 
    \rgb_out[17]_INST_0 
       (.I0(\video_overlay_generator_insta/box_detected__7 ),
        .I1(rgb_in[17]),
        .I2(\video_overlay_generator_insta/crosshair_detected__5 ),
        .O(rgb_out[17]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hF4)) 
    \rgb_out[18]_INST_0 
       (.I0(\video_overlay_generator_insta/box_detected__7 ),
        .I1(rgb_in[18]),
        .I2(\video_overlay_generator_insta/crosshair_detected__5 ),
        .O(rgb_out[18]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hF4)) 
    \rgb_out[19]_INST_0 
       (.I0(\video_overlay_generator_insta/box_detected__7 ),
        .I1(rgb_in[19]),
        .I2(\video_overlay_generator_insta/crosshair_detected__5 ),
        .O(rgb_out[19]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hF4)) 
    \rgb_out[1]_INST_0 
       (.I0(\video_overlay_generator_insta/box_detected__7 ),
        .I1(rgb_in[1]),
        .I2(\video_overlay_generator_insta/crosshair_detected__5 ),
        .O(rgb_out[1]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hF4)) 
    \rgb_out[20]_INST_0 
       (.I0(\video_overlay_generator_insta/box_detected__7 ),
        .I1(rgb_in[20]),
        .I2(\video_overlay_generator_insta/crosshair_detected__5 ),
        .O(rgb_out[20]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hF4)) 
    \rgb_out[21]_INST_0 
       (.I0(\video_overlay_generator_insta/box_detected__7 ),
        .I1(rgb_in[21]),
        .I2(\video_overlay_generator_insta/crosshair_detected__5 ),
        .O(rgb_out[21]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hF4)) 
    \rgb_out[22]_INST_0 
       (.I0(\video_overlay_generator_insta/box_detected__7 ),
        .I1(rgb_in[22]),
        .I2(\video_overlay_generator_insta/crosshair_detected__5 ),
        .O(rgb_out[22]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hF4)) 
    \rgb_out[23]_INST_0 
       (.I0(\video_overlay_generator_insta/box_detected__7 ),
        .I1(rgb_in[23]),
        .I2(\video_overlay_generator_insta/crosshair_detected__5 ),
        .O(rgb_out[23]));
  LUT6 #(
    .INIT(64'hEAEAEAAA00000000)) 
    \rgb_out[23]_INST_0_i_1 
       (.I0(\rgb_out[23]_INST_0_i_3_n_0 ),
        .I1(CO),
        .I2(\rgb_out[8] ),
        .I3(\rgb_out[8]_0 ),
        .I4(\rgb_out[8]_1 ),
        .I5(\rgb_out[23]_INST_0_i_4_n_0 ),
        .O(\video_overlay_generator_insta/box_detected__7 ));
  LUT5 #(
    .INIT(32'hFF008000)) 
    \rgb_out[23]_INST_0_i_2 
       (.I0(\rgb_out[8]_2 ),
        .I1(\rgb_out[8]_3 ),
        .I2(\rgb_out[8]_4 ),
        .I3(\rgb_out[23]_INST_0_i_4_n_0 ),
        .I4(\rgb_out[23]_INST_0_i_5_n_0 ),
        .O(\video_overlay_generator_insta/crosshair_detected__5 ));
  LUT4 #(
    .INIT(16'h8880)) 
    \rgb_out[23]_INST_0_i_3 
       (.I0(\rgb_out[23]_INST_0_i_1_0 ),
        .I1(\rgb_out[23]_INST_0_i_1_1 ),
        .I2(\rgb_out[23]_INST_0_i_1_2 ),
        .I3(\rgb_out[23]_INST_0_i_1_3 ),
        .O(\rgb_out[23]_INST_0_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \rgb_out[23]_INST_0_i_4 
       (.I0(object_valid_reg_0),
        .I1(overlay_en),
        .I2(tracker_en),
        .I3(vsync_in),
        .I4(rst_n),
        .I5(pixel_x0),
        .O(\rgb_out[23]_INST_0_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \rgb_out[23]_INST_0_i_5 
       (.I0(\rgb_out[23]_INST_0_i_2_0 ),
        .I1(\rgb_out[23]_INST_0_i_2_1 ),
        .I2(\rgb_out[23]_INST_0_i_2_2 ),
        .O(\rgb_out[23]_INST_0_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hF4)) 
    \rgb_out[2]_INST_0 
       (.I0(\video_overlay_generator_insta/box_detected__7 ),
        .I1(rgb_in[2]),
        .I2(\video_overlay_generator_insta/crosshair_detected__5 ),
        .O(rgb_out[2]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hF4)) 
    \rgb_out[3]_INST_0 
       (.I0(\video_overlay_generator_insta/box_detected__7 ),
        .I1(rgb_in[3]),
        .I2(\video_overlay_generator_insta/crosshair_detected__5 ),
        .O(rgb_out[3]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hF4)) 
    \rgb_out[4]_INST_0 
       (.I0(\video_overlay_generator_insta/box_detected__7 ),
        .I1(rgb_in[4]),
        .I2(\video_overlay_generator_insta/crosshair_detected__5 ),
        .O(rgb_out[4]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hF4)) 
    \rgb_out[5]_INST_0 
       (.I0(\video_overlay_generator_insta/box_detected__7 ),
        .I1(rgb_in[5]),
        .I2(\video_overlay_generator_insta/crosshair_detected__5 ),
        .O(rgb_out[5]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hF4)) 
    \rgb_out[6]_INST_0 
       (.I0(\video_overlay_generator_insta/box_detected__7 ),
        .I1(rgb_in[6]),
        .I2(\video_overlay_generator_insta/crosshair_detected__5 ),
        .O(rgb_out[6]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hF4)) 
    \rgb_out[7]_INST_0 
       (.I0(\video_overlay_generator_insta/box_detected__7 ),
        .I1(rgb_in[7]),
        .I2(\video_overlay_generator_insta/crosshair_detected__5 ),
        .O(rgb_out[7]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \rgb_out[8]_INST_0 
       (.I0(\video_overlay_generator_insta/crosshair_detected__5 ),
        .I1(\video_overlay_generator_insta/box_detected__7 ),
        .I2(rgb_in[8]),
        .O(rgb_out[8]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \rgb_out[9]_INST_0 
       (.I0(\video_overlay_generator_insta/crosshair_detected__5 ),
        .I1(\video_overlay_generator_insta/box_detected__7 ),
        .I2(rgb_in[9]),
        .O(rgb_out[9]));
  LUT4 #(
    .INIT(16'h9009)) 
    right_edge0_carry_i_1
       (.I0(\x_max_reg[10]_0 [9]),
        .I1(vertical_crosshair0_carry[9]),
        .I2(\x_max_reg[10]_0 [10]),
        .I3(vertical_crosshair0_carry[10]),
        .O(\x_max_reg[9]_0 [3]));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    right_edge0_carry_i_2
       (.I0(\x_max_reg[10]_0 [8]),
        .I1(vertical_crosshair0_carry[8]),
        .I2(\x_max_reg[10]_0 [7]),
        .I3(vertical_crosshair0_carry[7]),
        .I4(vertical_crosshair0_carry[6]),
        .I5(\x_max_reg[10]_0 [6]),
        .O(\x_max_reg[9]_0 [2]));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    right_edge0_carry_i_3
       (.I0(\x_max_reg[10]_0 [5]),
        .I1(vertical_crosshair0_carry[5]),
        .I2(\x_max_reg[10]_0 [4]),
        .I3(vertical_crosshair0_carry[4]),
        .I4(vertical_crosshair0_carry[3]),
        .I5(\x_max_reg[10]_0 [3]),
        .O(\x_max_reg[9]_0 [1]));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    right_edge0_carry_i_4
       (.I0(\x_max_reg[10]_0 [2]),
        .I1(vertical_crosshair0_carry[2]),
        .I2(\x_max_reg[10]_0 [1]),
        .I3(vertical_crosshair0_carry[1]),
        .I4(vertical_crosshair0_carry[0]),
        .I5(\x_max_reg[10]_0 [0]),
        .O(\x_max_reg[9]_0 [0]));
  LUT2 #(
    .INIT(4'h9)) 
    top_edge0_carry_i_1
       (.I0(\y_min_reg[9]_1 [9]),
        .I1(Q[9]),
        .O(\y_min_reg[9]_0 [3]));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    top_edge0_carry_i_2
       (.I0(\y_min_reg[9]_1 [8]),
        .I1(Q[8]),
        .I2(\y_min_reg[9]_1 [7]),
        .I3(Q[7]),
        .I4(Q[6]),
        .I5(\y_min_reg[9]_1 [6]),
        .O(\y_min_reg[9]_0 [2]));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    top_edge0_carry_i_3
       (.I0(\y_min_reg[9]_1 [5]),
        .I1(Q[5]),
        .I2(\y_min_reg[9]_1 [4]),
        .I3(Q[4]),
        .I4(Q[3]),
        .I5(\y_min_reg[9]_1 [3]),
        .O(\y_min_reg[9]_0 [1]));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    top_edge0_carry_i_4
       (.I0(\y_min_reg[9]_1 [2]),
        .I1(Q[2]),
        .I2(\y_min_reg[9]_1 [1]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\y_min_reg[9]_1 [0]),
        .O(\y_min_reg[9]_0 [0]));
  LUT2 #(
    .INIT(4'h9)) 
    top_edge1__6_carry__0_i_3
       (.I0(\x_min_reg[10]_0 [10]),
        .I1(vertical_crosshair0_carry[10]),
        .O(\x_min_reg[10]_1 ));
  LUT2 #(
    .INIT(4'h2)) 
    top_edge1_carry__0_i_1
       (.I0(\x_max_reg[10]_0 [10]),
        .I1(vertical_crosshair0_carry[10]),
        .O(\x_max_reg[10]_1 [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    top_edge1_carry__0_i_2
       (.I0(\x_max_reg[10]_0 [8]),
        .I1(vertical_crosshair0_carry[8]),
        .I2(vertical_crosshair0_carry[9]),
        .I3(\x_max_reg[10]_0 [9]),
        .O(\x_max_reg[10]_1 [0]));
  LUT4 #(
    .INIT(16'h2F02)) 
    top_edge1_carry_i_1
       (.I0(\x_max_reg[10]_0 [6]),
        .I1(vertical_crosshair0_carry[6]),
        .I2(vertical_crosshair0_carry[7]),
        .I3(\x_max_reg[10]_0 [7]),
        .O(\x_max_reg[6]_0 [3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    top_edge1_carry_i_2
       (.I0(\x_max_reg[10]_0 [4]),
        .I1(vertical_crosshair0_carry[4]),
        .I2(vertical_crosshair0_carry[5]),
        .I3(\x_max_reg[10]_0 [5]),
        .O(\x_max_reg[6]_0 [2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    top_edge1_carry_i_3
       (.I0(\x_max_reg[10]_0 [2]),
        .I1(vertical_crosshair0_carry[2]),
        .I2(vertical_crosshair0_carry[3]),
        .I3(\x_max_reg[10]_0 [3]),
        .O(\x_max_reg[6]_0 [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    top_edge1_carry_i_4
       (.I0(\x_max_reg[10]_0 [0]),
        .I1(vertical_crosshair0_carry[0]),
        .I2(vertical_crosshair0_carry[1]),
        .I3(\x_max_reg[10]_0 [1]),
        .O(\x_max_reg[6]_0 [0]));
  LUT5 #(
    .INIT(32'h90000595)) 
    vertical_crosshair0_carry_i_1
       (.I0(vertical_crosshair0_carry[9]),
        .I1(x_sum[10]),
        .I2(object_valid_reg_0),
        .I3(x_sum[11]),
        .I4(vertical_crosshair0_carry[10]),
        .O(\pixel_x_reg[9] ));
  LUT6 #(
    .INIT(64'hFF2BFFFCAA00AA28)) 
    vertical_crosshair1__4_carry__0_i_1
       (.I0(Q[8]),
        .I1(vertical_crosshair1__4_carry__0_i_3_n_0),
        .I2(object_valid_reg_2),
        .I3(crosshair_y_min1),
        .I4(object_valid_reg_3),
        .I5(Q[9]),
        .O(\pixel_y_reg[8]_0 ));
  LUT6 #(
    .INIT(64'h200110020220CDDC)) 
    vertical_crosshair1__4_carry__0_i_2
       (.I0(object_valid_reg_3),
        .I1(crosshair_y_min1),
        .I2(object_valid_reg_2),
        .I3(vertical_crosshair1__4_carry__0_i_3_n_0),
        .I4(Q[9]),
        .I5(Q[8]),
        .O(\pixel_y_reg[9]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hFFFECCCC)) 
    vertical_crosshair1__4_carry__0_i_3
       (.I0(y_sum[7]),
        .I1(vertical_crosshair1__4_carry_i_13_n_0),
        .I2(y_sum[6]),
        .I3(y_sum[8]),
        .I4(object_valid_reg_0),
        .O(vertical_crosshair1__4_carry__0_i_3_n_0));
  LUT6 #(
    .INIT(64'hFF2BFFFCAA00AA28)) 
    vertical_crosshair1__4_carry_i_1
       (.I0(Q[6]),
        .I1(vertical_crosshair1__4_carry_i_9_n_0),
        .I2(object_valid_reg_4),
        .I3(crosshair_y_min1),
        .I4(object_valid_reg_5),
        .I5(Q[7]),
        .O(\pixel_y_reg[6]_0 [3]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h007F)) 
    vertical_crosshair1__4_carry_i_10
       (.I0(y_sum[3]),
        .I1(object_valid_reg_0),
        .I2(y_sum[2]),
        .I3(vertical_crosshair1__4_carry_i_14_n_0),
        .O(crosshair_y_min1));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hFFE00000)) 
    vertical_crosshair1__4_carry_i_11
       (.I0(y_sum[1]),
        .I1(y_sum[2]),
        .I2(y_sum[3]),
        .I3(y_sum[4]),
        .I4(object_valid_reg_0),
        .O(vertical_crosshair1__4_carry_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hE0)) 
    vertical_crosshair1__4_carry_i_12
       (.I0(y_sum[1]),
        .I1(y_sum[2]),
        .I2(object_valid_reg_0),
        .O(vertical_crosshair1__4_carry_i_12_n_0));
  LUT6 #(
    .INIT(64'hFFFFEEEA00000000)) 
    vertical_crosshair1__4_carry_i_13
       (.I0(y_sum[4]),
        .I1(y_sum[3]),
        .I2(y_sum[2]),
        .I3(y_sum[1]),
        .I4(y_sum[5]),
        .I5(object_valid_reg_0),
        .O(vertical_crosshair1__4_carry_i_13_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hEEEEEEEA)) 
    vertical_crosshair1__4_carry_i_14
       (.I0(vertical_crosshair1__4_carry_i_15_n_0),
        .I1(object_valid_reg_0),
        .I2(y_sum[9]),
        .I3(y_sum[5]),
        .I4(y_sum[6]),
        .O(vertical_crosshair1__4_carry_i_14_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hF0F0F0E0)) 
    vertical_crosshair1__4_carry_i_15
       (.I0(y_sum[7]),
        .I1(y_sum[10]),
        .I2(object_valid_reg_0),
        .I3(y_sum[4]),
        .I4(y_sum[8]),
        .O(vertical_crosshair1__4_carry_i_15_n_0));
  LUT6 #(
    .INIT(64'hCEEFFFFC88888AA8)) 
    vertical_crosshair1__4_carry_i_2
       (.I0(Q[4]),
        .I1(crosshair_y_min1),
        .I2(object_valid_reg_6),
        .I3(vertical_crosshair1__4_carry_i_11_n_0),
        .I4(object_valid_reg_7),
        .I5(Q[5]),
        .O(\pixel_y_reg[6]_0 [2]));
  LUT6 #(
    .INIT(64'hEFFFFCCE888AA888)) 
    vertical_crosshair1__4_carry_i_3
       (.I0(Q[2]),
        .I1(crosshair_y_min1),
        .I2(vertical_crosshair1__4_carry_i_12_n_0),
        .I3(object_valid_reg_8),
        .I4(object_valid_reg_9),
        .I5(Q[3]),
        .O(\pixel_y_reg[6]_0 [1]));
  LUT6 #(
    .INIT(64'hECFCFCCC88A88888)) 
    vertical_crosshair1__4_carry_i_4
       (.I0(Q[0]),
        .I1(crosshair_y_min1),
        .I2(object_valid_reg_0),
        .I3(y_sum[2]),
        .I4(y_sum[1]),
        .I5(Q[1]),
        .O(\pixel_y_reg[6]_0 [0]));
  LUT6 #(
    .INIT(64'h200110020220CDDC)) 
    vertical_crosshair1__4_carry_i_5
       (.I0(object_valid_reg_5),
        .I1(crosshair_y_min1),
        .I2(object_valid_reg_4),
        .I3(vertical_crosshair1__4_carry_i_9_n_0),
        .I4(Q[7]),
        .I5(Q[6]),
        .O(\pixel_y_reg[7]_0 [3]));
  LUT6 #(
    .INIT(64'h4001014014AA00BE)) 
    vertical_crosshair1__4_carry_i_6
       (.I0(crosshair_y_min1),
        .I1(vertical_crosshair1__4_carry_i_11_n_0),
        .I2(object_valid_reg_6),
        .I3(Q[5]),
        .I4(object_valid_reg_7),
        .I5(Q[4]),
        .O(\pixel_y_reg[7]_0 [2]));
  LUT6 #(
    .INIT(64'h0014140040AB01EA)) 
    vertical_crosshair1__4_carry_i_7
       (.I0(crosshair_y_min1),
        .I1(vertical_crosshair1__4_carry_i_12_n_0),
        .I2(object_valid_reg_8),
        .I3(Q[3]),
        .I4(object_valid_reg_9),
        .I5(Q[2]),
        .O(\pixel_y_reg[7]_0 [1]));
  LUT6 #(
    .INIT(64'h001F00400080FF20)) 
    vertical_crosshair1__4_carry_i_8
       (.I0(y_sum[1]),
        .I1(y_sum[2]),
        .I2(object_valid_reg_0),
        .I3(crosshair_y_min1),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(\pixel_y_reg[7]_0 [0]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hEA)) 
    vertical_crosshair1__4_carry_i_9
       (.I0(vertical_crosshair1__4_carry_i_13_n_0),
        .I1(y_sum[6]),
        .I2(object_valid_reg_0),
        .O(vertical_crosshair1__4_carry_i_9_n_0));
  LUT6 #(
    .INIT(64'h3333333303717130)) 
    vertical_crosshair1_carry__0_i_1
       (.I0(Q[8]),
        .I1(Q[9]),
        .I2(object_valid_reg_3),
        .I3(object_valid_reg_2),
        .I4(vertical_crosshair1_carry__0_i_3_n_0),
        .I5(crosshair_y_max1),
        .O(\pixel_y_reg[8] ));
  LUT6 #(
    .INIT(64'h02200110988AA889)) 
    vertical_crosshair1_carry__0_i_2
       (.I0(Q[9]),
        .I1(crosshair_y_max1),
        .I2(vertical_crosshair1_carry__0_i_3_n_0),
        .I3(object_valid_reg_2),
        .I4(object_valid_reg_3),
        .I5(Q[8]),
        .O(\pixel_y_reg[9] ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    vertical_crosshair1_carry__0_i_3
       (.I0(y_sum[8]),
        .I1(y_sum[6]),
        .I2(object_valid_reg_0),
        .I3(vertical_crosshair1_carry_i_13_n_0),
        .I4(y_sum[7]),
        .O(vertical_crosshair1_carry__0_i_3_n_0));
  LUT6 #(
    .INIT(64'h7777777703717130)) 
    vertical_crosshair1_carry_i_1
       (.I0(Q[6]),
        .I1(Q[7]),
        .I2(object_valid_reg_5),
        .I3(object_valid_reg_4),
        .I4(vertical_crosshair1_carry_i_9_n_0),
        .I5(crosshair_y_max1),
        .O(\pixel_y_reg[6] [3]));
  LUT6 #(
    .INIT(64'hFFA80000FF800000)) 
    vertical_crosshair1_carry_i_10
       (.I0(object_valid_reg_5),
        .I1(vertical_crosshair1_carry_i_9_n_0),
        .I2(object_valid_reg_4),
        .I3(object_valid_reg_2),
        .I4(object_valid_reg_3),
        .I5(vertical_crosshair1_carry_i_14_n_0),
        .O(crosshair_y_max1));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h88808080)) 
    vertical_crosshair1_carry_i_11
       (.I0(y_sum[4]),
        .I1(object_valid_reg_0),
        .I2(y_sum[3]),
        .I3(y_sum[2]),
        .I4(y_sum[1]),
        .O(vertical_crosshair1_carry_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'h80)) 
    vertical_crosshair1_carry_i_12
       (.I0(y_sum[2]),
        .I1(y_sum[1]),
        .I2(object_valid_reg_0),
        .O(vertical_crosshair1_carry_i_12_n_0));
  LUT6 #(
    .INIT(64'hAA80000000000000)) 
    vertical_crosshair1_carry_i_13
       (.I0(y_sum[5]),
        .I1(y_sum[1]),
        .I2(y_sum[2]),
        .I3(y_sum[3]),
        .I4(object_valid_reg_0),
        .I5(y_sum[4]),
        .O(vertical_crosshair1_carry_i_13_n_0));
  LUT6 #(
    .INIT(64'h777E7F7EEEEEEEEE)) 
    vertical_crosshair1_carry_i_14
       (.I0(object_valid_reg_6),
        .I1(object_valid_reg_7),
        .I2(object_valid_reg_8),
        .I3(y_center[1]),
        .I4(y_center[0]),
        .I5(object_valid_reg_9),
        .O(vertical_crosshair1_carry_i_14_n_0));
  LUT6 #(
    .INIT(64'h0000000003717130)) 
    vertical_crosshair1_carry_i_2
       (.I0(Q[4]),
        .I1(Q[5]),
        .I2(object_valid_reg_7),
        .I3(object_valid_reg_6),
        .I4(vertical_crosshair1_carry_i_11_n_0),
        .I5(crosshair_y_max1),
        .O(\pixel_y_reg[6] [2]));
  LUT6 #(
    .INIT(64'h7777777717030371)) 
    vertical_crosshair1_carry_i_3
       (.I0(Q[2]),
        .I1(Q[3]),
        .I2(object_valid_reg_9),
        .I3(vertical_crosshair1_carry_i_12_n_0),
        .I4(object_valid_reg_8),
        .I5(crosshair_y_max1),
        .O(\pixel_y_reg[6] [1]));
  LUT6 #(
    .INIT(64'h7777777701317111)) 
    vertical_crosshair1_carry_i_4
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(object_valid_reg_0),
        .I3(y_sum[2]),
        .I4(y_sum[1]),
        .I5(crosshair_y_max1),
        .O(\pixel_y_reg[6] [0]));
  LUT6 #(
    .INIT(64'h8AA8899810022001)) 
    vertical_crosshair1_carry_i_5
       (.I0(Q[7]),
        .I1(crosshair_y_max1),
        .I2(vertical_crosshair1_carry_i_9_n_0),
        .I3(object_valid_reg_4),
        .I4(object_valid_reg_5),
        .I5(Q[6]),
        .O(\pixel_y_reg[7] [3]));
  LUT6 #(
    .INIT(64'h0220011054466445)) 
    vertical_crosshair1_carry_i_6
       (.I0(Q[5]),
        .I1(crosshair_y_max1),
        .I2(vertical_crosshair1_carry_i_11_n_0),
        .I3(object_valid_reg_6),
        .I4(object_valid_reg_7),
        .I5(Q[4]),
        .O(\pixel_y_reg[7] [2]));
  LUT6 #(
    .INIT(64'h988AA88901100220)) 
    vertical_crosshair1_carry_i_7
       (.I0(Q[3]),
        .I1(crosshair_y_max1),
        .I2(object_valid_reg_8),
        .I3(vertical_crosshair1_carry_i_12_n_0),
        .I4(object_valid_reg_9),
        .I5(Q[2]),
        .O(\pixel_y_reg[7] [1]));
  LUT6 #(
    .INIT(64'h8A89999910200000)) 
    vertical_crosshair1_carry_i_8
       (.I0(Q[1]),
        .I1(crosshair_y_max1),
        .I2(y_sum[1]),
        .I3(y_sum[2]),
        .I4(object_valid_reg_0),
        .I5(Q[0]),
        .O(\pixel_y_reg[7] [0]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h80)) 
    vertical_crosshair1_carry_i_9
       (.I0(y_sum[6]),
        .I1(object_valid_reg_0),
        .I2(vertical_crosshair1_carry_i_13_n_0),
        .O(vertical_crosshair1_carry_i_9_n_0));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_center[0]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(x_sum[1]),
        .O(x_center[0]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_center[10]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(x_sum[11]),
        .O(x_center[2]));
  CARRY4 \x_center[10]_INST_0_i_1 
       (.CI(\x_center[6]_INST_0_i_1_n_0 ),
        .CO({x_sum[11],\NLW_x_center[10]_INST_0_i_1_CO_UNCONNECTED [2],\x_center[10]_INST_0_i_1_n_2 ,\x_center[10]_INST_0_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\x_min_reg[10]_0 [10:8]}),
        .O({\NLW_x_center[10]_INST_0_i_1_O_UNCONNECTED [3],x_sum[10:8]}),
        .S({1'b1,\x_center[10] }));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_center[1]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(x_sum[2]),
        .O(x_center[1]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_center[2]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(x_sum[3]),
        .O(object_valid_reg_10));
  CARRY4 \x_center[2]_INST_0_i_1 
       (.CI(1'b0),
        .CO({\x_center[2]_INST_0_i_1_n_0 ,\x_center[2]_INST_0_i_1_n_1 ,\x_center[2]_INST_0_i_1_n_2 ,\x_center[2]_INST_0_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\x_min_reg[10]_0 [3:0]),
        .O({x_sum[3:1],\NLW_x_center[2]_INST_0_i_1_O_UNCONNECTED [0]}),
        .S(\x_center[2] ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_center[3]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(x_sum[4]),
        .O(object_valid_reg_11));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_center[4]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(x_sum[5]),
        .O(object_valid_reg_17));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_center[5]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(x_sum[6]),
        .O(object_valid_reg_18));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_center[6]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(x_sum[7]),
        .O(object_valid_reg_15));
  CARRY4 \x_center[6]_INST_0_i_1 
       (.CI(\x_center[2]_INST_0_i_1_n_0 ),
        .CO({\x_center[6]_INST_0_i_1_n_0 ,\x_center[6]_INST_0_i_1_n_1 ,\x_center[6]_INST_0_i_1_n_2 ,\x_center[6]_INST_0_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\x_min_reg[10]_0 [7:4]),
        .O(x_sum[7:4]),
        .S(\x_center[6] ));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_center[7]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(x_sum[8]),
        .O(object_valid_reg_16));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_center[8]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(x_sum[9]),
        .O(object_valid_reg_13));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_center[9]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(x_sum[10]),
        .O(object_valid_reg_14));
  FDRE \x_max_reg[0] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_max_work_reg[10]_0 [0]),
        .Q(\x_max_reg[10]_0 [0]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_max_reg[10] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_max_work_reg[10]_0 [10]),
        .Q(\x_max_reg[10]_0 [10]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_max_reg[1] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_max_work_reg[10]_0 [1]),
        .Q(\x_max_reg[10]_0 [1]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_max_reg[2] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_max_work_reg[10]_0 [2]),
        .Q(\x_max_reg[10]_0 [2]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_max_reg[3] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_max_work_reg[10]_0 [3]),
        .Q(\x_max_reg[10]_0 [3]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_max_reg[4] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_max_work_reg[10]_0 [4]),
        .Q(\x_max_reg[10]_0 [4]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_max_reg[5] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_max_work_reg[10]_0 [5]),
        .Q(\x_max_reg[10]_0 [5]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_max_reg[6] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_max_work_reg[10]_0 [6]),
        .Q(\x_max_reg[10]_0 [6]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_max_reg[7] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_max_work_reg[10]_0 [7]),
        .Q(\x_max_reg[10]_0 [7]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_max_reg[8] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_max_work_reg[10]_0 [8]),
        .Q(\x_max_reg[10]_0 [8]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_max_reg[9] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_max_work_reg[10]_0 [9]),
        .Q(\x_max_reg[10]_0 [9]),
        .R(\x_min[10]_i_1_n_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 x_max_work0_carry
       (.CI(1'b0),
        .CO({x_max_work0_carry_n_0,x_max_work0_carry_n_1,x_max_work0_carry_n_2,x_max_work0_carry_n_3}),
        .CYINIT(1'b0),
        .DI(DI),
        .O(NLW_x_max_work0_carry_O_UNCONNECTED[3:0]),
        .S({x_max_work0_carry_i_5_n_0,x_max_work0_carry_i_6_n_0,x_max_work0_carry_i_7_n_0,x_max_work0_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 x_max_work0_carry__0
       (.CI(x_max_work0_carry_n_0),
        .CO({NLW_x_max_work0_carry__0_CO_UNCONNECTED[3:2],x_max_work0_carry__0_n_2,x_max_work0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\x_max_work_reg[0]_0 }),
        .O(NLW_x_max_work0_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,x_max_work0_carry__0_i_3_n_0,x_max_work0_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    x_max_work0_carry__0_i_3
       (.I0(\x_max_work_reg[10]_0 [10]),
        .I1(vertical_crosshair0_carry[10]),
        .O(x_max_work0_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    x_max_work0_carry__0_i_4
       (.I0(\x_max_work_reg[10]_0 [9]),
        .I1(vertical_crosshair0_carry[9]),
        .I2(\x_max_work_reg[10]_0 [8]),
        .I3(vertical_crosshair0_carry[8]),
        .O(x_max_work0_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    x_max_work0_carry_i_5
       (.I0(\x_max_work_reg[10]_0 [7]),
        .I1(vertical_crosshair0_carry[7]),
        .I2(\x_max_work_reg[10]_0 [6]),
        .I3(vertical_crosshair0_carry[6]),
        .O(x_max_work0_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    x_max_work0_carry_i_6
       (.I0(\x_max_work_reg[10]_0 [5]),
        .I1(vertical_crosshair0_carry[5]),
        .I2(\x_max_work_reg[10]_0 [4]),
        .I3(vertical_crosshair0_carry[4]),
        .O(x_max_work0_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    x_max_work0_carry_i_7
       (.I0(\x_max_work_reg[10]_0 [3]),
        .I1(vertical_crosshair0_carry[3]),
        .I2(\x_max_work_reg[10]_0 [2]),
        .I3(vertical_crosshair0_carry[2]),
        .O(x_max_work0_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    x_max_work0_carry_i_8
       (.I0(\x_max_work_reg[10]_0 [1]),
        .I1(vertical_crosshair0_carry[1]),
        .I2(\x_max_work_reg[10]_0 [0]),
        .I3(vertical_crosshair0_carry[0]),
        .O(x_max_work0_carry_i_8_n_0));
  LUT4 #(
    .INIT(16'hFCF4)) 
    \x_max_work[10]_i_1 
       (.I0(object_found_reg_0),
        .I1(color_detected),
        .I2(frame_start),
        .I3(x_max_work0_carry__0_n_2),
        .O(\x_max_work[10]_i_1_n_0 ));
  FDRE \x_max_work_reg[0] 
       (.C(pixel_clk),
        .CE(\x_max_work[10]_i_1_n_0 ),
        .D(D[0]),
        .Q(\x_max_work_reg[10]_0 [0]),
        .R(x_min_work0));
  FDRE \x_max_work_reg[10] 
       (.C(pixel_clk),
        .CE(\x_max_work[10]_i_1_n_0 ),
        .D(D[10]),
        .Q(\x_max_work_reg[10]_0 [10]),
        .R(x_min_work0));
  FDRE \x_max_work_reg[1] 
       (.C(pixel_clk),
        .CE(\x_max_work[10]_i_1_n_0 ),
        .D(D[1]),
        .Q(\x_max_work_reg[10]_0 [1]),
        .R(x_min_work0));
  FDRE \x_max_work_reg[2] 
       (.C(pixel_clk),
        .CE(\x_max_work[10]_i_1_n_0 ),
        .D(D[2]),
        .Q(\x_max_work_reg[10]_0 [2]),
        .R(x_min_work0));
  FDRE \x_max_work_reg[3] 
       (.C(pixel_clk),
        .CE(\x_max_work[10]_i_1_n_0 ),
        .D(D[3]),
        .Q(\x_max_work_reg[10]_0 [3]),
        .R(x_min_work0));
  FDRE \x_max_work_reg[4] 
       (.C(pixel_clk),
        .CE(\x_max_work[10]_i_1_n_0 ),
        .D(D[4]),
        .Q(\x_max_work_reg[10]_0 [4]),
        .R(x_min_work0));
  FDRE \x_max_work_reg[5] 
       (.C(pixel_clk),
        .CE(\x_max_work[10]_i_1_n_0 ),
        .D(D[5]),
        .Q(\x_max_work_reg[10]_0 [5]),
        .R(x_min_work0));
  FDRE \x_max_work_reg[6] 
       (.C(pixel_clk),
        .CE(\x_max_work[10]_i_1_n_0 ),
        .D(D[6]),
        .Q(\x_max_work_reg[10]_0 [6]),
        .R(x_min_work0));
  FDRE \x_max_work_reg[7] 
       (.C(pixel_clk),
        .CE(\x_max_work[10]_i_1_n_0 ),
        .D(D[7]),
        .Q(\x_max_work_reg[10]_0 [7]),
        .R(x_min_work0));
  FDRE \x_max_work_reg[8] 
       (.C(pixel_clk),
        .CE(\x_max_work[10]_i_1_n_0 ),
        .D(D[8]),
        .Q(\x_max_work_reg[10]_0 [8]),
        .R(x_min_work0));
  FDRE \x_max_work_reg[9] 
       (.C(pixel_clk),
        .CE(\x_max_work[10]_i_1_n_0 ),
        .D(D[9]),
        .Q(\x_max_work_reg[10]_0 [9]),
        .R(x_min_work0));
  LUT4 #(
    .INIT(16'h7F77)) 
    \x_min[10]_i_1 
       (.I0(tracker_en),
        .I1(rst_n),
        .I2(object_found_reg_0),
        .I3(frame_end_d),
        .O(\x_min[10]_i_1_n_0 ));
  FDRE \x_min_reg[0] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_min_work_reg[10]_0 [0]),
        .Q(\x_min_reg[10]_0 [0]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_min_reg[10] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_min_work_reg[10]_0 [10]),
        .Q(\x_min_reg[10]_0 [10]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_min_reg[1] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_min_work_reg[10]_0 [1]),
        .Q(\x_min_reg[10]_0 [1]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_min_reg[2] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_min_work_reg[10]_0 [2]),
        .Q(\x_min_reg[10]_0 [2]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_min_reg[3] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_min_work_reg[10]_0 [3]),
        .Q(\x_min_reg[10]_0 [3]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_min_reg[4] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_min_work_reg[10]_0 [4]),
        .Q(\x_min_reg[10]_0 [4]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_min_reg[5] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_min_work_reg[10]_0 [5]),
        .Q(\x_min_reg[10]_0 [5]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_min_reg[6] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_min_work_reg[10]_0 [6]),
        .Q(\x_min_reg[10]_0 [6]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_min_reg[7] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_min_work_reg[10]_0 [7]),
        .Q(\x_min_reg[10]_0 [7]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_min_reg[8] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_min_work_reg[10]_0 [8]),
        .Q(\x_min_reg[10]_0 [8]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \x_min_reg[9] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\x_min_work_reg[10]_0 [9]),
        .Q(\x_min_reg[10]_0 [9]),
        .R(\x_min[10]_i_1_n_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 x_min_work0_carry
       (.CI(1'b0),
        .CO({x_min_work0_carry_n_0,x_min_work0_carry_n_1,x_min_work0_carry_n_2,x_min_work0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({x_min_work0_carry_i_1_n_0,x_min_work0_carry_i_2_n_0,x_min_work0_carry_i_3_n_0,x_min_work0_carry_i_4_n_0}),
        .O(NLW_x_min_work0_carry_O_UNCONNECTED[3:0]),
        .S(S));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 x_min_work0_carry__0
       (.CI(x_min_work0_carry_n_0),
        .CO({NLW_x_min_work0_carry__0_CO_UNCONNECTED[3:2],x_min_work0_carry__0_n_2,x_min_work0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,x_min_work0_carry__0_i_1_n_0,x_min_work0_carry__0_i_2_n_0}),
        .O(NLW_x_min_work0_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,\x_min_work_reg[0]_0 }));
  LUT2 #(
    .INIT(4'h2)) 
    x_min_work0_carry__0_i_1
       (.I0(\x_min_work_reg[10]_0 [10]),
        .I1(vertical_crosshair0_carry[10]),
        .O(x_min_work0_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    x_min_work0_carry__0_i_2
       (.I0(\x_min_work_reg[10]_0 [8]),
        .I1(vertical_crosshair0_carry[8]),
        .I2(vertical_crosshair0_carry[9]),
        .I3(\x_min_work_reg[10]_0 [9]),
        .O(x_min_work0_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    x_min_work0_carry_i_1
       (.I0(\x_min_work_reg[10]_0 [6]),
        .I1(vertical_crosshair0_carry[6]),
        .I2(vertical_crosshair0_carry[7]),
        .I3(\x_min_work_reg[10]_0 [7]),
        .O(x_min_work0_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    x_min_work0_carry_i_2
       (.I0(\x_min_work_reg[10]_0 [4]),
        .I1(vertical_crosshair0_carry[4]),
        .I2(vertical_crosshair0_carry[5]),
        .I3(\x_min_work_reg[10]_0 [5]),
        .O(x_min_work0_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    x_min_work0_carry_i_3
       (.I0(\x_min_work_reg[10]_0 [2]),
        .I1(vertical_crosshair0_carry[2]),
        .I2(vertical_crosshair0_carry[3]),
        .I3(\x_min_work_reg[10]_0 [3]),
        .O(x_min_work0_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    x_min_work0_carry_i_4
       (.I0(\x_min_work_reg[10]_0 [0]),
        .I1(vertical_crosshair0_carry[0]),
        .I2(vertical_crosshair0_carry[1]),
        .I3(\x_min_work_reg[10]_0 [1]),
        .O(x_min_work0_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    \x_min_work[10]_i_1 
       (.I0(rst_n),
        .I1(tracker_en),
        .O(x_min_work0));
  LUT4 #(
    .INIT(16'hFCF4)) 
    \x_min_work[10]_i_2 
       (.I0(object_found_reg_0),
        .I1(color_detected),
        .I2(frame_start),
        .I3(x_min_work0_carry__0_n_2),
        .O(\x_min_work[10]_i_2_n_0 ));
  FDRE \x_min_work_reg[0] 
       (.C(pixel_clk),
        .CE(\x_min_work[10]_i_2_n_0 ),
        .D(D[0]),
        .Q(\x_min_work_reg[10]_0 [0]),
        .R(x_min_work0));
  FDRE \x_min_work_reg[10] 
       (.C(pixel_clk),
        .CE(\x_min_work[10]_i_2_n_0 ),
        .D(D[10]),
        .Q(\x_min_work_reg[10]_0 [10]),
        .R(x_min_work0));
  FDRE \x_min_work_reg[1] 
       (.C(pixel_clk),
        .CE(\x_min_work[10]_i_2_n_0 ),
        .D(D[1]),
        .Q(\x_min_work_reg[10]_0 [1]),
        .R(x_min_work0));
  FDRE \x_min_work_reg[2] 
       (.C(pixel_clk),
        .CE(\x_min_work[10]_i_2_n_0 ),
        .D(D[2]),
        .Q(\x_min_work_reg[10]_0 [2]),
        .R(x_min_work0));
  FDRE \x_min_work_reg[3] 
       (.C(pixel_clk),
        .CE(\x_min_work[10]_i_2_n_0 ),
        .D(D[3]),
        .Q(\x_min_work_reg[10]_0 [3]),
        .R(x_min_work0));
  FDRE \x_min_work_reg[4] 
       (.C(pixel_clk),
        .CE(\x_min_work[10]_i_2_n_0 ),
        .D(D[4]),
        .Q(\x_min_work_reg[10]_0 [4]),
        .R(x_min_work0));
  FDRE \x_min_work_reg[5] 
       (.C(pixel_clk),
        .CE(\x_min_work[10]_i_2_n_0 ),
        .D(D[5]),
        .Q(\x_min_work_reg[10]_0 [5]),
        .R(x_min_work0));
  FDRE \x_min_work_reg[6] 
       (.C(pixel_clk),
        .CE(\x_min_work[10]_i_2_n_0 ),
        .D(D[6]),
        .Q(\x_min_work_reg[10]_0 [6]),
        .R(x_min_work0));
  FDRE \x_min_work_reg[7] 
       (.C(pixel_clk),
        .CE(\x_min_work[10]_i_2_n_0 ),
        .D(D[7]),
        .Q(\x_min_work_reg[10]_0 [7]),
        .R(x_min_work0));
  FDRE \x_min_work_reg[8] 
       (.C(pixel_clk),
        .CE(\x_min_work[10]_i_2_n_0 ),
        .D(D[8]),
        .Q(\x_min_work_reg[10]_0 [8]),
        .R(x_min_work0));
  FDRE \x_min_work_reg[9] 
       (.C(pixel_clk),
        .CE(\x_min_work[10]_i_2_n_0 ),
        .D(D[9]),
        .Q(\x_min_work_reg[10]_0 [9]),
        .R(x_min_work0));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_center[0]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(y_sum[1]),
        .O(y_center[0]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_center[1]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(y_sum[2]),
        .O(y_center[1]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_center[2]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(y_sum[3]),
        .O(object_valid_reg_8));
  CARRY4 \y_center[2]_INST_0_i_1 
       (.CI(1'b0),
        .CO({\y_center[2]_INST_0_i_1_n_0 ,\y_center[2]_INST_0_i_1_n_1 ,\y_center[2]_INST_0_i_1_n_2 ,\y_center[2]_INST_0_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\y_min_reg[9]_1 [3:0]),
        .O({y_sum[3:1],\NLW_y_center[2]_INST_0_i_1_O_UNCONNECTED [0]}),
        .S(\y_center[2] ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_center[3]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(y_sum[4]),
        .O(object_valid_reg_9));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_center[4]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(y_sum[5]),
        .O(object_valid_reg_6));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_center[5]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(y_sum[6]),
        .O(object_valid_reg_7));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_center[6]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(y_sum[7]),
        .O(object_valid_reg_4));
  CARRY4 \y_center[6]_INST_0_i_1 
       (.CI(\y_center[2]_INST_0_i_1_n_0 ),
        .CO({\y_center[6]_INST_0_i_1_n_0 ,\y_center[6]_INST_0_i_1_n_1 ,\y_center[6]_INST_0_i_1_n_2 ,\y_center[6]_INST_0_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\y_min_reg[9]_1 [7:4]),
        .O(y_sum[7:4]),
        .S(\y_center[6] ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_center[7]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(y_sum[8]),
        .O(object_valid_reg_5));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_center[8]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(y_sum[9]),
        .O(object_valid_reg_2));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_center[9]_INST_0 
       (.I0(object_valid_reg_0),
        .I1(y_sum[10]),
        .O(object_valid_reg_3));
  CARRY4 \y_center[9]_INST_0_i_1 
       (.CI(\y_center[6]_INST_0_i_1_n_0 ),
        .CO({\NLW_y_center[9]_INST_0_i_1_CO_UNCONNECTED [3],y_sum[10],\NLW_y_center[9]_INST_0_i_1_CO_UNCONNECTED [1],\y_center[9]_INST_0_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\y_min_reg[9]_1 [9:8]}),
        .O({\NLW_y_center[9]_INST_0_i_1_O_UNCONNECTED [3:2],y_sum[9:8]}),
        .S({1'b0,1'b1,\y_center[9] }));
  FDRE \y_max_reg[0] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_max_work_reg[9]_0 [0]),
        .Q(\y_max_reg[9]_1 [0]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \y_max_reg[1] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_max_work_reg[9]_0 [1]),
        .Q(\y_max_reg[9]_1 [1]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \y_max_reg[2] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_max_work_reg[9]_0 [2]),
        .Q(\y_max_reg[9]_1 [2]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \y_max_reg[3] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_max_work_reg[9]_0 [3]),
        .Q(\y_max_reg[9]_1 [3]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \y_max_reg[4] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_max_work_reg[9]_0 [4]),
        .Q(\y_max_reg[9]_1 [4]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \y_max_reg[5] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_max_work_reg[9]_0 [5]),
        .Q(\y_max_reg[9]_1 [5]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \y_max_reg[6] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_max_work_reg[9]_0 [6]),
        .Q(\y_max_reg[9]_1 [6]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \y_max_reg[7] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_max_work_reg[9]_0 [7]),
        .Q(\y_max_reg[9]_1 [7]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \y_max_reg[8] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_max_work_reg[9]_0 [8]),
        .Q(\y_max_reg[9]_1 [8]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \y_max_reg[9] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_max_work_reg[9]_0 [9]),
        .Q(\y_max_reg[9]_1 [9]),
        .R(\x_min[10]_i_1_n_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 y_max_work0_carry
       (.CI(1'b0),
        .CO({y_max_work0_carry_n_0,y_max_work0_carry_n_1,y_max_work0_carry_n_2,y_max_work0_carry_n_3}),
        .CYINIT(1'b0),
        .DI(y_max_work0_carry__0_0),
        .O(NLW_y_max_work0_carry_O_UNCONNECTED[3:0]),
        .S({y_max_work0_carry_i_5_n_0,y_max_work0_carry_i_6_n_0,y_max_work0_carry_i_7_n_0,y_max_work0_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 y_max_work0_carry__0
       (.CI(y_max_work0_carry_n_0),
        .CO({NLW_y_max_work0_carry__0_CO_UNCONNECTED[3:1],y_max_work0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\y_max_work_reg[0]_0 }),
        .O(NLW_y_max_work0_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,y_max_work0_carry__0_i_2_n_0}));
  LUT4 #(
    .INIT(16'h9009)) 
    y_max_work0_carry__0_i_2
       (.I0(\y_max_work_reg[9]_0 [9]),
        .I1(Q[9]),
        .I2(\y_max_work_reg[9]_0 [8]),
        .I3(Q[8]),
        .O(y_max_work0_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    y_max_work0_carry_i_5
       (.I0(\y_max_work_reg[9]_0 [7]),
        .I1(Q[7]),
        .I2(\y_max_work_reg[9]_0 [6]),
        .I3(Q[6]),
        .O(y_max_work0_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    y_max_work0_carry_i_6
       (.I0(\y_max_work_reg[9]_0 [5]),
        .I1(Q[5]),
        .I2(\y_max_work_reg[9]_0 [4]),
        .I3(Q[4]),
        .O(y_max_work0_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    y_max_work0_carry_i_7
       (.I0(\y_max_work_reg[9]_0 [3]),
        .I1(Q[3]),
        .I2(\y_max_work_reg[9]_0 [2]),
        .I3(Q[2]),
        .O(y_max_work0_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    y_max_work0_carry_i_8
       (.I0(\y_max_work_reg[9]_0 [1]),
        .I1(Q[1]),
        .I2(\y_max_work_reg[9]_0 [0]),
        .I3(Q[0]),
        .O(y_max_work0_carry_i_8_n_0));
  LUT4 #(
    .INIT(16'hFCF4)) 
    \y_max_work[9]_i_1 
       (.I0(object_found_reg_0),
        .I1(color_detected),
        .I2(frame_start),
        .I3(y_max_work0_carry__0_n_3),
        .O(\y_max_work[9]_i_1_n_0 ));
  FDRE \y_max_work_reg[0] 
       (.C(pixel_clk),
        .CE(\y_max_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [0]),
        .Q(\y_max_work_reg[9]_0 [0]),
        .R(x_min_work0));
  FDRE \y_max_work_reg[1] 
       (.C(pixel_clk),
        .CE(\y_max_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [1]),
        .Q(\y_max_work_reg[9]_0 [1]),
        .R(x_min_work0));
  FDRE \y_max_work_reg[2] 
       (.C(pixel_clk),
        .CE(\y_max_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [2]),
        .Q(\y_max_work_reg[9]_0 [2]),
        .R(x_min_work0));
  FDRE \y_max_work_reg[3] 
       (.C(pixel_clk),
        .CE(\y_max_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [3]),
        .Q(\y_max_work_reg[9]_0 [3]),
        .R(x_min_work0));
  FDRE \y_max_work_reg[4] 
       (.C(pixel_clk),
        .CE(\y_max_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [4]),
        .Q(\y_max_work_reg[9]_0 [4]),
        .R(x_min_work0));
  FDRE \y_max_work_reg[5] 
       (.C(pixel_clk),
        .CE(\y_max_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [5]),
        .Q(\y_max_work_reg[9]_0 [5]),
        .R(x_min_work0));
  FDRE \y_max_work_reg[6] 
       (.C(pixel_clk),
        .CE(\y_max_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [6]),
        .Q(\y_max_work_reg[9]_0 [6]),
        .R(x_min_work0));
  FDRE \y_max_work_reg[7] 
       (.C(pixel_clk),
        .CE(\y_max_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [7]),
        .Q(\y_max_work_reg[9]_0 [7]),
        .R(x_min_work0));
  FDRE \y_max_work_reg[8] 
       (.C(pixel_clk),
        .CE(\y_max_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [8]),
        .Q(\y_max_work_reg[9]_0 [8]),
        .R(x_min_work0));
  FDRE \y_max_work_reg[9] 
       (.C(pixel_clk),
        .CE(\y_max_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [9]),
        .Q(\y_max_work_reg[9]_0 [9]),
        .R(x_min_work0));
  FDRE \y_min_reg[0] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_min_work_reg[9]_0 [0]),
        .Q(\y_min_reg[9]_1 [0]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \y_min_reg[1] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_min_work_reg[9]_0 [1]),
        .Q(\y_min_reg[9]_1 [1]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \y_min_reg[2] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_min_work_reg[9]_0 [2]),
        .Q(\y_min_reg[9]_1 [2]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \y_min_reg[3] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_min_work_reg[9]_0 [3]),
        .Q(\y_min_reg[9]_1 [3]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \y_min_reg[4] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_min_work_reg[9]_0 [4]),
        .Q(\y_min_reg[9]_1 [4]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \y_min_reg[5] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_min_work_reg[9]_0 [5]),
        .Q(\y_min_reg[9]_1 [5]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \y_min_reg[6] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_min_work_reg[9]_0 [6]),
        .Q(\y_min_reg[9]_1 [6]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \y_min_reg[7] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_min_work_reg[9]_0 [7]),
        .Q(\y_min_reg[9]_1 [7]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \y_min_reg[8] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_min_work_reg[9]_0 [8]),
        .Q(\y_min_reg[9]_1 [8]),
        .R(\x_min[10]_i_1_n_0 ));
  FDRE \y_min_reg[9] 
       (.C(pixel_clk),
        .CE(frame_end_d),
        .D(\y_min_work_reg[9]_0 [9]),
        .Q(\y_min_reg[9]_1 [9]),
        .R(\x_min[10]_i_1_n_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 y_min_work0_carry
       (.CI(1'b0),
        .CO({y_min_work0_carry_n_0,y_min_work0_carry_n_1,y_min_work0_carry_n_2,y_min_work0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({y_min_work0_carry_i_1_n_0,y_min_work0_carry_i_2_n_0,y_min_work0_carry_i_3_n_0,y_min_work0_carry_i_4_n_0}),
        .O(NLW_y_min_work0_carry_O_UNCONNECTED[3:0]),
        .S(y_min_work0_carry__0_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 y_min_work0_carry__0
       (.CI(y_min_work0_carry_n_0),
        .CO({NLW_y_min_work0_carry__0_CO_UNCONNECTED[3:1],y_min_work0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,y_min_work0_carry__0_i_1_n_0}),
        .O(NLW_y_min_work0_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,\y_min_work_reg[0]_0 }));
  LUT4 #(
    .INIT(16'h2F02)) 
    y_min_work0_carry__0_i_1
       (.I0(\y_min_work_reg[9]_0 [8]),
        .I1(Q[8]),
        .I2(Q[9]),
        .I3(\y_min_work_reg[9]_0 [9]),
        .O(y_min_work0_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    y_min_work0_carry_i_1
       (.I0(\y_min_work_reg[9]_0 [6]),
        .I1(Q[6]),
        .I2(Q[7]),
        .I3(\y_min_work_reg[9]_0 [7]),
        .O(y_min_work0_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    y_min_work0_carry_i_2
       (.I0(\y_min_work_reg[9]_0 [4]),
        .I1(Q[4]),
        .I2(Q[5]),
        .I3(\y_min_work_reg[9]_0 [5]),
        .O(y_min_work0_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    y_min_work0_carry_i_3
       (.I0(\y_min_work_reg[9]_0 [2]),
        .I1(Q[2]),
        .I2(Q[3]),
        .I3(\y_min_work_reg[9]_0 [3]),
        .O(y_min_work0_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    y_min_work0_carry_i_4
       (.I0(\y_min_work_reg[9]_0 [0]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\y_min_work_reg[9]_0 [1]),
        .O(y_min_work0_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'hFCF4)) 
    \y_min_work[9]_i_1 
       (.I0(object_found_reg_0),
        .I1(color_detected),
        .I2(frame_start),
        .I3(y_min_work0_carry__0_n_3),
        .O(\y_min_work[9]_i_1_n_0 ));
  FDRE \y_min_work_reg[0] 
       (.C(pixel_clk),
        .CE(\y_min_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [0]),
        .Q(\y_min_work_reg[9]_0 [0]),
        .R(x_min_work0));
  FDRE \y_min_work_reg[1] 
       (.C(pixel_clk),
        .CE(\y_min_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [1]),
        .Q(\y_min_work_reg[9]_0 [1]),
        .R(x_min_work0));
  FDRE \y_min_work_reg[2] 
       (.C(pixel_clk),
        .CE(\y_min_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [2]),
        .Q(\y_min_work_reg[9]_0 [2]),
        .R(x_min_work0));
  FDRE \y_min_work_reg[3] 
       (.C(pixel_clk),
        .CE(\y_min_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [3]),
        .Q(\y_min_work_reg[9]_0 [3]),
        .R(x_min_work0));
  FDRE \y_min_work_reg[4] 
       (.C(pixel_clk),
        .CE(\y_min_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [4]),
        .Q(\y_min_work_reg[9]_0 [4]),
        .R(x_min_work0));
  FDRE \y_min_work_reg[5] 
       (.C(pixel_clk),
        .CE(\y_min_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [5]),
        .Q(\y_min_work_reg[9]_0 [5]),
        .R(x_min_work0));
  FDRE \y_min_work_reg[6] 
       (.C(pixel_clk),
        .CE(\y_min_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [6]),
        .Q(\y_min_work_reg[9]_0 [6]),
        .R(x_min_work0));
  FDRE \y_min_work_reg[7] 
       (.C(pixel_clk),
        .CE(\y_min_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [7]),
        .Q(\y_min_work_reg[9]_0 [7]),
        .R(x_min_work0));
  FDRE \y_min_work_reg[8] 
       (.C(pixel_clk),
        .CE(\y_min_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [8]),
        .Q(\y_min_work_reg[9]_0 [8]),
        .R(x_min_work0));
  FDRE \y_min_work_reg[9] 
       (.C(pixel_clk),
        .CE(\y_min_work[9]_i_1_n_0 ),
        .D(\y_min_work_reg[9]_1 [9]),
        .Q(\y_min_work_reg[9]_0 [9]),
        .R(x_min_work0));
endmodule

(* ORIG_REF_NAME = "color_detector" *) 
module object_tracker_system_object_tracker_top_0_0_color_detector
   (\pixel_y_reg[9] ,
    color_detected,
    D,
    \x_min_work[10]_i_6_0 ,
    \x_min_work[10]_i_6_1 ,
    \x_min_work[10]_i_6_2 ,
    \x_min_work[10]_i_6_3 ,
    \x_min_work[10]_i_6_4 ,
    \x_min_work[10]_i_6_5 ,
    \x_min_work[10]_i_4_0 ,
    \x_min_work[10]_i_4_1 ,
    \x_min_work[10]_i_4_2 ,
    \x_min_work[10]_i_4_3 ,
    \x_min_work[10]_i_4_4 ,
    \x_min_work[10]_i_4_5 ,
    Q,
    \x_min_work_reg[10] ,
    \y_min_work_reg[0] ,
    pixel_x0,
    tracker_en);
  output [9:0]\pixel_y_reg[9] ;
  output color_detected;
  output [10:0]D;
  input [3:0]\x_min_work[10]_i_6_0 ;
  input [3:0]\x_min_work[10]_i_6_1 ;
  input [3:0]\x_min_work[10]_i_6_2 ;
  input [3:0]\x_min_work[10]_i_6_3 ;
  input [3:0]\x_min_work[10]_i_6_4 ;
  input [3:0]\x_min_work[10]_i_6_5 ;
  input [3:0]\x_min_work[10]_i_4_0 ;
  input [3:0]\x_min_work[10]_i_4_1 ;
  input [3:0]\x_min_work[10]_i_4_2 ;
  input [3:0]\x_min_work[10]_i_4_3 ;
  input [3:0]\x_min_work[10]_i_4_4 ;
  input [3:0]\x_min_work[10]_i_4_5 ;
  input [9:0]Q;
  input [10:0]\x_min_work_reg[10] ;
  input \y_min_work_reg[0] ;
  input pixel_x0;
  input tracker_en;

  wire [10:0]D;
  wire [9:0]Q;
  wire blue_match0__3_carry_n_0;
  wire blue_match0__3_carry_n_1;
  wire blue_match0__3_carry_n_2;
  wire blue_match0__3_carry_n_3;
  wire blue_match0_carry_n_0;
  wire blue_match0_carry_n_1;
  wire blue_match0_carry_n_2;
  wire blue_match0_carry_n_3;
  wire color_detected;
  wire green_match0__3_carry_n_0;
  wire green_match0__3_carry_n_1;
  wire green_match0__3_carry_n_2;
  wire green_match0__3_carry_n_3;
  wire green_match0_carry_n_0;
  wire green_match0_carry_n_1;
  wire green_match0_carry_n_2;
  wire green_match0_carry_n_3;
  wire pixel_x0;
  wire [9:0]\pixel_y_reg[9] ;
  wire red_match0__3_carry_n_0;
  wire red_match0__3_carry_n_1;
  wire red_match0__3_carry_n_2;
  wire red_match0__3_carry_n_3;
  wire red_match0_carry_n_0;
  wire red_match0_carry_n_1;
  wire red_match0_carry_n_2;
  wire red_match0_carry_n_3;
  wire tracker_en;
  wire [3:0]\x_min_work[10]_i_4_0 ;
  wire [3:0]\x_min_work[10]_i_4_1 ;
  wire [3:0]\x_min_work[10]_i_4_2 ;
  wire [3:0]\x_min_work[10]_i_4_3 ;
  wire [3:0]\x_min_work[10]_i_4_4 ;
  wire [3:0]\x_min_work[10]_i_4_5 ;
  wire [3:0]\x_min_work[10]_i_6_0 ;
  wire [3:0]\x_min_work[10]_i_6_1 ;
  wire [3:0]\x_min_work[10]_i_6_2 ;
  wire [3:0]\x_min_work[10]_i_6_3 ;
  wire [3:0]\x_min_work[10]_i_6_4 ;
  wire [3:0]\x_min_work[10]_i_6_5 ;
  wire \x_min_work[10]_i_6_n_0 ;
  wire [10:0]\x_min_work_reg[10] ;
  wire \y_min_work_reg[0] ;
  wire [3:0]NLW_blue_match0__3_carry_O_UNCONNECTED;
  wire [3:0]NLW_blue_match0_carry_O_UNCONNECTED;
  wire [3:0]NLW_green_match0__3_carry_O_UNCONNECTED;
  wire [3:0]NLW_green_match0_carry_O_UNCONNECTED;
  wire [3:0]NLW_red_match0__3_carry_O_UNCONNECTED;
  wire [3:0]NLW_red_match0_carry_O_UNCONNECTED;

  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 blue_match0__3_carry
       (.CI(1'b0),
        .CO({blue_match0__3_carry_n_0,blue_match0__3_carry_n_1,blue_match0__3_carry_n_2,blue_match0__3_carry_n_3}),
        .CYINIT(1'b1),
        .DI(\x_min_work[10]_i_4_2 ),
        .O(NLW_blue_match0__3_carry_O_UNCONNECTED[3:0]),
        .S(\x_min_work[10]_i_4_3 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 blue_match0_carry
       (.CI(1'b0),
        .CO({blue_match0_carry_n_0,blue_match0_carry_n_1,blue_match0_carry_n_2,blue_match0_carry_n_3}),
        .CYINIT(1'b1),
        .DI(\x_min_work[10]_i_6_0 ),
        .O(NLW_blue_match0_carry_O_UNCONNECTED[3:0]),
        .S(\x_min_work[10]_i_6_1 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 green_match0__3_carry
       (.CI(1'b0),
        .CO({green_match0__3_carry_n_0,green_match0__3_carry_n_1,green_match0__3_carry_n_2,green_match0__3_carry_n_3}),
        .CYINIT(1'b1),
        .DI(\x_min_work[10]_i_4_0 ),
        .O(NLW_green_match0__3_carry_O_UNCONNECTED[3:0]),
        .S(\x_min_work[10]_i_4_1 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 green_match0_carry
       (.CI(1'b0),
        .CO({green_match0_carry_n_0,green_match0_carry_n_1,green_match0_carry_n_2,green_match0_carry_n_3}),
        .CYINIT(1'b1),
        .DI(\x_min_work[10]_i_6_2 ),
        .O(NLW_green_match0_carry_O_UNCONNECTED[3:0]),
        .S(\x_min_work[10]_i_6_3 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 red_match0__3_carry
       (.CI(1'b0),
        .CO({red_match0__3_carry_n_0,red_match0__3_carry_n_1,red_match0__3_carry_n_2,red_match0__3_carry_n_3}),
        .CYINIT(1'b1),
        .DI(\x_min_work[10]_i_4_4 ),
        .O(NLW_red_match0__3_carry_O_UNCONNECTED[3:0]),
        .S(\x_min_work[10]_i_4_5 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 red_match0_carry
       (.CI(1'b0),
        .CO({red_match0_carry_n_0,red_match0_carry_n_1,red_match0_carry_n_2,red_match0_carry_n_3}),
        .CYINIT(1'b1),
        .DI(\x_min_work[10]_i_6_4 ),
        .O(NLW_red_match0_carry_O_UNCONNECTED[3:0]),
        .S(\x_min_work[10]_i_6_5 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_min_work[0]_i_1 
       (.I0(color_detected),
        .I1(\x_min_work_reg[10] [0]),
        .O(D[0]));
  LUT2 #(
    .INIT(4'h8)) 
    \x_min_work[10]_i_3 
       (.I0(color_detected),
        .I1(\x_min_work_reg[10] [10]),
        .O(D[10]));
  LUT6 #(
    .INIT(64'h0000800000000000)) 
    \x_min_work[10]_i_4 
       (.I0(green_match0__3_carry_n_0),
        .I1(blue_match0__3_carry_n_0),
        .I2(red_match0__3_carry_n_0),
        .I3(\x_min_work[10]_i_6_n_0 ),
        .I4(\y_min_work_reg[0] ),
        .I5(pixel_x0),
        .O(color_detected));
  LUT4 #(
    .INIT(16'h8000)) 
    \x_min_work[10]_i_6 
       (.I0(tracker_en),
        .I1(blue_match0_carry_n_0),
        .I2(green_match0_carry_n_0),
        .I3(red_match0_carry_n_0),
        .O(\x_min_work[10]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_min_work[1]_i_1 
       (.I0(color_detected),
        .I1(\x_min_work_reg[10] [1]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_min_work[2]_i_1 
       (.I0(color_detected),
        .I1(\x_min_work_reg[10] [2]),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_min_work[3]_i_1 
       (.I0(color_detected),
        .I1(\x_min_work_reg[10] [3]),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_min_work[4]_i_1 
       (.I0(color_detected),
        .I1(\x_min_work_reg[10] [4]),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_min_work[5]_i_1 
       (.I0(color_detected),
        .I1(\x_min_work_reg[10] [5]),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_min_work[6]_i_1 
       (.I0(color_detected),
        .I1(\x_min_work_reg[10] [6]),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_min_work[7]_i_1 
       (.I0(color_detected),
        .I1(\x_min_work_reg[10] [7]),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_min_work[8]_i_1 
       (.I0(color_detected),
        .I1(\x_min_work_reg[10] [8]),
        .O(D[8]));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \x_min_work[9]_i_1 
       (.I0(color_detected),
        .I1(\x_min_work_reg[10] [9]),
        .O(D[9]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_min_work[0]_i_1 
       (.I0(color_detected),
        .I1(Q[0]),
        .O(\pixel_y_reg[9] [0]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_min_work[1]_i_1 
       (.I0(color_detected),
        .I1(Q[1]),
        .O(\pixel_y_reg[9] [1]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_min_work[2]_i_1 
       (.I0(color_detected),
        .I1(Q[2]),
        .O(\pixel_y_reg[9] [2]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_min_work[3]_i_1 
       (.I0(color_detected),
        .I1(Q[3]),
        .O(\pixel_y_reg[9] [3]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_min_work[4]_i_1 
       (.I0(color_detected),
        .I1(Q[4]),
        .O(\pixel_y_reg[9] [4]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_min_work[5]_i_1 
       (.I0(color_detected),
        .I1(Q[5]),
        .O(\pixel_y_reg[9] [5]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_min_work[6]_i_1 
       (.I0(color_detected),
        .I1(Q[6]),
        .O(\pixel_y_reg[9] [6]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_min_work[7]_i_1 
       (.I0(color_detected),
        .I1(Q[7]),
        .O(\pixel_y_reg[9] [7]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_min_work[8]_i_1 
       (.I0(color_detected),
        .I1(Q[8]),
        .O(\pixel_y_reg[9] [8]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \y_min_work[9]_i_2 
       (.I0(color_detected),
        .I1(Q[9]),
        .O(\pixel_y_reg[9] [9]));
endmodule

(* ORIG_REF_NAME = "object_center_calculator" *) 
module object_tracker_system_object_tracker_top_0_0_object_center_calculator
   (\y_min_reg[3] ,
    \y_min_reg[7] ,
    \y_min_reg[9] ,
    \x_min_reg[3] ,
    \x_min_reg[7] ,
    \x_min_reg[10] ,
    \y_center[9]_INST_0_i_1 ,
    Q,
    \x_center[10]_INST_0_i_1 ,
    \x_center[10]_INST_0_i_1_0 );
  output [3:0]\y_min_reg[3] ;
  output [3:0]\y_min_reg[7] ;
  output [1:0]\y_min_reg[9] ;
  output [3:0]\x_min_reg[3] ;
  output [3:0]\x_min_reg[7] ;
  output [2:0]\x_min_reg[10] ;
  input [9:0]\y_center[9]_INST_0_i_1 ;
  input [9:0]Q;
  input [10:0]\x_center[10]_INST_0_i_1 ;
  input [10:0]\x_center[10]_INST_0_i_1_0 ;

  wire [9:0]Q;
  wire [10:0]\x_center[10]_INST_0_i_1 ;
  wire [10:0]\x_center[10]_INST_0_i_1_0 ;
  wire [2:0]\x_min_reg[10] ;
  wire [3:0]\x_min_reg[3] ;
  wire [3:0]\x_min_reg[7] ;
  wire [9:0]\y_center[9]_INST_0_i_1 ;
  wire [3:0]\y_min_reg[3] ;
  wire [3:0]\y_min_reg[7] ;
  wire [1:0]\y_min_reg[9] ;

  LUT2 #(
    .INIT(4'h6)) 
    \x_center[10]_INST_0_i_2 
       (.I0(\x_center[10]_INST_0_i_1 [10]),
        .I1(\x_center[10]_INST_0_i_1_0 [10]),
        .O(\x_min_reg[10] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_center[10]_INST_0_i_3 
       (.I0(\x_center[10]_INST_0_i_1 [9]),
        .I1(\x_center[10]_INST_0_i_1_0 [9]),
        .O(\x_min_reg[10] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_center[10]_INST_0_i_4 
       (.I0(\x_center[10]_INST_0_i_1 [8]),
        .I1(\x_center[10]_INST_0_i_1_0 [8]),
        .O(\x_min_reg[10] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_center[2]_INST_0_i_2 
       (.I0(\x_center[10]_INST_0_i_1 [3]),
        .I1(\x_center[10]_INST_0_i_1_0 [3]),
        .O(\x_min_reg[3] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_center[2]_INST_0_i_3 
       (.I0(\x_center[10]_INST_0_i_1 [2]),
        .I1(\x_center[10]_INST_0_i_1_0 [2]),
        .O(\x_min_reg[3] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_center[2]_INST_0_i_4 
       (.I0(\x_center[10]_INST_0_i_1 [1]),
        .I1(\x_center[10]_INST_0_i_1_0 [1]),
        .O(\x_min_reg[3] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_center[2]_INST_0_i_5 
       (.I0(\x_center[10]_INST_0_i_1 [0]),
        .I1(\x_center[10]_INST_0_i_1_0 [0]),
        .O(\x_min_reg[3] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_center[6]_INST_0_i_2 
       (.I0(\x_center[10]_INST_0_i_1 [7]),
        .I1(\x_center[10]_INST_0_i_1_0 [7]),
        .O(\x_min_reg[7] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_center[6]_INST_0_i_3 
       (.I0(\x_center[10]_INST_0_i_1 [6]),
        .I1(\x_center[10]_INST_0_i_1_0 [6]),
        .O(\x_min_reg[7] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_center[6]_INST_0_i_4 
       (.I0(\x_center[10]_INST_0_i_1 [5]),
        .I1(\x_center[10]_INST_0_i_1_0 [5]),
        .O(\x_min_reg[7] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_center[6]_INST_0_i_5 
       (.I0(\x_center[10]_INST_0_i_1 [4]),
        .I1(\x_center[10]_INST_0_i_1_0 [4]),
        .O(\x_min_reg[7] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    \y_center[2]_INST_0_i_2 
       (.I0(\y_center[9]_INST_0_i_1 [3]),
        .I1(Q[3]),
        .O(\y_min_reg[3] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    \y_center[2]_INST_0_i_3 
       (.I0(\y_center[9]_INST_0_i_1 [2]),
        .I1(Q[2]),
        .O(\y_min_reg[3] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    \y_center[2]_INST_0_i_4 
       (.I0(\y_center[9]_INST_0_i_1 [1]),
        .I1(Q[1]),
        .O(\y_min_reg[3] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    \y_center[2]_INST_0_i_5 
       (.I0(\y_center[9]_INST_0_i_1 [0]),
        .I1(Q[0]),
        .O(\y_min_reg[3] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    \y_center[6]_INST_0_i_2 
       (.I0(\y_center[9]_INST_0_i_1 [7]),
        .I1(Q[7]),
        .O(\y_min_reg[7] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    \y_center[6]_INST_0_i_3 
       (.I0(\y_center[9]_INST_0_i_1 [6]),
        .I1(Q[6]),
        .O(\y_min_reg[7] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    \y_center[6]_INST_0_i_4 
       (.I0(\y_center[9]_INST_0_i_1 [5]),
        .I1(Q[5]),
        .O(\y_min_reg[7] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    \y_center[6]_INST_0_i_5 
       (.I0(\y_center[9]_INST_0_i_1 [4]),
        .I1(Q[4]),
        .O(\y_min_reg[7] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    \y_center[9]_INST_0_i_2 
       (.I0(\y_center[9]_INST_0_i_1 [9]),
        .I1(Q[9]),
        .O(\y_min_reg[9] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    \y_center[9]_INST_0_i_3 
       (.I0(\y_center[9]_INST_0_i_1 [8]),
        .I1(Q[8]),
        .O(\y_min_reg[9] [0]));
endmodule

(* ORIG_REF_NAME = "object_tracker_top" *) 
module object_tracker_system_object_tracker_top_0_0_object_tracker_top
   (object_valid_reg,
    Q,
    \y_min_reg[9] ,
    rgb_out,
    \x_min_reg[10] ,
    \x_max_reg[10] ,
    frame_count,
    object_valid_reg_0,
    object_valid_reg_1,
    object_valid_reg_2,
    object_valid_reg_3,
    object_valid_reg_4,
    object_valid_reg_5,
    object_valid_reg_6,
    object_valid_reg_7,
    y_center,
    x_center,
    pixel_result_valid,
    rgb_in,
    tracker_en,
    rst_n,
    pixel_clk,
    overlay_en,
    vsync_in,
    de_in,
    b_max,
    g_max,
    r_max,
    g_min,
    b_min,
    r_min);
  output object_valid_reg;
  output [9:0]Q;
  output [9:0]\y_min_reg[9] ;
  output [23:0]rgb_out;
  output [10:0]\x_min_reg[10] ;
  output [10:0]\x_max_reg[10] ;
  output [31:0]frame_count;
  output object_valid_reg_0;
  output object_valid_reg_1;
  output object_valid_reg_2;
  output object_valid_reg_3;
  output object_valid_reg_4;
  output object_valid_reg_5;
  output object_valid_reg_6;
  output object_valid_reg_7;
  output [1:0]y_center;
  output [10:0]x_center;
  output pixel_result_valid;
  input [23:0]rgb_in;
  input tracker_en;
  input rst_n;
  input pixel_clk;
  input overlay_en;
  input vsync_in;
  input de_in;
  input [7:0]b_max;
  input [7:0]g_max;
  input [7:0]r_max;
  input [7:0]g_min;
  input [7:0]b_min;
  input [7:0]r_min;

  wire [9:0]Q;
  wire [7:0]b_max;
  wire [7:0]b_min;
  wire bottom_edge0;
  wire bounding_box_tracker_insta_n_0;
  wire bounding_box_tracker_insta_n_100;
  wire bounding_box_tracker_insta_n_101;
  wire bounding_box_tracker_insta_n_102;
  wire bounding_box_tracker_insta_n_103;
  wire bounding_box_tracker_insta_n_104;
  wire bounding_box_tracker_insta_n_105;
  wire bounding_box_tracker_insta_n_106;
  wire bounding_box_tracker_insta_n_107;
  wire bounding_box_tracker_insta_n_108;
  wire bounding_box_tracker_insta_n_109;
  wire bounding_box_tracker_insta_n_110;
  wire bounding_box_tracker_insta_n_111;
  wire bounding_box_tracker_insta_n_112;
  wire bounding_box_tracker_insta_n_113;
  wire bounding_box_tracker_insta_n_125;
  wire bounding_box_tracker_insta_n_126;
  wire bounding_box_tracker_insta_n_127;
  wire bounding_box_tracker_insta_n_128;
  wire bounding_box_tracker_insta_n_129;
  wire bounding_box_tracker_insta_n_130;
  wire bounding_box_tracker_insta_n_131;
  wire bounding_box_tracker_insta_n_132;
  wire bounding_box_tracker_insta_n_133;
  wire bounding_box_tracker_insta_n_134;
  wire bounding_box_tracker_insta_n_145;
  wire bounding_box_tracker_insta_n_146;
  wire bounding_box_tracker_insta_n_147;
  wire bounding_box_tracker_insta_n_148;
  wire bounding_box_tracker_insta_n_160;
  wire bounding_box_tracker_insta_n_161;
  wire bounding_box_tracker_insta_n_162;
  wire bounding_box_tracker_insta_n_163;
  wire bounding_box_tracker_insta_n_164;
  wire bounding_box_tracker_insta_n_165;
  wire bounding_box_tracker_insta_n_166;
  wire bounding_box_tracker_insta_n_167;
  wire bounding_box_tracker_insta_n_168;
  wire bounding_box_tracker_insta_n_169;
  wire bounding_box_tracker_insta_n_17;
  wire bounding_box_tracker_insta_n_18;
  wire bounding_box_tracker_insta_n_181;
  wire bounding_box_tracker_insta_n_182;
  wire bounding_box_tracker_insta_n_183;
  wire bounding_box_tracker_insta_n_184;
  wire bounding_box_tracker_insta_n_185;
  wire bounding_box_tracker_insta_n_186;
  wire bounding_box_tracker_insta_n_189;
  wire bounding_box_tracker_insta_n_19;
  wire bounding_box_tracker_insta_n_190;
  wire bounding_box_tracker_insta_n_191;
  wire bounding_box_tracker_insta_n_192;
  wire bounding_box_tracker_insta_n_193;
  wire bounding_box_tracker_insta_n_196;
  wire bounding_box_tracker_insta_n_197;
  wire bounding_box_tracker_insta_n_198;
  wire bounding_box_tracker_insta_n_199;
  wire bounding_box_tracker_insta_n_2;
  wire bounding_box_tracker_insta_n_20;
  wire bounding_box_tracker_insta_n_204;
  wire bounding_box_tracker_insta_n_205;
  wire bounding_box_tracker_insta_n_206;
  wire bounding_box_tracker_insta_n_207;
  wire bounding_box_tracker_insta_n_208;
  wire bounding_box_tracker_insta_n_209;
  wire bounding_box_tracker_insta_n_210;
  wire bounding_box_tracker_insta_n_211;
  wire bounding_box_tracker_insta_n_212;
  wire bounding_box_tracker_insta_n_213;
  wire bounding_box_tracker_insta_n_216;
  wire bounding_box_tracker_insta_n_217;
  wire bounding_box_tracker_insta_n_218;
  wire bounding_box_tracker_insta_n_219;
  wire bounding_box_tracker_insta_n_222;
  wire bounding_box_tracker_insta_n_223;
  wire bounding_box_tracker_insta_n_224;
  wire bounding_box_tracker_insta_n_225;
  wire bounding_box_tracker_insta_n_226;
  wire bounding_box_tracker_insta_n_227;
  wire bounding_box_tracker_insta_n_228;
  wire bounding_box_tracker_insta_n_229;
  wire bounding_box_tracker_insta_n_236;
  wire bounding_box_tracker_insta_n_237;
  wire bounding_box_tracker_insta_n_238;
  wire bounding_box_tracker_insta_n_239;
  wire bounding_box_tracker_insta_n_240;
  wire bounding_box_tracker_insta_n_241;
  wire bounding_box_tracker_insta_n_242;
  wire bounding_box_tracker_insta_n_243;
  wire bounding_box_tracker_insta_n_244;
  wire bounding_box_tracker_insta_n_245;
  wire bounding_box_tracker_insta_n_246;
  wire bounding_box_tracker_insta_n_247;
  wire bounding_box_tracker_insta_n_251;
  wire bounding_box_tracker_insta_n_252;
  wire bounding_box_tracker_insta_n_3;
  wire bounding_box_tracker_insta_n_4;
  wire bounding_box_tracker_insta_n_5;
  wire bounding_box_tracker_insta_n_55;
  wire bounding_box_tracker_insta_n_56;
  wire bounding_box_tracker_insta_n_57;
  wire bounding_box_tracker_insta_n_58;
  wire bounding_box_tracker_insta_n_59;
  wire bounding_box_tracker_insta_n_6;
  wire bounding_box_tracker_insta_n_60;
  wire bounding_box_tracker_insta_n_61;
  wire bounding_box_tracker_insta_n_62;
  wire bounding_box_tracker_insta_n_63;
  wire bounding_box_tracker_insta_n_64;
  wire bounding_box_tracker_insta_n_65;
  wire bounding_box_tracker_insta_n_66;
  wire bounding_box_tracker_insta_n_67;
  wire bounding_box_tracker_insta_n_68;
  wire bounding_box_tracker_insta_n_69;
  wire bounding_box_tracker_insta_n_70;
  wire bounding_box_tracker_insta_n_71;
  wire bounding_box_tracker_insta_n_72;
  wire bounding_box_tracker_insta_n_73;
  wire bounding_box_tracker_insta_n_74;
  wire bounding_box_tracker_insta_n_75;
  wire bounding_box_tracker_insta_n_76;
  wire bounding_box_tracker_insta_n_77;
  wire bounding_box_tracker_insta_n_78;
  wire bounding_box_tracker_insta_n_79;
  wire bounding_box_tracker_insta_n_80;
  wire bounding_box_tracker_insta_n_81;
  wire bounding_box_tracker_insta_n_82;
  wire bounding_box_tracker_insta_n_83;
  wire bounding_box_tracker_insta_n_84;
  wire bounding_box_tracker_insta_n_85;
  wire bounding_box_tracker_insta_n_86;
  wire bounding_box_tracker_insta_n_87;
  wire bounding_box_tracker_insta_n_88;
  wire bounding_box_tracker_insta_n_89;
  wire bounding_box_tracker_insta_n_90;
  wire bounding_box_tracker_insta_n_91;
  wire bounding_box_tracker_insta_n_92;
  wire bounding_box_tracker_insta_n_93;
  wire bounding_box_tracker_insta_n_94;
  wire bounding_box_tracker_insta_n_95;
  wire bounding_box_tracker_insta_n_96;
  wire bounding_box_tracker_insta_n_97;
  wire bounding_box_tracker_insta_n_98;
  wire bounding_box_tracker_insta_n_99;
  wire clear;
  wire color_detected;
  wire de_in;
  wire [31:0]frame_count;
  wire \frame_count[3]_i_2_n_0 ;
  wire \frame_count_reg[11]_i_1_n_0 ;
  wire \frame_count_reg[11]_i_1_n_1 ;
  wire \frame_count_reg[11]_i_1_n_2 ;
  wire \frame_count_reg[11]_i_1_n_3 ;
  wire \frame_count_reg[11]_i_1_n_4 ;
  wire \frame_count_reg[11]_i_1_n_5 ;
  wire \frame_count_reg[11]_i_1_n_6 ;
  wire \frame_count_reg[11]_i_1_n_7 ;
  wire \frame_count_reg[15]_i_1_n_0 ;
  wire \frame_count_reg[15]_i_1_n_1 ;
  wire \frame_count_reg[15]_i_1_n_2 ;
  wire \frame_count_reg[15]_i_1_n_3 ;
  wire \frame_count_reg[15]_i_1_n_4 ;
  wire \frame_count_reg[15]_i_1_n_5 ;
  wire \frame_count_reg[15]_i_1_n_6 ;
  wire \frame_count_reg[15]_i_1_n_7 ;
  wire \frame_count_reg[19]_i_1_n_0 ;
  wire \frame_count_reg[19]_i_1_n_1 ;
  wire \frame_count_reg[19]_i_1_n_2 ;
  wire \frame_count_reg[19]_i_1_n_3 ;
  wire \frame_count_reg[19]_i_1_n_4 ;
  wire \frame_count_reg[19]_i_1_n_5 ;
  wire \frame_count_reg[19]_i_1_n_6 ;
  wire \frame_count_reg[19]_i_1_n_7 ;
  wire \frame_count_reg[23]_i_1_n_0 ;
  wire \frame_count_reg[23]_i_1_n_1 ;
  wire \frame_count_reg[23]_i_1_n_2 ;
  wire \frame_count_reg[23]_i_1_n_3 ;
  wire \frame_count_reg[23]_i_1_n_4 ;
  wire \frame_count_reg[23]_i_1_n_5 ;
  wire \frame_count_reg[23]_i_1_n_6 ;
  wire \frame_count_reg[23]_i_1_n_7 ;
  wire \frame_count_reg[27]_i_1_n_0 ;
  wire \frame_count_reg[27]_i_1_n_1 ;
  wire \frame_count_reg[27]_i_1_n_2 ;
  wire \frame_count_reg[27]_i_1_n_3 ;
  wire \frame_count_reg[27]_i_1_n_4 ;
  wire \frame_count_reg[27]_i_1_n_5 ;
  wire \frame_count_reg[27]_i_1_n_6 ;
  wire \frame_count_reg[27]_i_1_n_7 ;
  wire \frame_count_reg[31]_i_3_n_1 ;
  wire \frame_count_reg[31]_i_3_n_2 ;
  wire \frame_count_reg[31]_i_3_n_3 ;
  wire \frame_count_reg[31]_i_3_n_4 ;
  wire \frame_count_reg[31]_i_3_n_5 ;
  wire \frame_count_reg[31]_i_3_n_6 ;
  wire \frame_count_reg[31]_i_3_n_7 ;
  wire \frame_count_reg[3]_i_1_n_0 ;
  wire \frame_count_reg[3]_i_1_n_1 ;
  wire \frame_count_reg[3]_i_1_n_2 ;
  wire \frame_count_reg[3]_i_1_n_3 ;
  wire \frame_count_reg[3]_i_1_n_4 ;
  wire \frame_count_reg[3]_i_1_n_5 ;
  wire \frame_count_reg[3]_i_1_n_6 ;
  wire \frame_count_reg[3]_i_1_n_7 ;
  wire \frame_count_reg[7]_i_1_n_0 ;
  wire \frame_count_reg[7]_i_1_n_1 ;
  wire \frame_count_reg[7]_i_1_n_2 ;
  wire \frame_count_reg[7]_i_1_n_3 ;
  wire \frame_count_reg[7]_i_1_n_4 ;
  wire \frame_count_reg[7]_i_1_n_5 ;
  wire \frame_count_reg[7]_i_1_n_6 ;
  wire \frame_count_reg[7]_i_1_n_7 ;
  wire frame_end;
  wire frame_end_d1;
  wire frame_end_d2_i_1_n_0;
  wire frame_start;
  wire [7:0]g_max;
  wire [7:0]g_min;
  wire horizontal_crosshair0;
  wire horizontal_crosshair1;
  wire horizontal_crosshair13_in;
  wire left_edge0;
  wire left_edge1;
  wire left_edge10_in;
  wire object_center_calculator_insta_n_0;
  wire object_center_calculator_insta_n_1;
  wire object_center_calculator_insta_n_10;
  wire object_center_calculator_insta_n_11;
  wire object_center_calculator_insta_n_12;
  wire object_center_calculator_insta_n_13;
  wire object_center_calculator_insta_n_14;
  wire object_center_calculator_insta_n_15;
  wire object_center_calculator_insta_n_16;
  wire object_center_calculator_insta_n_17;
  wire object_center_calculator_insta_n_18;
  wire object_center_calculator_insta_n_19;
  wire object_center_calculator_insta_n_2;
  wire object_center_calculator_insta_n_20;
  wire object_center_calculator_insta_n_3;
  wire object_center_calculator_insta_n_4;
  wire object_center_calculator_insta_n_5;
  wire object_center_calculator_insta_n_6;
  wire object_center_calculator_insta_n_7;
  wire object_center_calculator_insta_n_8;
  wire object_center_calculator_insta_n_9;
  wire object_valid_reg;
  wire object_valid_reg_0;
  wire object_valid_reg_1;
  wire object_valid_reg_2;
  wire object_valid_reg_3;
  wire object_valid_reg_4;
  wire object_valid_reg_5;
  wire object_valid_reg_6;
  wire object_valid_reg_7;
  wire overlay_en;
  wire pixel_clk;
  wire pixel_coordinate_generator_insta_n_0;
  wire pixel_coordinate_generator_insta_n_14;
  wire pixel_coordinate_generator_insta_n_26;
  wire pixel_coordinate_generator_insta_n_27;
  wire pixel_coordinate_generator_insta_n_28;
  wire pixel_coordinate_generator_insta_n_29;
  wire pixel_coordinate_generator_insta_n_30;
  wire pixel_coordinate_generator_insta_n_31;
  wire pixel_coordinate_generator_insta_n_32;
  wire pixel_coordinate_generator_insta_n_33;
  wire pixel_coordinate_generator_insta_n_34;
  wire pixel_coordinate_generator_insta_n_35;
  wire pixel_coordinate_generator_insta_n_36;
  wire pixel_coordinate_generator_insta_n_37;
  wire pixel_coordinate_generator_insta_n_38;
  wire pixel_coordinate_generator_insta_n_39;
  wire pixel_coordinate_generator_insta_n_40;
  wire pixel_coordinate_generator_insta_n_41;
  wire pixel_coordinate_generator_insta_n_42;
  wire pixel_coordinate_generator_insta_n_43;
  wire pixel_coordinate_generator_insta_n_44;
  wire pixel_coordinate_generator_insta_n_45;
  wire pixel_coordinate_generator_insta_n_46;
  wire pixel_coordinate_generator_insta_n_47;
  wire pixel_coordinate_generator_insta_n_48;
  wire pixel_coordinate_generator_insta_n_49;
  wire pixel_coordinate_generator_insta_n_50;
  wire pixel_coordinate_generator_insta_n_51;
  wire pixel_coordinate_generator_insta_n_52;
  wire pixel_coordinate_generator_insta_n_53;
  wire pixel_coordinate_generator_insta_n_54;
  wire pixel_coordinate_generator_insta_n_55;
  wire pixel_coordinate_generator_insta_n_56;
  wire pixel_coordinate_generator_insta_n_57;
  wire pixel_coordinate_generator_insta_n_58;
  wire pixel_coordinate_generator_insta_n_59;
  wire pixel_coordinate_generator_insta_n_60;
  wire pixel_coordinate_generator_insta_n_61;
  wire pixel_coordinate_generator_insta_n_62;
  wire pixel_coordinate_generator_insta_n_63;
  wire pixel_coordinate_generator_insta_n_64;
  wire pixel_coordinate_generator_insta_n_65;
  wire pixel_coordinate_generator_insta_n_66;
  wire pixel_coordinate_generator_insta_n_67;
  wire pixel_coordinate_generator_insta_n_68;
  wire pixel_coordinate_generator_insta_n_69;
  wire pixel_coordinate_generator_insta_n_70;
  wire pixel_coordinate_generator_insta_n_71;
  wire pixel_coordinate_generator_insta_n_72;
  wire pixel_coordinate_generator_insta_n_73;
  wire pixel_coordinate_generator_insta_n_74;
  wire pixel_coordinate_generator_insta_n_75;
  wire pixel_coordinate_generator_insta_n_76;
  wire pixel_coordinate_generator_insta_n_77;
  wire pixel_coordinate_generator_insta_n_78;
  wire pixel_coordinate_generator_insta_n_79;
  wire pixel_coordinate_generator_insta_n_80;
  wire pixel_coordinate_generator_insta_n_81;
  wire pixel_coordinate_generator_insta_n_82;
  wire pixel_coordinate_generator_insta_n_83;
  wire pixel_coordinate_generator_insta_n_84;
  wire pixel_coordinate_generator_insta_n_85;
  wire pixel_coordinate_generator_insta_n_86;
  wire pixel_coordinate_generator_insta_n_87;
  wire pixel_result_valid;
  wire [10:0]pixel_x;
  wire pixel_x0;
  wire [9:0]pixel_y;
  wire [7:0]r_max;
  wire [7:0]r_min;
  wire [23:0]rgb_in;
  wire [23:0]rgb_out;
  wire right_edge0;
  wire rst_n;
  wire top_edge0;
  wire top_edge1;
  wire top_edge11_in;
  wire tracker_en;
  wire vertical_crosshair0;
  wire vertical_crosshair1;
  wire vertical_crosshair12_in;
  wire vsync_in;
  wire [10:0]x_center;
  wire [10:0]\x_max_reg[10] ;
  wire [10:0]x_max_work;
  wire [10:0]\x_min_reg[10] ;
  wire [10:0]x_min_work;
  wire [1:0]y_center;
  wire [9:0]y_max_work;
  wire [9:0]\y_min_reg[9] ;
  wire [9:0]y_min_work;
  wire [3:3]\NLW_frame_count_reg[31]_i_3_CO_UNCONNECTED ;

  object_tracker_system_object_tracker_top_0_0_bounding_box_tracker bounding_box_tracker_insta
       (.CO(left_edge1),
        .D(x_min_work),
        .DI({pixel_coordinate_generator_insta_n_32,pixel_coordinate_generator_insta_n_33,pixel_coordinate_generator_insta_n_34,pixel_coordinate_generator_insta_n_35}),
        .Q(pixel_y),
        .S({pixel_coordinate_generator_insta_n_26,pixel_coordinate_generator_insta_n_27,pixel_coordinate_generator_insta_n_28,pixel_coordinate_generator_insta_n_29}),
        .b_max(b_max),
        .\b_max[6] ({bounding_box_tracker_insta_n_55,bounding_box_tracker_insta_n_56,bounding_box_tracker_insta_n_57,bounding_box_tracker_insta_n_58}),
        .b_min(b_min),
        .\b_min[7] ({bounding_box_tracker_insta_n_91,bounding_box_tracker_insta_n_92,bounding_box_tracker_insta_n_93,bounding_box_tracker_insta_n_94}),
        .color_detected(color_detected),
        .frame_end_d_reg_0(pixel_coordinate_generator_insta_n_86),
        .frame_start(frame_start),
        .g_max(g_max),
        .\g_max[6] ({bounding_box_tracker_insta_n_63,bounding_box_tracker_insta_n_64,bounding_box_tracker_insta_n_65,bounding_box_tracker_insta_n_66}),
        .g_min(g_min),
        .\g_min[7] ({bounding_box_tracker_insta_n_83,bounding_box_tracker_insta_n_84,bounding_box_tracker_insta_n_85,bounding_box_tracker_insta_n_86}),
        .object_found_reg_0(bounding_box_tracker_insta_n_0),
        .object_found_reg_1(pixel_coordinate_generator_insta_n_0),
        .object_valid_reg_0(object_valid_reg),
        .object_valid_reg_1(bounding_box_tracker_insta_n_2),
        .object_valid_reg_10(x_center[2]),
        .object_valid_reg_11(x_center[3]),
        .object_valid_reg_12({bounding_box_tracker_insta_n_226,bounding_box_tracker_insta_n_227}),
        .object_valid_reg_13(x_center[8]),
        .object_valid_reg_14(x_center[9]),
        .object_valid_reg_15(x_center[6]),
        .object_valid_reg_16(x_center[7]),
        .object_valid_reg_17(x_center[4]),
        .object_valid_reg_18(x_center[5]),
        .object_valid_reg_19({bounding_box_tracker_insta_n_246,bounding_box_tracker_insta_n_247}),
        .object_valid_reg_2(object_valid_reg_0),
        .object_valid_reg_3(object_valid_reg_1),
        .object_valid_reg_4(object_valid_reg_2),
        .object_valid_reg_5(object_valid_reg_3),
        .object_valid_reg_6(object_valid_reg_4),
        .object_valid_reg_7(object_valid_reg_5),
        .object_valid_reg_8(object_valid_reg_6),
        .object_valid_reg_9(object_valid_reg_7),
        .overlay_en(overlay_en),
        .pixel_clk(pixel_clk),
        .pixel_x0(pixel_x0),
        .\pixel_x_reg[10] ({bounding_box_tracker_insta_n_228,bounding_box_tracker_insta_n_229}),
        .\pixel_x_reg[10]_0 ({bounding_box_tracker_insta_n_244,bounding_box_tracker_insta_n_245}),
        .\pixel_x_reg[6] ({bounding_box_tracker_insta_n_222,bounding_box_tracker_insta_n_223,bounding_box_tracker_insta_n_224,bounding_box_tracker_insta_n_225}),
        .\pixel_x_reg[6]_0 ({bounding_box_tracker_insta_n_240,bounding_box_tracker_insta_n_241,bounding_box_tracker_insta_n_242,bounding_box_tracker_insta_n_243}),
        .\pixel_x_reg[7] ({bounding_box_tracker_insta_n_216,bounding_box_tracker_insta_n_217,bounding_box_tracker_insta_n_218,bounding_box_tracker_insta_n_219}),
        .\pixel_x_reg[7]_0 ({bounding_box_tracker_insta_n_236,bounding_box_tracker_insta_n_237,bounding_box_tracker_insta_n_238,bounding_box_tracker_insta_n_239}),
        .\pixel_x_reg[9] (bounding_box_tracker_insta_n_251),
        .\pixel_y_reg[6] ({bounding_box_tracker_insta_n_196,bounding_box_tracker_insta_n_197,bounding_box_tracker_insta_n_198,bounding_box_tracker_insta_n_199}),
        .\pixel_y_reg[6]_0 ({bounding_box_tracker_insta_n_204,bounding_box_tracker_insta_n_205,bounding_box_tracker_insta_n_206,bounding_box_tracker_insta_n_207}),
        .\pixel_y_reg[7] ({bounding_box_tracker_insta_n_190,bounding_box_tracker_insta_n_191,bounding_box_tracker_insta_n_192,bounding_box_tracker_insta_n_193}),
        .\pixel_y_reg[7]_0 ({bounding_box_tracker_insta_n_208,bounding_box_tracker_insta_n_209,bounding_box_tracker_insta_n_210,bounding_box_tracker_insta_n_211}),
        .\pixel_y_reg[8] (bounding_box_tracker_insta_n_189),
        .\pixel_y_reg[8]_0 (bounding_box_tracker_insta_n_213),
        .\pixel_y_reg[9] (bounding_box_tracker_insta_n_186),
        .\pixel_y_reg[9]_0 (bounding_box_tracker_insta_n_212),
        .r_max(r_max),
        .\r_max[6] ({bounding_box_tracker_insta_n_71,bounding_box_tracker_insta_n_72,bounding_box_tracker_insta_n_73,bounding_box_tracker_insta_n_74}),
        .r_min(r_min),
        .\r_min[7] ({bounding_box_tracker_insta_n_99,bounding_box_tracker_insta_n_100,bounding_box_tracker_insta_n_101,bounding_box_tracker_insta_n_102}),
        .rgb_in(rgb_in),
        .\rgb_in[14] ({bounding_box_tracker_insta_n_79,bounding_box_tracker_insta_n_80,bounding_box_tracker_insta_n_81,bounding_box_tracker_insta_n_82}),
        .\rgb_in[15] ({bounding_box_tracker_insta_n_67,bounding_box_tracker_insta_n_68,bounding_box_tracker_insta_n_69,bounding_box_tracker_insta_n_70}),
        .\rgb_in[22] ({bounding_box_tracker_insta_n_95,bounding_box_tracker_insta_n_96,bounding_box_tracker_insta_n_97,bounding_box_tracker_insta_n_98}),
        .\rgb_in[23] ({bounding_box_tracker_insta_n_75,bounding_box_tracker_insta_n_76,bounding_box_tracker_insta_n_77,bounding_box_tracker_insta_n_78}),
        .\rgb_in[6] ({bounding_box_tracker_insta_n_87,bounding_box_tracker_insta_n_88,bounding_box_tracker_insta_n_89,bounding_box_tracker_insta_n_90}),
        .\rgb_in[7] ({bounding_box_tracker_insta_n_59,bounding_box_tracker_insta_n_60,bounding_box_tracker_insta_n_61,bounding_box_tracker_insta_n_62}),
        .rgb_out(rgb_out),
        .\rgb_out[23]_INST_0_i_1_0 (top_edge1),
        .\rgb_out[23]_INST_0_i_1_1 (top_edge11_in),
        .\rgb_out[23]_INST_0_i_1_2 (top_edge0),
        .\rgb_out[23]_INST_0_i_1_3 (bottom_edge0),
        .\rgb_out[23]_INST_0_i_2_0 (horizontal_crosshair1),
        .\rgb_out[23]_INST_0_i_2_1 (horizontal_crosshair13_in),
        .\rgb_out[23]_INST_0_i_2_2 (horizontal_crosshair0),
        .\rgb_out[8] (left_edge10_in),
        .\rgb_out[8]_0 (right_edge0),
        .\rgb_out[8]_1 (left_edge0),
        .\rgb_out[8]_2 (vertical_crosshair1),
        .\rgb_out[8]_3 (vertical_crosshair12_in),
        .\rgb_out[8]_4 (vertical_crosshair0),
        .rst_n(rst_n),
        .tracker_en(tracker_en),
        .vertical_crosshair0_carry(pixel_x),
        .vsync_in(vsync_in),
        .x_center({x_center[10],x_center[1:0]}),
        .\x_center[10] ({object_center_calculator_insta_n_18,object_center_calculator_insta_n_19,object_center_calculator_insta_n_20}),
        .\x_center[2] ({object_center_calculator_insta_n_10,object_center_calculator_insta_n_11,object_center_calculator_insta_n_12,object_center_calculator_insta_n_13}),
        .\x_center[6] ({object_center_calculator_insta_n_14,object_center_calculator_insta_n_15,object_center_calculator_insta_n_16,object_center_calculator_insta_n_17}),
        .\x_max_reg[10]_0 (\x_max_reg[10] ),
        .\x_max_reg[10]_1 ({bounding_box_tracker_insta_n_164,bounding_box_tracker_insta_n_165}),
        .\x_max_reg[6]_0 ({bounding_box_tracker_insta_n_145,bounding_box_tracker_insta_n_146,bounding_box_tracker_insta_n_147,bounding_box_tracker_insta_n_148}),
        .\x_max_reg[9]_0 ({bounding_box_tracker_insta_n_160,bounding_box_tracker_insta_n_161,bounding_box_tracker_insta_n_162,bounding_box_tracker_insta_n_163}),
        .\x_max_work_reg[0]_0 ({pixel_coordinate_generator_insta_n_36,pixel_coordinate_generator_insta_n_37}),
        .\x_max_work_reg[10]_0 (x_max_work),
        .\x_min_reg[10]_0 (\x_min_reg[10] ),
        .\x_min_reg[10]_1 (bounding_box_tracker_insta_n_252),
        .\x_min_reg[9]_0 ({bounding_box_tracker_insta_n_166,bounding_box_tracker_insta_n_167,bounding_box_tracker_insta_n_168,bounding_box_tracker_insta_n_169}),
        .\x_min_work_reg[0]_0 ({pixel_coordinate_generator_insta_n_30,pixel_coordinate_generator_insta_n_31}),
        .\x_min_work_reg[10]_0 ({bounding_box_tracker_insta_n_103,bounding_box_tracker_insta_n_104,bounding_box_tracker_insta_n_105,bounding_box_tracker_insta_n_106,bounding_box_tracker_insta_n_107,bounding_box_tracker_insta_n_108,bounding_box_tracker_insta_n_109,bounding_box_tracker_insta_n_110,bounding_box_tracker_insta_n_111,bounding_box_tracker_insta_n_112,bounding_box_tracker_insta_n_113}),
        .y_center(y_center),
        .\y_center[2] ({object_center_calculator_insta_n_0,object_center_calculator_insta_n_1,object_center_calculator_insta_n_2,object_center_calculator_insta_n_3}),
        .\y_center[6] ({object_center_calculator_insta_n_4,object_center_calculator_insta_n_5,object_center_calculator_insta_n_6,object_center_calculator_insta_n_7}),
        .\y_center[9] ({object_center_calculator_insta_n_8,object_center_calculator_insta_n_9}),
        .\y_max_reg[6]_0 ({bounding_box_tracker_insta_n_181,bounding_box_tracker_insta_n_182,bounding_box_tracker_insta_n_183,bounding_box_tracker_insta_n_184}),
        .\y_max_reg[8]_0 (bounding_box_tracker_insta_n_185),
        .\y_max_reg[9]_0 ({bounding_box_tracker_insta_n_3,bounding_box_tracker_insta_n_4,bounding_box_tracker_insta_n_5,bounding_box_tracker_insta_n_6}),
        .\y_max_reg[9]_1 (Q),
        .y_max_work0_carry__0_0({pixel_coordinate_generator_insta_n_43,pixel_coordinate_generator_insta_n_44,pixel_coordinate_generator_insta_n_45,pixel_coordinate_generator_insta_n_46}),
        .\y_max_work_reg[0]_0 (pixel_coordinate_generator_insta_n_47),
        .\y_max_work_reg[9]_0 (y_max_work),
        .\y_min_reg[9]_0 ({bounding_box_tracker_insta_n_17,bounding_box_tracker_insta_n_18,bounding_box_tracker_insta_n_19,bounding_box_tracker_insta_n_20}),
        .\y_min_reg[9]_1 (\y_min_reg[9] ),
        .y_min_work0_carry__0_0({pixel_coordinate_generator_insta_n_38,pixel_coordinate_generator_insta_n_39,pixel_coordinate_generator_insta_n_40,pixel_coordinate_generator_insta_n_41}),
        .\y_min_work_reg[0]_0 (pixel_coordinate_generator_insta_n_42),
        .\y_min_work_reg[9]_0 ({bounding_box_tracker_insta_n_125,bounding_box_tracker_insta_n_126,bounding_box_tracker_insta_n_127,bounding_box_tracker_insta_n_128,bounding_box_tracker_insta_n_129,bounding_box_tracker_insta_n_130,bounding_box_tracker_insta_n_131,bounding_box_tracker_insta_n_132,bounding_box_tracker_insta_n_133,bounding_box_tracker_insta_n_134}),
        .\y_min_work_reg[9]_1 (y_min_work));
  object_tracker_system_object_tracker_top_0_0_color_detector color_detector_insta
       (.D(x_min_work),
        .Q(pixel_y),
        .color_detected(color_detected),
        .pixel_x0(pixel_x0),
        .\pixel_y_reg[9] (y_min_work),
        .tracker_en(tracker_en),
        .\x_min_work[10]_i_4_0 ({bounding_box_tracker_insta_n_79,bounding_box_tracker_insta_n_80,bounding_box_tracker_insta_n_81,bounding_box_tracker_insta_n_82}),
        .\x_min_work[10]_i_4_1 ({bounding_box_tracker_insta_n_83,bounding_box_tracker_insta_n_84,bounding_box_tracker_insta_n_85,bounding_box_tracker_insta_n_86}),
        .\x_min_work[10]_i_4_2 ({bounding_box_tracker_insta_n_87,bounding_box_tracker_insta_n_88,bounding_box_tracker_insta_n_89,bounding_box_tracker_insta_n_90}),
        .\x_min_work[10]_i_4_3 ({bounding_box_tracker_insta_n_91,bounding_box_tracker_insta_n_92,bounding_box_tracker_insta_n_93,bounding_box_tracker_insta_n_94}),
        .\x_min_work[10]_i_4_4 ({bounding_box_tracker_insta_n_95,bounding_box_tracker_insta_n_96,bounding_box_tracker_insta_n_97,bounding_box_tracker_insta_n_98}),
        .\x_min_work[10]_i_4_5 ({bounding_box_tracker_insta_n_99,bounding_box_tracker_insta_n_100,bounding_box_tracker_insta_n_101,bounding_box_tracker_insta_n_102}),
        .\x_min_work[10]_i_6_0 ({bounding_box_tracker_insta_n_55,bounding_box_tracker_insta_n_56,bounding_box_tracker_insta_n_57,bounding_box_tracker_insta_n_58}),
        .\x_min_work[10]_i_6_1 ({bounding_box_tracker_insta_n_59,bounding_box_tracker_insta_n_60,bounding_box_tracker_insta_n_61,bounding_box_tracker_insta_n_62}),
        .\x_min_work[10]_i_6_2 ({bounding_box_tracker_insta_n_63,bounding_box_tracker_insta_n_64,bounding_box_tracker_insta_n_65,bounding_box_tracker_insta_n_66}),
        .\x_min_work[10]_i_6_3 ({bounding_box_tracker_insta_n_67,bounding_box_tracker_insta_n_68,bounding_box_tracker_insta_n_69,bounding_box_tracker_insta_n_70}),
        .\x_min_work[10]_i_6_4 ({bounding_box_tracker_insta_n_71,bounding_box_tracker_insta_n_72,bounding_box_tracker_insta_n_73,bounding_box_tracker_insta_n_74}),
        .\x_min_work[10]_i_6_5 ({bounding_box_tracker_insta_n_75,bounding_box_tracker_insta_n_76,bounding_box_tracker_insta_n_77,bounding_box_tracker_insta_n_78}),
        .\x_min_work_reg[10] (pixel_x),
        .\y_min_work_reg[0] (pixel_coordinate_generator_insta_n_14));
  LUT1 #(
    .INIT(2'h1)) 
    \frame_count[31]_i_1 
       (.I0(rst_n),
        .O(clear));
  LUT1 #(
    .INIT(2'h1)) 
    \frame_count[3]_i_2 
       (.I0(frame_count[0]),
        .O(\frame_count[3]_i_2_n_0 ));
  FDRE \frame_count_reg[0] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[3]_i_1_n_7 ),
        .Q(frame_count[0]),
        .R(clear));
  FDRE \frame_count_reg[10] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[11]_i_1_n_5 ),
        .Q(frame_count[10]),
        .R(clear));
  FDRE \frame_count_reg[11] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[11]_i_1_n_4 ),
        .Q(frame_count[11]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \frame_count_reg[11]_i_1 
       (.CI(\frame_count_reg[7]_i_1_n_0 ),
        .CO({\frame_count_reg[11]_i_1_n_0 ,\frame_count_reg[11]_i_1_n_1 ,\frame_count_reg[11]_i_1_n_2 ,\frame_count_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\frame_count_reg[11]_i_1_n_4 ,\frame_count_reg[11]_i_1_n_5 ,\frame_count_reg[11]_i_1_n_6 ,\frame_count_reg[11]_i_1_n_7 }),
        .S(frame_count[11:8]));
  FDRE \frame_count_reg[12] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[15]_i_1_n_7 ),
        .Q(frame_count[12]),
        .R(clear));
  FDRE \frame_count_reg[13] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[15]_i_1_n_6 ),
        .Q(frame_count[13]),
        .R(clear));
  FDRE \frame_count_reg[14] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[15]_i_1_n_5 ),
        .Q(frame_count[14]),
        .R(clear));
  FDRE \frame_count_reg[15] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[15]_i_1_n_4 ),
        .Q(frame_count[15]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \frame_count_reg[15]_i_1 
       (.CI(\frame_count_reg[11]_i_1_n_0 ),
        .CO({\frame_count_reg[15]_i_1_n_0 ,\frame_count_reg[15]_i_1_n_1 ,\frame_count_reg[15]_i_1_n_2 ,\frame_count_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\frame_count_reg[15]_i_1_n_4 ,\frame_count_reg[15]_i_1_n_5 ,\frame_count_reg[15]_i_1_n_6 ,\frame_count_reg[15]_i_1_n_7 }),
        .S(frame_count[15:12]));
  FDRE \frame_count_reg[16] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[19]_i_1_n_7 ),
        .Q(frame_count[16]),
        .R(clear));
  FDRE \frame_count_reg[17] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[19]_i_1_n_6 ),
        .Q(frame_count[17]),
        .R(clear));
  FDRE \frame_count_reg[18] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[19]_i_1_n_5 ),
        .Q(frame_count[18]),
        .R(clear));
  FDRE \frame_count_reg[19] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[19]_i_1_n_4 ),
        .Q(frame_count[19]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \frame_count_reg[19]_i_1 
       (.CI(\frame_count_reg[15]_i_1_n_0 ),
        .CO({\frame_count_reg[19]_i_1_n_0 ,\frame_count_reg[19]_i_1_n_1 ,\frame_count_reg[19]_i_1_n_2 ,\frame_count_reg[19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\frame_count_reg[19]_i_1_n_4 ,\frame_count_reg[19]_i_1_n_5 ,\frame_count_reg[19]_i_1_n_6 ,\frame_count_reg[19]_i_1_n_7 }),
        .S(frame_count[19:16]));
  FDRE \frame_count_reg[1] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[3]_i_1_n_6 ),
        .Q(frame_count[1]),
        .R(clear));
  FDRE \frame_count_reg[20] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[23]_i_1_n_7 ),
        .Q(frame_count[20]),
        .R(clear));
  FDRE \frame_count_reg[21] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[23]_i_1_n_6 ),
        .Q(frame_count[21]),
        .R(clear));
  FDRE \frame_count_reg[22] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[23]_i_1_n_5 ),
        .Q(frame_count[22]),
        .R(clear));
  FDRE \frame_count_reg[23] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[23]_i_1_n_4 ),
        .Q(frame_count[23]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \frame_count_reg[23]_i_1 
       (.CI(\frame_count_reg[19]_i_1_n_0 ),
        .CO({\frame_count_reg[23]_i_1_n_0 ,\frame_count_reg[23]_i_1_n_1 ,\frame_count_reg[23]_i_1_n_2 ,\frame_count_reg[23]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\frame_count_reg[23]_i_1_n_4 ,\frame_count_reg[23]_i_1_n_5 ,\frame_count_reg[23]_i_1_n_6 ,\frame_count_reg[23]_i_1_n_7 }),
        .S(frame_count[23:20]));
  FDRE \frame_count_reg[24] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[27]_i_1_n_7 ),
        .Q(frame_count[24]),
        .R(clear));
  FDRE \frame_count_reg[25] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[27]_i_1_n_6 ),
        .Q(frame_count[25]),
        .R(clear));
  FDRE \frame_count_reg[26] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[27]_i_1_n_5 ),
        .Q(frame_count[26]),
        .R(clear));
  FDRE \frame_count_reg[27] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[27]_i_1_n_4 ),
        .Q(frame_count[27]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \frame_count_reg[27]_i_1 
       (.CI(\frame_count_reg[23]_i_1_n_0 ),
        .CO({\frame_count_reg[27]_i_1_n_0 ,\frame_count_reg[27]_i_1_n_1 ,\frame_count_reg[27]_i_1_n_2 ,\frame_count_reg[27]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\frame_count_reg[27]_i_1_n_4 ,\frame_count_reg[27]_i_1_n_5 ,\frame_count_reg[27]_i_1_n_6 ,\frame_count_reg[27]_i_1_n_7 }),
        .S(frame_count[27:24]));
  FDRE \frame_count_reg[28] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[31]_i_3_n_7 ),
        .Q(frame_count[28]),
        .R(clear));
  FDRE \frame_count_reg[29] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[31]_i_3_n_6 ),
        .Q(frame_count[29]),
        .R(clear));
  FDRE \frame_count_reg[2] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[3]_i_1_n_5 ),
        .Q(frame_count[2]),
        .R(clear));
  FDRE \frame_count_reg[30] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[31]_i_3_n_5 ),
        .Q(frame_count[30]),
        .R(clear));
  FDRE \frame_count_reg[31] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[31]_i_3_n_4 ),
        .Q(frame_count[31]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \frame_count_reg[31]_i_3 
       (.CI(\frame_count_reg[27]_i_1_n_0 ),
        .CO({\NLW_frame_count_reg[31]_i_3_CO_UNCONNECTED [3],\frame_count_reg[31]_i_3_n_1 ,\frame_count_reg[31]_i_3_n_2 ,\frame_count_reg[31]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\frame_count_reg[31]_i_3_n_4 ,\frame_count_reg[31]_i_3_n_5 ,\frame_count_reg[31]_i_3_n_6 ,\frame_count_reg[31]_i_3_n_7 }),
        .S(frame_count[31:28]));
  FDRE \frame_count_reg[3] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[3]_i_1_n_4 ),
        .Q(frame_count[3]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \frame_count_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\frame_count_reg[3]_i_1_n_0 ,\frame_count_reg[3]_i_1_n_1 ,\frame_count_reg[3]_i_1_n_2 ,\frame_count_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\frame_count_reg[3]_i_1_n_4 ,\frame_count_reg[3]_i_1_n_5 ,\frame_count_reg[3]_i_1_n_6 ,\frame_count_reg[3]_i_1_n_7 }),
        .S({frame_count[3:1],\frame_count[3]_i_2_n_0 }));
  FDRE \frame_count_reg[4] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[7]_i_1_n_7 ),
        .Q(frame_count[4]),
        .R(clear));
  FDRE \frame_count_reg[5] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[7]_i_1_n_6 ),
        .Q(frame_count[5]),
        .R(clear));
  FDRE \frame_count_reg[6] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[7]_i_1_n_5 ),
        .Q(frame_count[6]),
        .R(clear));
  FDRE \frame_count_reg[7] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[7]_i_1_n_4 ),
        .Q(frame_count[7]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \frame_count_reg[7]_i_1 
       (.CI(\frame_count_reg[3]_i_1_n_0 ),
        .CO({\frame_count_reg[7]_i_1_n_0 ,\frame_count_reg[7]_i_1_n_1 ,\frame_count_reg[7]_i_1_n_2 ,\frame_count_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\frame_count_reg[7]_i_1_n_4 ,\frame_count_reg[7]_i_1_n_5 ,\frame_count_reg[7]_i_1_n_6 ,\frame_count_reg[7]_i_1_n_7 }),
        .S(frame_count[7:4]));
  FDRE \frame_count_reg[8] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[11]_i_1_n_7 ),
        .Q(frame_count[8]),
        .R(clear));
  FDRE \frame_count_reg[9] 
       (.C(pixel_clk),
        .CE(frame_end),
        .D(\frame_count_reg[11]_i_1_n_6 ),
        .Q(frame_count[9]),
        .R(clear));
  FDRE frame_end_d1_reg
       (.C(pixel_clk),
        .CE(1'b1),
        .D(pixel_coordinate_generator_insta_n_87),
        .Q(frame_end_d1),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    frame_end_d2_i_1
       (.I0(frame_end_d1),
        .I1(rst_n),
        .O(frame_end_d2_i_1_n_0));
  FDRE frame_end_d2_reg
       (.C(pixel_clk),
        .CE(1'b1),
        .D(frame_end_d2_i_1_n_0),
        .Q(pixel_result_valid),
        .R(1'b0));
  object_tracker_system_object_tracker_top_0_0_object_center_calculator object_center_calculator_insta
       (.Q(Q),
        .\x_center[10]_INST_0_i_1 (\x_min_reg[10] ),
        .\x_center[10]_INST_0_i_1_0 (\x_max_reg[10] ),
        .\x_min_reg[10] ({object_center_calculator_insta_n_18,object_center_calculator_insta_n_19,object_center_calculator_insta_n_20}),
        .\x_min_reg[3] ({object_center_calculator_insta_n_10,object_center_calculator_insta_n_11,object_center_calculator_insta_n_12,object_center_calculator_insta_n_13}),
        .\x_min_reg[7] ({object_center_calculator_insta_n_14,object_center_calculator_insta_n_15,object_center_calculator_insta_n_16,object_center_calculator_insta_n_17}),
        .\y_center[9]_INST_0_i_1 (\y_min_reg[9] ),
        .\y_min_reg[3] ({object_center_calculator_insta_n_0,object_center_calculator_insta_n_1,object_center_calculator_insta_n_2,object_center_calculator_insta_n_3}),
        .\y_min_reg[7] ({object_center_calculator_insta_n_4,object_center_calculator_insta_n_5,object_center_calculator_insta_n_6,object_center_calculator_insta_n_7}),
        .\y_min_reg[9] ({object_center_calculator_insta_n_8,object_center_calculator_insta_n_9}));
  object_tracker_system_object_tracker_top_0_0_pixel_coordinate_generator pixel_coordinate_generator_insta
       (.DI({pixel_coordinate_generator_insta_n_32,pixel_coordinate_generator_insta_n_33,pixel_coordinate_generator_insta_n_34,pixel_coordinate_generator_insta_n_35}),
        .Q(pixel_x),
        .S({pixel_coordinate_generator_insta_n_26,pixel_coordinate_generator_insta_n_27,pixel_coordinate_generator_insta_n_28,pixel_coordinate_generator_insta_n_29}),
        .color_detected(color_detected),
        .de_in(de_in),
        .frame_end(frame_end),
        .frame_start(frame_start),
        .horizontal_crosshair0_carry(object_valid_reg_6),
        .horizontal_crosshair0_carry_0(object_valid_reg_4),
        .horizontal_crosshair0_carry_1(object_valid_reg_7),
        .horizontal_crosshair0_carry_2(object_valid_reg_5),
        .horizontal_crosshair0_carry_3(object_valid_reg_3),
        .horizontal_crosshair0_carry_4(object_valid_reg_2),
        .horizontal_crosshair0_carry_5(object_valid_reg_0),
        .left_edge1__4_carry__0(\y_min_reg[9] ),
        .left_edge1_carry__0(Q),
        .object_found_reg(pixel_coordinate_generator_insta_n_0),
        .object_found_reg_0(bounding_box_tracker_insta_n_0),
        .pixel_clk(pixel_clk),
        .pixel_x0(pixel_x0),
        .\pixel_x_reg[10]_0 ({pixel_coordinate_generator_insta_n_30,pixel_coordinate_generator_insta_n_31}),
        .\pixel_x_reg[10]_1 ({pixel_coordinate_generator_insta_n_36,pixel_coordinate_generator_insta_n_37}),
        .\pixel_x_reg[10]_2 ({pixel_coordinate_generator_insta_n_52,pixel_coordinate_generator_insta_n_53}),
        .\pixel_x_reg[10]_3 ({pixel_coordinate_generator_insta_n_62,pixel_coordinate_generator_insta_n_63}),
        .\pixel_x_reg[6]_0 ({pixel_coordinate_generator_insta_n_48,pixel_coordinate_generator_insta_n_49,pixel_coordinate_generator_insta_n_50,pixel_coordinate_generator_insta_n_51}),
        .\pixel_x_reg[6]_1 ({pixel_coordinate_generator_insta_n_54,pixel_coordinate_generator_insta_n_55,pixel_coordinate_generator_insta_n_56,pixel_coordinate_generator_insta_n_57}),
        .\pixel_x_reg[6]_2 ({pixel_coordinate_generator_insta_n_58,pixel_coordinate_generator_insta_n_59,pixel_coordinate_generator_insta_n_60,pixel_coordinate_generator_insta_n_61}),
        .\pixel_x_reg[7]_0 ({pixel_coordinate_generator_insta_n_83,pixel_coordinate_generator_insta_n_84,pixel_coordinate_generator_insta_n_85}),
        .\pixel_x_reg[8]_0 (pixel_coordinate_generator_insta_n_64),
        .\pixel_y_reg[6]_0 ({pixel_coordinate_generator_insta_n_43,pixel_coordinate_generator_insta_n_44,pixel_coordinate_generator_insta_n_45,pixel_coordinate_generator_insta_n_46}),
        .\pixel_y_reg[6]_1 ({pixel_coordinate_generator_insta_n_65,pixel_coordinate_generator_insta_n_66,pixel_coordinate_generator_insta_n_67,pixel_coordinate_generator_insta_n_68}),
        .\pixel_y_reg[6]_2 ({pixel_coordinate_generator_insta_n_70,pixel_coordinate_generator_insta_n_71,pixel_coordinate_generator_insta_n_72,pixel_coordinate_generator_insta_n_73}),
        .\pixel_y_reg[6]_3 ({pixel_coordinate_generator_insta_n_74,pixel_coordinate_generator_insta_n_75,pixel_coordinate_generator_insta_n_76,pixel_coordinate_generator_insta_n_77}),
        .\pixel_y_reg[7]_0 ({pixel_coordinate_generator_insta_n_38,pixel_coordinate_generator_insta_n_39,pixel_coordinate_generator_insta_n_40,pixel_coordinate_generator_insta_n_41}),
        .\pixel_y_reg[7]_1 ({pixel_coordinate_generator_insta_n_80,pixel_coordinate_generator_insta_n_81,pixel_coordinate_generator_insta_n_82}),
        .\pixel_y_reg[8]_0 (pixel_coordinate_generator_insta_n_47),
        .\pixel_y_reg[8]_1 (pixel_coordinate_generator_insta_n_69),
        .\pixel_y_reg[8]_2 (pixel_coordinate_generator_insta_n_78),
        .\pixel_y_reg[8]_3 (pixel_coordinate_generator_insta_n_79),
        .\pixel_y_reg[9]_0 (pixel_y),
        .\pixel_y_reg[9]_1 (pixel_coordinate_generator_insta_n_42),
        .rst_n(rst_n),
        .rst_n_0(pixel_coordinate_generator_insta_n_87),
        .top_edge1__6_carry__0(\x_min_reg[10] ),
        .top_edge1_carry__0(\x_max_reg[10] ),
        .tracker_en(tracker_en),
        .tracker_en_0(pixel_coordinate_generator_insta_n_86),
        .vsync_in(vsync_in),
        .vsync_in_0(pixel_coordinate_generator_insta_n_14),
        .x_center(x_center[8:0]),
        .x_max_work0_carry__0(x_max_work),
        .x_min_work0_carry__0({bounding_box_tracker_insta_n_103,bounding_box_tracker_insta_n_104,bounding_box_tracker_insta_n_105,bounding_box_tracker_insta_n_106,bounding_box_tracker_insta_n_107,bounding_box_tracker_insta_n_108,bounding_box_tracker_insta_n_109,bounding_box_tracker_insta_n_110,bounding_box_tracker_insta_n_111,bounding_box_tracker_insta_n_112,bounding_box_tracker_insta_n_113}),
        .y_center(y_center),
        .y_max_work0_carry__0(y_max_work),
        .y_min_work0_carry__0({bounding_box_tracker_insta_n_125,bounding_box_tracker_insta_n_126,bounding_box_tracker_insta_n_127,bounding_box_tracker_insta_n_128,bounding_box_tracker_insta_n_129,bounding_box_tracker_insta_n_130,bounding_box_tracker_insta_n_131,bounding_box_tracker_insta_n_132,bounding_box_tracker_insta_n_133,bounding_box_tracker_insta_n_134}));
  object_tracker_system_object_tracker_top_0_0_video_overlay_generator video_overlay_generator_insta
       (.CO(left_edge1),
        .S({bounding_box_tracker_insta_n_252,pixel_coordinate_generator_insta_n_64}),
        .horizontal_crosshair1__6_carry__0_0({bounding_box_tracker_insta_n_240,bounding_box_tracker_insta_n_241,bounding_box_tracker_insta_n_242,bounding_box_tracker_insta_n_243}),
        .horizontal_crosshair1__6_carry__0_1({bounding_box_tracker_insta_n_236,bounding_box_tracker_insta_n_237,bounding_box_tracker_insta_n_238,bounding_box_tracker_insta_n_239}),
        .horizontal_crosshair1_carry__0_0({bounding_box_tracker_insta_n_222,bounding_box_tracker_insta_n_223,bounding_box_tracker_insta_n_224,bounding_box_tracker_insta_n_225}),
        .horizontal_crosshair1_carry__0_1({bounding_box_tracker_insta_n_216,bounding_box_tracker_insta_n_217,bounding_box_tracker_insta_n_218,bounding_box_tracker_insta_n_219}),
        .left_edge1__4_carry__0_0({pixel_coordinate_generator_insta_n_70,pixel_coordinate_generator_insta_n_71,pixel_coordinate_generator_insta_n_72,pixel_coordinate_generator_insta_n_73}),
        .left_edge1__4_carry__0_1({pixel_coordinate_generator_insta_n_74,pixel_coordinate_generator_insta_n_75,pixel_coordinate_generator_insta_n_76,pixel_coordinate_generator_insta_n_77}),
        .left_edge1_carry__0_0({bounding_box_tracker_insta_n_181,bounding_box_tracker_insta_n_182,bounding_box_tracker_insta_n_183,bounding_box_tracker_insta_n_184}),
        .left_edge1_carry__0_1({pixel_coordinate_generator_insta_n_65,pixel_coordinate_generator_insta_n_66,pixel_coordinate_generator_insta_n_67,pixel_coordinate_generator_insta_n_68}),
        .object_valid_reg(horizontal_crosshair1),
        .object_valid_reg_0(horizontal_crosshair0),
        .\pixel_x_reg[10] (top_edge11_in),
        .\pixel_x_reg[10]_0 (horizontal_crosshair13_in),
        .\pixel_x_reg[9] (vertical_crosshair0),
        .\pixel_y_reg[8] (left_edge10_in),
        .\pixel_y_reg[8]_0 (vertical_crosshair1),
        .\pixel_y_reg[8]_1 (vertical_crosshair12_in),
        .\rgb_out[23]_INST_0_i_1 (bounding_box_tracker_insta_n_185),
        .\rgb_out[23]_INST_0_i_1_0 (pixel_coordinate_generator_insta_n_69),
        .\rgb_out[23]_INST_0_i_1_1 (pixel_coordinate_generator_insta_n_78),
        .\rgb_out[23]_INST_0_i_1_2 (pixel_coordinate_generator_insta_n_79),
        .\rgb_out[23]_INST_0_i_1_3 ({bounding_box_tracker_insta_n_166,bounding_box_tracker_insta_n_167,bounding_box_tracker_insta_n_168,bounding_box_tracker_insta_n_169}),
        .\rgb_out[23]_INST_0_i_1_4 ({bounding_box_tracker_insta_n_160,bounding_box_tracker_insta_n_161,bounding_box_tracker_insta_n_162,bounding_box_tracker_insta_n_163}),
        .\rgb_out[23]_INST_0_i_2 (bounding_box_tracker_insta_n_189),
        .\rgb_out[23]_INST_0_i_2_0 (bounding_box_tracker_insta_n_186),
        .\rgb_out[23]_INST_0_i_2_1 (bounding_box_tracker_insta_n_213),
        .\rgb_out[23]_INST_0_i_2_2 (bounding_box_tracker_insta_n_212),
        .\rgb_out[23]_INST_0_i_2_3 ({bounding_box_tracker_insta_n_251,pixel_coordinate_generator_insta_n_83,pixel_coordinate_generator_insta_n_84,pixel_coordinate_generator_insta_n_85}),
        .\rgb_out[23]_INST_0_i_3 ({bounding_box_tracker_insta_n_164,bounding_box_tracker_insta_n_165}),
        .\rgb_out[23]_INST_0_i_3_0 ({pixel_coordinate_generator_insta_n_52,pixel_coordinate_generator_insta_n_53}),
        .\rgb_out[23]_INST_0_i_3_1 ({pixel_coordinate_generator_insta_n_62,pixel_coordinate_generator_insta_n_63}),
        .\rgb_out[23]_INST_0_i_3_2 ({bounding_box_tracker_insta_n_3,bounding_box_tracker_insta_n_4,bounding_box_tracker_insta_n_5,bounding_box_tracker_insta_n_6}),
        .\rgb_out[23]_INST_0_i_3_3 ({bounding_box_tracker_insta_n_17,bounding_box_tracker_insta_n_18,bounding_box_tracker_insta_n_19,bounding_box_tracker_insta_n_20}),
        .\rgb_out[23]_INST_0_i_5 ({bounding_box_tracker_insta_n_226,bounding_box_tracker_insta_n_227}),
        .\rgb_out[23]_INST_0_i_5_0 ({bounding_box_tracker_insta_n_228,bounding_box_tracker_insta_n_229}),
        .\rgb_out[23]_INST_0_i_5_1 ({bounding_box_tracker_insta_n_244,bounding_box_tracker_insta_n_245}),
        .\rgb_out[23]_INST_0_i_5_2 ({bounding_box_tracker_insta_n_246,bounding_box_tracker_insta_n_247}),
        .\rgb_out[23]_INST_0_i_5_3 ({bounding_box_tracker_insta_n_2,pixel_coordinate_generator_insta_n_80,pixel_coordinate_generator_insta_n_81,pixel_coordinate_generator_insta_n_82}),
        .top_edge1__6_carry__0_0({pixel_coordinate_generator_insta_n_54,pixel_coordinate_generator_insta_n_55,pixel_coordinate_generator_insta_n_56,pixel_coordinate_generator_insta_n_57}),
        .top_edge1__6_carry__0_1({pixel_coordinate_generator_insta_n_58,pixel_coordinate_generator_insta_n_59,pixel_coordinate_generator_insta_n_60,pixel_coordinate_generator_insta_n_61}),
        .top_edge1_carry__0_0({bounding_box_tracker_insta_n_145,bounding_box_tracker_insta_n_146,bounding_box_tracker_insta_n_147,bounding_box_tracker_insta_n_148}),
        .top_edge1_carry__0_1({pixel_coordinate_generator_insta_n_48,pixel_coordinate_generator_insta_n_49,pixel_coordinate_generator_insta_n_50,pixel_coordinate_generator_insta_n_51}),
        .vertical_crosshair1__4_carry__0_0({bounding_box_tracker_insta_n_204,bounding_box_tracker_insta_n_205,bounding_box_tracker_insta_n_206,bounding_box_tracker_insta_n_207}),
        .vertical_crosshair1__4_carry__0_1({bounding_box_tracker_insta_n_208,bounding_box_tracker_insta_n_209,bounding_box_tracker_insta_n_210,bounding_box_tracker_insta_n_211}),
        .vertical_crosshair1_carry__0_0({bounding_box_tracker_insta_n_196,bounding_box_tracker_insta_n_197,bounding_box_tracker_insta_n_198,bounding_box_tracker_insta_n_199}),
        .vertical_crosshair1_carry__0_1({bounding_box_tracker_insta_n_190,bounding_box_tracker_insta_n_191,bounding_box_tracker_insta_n_192,bounding_box_tracker_insta_n_193}),
        .\x_max_reg[10] (top_edge1),
        .\x_max_reg[9] (right_edge0),
        .\x_min_reg[9] (left_edge0),
        .\y_max_reg[9] (bottom_edge0),
        .\y_min_reg[9] (top_edge0));
endmodule

(* ORIG_REF_NAME = "pixel_coordinate_generator" *) 
module object_tracker_system_object_tracker_top_0_0_pixel_coordinate_generator
   (object_found_reg,
    frame_start,
    Q,
    pixel_x0,
    vsync_in_0,
    frame_end,
    \pixel_y_reg[9]_0 ,
    S,
    \pixel_x_reg[10]_0 ,
    DI,
    \pixel_x_reg[10]_1 ,
    \pixel_y_reg[7]_0 ,
    \pixel_y_reg[9]_1 ,
    \pixel_y_reg[6]_0 ,
    \pixel_y_reg[8]_0 ,
    \pixel_x_reg[6]_0 ,
    \pixel_x_reg[10]_2 ,
    \pixel_x_reg[6]_1 ,
    \pixel_x_reg[6]_2 ,
    \pixel_x_reg[10]_3 ,
    \pixel_x_reg[8]_0 ,
    \pixel_y_reg[6]_1 ,
    \pixel_y_reg[8]_1 ,
    \pixel_y_reg[6]_2 ,
    \pixel_y_reg[6]_3 ,
    \pixel_y_reg[8]_2 ,
    \pixel_y_reg[8]_3 ,
    \pixel_y_reg[7]_1 ,
    \pixel_x_reg[7]_0 ,
    tracker_en_0,
    rst_n_0,
    pixel_clk,
    object_found_reg_0,
    color_detected,
    tracker_en,
    rst_n,
    de_in,
    vsync_in,
    x_min_work0_carry__0,
    x_max_work0_carry__0,
    y_min_work0_carry__0,
    y_max_work0_carry__0,
    top_edge1_carry__0,
    top_edge1__6_carry__0,
    left_edge1_carry__0,
    left_edge1__4_carry__0,
    y_center,
    horizontal_crosshair0_carry,
    horizontal_crosshair0_carry_0,
    horizontal_crosshair0_carry_1,
    horizontal_crosshair0_carry_2,
    horizontal_crosshair0_carry_3,
    horizontal_crosshair0_carry_4,
    horizontal_crosshair0_carry_5,
    x_center);
  output object_found_reg;
  output frame_start;
  output [10:0]Q;
  output pixel_x0;
  output vsync_in_0;
  output frame_end;
  output [9:0]\pixel_y_reg[9]_0 ;
  output [3:0]S;
  output [1:0]\pixel_x_reg[10]_0 ;
  output [3:0]DI;
  output [1:0]\pixel_x_reg[10]_1 ;
  output [3:0]\pixel_y_reg[7]_0 ;
  output [0:0]\pixel_y_reg[9]_1 ;
  output [3:0]\pixel_y_reg[6]_0 ;
  output [0:0]\pixel_y_reg[8]_0 ;
  output [3:0]\pixel_x_reg[6]_0 ;
  output [1:0]\pixel_x_reg[10]_2 ;
  output [3:0]\pixel_x_reg[6]_1 ;
  output [3:0]\pixel_x_reg[6]_2 ;
  output [1:0]\pixel_x_reg[10]_3 ;
  output [0:0]\pixel_x_reg[8]_0 ;
  output [3:0]\pixel_y_reg[6]_1 ;
  output [0:0]\pixel_y_reg[8]_1 ;
  output [3:0]\pixel_y_reg[6]_2 ;
  output [3:0]\pixel_y_reg[6]_3 ;
  output [0:0]\pixel_y_reg[8]_2 ;
  output [0:0]\pixel_y_reg[8]_3 ;
  output [2:0]\pixel_y_reg[7]_1 ;
  output [2:0]\pixel_x_reg[7]_0 ;
  output tracker_en_0;
  output rst_n_0;
  input pixel_clk;
  input object_found_reg_0;
  input color_detected;
  input tracker_en;
  input rst_n;
  input de_in;
  input vsync_in;
  input [10:0]x_min_work0_carry__0;
  input [10:0]x_max_work0_carry__0;
  input [9:0]y_min_work0_carry__0;
  input [9:0]y_max_work0_carry__0;
  input [10:0]top_edge1_carry__0;
  input [10:0]top_edge1__6_carry__0;
  input [9:0]left_edge1_carry__0;
  input [9:0]left_edge1__4_carry__0;
  input [1:0]y_center;
  input horizontal_crosshair0_carry;
  input horizontal_crosshair0_carry_0;
  input horizontal_crosshair0_carry_1;
  input horizontal_crosshair0_carry_2;
  input horizontal_crosshair0_carry_3;
  input horizontal_crosshair0_carry_4;
  input horizontal_crosshair0_carry_5;
  input [8:0]x_center;

  wire [3:0]DI;
  wire [10:0]Q;
  wire [3:0]S;
  wire color_detected;
  wire [9:3]data0;
  wire de_in;
  wire frame_complete_i_1_n_0;
  wire frame_complete_i_2_n_0;
  wire frame_complete_reg_n_0;
  wire \frame_count[31]_i_4_n_0 ;
  wire \frame_count[31]_i_5_n_0 ;
  wire frame_end;
  wire frame_start;
  wire frame_synced;
  wire frame_synced_i_1_n_0;
  wire horizontal_crosshair0_carry;
  wire horizontal_crosshair0_carry_0;
  wire horizontal_crosshair0_carry_1;
  wire horizontal_crosshair0_carry_2;
  wire horizontal_crosshair0_carry_3;
  wire horizontal_crosshair0_carry_4;
  wire horizontal_crosshair0_carry_5;
  wire [9:0]left_edge1__4_carry__0;
  wire [9:0]left_edge1_carry__0;
  wire object_found_reg;
  wire object_found_reg_0;
  wire pixel_clk;
  wire pixel_valid;
  wire [10:0]pixel_x;
  wire pixel_x0;
  wire \pixel_x[10]_i_4_n_0 ;
  wire \pixel_x[10]_i_5_n_0 ;
  wire \pixel_x[5]_i_2_n_0 ;
  wire \pixel_x[9]_i_2_n_0 ;
  wire [1:0]\pixel_x_reg[10]_0 ;
  wire [1:0]\pixel_x_reg[10]_1 ;
  wire [1:0]\pixel_x_reg[10]_2 ;
  wire [1:0]\pixel_x_reg[10]_3 ;
  wire [3:0]\pixel_x_reg[6]_0 ;
  wire [3:0]\pixel_x_reg[6]_1 ;
  wire [3:0]\pixel_x_reg[6]_2 ;
  wire [2:0]\pixel_x_reg[7]_0 ;
  wire [0:0]\pixel_x_reg[8]_0 ;
  wire [9:0]pixel_y;
  wire \pixel_y[2]_i_2_n_0 ;
  wire \pixel_y[6]_i_3_n_0 ;
  wire \pixel_y[9]_i_1_n_0 ;
  wire \pixel_y[9]_i_3_n_0 ;
  wire \pixel_y[9]_i_4_n_0 ;
  wire \pixel_y[9]_i_5_n_0 ;
  wire \pixel_y[9]_i_6_n_0 ;
  wire \pixel_y[9]_i_8_n_0 ;
  wire \pixel_y[9]_i_9_n_0 ;
  wire [3:0]\pixel_y_reg[6]_0 ;
  wire [3:0]\pixel_y_reg[6]_1 ;
  wire [3:0]\pixel_y_reg[6]_2 ;
  wire [3:0]\pixel_y_reg[6]_3 ;
  wire [3:0]\pixel_y_reg[7]_0 ;
  wire [2:0]\pixel_y_reg[7]_1 ;
  wire [0:0]\pixel_y_reg[8]_0 ;
  wire [0:0]\pixel_y_reg[8]_1 ;
  wire [0:0]\pixel_y_reg[8]_2 ;
  wire [0:0]\pixel_y_reg[8]_3 ;
  wire [9:0]\pixel_y_reg[9]_0 ;
  wire [0:0]\pixel_y_reg[9]_1 ;
  wire rst_n;
  wire rst_n_0;
  wire [10:0]top_edge1__6_carry__0;
  wire [10:0]top_edge1_carry__0;
  wire tracker_en;
  wire tracker_en_0;
  wire vsync_in;
  wire vsync_in_0;
  wire [8:0]x_center;
  wire [10:0]x_max_work0_carry__0;
  wire [10:0]x_min_work0_carry__0;
  wire \x_min_work[10]_i_10_n_0 ;
  wire \x_min_work[10]_i_7_n_0 ;
  wire \x_min_work[10]_i_8_n_0 ;
  wire \x_min_work[10]_i_9_n_0 ;
  wire [1:0]y_center;
  wire [9:0]y_max_work0_carry__0;
  wire [9:0]y_min_work0_carry__0;

  LUT6 #(
    .INIT(64'h00000000AAAAEAAA)) 
    frame_complete_i_1
       (.I0(frame_complete_reg_n_0),
        .I1(frame_complete_i_2_n_0),
        .I2(\pixel_y[9]_i_4_n_0 ),
        .I3(pixel_x0),
        .I4(\pixel_y[2]_i_2_n_0 ),
        .I5(vsync_in_0),
        .O(frame_complete_i_1_n_0));
  LUT6 #(
    .INIT(64'h0101000100000000)) 
    frame_complete_i_2
       (.I0(\pixel_y[9]_i_5_n_0 ),
        .I1(\pixel_y[9]_i_6_n_0 ),
        .I2(\pixel_y[9]_i_3_n_0 ),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[1]),
        .O(frame_complete_i_2_n_0));
  FDRE frame_complete_reg
       (.C(pixel_clk),
        .CE(1'b1),
        .D(frame_complete_i_1_n_0),
        .Q(frame_complete_reg_n_0),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \frame_count[31]_i_2 
       (.I0(\frame_count[31]_i_4_n_0 ),
        .I1(\pixel_y_reg[9]_0 [1]),
        .I2(\pixel_y_reg[9]_0 [0]),
        .I3(\pixel_y_reg[9]_0 [3]),
        .I4(\pixel_y_reg[9]_0 [2]),
        .I5(\frame_count[31]_i_5_n_0 ),
        .O(frame_end));
  LUT6 #(
    .INIT(64'h0000000080000000)) 
    \frame_count[31]_i_4 
       (.I0(pixel_valid),
        .I1(Q[6]),
        .I2(Q[3]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\pixel_y[9]_i_3_n_0 ),
        .O(\frame_count[31]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000080)) 
    \frame_count[31]_i_5 
       (.I0(\pixel_y_reg[9]_0 [6]),
        .I1(\pixel_y_reg[9]_0 [7]),
        .I2(\pixel_y_reg[9]_0 [9]),
        .I3(\pixel_y_reg[9]_0 [8]),
        .I4(\pixel_y_reg[9]_0 [5]),
        .I5(\pixel_y_reg[9]_0 [4]),
        .O(\frame_count[31]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \frame_count[31]_i_6 
       (.I0(frame_complete_reg_n_0),
        .I1(de_in),
        .I2(frame_synced),
        .I3(rst_n),
        .I4(vsync_in),
        .O(pixel_valid));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT2 #(
    .INIT(4'h8)) 
    frame_end_d1_i_1
       (.I0(frame_end),
        .I1(rst_n),
        .O(rst_n_0));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'h80)) 
    frame_end_d_i_1
       (.I0(frame_end),
        .I1(tracker_en),
        .I2(rst_n),
        .O(tracker_en_0));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'hE0)) 
    frame_synced_i_1
       (.I0(frame_synced),
        .I1(vsync_in),
        .I2(rst_n),
        .O(frame_synced_i_1_n_0));
  FDRE frame_synced_reg
       (.C(pixel_clk),
        .CE(1'b1),
        .D(frame_synced_i_1_n_0),
        .Q(frame_synced),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    horizontal_crosshair0_carry_i_2
       (.I0(\pixel_y_reg[9]_0 [7]),
        .I1(horizontal_crosshair0_carry_3),
        .I2(\pixel_y_reg[9]_0 [6]),
        .I3(horizontal_crosshair0_carry_4),
        .I4(\pixel_y_reg[9]_0 [8]),
        .I5(horizontal_crosshair0_carry_5),
        .O(\pixel_y_reg[7]_1 [2]));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    horizontal_crosshair0_carry_i_3
       (.I0(\pixel_y_reg[9]_0 [4]),
        .I1(horizontal_crosshair0_carry_0),
        .I2(\pixel_y_reg[9]_0 [3]),
        .I3(horizontal_crosshair0_carry_1),
        .I4(\pixel_y_reg[9]_0 [5]),
        .I5(horizontal_crosshair0_carry_2),
        .O(\pixel_y_reg[7]_1 [1]));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    horizontal_crosshair0_carry_i_4
       (.I0(\pixel_y_reg[9]_0 [1]),
        .I1(y_center[1]),
        .I2(\pixel_y_reg[9]_0 [0]),
        .I3(y_center[0]),
        .I4(\pixel_y_reg[9]_0 [2]),
        .I5(horizontal_crosshair0_carry),
        .O(\pixel_y_reg[7]_1 [0]));
  LUT4 #(
    .INIT(16'h2F02)) 
    left_edge1__4_carry__0_i_1
       (.I0(\pixel_y_reg[9]_0 [8]),
        .I1(left_edge1__4_carry__0[8]),
        .I2(left_edge1__4_carry__0[9]),
        .I3(\pixel_y_reg[9]_0 [9]),
        .O(\pixel_y_reg[8]_2 ));
  LUT4 #(
    .INIT(16'h9009)) 
    left_edge1__4_carry__0_i_2
       (.I0(\pixel_y_reg[9]_0 [8]),
        .I1(left_edge1__4_carry__0[8]),
        .I2(\pixel_y_reg[9]_0 [9]),
        .I3(left_edge1__4_carry__0[9]),
        .O(\pixel_y_reg[8]_3 ));
  LUT4 #(
    .INIT(16'h2F02)) 
    left_edge1__4_carry_i_1
       (.I0(\pixel_y_reg[9]_0 [6]),
        .I1(left_edge1__4_carry__0[6]),
        .I2(left_edge1__4_carry__0[7]),
        .I3(\pixel_y_reg[9]_0 [7]),
        .O(\pixel_y_reg[6]_2 [3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    left_edge1__4_carry_i_2
       (.I0(\pixel_y_reg[9]_0 [4]),
        .I1(left_edge1__4_carry__0[4]),
        .I2(left_edge1__4_carry__0[5]),
        .I3(\pixel_y_reg[9]_0 [5]),
        .O(\pixel_y_reg[6]_2 [2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    left_edge1__4_carry_i_3
       (.I0(\pixel_y_reg[9]_0 [2]),
        .I1(left_edge1__4_carry__0[2]),
        .I2(left_edge1__4_carry__0[3]),
        .I3(\pixel_y_reg[9]_0 [3]),
        .O(\pixel_y_reg[6]_2 [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    left_edge1__4_carry_i_4
       (.I0(\pixel_y_reg[9]_0 [0]),
        .I1(left_edge1__4_carry__0[0]),
        .I2(left_edge1__4_carry__0[1]),
        .I3(\pixel_y_reg[9]_0 [1]),
        .O(\pixel_y_reg[6]_2 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    left_edge1__4_carry_i_5
       (.I0(\pixel_y_reg[9]_0 [6]),
        .I1(left_edge1__4_carry__0[6]),
        .I2(\pixel_y_reg[9]_0 [7]),
        .I3(left_edge1__4_carry__0[7]),
        .O(\pixel_y_reg[6]_3 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    left_edge1__4_carry_i_6
       (.I0(\pixel_y_reg[9]_0 [4]),
        .I1(left_edge1__4_carry__0[4]),
        .I2(\pixel_y_reg[9]_0 [5]),
        .I3(left_edge1__4_carry__0[5]),
        .O(\pixel_y_reg[6]_3 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    left_edge1__4_carry_i_7
       (.I0(\pixel_y_reg[9]_0 [2]),
        .I1(left_edge1__4_carry__0[2]),
        .I2(\pixel_y_reg[9]_0 [3]),
        .I3(left_edge1__4_carry__0[3]),
        .O(\pixel_y_reg[6]_3 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    left_edge1__4_carry_i_8
       (.I0(\pixel_y_reg[9]_0 [0]),
        .I1(left_edge1__4_carry__0[0]),
        .I2(\pixel_y_reg[9]_0 [1]),
        .I3(left_edge1__4_carry__0[1]),
        .O(\pixel_y_reg[6]_3 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    left_edge1_carry__0_i_2
       (.I0(\pixel_y_reg[9]_0 [8]),
        .I1(left_edge1_carry__0[8]),
        .I2(left_edge1_carry__0[9]),
        .I3(\pixel_y_reg[9]_0 [9]),
        .O(\pixel_y_reg[8]_1 ));
  LUT4 #(
    .INIT(16'h9009)) 
    left_edge1_carry_i_5
       (.I0(\pixel_y_reg[9]_0 [6]),
        .I1(left_edge1_carry__0[6]),
        .I2(\pixel_y_reg[9]_0 [7]),
        .I3(left_edge1_carry__0[7]),
        .O(\pixel_y_reg[6]_1 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    left_edge1_carry_i_6
       (.I0(\pixel_y_reg[9]_0 [4]),
        .I1(left_edge1_carry__0[4]),
        .I2(\pixel_y_reg[9]_0 [5]),
        .I3(left_edge1_carry__0[5]),
        .O(\pixel_y_reg[6]_1 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    left_edge1_carry_i_7
       (.I0(\pixel_y_reg[9]_0 [2]),
        .I1(left_edge1_carry__0[2]),
        .I2(\pixel_y_reg[9]_0 [3]),
        .I3(left_edge1_carry__0[3]),
        .O(\pixel_y_reg[6]_1 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    left_edge1_carry_i_8
       (.I0(\pixel_y_reg[9]_0 [0]),
        .I1(left_edge1_carry__0[0]),
        .I2(\pixel_y_reg[9]_0 [1]),
        .I3(left_edge1_carry__0[1]),
        .O(\pixel_y_reg[6]_1 [0]));
  LUT5 #(
    .INIT(32'hF4000000)) 
    object_found_i_1
       (.I0(frame_start),
        .I1(object_found_reg_0),
        .I2(color_detected),
        .I3(tracker_en),
        .I4(rst_n),
        .O(object_found_reg));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \pixel_x[0]_i_1 
       (.I0(\pixel_x[10]_i_5_n_0 ),
        .I1(Q[0]),
        .O(pixel_x[0]));
  LUT2 #(
    .INIT(4'hB)) 
    \pixel_x[10]_i_1 
       (.I0(vsync_in),
        .I1(rst_n),
        .O(vsync_in_0));
  LUT3 #(
    .INIT(8'h08)) 
    \pixel_x[10]_i_2 
       (.I0(frame_synced),
        .I1(de_in),
        .I2(frame_complete_reg_n_0),
        .O(pixel_x0));
  LUT6 #(
    .INIT(64'h7FFF000080000000)) 
    \pixel_x[10]_i_3 
       (.I0(Q[9]),
        .I1(Q[7]),
        .I2(\pixel_x[10]_i_4_n_0 ),
        .I3(Q[8]),
        .I4(\pixel_x[10]_i_5_n_0 ),
        .I5(Q[10]),
        .O(pixel_x[10]));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \pixel_x[10]_i_4 
       (.I0(Q[6]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(\pixel_x[5]_i_2_n_0 ),
        .I4(Q[3]),
        .I5(Q[5]),
        .O(\pixel_x[10]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT5 #(
    .INIT(32'hF7FFFFFF)) 
    \pixel_x[10]_i_5 
       (.I0(Q[6]),
        .I1(Q[3]),
        .I2(\pixel_y[9]_i_3_n_0 ),
        .I3(Q[0]),
        .I4(Q[1]),
        .O(\pixel_x[10]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h28)) 
    \pixel_x[1]_i_1 
       (.I0(\pixel_x[10]_i_5_n_0 ),
        .I1(Q[0]),
        .I2(Q[1]),
        .O(pixel_x[1]));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT4 #(
    .INIT(16'h2A80)) 
    \pixel_x[2]_i_1 
       (.I0(\pixel_x[10]_i_5_n_0 ),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .O(pixel_x[2]));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \pixel_x[3]_i_1 
       (.I0(\pixel_x[10]_i_5_n_0 ),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(Q[3]),
        .O(pixel_x[3]));
  LUT6 #(
    .INIT(64'h2AAAAAAA80000000)) 
    \pixel_x[4]_i_1 
       (.I0(\pixel_x[10]_i_5_n_0 ),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(Q[3]),
        .I5(Q[4]),
        .O(pixel_x[4]));
  LUT6 #(
    .INIT(64'hA2AAAAAA08000000)) 
    \pixel_x[5]_i_1 
       (.I0(\pixel_x[10]_i_5_n_0 ),
        .I1(Q[3]),
        .I2(\pixel_x[5]_i_2_n_0 ),
        .I3(Q[2]),
        .I4(Q[4]),
        .I5(Q[5]),
        .O(pixel_x[5]));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \pixel_x[5]_i_2 
       (.I0(Q[0]),
        .I1(Q[1]),
        .O(\pixel_x[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'h48)) 
    \pixel_x[6]_i_1 
       (.I0(\pixel_x[9]_i_2_n_0 ),
        .I1(\pixel_x[10]_i_5_n_0 ),
        .I2(Q[6]),
        .O(pixel_x[6]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT4 #(
    .INIT(16'h7080)) 
    \pixel_x[7]_i_1 
       (.I0(Q[6]),
        .I1(\pixel_x[9]_i_2_n_0 ),
        .I2(\pixel_x[10]_i_5_n_0 ),
        .I3(Q[7]),
        .O(pixel_x[7]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT5 #(
    .INIT(32'h7F008000)) 
    \pixel_x[8]_i_1 
       (.I0(Q[7]),
        .I1(\pixel_x[9]_i_2_n_0 ),
        .I2(Q[6]),
        .I3(\pixel_x[10]_i_5_n_0 ),
        .I4(Q[8]),
        .O(pixel_x[8]));
  LUT6 #(
    .INIT(64'h7FFF000080000000)) 
    \pixel_x[9]_i_1 
       (.I0(Q[8]),
        .I1(Q[6]),
        .I2(\pixel_x[9]_i_2_n_0 ),
        .I3(Q[7]),
        .I4(\pixel_x[10]_i_5_n_0 ),
        .I5(Q[9]),
        .O(pixel_x[9]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \pixel_x[9]_i_2 
       (.I0(Q[5]),
        .I1(Q[3]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[2]),
        .I5(Q[4]),
        .O(\pixel_x[9]_i_2_n_0 ));
  FDRE \pixel_x_reg[0] 
       (.C(pixel_clk),
        .CE(pixel_x0),
        .D(pixel_x[0]),
        .Q(Q[0]),
        .R(vsync_in_0));
  FDRE \pixel_x_reg[10] 
       (.C(pixel_clk),
        .CE(pixel_x0),
        .D(pixel_x[10]),
        .Q(Q[10]),
        .R(vsync_in_0));
  FDRE \pixel_x_reg[1] 
       (.C(pixel_clk),
        .CE(pixel_x0),
        .D(pixel_x[1]),
        .Q(Q[1]),
        .R(vsync_in_0));
  FDRE \pixel_x_reg[2] 
       (.C(pixel_clk),
        .CE(pixel_x0),
        .D(pixel_x[2]),
        .Q(Q[2]),
        .R(vsync_in_0));
  FDRE \pixel_x_reg[3] 
       (.C(pixel_clk),
        .CE(pixel_x0),
        .D(pixel_x[3]),
        .Q(Q[3]),
        .R(vsync_in_0));
  FDRE \pixel_x_reg[4] 
       (.C(pixel_clk),
        .CE(pixel_x0),
        .D(pixel_x[4]),
        .Q(Q[4]),
        .R(vsync_in_0));
  FDRE \pixel_x_reg[5] 
       (.C(pixel_clk),
        .CE(pixel_x0),
        .D(pixel_x[5]),
        .Q(Q[5]),
        .R(vsync_in_0));
  FDRE \pixel_x_reg[6] 
       (.C(pixel_clk),
        .CE(pixel_x0),
        .D(pixel_x[6]),
        .Q(Q[6]),
        .R(vsync_in_0));
  FDRE \pixel_x_reg[7] 
       (.C(pixel_clk),
        .CE(pixel_x0),
        .D(pixel_x[7]),
        .Q(Q[7]),
        .R(vsync_in_0));
  FDRE \pixel_x_reg[8] 
       (.C(pixel_clk),
        .CE(pixel_x0),
        .D(pixel_x[8]),
        .Q(Q[8]),
        .R(vsync_in_0));
  FDRE \pixel_x_reg[9] 
       (.C(pixel_clk),
        .CE(pixel_x0),
        .D(pixel_x[9]),
        .Q(Q[9]),
        .R(vsync_in_0));
  LUT6 #(
    .INIT(64'h00000000FFFFFFDF)) 
    \pixel_y[0]_i_1 
       (.I0(\pixel_y_reg[9]_0 [7]),
        .I1(\pixel_y_reg[9]_0 [8]),
        .I2(\pixel_y_reg[9]_0 [9]),
        .I3(\pixel_y[9]_i_5_n_0 ),
        .I4(\pixel_y[9]_i_6_n_0 ),
        .I5(\pixel_y_reg[9]_0 [0]),
        .O(pixel_y[0]));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT5 #(
    .INIT(32'h00FEFE00)) 
    \pixel_y[1]_i_1 
       (.I0(\pixel_y[2]_i_2_n_0 ),
        .I1(\pixel_y[9]_i_5_n_0 ),
        .I2(\pixel_y[9]_i_6_n_0 ),
        .I3(\pixel_y_reg[9]_0 [1]),
        .I4(\pixel_y_reg[9]_0 [0]),
        .O(pixel_y[1]));
  LUT6 #(
    .INIT(64'h00FEFE00FE00FE00)) 
    \pixel_y[2]_i_1 
       (.I0(\pixel_y[2]_i_2_n_0 ),
        .I1(\pixel_y[9]_i_5_n_0 ),
        .I2(\pixel_y[9]_i_6_n_0 ),
        .I3(\pixel_y_reg[9]_0 [2]),
        .I4(\pixel_y_reg[9]_0 [0]),
        .I5(\pixel_y_reg[9]_0 [1]),
        .O(pixel_y[2]));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT3 #(
    .INIT(8'hDF)) 
    \pixel_y[2]_i_2 
       (.I0(\pixel_y_reg[9]_0 [7]),
        .I1(\pixel_y_reg[9]_0 [8]),
        .I2(\pixel_y_reg[9]_0 [9]),
        .O(\pixel_y[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFDF00000000)) 
    \pixel_y[3]_i_1 
       (.I0(\pixel_y_reg[9]_0 [7]),
        .I1(\pixel_y_reg[9]_0 [8]),
        .I2(\pixel_y_reg[9]_0 [9]),
        .I3(\pixel_y[9]_i_5_n_0 ),
        .I4(\pixel_y[9]_i_6_n_0 ),
        .I5(data0[3]),
        .O(pixel_y[3]));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \pixel_y[3]_i_2 
       (.I0(\pixel_y_reg[9]_0 [0]),
        .I1(\pixel_y_reg[9]_0 [1]),
        .I2(\pixel_y_reg[9]_0 [2]),
        .I3(\pixel_y_reg[9]_0 [3]),
        .O(data0[3]));
  LUT6 #(
    .INIT(64'hFFFFFFDF00000000)) 
    \pixel_y[4]_i_1 
       (.I0(\pixel_y_reg[9]_0 [7]),
        .I1(\pixel_y_reg[9]_0 [8]),
        .I2(\pixel_y_reg[9]_0 [9]),
        .I3(\pixel_y[9]_i_5_n_0 ),
        .I4(\pixel_y[9]_i_6_n_0 ),
        .I5(data0[4]),
        .O(pixel_y[4]));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \pixel_y[4]_i_2 
       (.I0(\pixel_y_reg[9]_0 [2]),
        .I1(\pixel_y_reg[9]_0 [1]),
        .I2(\pixel_y_reg[9]_0 [0]),
        .I3(\pixel_y_reg[9]_0 [3]),
        .I4(\pixel_y_reg[9]_0 [4]),
        .O(data0[4]));
  LUT6 #(
    .INIT(64'hFFFFFFDF00000000)) 
    \pixel_y[5]_i_1 
       (.I0(\pixel_y_reg[9]_0 [7]),
        .I1(\pixel_y_reg[9]_0 [8]),
        .I2(\pixel_y_reg[9]_0 [9]),
        .I3(\pixel_y[9]_i_5_n_0 ),
        .I4(\pixel_y[9]_i_6_n_0 ),
        .I5(data0[5]),
        .O(pixel_y[5]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \pixel_y[5]_i_2 
       (.I0(\pixel_y_reg[9]_0 [3]),
        .I1(\pixel_y_reg[9]_0 [0]),
        .I2(\pixel_y_reg[9]_0 [1]),
        .I3(\pixel_y_reg[9]_0 [2]),
        .I4(\pixel_y_reg[9]_0 [4]),
        .I5(\pixel_y_reg[9]_0 [5]),
        .O(data0[5]));
  LUT6 #(
    .INIT(64'hFFFFFFDF00000000)) 
    \pixel_y[6]_i_1 
       (.I0(\pixel_y_reg[9]_0 [7]),
        .I1(\pixel_y_reg[9]_0 [8]),
        .I2(\pixel_y_reg[9]_0 [9]),
        .I3(\pixel_y[9]_i_5_n_0 ),
        .I4(\pixel_y[9]_i_6_n_0 ),
        .I5(data0[6]),
        .O(pixel_y[6]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \pixel_y[6]_i_2 
       (.I0(\pixel_y_reg[9]_0 [4]),
        .I1(\pixel_y_reg[9]_0 [2]),
        .I2(\pixel_y[6]_i_3_n_0 ),
        .I3(\pixel_y_reg[9]_0 [3]),
        .I4(\pixel_y_reg[9]_0 [5]),
        .I5(\pixel_y_reg[9]_0 [6]),
        .O(data0[6]));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \pixel_y[6]_i_3 
       (.I0(\pixel_y_reg[9]_0 [0]),
        .I1(\pixel_y_reg[9]_0 [1]),
        .O(\pixel_y[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFDF00000000)) 
    \pixel_y[7]_i_1 
       (.I0(\pixel_y_reg[9]_0 [7]),
        .I1(\pixel_y_reg[9]_0 [8]),
        .I2(\pixel_y_reg[9]_0 [9]),
        .I3(\pixel_y[9]_i_5_n_0 ),
        .I4(\pixel_y[9]_i_6_n_0 ),
        .I5(data0[7]),
        .O(pixel_y[7]));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \pixel_y[7]_i_2 
       (.I0(\pixel_y[9]_i_9_n_0 ),
        .I1(\pixel_y_reg[9]_0 [6]),
        .I2(\pixel_y_reg[9]_0 [7]),
        .O(data0[7]));
  LUT6 #(
    .INIT(64'hFFFFFFDF00000000)) 
    \pixel_y[8]_i_1 
       (.I0(\pixel_y_reg[9]_0 [7]),
        .I1(\pixel_y_reg[9]_0 [8]),
        .I2(\pixel_y_reg[9]_0 [9]),
        .I3(\pixel_y[9]_i_5_n_0 ),
        .I4(\pixel_y[9]_i_6_n_0 ),
        .I5(data0[8]),
        .O(pixel_y[8]));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \pixel_y[8]_i_2 
       (.I0(\pixel_y_reg[9]_0 [6]),
        .I1(\pixel_y[9]_i_9_n_0 ),
        .I2(\pixel_y_reg[9]_0 [7]),
        .I3(\pixel_y_reg[9]_0 [8]),
        .O(data0[8]));
  LUT6 #(
    .INIT(64'h5100000000000000)) 
    \pixel_y[9]_i_1 
       (.I0(\pixel_y[9]_i_3_n_0 ),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(pixel_x0),
        .I5(\pixel_y[9]_i_4_n_0 ),
        .O(\pixel_y[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFDF00000000)) 
    \pixel_y[9]_i_2 
       (.I0(\pixel_y_reg[9]_0 [7]),
        .I1(\pixel_y_reg[9]_0 [8]),
        .I2(\pixel_y_reg[9]_0 [9]),
        .I3(\pixel_y[9]_i_5_n_0 ),
        .I4(\pixel_y[9]_i_6_n_0 ),
        .I5(data0[9]),
        .O(pixel_y[9]));
  LUT6 #(
    .INIT(64'hFFFFFFFF7FFFFFFF)) 
    \pixel_y[9]_i_3 
       (.I0(Q[4]),
        .I1(Q[2]),
        .I2(Q[7]),
        .I3(Q[5]),
        .I4(Q[10]),
        .I5(\pixel_y[9]_i_8_n_0 ),
        .O(\pixel_y[9]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hEAEA00EA00EA00EA)) 
    \pixel_y[9]_i_4 
       (.I0(Q[8]),
        .I1(Q[6]),
        .I2(Q[7]),
        .I3(Q[5]),
        .I4(Q[3]),
        .I5(Q[4]),
        .O(\pixel_y[9]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hEEEFEFEF)) 
    \pixel_y[9]_i_5 
       (.I0(\pixel_y_reg[9]_0 [5]),
        .I1(\pixel_y_reg[9]_0 [4]),
        .I2(\pixel_y_reg[9]_0 [8]),
        .I3(\pixel_y_reg[9]_0 [6]),
        .I4(\pixel_y_reg[9]_0 [7]),
        .O(\pixel_y[9]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF7FFF7F7F7FFF)) 
    \pixel_y[9]_i_6 
       (.I0(\pixel_y_reg[9]_0 [1]),
        .I1(\pixel_y_reg[9]_0 [0]),
        .I2(\pixel_y_reg[9]_0 [2]),
        .I3(\pixel_y_reg[9]_0 [5]),
        .I4(\pixel_y_reg[9]_0 [3]),
        .I5(\pixel_y_reg[9]_0 [4]),
        .O(\pixel_y[9]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \pixel_y[9]_i_7 
       (.I0(\pixel_y_reg[9]_0 [7]),
        .I1(\pixel_y[9]_i_9_n_0 ),
        .I2(\pixel_y_reg[9]_0 [6]),
        .I3(\pixel_y_reg[9]_0 [8]),
        .I4(\pixel_y_reg[9]_0 [9]),
        .O(data0[9]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \pixel_y[9]_i_8 
       (.I0(Q[9]),
        .I1(Q[8]),
        .O(\pixel_y[9]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \pixel_y[9]_i_9 
       (.I0(\pixel_y_reg[9]_0 [5]),
        .I1(\pixel_y_reg[9]_0 [3]),
        .I2(\pixel_y_reg[9]_0 [0]),
        .I3(\pixel_y_reg[9]_0 [1]),
        .I4(\pixel_y_reg[9]_0 [2]),
        .I5(\pixel_y_reg[9]_0 [4]),
        .O(\pixel_y[9]_i_9_n_0 ));
  FDRE \pixel_y_reg[0] 
       (.C(pixel_clk),
        .CE(\pixel_y[9]_i_1_n_0 ),
        .D(pixel_y[0]),
        .Q(\pixel_y_reg[9]_0 [0]),
        .R(vsync_in_0));
  FDRE \pixel_y_reg[1] 
       (.C(pixel_clk),
        .CE(\pixel_y[9]_i_1_n_0 ),
        .D(pixel_y[1]),
        .Q(\pixel_y_reg[9]_0 [1]),
        .R(vsync_in_0));
  FDRE \pixel_y_reg[2] 
       (.C(pixel_clk),
        .CE(\pixel_y[9]_i_1_n_0 ),
        .D(pixel_y[2]),
        .Q(\pixel_y_reg[9]_0 [2]),
        .R(vsync_in_0));
  FDRE \pixel_y_reg[3] 
       (.C(pixel_clk),
        .CE(\pixel_y[9]_i_1_n_0 ),
        .D(pixel_y[3]),
        .Q(\pixel_y_reg[9]_0 [3]),
        .R(vsync_in_0));
  FDRE \pixel_y_reg[4] 
       (.C(pixel_clk),
        .CE(\pixel_y[9]_i_1_n_0 ),
        .D(pixel_y[4]),
        .Q(\pixel_y_reg[9]_0 [4]),
        .R(vsync_in_0));
  FDRE \pixel_y_reg[5] 
       (.C(pixel_clk),
        .CE(\pixel_y[9]_i_1_n_0 ),
        .D(pixel_y[5]),
        .Q(\pixel_y_reg[9]_0 [5]),
        .R(vsync_in_0));
  FDRE \pixel_y_reg[6] 
       (.C(pixel_clk),
        .CE(\pixel_y[9]_i_1_n_0 ),
        .D(pixel_y[6]),
        .Q(\pixel_y_reg[9]_0 [6]),
        .R(vsync_in_0));
  FDRE \pixel_y_reg[7] 
       (.C(pixel_clk),
        .CE(\pixel_y[9]_i_1_n_0 ),
        .D(pixel_y[7]),
        .Q(\pixel_y_reg[9]_0 [7]),
        .R(vsync_in_0));
  FDRE \pixel_y_reg[8] 
       (.C(pixel_clk),
        .CE(\pixel_y[9]_i_1_n_0 ),
        .D(pixel_y[8]),
        .Q(\pixel_y_reg[9]_0 [8]),
        .R(vsync_in_0));
  FDRE \pixel_y_reg[9] 
       (.C(pixel_clk),
        .CE(\pixel_y[9]_i_1_n_0 ),
        .D(pixel_y[9]),
        .Q(\pixel_y_reg[9]_0 [9]),
        .R(vsync_in_0));
  LUT2 #(
    .INIT(4'h2)) 
    top_edge1__6_carry__0_i_1
       (.I0(Q[10]),
        .I1(top_edge1__6_carry__0[10]),
        .O(\pixel_x_reg[10]_3 [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    top_edge1__6_carry__0_i_2
       (.I0(Q[8]),
        .I1(top_edge1__6_carry__0[8]),
        .I2(top_edge1__6_carry__0[9]),
        .I3(Q[9]),
        .O(\pixel_x_reg[10]_3 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    top_edge1__6_carry__0_i_4
       (.I0(Q[8]),
        .I1(top_edge1__6_carry__0[8]),
        .I2(Q[9]),
        .I3(top_edge1__6_carry__0[9]),
        .O(\pixel_x_reg[8]_0 ));
  LUT4 #(
    .INIT(16'h2F02)) 
    top_edge1__6_carry_i_1
       (.I0(Q[6]),
        .I1(top_edge1__6_carry__0[6]),
        .I2(top_edge1__6_carry__0[7]),
        .I3(Q[7]),
        .O(\pixel_x_reg[6]_1 [3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    top_edge1__6_carry_i_2
       (.I0(Q[4]),
        .I1(top_edge1__6_carry__0[4]),
        .I2(top_edge1__6_carry__0[5]),
        .I3(Q[5]),
        .O(\pixel_x_reg[6]_1 [2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    top_edge1__6_carry_i_3
       (.I0(Q[2]),
        .I1(top_edge1__6_carry__0[2]),
        .I2(top_edge1__6_carry__0[3]),
        .I3(Q[3]),
        .O(\pixel_x_reg[6]_1 [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    top_edge1__6_carry_i_4
       (.I0(Q[0]),
        .I1(top_edge1__6_carry__0[0]),
        .I2(top_edge1__6_carry__0[1]),
        .I3(Q[1]),
        .O(\pixel_x_reg[6]_1 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    top_edge1__6_carry_i_5
       (.I0(Q[6]),
        .I1(top_edge1__6_carry__0[6]),
        .I2(Q[7]),
        .I3(top_edge1__6_carry__0[7]),
        .O(\pixel_x_reg[6]_2 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    top_edge1__6_carry_i_6
       (.I0(Q[4]),
        .I1(top_edge1__6_carry__0[4]),
        .I2(Q[5]),
        .I3(top_edge1__6_carry__0[5]),
        .O(\pixel_x_reg[6]_2 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    top_edge1__6_carry_i_7
       (.I0(Q[2]),
        .I1(top_edge1__6_carry__0[2]),
        .I2(Q[3]),
        .I3(top_edge1__6_carry__0[3]),
        .O(\pixel_x_reg[6]_2 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    top_edge1__6_carry_i_8
       (.I0(Q[0]),
        .I1(top_edge1__6_carry__0[0]),
        .I2(Q[1]),
        .I3(top_edge1__6_carry__0[1]),
        .O(\pixel_x_reg[6]_2 [0]));
  LUT2 #(
    .INIT(4'h9)) 
    top_edge1_carry__0_i_3
       (.I0(Q[10]),
        .I1(top_edge1_carry__0[10]),
        .O(\pixel_x_reg[10]_2 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    top_edge1_carry__0_i_4
       (.I0(Q[8]),
        .I1(top_edge1_carry__0[8]),
        .I2(Q[9]),
        .I3(top_edge1_carry__0[9]),
        .O(\pixel_x_reg[10]_2 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    top_edge1_carry_i_5
       (.I0(Q[6]),
        .I1(top_edge1_carry__0[6]),
        .I2(Q[7]),
        .I3(top_edge1_carry__0[7]),
        .O(\pixel_x_reg[6]_0 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    top_edge1_carry_i_6
       (.I0(Q[4]),
        .I1(top_edge1_carry__0[4]),
        .I2(Q[5]),
        .I3(top_edge1_carry__0[5]),
        .O(\pixel_x_reg[6]_0 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    top_edge1_carry_i_7
       (.I0(Q[2]),
        .I1(top_edge1_carry__0[2]),
        .I2(Q[3]),
        .I3(top_edge1_carry__0[3]),
        .O(\pixel_x_reg[6]_0 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    top_edge1_carry_i_8
       (.I0(Q[0]),
        .I1(top_edge1_carry__0[0]),
        .I2(Q[1]),
        .I3(top_edge1_carry__0[1]),
        .O(\pixel_x_reg[6]_0 [0]));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    vertical_crosshair0_carry_i_2
       (.I0(Q[7]),
        .I1(x_center[7]),
        .I2(Q[6]),
        .I3(x_center[6]),
        .I4(Q[8]),
        .I5(x_center[8]),
        .O(\pixel_x_reg[7]_0 [2]));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    vertical_crosshair0_carry_i_3
       (.I0(Q[4]),
        .I1(x_center[4]),
        .I2(Q[3]),
        .I3(x_center[3]),
        .I4(Q[5]),
        .I5(x_center[5]),
        .O(\pixel_x_reg[7]_0 [1]));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    vertical_crosshair0_carry_i_4
       (.I0(Q[1]),
        .I1(x_center[1]),
        .I2(Q[0]),
        .I3(x_center[0]),
        .I4(Q[2]),
        .I5(x_center[2]),
        .O(\pixel_x_reg[7]_0 [0]));
  LUT2 #(
    .INIT(4'h2)) 
    x_max_work0_carry__0_i_1
       (.I0(Q[10]),
        .I1(x_max_work0_carry__0[10]),
        .O(\pixel_x_reg[10]_1 [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    x_max_work0_carry__0_i_2
       (.I0(Q[8]),
        .I1(x_max_work0_carry__0[8]),
        .I2(x_max_work0_carry__0[9]),
        .I3(Q[9]),
        .O(\pixel_x_reg[10]_1 [0]));
  LUT4 #(
    .INIT(16'h2F02)) 
    x_max_work0_carry_i_1
       (.I0(Q[6]),
        .I1(x_max_work0_carry__0[6]),
        .I2(x_max_work0_carry__0[7]),
        .I3(Q[7]),
        .O(DI[3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    x_max_work0_carry_i_2
       (.I0(Q[4]),
        .I1(x_max_work0_carry__0[4]),
        .I2(x_max_work0_carry__0[5]),
        .I3(Q[5]),
        .O(DI[2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    x_max_work0_carry_i_3
       (.I0(Q[2]),
        .I1(x_max_work0_carry__0[2]),
        .I2(x_max_work0_carry__0[3]),
        .I3(Q[3]),
        .O(DI[1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    x_max_work0_carry_i_4
       (.I0(Q[0]),
        .I1(x_max_work0_carry__0[0]),
        .I2(x_max_work0_carry__0[1]),
        .I3(Q[1]),
        .O(DI[0]));
  LUT2 #(
    .INIT(4'h9)) 
    x_min_work0_carry__0_i_3
       (.I0(Q[10]),
        .I1(x_min_work0_carry__0[10]),
        .O(\pixel_x_reg[10]_0 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    x_min_work0_carry__0_i_4
       (.I0(Q[9]),
        .I1(x_min_work0_carry__0[9]),
        .I2(Q[8]),
        .I3(x_min_work0_carry__0[8]),
        .O(\pixel_x_reg[10]_0 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    x_min_work0_carry_i_5
       (.I0(Q[7]),
        .I1(x_min_work0_carry__0[7]),
        .I2(Q[6]),
        .I3(x_min_work0_carry__0[6]),
        .O(S[3]));
  LUT4 #(
    .INIT(16'h9009)) 
    x_min_work0_carry_i_6
       (.I0(Q[5]),
        .I1(x_min_work0_carry__0[5]),
        .I2(Q[4]),
        .I3(x_min_work0_carry__0[4]),
        .O(S[2]));
  LUT4 #(
    .INIT(16'h9009)) 
    x_min_work0_carry_i_7
       (.I0(Q[3]),
        .I1(x_min_work0_carry__0[3]),
        .I2(Q[2]),
        .I3(x_min_work0_carry__0[2]),
        .O(S[1]));
  LUT4 #(
    .INIT(16'h9009)) 
    x_min_work0_carry_i_8
       (.I0(Q[1]),
        .I1(x_min_work0_carry__0[1]),
        .I2(Q[0]),
        .I3(x_min_work0_carry__0[0]),
        .O(S[0]));
  LUT4 #(
    .INIT(16'h0001)) 
    \x_min_work[10]_i_10 
       (.I0(Q[6]),
        .I1(Q[5]),
        .I2(Q[4]),
        .I3(Q[3]),
        .O(\x_min_work[10]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h0000000800000000)) 
    \x_min_work[10]_i_5 
       (.I0(\x_min_work[10]_i_7_n_0 ),
        .I1(\x_min_work[10]_i_8_n_0 ),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\x_min_work[10]_i_9_n_0 ),
        .O(frame_start));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \x_min_work[10]_i_7 
       (.I0(\pixel_y_reg[9]_0 [6]),
        .I1(\pixel_y_reg[9]_0 [7]),
        .I2(\pixel_y_reg[9]_0 [8]),
        .I3(\pixel_y_reg[9]_0 [9]),
        .I4(\pixel_y_reg[9]_0 [5]),
        .I5(\pixel_y_reg[9]_0 [4]),
        .O(\x_min_work[10]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000004)) 
    \x_min_work[10]_i_8 
       (.I0(vsync_in_0),
        .I1(pixel_x0),
        .I2(\pixel_y_reg[9]_0 [2]),
        .I3(\pixel_y_reg[9]_0 [3]),
        .I4(\pixel_y_reg[9]_0 [0]),
        .I5(\pixel_y_reg[9]_0 [1]),
        .O(\x_min_work[10]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT5 #(
    .INIT(32'h00010000)) 
    \x_min_work[10]_i_9 
       (.I0(Q[9]),
        .I1(Q[8]),
        .I2(Q[7]),
        .I3(Q[10]),
        .I4(\x_min_work[10]_i_10_n_0 ),
        .O(\x_min_work[10]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'h2F02)) 
    y_max_work0_carry__0_i_1
       (.I0(\pixel_y_reg[9]_0 [8]),
        .I1(y_max_work0_carry__0[8]),
        .I2(y_max_work0_carry__0[9]),
        .I3(\pixel_y_reg[9]_0 [9]),
        .O(\pixel_y_reg[8]_0 ));
  LUT4 #(
    .INIT(16'h2F02)) 
    y_max_work0_carry_i_1
       (.I0(\pixel_y_reg[9]_0 [6]),
        .I1(y_max_work0_carry__0[6]),
        .I2(y_max_work0_carry__0[7]),
        .I3(\pixel_y_reg[9]_0 [7]),
        .O(\pixel_y_reg[6]_0 [3]));
  LUT4 #(
    .INIT(16'h2F02)) 
    y_max_work0_carry_i_2
       (.I0(\pixel_y_reg[9]_0 [4]),
        .I1(y_max_work0_carry__0[4]),
        .I2(y_max_work0_carry__0[5]),
        .I3(\pixel_y_reg[9]_0 [5]),
        .O(\pixel_y_reg[6]_0 [2]));
  LUT4 #(
    .INIT(16'h2F02)) 
    y_max_work0_carry_i_3
       (.I0(\pixel_y_reg[9]_0 [2]),
        .I1(y_max_work0_carry__0[2]),
        .I2(y_max_work0_carry__0[3]),
        .I3(\pixel_y_reg[9]_0 [3]),
        .O(\pixel_y_reg[6]_0 [1]));
  LUT4 #(
    .INIT(16'h2F02)) 
    y_max_work0_carry_i_4
       (.I0(\pixel_y_reg[9]_0 [0]),
        .I1(y_max_work0_carry__0[0]),
        .I2(y_max_work0_carry__0[1]),
        .I3(\pixel_y_reg[9]_0 [1]),
        .O(\pixel_y_reg[6]_0 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    y_min_work0_carry__0_i_2
       (.I0(\pixel_y_reg[9]_0 [9]),
        .I1(y_min_work0_carry__0[9]),
        .I2(\pixel_y_reg[9]_0 [8]),
        .I3(y_min_work0_carry__0[8]),
        .O(\pixel_y_reg[9]_1 ));
  LUT4 #(
    .INIT(16'h9009)) 
    y_min_work0_carry_i_5
       (.I0(\pixel_y_reg[9]_0 [7]),
        .I1(y_min_work0_carry__0[7]),
        .I2(\pixel_y_reg[9]_0 [6]),
        .I3(y_min_work0_carry__0[6]),
        .O(\pixel_y_reg[7]_0 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    y_min_work0_carry_i_6
       (.I0(\pixel_y_reg[9]_0 [5]),
        .I1(y_min_work0_carry__0[5]),
        .I2(\pixel_y_reg[9]_0 [4]),
        .I3(y_min_work0_carry__0[4]),
        .O(\pixel_y_reg[7]_0 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    y_min_work0_carry_i_7
       (.I0(\pixel_y_reg[9]_0 [3]),
        .I1(y_min_work0_carry__0[3]),
        .I2(\pixel_y_reg[9]_0 [2]),
        .I3(y_min_work0_carry__0[2]),
        .O(\pixel_y_reg[7]_0 [1]));
  LUT4 #(
    .INIT(16'h9009)) 
    y_min_work0_carry_i_8
       (.I0(\pixel_y_reg[9]_0 [1]),
        .I1(y_min_work0_carry__0[1]),
        .I2(\pixel_y_reg[9]_0 [0]),
        .I3(y_min_work0_carry__0[0]),
        .O(\pixel_y_reg[7]_0 [0]));
endmodule

(* ORIG_REF_NAME = "video_overlay_generator" *) 
module object_tracker_system_object_tracker_top_0_0_video_overlay_generator
   (\x_max_reg[10] ,
    \pixel_x_reg[10] ,
    \y_max_reg[9] ,
    CO,
    \pixel_y_reg[8] ,
    \x_min_reg[9] ,
    \x_max_reg[9] ,
    \y_min_reg[9] ,
    \pixel_y_reg[8]_0 ,
    \pixel_y_reg[8]_1 ,
    \pixel_x_reg[9] ,
    object_valid_reg,
    \pixel_x_reg[10]_0 ,
    object_valid_reg_0,
    top_edge1_carry__0_0,
    top_edge1_carry__0_1,
    \rgb_out[23]_INST_0_i_3 ,
    \rgb_out[23]_INST_0_i_3_0 ,
    top_edge1__6_carry__0_0,
    top_edge1__6_carry__0_1,
    \rgb_out[23]_INST_0_i_3_1 ,
    S,
    \rgb_out[23]_INST_0_i_3_2 ,
    left_edge1_carry__0_0,
    left_edge1_carry__0_1,
    \rgb_out[23]_INST_0_i_1 ,
    \rgb_out[23]_INST_0_i_1_0 ,
    left_edge1__4_carry__0_0,
    left_edge1__4_carry__0_1,
    \rgb_out[23]_INST_0_i_1_1 ,
    \rgb_out[23]_INST_0_i_1_2 ,
    \rgb_out[23]_INST_0_i_1_3 ,
    \rgb_out[23]_INST_0_i_1_4 ,
    \rgb_out[23]_INST_0_i_3_3 ,
    vertical_crosshair1_carry__0_0,
    vertical_crosshair1_carry__0_1,
    \rgb_out[23]_INST_0_i_2 ,
    \rgb_out[23]_INST_0_i_2_0 ,
    vertical_crosshair1__4_carry__0_0,
    vertical_crosshair1__4_carry__0_1,
    \rgb_out[23]_INST_0_i_2_1 ,
    \rgb_out[23]_INST_0_i_2_2 ,
    \rgb_out[23]_INST_0_i_2_3 ,
    horizontal_crosshair1_carry__0_0,
    horizontal_crosshair1_carry__0_1,
    \rgb_out[23]_INST_0_i_5 ,
    \rgb_out[23]_INST_0_i_5_0 ,
    horizontal_crosshair1__6_carry__0_0,
    horizontal_crosshair1__6_carry__0_1,
    \rgb_out[23]_INST_0_i_5_1 ,
    \rgb_out[23]_INST_0_i_5_2 ,
    \rgb_out[23]_INST_0_i_5_3 );
  output [0:0]\x_max_reg[10] ;
  output [0:0]\pixel_x_reg[10] ;
  output [0:0]\y_max_reg[9] ;
  output [0:0]CO;
  output [0:0]\pixel_y_reg[8] ;
  output [0:0]\x_min_reg[9] ;
  output [0:0]\x_max_reg[9] ;
  output [0:0]\y_min_reg[9] ;
  output [0:0]\pixel_y_reg[8]_0 ;
  output [0:0]\pixel_y_reg[8]_1 ;
  output [0:0]\pixel_x_reg[9] ;
  output [0:0]object_valid_reg;
  output [0:0]\pixel_x_reg[10]_0 ;
  output [0:0]object_valid_reg_0;
  input [3:0]top_edge1_carry__0_0;
  input [3:0]top_edge1_carry__0_1;
  input [1:0]\rgb_out[23]_INST_0_i_3 ;
  input [1:0]\rgb_out[23]_INST_0_i_3_0 ;
  input [3:0]top_edge1__6_carry__0_0;
  input [3:0]top_edge1__6_carry__0_1;
  input [1:0]\rgb_out[23]_INST_0_i_3_1 ;
  input [1:0]S;
  input [3:0]\rgb_out[23]_INST_0_i_3_2 ;
  input [3:0]left_edge1_carry__0_0;
  input [3:0]left_edge1_carry__0_1;
  input [0:0]\rgb_out[23]_INST_0_i_1 ;
  input [0:0]\rgb_out[23]_INST_0_i_1_0 ;
  input [3:0]left_edge1__4_carry__0_0;
  input [3:0]left_edge1__4_carry__0_1;
  input [0:0]\rgb_out[23]_INST_0_i_1_1 ;
  input [0:0]\rgb_out[23]_INST_0_i_1_2 ;
  input [3:0]\rgb_out[23]_INST_0_i_1_3 ;
  input [3:0]\rgb_out[23]_INST_0_i_1_4 ;
  input [3:0]\rgb_out[23]_INST_0_i_3_3 ;
  input [3:0]vertical_crosshair1_carry__0_0;
  input [3:0]vertical_crosshair1_carry__0_1;
  input [0:0]\rgb_out[23]_INST_0_i_2 ;
  input [0:0]\rgb_out[23]_INST_0_i_2_0 ;
  input [3:0]vertical_crosshair1__4_carry__0_0;
  input [3:0]vertical_crosshair1__4_carry__0_1;
  input [0:0]\rgb_out[23]_INST_0_i_2_1 ;
  input [0:0]\rgb_out[23]_INST_0_i_2_2 ;
  input [3:0]\rgb_out[23]_INST_0_i_2_3 ;
  input [3:0]horizontal_crosshair1_carry__0_0;
  input [3:0]horizontal_crosshair1_carry__0_1;
  input [1:0]\rgb_out[23]_INST_0_i_5 ;
  input [1:0]\rgb_out[23]_INST_0_i_5_0 ;
  input [3:0]horizontal_crosshair1__6_carry__0_0;
  input [3:0]horizontal_crosshair1__6_carry__0_1;
  input [1:0]\rgb_out[23]_INST_0_i_5_1 ;
  input [1:0]\rgb_out[23]_INST_0_i_5_2 ;
  input [3:0]\rgb_out[23]_INST_0_i_5_3 ;

  wire [0:0]CO;
  wire [1:0]S;
  wire bottom_edge0_carry_n_1;
  wire bottom_edge0_carry_n_2;
  wire bottom_edge0_carry_n_3;
  wire horizontal_crosshair0_carry_n_1;
  wire horizontal_crosshair0_carry_n_2;
  wire horizontal_crosshair0_carry_n_3;
  wire [3:0]horizontal_crosshair1__6_carry__0_0;
  wire [3:0]horizontal_crosshair1__6_carry__0_1;
  wire horizontal_crosshair1__6_carry__0_n_3;
  wire horizontal_crosshair1__6_carry_n_0;
  wire horizontal_crosshair1__6_carry_n_1;
  wire horizontal_crosshair1__6_carry_n_2;
  wire horizontal_crosshair1__6_carry_n_3;
  wire [3:0]horizontal_crosshair1_carry__0_0;
  wire [3:0]horizontal_crosshair1_carry__0_1;
  wire horizontal_crosshair1_carry__0_n_3;
  wire horizontal_crosshair1_carry_n_0;
  wire horizontal_crosshair1_carry_n_1;
  wire horizontal_crosshair1_carry_n_2;
  wire horizontal_crosshair1_carry_n_3;
  wire left_edge0_carry_n_1;
  wire left_edge0_carry_n_2;
  wire left_edge0_carry_n_3;
  wire [3:0]left_edge1__4_carry__0_0;
  wire [3:0]left_edge1__4_carry__0_1;
  wire left_edge1__4_carry_n_0;
  wire left_edge1__4_carry_n_1;
  wire left_edge1__4_carry_n_2;
  wire left_edge1__4_carry_n_3;
  wire [3:0]left_edge1_carry__0_0;
  wire [3:0]left_edge1_carry__0_1;
  wire left_edge1_carry_n_0;
  wire left_edge1_carry_n_1;
  wire left_edge1_carry_n_2;
  wire left_edge1_carry_n_3;
  wire [0:0]object_valid_reg;
  wire [0:0]object_valid_reg_0;
  wire [0:0]\pixel_x_reg[10] ;
  wire [0:0]\pixel_x_reg[10]_0 ;
  wire [0:0]\pixel_x_reg[9] ;
  wire [0:0]\pixel_y_reg[8] ;
  wire [0:0]\pixel_y_reg[8]_0 ;
  wire [0:0]\pixel_y_reg[8]_1 ;
  wire [0:0]\rgb_out[23]_INST_0_i_1 ;
  wire [0:0]\rgb_out[23]_INST_0_i_1_0 ;
  wire [0:0]\rgb_out[23]_INST_0_i_1_1 ;
  wire [0:0]\rgb_out[23]_INST_0_i_1_2 ;
  wire [3:0]\rgb_out[23]_INST_0_i_1_3 ;
  wire [3:0]\rgb_out[23]_INST_0_i_1_4 ;
  wire [0:0]\rgb_out[23]_INST_0_i_2 ;
  wire [0:0]\rgb_out[23]_INST_0_i_2_0 ;
  wire [0:0]\rgb_out[23]_INST_0_i_2_1 ;
  wire [0:0]\rgb_out[23]_INST_0_i_2_2 ;
  wire [3:0]\rgb_out[23]_INST_0_i_2_3 ;
  wire [1:0]\rgb_out[23]_INST_0_i_3 ;
  wire [1:0]\rgb_out[23]_INST_0_i_3_0 ;
  wire [1:0]\rgb_out[23]_INST_0_i_3_1 ;
  wire [3:0]\rgb_out[23]_INST_0_i_3_2 ;
  wire [3:0]\rgb_out[23]_INST_0_i_3_3 ;
  wire [1:0]\rgb_out[23]_INST_0_i_5 ;
  wire [1:0]\rgb_out[23]_INST_0_i_5_0 ;
  wire [1:0]\rgb_out[23]_INST_0_i_5_1 ;
  wire [1:0]\rgb_out[23]_INST_0_i_5_2 ;
  wire [3:0]\rgb_out[23]_INST_0_i_5_3 ;
  wire right_edge0_carry_n_1;
  wire right_edge0_carry_n_2;
  wire right_edge0_carry_n_3;
  wire top_edge0_carry_n_1;
  wire top_edge0_carry_n_2;
  wire top_edge0_carry_n_3;
  wire [3:0]top_edge1__6_carry__0_0;
  wire [3:0]top_edge1__6_carry__0_1;
  wire top_edge1__6_carry__0_n_3;
  wire top_edge1__6_carry_n_0;
  wire top_edge1__6_carry_n_1;
  wire top_edge1__6_carry_n_2;
  wire top_edge1__6_carry_n_3;
  wire [3:0]top_edge1_carry__0_0;
  wire [3:0]top_edge1_carry__0_1;
  wire top_edge1_carry__0_n_3;
  wire top_edge1_carry_n_0;
  wire top_edge1_carry_n_1;
  wire top_edge1_carry_n_2;
  wire top_edge1_carry_n_3;
  wire vertical_crosshair0_carry_n_1;
  wire vertical_crosshair0_carry_n_2;
  wire vertical_crosshair0_carry_n_3;
  wire [3:0]vertical_crosshair1__4_carry__0_0;
  wire [3:0]vertical_crosshair1__4_carry__0_1;
  wire vertical_crosshair1__4_carry_n_0;
  wire vertical_crosshair1__4_carry_n_1;
  wire vertical_crosshair1__4_carry_n_2;
  wire vertical_crosshair1__4_carry_n_3;
  wire [3:0]vertical_crosshair1_carry__0_0;
  wire [3:0]vertical_crosshair1_carry__0_1;
  wire vertical_crosshair1_carry_n_0;
  wire vertical_crosshair1_carry_n_1;
  wire vertical_crosshair1_carry_n_2;
  wire vertical_crosshair1_carry_n_3;
  wire [0:0]\x_max_reg[10] ;
  wire [0:0]\x_max_reg[9] ;
  wire [0:0]\x_min_reg[9] ;
  wire [0:0]\y_max_reg[9] ;
  wire [0:0]\y_min_reg[9] ;
  wire [3:0]NLW_bottom_edge0_carry_O_UNCONNECTED;
  wire [3:0]NLW_horizontal_crosshair0_carry_O_UNCONNECTED;
  wire [3:0]NLW_horizontal_crosshair1__6_carry_O_UNCONNECTED;
  wire [3:2]NLW_horizontal_crosshair1__6_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_horizontal_crosshair1__6_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_horizontal_crosshair1_carry_O_UNCONNECTED;
  wire [3:2]NLW_horizontal_crosshair1_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_horizontal_crosshair1_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_left_edge0_carry_O_UNCONNECTED;
  wire [3:0]NLW_left_edge1__4_carry_O_UNCONNECTED;
  wire [3:1]NLW_left_edge1__4_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_left_edge1__4_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_left_edge1_carry_O_UNCONNECTED;
  wire [3:1]NLW_left_edge1_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_left_edge1_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_right_edge0_carry_O_UNCONNECTED;
  wire [3:0]NLW_top_edge0_carry_O_UNCONNECTED;
  wire [3:0]NLW_top_edge1__6_carry_O_UNCONNECTED;
  wire [3:2]NLW_top_edge1__6_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_top_edge1__6_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_top_edge1_carry_O_UNCONNECTED;
  wire [3:2]NLW_top_edge1_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_top_edge1_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_vertical_crosshair0_carry_O_UNCONNECTED;
  wire [3:0]NLW_vertical_crosshair1__4_carry_O_UNCONNECTED;
  wire [3:1]NLW_vertical_crosshair1__4_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_vertical_crosshair1__4_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_vertical_crosshair1_carry_O_UNCONNECTED;
  wire [3:1]NLW_vertical_crosshair1_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_vertical_crosshair1_carry__0_O_UNCONNECTED;

  CARRY4 bottom_edge0_carry
       (.CI(1'b0),
        .CO({\y_max_reg[9] ,bottom_edge0_carry_n_1,bottom_edge0_carry_n_2,bottom_edge0_carry_n_3}),
        .CYINIT(1'b1),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_bottom_edge0_carry_O_UNCONNECTED[3:0]),
        .S(\rgb_out[23]_INST_0_i_3_2 ));
  CARRY4 horizontal_crosshair0_carry
       (.CI(1'b0),
        .CO({object_valid_reg_0,horizontal_crosshair0_carry_n_1,horizontal_crosshair0_carry_n_2,horizontal_crosshair0_carry_n_3}),
        .CYINIT(1'b1),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_horizontal_crosshair0_carry_O_UNCONNECTED[3:0]),
        .S(\rgb_out[23]_INST_0_i_5_3 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 horizontal_crosshair1__6_carry
       (.CI(1'b0),
        .CO({horizontal_crosshair1__6_carry_n_0,horizontal_crosshair1__6_carry_n_1,horizontal_crosshair1__6_carry_n_2,horizontal_crosshair1__6_carry_n_3}),
        .CYINIT(1'b1),
        .DI(horizontal_crosshair1__6_carry__0_0),
        .O(NLW_horizontal_crosshair1__6_carry_O_UNCONNECTED[3:0]),
        .S(horizontal_crosshair1__6_carry__0_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 horizontal_crosshair1__6_carry__0
       (.CI(horizontal_crosshair1__6_carry_n_0),
        .CO({NLW_horizontal_crosshair1__6_carry__0_CO_UNCONNECTED[3:2],\pixel_x_reg[10]_0 ,horizontal_crosshair1__6_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\rgb_out[23]_INST_0_i_5_1 }),
        .O(NLW_horizontal_crosshair1__6_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,\rgb_out[23]_INST_0_i_5_2 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 horizontal_crosshair1_carry
       (.CI(1'b0),
        .CO({horizontal_crosshair1_carry_n_0,horizontal_crosshair1_carry_n_1,horizontal_crosshair1_carry_n_2,horizontal_crosshair1_carry_n_3}),
        .CYINIT(1'b1),
        .DI(horizontal_crosshair1_carry__0_0),
        .O(NLW_horizontal_crosshair1_carry_O_UNCONNECTED[3:0]),
        .S(horizontal_crosshair1_carry__0_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 horizontal_crosshair1_carry__0
       (.CI(horizontal_crosshair1_carry_n_0),
        .CO({NLW_horizontal_crosshair1_carry__0_CO_UNCONNECTED[3:2],object_valid_reg,horizontal_crosshair1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\rgb_out[23]_INST_0_i_5 }),
        .O(NLW_horizontal_crosshair1_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,\rgb_out[23]_INST_0_i_5_0 }));
  CARRY4 left_edge0_carry
       (.CI(1'b0),
        .CO({\x_min_reg[9] ,left_edge0_carry_n_1,left_edge0_carry_n_2,left_edge0_carry_n_3}),
        .CYINIT(1'b1),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_left_edge0_carry_O_UNCONNECTED[3:0]),
        .S(\rgb_out[23]_INST_0_i_1_3 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 left_edge1__4_carry
       (.CI(1'b0),
        .CO({left_edge1__4_carry_n_0,left_edge1__4_carry_n_1,left_edge1__4_carry_n_2,left_edge1__4_carry_n_3}),
        .CYINIT(1'b1),
        .DI(left_edge1__4_carry__0_0),
        .O(NLW_left_edge1__4_carry_O_UNCONNECTED[3:0]),
        .S(left_edge1__4_carry__0_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 left_edge1__4_carry__0
       (.CI(left_edge1__4_carry_n_0),
        .CO({NLW_left_edge1__4_carry__0_CO_UNCONNECTED[3:1],\pixel_y_reg[8] }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\rgb_out[23]_INST_0_i_1_1 }),
        .O(NLW_left_edge1__4_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,\rgb_out[23]_INST_0_i_1_2 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 left_edge1_carry
       (.CI(1'b0),
        .CO({left_edge1_carry_n_0,left_edge1_carry_n_1,left_edge1_carry_n_2,left_edge1_carry_n_3}),
        .CYINIT(1'b1),
        .DI(left_edge1_carry__0_0),
        .O(NLW_left_edge1_carry_O_UNCONNECTED[3:0]),
        .S(left_edge1_carry__0_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 left_edge1_carry__0
       (.CI(left_edge1_carry_n_0),
        .CO({NLW_left_edge1_carry__0_CO_UNCONNECTED[3:1],CO}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\rgb_out[23]_INST_0_i_1 }),
        .O(NLW_left_edge1_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,\rgb_out[23]_INST_0_i_1_0 }));
  CARRY4 right_edge0_carry
       (.CI(1'b0),
        .CO({\x_max_reg[9] ,right_edge0_carry_n_1,right_edge0_carry_n_2,right_edge0_carry_n_3}),
        .CYINIT(1'b1),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_right_edge0_carry_O_UNCONNECTED[3:0]),
        .S(\rgb_out[23]_INST_0_i_1_4 ));
  CARRY4 top_edge0_carry
       (.CI(1'b0),
        .CO({\y_min_reg[9] ,top_edge0_carry_n_1,top_edge0_carry_n_2,top_edge0_carry_n_3}),
        .CYINIT(1'b1),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_top_edge0_carry_O_UNCONNECTED[3:0]),
        .S(\rgb_out[23]_INST_0_i_3_3 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 top_edge1__6_carry
       (.CI(1'b0),
        .CO({top_edge1__6_carry_n_0,top_edge1__6_carry_n_1,top_edge1__6_carry_n_2,top_edge1__6_carry_n_3}),
        .CYINIT(1'b1),
        .DI(top_edge1__6_carry__0_0),
        .O(NLW_top_edge1__6_carry_O_UNCONNECTED[3:0]),
        .S(top_edge1__6_carry__0_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 top_edge1__6_carry__0
       (.CI(top_edge1__6_carry_n_0),
        .CO({NLW_top_edge1__6_carry__0_CO_UNCONNECTED[3:2],\pixel_x_reg[10] ,top_edge1__6_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\rgb_out[23]_INST_0_i_3_1 }),
        .O(NLW_top_edge1__6_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,S}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 top_edge1_carry
       (.CI(1'b0),
        .CO({top_edge1_carry_n_0,top_edge1_carry_n_1,top_edge1_carry_n_2,top_edge1_carry_n_3}),
        .CYINIT(1'b1),
        .DI(top_edge1_carry__0_0),
        .O(NLW_top_edge1_carry_O_UNCONNECTED[3:0]),
        .S(top_edge1_carry__0_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 top_edge1_carry__0
       (.CI(top_edge1_carry_n_0),
        .CO({NLW_top_edge1_carry__0_CO_UNCONNECTED[3:2],\x_max_reg[10] ,top_edge1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\rgb_out[23]_INST_0_i_3 }),
        .O(NLW_top_edge1_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,\rgb_out[23]_INST_0_i_3_0 }));
  CARRY4 vertical_crosshair0_carry
       (.CI(1'b0),
        .CO({\pixel_x_reg[9] ,vertical_crosshair0_carry_n_1,vertical_crosshair0_carry_n_2,vertical_crosshair0_carry_n_3}),
        .CYINIT(1'b1),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_vertical_crosshair0_carry_O_UNCONNECTED[3:0]),
        .S(\rgb_out[23]_INST_0_i_2_3 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 vertical_crosshair1__4_carry
       (.CI(1'b0),
        .CO({vertical_crosshair1__4_carry_n_0,vertical_crosshair1__4_carry_n_1,vertical_crosshair1__4_carry_n_2,vertical_crosshair1__4_carry_n_3}),
        .CYINIT(1'b1),
        .DI(vertical_crosshair1__4_carry__0_0),
        .O(NLW_vertical_crosshair1__4_carry_O_UNCONNECTED[3:0]),
        .S(vertical_crosshair1__4_carry__0_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 vertical_crosshair1__4_carry__0
       (.CI(vertical_crosshair1__4_carry_n_0),
        .CO({NLW_vertical_crosshair1__4_carry__0_CO_UNCONNECTED[3:1],\pixel_y_reg[8]_1 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\rgb_out[23]_INST_0_i_2_1 }),
        .O(NLW_vertical_crosshair1__4_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,\rgb_out[23]_INST_0_i_2_2 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 vertical_crosshair1_carry
       (.CI(1'b0),
        .CO({vertical_crosshair1_carry_n_0,vertical_crosshair1_carry_n_1,vertical_crosshair1_carry_n_2,vertical_crosshair1_carry_n_3}),
        .CYINIT(1'b1),
        .DI(vertical_crosshair1_carry__0_0),
        .O(NLW_vertical_crosshair1_carry_O_UNCONNECTED[3:0]),
        .S(vertical_crosshair1_carry__0_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 vertical_crosshair1_carry__0
       (.CI(vertical_crosshair1_carry_n_0),
        .CO({NLW_vertical_crosshair1_carry__0_CO_UNCONNECTED[3:1],\pixel_y_reg[8]_0 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\rgb_out[23]_INST_0_i_2 }),
        .O(NLW_vertical_crosshair1_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,\rgb_out[23]_INST_0_i_2_0 }));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
