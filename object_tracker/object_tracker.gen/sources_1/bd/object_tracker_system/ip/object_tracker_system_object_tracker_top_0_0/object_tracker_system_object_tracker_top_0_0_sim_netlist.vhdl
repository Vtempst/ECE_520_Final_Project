-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Mon Dec  7 03:10:13 2026
-- Host        : GilsLaptop running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/gilst/Documents/FPGAProject/object_tracker/object_tracker.gen/sources_1/bd/object_tracker_system/ip/object_tracker_system_object_tracker_top_0_0/object_tracker_system_object_tracker_top_0_0_sim_netlist.vhdl
-- Design      : object_tracker_system_object_tracker_top_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity object_tracker_system_object_tracker_top_0_0_bounding_box_tracker is
  port (
    object_found_reg_0 : out STD_LOGIC;
    object_valid_reg_0 : out STD_LOGIC;
    object_valid_reg_1 : out STD_LOGIC_VECTOR ( 0 to 0 );
    \y_max_reg[9]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \y_max_reg[9]_1\ : out STD_LOGIC_VECTOR ( 9 downto 0 );
    \y_min_reg[9]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \y_min_reg[9]_1\ : out STD_LOGIC_VECTOR ( 9 downto 0 );
    rgb_out : out STD_LOGIC_VECTOR ( 23 downto 0 );
    \b_max[6]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \rgb_in[7]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \g_max[6]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \rgb_in[15]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \r_max[6]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \rgb_in[23]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \rgb_in[14]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \g_min[7]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \rgb_in[6]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \b_min[7]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \rgb_in[22]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \r_min[7]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_min_work_reg[10]_0\ : out STD_LOGIC_VECTOR ( 10 downto 0 );
    \x_max_work_reg[10]_0\ : out STD_LOGIC_VECTOR ( 10 downto 0 );
    \y_min_work_reg[9]_0\ : out STD_LOGIC_VECTOR ( 9 downto 0 );
    \y_max_work_reg[9]_0\ : out STD_LOGIC_VECTOR ( 9 downto 0 );
    \x_max_reg[6]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_max_reg[10]_0\ : out STD_LOGIC_VECTOR ( 10 downto 0 );
    \x_max_reg[9]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_max_reg[10]_1\ : out STD_LOGIC_VECTOR ( 1 downto 0 );
    \x_min_reg[9]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_min_reg[10]_0\ : out STD_LOGIC_VECTOR ( 10 downto 0 );
    \y_max_reg[6]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \y_max_reg[8]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \pixel_y_reg[9]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    object_valid_reg_2 : out STD_LOGIC;
    object_valid_reg_3 : out STD_LOGIC;
    \pixel_y_reg[8]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \pixel_y_reg[7]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    object_valid_reg_4 : out STD_LOGIC;
    object_valid_reg_5 : out STD_LOGIC;
    \pixel_y_reg[6]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    object_valid_reg_6 : out STD_LOGIC;
    object_valid_reg_7 : out STD_LOGIC;
    object_valid_reg_8 : out STD_LOGIC;
    object_valid_reg_9 : out STD_LOGIC;
    \pixel_y_reg[6]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \pixel_y_reg[7]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \pixel_y_reg[9]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \pixel_y_reg[8]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    y_center : out STD_LOGIC_VECTOR ( 1 downto 0 );
    \pixel_x_reg[7]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    object_valid_reg_10 : out STD_LOGIC;
    object_valid_reg_11 : out STD_LOGIC;
    \pixel_x_reg[6]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    object_valid_reg_12 : out STD_LOGIC_VECTOR ( 1 downto 0 );
    \pixel_x_reg[10]\ : out STD_LOGIC_VECTOR ( 1 downto 0 );
    object_valid_reg_13 : out STD_LOGIC;
    object_valid_reg_14 : out STD_LOGIC;
    object_valid_reg_15 : out STD_LOGIC;
    object_valid_reg_16 : out STD_LOGIC;
    object_valid_reg_17 : out STD_LOGIC;
    object_valid_reg_18 : out STD_LOGIC;
    \pixel_x_reg[7]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \pixel_x_reg[6]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \pixel_x_reg[10]_0\ : out STD_LOGIC_VECTOR ( 1 downto 0 );
    object_valid_reg_19 : out STD_LOGIC_VECTOR ( 1 downto 0 );
    x_center : out STD_LOGIC_VECTOR ( 2 downto 0 );
    \pixel_x_reg[9]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \x_min_reg[10]_1\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    S : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_min_work_reg[0]_0\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    DI : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_max_work_reg[0]_0\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \y_min_work0_carry__0_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \y_min_work_reg[0]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \y_max_work0_carry__0_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \y_max_work_reg[0]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    object_found_reg_1 : in STD_LOGIC;
    pixel_clk : in STD_LOGIC;
    frame_end_d_reg_0 : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 9 downto 0 );
    rgb_in : in STD_LOGIC_VECTOR ( 23 downto 0 );
    color_detected : in STD_LOGIC;
    frame_start : in STD_LOGIC;
    CO : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rgb_out[8]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rgb_out[8]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rgb_out[8]_1\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rgb_out[8]_2\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rgb_out[8]_3\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rgb_out[8]_4\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    overlay_en : in STD_LOGIC;
    tracker_en : in STD_LOGIC;
    vsync_in : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    pixel_x0 : in STD_LOGIC;
    b_max : in STD_LOGIC_VECTOR ( 7 downto 0 );
    g_max : in STD_LOGIC_VECTOR ( 7 downto 0 );
    r_max : in STD_LOGIC_VECTOR ( 7 downto 0 );
    g_min : in STD_LOGIC_VECTOR ( 7 downto 0 );
    b_min : in STD_LOGIC_VECTOR ( 7 downto 0 );
    r_min : in STD_LOGIC_VECTOR ( 7 downto 0 );
    vertical_crosshair0_carry : in STD_LOGIC_VECTOR ( 10 downto 0 );
    \rgb_out[23]_INST_0_i_2_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rgb_out[23]_INST_0_i_2_1\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rgb_out[23]_INST_0_i_2_2\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rgb_out[23]_INST_0_i_1_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rgb_out[23]_INST_0_i_1_1\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rgb_out[23]_INST_0_i_1_2\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rgb_out[23]_INST_0_i_1_3\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \y_center[2]\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \y_center[6]\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \y_center[9]\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \x_center[2]\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_center[6]\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_center[10]\ : in STD_LOGIC_VECTOR ( 2 downto 0 );
    D : in STD_LOGIC_VECTOR ( 10 downto 0 );
    \y_min_work_reg[9]_1\ : in STD_LOGIC_VECTOR ( 9 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of object_tracker_system_object_tracker_top_0_0_bounding_box_tracker : entity is "bounding_box_tracker";
end object_tracker_system_object_tracker_top_0_0_bounding_box_tracker;

architecture STRUCTURE of object_tracker_system_object_tracker_top_0_0_bounding_box_tracker is
  signal crosshair_x_max1 : STD_LOGIC;
  signal crosshair_x_min1 : STD_LOGIC;
  signal crosshair_y_max1 : STD_LOGIC;
  signal crosshair_y_min1 : STD_LOGIC;
  signal frame_end_d : STD_LOGIC;
  signal \horizontal_crosshair1__6_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \horizontal_crosshair1__6_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \horizontal_crosshair1__6_carry_i_11_n_0\ : STD_LOGIC;
  signal \horizontal_crosshair1__6_carry_i_12_n_0\ : STD_LOGIC;
  signal \horizontal_crosshair1__6_carry_i_13_n_0\ : STD_LOGIC;
  signal \horizontal_crosshair1__6_carry_i_14_n_0\ : STD_LOGIC;
  signal \horizontal_crosshair1__6_carry_i_15_n_0\ : STD_LOGIC;
  signal \horizontal_crosshair1__6_carry_i_9_n_0\ : STD_LOGIC;
  signal \horizontal_crosshair1_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \horizontal_crosshair1_carry__0_i_6_n_0\ : STD_LOGIC;
  signal horizontal_crosshair1_carry_i_11_n_0 : STD_LOGIC;
  signal horizontal_crosshair1_carry_i_12_n_0 : STD_LOGIC;
  signal horizontal_crosshair1_carry_i_13_n_0 : STD_LOGIC;
  signal horizontal_crosshair1_carry_i_14_n_0 : STD_LOGIC;
  signal horizontal_crosshair1_carry_i_15_n_0 : STD_LOGIC;
  signal horizontal_crosshair1_carry_i_9_n_0 : STD_LOGIC;
  signal \^object_found_reg_0\ : STD_LOGIC;
  signal object_valid_i_1_n_0 : STD_LOGIC;
  signal \^object_valid_reg_0\ : STD_LOGIC;
  signal \^object_valid_reg_10\ : STD_LOGIC;
  signal \^object_valid_reg_11\ : STD_LOGIC;
  signal \^object_valid_reg_13\ : STD_LOGIC;
  signal \^object_valid_reg_14\ : STD_LOGIC;
  signal \^object_valid_reg_15\ : STD_LOGIC;
  signal \^object_valid_reg_16\ : STD_LOGIC;
  signal \^object_valid_reg_17\ : STD_LOGIC;
  signal \^object_valid_reg_18\ : STD_LOGIC;
  signal \^object_valid_reg_2\ : STD_LOGIC;
  signal \^object_valid_reg_3\ : STD_LOGIC;
  signal \^object_valid_reg_4\ : STD_LOGIC;
  signal \^object_valid_reg_5\ : STD_LOGIC;
  signal \^object_valid_reg_6\ : STD_LOGIC;
  signal \^object_valid_reg_7\ : STD_LOGIC;
  signal \^object_valid_reg_8\ : STD_LOGIC;
  signal \^object_valid_reg_9\ : STD_LOGIC;
  signal \rgb_out[23]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \rgb_out[23]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \rgb_out[23]_INST_0_i_5_n_0\ : STD_LOGIC;
  signal \vertical_crosshair1__4_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \vertical_crosshair1__4_carry_i_11_n_0\ : STD_LOGIC;
  signal \vertical_crosshair1__4_carry_i_12_n_0\ : STD_LOGIC;
  signal \vertical_crosshair1__4_carry_i_13_n_0\ : STD_LOGIC;
  signal \vertical_crosshair1__4_carry_i_14_n_0\ : STD_LOGIC;
  signal \vertical_crosshair1__4_carry_i_15_n_0\ : STD_LOGIC;
  signal \vertical_crosshair1__4_carry_i_9_n_0\ : STD_LOGIC;
  signal \vertical_crosshair1_carry__0_i_3_n_0\ : STD_LOGIC;
  signal vertical_crosshair1_carry_i_11_n_0 : STD_LOGIC;
  signal vertical_crosshair1_carry_i_12_n_0 : STD_LOGIC;
  signal vertical_crosshair1_carry_i_13_n_0 : STD_LOGIC;
  signal vertical_crosshair1_carry_i_14_n_0 : STD_LOGIC;
  signal vertical_crosshair1_carry_i_9_n_0 : STD_LOGIC;
  signal \video_overlay_generator_insta/box_detected__7\ : STD_LOGIC;
  signal \video_overlay_generator_insta/crosshair_detected__5\ : STD_LOGIC;
  signal \x_center[10]_INST_0_i_1_n_2\ : STD_LOGIC;
  signal \x_center[10]_INST_0_i_1_n_3\ : STD_LOGIC;
  signal \x_center[2]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \x_center[2]_INST_0_i_1_n_1\ : STD_LOGIC;
  signal \x_center[2]_INST_0_i_1_n_2\ : STD_LOGIC;
  signal \x_center[2]_INST_0_i_1_n_3\ : STD_LOGIC;
  signal \x_center[6]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \x_center[6]_INST_0_i_1_n_1\ : STD_LOGIC;
  signal \x_center[6]_INST_0_i_1_n_2\ : STD_LOGIC;
  signal \x_center[6]_INST_0_i_1_n_3\ : STD_LOGIC;
  signal \^x_max_reg[10]_0\ : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal \x_max_work0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \x_max_work0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \x_max_work0_carry__0_n_2\ : STD_LOGIC;
  signal \x_max_work0_carry__0_n_3\ : STD_LOGIC;
  signal x_max_work0_carry_i_5_n_0 : STD_LOGIC;
  signal x_max_work0_carry_i_6_n_0 : STD_LOGIC;
  signal x_max_work0_carry_i_7_n_0 : STD_LOGIC;
  signal x_max_work0_carry_i_8_n_0 : STD_LOGIC;
  signal x_max_work0_carry_n_0 : STD_LOGIC;
  signal x_max_work0_carry_n_1 : STD_LOGIC;
  signal x_max_work0_carry_n_2 : STD_LOGIC;
  signal x_max_work0_carry_n_3 : STD_LOGIC;
  signal \x_max_work[10]_i_1_n_0\ : STD_LOGIC;
  signal \^x_max_work_reg[10]_0\ : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal \x_min[10]_i_1_n_0\ : STD_LOGIC;
  signal \^x_min_reg[10]_0\ : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal x_min_work0 : STD_LOGIC;
  signal \x_min_work0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \x_min_work0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \x_min_work0_carry__0_n_2\ : STD_LOGIC;
  signal \x_min_work0_carry__0_n_3\ : STD_LOGIC;
  signal x_min_work0_carry_i_1_n_0 : STD_LOGIC;
  signal x_min_work0_carry_i_2_n_0 : STD_LOGIC;
  signal x_min_work0_carry_i_3_n_0 : STD_LOGIC;
  signal x_min_work0_carry_i_4_n_0 : STD_LOGIC;
  signal x_min_work0_carry_n_0 : STD_LOGIC;
  signal x_min_work0_carry_n_1 : STD_LOGIC;
  signal x_min_work0_carry_n_2 : STD_LOGIC;
  signal x_min_work0_carry_n_3 : STD_LOGIC;
  signal \x_min_work[10]_i_2_n_0\ : STD_LOGIC;
  signal \^x_min_work_reg[10]_0\ : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal x_sum : STD_LOGIC_VECTOR ( 11 downto 1 );
  signal \^y_center\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \y_center[2]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \y_center[2]_INST_0_i_1_n_1\ : STD_LOGIC;
  signal \y_center[2]_INST_0_i_1_n_2\ : STD_LOGIC;
  signal \y_center[2]_INST_0_i_1_n_3\ : STD_LOGIC;
  signal \y_center[6]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \y_center[6]_INST_0_i_1_n_1\ : STD_LOGIC;
  signal \y_center[6]_INST_0_i_1_n_2\ : STD_LOGIC;
  signal \y_center[6]_INST_0_i_1_n_3\ : STD_LOGIC;
  signal \y_center[9]_INST_0_i_1_n_3\ : STD_LOGIC;
  signal \^y_max_reg[9]_1\ : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \y_max_work0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \y_max_work0_carry__0_n_3\ : STD_LOGIC;
  signal y_max_work0_carry_i_5_n_0 : STD_LOGIC;
  signal y_max_work0_carry_i_6_n_0 : STD_LOGIC;
  signal y_max_work0_carry_i_7_n_0 : STD_LOGIC;
  signal y_max_work0_carry_i_8_n_0 : STD_LOGIC;
  signal y_max_work0_carry_n_0 : STD_LOGIC;
  signal y_max_work0_carry_n_1 : STD_LOGIC;
  signal y_max_work0_carry_n_2 : STD_LOGIC;
  signal y_max_work0_carry_n_3 : STD_LOGIC;
  signal \y_max_work[9]_i_1_n_0\ : STD_LOGIC;
  signal \^y_max_work_reg[9]_0\ : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \^y_min_reg[9]_1\ : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \y_min_work0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \y_min_work0_carry__0_n_3\ : STD_LOGIC;
  signal y_min_work0_carry_i_1_n_0 : STD_LOGIC;
  signal y_min_work0_carry_i_2_n_0 : STD_LOGIC;
  signal y_min_work0_carry_i_3_n_0 : STD_LOGIC;
  signal y_min_work0_carry_i_4_n_0 : STD_LOGIC;
  signal y_min_work0_carry_n_0 : STD_LOGIC;
  signal y_min_work0_carry_n_1 : STD_LOGIC;
  signal y_min_work0_carry_n_2 : STD_LOGIC;
  signal y_min_work0_carry_n_3 : STD_LOGIC;
  signal \y_min_work[9]_i_1_n_0\ : STD_LOGIC;
  signal \^y_min_work_reg[9]_0\ : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal y_sum : STD_LOGIC_VECTOR ( 10 downto 1 );
  signal \NLW_x_center[10]_INST_0_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 2 to 2 );
  signal \NLW_x_center[10]_INST_0_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_x_center[2]_INST_0_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_x_max_work0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_x_max_work0_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_x_max_work0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_x_min_work0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_x_min_work0_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_x_min_work0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_y_center[2]_INST_0_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_y_center[9]_INST_0_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_y_center[9]_INST_0_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal NLW_y_max_work0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_y_max_work0_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_y_max_work0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_y_min_work0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_y_min_work0_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_y_min_work0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \horizontal_crosshair1__6_carry__0_i_6\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \horizontal_crosshair1__6_carry_i_10\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \horizontal_crosshair1__6_carry_i_11\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \horizontal_crosshair1__6_carry_i_12\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \horizontal_crosshair1__6_carry_i_15\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \horizontal_crosshair1__6_carry_i_9\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \horizontal_crosshair1_carry__0_i_6\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of horizontal_crosshair1_carry_i_11 : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of horizontal_crosshair1_carry_i_12 : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of horizontal_crosshair1_carry_i_9 : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \rgb_out[0]_INST_0\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \rgb_out[10]_INST_0\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \rgb_out[11]_INST_0\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \rgb_out[12]_INST_0\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \rgb_out[13]_INST_0\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \rgb_out[14]_INST_0\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \rgb_out[15]_INST_0\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \rgb_out[16]_INST_0\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \rgb_out[17]_INST_0\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \rgb_out[18]_INST_0\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \rgb_out[19]_INST_0\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \rgb_out[1]_INST_0\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \rgb_out[20]_INST_0\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \rgb_out[21]_INST_0\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \rgb_out[22]_INST_0\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \rgb_out[23]_INST_0\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \rgb_out[2]_INST_0\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \rgb_out[3]_INST_0\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \rgb_out[4]_INST_0\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \rgb_out[5]_INST_0\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \rgb_out[6]_INST_0\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \rgb_out[7]_INST_0\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \rgb_out[8]_INST_0\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \rgb_out[9]_INST_0\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \vertical_crosshair1__4_carry__0_i_3\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \vertical_crosshair1__4_carry_i_10\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \vertical_crosshair1__4_carry_i_11\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \vertical_crosshair1__4_carry_i_12\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \vertical_crosshair1__4_carry_i_14\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \vertical_crosshair1__4_carry_i_15\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \vertical_crosshair1__4_carry_i_9\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \vertical_crosshair1_carry__0_i_3\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of vertical_crosshair1_carry_i_11 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of vertical_crosshair1_carry_i_12 : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of vertical_crosshair1_carry_i_9 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \x_center[0]_INST_0\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \x_center[10]_INST_0\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \x_center[1]_INST_0\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \x_center[2]_INST_0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \x_center[3]_INST_0\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \x_center[4]_INST_0\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \x_center[5]_INST_0\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \x_center[6]_INST_0\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \x_center[7]_INST_0\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \x_center[8]_INST_0\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \x_center[9]_INST_0\ : label is "soft_lutpair32";
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of x_max_work0_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \x_max_work0_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of x_min_work0_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \x_min_work0_carry__0\ : label is 11;
  attribute SOFT_HLUTNM of \y_center[0]_INST_0\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \y_center[1]_INST_0\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \y_center[2]_INST_0\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \y_center[3]_INST_0\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \y_center[4]_INST_0\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \y_center[5]_INST_0\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \y_center[6]_INST_0\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \y_center[7]_INST_0\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \y_center[8]_INST_0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \y_center[9]_INST_0\ : label is "soft_lutpair1";
  attribute COMPARATOR_THRESHOLD of y_max_work0_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \y_max_work0_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of y_min_work0_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \y_min_work0_carry__0\ : label is 11;
begin
  object_found_reg_0 <= \^object_found_reg_0\;
  object_valid_reg_0 <= \^object_valid_reg_0\;
  object_valid_reg_10 <= \^object_valid_reg_10\;
  object_valid_reg_11 <= \^object_valid_reg_11\;
  object_valid_reg_13 <= \^object_valid_reg_13\;
  object_valid_reg_14 <= \^object_valid_reg_14\;
  object_valid_reg_15 <= \^object_valid_reg_15\;
  object_valid_reg_16 <= \^object_valid_reg_16\;
  object_valid_reg_17 <= \^object_valid_reg_17\;
  object_valid_reg_18 <= \^object_valid_reg_18\;
  object_valid_reg_2 <= \^object_valid_reg_2\;
  object_valid_reg_3 <= \^object_valid_reg_3\;
  object_valid_reg_4 <= \^object_valid_reg_4\;
  object_valid_reg_5 <= \^object_valid_reg_5\;
  object_valid_reg_6 <= \^object_valid_reg_6\;
  object_valid_reg_7 <= \^object_valid_reg_7\;
  object_valid_reg_8 <= \^object_valid_reg_8\;
  object_valid_reg_9 <= \^object_valid_reg_9\;
  \x_max_reg[10]_0\(10 downto 0) <= \^x_max_reg[10]_0\(10 downto 0);
  \x_max_work_reg[10]_0\(10 downto 0) <= \^x_max_work_reg[10]_0\(10 downto 0);
  \x_min_reg[10]_0\(10 downto 0) <= \^x_min_reg[10]_0\(10 downto 0);
  \x_min_work_reg[10]_0\(10 downto 0) <= \^x_min_work_reg[10]_0\(10 downto 0);
  y_center(1 downto 0) <= \^y_center\(1 downto 0);
  \y_max_reg[9]_1\(9 downto 0) <= \^y_max_reg[9]_1\(9 downto 0);
  \y_max_work_reg[9]_0\(9 downto 0) <= \^y_max_work_reg[9]_0\(9 downto 0);
  \y_min_reg[9]_1\(9 downto 0) <= \^y_min_reg[9]_1\(9 downto 0);
  \y_min_work_reg[9]_0\(9 downto 0) <= \^y_min_work_reg[9]_0\(9 downto 0);
\blue_match0__3_carry_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => rgb_in(6),
      I1 => b_min(6),
      I2 => b_min(7),
      I3 => rgb_in(7),
      O => \rgb_in[6]\(3)
    );
\blue_match0__3_carry_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => rgb_in(4),
      I1 => b_min(4),
      I2 => b_min(5),
      I3 => rgb_in(5),
      O => \rgb_in[6]\(2)
    );
\blue_match0__3_carry_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => rgb_in(2),
      I1 => b_min(2),
      I2 => b_min(3),
      I3 => rgb_in(3),
      O => \rgb_in[6]\(1)
    );
\blue_match0__3_carry_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => rgb_in(0),
      I1 => b_min(0),
      I2 => b_min(1),
      I3 => rgb_in(1),
      O => \rgb_in[6]\(0)
    );
\blue_match0__3_carry_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => b_min(7),
      I1 => rgb_in(7),
      I2 => b_min(6),
      I3 => rgb_in(6),
      O => \b_min[7]\(3)
    );
\blue_match0__3_carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => b_min(5),
      I1 => rgb_in(5),
      I2 => b_min(4),
      I3 => rgb_in(4),
      O => \b_min[7]\(2)
    );
\blue_match0__3_carry_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => b_min(3),
      I1 => rgb_in(3),
      I2 => b_min(2),
      I3 => rgb_in(2),
      O => \b_min[7]\(1)
    );
\blue_match0__3_carry_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => b_min(1),
      I1 => rgb_in(1),
      I2 => b_min(0),
      I3 => rgb_in(0),
      O => \b_min[7]\(0)
    );
blue_match0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => b_max(6),
      I1 => rgb_in(6),
      I2 => rgb_in(7),
      I3 => b_max(7),
      O => \b_max[6]\(3)
    );
blue_match0_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => b_max(4),
      I1 => rgb_in(4),
      I2 => rgb_in(5),
      I3 => b_max(5),
      O => \b_max[6]\(2)
    );
blue_match0_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => b_max(2),
      I1 => rgb_in(2),
      I2 => rgb_in(3),
      I3 => b_max(3),
      O => \b_max[6]\(1)
    );
blue_match0_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => b_max(0),
      I1 => rgb_in(0),
      I2 => rgb_in(1),
      I3 => b_max(1),
      O => \b_max[6]\(0)
    );
blue_match0_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => rgb_in(7),
      I1 => b_max(7),
      I2 => rgb_in(6),
      I3 => b_max(6),
      O => \rgb_in[7]\(3)
    );
blue_match0_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => rgb_in(5),
      I1 => b_max(5),
      I2 => rgb_in(4),
      I3 => b_max(4),
      O => \rgb_in[7]\(2)
    );
blue_match0_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => rgb_in(3),
      I1 => b_max(3),
      I2 => rgb_in(2),
      I3 => b_max(2),
      O => \rgb_in[7]\(1)
    );
blue_match0_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => rgb_in(1),
      I1 => b_max(1),
      I2 => rgb_in(0),
      I3 => b_max(0),
      O => \rgb_in[7]\(0)
    );
bottom_edge0_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^y_max_reg[9]_1\(9),
      I1 => Q(9),
      O => \y_max_reg[9]_0\(3)
    );
bottom_edge0_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^y_max_reg[9]_1\(8),
      I1 => Q(8),
      I2 => \^y_max_reg[9]_1\(7),
      I3 => Q(7),
      I4 => Q(6),
      I5 => \^y_max_reg[9]_1\(6),
      O => \y_max_reg[9]_0\(2)
    );
bottom_edge0_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^y_max_reg[9]_1\(5),
      I1 => Q(5),
      I2 => \^y_max_reg[9]_1\(4),
      I3 => Q(4),
      I4 => Q(3),
      I5 => \^y_max_reg[9]_1\(3),
      O => \y_max_reg[9]_0\(1)
    );
bottom_edge0_carry_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^y_max_reg[9]_1\(2),
      I1 => Q(2),
      I2 => \^y_max_reg[9]_1\(1),
      I3 => Q(1),
      I4 => Q(0),
      I5 => \^y_max_reg[9]_1\(0),
      O => \y_max_reg[9]_0\(0)
    );
frame_end_d_reg: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => '1',
      D => frame_end_d_reg_0,
      Q => frame_end_d,
      R => '0'
    );
\green_match0__3_carry_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => rgb_in(14),
      I1 => g_min(6),
      I2 => g_min(7),
      I3 => rgb_in(15),
      O => \rgb_in[14]\(3)
    );
\green_match0__3_carry_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => rgb_in(12),
      I1 => g_min(4),
      I2 => g_min(5),
      I3 => rgb_in(13),
      O => \rgb_in[14]\(2)
    );
\green_match0__3_carry_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => rgb_in(10),
      I1 => g_min(2),
      I2 => g_min(3),
      I3 => rgb_in(11),
      O => \rgb_in[14]\(1)
    );
\green_match0__3_carry_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => rgb_in(8),
      I1 => g_min(0),
      I2 => g_min(1),
      I3 => rgb_in(9),
      O => \rgb_in[14]\(0)
    );
\green_match0__3_carry_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => g_min(7),
      I1 => rgb_in(15),
      I2 => g_min(6),
      I3 => rgb_in(14),
      O => \g_min[7]\(3)
    );
\green_match0__3_carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => g_min(5),
      I1 => rgb_in(13),
      I2 => g_min(4),
      I3 => rgb_in(12),
      O => \g_min[7]\(2)
    );
\green_match0__3_carry_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => g_min(3),
      I1 => rgb_in(11),
      I2 => g_min(2),
      I3 => rgb_in(10),
      O => \g_min[7]\(1)
    );
\green_match0__3_carry_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => g_min(1),
      I1 => rgb_in(9),
      I2 => g_min(0),
      I3 => rgb_in(8),
      O => \g_min[7]\(0)
    );
green_match0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => g_max(6),
      I1 => rgb_in(14),
      I2 => rgb_in(15),
      I3 => g_max(7),
      O => \g_max[6]\(3)
    );
green_match0_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => g_max(4),
      I1 => rgb_in(12),
      I2 => rgb_in(13),
      I3 => g_max(5),
      O => \g_max[6]\(2)
    );
green_match0_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => g_max(2),
      I1 => rgb_in(10),
      I2 => rgb_in(11),
      I3 => g_max(3),
      O => \g_max[6]\(1)
    );
green_match0_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => g_max(0),
      I1 => rgb_in(8),
      I2 => rgb_in(9),
      I3 => g_max(1),
      O => \g_max[6]\(0)
    );
green_match0_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => rgb_in(15),
      I1 => g_max(7),
      I2 => g_max(6),
      I3 => rgb_in(14),
      O => \rgb_in[15]\(3)
    );
green_match0_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => rgb_in(13),
      I1 => g_max(5),
      I2 => g_max(4),
      I3 => rgb_in(12),
      O => \rgb_in[15]\(2)
    );
green_match0_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => rgb_in(11),
      I1 => g_max(3),
      I2 => g_max(2),
      I3 => rgb_in(10),
      O => \rgb_in[15]\(1)
    );
green_match0_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => rgb_in(9),
      I1 => g_max(1),
      I2 => g_max(0),
      I3 => rgb_in(8),
      O => \rgb_in[15]\(0)
    );
horizontal_crosshair0_carry_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"87"
    )
        port map (
      I0 => y_sum(10),
      I1 => \^object_valid_reg_0\,
      I2 => Q(9),
      O => object_valid_reg_1(0)
    );
\horizontal_crosshair1__6_carry__0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A2AAA2AAA2A0A8A0"
    )
        port map (
      I0 => vertical_crosshair0_carry(10),
      I1 => x_sum(11),
      I2 => crosshair_x_min1,
      I3 => \^object_valid_reg_0\,
      I4 => x_sum(10),
      I5 => \horizontal_crosshair1__6_carry__0_i_5_n_0\,
      O => \pixel_x_reg[10]_0\(1)
    );
\horizontal_crosshair1__6_carry__0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF2BFFFCAA00AA28"
    )
        port map (
      I0 => vertical_crosshair0_carry(8),
      I1 => \horizontal_crosshair1__6_carry__0_i_6_n_0\,
      I2 => \^object_valid_reg_13\,
      I3 => crosshair_x_min1,
      I4 => \^object_valid_reg_14\,
      I5 => vertical_crosshair0_carry(9),
      O => \pixel_x_reg[10]_0\(0)
    );
\horizontal_crosshair1__6_carry__0_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"20202313DFDFDCEC"
    )
        port map (
      I0 => x_sum(11),
      I1 => crosshair_x_min1,
      I2 => \^object_valid_reg_0\,
      I3 => x_sum(10),
      I4 => \horizontal_crosshair1__6_carry__0_i_5_n_0\,
      I5 => vertical_crosshair0_carry(10),
      O => object_valid_reg_19(1)
    );
\horizontal_crosshair1__6_carry__0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"200110020220CDDC"
    )
        port map (
      I0 => \^object_valid_reg_14\,
      I1 => crosshair_x_min1,
      I2 => \^object_valid_reg_13\,
      I3 => \horizontal_crosshair1__6_carry__0_i_6_n_0\,
      I4 => vertical_crosshair0_carry(9),
      I5 => vertical_crosshair0_carry(8),
      O => object_valid_reg_19(0)
    );
\horizontal_crosshair1__6_carry__0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFEF0F0F0F0"
    )
        port map (
      I0 => x_sum(8),
      I1 => x_sum(6),
      I2 => \horizontal_crosshair1__6_carry_i_13_n_0\,
      I3 => x_sum(7),
      I4 => x_sum(9),
      I5 => \^object_valid_reg_0\,
      O => \horizontal_crosshair1__6_carry__0_i_5_n_0\
    );
\horizontal_crosshair1__6_carry__0_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFECCCC"
    )
        port map (
      I0 => x_sum(7),
      I1 => \horizontal_crosshair1__6_carry_i_13_n_0\,
      I2 => x_sum(6),
      I3 => x_sum(8),
      I4 => \^object_valid_reg_0\,
      O => \horizontal_crosshair1__6_carry__0_i_6_n_0\
    );
\horizontal_crosshair1__6_carry_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF2BFFFCAA00AA28"
    )
        port map (
      I0 => vertical_crosshair0_carry(6),
      I1 => \horizontal_crosshair1__6_carry_i_9_n_0\,
      I2 => \^object_valid_reg_15\,
      I3 => crosshair_x_min1,
      I4 => \^object_valid_reg_16\,
      I5 => vertical_crosshair0_carry(7),
      O => \pixel_x_reg[6]_0\(3)
    );
\horizontal_crosshair1__6_carry_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"007F"
    )
        port map (
      I0 => x_sum(3),
      I1 => \^object_valid_reg_0\,
      I2 => x_sum(2),
      I3 => \horizontal_crosshair1__6_carry_i_14_n_0\,
      O => crosshair_x_min1
    );
\horizontal_crosshair1__6_carry_i_11\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE00000"
    )
        port map (
      I0 => x_sum(1),
      I1 => x_sum(2),
      I2 => x_sum(3),
      I3 => x_sum(4),
      I4 => \^object_valid_reg_0\,
      O => \horizontal_crosshair1__6_carry_i_11_n_0\
    );
\horizontal_crosshair1__6_carry_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E0"
    )
        port map (
      I0 => x_sum(1),
      I1 => x_sum(2),
      I2 => \^object_valid_reg_0\,
      O => \horizontal_crosshair1__6_carry_i_12_n_0\
    );
\horizontal_crosshair1__6_carry_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFEEEA00000000"
    )
        port map (
      I0 => x_sum(4),
      I1 => x_sum(3),
      I2 => x_sum(2),
      I3 => x_sum(1),
      I4 => x_sum(5),
      I5 => \^object_valid_reg_0\,
      O => \horizontal_crosshair1__6_carry_i_13_n_0\
    );
\horizontal_crosshair1__6_carry_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFF0F0F0E0"
    )
        port map (
      I0 => x_sum(8),
      I1 => x_sum(9),
      I2 => \^object_valid_reg_0\,
      I3 => x_sum(10),
      I4 => x_sum(11),
      I5 => \horizontal_crosshair1__6_carry_i_15_n_0\,
      O => \horizontal_crosshair1__6_carry_i_14_n_0\
    );
\horizontal_crosshair1__6_carry_i_15\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0F0F0E0"
    )
        port map (
      I0 => x_sum(7),
      I1 => x_sum(6),
      I2 => \^object_valid_reg_0\,
      I3 => x_sum(5),
      I4 => x_sum(4),
      O => \horizontal_crosshair1__6_carry_i_15_n_0\
    );
\horizontal_crosshair1__6_carry_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CEEFFFFC88888AA8"
    )
        port map (
      I0 => vertical_crosshair0_carry(4),
      I1 => crosshair_x_min1,
      I2 => \^object_valid_reg_17\,
      I3 => \horizontal_crosshair1__6_carry_i_11_n_0\,
      I4 => \^object_valid_reg_18\,
      I5 => vertical_crosshair0_carry(5),
      O => \pixel_x_reg[6]_0\(2)
    );
\horizontal_crosshair1__6_carry_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFFFCCE888AA888"
    )
        port map (
      I0 => vertical_crosshair0_carry(2),
      I1 => crosshair_x_min1,
      I2 => \horizontal_crosshair1__6_carry_i_12_n_0\,
      I3 => \^object_valid_reg_10\,
      I4 => \^object_valid_reg_11\,
      I5 => vertical_crosshair0_carry(3),
      O => \pixel_x_reg[6]_0\(1)
    );
\horizontal_crosshair1__6_carry_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"ECFCFCCC88A88888"
    )
        port map (
      I0 => vertical_crosshair0_carry(0),
      I1 => crosshair_x_min1,
      I2 => \^object_valid_reg_0\,
      I3 => x_sum(2),
      I4 => x_sum(1),
      I5 => vertical_crosshair0_carry(1),
      O => \pixel_x_reg[6]_0\(0)
    );
\horizontal_crosshair1__6_carry_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"200110020220CDDC"
    )
        port map (
      I0 => \^object_valid_reg_16\,
      I1 => crosshair_x_min1,
      I2 => \^object_valid_reg_15\,
      I3 => \horizontal_crosshair1__6_carry_i_9_n_0\,
      I4 => vertical_crosshair0_carry(7),
      I5 => vertical_crosshair0_carry(6),
      O => \pixel_x_reg[7]_0\(3)
    );
\horizontal_crosshair1__6_carry_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4001014014AA00BE"
    )
        port map (
      I0 => crosshair_x_min1,
      I1 => \horizontal_crosshair1__6_carry_i_11_n_0\,
      I2 => \^object_valid_reg_17\,
      I3 => vertical_crosshair0_carry(5),
      I4 => \^object_valid_reg_18\,
      I5 => vertical_crosshair0_carry(4),
      O => \pixel_x_reg[7]_0\(2)
    );
\horizontal_crosshair1__6_carry_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0014140040AB01EA"
    )
        port map (
      I0 => crosshair_x_min1,
      I1 => \horizontal_crosshair1__6_carry_i_12_n_0\,
      I2 => \^object_valid_reg_10\,
      I3 => vertical_crosshair0_carry(3),
      I4 => \^object_valid_reg_11\,
      I5 => vertical_crosshair0_carry(2),
      O => \pixel_x_reg[7]_0\(1)
    );
\horizontal_crosshair1__6_carry_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001F00400080FF20"
    )
        port map (
      I0 => x_sum(1),
      I1 => x_sum(2),
      I2 => \^object_valid_reg_0\,
      I3 => crosshair_x_min1,
      I4 => vertical_crosshair0_carry(1),
      I5 => vertical_crosshair0_carry(0),
      O => \pixel_x_reg[7]_0\(0)
    );
\horizontal_crosshair1__6_carry_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EA"
    )
        port map (
      I0 => \horizontal_crosshair1__6_carry_i_13_n_0\,
      I1 => x_sum(6),
      I2 => \^object_valid_reg_0\,
      O => \horizontal_crosshair1__6_carry_i_9_n_0\
    );
\horizontal_crosshair1_carry__0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000BFEAAAAA"
    )
        port map (
      I0 => crosshair_x_max1,
      I1 => \horizontal_crosshair1_carry__0_i_5_n_0\,
      I2 => x_sum(10),
      I3 => x_sum(11),
      I4 => \^object_valid_reg_0\,
      I5 => vertical_crosshair0_carry(10),
      O => object_valid_reg_12(1)
    );
\horizontal_crosshair1_carry__0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000003717130"
    )
        port map (
      I0 => vertical_crosshair0_carry(8),
      I1 => vertical_crosshair0_carry(9),
      I2 => \^object_valid_reg_14\,
      I3 => \^object_valid_reg_13\,
      I4 => \horizontal_crosshair1_carry__0_i_6_n_0\,
      I5 => crosshair_x_max1,
      O => object_valid_reg_12(0)
    );
\horizontal_crosshair1_carry__0_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9AAAA99999999999"
    )
        port map (
      I0 => vertical_crosshair0_carry(10),
      I1 => crosshair_x_max1,
      I2 => \horizontal_crosshair1_carry__0_i_5_n_0\,
      I3 => x_sum(10),
      I4 => x_sum(11),
      I5 => \^object_valid_reg_0\,
      O => \pixel_x_reg[10]\(1)
    );
\horizontal_crosshair1_carry__0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0220011054466445"
    )
        port map (
      I0 => vertical_crosshair0_carry(9),
      I1 => crosshair_x_max1,
      I2 => \horizontal_crosshair1_carry__0_i_6_n_0\,
      I3 => \^object_valid_reg_13\,
      I4 => \^object_valid_reg_14\,
      I5 => vertical_crosshair0_carry(8),
      O => \pixel_x_reg[10]\(0)
    );
\horizontal_crosshair1_carry__0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => x_sum(9),
      I1 => x_sum(7),
      I2 => horizontal_crosshair1_carry_i_13_n_0,
      I3 => \^object_valid_reg_0\,
      I4 => x_sum(6),
      I5 => x_sum(8),
      O => \horizontal_crosshair1_carry__0_i_5_n_0\
    );
\horizontal_crosshair1_carry__0_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => x_sum(8),
      I1 => x_sum(6),
      I2 => \^object_valid_reg_0\,
      I3 => horizontal_crosshair1_carry_i_13_n_0,
      I4 => x_sum(7),
      O => \horizontal_crosshair1_carry__0_i_6_n_0\
    );
horizontal_crosshair1_carry_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7777777703717130"
    )
        port map (
      I0 => vertical_crosshair0_carry(6),
      I1 => vertical_crosshair0_carry(7),
      I2 => \^object_valid_reg_16\,
      I3 => \^object_valid_reg_15\,
      I4 => horizontal_crosshair1_carry_i_9_n_0,
      I5 => crosshair_x_max1,
      O => \pixel_x_reg[6]\(3)
    );
horizontal_crosshair1_carry_i_10: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF00FE0080000000"
    )
        port map (
      I0 => horizontal_crosshair1_carry_i_14_n_0,
      I1 => x_sum(10),
      I2 => \horizontal_crosshair1_carry__0_i_6_n_0\,
      I3 => \^object_valid_reg_0\,
      I4 => x_sum(9),
      I5 => x_sum(11),
      O => crosshair_x_max1
    );
horizontal_crosshair1_carry_i_11: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88808080"
    )
        port map (
      I0 => x_sum(4),
      I1 => \^object_valid_reg_0\,
      I2 => x_sum(3),
      I3 => x_sum(2),
      I4 => x_sum(1),
      O => horizontal_crosshair1_carry_i_11_n_0
    );
horizontal_crosshair1_carry_i_12: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => x_sum(2),
      I1 => x_sum(1),
      I2 => \^object_valid_reg_0\,
      O => horizontal_crosshair1_carry_i_12_n_0
    );
horizontal_crosshair1_carry_i_13: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA80000000000000"
    )
        port map (
      I0 => x_sum(5),
      I1 => x_sum(1),
      I2 => x_sum(2),
      I3 => x_sum(3),
      I4 => \^object_valid_reg_0\,
      I5 => x_sum(4),
      O => horizontal_crosshair1_carry_i_13_n_0
    );
horizontal_crosshair1_carry_i_14: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000800080000000"
    )
        port map (
      I0 => horizontal_crosshair1_carry_i_15_n_0,
      I1 => \^object_valid_reg_0\,
      I2 => x_sum(8),
      I3 => x_sum(7),
      I4 => horizontal_crosshair1_carry_i_13_n_0,
      I5 => x_sum(6),
      O => horizontal_crosshair1_carry_i_14_n_0
    );
horizontal_crosshair1_carry_i_15: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000800000"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => x_sum(5),
      I2 => x_sum(4),
      I3 => x_sum(3),
      I4 => x_sum(2),
      I5 => x_sum(1),
      O => horizontal_crosshair1_carry_i_15_n_0
    );
horizontal_crosshair1_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7777777703717130"
    )
        port map (
      I0 => vertical_crosshair0_carry(4),
      I1 => vertical_crosshair0_carry(5),
      I2 => \^object_valid_reg_18\,
      I3 => \^object_valid_reg_17\,
      I4 => horizontal_crosshair1_carry_i_11_n_0,
      I5 => crosshair_x_max1,
      O => \pixel_x_reg[6]\(2)
    );
horizontal_crosshair1_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7777777717030371"
    )
        port map (
      I0 => vertical_crosshair0_carry(2),
      I1 => vertical_crosshair0_carry(3),
      I2 => \^object_valid_reg_11\,
      I3 => horizontal_crosshair1_carry_i_12_n_0,
      I4 => \^object_valid_reg_10\,
      I5 => crosshair_x_max1,
      O => \pixel_x_reg[6]\(1)
    );
horizontal_crosshair1_carry_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7777777701317111"
    )
        port map (
      I0 => vertical_crosshair0_carry(0),
      I1 => vertical_crosshair0_carry(1),
      I2 => \^object_valid_reg_0\,
      I3 => x_sum(2),
      I4 => x_sum(1),
      I5 => crosshair_x_max1,
      O => \pixel_x_reg[6]\(0)
    );
horizontal_crosshair1_carry_i_5: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8AA8899810022001"
    )
        port map (
      I0 => vertical_crosshair0_carry(7),
      I1 => crosshair_x_max1,
      I2 => horizontal_crosshair1_carry_i_9_n_0,
      I3 => \^object_valid_reg_15\,
      I4 => \^object_valid_reg_16\,
      I5 => vertical_crosshair0_carry(6),
      O => \pixel_x_reg[7]\(3)
    );
horizontal_crosshair1_carry_i_6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8AA8899810022001"
    )
        port map (
      I0 => vertical_crosshair0_carry(5),
      I1 => crosshair_x_max1,
      I2 => horizontal_crosshair1_carry_i_11_n_0,
      I3 => \^object_valid_reg_17\,
      I4 => \^object_valid_reg_18\,
      I5 => vertical_crosshair0_carry(4),
      O => \pixel_x_reg[7]\(2)
    );
horizontal_crosshair1_carry_i_7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"988AA88901100220"
    )
        port map (
      I0 => vertical_crosshair0_carry(3),
      I1 => crosshair_x_max1,
      I2 => \^object_valid_reg_10\,
      I3 => horizontal_crosshair1_carry_i_12_n_0,
      I4 => \^object_valid_reg_11\,
      I5 => vertical_crosshair0_carry(2),
      O => \pixel_x_reg[7]\(1)
    );
horizontal_crosshair1_carry_i_8: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8A89999910200000"
    )
        port map (
      I0 => vertical_crosshair0_carry(1),
      I1 => crosshair_x_max1,
      I2 => x_sum(1),
      I3 => x_sum(2),
      I4 => \^object_valid_reg_0\,
      I5 => vertical_crosshair0_carry(0),
      O => \pixel_x_reg[7]\(0)
    );
horizontal_crosshair1_carry_i_9: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => x_sum(6),
      I1 => \^object_valid_reg_0\,
      I2 => horizontal_crosshair1_carry_i_13_n_0,
      O => horizontal_crosshair1_carry_i_9_n_0
    );
left_edge0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^x_min_reg[10]_0\(9),
      I1 => vertical_crosshair0_carry(9),
      I2 => \^x_min_reg[10]_0\(10),
      I3 => vertical_crosshair0_carry(10),
      O => \x_min_reg[9]_0\(3)
    );
left_edge0_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^x_min_reg[10]_0\(8),
      I1 => vertical_crosshair0_carry(8),
      I2 => \^x_min_reg[10]_0\(7),
      I3 => vertical_crosshair0_carry(7),
      I4 => vertical_crosshair0_carry(6),
      I5 => \^x_min_reg[10]_0\(6),
      O => \x_min_reg[9]_0\(2)
    );
left_edge0_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^x_min_reg[10]_0\(5),
      I1 => vertical_crosshair0_carry(5),
      I2 => \^x_min_reg[10]_0\(4),
      I3 => vertical_crosshair0_carry(4),
      I4 => vertical_crosshair0_carry(3),
      I5 => \^x_min_reg[10]_0\(3),
      O => \x_min_reg[9]_0\(1)
    );
left_edge0_carry_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^x_min_reg[10]_0\(2),
      I1 => vertical_crosshair0_carry(2),
      I2 => \^x_min_reg[10]_0\(1),
      I3 => vertical_crosshair0_carry(1),
      I4 => vertical_crosshair0_carry(0),
      I5 => \^x_min_reg[10]_0\(0),
      O => \x_min_reg[9]_0\(0)
    );
\left_edge1_carry__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^y_max_reg[9]_1\(8),
      I1 => Q(8),
      I2 => Q(9),
      I3 => \^y_max_reg[9]_1\(9),
      O => \y_max_reg[8]_0\(0)
    );
left_edge1_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^y_max_reg[9]_1\(6),
      I1 => Q(6),
      I2 => Q(7),
      I3 => \^y_max_reg[9]_1\(7),
      O => \y_max_reg[6]_0\(3)
    );
left_edge1_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^y_max_reg[9]_1\(4),
      I1 => Q(4),
      I2 => Q(5),
      I3 => \^y_max_reg[9]_1\(5),
      O => \y_max_reg[6]_0\(2)
    );
left_edge1_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^y_max_reg[9]_1\(2),
      I1 => Q(2),
      I2 => Q(3),
      I3 => \^y_max_reg[9]_1\(3),
      O => \y_max_reg[6]_0\(1)
    );
left_edge1_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^y_max_reg[9]_1\(0),
      I1 => Q(0),
      I2 => Q(1),
      I3 => \^y_max_reg[9]_1\(1),
      O => \y_max_reg[6]_0\(0)
    );
object_found_reg: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => '1',
      D => object_found_reg_1,
      Q => \^object_found_reg_0\,
      R => '0'
    );
object_valid_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"E2000000"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => frame_end_d,
      I2 => \^object_found_reg_0\,
      I3 => tracker_en,
      I4 => rst_n,
      O => object_valid_i_1_n_0
    );
object_valid_reg: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => '1',
      D => object_valid_i_1_n_0,
      Q => \^object_valid_reg_0\,
      R => '0'
    );
\red_match0__3_carry_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => rgb_in(22),
      I1 => r_min(6),
      I2 => r_min(7),
      I3 => rgb_in(23),
      O => \rgb_in[22]\(3)
    );
\red_match0__3_carry_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => rgb_in(20),
      I1 => r_min(4),
      I2 => r_min(5),
      I3 => rgb_in(21),
      O => \rgb_in[22]\(2)
    );
\red_match0__3_carry_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => rgb_in(18),
      I1 => r_min(2),
      I2 => r_min(3),
      I3 => rgb_in(19),
      O => \rgb_in[22]\(1)
    );
\red_match0__3_carry_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => rgb_in(16),
      I1 => r_min(0),
      I2 => r_min(1),
      I3 => rgb_in(17),
      O => \rgb_in[22]\(0)
    );
\red_match0__3_carry_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => r_min(7),
      I1 => rgb_in(23),
      I2 => r_min(6),
      I3 => rgb_in(22),
      O => \r_min[7]\(3)
    );
\red_match0__3_carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => r_min(5),
      I1 => rgb_in(21),
      I2 => r_min(4),
      I3 => rgb_in(20),
      O => \r_min[7]\(2)
    );
\red_match0__3_carry_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => r_min(3),
      I1 => rgb_in(19),
      I2 => r_min(2),
      I3 => rgb_in(18),
      O => \r_min[7]\(1)
    );
\red_match0__3_carry_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => r_min(1),
      I1 => rgb_in(17),
      I2 => r_min(0),
      I3 => rgb_in(16),
      O => \r_min[7]\(0)
    );
red_match0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => r_max(6),
      I1 => rgb_in(22),
      I2 => rgb_in(23),
      I3 => r_max(7),
      O => \r_max[6]\(3)
    );
red_match0_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => r_max(4),
      I1 => rgb_in(20),
      I2 => rgb_in(21),
      I3 => r_max(5),
      O => \r_max[6]\(2)
    );
red_match0_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => r_max(2),
      I1 => rgb_in(18),
      I2 => rgb_in(19),
      I3 => r_max(3),
      O => \r_max[6]\(1)
    );
red_match0_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => r_max(0),
      I1 => rgb_in(16),
      I2 => rgb_in(17),
      I3 => r_max(1),
      O => \r_max[6]\(0)
    );
red_match0_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => rgb_in(23),
      I1 => r_max(7),
      I2 => r_max(6),
      I3 => rgb_in(22),
      O => \rgb_in[23]\(3)
    );
red_match0_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => rgb_in(21),
      I1 => r_max(5),
      I2 => r_max(4),
      I3 => rgb_in(20),
      O => \rgb_in[23]\(2)
    );
red_match0_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => rgb_in(19),
      I1 => r_max(3),
      I2 => r_max(2),
      I3 => rgb_in(18),
      O => \rgb_in[23]\(1)
    );
red_match0_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => rgb_in(17),
      I1 => r_max(1),
      I2 => r_max(0),
      I3 => rgb_in(16),
      O => \rgb_in[23]\(0)
    );
\rgb_out[0]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => \video_overlay_generator_insta/box_detected__7\,
      I1 => rgb_in(0),
      I2 => \video_overlay_generator_insta/crosshair_detected__5\,
      O => rgb_out(0)
    );
\rgb_out[10]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \video_overlay_generator_insta/crosshair_detected__5\,
      I1 => \video_overlay_generator_insta/box_detected__7\,
      I2 => rgb_in(10),
      O => rgb_out(10)
    );
\rgb_out[11]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \video_overlay_generator_insta/crosshair_detected__5\,
      I1 => \video_overlay_generator_insta/box_detected__7\,
      I2 => rgb_in(11),
      O => rgb_out(11)
    );
\rgb_out[12]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \video_overlay_generator_insta/crosshair_detected__5\,
      I1 => \video_overlay_generator_insta/box_detected__7\,
      I2 => rgb_in(12),
      O => rgb_out(12)
    );
\rgb_out[13]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \video_overlay_generator_insta/crosshair_detected__5\,
      I1 => \video_overlay_generator_insta/box_detected__7\,
      I2 => rgb_in(13),
      O => rgb_out(13)
    );
\rgb_out[14]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \video_overlay_generator_insta/crosshair_detected__5\,
      I1 => \video_overlay_generator_insta/box_detected__7\,
      I2 => rgb_in(14),
      O => rgb_out(14)
    );
\rgb_out[15]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \video_overlay_generator_insta/crosshair_detected__5\,
      I1 => \video_overlay_generator_insta/box_detected__7\,
      I2 => rgb_in(15),
      O => rgb_out(15)
    );
\rgb_out[16]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => \video_overlay_generator_insta/box_detected__7\,
      I1 => rgb_in(16),
      I2 => \video_overlay_generator_insta/crosshair_detected__5\,
      O => rgb_out(16)
    );
\rgb_out[17]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => \video_overlay_generator_insta/box_detected__7\,
      I1 => rgb_in(17),
      I2 => \video_overlay_generator_insta/crosshair_detected__5\,
      O => rgb_out(17)
    );
\rgb_out[18]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => \video_overlay_generator_insta/box_detected__7\,
      I1 => rgb_in(18),
      I2 => \video_overlay_generator_insta/crosshair_detected__5\,
      O => rgb_out(18)
    );
\rgb_out[19]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => \video_overlay_generator_insta/box_detected__7\,
      I1 => rgb_in(19),
      I2 => \video_overlay_generator_insta/crosshair_detected__5\,
      O => rgb_out(19)
    );
\rgb_out[1]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => \video_overlay_generator_insta/box_detected__7\,
      I1 => rgb_in(1),
      I2 => \video_overlay_generator_insta/crosshair_detected__5\,
      O => rgb_out(1)
    );
\rgb_out[20]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => \video_overlay_generator_insta/box_detected__7\,
      I1 => rgb_in(20),
      I2 => \video_overlay_generator_insta/crosshair_detected__5\,
      O => rgb_out(20)
    );
\rgb_out[21]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => \video_overlay_generator_insta/box_detected__7\,
      I1 => rgb_in(21),
      I2 => \video_overlay_generator_insta/crosshair_detected__5\,
      O => rgb_out(21)
    );
\rgb_out[22]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => \video_overlay_generator_insta/box_detected__7\,
      I1 => rgb_in(22),
      I2 => \video_overlay_generator_insta/crosshair_detected__5\,
      O => rgb_out(22)
    );
\rgb_out[23]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => \video_overlay_generator_insta/box_detected__7\,
      I1 => rgb_in(23),
      I2 => \video_overlay_generator_insta/crosshair_detected__5\,
      O => rgb_out(23)
    );
\rgb_out[23]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EAEAEAAA00000000"
    )
        port map (
      I0 => \rgb_out[23]_INST_0_i_3_n_0\,
      I1 => CO(0),
      I2 => \rgb_out[8]\(0),
      I3 => \rgb_out[8]_0\(0),
      I4 => \rgb_out[8]_1\(0),
      I5 => \rgb_out[23]_INST_0_i_4_n_0\,
      O => \video_overlay_generator_insta/box_detected__7\
    );
\rgb_out[23]_INST_0_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF008000"
    )
        port map (
      I0 => \rgb_out[8]_2\(0),
      I1 => \rgb_out[8]_3\(0),
      I2 => \rgb_out[8]_4\(0),
      I3 => \rgb_out[23]_INST_0_i_4_n_0\,
      I4 => \rgb_out[23]_INST_0_i_5_n_0\,
      O => \video_overlay_generator_insta/crosshair_detected__5\
    );
\rgb_out[23]_INST_0_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \rgb_out[23]_INST_0_i_1_0\(0),
      I1 => \rgb_out[23]_INST_0_i_1_1\(0),
      I2 => \rgb_out[23]_INST_0_i_1_2\(0),
      I3 => \rgb_out[23]_INST_0_i_1_3\(0),
      O => \rgb_out[23]_INST_0_i_3_n_0\
    );
\rgb_out[23]_INST_0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0080000000000000"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => overlay_en,
      I2 => tracker_en,
      I3 => vsync_in,
      I4 => rst_n,
      I5 => pixel_x0,
      O => \rgb_out[23]_INST_0_i_4_n_0\
    );
\rgb_out[23]_INST_0_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \rgb_out[23]_INST_0_i_2_0\(0),
      I1 => \rgb_out[23]_INST_0_i_2_1\(0),
      I2 => \rgb_out[23]_INST_0_i_2_2\(0),
      O => \rgb_out[23]_INST_0_i_5_n_0\
    );
\rgb_out[2]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => \video_overlay_generator_insta/box_detected__7\,
      I1 => rgb_in(2),
      I2 => \video_overlay_generator_insta/crosshair_detected__5\,
      O => rgb_out(2)
    );
\rgb_out[3]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => \video_overlay_generator_insta/box_detected__7\,
      I1 => rgb_in(3),
      I2 => \video_overlay_generator_insta/crosshair_detected__5\,
      O => rgb_out(3)
    );
\rgb_out[4]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => \video_overlay_generator_insta/box_detected__7\,
      I1 => rgb_in(4),
      I2 => \video_overlay_generator_insta/crosshair_detected__5\,
      O => rgb_out(4)
    );
\rgb_out[5]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => \video_overlay_generator_insta/box_detected__7\,
      I1 => rgb_in(5),
      I2 => \video_overlay_generator_insta/crosshair_detected__5\,
      O => rgb_out(5)
    );
\rgb_out[6]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => \video_overlay_generator_insta/box_detected__7\,
      I1 => rgb_in(6),
      I2 => \video_overlay_generator_insta/crosshair_detected__5\,
      O => rgb_out(6)
    );
\rgb_out[7]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => \video_overlay_generator_insta/box_detected__7\,
      I1 => rgb_in(7),
      I2 => \video_overlay_generator_insta/crosshair_detected__5\,
      O => rgb_out(7)
    );
\rgb_out[8]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \video_overlay_generator_insta/crosshair_detected__5\,
      I1 => \video_overlay_generator_insta/box_detected__7\,
      I2 => rgb_in(8),
      O => rgb_out(8)
    );
\rgb_out[9]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \video_overlay_generator_insta/crosshair_detected__5\,
      I1 => \video_overlay_generator_insta/box_detected__7\,
      I2 => rgb_in(9),
      O => rgb_out(9)
    );
right_edge0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^x_max_reg[10]_0\(9),
      I1 => vertical_crosshair0_carry(9),
      I2 => \^x_max_reg[10]_0\(10),
      I3 => vertical_crosshair0_carry(10),
      O => \x_max_reg[9]_0\(3)
    );
right_edge0_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^x_max_reg[10]_0\(8),
      I1 => vertical_crosshair0_carry(8),
      I2 => \^x_max_reg[10]_0\(7),
      I3 => vertical_crosshair0_carry(7),
      I4 => vertical_crosshair0_carry(6),
      I5 => \^x_max_reg[10]_0\(6),
      O => \x_max_reg[9]_0\(2)
    );
right_edge0_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^x_max_reg[10]_0\(5),
      I1 => vertical_crosshair0_carry(5),
      I2 => \^x_max_reg[10]_0\(4),
      I3 => vertical_crosshair0_carry(4),
      I4 => vertical_crosshair0_carry(3),
      I5 => \^x_max_reg[10]_0\(3),
      O => \x_max_reg[9]_0\(1)
    );
right_edge0_carry_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^x_max_reg[10]_0\(2),
      I1 => vertical_crosshair0_carry(2),
      I2 => \^x_max_reg[10]_0\(1),
      I3 => vertical_crosshair0_carry(1),
      I4 => vertical_crosshair0_carry(0),
      I5 => \^x_max_reg[10]_0\(0),
      O => \x_max_reg[9]_0\(0)
    );
top_edge0_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^y_min_reg[9]_1\(9),
      I1 => Q(9),
      O => \y_min_reg[9]_0\(3)
    );
top_edge0_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^y_min_reg[9]_1\(8),
      I1 => Q(8),
      I2 => \^y_min_reg[9]_1\(7),
      I3 => Q(7),
      I4 => Q(6),
      I5 => \^y_min_reg[9]_1\(6),
      O => \y_min_reg[9]_0\(2)
    );
top_edge0_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^y_min_reg[9]_1\(5),
      I1 => Q(5),
      I2 => \^y_min_reg[9]_1\(4),
      I3 => Q(4),
      I4 => Q(3),
      I5 => \^y_min_reg[9]_1\(3),
      O => \y_min_reg[9]_0\(1)
    );
top_edge0_carry_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^y_min_reg[9]_1\(2),
      I1 => Q(2),
      I2 => \^y_min_reg[9]_1\(1),
      I3 => Q(1),
      I4 => Q(0),
      I5 => \^y_min_reg[9]_1\(0),
      O => \y_min_reg[9]_0\(0)
    );
\top_edge1__6_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^x_min_reg[10]_0\(10),
      I1 => vertical_crosshair0_carry(10),
      O => \x_min_reg[10]_1\(0)
    );
\top_edge1_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^x_max_reg[10]_0\(10),
      I1 => vertical_crosshair0_carry(10),
      O => \x_max_reg[10]_1\(1)
    );
\top_edge1_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^x_max_reg[10]_0\(8),
      I1 => vertical_crosshair0_carry(8),
      I2 => vertical_crosshair0_carry(9),
      I3 => \^x_max_reg[10]_0\(9),
      O => \x_max_reg[10]_1\(0)
    );
top_edge1_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^x_max_reg[10]_0\(6),
      I1 => vertical_crosshair0_carry(6),
      I2 => vertical_crosshair0_carry(7),
      I3 => \^x_max_reg[10]_0\(7),
      O => \x_max_reg[6]_0\(3)
    );
top_edge1_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^x_max_reg[10]_0\(4),
      I1 => vertical_crosshair0_carry(4),
      I2 => vertical_crosshair0_carry(5),
      I3 => \^x_max_reg[10]_0\(5),
      O => \x_max_reg[6]_0\(2)
    );
top_edge1_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^x_max_reg[10]_0\(2),
      I1 => vertical_crosshair0_carry(2),
      I2 => vertical_crosshair0_carry(3),
      I3 => \^x_max_reg[10]_0\(3),
      O => \x_max_reg[6]_0\(1)
    );
top_edge1_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^x_max_reg[10]_0\(0),
      I1 => vertical_crosshair0_carry(0),
      I2 => vertical_crosshair0_carry(1),
      I3 => \^x_max_reg[10]_0\(1),
      O => \x_max_reg[6]_0\(0)
    );
vertical_crosshair0_carry_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"90000595"
    )
        port map (
      I0 => vertical_crosshair0_carry(9),
      I1 => x_sum(10),
      I2 => \^object_valid_reg_0\,
      I3 => x_sum(11),
      I4 => vertical_crosshair0_carry(10),
      O => \pixel_x_reg[9]\(0)
    );
\vertical_crosshair1__4_carry__0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF2BFFFCAA00AA28"
    )
        port map (
      I0 => Q(8),
      I1 => \vertical_crosshair1__4_carry__0_i_3_n_0\,
      I2 => \^object_valid_reg_2\,
      I3 => crosshair_y_min1,
      I4 => \^object_valid_reg_3\,
      I5 => Q(9),
      O => \pixel_y_reg[8]_0\(0)
    );
\vertical_crosshair1__4_carry__0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"200110020220CDDC"
    )
        port map (
      I0 => \^object_valid_reg_3\,
      I1 => crosshair_y_min1,
      I2 => \^object_valid_reg_2\,
      I3 => \vertical_crosshair1__4_carry__0_i_3_n_0\,
      I4 => Q(9),
      I5 => Q(8),
      O => \pixel_y_reg[9]_0\(0)
    );
\vertical_crosshair1__4_carry__0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFECCCC"
    )
        port map (
      I0 => y_sum(7),
      I1 => \vertical_crosshair1__4_carry_i_13_n_0\,
      I2 => y_sum(6),
      I3 => y_sum(8),
      I4 => \^object_valid_reg_0\,
      O => \vertical_crosshair1__4_carry__0_i_3_n_0\
    );
\vertical_crosshair1__4_carry_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF2BFFFCAA00AA28"
    )
        port map (
      I0 => Q(6),
      I1 => \vertical_crosshair1__4_carry_i_9_n_0\,
      I2 => \^object_valid_reg_4\,
      I3 => crosshair_y_min1,
      I4 => \^object_valid_reg_5\,
      I5 => Q(7),
      O => \pixel_y_reg[6]_0\(3)
    );
\vertical_crosshair1__4_carry_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"007F"
    )
        port map (
      I0 => y_sum(3),
      I1 => \^object_valid_reg_0\,
      I2 => y_sum(2),
      I3 => \vertical_crosshair1__4_carry_i_14_n_0\,
      O => crosshair_y_min1
    );
\vertical_crosshair1__4_carry_i_11\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE00000"
    )
        port map (
      I0 => y_sum(1),
      I1 => y_sum(2),
      I2 => y_sum(3),
      I3 => y_sum(4),
      I4 => \^object_valid_reg_0\,
      O => \vertical_crosshair1__4_carry_i_11_n_0\
    );
\vertical_crosshair1__4_carry_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E0"
    )
        port map (
      I0 => y_sum(1),
      I1 => y_sum(2),
      I2 => \^object_valid_reg_0\,
      O => \vertical_crosshair1__4_carry_i_12_n_0\
    );
\vertical_crosshair1__4_carry_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFEEEA00000000"
    )
        port map (
      I0 => y_sum(4),
      I1 => y_sum(3),
      I2 => y_sum(2),
      I3 => y_sum(1),
      I4 => y_sum(5),
      I5 => \^object_valid_reg_0\,
      O => \vertical_crosshair1__4_carry_i_13_n_0\
    );
\vertical_crosshair1__4_carry_i_14\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEEEEEEA"
    )
        port map (
      I0 => \vertical_crosshair1__4_carry_i_15_n_0\,
      I1 => \^object_valid_reg_0\,
      I2 => y_sum(9),
      I3 => y_sum(5),
      I4 => y_sum(6),
      O => \vertical_crosshair1__4_carry_i_14_n_0\
    );
\vertical_crosshair1__4_carry_i_15\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0F0F0E0"
    )
        port map (
      I0 => y_sum(7),
      I1 => y_sum(10),
      I2 => \^object_valid_reg_0\,
      I3 => y_sum(4),
      I4 => y_sum(8),
      O => \vertical_crosshair1__4_carry_i_15_n_0\
    );
\vertical_crosshair1__4_carry_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CEEFFFFC88888AA8"
    )
        port map (
      I0 => Q(4),
      I1 => crosshair_y_min1,
      I2 => \^object_valid_reg_6\,
      I3 => \vertical_crosshair1__4_carry_i_11_n_0\,
      I4 => \^object_valid_reg_7\,
      I5 => Q(5),
      O => \pixel_y_reg[6]_0\(2)
    );
\vertical_crosshair1__4_carry_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFFFCCE888AA888"
    )
        port map (
      I0 => Q(2),
      I1 => crosshair_y_min1,
      I2 => \vertical_crosshair1__4_carry_i_12_n_0\,
      I3 => \^object_valid_reg_8\,
      I4 => \^object_valid_reg_9\,
      I5 => Q(3),
      O => \pixel_y_reg[6]_0\(1)
    );
\vertical_crosshair1__4_carry_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"ECFCFCCC88A88888"
    )
        port map (
      I0 => Q(0),
      I1 => crosshair_y_min1,
      I2 => \^object_valid_reg_0\,
      I3 => y_sum(2),
      I4 => y_sum(1),
      I5 => Q(1),
      O => \pixel_y_reg[6]_0\(0)
    );
\vertical_crosshair1__4_carry_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"200110020220CDDC"
    )
        port map (
      I0 => \^object_valid_reg_5\,
      I1 => crosshair_y_min1,
      I2 => \^object_valid_reg_4\,
      I3 => \vertical_crosshair1__4_carry_i_9_n_0\,
      I4 => Q(7),
      I5 => Q(6),
      O => \pixel_y_reg[7]_0\(3)
    );
\vertical_crosshair1__4_carry_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4001014014AA00BE"
    )
        port map (
      I0 => crosshair_y_min1,
      I1 => \vertical_crosshair1__4_carry_i_11_n_0\,
      I2 => \^object_valid_reg_6\,
      I3 => Q(5),
      I4 => \^object_valid_reg_7\,
      I5 => Q(4),
      O => \pixel_y_reg[7]_0\(2)
    );
\vertical_crosshair1__4_carry_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0014140040AB01EA"
    )
        port map (
      I0 => crosshair_y_min1,
      I1 => \vertical_crosshair1__4_carry_i_12_n_0\,
      I2 => \^object_valid_reg_8\,
      I3 => Q(3),
      I4 => \^object_valid_reg_9\,
      I5 => Q(2),
      O => \pixel_y_reg[7]_0\(1)
    );
\vertical_crosshair1__4_carry_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001F00400080FF20"
    )
        port map (
      I0 => y_sum(1),
      I1 => y_sum(2),
      I2 => \^object_valid_reg_0\,
      I3 => crosshair_y_min1,
      I4 => Q(1),
      I5 => Q(0),
      O => \pixel_y_reg[7]_0\(0)
    );
\vertical_crosshair1__4_carry_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EA"
    )
        port map (
      I0 => \vertical_crosshair1__4_carry_i_13_n_0\,
      I1 => y_sum(6),
      I2 => \^object_valid_reg_0\,
      O => \vertical_crosshair1__4_carry_i_9_n_0\
    );
\vertical_crosshair1_carry__0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3333333303717130"
    )
        port map (
      I0 => Q(8),
      I1 => Q(9),
      I2 => \^object_valid_reg_3\,
      I3 => \^object_valid_reg_2\,
      I4 => \vertical_crosshair1_carry__0_i_3_n_0\,
      I5 => crosshair_y_max1,
      O => \pixel_y_reg[8]\(0)
    );
\vertical_crosshair1_carry__0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"02200110988AA889"
    )
        port map (
      I0 => Q(9),
      I1 => crosshair_y_max1,
      I2 => \vertical_crosshair1_carry__0_i_3_n_0\,
      I3 => \^object_valid_reg_2\,
      I4 => \^object_valid_reg_3\,
      I5 => Q(8),
      O => \pixel_y_reg[9]\(0)
    );
\vertical_crosshair1_carry__0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => y_sum(8),
      I1 => y_sum(6),
      I2 => \^object_valid_reg_0\,
      I3 => vertical_crosshair1_carry_i_13_n_0,
      I4 => y_sum(7),
      O => \vertical_crosshair1_carry__0_i_3_n_0\
    );
vertical_crosshair1_carry_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7777777703717130"
    )
        port map (
      I0 => Q(6),
      I1 => Q(7),
      I2 => \^object_valid_reg_5\,
      I3 => \^object_valid_reg_4\,
      I4 => vertical_crosshair1_carry_i_9_n_0,
      I5 => crosshair_y_max1,
      O => \pixel_y_reg[6]\(3)
    );
vertical_crosshair1_carry_i_10: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFA80000FF800000"
    )
        port map (
      I0 => \^object_valid_reg_5\,
      I1 => vertical_crosshair1_carry_i_9_n_0,
      I2 => \^object_valid_reg_4\,
      I3 => \^object_valid_reg_2\,
      I4 => \^object_valid_reg_3\,
      I5 => vertical_crosshair1_carry_i_14_n_0,
      O => crosshair_y_max1
    );
vertical_crosshair1_carry_i_11: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88808080"
    )
        port map (
      I0 => y_sum(4),
      I1 => \^object_valid_reg_0\,
      I2 => y_sum(3),
      I3 => y_sum(2),
      I4 => y_sum(1),
      O => vertical_crosshair1_carry_i_11_n_0
    );
vertical_crosshair1_carry_i_12: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => y_sum(2),
      I1 => y_sum(1),
      I2 => \^object_valid_reg_0\,
      O => vertical_crosshair1_carry_i_12_n_0
    );
vertical_crosshair1_carry_i_13: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA80000000000000"
    )
        port map (
      I0 => y_sum(5),
      I1 => y_sum(1),
      I2 => y_sum(2),
      I3 => y_sum(3),
      I4 => \^object_valid_reg_0\,
      I5 => y_sum(4),
      O => vertical_crosshair1_carry_i_13_n_0
    );
vertical_crosshair1_carry_i_14: unisim.vcomponents.LUT6
    generic map(
      INIT => X"777E7F7EEEEEEEEE"
    )
        port map (
      I0 => \^object_valid_reg_6\,
      I1 => \^object_valid_reg_7\,
      I2 => \^object_valid_reg_8\,
      I3 => \^y_center\(1),
      I4 => \^y_center\(0),
      I5 => \^object_valid_reg_9\,
      O => vertical_crosshair1_carry_i_14_n_0
    );
vertical_crosshair1_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000003717130"
    )
        port map (
      I0 => Q(4),
      I1 => Q(5),
      I2 => \^object_valid_reg_7\,
      I3 => \^object_valid_reg_6\,
      I4 => vertical_crosshair1_carry_i_11_n_0,
      I5 => crosshair_y_max1,
      O => \pixel_y_reg[6]\(2)
    );
vertical_crosshair1_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7777777717030371"
    )
        port map (
      I0 => Q(2),
      I1 => Q(3),
      I2 => \^object_valid_reg_9\,
      I3 => vertical_crosshair1_carry_i_12_n_0,
      I4 => \^object_valid_reg_8\,
      I5 => crosshair_y_max1,
      O => \pixel_y_reg[6]\(1)
    );
vertical_crosshair1_carry_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7777777701317111"
    )
        port map (
      I0 => Q(0),
      I1 => Q(1),
      I2 => \^object_valid_reg_0\,
      I3 => y_sum(2),
      I4 => y_sum(1),
      I5 => crosshair_y_max1,
      O => \pixel_y_reg[6]\(0)
    );
vertical_crosshair1_carry_i_5: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8AA8899810022001"
    )
        port map (
      I0 => Q(7),
      I1 => crosshair_y_max1,
      I2 => vertical_crosshair1_carry_i_9_n_0,
      I3 => \^object_valid_reg_4\,
      I4 => \^object_valid_reg_5\,
      I5 => Q(6),
      O => \pixel_y_reg[7]\(3)
    );
vertical_crosshair1_carry_i_6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0220011054466445"
    )
        port map (
      I0 => Q(5),
      I1 => crosshair_y_max1,
      I2 => vertical_crosshair1_carry_i_11_n_0,
      I3 => \^object_valid_reg_6\,
      I4 => \^object_valid_reg_7\,
      I5 => Q(4),
      O => \pixel_y_reg[7]\(2)
    );
vertical_crosshair1_carry_i_7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"988AA88901100220"
    )
        port map (
      I0 => Q(3),
      I1 => crosshair_y_max1,
      I2 => \^object_valid_reg_8\,
      I3 => vertical_crosshair1_carry_i_12_n_0,
      I4 => \^object_valid_reg_9\,
      I5 => Q(2),
      O => \pixel_y_reg[7]\(1)
    );
vertical_crosshair1_carry_i_8: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8A89999910200000"
    )
        port map (
      I0 => Q(1),
      I1 => crosshair_y_max1,
      I2 => y_sum(1),
      I3 => y_sum(2),
      I4 => \^object_valid_reg_0\,
      I5 => Q(0),
      O => \pixel_y_reg[7]\(0)
    );
vertical_crosshair1_carry_i_9: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => y_sum(6),
      I1 => \^object_valid_reg_0\,
      I2 => vertical_crosshair1_carry_i_13_n_0,
      O => vertical_crosshair1_carry_i_9_n_0
    );
\x_center[0]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => x_sum(1),
      O => x_center(0)
    );
\x_center[10]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => x_sum(11),
      O => x_center(2)
    );
\x_center[10]_INST_0_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \x_center[6]_INST_0_i_1_n_0\,
      CO(3) => x_sum(11),
      CO(2) => \NLW_x_center[10]_INST_0_i_1_CO_UNCONNECTED\(2),
      CO(1) => \x_center[10]_INST_0_i_1_n_2\,
      CO(0) => \x_center[10]_INST_0_i_1_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 0) => \^x_min_reg[10]_0\(10 downto 8),
      O(3) => \NLW_x_center[10]_INST_0_i_1_O_UNCONNECTED\(3),
      O(2 downto 0) => x_sum(10 downto 8),
      S(3) => '1',
      S(2 downto 0) => \x_center[10]\(2 downto 0)
    );
\x_center[1]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => x_sum(2),
      O => x_center(1)
    );
\x_center[2]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => x_sum(3),
      O => \^object_valid_reg_10\
    );
\x_center[2]_INST_0_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \x_center[2]_INST_0_i_1_n_0\,
      CO(2) => \x_center[2]_INST_0_i_1_n_1\,
      CO(1) => \x_center[2]_INST_0_i_1_n_2\,
      CO(0) => \x_center[2]_INST_0_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^x_min_reg[10]_0\(3 downto 0),
      O(3 downto 1) => x_sum(3 downto 1),
      O(0) => \NLW_x_center[2]_INST_0_i_1_O_UNCONNECTED\(0),
      S(3 downto 0) => \x_center[2]\(3 downto 0)
    );
\x_center[3]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => x_sum(4),
      O => \^object_valid_reg_11\
    );
\x_center[4]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => x_sum(5),
      O => \^object_valid_reg_17\
    );
\x_center[5]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => x_sum(6),
      O => \^object_valid_reg_18\
    );
\x_center[6]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => x_sum(7),
      O => \^object_valid_reg_15\
    );
\x_center[6]_INST_0_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \x_center[2]_INST_0_i_1_n_0\,
      CO(3) => \x_center[6]_INST_0_i_1_n_0\,
      CO(2) => \x_center[6]_INST_0_i_1_n_1\,
      CO(1) => \x_center[6]_INST_0_i_1_n_2\,
      CO(0) => \x_center[6]_INST_0_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^x_min_reg[10]_0\(7 downto 4),
      O(3 downto 0) => x_sum(7 downto 4),
      S(3 downto 0) => \x_center[6]\(3 downto 0)
    );
\x_center[7]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => x_sum(8),
      O => \^object_valid_reg_16\
    );
\x_center[8]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => x_sum(9),
      O => \^object_valid_reg_13\
    );
\x_center[9]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => x_sum(10),
      O => \^object_valid_reg_14\
    );
\x_max_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_max_work_reg[10]_0\(0),
      Q => \^x_max_reg[10]_0\(0),
      R => \x_min[10]_i_1_n_0\
    );
\x_max_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_max_work_reg[10]_0\(10),
      Q => \^x_max_reg[10]_0\(10),
      R => \x_min[10]_i_1_n_0\
    );
\x_max_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_max_work_reg[10]_0\(1),
      Q => \^x_max_reg[10]_0\(1),
      R => \x_min[10]_i_1_n_0\
    );
\x_max_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_max_work_reg[10]_0\(2),
      Q => \^x_max_reg[10]_0\(2),
      R => \x_min[10]_i_1_n_0\
    );
\x_max_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_max_work_reg[10]_0\(3),
      Q => \^x_max_reg[10]_0\(3),
      R => \x_min[10]_i_1_n_0\
    );
\x_max_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_max_work_reg[10]_0\(4),
      Q => \^x_max_reg[10]_0\(4),
      R => \x_min[10]_i_1_n_0\
    );
\x_max_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_max_work_reg[10]_0\(5),
      Q => \^x_max_reg[10]_0\(5),
      R => \x_min[10]_i_1_n_0\
    );
\x_max_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_max_work_reg[10]_0\(6),
      Q => \^x_max_reg[10]_0\(6),
      R => \x_min[10]_i_1_n_0\
    );
\x_max_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_max_work_reg[10]_0\(7),
      Q => \^x_max_reg[10]_0\(7),
      R => \x_min[10]_i_1_n_0\
    );
\x_max_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_max_work_reg[10]_0\(8),
      Q => \^x_max_reg[10]_0\(8),
      R => \x_min[10]_i_1_n_0\
    );
\x_max_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_max_work_reg[10]_0\(9),
      Q => \^x_max_reg[10]_0\(9),
      R => \x_min[10]_i_1_n_0\
    );
x_max_work0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => x_max_work0_carry_n_0,
      CO(2) => x_max_work0_carry_n_1,
      CO(1) => x_max_work0_carry_n_2,
      CO(0) => x_max_work0_carry_n_3,
      CYINIT => '0',
      DI(3 downto 0) => DI(3 downto 0),
      O(3 downto 0) => NLW_x_max_work0_carry_O_UNCONNECTED(3 downto 0),
      S(3) => x_max_work0_carry_i_5_n_0,
      S(2) => x_max_work0_carry_i_6_n_0,
      S(1) => x_max_work0_carry_i_7_n_0,
      S(0) => x_max_work0_carry_i_8_n_0
    );
\x_max_work0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => x_max_work0_carry_n_0,
      CO(3 downto 2) => \NLW_x_max_work0_carry__0_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \x_max_work0_carry__0_n_2\,
      CO(0) => \x_max_work0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => \x_max_work_reg[0]_0\(1 downto 0),
      O(3 downto 0) => \NLW_x_max_work0_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1) => \x_max_work0_carry__0_i_3_n_0\,
      S(0) => \x_max_work0_carry__0_i_4_n_0\
    );
\x_max_work0_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^x_max_work_reg[10]_0\(10),
      I1 => vertical_crosshair0_carry(10),
      O => \x_max_work0_carry__0_i_3_n_0\
    );
\x_max_work0_carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^x_max_work_reg[10]_0\(9),
      I1 => vertical_crosshair0_carry(9),
      I2 => \^x_max_work_reg[10]_0\(8),
      I3 => vertical_crosshair0_carry(8),
      O => \x_max_work0_carry__0_i_4_n_0\
    );
x_max_work0_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^x_max_work_reg[10]_0\(7),
      I1 => vertical_crosshair0_carry(7),
      I2 => \^x_max_work_reg[10]_0\(6),
      I3 => vertical_crosshair0_carry(6),
      O => x_max_work0_carry_i_5_n_0
    );
x_max_work0_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^x_max_work_reg[10]_0\(5),
      I1 => vertical_crosshair0_carry(5),
      I2 => \^x_max_work_reg[10]_0\(4),
      I3 => vertical_crosshair0_carry(4),
      O => x_max_work0_carry_i_6_n_0
    );
x_max_work0_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^x_max_work_reg[10]_0\(3),
      I1 => vertical_crosshair0_carry(3),
      I2 => \^x_max_work_reg[10]_0\(2),
      I3 => vertical_crosshair0_carry(2),
      O => x_max_work0_carry_i_7_n_0
    );
x_max_work0_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^x_max_work_reg[10]_0\(1),
      I1 => vertical_crosshair0_carry(1),
      I2 => \^x_max_work_reg[10]_0\(0),
      I3 => vertical_crosshair0_carry(0),
      O => x_max_work0_carry_i_8_n_0
    );
\x_max_work[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FCF4"
    )
        port map (
      I0 => \^object_found_reg_0\,
      I1 => color_detected,
      I2 => frame_start,
      I3 => \x_max_work0_carry__0_n_2\,
      O => \x_max_work[10]_i_1_n_0\
    );
\x_max_work_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_max_work[10]_i_1_n_0\,
      D => D(0),
      Q => \^x_max_work_reg[10]_0\(0),
      R => x_min_work0
    );
\x_max_work_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_max_work[10]_i_1_n_0\,
      D => D(10),
      Q => \^x_max_work_reg[10]_0\(10),
      R => x_min_work0
    );
\x_max_work_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_max_work[10]_i_1_n_0\,
      D => D(1),
      Q => \^x_max_work_reg[10]_0\(1),
      R => x_min_work0
    );
\x_max_work_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_max_work[10]_i_1_n_0\,
      D => D(2),
      Q => \^x_max_work_reg[10]_0\(2),
      R => x_min_work0
    );
\x_max_work_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_max_work[10]_i_1_n_0\,
      D => D(3),
      Q => \^x_max_work_reg[10]_0\(3),
      R => x_min_work0
    );
\x_max_work_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_max_work[10]_i_1_n_0\,
      D => D(4),
      Q => \^x_max_work_reg[10]_0\(4),
      R => x_min_work0
    );
\x_max_work_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_max_work[10]_i_1_n_0\,
      D => D(5),
      Q => \^x_max_work_reg[10]_0\(5),
      R => x_min_work0
    );
\x_max_work_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_max_work[10]_i_1_n_0\,
      D => D(6),
      Q => \^x_max_work_reg[10]_0\(6),
      R => x_min_work0
    );
\x_max_work_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_max_work[10]_i_1_n_0\,
      D => D(7),
      Q => \^x_max_work_reg[10]_0\(7),
      R => x_min_work0
    );
\x_max_work_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_max_work[10]_i_1_n_0\,
      D => D(8),
      Q => \^x_max_work_reg[10]_0\(8),
      R => x_min_work0
    );
\x_max_work_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_max_work[10]_i_1_n_0\,
      D => D(9),
      Q => \^x_max_work_reg[10]_0\(9),
      R => x_min_work0
    );
\x_min[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F77"
    )
        port map (
      I0 => tracker_en,
      I1 => rst_n,
      I2 => \^object_found_reg_0\,
      I3 => frame_end_d,
      O => \x_min[10]_i_1_n_0\
    );
\x_min_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_min_work_reg[10]_0\(0),
      Q => \^x_min_reg[10]_0\(0),
      R => \x_min[10]_i_1_n_0\
    );
\x_min_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_min_work_reg[10]_0\(10),
      Q => \^x_min_reg[10]_0\(10),
      R => \x_min[10]_i_1_n_0\
    );
\x_min_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_min_work_reg[10]_0\(1),
      Q => \^x_min_reg[10]_0\(1),
      R => \x_min[10]_i_1_n_0\
    );
\x_min_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_min_work_reg[10]_0\(2),
      Q => \^x_min_reg[10]_0\(2),
      R => \x_min[10]_i_1_n_0\
    );
\x_min_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_min_work_reg[10]_0\(3),
      Q => \^x_min_reg[10]_0\(3),
      R => \x_min[10]_i_1_n_0\
    );
\x_min_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_min_work_reg[10]_0\(4),
      Q => \^x_min_reg[10]_0\(4),
      R => \x_min[10]_i_1_n_0\
    );
\x_min_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_min_work_reg[10]_0\(5),
      Q => \^x_min_reg[10]_0\(5),
      R => \x_min[10]_i_1_n_0\
    );
\x_min_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_min_work_reg[10]_0\(6),
      Q => \^x_min_reg[10]_0\(6),
      R => \x_min[10]_i_1_n_0\
    );
\x_min_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_min_work_reg[10]_0\(7),
      Q => \^x_min_reg[10]_0\(7),
      R => \x_min[10]_i_1_n_0\
    );
\x_min_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_min_work_reg[10]_0\(8),
      Q => \^x_min_reg[10]_0\(8),
      R => \x_min[10]_i_1_n_0\
    );
\x_min_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^x_min_work_reg[10]_0\(9),
      Q => \^x_min_reg[10]_0\(9),
      R => \x_min[10]_i_1_n_0\
    );
x_min_work0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => x_min_work0_carry_n_0,
      CO(2) => x_min_work0_carry_n_1,
      CO(1) => x_min_work0_carry_n_2,
      CO(0) => x_min_work0_carry_n_3,
      CYINIT => '0',
      DI(3) => x_min_work0_carry_i_1_n_0,
      DI(2) => x_min_work0_carry_i_2_n_0,
      DI(1) => x_min_work0_carry_i_3_n_0,
      DI(0) => x_min_work0_carry_i_4_n_0,
      O(3 downto 0) => NLW_x_min_work0_carry_O_UNCONNECTED(3 downto 0),
      S(3 downto 0) => S(3 downto 0)
    );
\x_min_work0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => x_min_work0_carry_n_0,
      CO(3 downto 2) => \NLW_x_min_work0_carry__0_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \x_min_work0_carry__0_n_2\,
      CO(0) => \x_min_work0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \x_min_work0_carry__0_i_1_n_0\,
      DI(0) => \x_min_work0_carry__0_i_2_n_0\,
      O(3 downto 0) => \NLW_x_min_work0_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1 downto 0) => \x_min_work_reg[0]_0\(1 downto 0)
    );
\x_min_work0_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^x_min_work_reg[10]_0\(10),
      I1 => vertical_crosshair0_carry(10),
      O => \x_min_work0_carry__0_i_1_n_0\
    );
\x_min_work0_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^x_min_work_reg[10]_0\(8),
      I1 => vertical_crosshair0_carry(8),
      I2 => vertical_crosshair0_carry(9),
      I3 => \^x_min_work_reg[10]_0\(9),
      O => \x_min_work0_carry__0_i_2_n_0\
    );
x_min_work0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^x_min_work_reg[10]_0\(6),
      I1 => vertical_crosshair0_carry(6),
      I2 => vertical_crosshair0_carry(7),
      I3 => \^x_min_work_reg[10]_0\(7),
      O => x_min_work0_carry_i_1_n_0
    );
x_min_work0_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^x_min_work_reg[10]_0\(4),
      I1 => vertical_crosshair0_carry(4),
      I2 => vertical_crosshair0_carry(5),
      I3 => \^x_min_work_reg[10]_0\(5),
      O => x_min_work0_carry_i_2_n_0
    );
x_min_work0_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^x_min_work_reg[10]_0\(2),
      I1 => vertical_crosshair0_carry(2),
      I2 => vertical_crosshair0_carry(3),
      I3 => \^x_min_work_reg[10]_0\(3),
      O => x_min_work0_carry_i_3_n_0
    );
x_min_work0_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^x_min_work_reg[10]_0\(0),
      I1 => vertical_crosshair0_carry(0),
      I2 => vertical_crosshair0_carry(1),
      I3 => \^x_min_work_reg[10]_0\(1),
      O => x_min_work0_carry_i_4_n_0
    );
\x_min_work[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => rst_n,
      I1 => tracker_en,
      O => x_min_work0
    );
\x_min_work[10]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FCF4"
    )
        port map (
      I0 => \^object_found_reg_0\,
      I1 => color_detected,
      I2 => frame_start,
      I3 => \x_min_work0_carry__0_n_2\,
      O => \x_min_work[10]_i_2_n_0\
    );
\x_min_work_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_min_work[10]_i_2_n_0\,
      D => D(0),
      Q => \^x_min_work_reg[10]_0\(0),
      R => x_min_work0
    );
\x_min_work_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_min_work[10]_i_2_n_0\,
      D => D(10),
      Q => \^x_min_work_reg[10]_0\(10),
      R => x_min_work0
    );
\x_min_work_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_min_work[10]_i_2_n_0\,
      D => D(1),
      Q => \^x_min_work_reg[10]_0\(1),
      R => x_min_work0
    );
\x_min_work_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_min_work[10]_i_2_n_0\,
      D => D(2),
      Q => \^x_min_work_reg[10]_0\(2),
      R => x_min_work0
    );
\x_min_work_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_min_work[10]_i_2_n_0\,
      D => D(3),
      Q => \^x_min_work_reg[10]_0\(3),
      R => x_min_work0
    );
\x_min_work_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_min_work[10]_i_2_n_0\,
      D => D(4),
      Q => \^x_min_work_reg[10]_0\(4),
      R => x_min_work0
    );
\x_min_work_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_min_work[10]_i_2_n_0\,
      D => D(5),
      Q => \^x_min_work_reg[10]_0\(5),
      R => x_min_work0
    );
\x_min_work_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_min_work[10]_i_2_n_0\,
      D => D(6),
      Q => \^x_min_work_reg[10]_0\(6),
      R => x_min_work0
    );
\x_min_work_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_min_work[10]_i_2_n_0\,
      D => D(7),
      Q => \^x_min_work_reg[10]_0\(7),
      R => x_min_work0
    );
\x_min_work_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_min_work[10]_i_2_n_0\,
      D => D(8),
      Q => \^x_min_work_reg[10]_0\(8),
      R => x_min_work0
    );
\x_min_work_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \x_min_work[10]_i_2_n_0\,
      D => D(9),
      Q => \^x_min_work_reg[10]_0\(9),
      R => x_min_work0
    );
\y_center[0]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => y_sum(1),
      O => \^y_center\(0)
    );
\y_center[1]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => y_sum(2),
      O => \^y_center\(1)
    );
\y_center[2]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => y_sum(3),
      O => \^object_valid_reg_8\
    );
\y_center[2]_INST_0_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \y_center[2]_INST_0_i_1_n_0\,
      CO(2) => \y_center[2]_INST_0_i_1_n_1\,
      CO(1) => \y_center[2]_INST_0_i_1_n_2\,
      CO(0) => \y_center[2]_INST_0_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^y_min_reg[9]_1\(3 downto 0),
      O(3 downto 1) => y_sum(3 downto 1),
      O(0) => \NLW_y_center[2]_INST_0_i_1_O_UNCONNECTED\(0),
      S(3 downto 0) => \y_center[2]\(3 downto 0)
    );
\y_center[3]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => y_sum(4),
      O => \^object_valid_reg_9\
    );
\y_center[4]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => y_sum(5),
      O => \^object_valid_reg_6\
    );
\y_center[5]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => y_sum(6),
      O => \^object_valid_reg_7\
    );
\y_center[6]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => y_sum(7),
      O => \^object_valid_reg_4\
    );
\y_center[6]_INST_0_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \y_center[2]_INST_0_i_1_n_0\,
      CO(3) => \y_center[6]_INST_0_i_1_n_0\,
      CO(2) => \y_center[6]_INST_0_i_1_n_1\,
      CO(1) => \y_center[6]_INST_0_i_1_n_2\,
      CO(0) => \y_center[6]_INST_0_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^y_min_reg[9]_1\(7 downto 4),
      O(3 downto 0) => y_sum(7 downto 4),
      S(3 downto 0) => \y_center[6]\(3 downto 0)
    );
\y_center[7]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => y_sum(8),
      O => \^object_valid_reg_5\
    );
\y_center[8]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => y_sum(9),
      O => \^object_valid_reg_2\
    );
\y_center[9]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^object_valid_reg_0\,
      I1 => y_sum(10),
      O => \^object_valid_reg_3\
    );
\y_center[9]_INST_0_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \y_center[6]_INST_0_i_1_n_0\,
      CO(3) => \NLW_y_center[9]_INST_0_i_1_CO_UNCONNECTED\(3),
      CO(2) => y_sum(10),
      CO(1) => \NLW_y_center[9]_INST_0_i_1_CO_UNCONNECTED\(1),
      CO(0) => \y_center[9]_INST_0_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => \^y_min_reg[9]_1\(9 downto 8),
      O(3 downto 2) => \NLW_y_center[9]_INST_0_i_1_O_UNCONNECTED\(3 downto 2),
      O(1 downto 0) => y_sum(9 downto 8),
      S(3 downto 2) => B"01",
      S(1 downto 0) => \y_center[9]\(1 downto 0)
    );
\y_max_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_max_work_reg[9]_0\(0),
      Q => \^y_max_reg[9]_1\(0),
      R => \x_min[10]_i_1_n_0\
    );
\y_max_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_max_work_reg[9]_0\(1),
      Q => \^y_max_reg[9]_1\(1),
      R => \x_min[10]_i_1_n_0\
    );
\y_max_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_max_work_reg[9]_0\(2),
      Q => \^y_max_reg[9]_1\(2),
      R => \x_min[10]_i_1_n_0\
    );
\y_max_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_max_work_reg[9]_0\(3),
      Q => \^y_max_reg[9]_1\(3),
      R => \x_min[10]_i_1_n_0\
    );
\y_max_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_max_work_reg[9]_0\(4),
      Q => \^y_max_reg[9]_1\(4),
      R => \x_min[10]_i_1_n_0\
    );
\y_max_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_max_work_reg[9]_0\(5),
      Q => \^y_max_reg[9]_1\(5),
      R => \x_min[10]_i_1_n_0\
    );
\y_max_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_max_work_reg[9]_0\(6),
      Q => \^y_max_reg[9]_1\(6),
      R => \x_min[10]_i_1_n_0\
    );
\y_max_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_max_work_reg[9]_0\(7),
      Q => \^y_max_reg[9]_1\(7),
      R => \x_min[10]_i_1_n_0\
    );
\y_max_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_max_work_reg[9]_0\(8),
      Q => \^y_max_reg[9]_1\(8),
      R => \x_min[10]_i_1_n_0\
    );
\y_max_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_max_work_reg[9]_0\(9),
      Q => \^y_max_reg[9]_1\(9),
      R => \x_min[10]_i_1_n_0\
    );
y_max_work0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => y_max_work0_carry_n_0,
      CO(2) => y_max_work0_carry_n_1,
      CO(1) => y_max_work0_carry_n_2,
      CO(0) => y_max_work0_carry_n_3,
      CYINIT => '0',
      DI(3 downto 0) => \y_max_work0_carry__0_0\(3 downto 0),
      O(3 downto 0) => NLW_y_max_work0_carry_O_UNCONNECTED(3 downto 0),
      S(3) => y_max_work0_carry_i_5_n_0,
      S(2) => y_max_work0_carry_i_6_n_0,
      S(1) => y_max_work0_carry_i_7_n_0,
      S(0) => y_max_work0_carry_i_8_n_0
    );
\y_max_work0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => y_max_work0_carry_n_0,
      CO(3 downto 1) => \NLW_y_max_work0_carry__0_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \y_max_work0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \y_max_work_reg[0]_0\(0),
      O(3 downto 0) => \NLW_y_max_work0_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 1) => B"000",
      S(0) => \y_max_work0_carry__0_i_2_n_0\
    );
\y_max_work0_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^y_max_work_reg[9]_0\(9),
      I1 => Q(9),
      I2 => \^y_max_work_reg[9]_0\(8),
      I3 => Q(8),
      O => \y_max_work0_carry__0_i_2_n_0\
    );
y_max_work0_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^y_max_work_reg[9]_0\(7),
      I1 => Q(7),
      I2 => \^y_max_work_reg[9]_0\(6),
      I3 => Q(6),
      O => y_max_work0_carry_i_5_n_0
    );
y_max_work0_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^y_max_work_reg[9]_0\(5),
      I1 => Q(5),
      I2 => \^y_max_work_reg[9]_0\(4),
      I3 => Q(4),
      O => y_max_work0_carry_i_6_n_0
    );
y_max_work0_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^y_max_work_reg[9]_0\(3),
      I1 => Q(3),
      I2 => \^y_max_work_reg[9]_0\(2),
      I3 => Q(2),
      O => y_max_work0_carry_i_7_n_0
    );
y_max_work0_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^y_max_work_reg[9]_0\(1),
      I1 => Q(1),
      I2 => \^y_max_work_reg[9]_0\(0),
      I3 => Q(0),
      O => y_max_work0_carry_i_8_n_0
    );
\y_max_work[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FCF4"
    )
        port map (
      I0 => \^object_found_reg_0\,
      I1 => color_detected,
      I2 => frame_start,
      I3 => \y_max_work0_carry__0_n_3\,
      O => \y_max_work[9]_i_1_n_0\
    );
\y_max_work_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_max_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(0),
      Q => \^y_max_work_reg[9]_0\(0),
      R => x_min_work0
    );
\y_max_work_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_max_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(1),
      Q => \^y_max_work_reg[9]_0\(1),
      R => x_min_work0
    );
\y_max_work_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_max_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(2),
      Q => \^y_max_work_reg[9]_0\(2),
      R => x_min_work0
    );
\y_max_work_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_max_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(3),
      Q => \^y_max_work_reg[9]_0\(3),
      R => x_min_work0
    );
\y_max_work_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_max_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(4),
      Q => \^y_max_work_reg[9]_0\(4),
      R => x_min_work0
    );
\y_max_work_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_max_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(5),
      Q => \^y_max_work_reg[9]_0\(5),
      R => x_min_work0
    );
\y_max_work_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_max_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(6),
      Q => \^y_max_work_reg[9]_0\(6),
      R => x_min_work0
    );
\y_max_work_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_max_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(7),
      Q => \^y_max_work_reg[9]_0\(7),
      R => x_min_work0
    );
\y_max_work_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_max_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(8),
      Q => \^y_max_work_reg[9]_0\(8),
      R => x_min_work0
    );
\y_max_work_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_max_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(9),
      Q => \^y_max_work_reg[9]_0\(9),
      R => x_min_work0
    );
\y_min_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_min_work_reg[9]_0\(0),
      Q => \^y_min_reg[9]_1\(0),
      R => \x_min[10]_i_1_n_0\
    );
\y_min_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_min_work_reg[9]_0\(1),
      Q => \^y_min_reg[9]_1\(1),
      R => \x_min[10]_i_1_n_0\
    );
\y_min_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_min_work_reg[9]_0\(2),
      Q => \^y_min_reg[9]_1\(2),
      R => \x_min[10]_i_1_n_0\
    );
\y_min_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_min_work_reg[9]_0\(3),
      Q => \^y_min_reg[9]_1\(3),
      R => \x_min[10]_i_1_n_0\
    );
\y_min_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_min_work_reg[9]_0\(4),
      Q => \^y_min_reg[9]_1\(4),
      R => \x_min[10]_i_1_n_0\
    );
\y_min_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_min_work_reg[9]_0\(5),
      Q => \^y_min_reg[9]_1\(5),
      R => \x_min[10]_i_1_n_0\
    );
\y_min_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_min_work_reg[9]_0\(6),
      Q => \^y_min_reg[9]_1\(6),
      R => \x_min[10]_i_1_n_0\
    );
\y_min_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_min_work_reg[9]_0\(7),
      Q => \^y_min_reg[9]_1\(7),
      R => \x_min[10]_i_1_n_0\
    );
\y_min_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_min_work_reg[9]_0\(8),
      Q => \^y_min_reg[9]_1\(8),
      R => \x_min[10]_i_1_n_0\
    );
\y_min_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end_d,
      D => \^y_min_work_reg[9]_0\(9),
      Q => \^y_min_reg[9]_1\(9),
      R => \x_min[10]_i_1_n_0\
    );
y_min_work0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => y_min_work0_carry_n_0,
      CO(2) => y_min_work0_carry_n_1,
      CO(1) => y_min_work0_carry_n_2,
      CO(0) => y_min_work0_carry_n_3,
      CYINIT => '0',
      DI(3) => y_min_work0_carry_i_1_n_0,
      DI(2) => y_min_work0_carry_i_2_n_0,
      DI(1) => y_min_work0_carry_i_3_n_0,
      DI(0) => y_min_work0_carry_i_4_n_0,
      O(3 downto 0) => NLW_y_min_work0_carry_O_UNCONNECTED(3 downto 0),
      S(3 downto 0) => \y_min_work0_carry__0_0\(3 downto 0)
    );
\y_min_work0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => y_min_work0_carry_n_0,
      CO(3 downto 1) => \NLW_y_min_work0_carry__0_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \y_min_work0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \y_min_work0_carry__0_i_1_n_0\,
      O(3 downto 0) => \NLW_y_min_work0_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 1) => B"000",
      S(0) => \y_min_work_reg[0]_0\(0)
    );
\y_min_work0_carry__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^y_min_work_reg[9]_0\(8),
      I1 => Q(8),
      I2 => Q(9),
      I3 => \^y_min_work_reg[9]_0\(9),
      O => \y_min_work0_carry__0_i_1_n_0\
    );
y_min_work0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^y_min_work_reg[9]_0\(6),
      I1 => Q(6),
      I2 => Q(7),
      I3 => \^y_min_work_reg[9]_0\(7),
      O => y_min_work0_carry_i_1_n_0
    );
y_min_work0_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^y_min_work_reg[9]_0\(4),
      I1 => Q(4),
      I2 => Q(5),
      I3 => \^y_min_work_reg[9]_0\(5),
      O => y_min_work0_carry_i_2_n_0
    );
y_min_work0_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^y_min_work_reg[9]_0\(2),
      I1 => Q(2),
      I2 => Q(3),
      I3 => \^y_min_work_reg[9]_0\(3),
      O => y_min_work0_carry_i_3_n_0
    );
y_min_work0_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^y_min_work_reg[9]_0\(0),
      I1 => Q(0),
      I2 => Q(1),
      I3 => \^y_min_work_reg[9]_0\(1),
      O => y_min_work0_carry_i_4_n_0
    );
\y_min_work[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FCF4"
    )
        port map (
      I0 => \^object_found_reg_0\,
      I1 => color_detected,
      I2 => frame_start,
      I3 => \y_min_work0_carry__0_n_3\,
      O => \y_min_work[9]_i_1_n_0\
    );
\y_min_work_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_min_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(0),
      Q => \^y_min_work_reg[9]_0\(0),
      R => x_min_work0
    );
\y_min_work_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_min_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(1),
      Q => \^y_min_work_reg[9]_0\(1),
      R => x_min_work0
    );
\y_min_work_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_min_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(2),
      Q => \^y_min_work_reg[9]_0\(2),
      R => x_min_work0
    );
\y_min_work_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_min_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(3),
      Q => \^y_min_work_reg[9]_0\(3),
      R => x_min_work0
    );
\y_min_work_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_min_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(4),
      Q => \^y_min_work_reg[9]_0\(4),
      R => x_min_work0
    );
\y_min_work_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_min_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(5),
      Q => \^y_min_work_reg[9]_0\(5),
      R => x_min_work0
    );
\y_min_work_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_min_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(6),
      Q => \^y_min_work_reg[9]_0\(6),
      R => x_min_work0
    );
\y_min_work_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_min_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(7),
      Q => \^y_min_work_reg[9]_0\(7),
      R => x_min_work0
    );
\y_min_work_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_min_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(8),
      Q => \^y_min_work_reg[9]_0\(8),
      R => x_min_work0
    );
\y_min_work_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \y_min_work[9]_i_1_n_0\,
      D => \y_min_work_reg[9]_1\(9),
      Q => \^y_min_work_reg[9]_0\(9),
      R => x_min_work0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity object_tracker_system_object_tracker_top_0_0_color_detector is
  port (
    \pixel_y_reg[9]\ : out STD_LOGIC_VECTOR ( 9 downto 0 );
    color_detected : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 10 downto 0 );
    \x_min_work[10]_i_6_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_min_work[10]_i_6_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_min_work[10]_i_6_2\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_min_work[10]_i_6_3\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_min_work[10]_i_6_4\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_min_work[10]_i_6_5\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_min_work[10]_i_4_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_min_work[10]_i_4_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_min_work[10]_i_4_2\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_min_work[10]_i_4_3\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_min_work[10]_i_4_4\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_min_work[10]_i_4_5\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 9 downto 0 );
    \x_min_work_reg[10]\ : in STD_LOGIC_VECTOR ( 10 downto 0 );
    \y_min_work_reg[0]\ : in STD_LOGIC;
    pixel_x0 : in STD_LOGIC;
    tracker_en : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of object_tracker_system_object_tracker_top_0_0_color_detector : entity is "color_detector";
end object_tracker_system_object_tracker_top_0_0_color_detector;

architecture STRUCTURE of object_tracker_system_object_tracker_top_0_0_color_detector is
  signal \blue_match0__3_carry_n_0\ : STD_LOGIC;
  signal \blue_match0__3_carry_n_1\ : STD_LOGIC;
  signal \blue_match0__3_carry_n_2\ : STD_LOGIC;
  signal \blue_match0__3_carry_n_3\ : STD_LOGIC;
  signal blue_match0_carry_n_0 : STD_LOGIC;
  signal blue_match0_carry_n_1 : STD_LOGIC;
  signal blue_match0_carry_n_2 : STD_LOGIC;
  signal blue_match0_carry_n_3 : STD_LOGIC;
  signal \^color_detected\ : STD_LOGIC;
  signal \green_match0__3_carry_n_0\ : STD_LOGIC;
  signal \green_match0__3_carry_n_1\ : STD_LOGIC;
  signal \green_match0__3_carry_n_2\ : STD_LOGIC;
  signal \green_match0__3_carry_n_3\ : STD_LOGIC;
  signal green_match0_carry_n_0 : STD_LOGIC;
  signal green_match0_carry_n_1 : STD_LOGIC;
  signal green_match0_carry_n_2 : STD_LOGIC;
  signal green_match0_carry_n_3 : STD_LOGIC;
  signal \red_match0__3_carry_n_0\ : STD_LOGIC;
  signal \red_match0__3_carry_n_1\ : STD_LOGIC;
  signal \red_match0__3_carry_n_2\ : STD_LOGIC;
  signal \red_match0__3_carry_n_3\ : STD_LOGIC;
  signal red_match0_carry_n_0 : STD_LOGIC;
  signal red_match0_carry_n_1 : STD_LOGIC;
  signal red_match0_carry_n_2 : STD_LOGIC;
  signal red_match0_carry_n_3 : STD_LOGIC;
  signal \x_min_work[10]_i_6_n_0\ : STD_LOGIC;
  signal \NLW_blue_match0__3_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_blue_match0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_green_match0__3_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_green_match0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_red_match0__3_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_red_match0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of \blue_match0__3_carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of blue_match0_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \green_match0__3_carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of green_match0_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \red_match0__3_carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of red_match0_carry : label is 11;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \x_min_work[0]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \x_min_work[1]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \x_min_work[2]_i_1\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \x_min_work[3]_i_1\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \x_min_work[4]_i_1\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \x_min_work[5]_i_1\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \x_min_work[6]_i_1\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \x_min_work[7]_i_1\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \x_min_work[8]_i_1\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \x_min_work[9]_i_1\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \y_min_work[0]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \y_min_work[1]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \y_min_work[2]_i_1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \y_min_work[3]_i_1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \y_min_work[4]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \y_min_work[5]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \y_min_work[6]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \y_min_work[7]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \y_min_work[8]_i_1\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \y_min_work[9]_i_2\ : label is "soft_lutpair37";
begin
  color_detected <= \^color_detected\;
\blue_match0__3_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \blue_match0__3_carry_n_0\,
      CO(2) => \blue_match0__3_carry_n_1\,
      CO(1) => \blue_match0__3_carry_n_2\,
      CO(0) => \blue_match0__3_carry_n_3\,
      CYINIT => '1',
      DI(3 downto 0) => \x_min_work[10]_i_4_2\(3 downto 0),
      O(3 downto 0) => \NLW_blue_match0__3_carry_O_UNCONNECTED\(3 downto 0),
      S(3 downto 0) => \x_min_work[10]_i_4_3\(3 downto 0)
    );
blue_match0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => blue_match0_carry_n_0,
      CO(2) => blue_match0_carry_n_1,
      CO(1) => blue_match0_carry_n_2,
      CO(0) => blue_match0_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => \x_min_work[10]_i_6_0\(3 downto 0),
      O(3 downto 0) => NLW_blue_match0_carry_O_UNCONNECTED(3 downto 0),
      S(3 downto 0) => \x_min_work[10]_i_6_1\(3 downto 0)
    );
\green_match0__3_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \green_match0__3_carry_n_0\,
      CO(2) => \green_match0__3_carry_n_1\,
      CO(1) => \green_match0__3_carry_n_2\,
      CO(0) => \green_match0__3_carry_n_3\,
      CYINIT => '1',
      DI(3 downto 0) => \x_min_work[10]_i_4_0\(3 downto 0),
      O(3 downto 0) => \NLW_green_match0__3_carry_O_UNCONNECTED\(3 downto 0),
      S(3 downto 0) => \x_min_work[10]_i_4_1\(3 downto 0)
    );
green_match0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => green_match0_carry_n_0,
      CO(2) => green_match0_carry_n_1,
      CO(1) => green_match0_carry_n_2,
      CO(0) => green_match0_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => \x_min_work[10]_i_6_2\(3 downto 0),
      O(3 downto 0) => NLW_green_match0_carry_O_UNCONNECTED(3 downto 0),
      S(3 downto 0) => \x_min_work[10]_i_6_3\(3 downto 0)
    );
\red_match0__3_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \red_match0__3_carry_n_0\,
      CO(2) => \red_match0__3_carry_n_1\,
      CO(1) => \red_match0__3_carry_n_2\,
      CO(0) => \red_match0__3_carry_n_3\,
      CYINIT => '1',
      DI(3 downto 0) => \x_min_work[10]_i_4_4\(3 downto 0),
      O(3 downto 0) => \NLW_red_match0__3_carry_O_UNCONNECTED\(3 downto 0),
      S(3 downto 0) => \x_min_work[10]_i_4_5\(3 downto 0)
    );
red_match0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => red_match0_carry_n_0,
      CO(2) => red_match0_carry_n_1,
      CO(1) => red_match0_carry_n_2,
      CO(0) => red_match0_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => \x_min_work[10]_i_6_4\(3 downto 0),
      O(3 downto 0) => NLW_red_match0_carry_O_UNCONNECTED(3 downto 0),
      S(3 downto 0) => \x_min_work[10]_i_6_5\(3 downto 0)
    );
\x_min_work[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => \x_min_work_reg[10]\(0),
      O => D(0)
    );
\x_min_work[10]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => \x_min_work_reg[10]\(10),
      O => D(10)
    );
\x_min_work[10]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000800000000000"
    )
        port map (
      I0 => \green_match0__3_carry_n_0\,
      I1 => \blue_match0__3_carry_n_0\,
      I2 => \red_match0__3_carry_n_0\,
      I3 => \x_min_work[10]_i_6_n_0\,
      I4 => \y_min_work_reg[0]\,
      I5 => pixel_x0,
      O => \^color_detected\
    );
\x_min_work[10]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => tracker_en,
      I1 => blue_match0_carry_n_0,
      I2 => green_match0_carry_n_0,
      I3 => red_match0_carry_n_0,
      O => \x_min_work[10]_i_6_n_0\
    );
\x_min_work[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => \x_min_work_reg[10]\(1),
      O => D(1)
    );
\x_min_work[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => \x_min_work_reg[10]\(2),
      O => D(2)
    );
\x_min_work[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => \x_min_work_reg[10]\(3),
      O => D(3)
    );
\x_min_work[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => \x_min_work_reg[10]\(4),
      O => D(4)
    );
\x_min_work[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => \x_min_work_reg[10]\(5),
      O => D(5)
    );
\x_min_work[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => \x_min_work_reg[10]\(6),
      O => D(6)
    );
\x_min_work[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => \x_min_work_reg[10]\(7),
      O => D(7)
    );
\x_min_work[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => \x_min_work_reg[10]\(8),
      O => D(8)
    );
\x_min_work[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => \x_min_work_reg[10]\(9),
      O => D(9)
    );
\y_min_work[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => Q(0),
      O => \pixel_y_reg[9]\(0)
    );
\y_min_work[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => Q(1),
      O => \pixel_y_reg[9]\(1)
    );
\y_min_work[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => Q(2),
      O => \pixel_y_reg[9]\(2)
    );
\y_min_work[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => Q(3),
      O => \pixel_y_reg[9]\(3)
    );
\y_min_work[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => Q(4),
      O => \pixel_y_reg[9]\(4)
    );
\y_min_work[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => Q(5),
      O => \pixel_y_reg[9]\(5)
    );
\y_min_work[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => Q(6),
      O => \pixel_y_reg[9]\(6)
    );
\y_min_work[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => Q(7),
      O => \pixel_y_reg[9]\(7)
    );
\y_min_work[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => Q(8),
      O => \pixel_y_reg[9]\(8)
    );
\y_min_work[9]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^color_detected\,
      I1 => Q(9),
      O => \pixel_y_reg[9]\(9)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity object_tracker_system_object_tracker_top_0_0_object_center_calculator is
  port (
    \y_min_reg[3]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \y_min_reg[7]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \y_min_reg[9]\ : out STD_LOGIC_VECTOR ( 1 downto 0 );
    \x_min_reg[3]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_min_reg[7]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \x_min_reg[10]\ : out STD_LOGIC_VECTOR ( 2 downto 0 );
    \y_center[9]_INST_0_i_1\ : in STD_LOGIC_VECTOR ( 9 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 9 downto 0 );
    \x_center[10]_INST_0_i_1\ : in STD_LOGIC_VECTOR ( 10 downto 0 );
    \x_center[10]_INST_0_i_1_0\ : in STD_LOGIC_VECTOR ( 10 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of object_tracker_system_object_tracker_top_0_0_object_center_calculator : entity is "object_center_calculator";
end object_tracker_system_object_tracker_top_0_0_object_center_calculator;

architecture STRUCTURE of object_tracker_system_object_tracker_top_0_0_object_center_calculator is
begin
\x_center[10]_INST_0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \x_center[10]_INST_0_i_1\(10),
      I1 => \x_center[10]_INST_0_i_1_0\(10),
      O => \x_min_reg[10]\(2)
    );
\x_center[10]_INST_0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \x_center[10]_INST_0_i_1\(9),
      I1 => \x_center[10]_INST_0_i_1_0\(9),
      O => \x_min_reg[10]\(1)
    );
\x_center[10]_INST_0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \x_center[10]_INST_0_i_1\(8),
      I1 => \x_center[10]_INST_0_i_1_0\(8),
      O => \x_min_reg[10]\(0)
    );
\x_center[2]_INST_0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \x_center[10]_INST_0_i_1\(3),
      I1 => \x_center[10]_INST_0_i_1_0\(3),
      O => \x_min_reg[3]\(3)
    );
\x_center[2]_INST_0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \x_center[10]_INST_0_i_1\(2),
      I1 => \x_center[10]_INST_0_i_1_0\(2),
      O => \x_min_reg[3]\(2)
    );
\x_center[2]_INST_0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \x_center[10]_INST_0_i_1\(1),
      I1 => \x_center[10]_INST_0_i_1_0\(1),
      O => \x_min_reg[3]\(1)
    );
\x_center[2]_INST_0_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \x_center[10]_INST_0_i_1\(0),
      I1 => \x_center[10]_INST_0_i_1_0\(0),
      O => \x_min_reg[3]\(0)
    );
\x_center[6]_INST_0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \x_center[10]_INST_0_i_1\(7),
      I1 => \x_center[10]_INST_0_i_1_0\(7),
      O => \x_min_reg[7]\(3)
    );
\x_center[6]_INST_0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \x_center[10]_INST_0_i_1\(6),
      I1 => \x_center[10]_INST_0_i_1_0\(6),
      O => \x_min_reg[7]\(2)
    );
\x_center[6]_INST_0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \x_center[10]_INST_0_i_1\(5),
      I1 => \x_center[10]_INST_0_i_1_0\(5),
      O => \x_min_reg[7]\(1)
    );
\x_center[6]_INST_0_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \x_center[10]_INST_0_i_1\(4),
      I1 => \x_center[10]_INST_0_i_1_0\(4),
      O => \x_min_reg[7]\(0)
    );
\y_center[2]_INST_0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \y_center[9]_INST_0_i_1\(3),
      I1 => Q(3),
      O => \y_min_reg[3]\(3)
    );
\y_center[2]_INST_0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \y_center[9]_INST_0_i_1\(2),
      I1 => Q(2),
      O => \y_min_reg[3]\(2)
    );
\y_center[2]_INST_0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \y_center[9]_INST_0_i_1\(1),
      I1 => Q(1),
      O => \y_min_reg[3]\(1)
    );
\y_center[2]_INST_0_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \y_center[9]_INST_0_i_1\(0),
      I1 => Q(0),
      O => \y_min_reg[3]\(0)
    );
\y_center[6]_INST_0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \y_center[9]_INST_0_i_1\(7),
      I1 => Q(7),
      O => \y_min_reg[7]\(3)
    );
\y_center[6]_INST_0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \y_center[9]_INST_0_i_1\(6),
      I1 => Q(6),
      O => \y_min_reg[7]\(2)
    );
\y_center[6]_INST_0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \y_center[9]_INST_0_i_1\(5),
      I1 => Q(5),
      O => \y_min_reg[7]\(1)
    );
\y_center[6]_INST_0_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \y_center[9]_INST_0_i_1\(4),
      I1 => Q(4),
      O => \y_min_reg[7]\(0)
    );
\y_center[9]_INST_0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \y_center[9]_INST_0_i_1\(9),
      I1 => Q(9),
      O => \y_min_reg[9]\(1)
    );
\y_center[9]_INST_0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \y_center[9]_INST_0_i_1\(8),
      I1 => Q(8),
      O => \y_min_reg[9]\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity object_tracker_system_object_tracker_top_0_0_pixel_coordinate_generator is
  port (
    object_found_reg : out STD_LOGIC;
    frame_start : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 10 downto 0 );
    pixel_x0 : out STD_LOGIC;
    vsync_in_0 : out STD_LOGIC;
    frame_end : out STD_LOGIC;
    \pixel_y_reg[9]_0\ : out STD_LOGIC_VECTOR ( 9 downto 0 );
    S : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \pixel_x_reg[10]_0\ : out STD_LOGIC_VECTOR ( 1 downto 0 );
    DI : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \pixel_x_reg[10]_1\ : out STD_LOGIC_VECTOR ( 1 downto 0 );
    \pixel_y_reg[7]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \pixel_y_reg[9]_1\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \pixel_y_reg[6]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \pixel_y_reg[8]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \pixel_x_reg[6]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \pixel_x_reg[10]_2\ : out STD_LOGIC_VECTOR ( 1 downto 0 );
    \pixel_x_reg[6]_1\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \pixel_x_reg[6]_2\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \pixel_x_reg[10]_3\ : out STD_LOGIC_VECTOR ( 1 downto 0 );
    \pixel_x_reg[8]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \pixel_y_reg[6]_1\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \pixel_y_reg[8]_1\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \pixel_y_reg[6]_2\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \pixel_y_reg[6]_3\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \pixel_y_reg[8]_2\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \pixel_y_reg[8]_3\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \pixel_y_reg[7]_1\ : out STD_LOGIC_VECTOR ( 2 downto 0 );
    \pixel_x_reg[7]_0\ : out STD_LOGIC_VECTOR ( 2 downto 0 );
    tracker_en_0 : out STD_LOGIC;
    rst_n_0 : out STD_LOGIC;
    pixel_clk : in STD_LOGIC;
    object_found_reg_0 : in STD_LOGIC;
    color_detected : in STD_LOGIC;
    tracker_en : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    de_in : in STD_LOGIC;
    vsync_in : in STD_LOGIC;
    \x_min_work0_carry__0\ : in STD_LOGIC_VECTOR ( 10 downto 0 );
    \x_max_work0_carry__0\ : in STD_LOGIC_VECTOR ( 10 downto 0 );
    \y_min_work0_carry__0\ : in STD_LOGIC_VECTOR ( 9 downto 0 );
    \y_max_work0_carry__0\ : in STD_LOGIC_VECTOR ( 9 downto 0 );
    \top_edge1_carry__0\ : in STD_LOGIC_VECTOR ( 10 downto 0 );
    \top_edge1__6_carry__0\ : in STD_LOGIC_VECTOR ( 10 downto 0 );
    \left_edge1_carry__0\ : in STD_LOGIC_VECTOR ( 9 downto 0 );
    \left_edge1__4_carry__0\ : in STD_LOGIC_VECTOR ( 9 downto 0 );
    y_center : in STD_LOGIC_VECTOR ( 1 downto 0 );
    horizontal_crosshair0_carry : in STD_LOGIC;
    horizontal_crosshair0_carry_0 : in STD_LOGIC;
    horizontal_crosshair0_carry_1 : in STD_LOGIC;
    horizontal_crosshair0_carry_2 : in STD_LOGIC;
    horizontal_crosshair0_carry_3 : in STD_LOGIC;
    horizontal_crosshair0_carry_4 : in STD_LOGIC;
    horizontal_crosshair0_carry_5 : in STD_LOGIC;
    x_center : in STD_LOGIC_VECTOR ( 8 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of object_tracker_system_object_tracker_top_0_0_pixel_coordinate_generator : entity is "pixel_coordinate_generator";
end object_tracker_system_object_tracker_top_0_0_pixel_coordinate_generator;

architecture STRUCTURE of object_tracker_system_object_tracker_top_0_0_pixel_coordinate_generator is
  signal \^q\ : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal data0 : STD_LOGIC_VECTOR ( 9 downto 3 );
  signal frame_complete_i_1_n_0 : STD_LOGIC;
  signal frame_complete_i_2_n_0 : STD_LOGIC;
  signal frame_complete_reg_n_0 : STD_LOGIC;
  signal \frame_count[31]_i_4_n_0\ : STD_LOGIC;
  signal \frame_count[31]_i_5_n_0\ : STD_LOGIC;
  signal \^frame_end\ : STD_LOGIC;
  signal \^frame_start\ : STD_LOGIC;
  signal frame_synced : STD_LOGIC;
  signal frame_synced_i_1_n_0 : STD_LOGIC;
  signal pixel_valid : STD_LOGIC;
  signal pixel_x : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal \^pixel_x0\ : STD_LOGIC;
  signal \pixel_x[10]_i_4_n_0\ : STD_LOGIC;
  signal \pixel_x[10]_i_5_n_0\ : STD_LOGIC;
  signal \pixel_x[5]_i_2_n_0\ : STD_LOGIC;
  signal \pixel_x[9]_i_2_n_0\ : STD_LOGIC;
  signal pixel_y : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \pixel_y[2]_i_2_n_0\ : STD_LOGIC;
  signal \pixel_y[6]_i_3_n_0\ : STD_LOGIC;
  signal \pixel_y[9]_i_1_n_0\ : STD_LOGIC;
  signal \pixel_y[9]_i_3_n_0\ : STD_LOGIC;
  signal \pixel_y[9]_i_4_n_0\ : STD_LOGIC;
  signal \pixel_y[9]_i_5_n_0\ : STD_LOGIC;
  signal \pixel_y[9]_i_6_n_0\ : STD_LOGIC;
  signal \pixel_y[9]_i_8_n_0\ : STD_LOGIC;
  signal \pixel_y[9]_i_9_n_0\ : STD_LOGIC;
  signal \^pixel_y_reg[9]_0\ : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \^vsync_in_0\ : STD_LOGIC;
  signal \x_min_work[10]_i_10_n_0\ : STD_LOGIC;
  signal \x_min_work[10]_i_7_n_0\ : STD_LOGIC;
  signal \x_min_work[10]_i_8_n_0\ : STD_LOGIC;
  signal \x_min_work[10]_i_9_n_0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \frame_count[31]_i_6\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of frame_end_d1_i_1 : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of frame_end_d_i_1 : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of frame_synced_i_1 : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \pixel_x[0]_i_1\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \pixel_x[10]_i_5\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \pixel_x[2]_i_1\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \pixel_x[3]_i_1\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \pixel_x[5]_i_2\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \pixel_x[6]_i_1\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \pixel_x[7]_i_1\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \pixel_x[8]_i_1\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \pixel_y[1]_i_1\ : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \pixel_y[2]_i_2\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \pixel_y[3]_i_2\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \pixel_y[4]_i_2\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \pixel_y[6]_i_3\ : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \pixel_y[7]_i_2\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \pixel_y[8]_i_2\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \pixel_y[9]_i_7\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \pixel_y[9]_i_8\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \x_min_work[10]_i_9\ : label is "soft_lutpair47";
begin
  Q(10 downto 0) <= \^q\(10 downto 0);
  frame_end <= \^frame_end\;
  frame_start <= \^frame_start\;
  pixel_x0 <= \^pixel_x0\;
  \pixel_y_reg[9]_0\(9 downto 0) <= \^pixel_y_reg[9]_0\(9 downto 0);
  vsync_in_0 <= \^vsync_in_0\;
frame_complete_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAAAEAAA"
    )
        port map (
      I0 => frame_complete_reg_n_0,
      I1 => frame_complete_i_2_n_0,
      I2 => \pixel_y[9]_i_4_n_0\,
      I3 => \^pixel_x0\,
      I4 => \pixel_y[2]_i_2_n_0\,
      I5 => \^vsync_in_0\,
      O => frame_complete_i_1_n_0
    );
frame_complete_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0101000100000000"
    )
        port map (
      I0 => \pixel_y[9]_i_5_n_0\,
      I1 => \pixel_y[9]_i_6_n_0\,
      I2 => \pixel_y[9]_i_3_n_0\,
      I3 => \^q\(2),
      I4 => \^q\(0),
      I5 => \^q\(1),
      O => frame_complete_i_2_n_0
    );
frame_complete_reg: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => '1',
      D => frame_complete_i_1_n_0,
      Q => frame_complete_reg_n_0,
      R => '0'
    );
\frame_count[31]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \frame_count[31]_i_4_n_0\,
      I1 => \^pixel_y_reg[9]_0\(1),
      I2 => \^pixel_y_reg[9]_0\(0),
      I3 => \^pixel_y_reg[9]_0\(3),
      I4 => \^pixel_y_reg[9]_0\(2),
      I5 => \frame_count[31]_i_5_n_0\,
      O => \^frame_end\
    );
\frame_count[31]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000080000000"
    )
        port map (
      I0 => pixel_valid,
      I1 => \^q\(6),
      I2 => \^q\(3),
      I3 => \^q\(1),
      I4 => \^q\(0),
      I5 => \pixel_y[9]_i_3_n_0\,
      O => \frame_count[31]_i_4_n_0\
    );
\frame_count[31]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000080"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(6),
      I1 => \^pixel_y_reg[9]_0\(7),
      I2 => \^pixel_y_reg[9]_0\(9),
      I3 => \^pixel_y_reg[9]_0\(8),
      I4 => \^pixel_y_reg[9]_0\(5),
      I5 => \^pixel_y_reg[9]_0\(4),
      O => \frame_count[31]_i_5_n_0\
    );
\frame_count[31]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004000"
    )
        port map (
      I0 => frame_complete_reg_n_0,
      I1 => de_in,
      I2 => frame_synced,
      I3 => rst_n,
      I4 => vsync_in,
      O => pixel_valid
    );
frame_end_d1_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^frame_end\,
      I1 => rst_n,
      O => rst_n_0
    );
frame_end_d_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \^frame_end\,
      I1 => tracker_en,
      I2 => rst_n,
      O => tracker_en_0
    );
frame_synced_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E0"
    )
        port map (
      I0 => frame_synced,
      I1 => vsync_in,
      I2 => rst_n,
      O => frame_synced_i_1_n_0
    );
frame_synced_reg: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => '1',
      D => frame_synced_i_1_n_0,
      Q => frame_synced,
      R => '0'
    );
horizontal_crosshair0_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(7),
      I1 => horizontal_crosshair0_carry_3,
      I2 => \^pixel_y_reg[9]_0\(6),
      I3 => horizontal_crosshair0_carry_4,
      I4 => \^pixel_y_reg[9]_0\(8),
      I5 => horizontal_crosshair0_carry_5,
      O => \pixel_y_reg[7]_1\(2)
    );
horizontal_crosshair0_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(4),
      I1 => horizontal_crosshair0_carry_0,
      I2 => \^pixel_y_reg[9]_0\(3),
      I3 => horizontal_crosshair0_carry_1,
      I4 => \^pixel_y_reg[9]_0\(5),
      I5 => horizontal_crosshair0_carry_2,
      O => \pixel_y_reg[7]_1\(1)
    );
horizontal_crosshair0_carry_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(1),
      I1 => y_center(1),
      I2 => \^pixel_y_reg[9]_0\(0),
      I3 => y_center(0),
      I4 => \^pixel_y_reg[9]_0\(2),
      I5 => horizontal_crosshair0_carry,
      O => \pixel_y_reg[7]_1\(0)
    );
\left_edge1__4_carry__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(8),
      I1 => \left_edge1__4_carry__0\(8),
      I2 => \left_edge1__4_carry__0\(9),
      I3 => \^pixel_y_reg[9]_0\(9),
      O => \pixel_y_reg[8]_2\(0)
    );
\left_edge1__4_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(8),
      I1 => \left_edge1__4_carry__0\(8),
      I2 => \^pixel_y_reg[9]_0\(9),
      I3 => \left_edge1__4_carry__0\(9),
      O => \pixel_y_reg[8]_3\(0)
    );
\left_edge1__4_carry_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(6),
      I1 => \left_edge1__4_carry__0\(6),
      I2 => \left_edge1__4_carry__0\(7),
      I3 => \^pixel_y_reg[9]_0\(7),
      O => \pixel_y_reg[6]_2\(3)
    );
\left_edge1__4_carry_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(4),
      I1 => \left_edge1__4_carry__0\(4),
      I2 => \left_edge1__4_carry__0\(5),
      I3 => \^pixel_y_reg[9]_0\(5),
      O => \pixel_y_reg[6]_2\(2)
    );
\left_edge1__4_carry_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(2),
      I1 => \left_edge1__4_carry__0\(2),
      I2 => \left_edge1__4_carry__0\(3),
      I3 => \^pixel_y_reg[9]_0\(3),
      O => \pixel_y_reg[6]_2\(1)
    );
\left_edge1__4_carry_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(0),
      I1 => \left_edge1__4_carry__0\(0),
      I2 => \left_edge1__4_carry__0\(1),
      I3 => \^pixel_y_reg[9]_0\(1),
      O => \pixel_y_reg[6]_2\(0)
    );
\left_edge1__4_carry_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(6),
      I1 => \left_edge1__4_carry__0\(6),
      I2 => \^pixel_y_reg[9]_0\(7),
      I3 => \left_edge1__4_carry__0\(7),
      O => \pixel_y_reg[6]_3\(3)
    );
\left_edge1__4_carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(4),
      I1 => \left_edge1__4_carry__0\(4),
      I2 => \^pixel_y_reg[9]_0\(5),
      I3 => \left_edge1__4_carry__0\(5),
      O => \pixel_y_reg[6]_3\(2)
    );
\left_edge1__4_carry_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(2),
      I1 => \left_edge1__4_carry__0\(2),
      I2 => \^pixel_y_reg[9]_0\(3),
      I3 => \left_edge1__4_carry__0\(3),
      O => \pixel_y_reg[6]_3\(1)
    );
\left_edge1__4_carry_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(0),
      I1 => \left_edge1__4_carry__0\(0),
      I2 => \^pixel_y_reg[9]_0\(1),
      I3 => \left_edge1__4_carry__0\(1),
      O => \pixel_y_reg[6]_3\(0)
    );
\left_edge1_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(8),
      I1 => \left_edge1_carry__0\(8),
      I2 => \left_edge1_carry__0\(9),
      I3 => \^pixel_y_reg[9]_0\(9),
      O => \pixel_y_reg[8]_1\(0)
    );
left_edge1_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(6),
      I1 => \left_edge1_carry__0\(6),
      I2 => \^pixel_y_reg[9]_0\(7),
      I3 => \left_edge1_carry__0\(7),
      O => \pixel_y_reg[6]_1\(3)
    );
left_edge1_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(4),
      I1 => \left_edge1_carry__0\(4),
      I2 => \^pixel_y_reg[9]_0\(5),
      I3 => \left_edge1_carry__0\(5),
      O => \pixel_y_reg[6]_1\(2)
    );
left_edge1_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(2),
      I1 => \left_edge1_carry__0\(2),
      I2 => \^pixel_y_reg[9]_0\(3),
      I3 => \left_edge1_carry__0\(3),
      O => \pixel_y_reg[6]_1\(1)
    );
left_edge1_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(0),
      I1 => \left_edge1_carry__0\(0),
      I2 => \^pixel_y_reg[9]_0\(1),
      I3 => \left_edge1_carry__0\(1),
      O => \pixel_y_reg[6]_1\(0)
    );
object_found_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F4000000"
    )
        port map (
      I0 => \^frame_start\,
      I1 => object_found_reg_0,
      I2 => color_detected,
      I3 => tracker_en,
      I4 => rst_n,
      O => object_found_reg
    );
\pixel_x[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \pixel_x[10]_i_5_n_0\,
      I1 => \^q\(0),
      O => pixel_x(0)
    );
\pixel_x[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => vsync_in,
      I1 => rst_n,
      O => \^vsync_in_0\
    );
\pixel_x[10]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => frame_synced,
      I1 => de_in,
      I2 => frame_complete_reg_n_0,
      O => \^pixel_x0\
    );
\pixel_x[10]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFF000080000000"
    )
        port map (
      I0 => \^q\(9),
      I1 => \^q\(7),
      I2 => \pixel_x[10]_i_4_n_0\,
      I3 => \^q\(8),
      I4 => \pixel_x[10]_i_5_n_0\,
      I5 => \^q\(10),
      O => pixel_x(10)
    );
\pixel_x[10]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0080000000000000"
    )
        port map (
      I0 => \^q\(6),
      I1 => \^q\(4),
      I2 => \^q\(2),
      I3 => \pixel_x[5]_i_2_n_0\,
      I4 => \^q\(3),
      I5 => \^q\(5),
      O => \pixel_x[10]_i_4_n_0\
    );
\pixel_x[10]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F7FFFFFF"
    )
        port map (
      I0 => \^q\(6),
      I1 => \^q\(3),
      I2 => \pixel_y[9]_i_3_n_0\,
      I3 => \^q\(0),
      I4 => \^q\(1),
      O => \pixel_x[10]_i_5_n_0\
    );
\pixel_x[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \pixel_x[10]_i_5_n_0\,
      I1 => \^q\(0),
      I2 => \^q\(1),
      O => pixel_x(1)
    );
\pixel_x[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2A80"
    )
        port map (
      I0 => \pixel_x[10]_i_5_n_0\,
      I1 => \^q\(1),
      I2 => \^q\(0),
      I3 => \^q\(2),
      O => pixel_x(2)
    );
\pixel_x[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2AAA8000"
    )
        port map (
      I0 => \pixel_x[10]_i_5_n_0\,
      I1 => \^q\(0),
      I2 => \^q\(1),
      I3 => \^q\(2),
      I4 => \^q\(3),
      O => pixel_x(3)
    );
\pixel_x[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2AAAAAAA80000000"
    )
        port map (
      I0 => \pixel_x[10]_i_5_n_0\,
      I1 => \^q\(2),
      I2 => \^q\(1),
      I3 => \^q\(0),
      I4 => \^q\(3),
      I5 => \^q\(4),
      O => pixel_x(4)
    );
\pixel_x[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A2AAAAAA08000000"
    )
        port map (
      I0 => \pixel_x[10]_i_5_n_0\,
      I1 => \^q\(3),
      I2 => \pixel_x[5]_i_2_n_0\,
      I3 => \^q\(2),
      I4 => \^q\(4),
      I5 => \^q\(5),
      O => pixel_x(5)
    );
\pixel_x[5]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \^q\(0),
      I1 => \^q\(1),
      O => \pixel_x[5]_i_2_n_0\
    );
\pixel_x[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \pixel_x[9]_i_2_n_0\,
      I1 => \pixel_x[10]_i_5_n_0\,
      I2 => \^q\(6),
      O => pixel_x(6)
    );
\pixel_x[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7080"
    )
        port map (
      I0 => \^q\(6),
      I1 => \pixel_x[9]_i_2_n_0\,
      I2 => \pixel_x[10]_i_5_n_0\,
      I3 => \^q\(7),
      O => pixel_x(7)
    );
\pixel_x[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7F008000"
    )
        port map (
      I0 => \^q\(7),
      I1 => \pixel_x[9]_i_2_n_0\,
      I2 => \^q\(6),
      I3 => \pixel_x[10]_i_5_n_0\,
      I4 => \^q\(8),
      O => pixel_x(8)
    );
\pixel_x[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFF000080000000"
    )
        port map (
      I0 => \^q\(8),
      I1 => \^q\(6),
      I2 => \pixel_x[9]_i_2_n_0\,
      I3 => \^q\(7),
      I4 => \pixel_x[10]_i_5_n_0\,
      I5 => \^q\(9),
      O => pixel_x(9)
    );
\pixel_x[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \^q\(5),
      I1 => \^q\(3),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => \^q\(2),
      I5 => \^q\(4),
      O => \pixel_x[9]_i_2_n_0\
    );
\pixel_x_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \^pixel_x0\,
      D => pixel_x(0),
      Q => \^q\(0),
      R => \^vsync_in_0\
    );
\pixel_x_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \^pixel_x0\,
      D => pixel_x(10),
      Q => \^q\(10),
      R => \^vsync_in_0\
    );
\pixel_x_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \^pixel_x0\,
      D => pixel_x(1),
      Q => \^q\(1),
      R => \^vsync_in_0\
    );
\pixel_x_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \^pixel_x0\,
      D => pixel_x(2),
      Q => \^q\(2),
      R => \^vsync_in_0\
    );
\pixel_x_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \^pixel_x0\,
      D => pixel_x(3),
      Q => \^q\(3),
      R => \^vsync_in_0\
    );
\pixel_x_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \^pixel_x0\,
      D => pixel_x(4),
      Q => \^q\(4),
      R => \^vsync_in_0\
    );
\pixel_x_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \^pixel_x0\,
      D => pixel_x(5),
      Q => \^q\(5),
      R => \^vsync_in_0\
    );
\pixel_x_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \^pixel_x0\,
      D => pixel_x(6),
      Q => \^q\(6),
      R => \^vsync_in_0\
    );
\pixel_x_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \^pixel_x0\,
      D => pixel_x(7),
      Q => \^q\(7),
      R => \^vsync_in_0\
    );
\pixel_x_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \^pixel_x0\,
      D => pixel_x(8),
      Q => \^q\(8),
      R => \^vsync_in_0\
    );
\pixel_x_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \^pixel_x0\,
      D => pixel_x(9),
      Q => \^q\(9),
      R => \^vsync_in_0\
    );
\pixel_y[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FFFFFFDF"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(7),
      I1 => \^pixel_y_reg[9]_0\(8),
      I2 => \^pixel_y_reg[9]_0\(9),
      I3 => \pixel_y[9]_i_5_n_0\,
      I4 => \pixel_y[9]_i_6_n_0\,
      I5 => \^pixel_y_reg[9]_0\(0),
      O => pixel_y(0)
    );
\pixel_y[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00FEFE00"
    )
        port map (
      I0 => \pixel_y[2]_i_2_n_0\,
      I1 => \pixel_y[9]_i_5_n_0\,
      I2 => \pixel_y[9]_i_6_n_0\,
      I3 => \^pixel_y_reg[9]_0\(1),
      I4 => \^pixel_y_reg[9]_0\(0),
      O => pixel_y(1)
    );
\pixel_y[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FEFE00FE00FE00"
    )
        port map (
      I0 => \pixel_y[2]_i_2_n_0\,
      I1 => \pixel_y[9]_i_5_n_0\,
      I2 => \pixel_y[9]_i_6_n_0\,
      I3 => \^pixel_y_reg[9]_0\(2),
      I4 => \^pixel_y_reg[9]_0\(0),
      I5 => \^pixel_y_reg[9]_0\(1),
      O => pixel_y(2)
    );
\pixel_y[2]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"DF"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(7),
      I1 => \^pixel_y_reg[9]_0\(8),
      I2 => \^pixel_y_reg[9]_0\(9),
      O => \pixel_y[2]_i_2_n_0\
    );
\pixel_y[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFDF00000000"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(7),
      I1 => \^pixel_y_reg[9]_0\(8),
      I2 => \^pixel_y_reg[9]_0\(9),
      I3 => \pixel_y[9]_i_5_n_0\,
      I4 => \pixel_y[9]_i_6_n_0\,
      I5 => data0(3),
      O => pixel_y(3)
    );
\pixel_y[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(0),
      I1 => \^pixel_y_reg[9]_0\(1),
      I2 => \^pixel_y_reg[9]_0\(2),
      I3 => \^pixel_y_reg[9]_0\(3),
      O => data0(3)
    );
\pixel_y[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFDF00000000"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(7),
      I1 => \^pixel_y_reg[9]_0\(8),
      I2 => \^pixel_y_reg[9]_0\(9),
      I3 => \pixel_y[9]_i_5_n_0\,
      I4 => \pixel_y[9]_i_6_n_0\,
      I5 => data0(4),
      O => pixel_y(4)
    );
\pixel_y[4]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(2),
      I1 => \^pixel_y_reg[9]_0\(1),
      I2 => \^pixel_y_reg[9]_0\(0),
      I3 => \^pixel_y_reg[9]_0\(3),
      I4 => \^pixel_y_reg[9]_0\(4),
      O => data0(4)
    );
\pixel_y[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFDF00000000"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(7),
      I1 => \^pixel_y_reg[9]_0\(8),
      I2 => \^pixel_y_reg[9]_0\(9),
      I3 => \pixel_y[9]_i_5_n_0\,
      I4 => \pixel_y[9]_i_6_n_0\,
      I5 => data0(5),
      O => pixel_y(5)
    );
\pixel_y[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(3),
      I1 => \^pixel_y_reg[9]_0\(0),
      I2 => \^pixel_y_reg[9]_0\(1),
      I3 => \^pixel_y_reg[9]_0\(2),
      I4 => \^pixel_y_reg[9]_0\(4),
      I5 => \^pixel_y_reg[9]_0\(5),
      O => data0(5)
    );
\pixel_y[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFDF00000000"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(7),
      I1 => \^pixel_y_reg[9]_0\(8),
      I2 => \^pixel_y_reg[9]_0\(9),
      I3 => \pixel_y[9]_i_5_n_0\,
      I4 => \pixel_y[9]_i_6_n_0\,
      I5 => data0(6),
      O => pixel_y(6)
    );
\pixel_y[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(4),
      I1 => \^pixel_y_reg[9]_0\(2),
      I2 => \pixel_y[6]_i_3_n_0\,
      I3 => \^pixel_y_reg[9]_0\(3),
      I4 => \^pixel_y_reg[9]_0\(5),
      I5 => \^pixel_y_reg[9]_0\(6),
      O => data0(6)
    );
\pixel_y[6]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(0),
      I1 => \^pixel_y_reg[9]_0\(1),
      O => \pixel_y[6]_i_3_n_0\
    );
\pixel_y[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFDF00000000"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(7),
      I1 => \^pixel_y_reg[9]_0\(8),
      I2 => \^pixel_y_reg[9]_0\(9),
      I3 => \pixel_y[9]_i_5_n_0\,
      I4 => \pixel_y[9]_i_6_n_0\,
      I5 => data0(7),
      O => pixel_y(7)
    );
\pixel_y[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \pixel_y[9]_i_9_n_0\,
      I1 => \^pixel_y_reg[9]_0\(6),
      I2 => \^pixel_y_reg[9]_0\(7),
      O => data0(7)
    );
\pixel_y[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFDF00000000"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(7),
      I1 => \^pixel_y_reg[9]_0\(8),
      I2 => \^pixel_y_reg[9]_0\(9),
      I3 => \pixel_y[9]_i_5_n_0\,
      I4 => \pixel_y[9]_i_6_n_0\,
      I5 => data0(8),
      O => pixel_y(8)
    );
\pixel_y[8]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(6),
      I1 => \pixel_y[9]_i_9_n_0\,
      I2 => \^pixel_y_reg[9]_0\(7),
      I3 => \^pixel_y_reg[9]_0\(8),
      O => data0(8)
    );
\pixel_y[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5100000000000000"
    )
        port map (
      I0 => \pixel_y[9]_i_3_n_0\,
      I1 => \^q\(2),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => \^pixel_x0\,
      I5 => \pixel_y[9]_i_4_n_0\,
      O => \pixel_y[9]_i_1_n_0\
    );
\pixel_y[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFDF00000000"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(7),
      I1 => \^pixel_y_reg[9]_0\(8),
      I2 => \^pixel_y_reg[9]_0\(9),
      I3 => \pixel_y[9]_i_5_n_0\,
      I4 => \pixel_y[9]_i_6_n_0\,
      I5 => data0(9),
      O => pixel_y(9)
    );
\pixel_y[9]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF7FFFFFFF"
    )
        port map (
      I0 => \^q\(4),
      I1 => \^q\(2),
      I2 => \^q\(7),
      I3 => \^q\(5),
      I4 => \^q\(10),
      I5 => \pixel_y[9]_i_8_n_0\,
      O => \pixel_y[9]_i_3_n_0\
    );
\pixel_y[9]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EAEA00EA00EA00EA"
    )
        port map (
      I0 => \^q\(8),
      I1 => \^q\(6),
      I2 => \^q\(7),
      I3 => \^q\(5),
      I4 => \^q\(3),
      I5 => \^q\(4),
      O => \pixel_y[9]_i_4_n_0\
    );
\pixel_y[9]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEEFEFEF"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(5),
      I1 => \^pixel_y_reg[9]_0\(4),
      I2 => \^pixel_y_reg[9]_0\(8),
      I3 => \^pixel_y_reg[9]_0\(6),
      I4 => \^pixel_y_reg[9]_0\(7),
      O => \pixel_y[9]_i_5_n_0\
    );
\pixel_y[9]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFF7FFF7F7F7FFF"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(1),
      I1 => \^pixel_y_reg[9]_0\(0),
      I2 => \^pixel_y_reg[9]_0\(2),
      I3 => \^pixel_y_reg[9]_0\(5),
      I4 => \^pixel_y_reg[9]_0\(3),
      I5 => \^pixel_y_reg[9]_0\(4),
      O => \pixel_y[9]_i_6_n_0\
    );
\pixel_y[9]_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(7),
      I1 => \pixel_y[9]_i_9_n_0\,
      I2 => \^pixel_y_reg[9]_0\(6),
      I3 => \^pixel_y_reg[9]_0\(8),
      I4 => \^pixel_y_reg[9]_0\(9),
      O => data0(9)
    );
\pixel_y[9]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \^q\(9),
      I1 => \^q\(8),
      O => \pixel_y[9]_i_8_n_0\
    );
\pixel_y[9]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(5),
      I1 => \^pixel_y_reg[9]_0\(3),
      I2 => \^pixel_y_reg[9]_0\(0),
      I3 => \^pixel_y_reg[9]_0\(1),
      I4 => \^pixel_y_reg[9]_0\(2),
      I5 => \^pixel_y_reg[9]_0\(4),
      O => \pixel_y[9]_i_9_n_0\
    );
\pixel_y_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \pixel_y[9]_i_1_n_0\,
      D => pixel_y(0),
      Q => \^pixel_y_reg[9]_0\(0),
      R => \^vsync_in_0\
    );
\pixel_y_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \pixel_y[9]_i_1_n_0\,
      D => pixel_y(1),
      Q => \^pixel_y_reg[9]_0\(1),
      R => \^vsync_in_0\
    );
\pixel_y_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \pixel_y[9]_i_1_n_0\,
      D => pixel_y(2),
      Q => \^pixel_y_reg[9]_0\(2),
      R => \^vsync_in_0\
    );
\pixel_y_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \pixel_y[9]_i_1_n_0\,
      D => pixel_y(3),
      Q => \^pixel_y_reg[9]_0\(3),
      R => \^vsync_in_0\
    );
\pixel_y_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \pixel_y[9]_i_1_n_0\,
      D => pixel_y(4),
      Q => \^pixel_y_reg[9]_0\(4),
      R => \^vsync_in_0\
    );
\pixel_y_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \pixel_y[9]_i_1_n_0\,
      D => pixel_y(5),
      Q => \^pixel_y_reg[9]_0\(5),
      R => \^vsync_in_0\
    );
\pixel_y_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \pixel_y[9]_i_1_n_0\,
      D => pixel_y(6),
      Q => \^pixel_y_reg[9]_0\(6),
      R => \^vsync_in_0\
    );
\pixel_y_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \pixel_y[9]_i_1_n_0\,
      D => pixel_y(7),
      Q => \^pixel_y_reg[9]_0\(7),
      R => \^vsync_in_0\
    );
\pixel_y_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \pixel_y[9]_i_1_n_0\,
      D => pixel_y(8),
      Q => \^pixel_y_reg[9]_0\(8),
      R => \^vsync_in_0\
    );
\pixel_y_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => \pixel_y[9]_i_1_n_0\,
      D => pixel_y(9),
      Q => \^pixel_y_reg[9]_0\(9),
      R => \^vsync_in_0\
    );
\top_edge1__6_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^q\(10),
      I1 => \top_edge1__6_carry__0\(10),
      O => \pixel_x_reg[10]_3\(1)
    );
\top_edge1__6_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^q\(8),
      I1 => \top_edge1__6_carry__0\(8),
      I2 => \top_edge1__6_carry__0\(9),
      I3 => \^q\(9),
      O => \pixel_x_reg[10]_3\(0)
    );
\top_edge1__6_carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^q\(8),
      I1 => \top_edge1__6_carry__0\(8),
      I2 => \^q\(9),
      I3 => \top_edge1__6_carry__0\(9),
      O => \pixel_x_reg[8]_0\(0)
    );
\top_edge1__6_carry_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^q\(6),
      I1 => \top_edge1__6_carry__0\(6),
      I2 => \top_edge1__6_carry__0\(7),
      I3 => \^q\(7),
      O => \pixel_x_reg[6]_1\(3)
    );
\top_edge1__6_carry_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^q\(4),
      I1 => \top_edge1__6_carry__0\(4),
      I2 => \top_edge1__6_carry__0\(5),
      I3 => \^q\(5),
      O => \pixel_x_reg[6]_1\(2)
    );
\top_edge1__6_carry_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^q\(2),
      I1 => \top_edge1__6_carry__0\(2),
      I2 => \top_edge1__6_carry__0\(3),
      I3 => \^q\(3),
      O => \pixel_x_reg[6]_1\(1)
    );
\top_edge1__6_carry_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^q\(0),
      I1 => \top_edge1__6_carry__0\(0),
      I2 => \top_edge1__6_carry__0\(1),
      I3 => \^q\(1),
      O => \pixel_x_reg[6]_1\(0)
    );
\top_edge1__6_carry_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^q\(6),
      I1 => \top_edge1__6_carry__0\(6),
      I2 => \^q\(7),
      I3 => \top_edge1__6_carry__0\(7),
      O => \pixel_x_reg[6]_2\(3)
    );
\top_edge1__6_carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^q\(4),
      I1 => \top_edge1__6_carry__0\(4),
      I2 => \^q\(5),
      I3 => \top_edge1__6_carry__0\(5),
      O => \pixel_x_reg[6]_2\(2)
    );
\top_edge1__6_carry_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^q\(2),
      I1 => \top_edge1__6_carry__0\(2),
      I2 => \^q\(3),
      I3 => \top_edge1__6_carry__0\(3),
      O => \pixel_x_reg[6]_2\(1)
    );
\top_edge1__6_carry_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^q\(0),
      I1 => \top_edge1__6_carry__0\(0),
      I2 => \^q\(1),
      I3 => \top_edge1__6_carry__0\(1),
      O => \pixel_x_reg[6]_2\(0)
    );
\top_edge1_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(10),
      I1 => \top_edge1_carry__0\(10),
      O => \pixel_x_reg[10]_2\(1)
    );
\top_edge1_carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^q\(8),
      I1 => \top_edge1_carry__0\(8),
      I2 => \^q\(9),
      I3 => \top_edge1_carry__0\(9),
      O => \pixel_x_reg[10]_2\(0)
    );
top_edge1_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^q\(6),
      I1 => \top_edge1_carry__0\(6),
      I2 => \^q\(7),
      I3 => \top_edge1_carry__0\(7),
      O => \pixel_x_reg[6]_0\(3)
    );
top_edge1_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^q\(4),
      I1 => \top_edge1_carry__0\(4),
      I2 => \^q\(5),
      I3 => \top_edge1_carry__0\(5),
      O => \pixel_x_reg[6]_0\(2)
    );
top_edge1_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^q\(2),
      I1 => \top_edge1_carry__0\(2),
      I2 => \^q\(3),
      I3 => \top_edge1_carry__0\(3),
      O => \pixel_x_reg[6]_0\(1)
    );
top_edge1_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^q\(0),
      I1 => \top_edge1_carry__0\(0),
      I2 => \^q\(1),
      I3 => \top_edge1_carry__0\(1),
      O => \pixel_x_reg[6]_0\(0)
    );
vertical_crosshair0_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^q\(7),
      I1 => x_center(7),
      I2 => \^q\(6),
      I3 => x_center(6),
      I4 => \^q\(8),
      I5 => x_center(8),
      O => \pixel_x_reg[7]_0\(2)
    );
vertical_crosshair0_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^q\(4),
      I1 => x_center(4),
      I2 => \^q\(3),
      I3 => x_center(3),
      I4 => \^q\(5),
      I5 => x_center(5),
      O => \pixel_x_reg[7]_0\(1)
    );
vertical_crosshair0_carry_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^q\(1),
      I1 => x_center(1),
      I2 => \^q\(0),
      I3 => x_center(0),
      I4 => \^q\(2),
      I5 => x_center(2),
      O => \pixel_x_reg[7]_0\(0)
    );
\x_max_work0_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^q\(10),
      I1 => \x_max_work0_carry__0\(10),
      O => \pixel_x_reg[10]_1\(1)
    );
\x_max_work0_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^q\(8),
      I1 => \x_max_work0_carry__0\(8),
      I2 => \x_max_work0_carry__0\(9),
      I3 => \^q\(9),
      O => \pixel_x_reg[10]_1\(0)
    );
x_max_work0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^q\(6),
      I1 => \x_max_work0_carry__0\(6),
      I2 => \x_max_work0_carry__0\(7),
      I3 => \^q\(7),
      O => DI(3)
    );
x_max_work0_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^q\(4),
      I1 => \x_max_work0_carry__0\(4),
      I2 => \x_max_work0_carry__0\(5),
      I3 => \^q\(5),
      O => DI(2)
    );
x_max_work0_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^q\(2),
      I1 => \x_max_work0_carry__0\(2),
      I2 => \x_max_work0_carry__0\(3),
      I3 => \^q\(3),
      O => DI(1)
    );
x_max_work0_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^q\(0),
      I1 => \x_max_work0_carry__0\(0),
      I2 => \x_max_work0_carry__0\(1),
      I3 => \^q\(1),
      O => DI(0)
    );
\x_min_work0_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(10),
      I1 => \x_min_work0_carry__0\(10),
      O => \pixel_x_reg[10]_0\(1)
    );
\x_min_work0_carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^q\(9),
      I1 => \x_min_work0_carry__0\(9),
      I2 => \^q\(8),
      I3 => \x_min_work0_carry__0\(8),
      O => \pixel_x_reg[10]_0\(0)
    );
x_min_work0_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^q\(7),
      I1 => \x_min_work0_carry__0\(7),
      I2 => \^q\(6),
      I3 => \x_min_work0_carry__0\(6),
      O => S(3)
    );
x_min_work0_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^q\(5),
      I1 => \x_min_work0_carry__0\(5),
      I2 => \^q\(4),
      I3 => \x_min_work0_carry__0\(4),
      O => S(2)
    );
x_min_work0_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^q\(3),
      I1 => \x_min_work0_carry__0\(3),
      I2 => \^q\(2),
      I3 => \x_min_work0_carry__0\(2),
      O => S(1)
    );
x_min_work0_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^q\(1),
      I1 => \x_min_work0_carry__0\(1),
      I2 => \^q\(0),
      I3 => \x_min_work0_carry__0\(0),
      O => S(0)
    );
\x_min_work[10]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => \^q\(6),
      I1 => \^q\(5),
      I2 => \^q\(4),
      I3 => \^q\(3),
      O => \x_min_work[10]_i_10_n_0\
    );
\x_min_work[10]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000800000000"
    )
        port map (
      I0 => \x_min_work[10]_i_7_n_0\,
      I1 => \x_min_work[10]_i_8_n_0\,
      I2 => \^q\(2),
      I3 => \^q\(1),
      I4 => \^q\(0),
      I5 => \x_min_work[10]_i_9_n_0\,
      O => \^frame_start\
    );
\x_min_work[10]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(6),
      I1 => \^pixel_y_reg[9]_0\(7),
      I2 => \^pixel_y_reg[9]_0\(8),
      I3 => \^pixel_y_reg[9]_0\(9),
      I4 => \^pixel_y_reg[9]_0\(5),
      I5 => \^pixel_y_reg[9]_0\(4),
      O => \x_min_work[10]_i_7_n_0\
    );
\x_min_work[10]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000004"
    )
        port map (
      I0 => \^vsync_in_0\,
      I1 => \^pixel_x0\,
      I2 => \^pixel_y_reg[9]_0\(2),
      I3 => \^pixel_y_reg[9]_0\(3),
      I4 => \^pixel_y_reg[9]_0\(0),
      I5 => \^pixel_y_reg[9]_0\(1),
      O => \x_min_work[10]_i_8_n_0\
    );
\x_min_work[10]_i_9\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00010000"
    )
        port map (
      I0 => \^q\(9),
      I1 => \^q\(8),
      I2 => \^q\(7),
      I3 => \^q\(10),
      I4 => \x_min_work[10]_i_10_n_0\,
      O => \x_min_work[10]_i_9_n_0\
    );
\y_max_work0_carry__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(8),
      I1 => \y_max_work0_carry__0\(8),
      I2 => \y_max_work0_carry__0\(9),
      I3 => \^pixel_y_reg[9]_0\(9),
      O => \pixel_y_reg[8]_0\(0)
    );
y_max_work0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(6),
      I1 => \y_max_work0_carry__0\(6),
      I2 => \y_max_work0_carry__0\(7),
      I3 => \^pixel_y_reg[9]_0\(7),
      O => \pixel_y_reg[6]_0\(3)
    );
y_max_work0_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(4),
      I1 => \y_max_work0_carry__0\(4),
      I2 => \y_max_work0_carry__0\(5),
      I3 => \^pixel_y_reg[9]_0\(5),
      O => \pixel_y_reg[6]_0\(2)
    );
y_max_work0_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(2),
      I1 => \y_max_work0_carry__0\(2),
      I2 => \y_max_work0_carry__0\(3),
      I3 => \^pixel_y_reg[9]_0\(3),
      O => \pixel_y_reg[6]_0\(1)
    );
y_max_work0_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(0),
      I1 => \y_max_work0_carry__0\(0),
      I2 => \y_max_work0_carry__0\(1),
      I3 => \^pixel_y_reg[9]_0\(1),
      O => \pixel_y_reg[6]_0\(0)
    );
\y_min_work0_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(9),
      I1 => \y_min_work0_carry__0\(9),
      I2 => \^pixel_y_reg[9]_0\(8),
      I3 => \y_min_work0_carry__0\(8),
      O => \pixel_y_reg[9]_1\(0)
    );
y_min_work0_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(7),
      I1 => \y_min_work0_carry__0\(7),
      I2 => \^pixel_y_reg[9]_0\(6),
      I3 => \y_min_work0_carry__0\(6),
      O => \pixel_y_reg[7]_0\(3)
    );
y_min_work0_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(5),
      I1 => \y_min_work0_carry__0\(5),
      I2 => \^pixel_y_reg[9]_0\(4),
      I3 => \y_min_work0_carry__0\(4),
      O => \pixel_y_reg[7]_0\(2)
    );
y_min_work0_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(3),
      I1 => \y_min_work0_carry__0\(3),
      I2 => \^pixel_y_reg[9]_0\(2),
      I3 => \y_min_work0_carry__0\(2),
      O => \pixel_y_reg[7]_0\(1)
    );
y_min_work0_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \^pixel_y_reg[9]_0\(1),
      I1 => \y_min_work0_carry__0\(1),
      I2 => \^pixel_y_reg[9]_0\(0),
      I3 => \y_min_work0_carry__0\(0),
      O => \pixel_y_reg[7]_0\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity object_tracker_system_object_tracker_top_0_0_video_overlay_generator is
  port (
    \x_max_reg[10]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \pixel_x_reg[10]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \y_max_reg[9]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    CO : out STD_LOGIC_VECTOR ( 0 to 0 );
    \pixel_y_reg[8]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \x_min_reg[9]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \x_max_reg[9]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \y_min_reg[9]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \pixel_y_reg[8]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \pixel_y_reg[8]_1\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \pixel_x_reg[9]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    object_valid_reg : out STD_LOGIC_VECTOR ( 0 to 0 );
    \pixel_x_reg[10]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    object_valid_reg_0 : out STD_LOGIC_VECTOR ( 0 to 0 );
    \top_edge1_carry__0_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \top_edge1_carry__0_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \rgb_out[23]_INST_0_i_3\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \rgb_out[23]_INST_0_i_3_0\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \top_edge1__6_carry__0_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \top_edge1__6_carry__0_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \rgb_out[23]_INST_0_i_3_1\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \rgb_out[23]_INST_0_i_3_2\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \left_edge1_carry__0_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \left_edge1_carry__0_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \rgb_out[23]_INST_0_i_1\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rgb_out[23]_INST_0_i_1_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \left_edge1__4_carry__0_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \left_edge1__4_carry__0_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \rgb_out[23]_INST_0_i_1_1\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rgb_out[23]_INST_0_i_1_2\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rgb_out[23]_INST_0_i_1_3\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \rgb_out[23]_INST_0_i_1_4\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \rgb_out[23]_INST_0_i_3_3\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \vertical_crosshair1_carry__0_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \vertical_crosshair1_carry__0_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \rgb_out[23]_INST_0_i_2\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rgb_out[23]_INST_0_i_2_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \vertical_crosshair1__4_carry__0_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \vertical_crosshair1__4_carry__0_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \rgb_out[23]_INST_0_i_2_1\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rgb_out[23]_INST_0_i_2_2\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rgb_out[23]_INST_0_i_2_3\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \horizontal_crosshair1_carry__0_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \horizontal_crosshair1_carry__0_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \rgb_out[23]_INST_0_i_5\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \rgb_out[23]_INST_0_i_5_0\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \horizontal_crosshair1__6_carry__0_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \horizontal_crosshair1__6_carry__0_1\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \rgb_out[23]_INST_0_i_5_1\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \rgb_out[23]_INST_0_i_5_2\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \rgb_out[23]_INST_0_i_5_3\ : in STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of object_tracker_system_object_tracker_top_0_0_video_overlay_generator : entity is "video_overlay_generator";
end object_tracker_system_object_tracker_top_0_0_video_overlay_generator;

architecture STRUCTURE of object_tracker_system_object_tracker_top_0_0_video_overlay_generator is
  signal bottom_edge0_carry_n_1 : STD_LOGIC;
  signal bottom_edge0_carry_n_2 : STD_LOGIC;
  signal bottom_edge0_carry_n_3 : STD_LOGIC;
  signal horizontal_crosshair0_carry_n_1 : STD_LOGIC;
  signal horizontal_crosshair0_carry_n_2 : STD_LOGIC;
  signal horizontal_crosshair0_carry_n_3 : STD_LOGIC;
  signal \horizontal_crosshair1__6_carry__0_n_3\ : STD_LOGIC;
  signal \horizontal_crosshair1__6_carry_n_0\ : STD_LOGIC;
  signal \horizontal_crosshair1__6_carry_n_1\ : STD_LOGIC;
  signal \horizontal_crosshair1__6_carry_n_2\ : STD_LOGIC;
  signal \horizontal_crosshair1__6_carry_n_3\ : STD_LOGIC;
  signal \horizontal_crosshair1_carry__0_n_3\ : STD_LOGIC;
  signal horizontal_crosshair1_carry_n_0 : STD_LOGIC;
  signal horizontal_crosshair1_carry_n_1 : STD_LOGIC;
  signal horizontal_crosshair1_carry_n_2 : STD_LOGIC;
  signal horizontal_crosshair1_carry_n_3 : STD_LOGIC;
  signal left_edge0_carry_n_1 : STD_LOGIC;
  signal left_edge0_carry_n_2 : STD_LOGIC;
  signal left_edge0_carry_n_3 : STD_LOGIC;
  signal \left_edge1__4_carry_n_0\ : STD_LOGIC;
  signal \left_edge1__4_carry_n_1\ : STD_LOGIC;
  signal \left_edge1__4_carry_n_2\ : STD_LOGIC;
  signal \left_edge1__4_carry_n_3\ : STD_LOGIC;
  signal left_edge1_carry_n_0 : STD_LOGIC;
  signal left_edge1_carry_n_1 : STD_LOGIC;
  signal left_edge1_carry_n_2 : STD_LOGIC;
  signal left_edge1_carry_n_3 : STD_LOGIC;
  signal right_edge0_carry_n_1 : STD_LOGIC;
  signal right_edge0_carry_n_2 : STD_LOGIC;
  signal right_edge0_carry_n_3 : STD_LOGIC;
  signal top_edge0_carry_n_1 : STD_LOGIC;
  signal top_edge0_carry_n_2 : STD_LOGIC;
  signal top_edge0_carry_n_3 : STD_LOGIC;
  signal \top_edge1__6_carry__0_n_3\ : STD_LOGIC;
  signal \top_edge1__6_carry_n_0\ : STD_LOGIC;
  signal \top_edge1__6_carry_n_1\ : STD_LOGIC;
  signal \top_edge1__6_carry_n_2\ : STD_LOGIC;
  signal \top_edge1__6_carry_n_3\ : STD_LOGIC;
  signal \top_edge1_carry__0_n_3\ : STD_LOGIC;
  signal top_edge1_carry_n_0 : STD_LOGIC;
  signal top_edge1_carry_n_1 : STD_LOGIC;
  signal top_edge1_carry_n_2 : STD_LOGIC;
  signal top_edge1_carry_n_3 : STD_LOGIC;
  signal vertical_crosshair0_carry_n_1 : STD_LOGIC;
  signal vertical_crosshair0_carry_n_2 : STD_LOGIC;
  signal vertical_crosshair0_carry_n_3 : STD_LOGIC;
  signal \vertical_crosshair1__4_carry_n_0\ : STD_LOGIC;
  signal \vertical_crosshair1__4_carry_n_1\ : STD_LOGIC;
  signal \vertical_crosshair1__4_carry_n_2\ : STD_LOGIC;
  signal \vertical_crosshair1__4_carry_n_3\ : STD_LOGIC;
  signal vertical_crosshair1_carry_n_0 : STD_LOGIC;
  signal vertical_crosshair1_carry_n_1 : STD_LOGIC;
  signal vertical_crosshair1_carry_n_2 : STD_LOGIC;
  signal vertical_crosshair1_carry_n_3 : STD_LOGIC;
  signal NLW_bottom_edge0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_horizontal_crosshair0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_horizontal_crosshair1__6_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_horizontal_crosshair1__6_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_horizontal_crosshair1__6_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_horizontal_crosshair1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_horizontal_crosshair1_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_horizontal_crosshair1_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_left_edge0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_left_edge1__4_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_left_edge1__4_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_left_edge1__4_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_left_edge1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_left_edge1_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_left_edge1_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_right_edge0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_top_edge0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_top_edge1__6_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_top_edge1__6_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_top_edge1__6_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_top_edge1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_top_edge1_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_top_edge1_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_vertical_crosshair0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_vertical_crosshair1__4_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_vertical_crosshair1__4_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_vertical_crosshair1__4_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_vertical_crosshair1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_vertical_crosshair1_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_vertical_crosshair1_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of \horizontal_crosshair1__6_carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \horizontal_crosshair1__6_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of horizontal_crosshair1_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \horizontal_crosshair1_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \left_edge1__4_carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \left_edge1__4_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of left_edge1_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \left_edge1_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \top_edge1__6_carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \top_edge1__6_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of top_edge1_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \top_edge1_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \vertical_crosshair1__4_carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \vertical_crosshair1__4_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of vertical_crosshair1_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \vertical_crosshair1_carry__0\ : label is 11;
begin
bottom_edge0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \y_max_reg[9]\(0),
      CO(2) => bottom_edge0_carry_n_1,
      CO(1) => bottom_edge0_carry_n_2,
      CO(0) => bottom_edge0_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => NLW_bottom_edge0_carry_O_UNCONNECTED(3 downto 0),
      S(3 downto 0) => \rgb_out[23]_INST_0_i_3_2\(3 downto 0)
    );
horizontal_crosshair0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => object_valid_reg_0(0),
      CO(2) => horizontal_crosshair0_carry_n_1,
      CO(1) => horizontal_crosshair0_carry_n_2,
      CO(0) => horizontal_crosshair0_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => NLW_horizontal_crosshair0_carry_O_UNCONNECTED(3 downto 0),
      S(3 downto 0) => \rgb_out[23]_INST_0_i_5_3\(3 downto 0)
    );
\horizontal_crosshair1__6_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \horizontal_crosshair1__6_carry_n_0\,
      CO(2) => \horizontal_crosshair1__6_carry_n_1\,
      CO(1) => \horizontal_crosshair1__6_carry_n_2\,
      CO(0) => \horizontal_crosshair1__6_carry_n_3\,
      CYINIT => '1',
      DI(3 downto 0) => \horizontal_crosshair1__6_carry__0_0\(3 downto 0),
      O(3 downto 0) => \NLW_horizontal_crosshair1__6_carry_O_UNCONNECTED\(3 downto 0),
      S(3 downto 0) => \horizontal_crosshair1__6_carry__0_1\(3 downto 0)
    );
\horizontal_crosshair1__6_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \horizontal_crosshair1__6_carry_n_0\,
      CO(3 downto 2) => \NLW_horizontal_crosshair1__6_carry__0_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \pixel_x_reg[10]_0\(0),
      CO(0) => \horizontal_crosshair1__6_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => \rgb_out[23]_INST_0_i_5_1\(1 downto 0),
      O(3 downto 0) => \NLW_horizontal_crosshair1__6_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1 downto 0) => \rgb_out[23]_INST_0_i_5_2\(1 downto 0)
    );
horizontal_crosshair1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => horizontal_crosshair1_carry_n_0,
      CO(2) => horizontal_crosshair1_carry_n_1,
      CO(1) => horizontal_crosshair1_carry_n_2,
      CO(0) => horizontal_crosshair1_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => \horizontal_crosshair1_carry__0_0\(3 downto 0),
      O(3 downto 0) => NLW_horizontal_crosshair1_carry_O_UNCONNECTED(3 downto 0),
      S(3 downto 0) => \horizontal_crosshair1_carry__0_1\(3 downto 0)
    );
\horizontal_crosshair1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => horizontal_crosshair1_carry_n_0,
      CO(3 downto 2) => \NLW_horizontal_crosshair1_carry__0_CO_UNCONNECTED\(3 downto 2),
      CO(1) => object_valid_reg(0),
      CO(0) => \horizontal_crosshair1_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => \rgb_out[23]_INST_0_i_5\(1 downto 0),
      O(3 downto 0) => \NLW_horizontal_crosshair1_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1 downto 0) => \rgb_out[23]_INST_0_i_5_0\(1 downto 0)
    );
left_edge0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \x_min_reg[9]\(0),
      CO(2) => left_edge0_carry_n_1,
      CO(1) => left_edge0_carry_n_2,
      CO(0) => left_edge0_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => NLW_left_edge0_carry_O_UNCONNECTED(3 downto 0),
      S(3 downto 0) => \rgb_out[23]_INST_0_i_1_3\(3 downto 0)
    );
\left_edge1__4_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \left_edge1__4_carry_n_0\,
      CO(2) => \left_edge1__4_carry_n_1\,
      CO(1) => \left_edge1__4_carry_n_2\,
      CO(0) => \left_edge1__4_carry_n_3\,
      CYINIT => '1',
      DI(3 downto 0) => \left_edge1__4_carry__0_0\(3 downto 0),
      O(3 downto 0) => \NLW_left_edge1__4_carry_O_UNCONNECTED\(3 downto 0),
      S(3 downto 0) => \left_edge1__4_carry__0_1\(3 downto 0)
    );
\left_edge1__4_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \left_edge1__4_carry_n_0\,
      CO(3 downto 1) => \NLW_left_edge1__4_carry__0_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \pixel_y_reg[8]\(0),
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \rgb_out[23]_INST_0_i_1_1\(0),
      O(3 downto 0) => \NLW_left_edge1__4_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 1) => B"000",
      S(0) => \rgb_out[23]_INST_0_i_1_2\(0)
    );
left_edge1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => left_edge1_carry_n_0,
      CO(2) => left_edge1_carry_n_1,
      CO(1) => left_edge1_carry_n_2,
      CO(0) => left_edge1_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => \left_edge1_carry__0_0\(3 downto 0),
      O(3 downto 0) => NLW_left_edge1_carry_O_UNCONNECTED(3 downto 0),
      S(3 downto 0) => \left_edge1_carry__0_1\(3 downto 0)
    );
\left_edge1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => left_edge1_carry_n_0,
      CO(3 downto 1) => \NLW_left_edge1_carry__0_CO_UNCONNECTED\(3 downto 1),
      CO(0) => CO(0),
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \rgb_out[23]_INST_0_i_1\(0),
      O(3 downto 0) => \NLW_left_edge1_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 1) => B"000",
      S(0) => \rgb_out[23]_INST_0_i_1_0\(0)
    );
right_edge0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \x_max_reg[9]\(0),
      CO(2) => right_edge0_carry_n_1,
      CO(1) => right_edge0_carry_n_2,
      CO(0) => right_edge0_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => NLW_right_edge0_carry_O_UNCONNECTED(3 downto 0),
      S(3 downto 0) => \rgb_out[23]_INST_0_i_1_4\(3 downto 0)
    );
top_edge0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \y_min_reg[9]\(0),
      CO(2) => top_edge0_carry_n_1,
      CO(1) => top_edge0_carry_n_2,
      CO(0) => top_edge0_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => NLW_top_edge0_carry_O_UNCONNECTED(3 downto 0),
      S(3 downto 0) => \rgb_out[23]_INST_0_i_3_3\(3 downto 0)
    );
\top_edge1__6_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \top_edge1__6_carry_n_0\,
      CO(2) => \top_edge1__6_carry_n_1\,
      CO(1) => \top_edge1__6_carry_n_2\,
      CO(0) => \top_edge1__6_carry_n_3\,
      CYINIT => '1',
      DI(3 downto 0) => \top_edge1__6_carry__0_0\(3 downto 0),
      O(3 downto 0) => \NLW_top_edge1__6_carry_O_UNCONNECTED\(3 downto 0),
      S(3 downto 0) => \top_edge1__6_carry__0_1\(3 downto 0)
    );
\top_edge1__6_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \top_edge1__6_carry_n_0\,
      CO(3 downto 2) => \NLW_top_edge1__6_carry__0_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \pixel_x_reg[10]\(0),
      CO(0) => \top_edge1__6_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => \rgb_out[23]_INST_0_i_3_1\(1 downto 0),
      O(3 downto 0) => \NLW_top_edge1__6_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1 downto 0) => S(1 downto 0)
    );
top_edge1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => top_edge1_carry_n_0,
      CO(2) => top_edge1_carry_n_1,
      CO(1) => top_edge1_carry_n_2,
      CO(0) => top_edge1_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => \top_edge1_carry__0_0\(3 downto 0),
      O(3 downto 0) => NLW_top_edge1_carry_O_UNCONNECTED(3 downto 0),
      S(3 downto 0) => \top_edge1_carry__0_1\(3 downto 0)
    );
\top_edge1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => top_edge1_carry_n_0,
      CO(3 downto 2) => \NLW_top_edge1_carry__0_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \x_max_reg[10]\(0),
      CO(0) => \top_edge1_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => \rgb_out[23]_INST_0_i_3\(1 downto 0),
      O(3 downto 0) => \NLW_top_edge1_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1 downto 0) => \rgb_out[23]_INST_0_i_3_0\(1 downto 0)
    );
vertical_crosshair0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \pixel_x_reg[9]\(0),
      CO(2) => vertical_crosshair0_carry_n_1,
      CO(1) => vertical_crosshair0_carry_n_2,
      CO(0) => vertical_crosshair0_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => NLW_vertical_crosshair0_carry_O_UNCONNECTED(3 downto 0),
      S(3 downto 0) => \rgb_out[23]_INST_0_i_2_3\(3 downto 0)
    );
\vertical_crosshair1__4_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \vertical_crosshair1__4_carry_n_0\,
      CO(2) => \vertical_crosshair1__4_carry_n_1\,
      CO(1) => \vertical_crosshair1__4_carry_n_2\,
      CO(0) => \vertical_crosshair1__4_carry_n_3\,
      CYINIT => '1',
      DI(3 downto 0) => \vertical_crosshair1__4_carry__0_0\(3 downto 0),
      O(3 downto 0) => \NLW_vertical_crosshair1__4_carry_O_UNCONNECTED\(3 downto 0),
      S(3 downto 0) => \vertical_crosshair1__4_carry__0_1\(3 downto 0)
    );
\vertical_crosshair1__4_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \vertical_crosshair1__4_carry_n_0\,
      CO(3 downto 1) => \NLW_vertical_crosshair1__4_carry__0_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \pixel_y_reg[8]_1\(0),
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \rgb_out[23]_INST_0_i_2_1\(0),
      O(3 downto 0) => \NLW_vertical_crosshair1__4_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 1) => B"000",
      S(0) => \rgb_out[23]_INST_0_i_2_2\(0)
    );
vertical_crosshair1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => vertical_crosshair1_carry_n_0,
      CO(2) => vertical_crosshair1_carry_n_1,
      CO(1) => vertical_crosshair1_carry_n_2,
      CO(0) => vertical_crosshair1_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => \vertical_crosshair1_carry__0_0\(3 downto 0),
      O(3 downto 0) => NLW_vertical_crosshair1_carry_O_UNCONNECTED(3 downto 0),
      S(3 downto 0) => \vertical_crosshair1_carry__0_1\(3 downto 0)
    );
\vertical_crosshair1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => vertical_crosshair1_carry_n_0,
      CO(3 downto 1) => \NLW_vertical_crosshair1_carry__0_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \pixel_y_reg[8]_0\(0),
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \rgb_out[23]_INST_0_i_2\(0),
      O(3 downto 0) => \NLW_vertical_crosshair1_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 1) => B"000",
      S(0) => \rgb_out[23]_INST_0_i_2_0\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity object_tracker_system_object_tracker_top_0_0_object_tracker_top is
  port (
    object_valid_reg : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 9 downto 0 );
    \y_min_reg[9]\ : out STD_LOGIC_VECTOR ( 9 downto 0 );
    rgb_out : out STD_LOGIC_VECTOR ( 23 downto 0 );
    \x_min_reg[10]\ : out STD_LOGIC_VECTOR ( 10 downto 0 );
    \x_max_reg[10]\ : out STD_LOGIC_VECTOR ( 10 downto 0 );
    frame_count : out STD_LOGIC_VECTOR ( 31 downto 0 );
    object_valid_reg_0 : out STD_LOGIC;
    object_valid_reg_1 : out STD_LOGIC;
    object_valid_reg_2 : out STD_LOGIC;
    object_valid_reg_3 : out STD_LOGIC;
    object_valid_reg_4 : out STD_LOGIC;
    object_valid_reg_5 : out STD_LOGIC;
    object_valid_reg_6 : out STD_LOGIC;
    object_valid_reg_7 : out STD_LOGIC;
    y_center : out STD_LOGIC_VECTOR ( 1 downto 0 );
    x_center : out STD_LOGIC_VECTOR ( 10 downto 0 );
    pixel_result_valid : out STD_LOGIC;
    rgb_in : in STD_LOGIC_VECTOR ( 23 downto 0 );
    tracker_en : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    pixel_clk : in STD_LOGIC;
    overlay_en : in STD_LOGIC;
    vsync_in : in STD_LOGIC;
    de_in : in STD_LOGIC;
    b_max : in STD_LOGIC_VECTOR ( 7 downto 0 );
    g_max : in STD_LOGIC_VECTOR ( 7 downto 0 );
    r_max : in STD_LOGIC_VECTOR ( 7 downto 0 );
    g_min : in STD_LOGIC_VECTOR ( 7 downto 0 );
    b_min : in STD_LOGIC_VECTOR ( 7 downto 0 );
    r_min : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of object_tracker_system_object_tracker_top_0_0_object_tracker_top : entity is "object_tracker_top";
end object_tracker_system_object_tracker_top_0_0_object_tracker_top;

architecture STRUCTURE of object_tracker_system_object_tracker_top_0_0_object_tracker_top is
  signal \^q\ : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal bottom_edge0 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_0 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_100 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_101 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_102 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_103 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_104 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_105 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_106 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_107 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_108 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_109 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_110 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_111 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_112 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_113 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_125 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_126 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_127 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_128 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_129 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_130 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_131 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_132 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_133 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_134 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_145 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_146 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_147 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_148 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_160 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_161 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_162 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_163 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_164 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_165 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_166 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_167 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_168 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_169 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_17 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_18 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_181 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_182 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_183 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_184 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_185 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_186 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_189 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_19 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_190 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_191 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_192 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_193 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_196 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_197 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_198 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_199 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_2 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_20 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_204 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_205 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_206 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_207 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_208 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_209 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_210 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_211 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_212 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_213 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_216 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_217 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_218 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_219 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_222 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_223 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_224 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_225 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_226 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_227 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_228 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_229 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_236 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_237 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_238 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_239 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_240 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_241 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_242 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_243 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_244 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_245 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_246 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_247 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_251 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_252 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_3 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_4 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_5 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_55 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_56 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_57 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_58 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_59 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_6 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_60 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_61 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_62 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_63 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_64 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_65 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_66 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_67 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_68 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_69 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_70 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_71 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_72 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_73 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_74 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_75 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_76 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_77 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_78 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_79 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_80 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_81 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_82 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_83 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_84 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_85 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_86 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_87 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_88 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_89 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_90 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_91 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_92 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_93 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_94 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_95 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_96 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_97 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_98 : STD_LOGIC;
  signal bounding_box_tracker_insta_n_99 : STD_LOGIC;
  signal clear : STD_LOGIC;
  signal color_detected : STD_LOGIC;
  signal \^frame_count\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \frame_count[3]_i_2_n_0\ : STD_LOGIC;
  signal \frame_count_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \frame_count_reg[11]_i_1_n_1\ : STD_LOGIC;
  signal \frame_count_reg[11]_i_1_n_2\ : STD_LOGIC;
  signal \frame_count_reg[11]_i_1_n_3\ : STD_LOGIC;
  signal \frame_count_reg[11]_i_1_n_4\ : STD_LOGIC;
  signal \frame_count_reg[11]_i_1_n_5\ : STD_LOGIC;
  signal \frame_count_reg[11]_i_1_n_6\ : STD_LOGIC;
  signal \frame_count_reg[11]_i_1_n_7\ : STD_LOGIC;
  signal \frame_count_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \frame_count_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \frame_count_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \frame_count_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \frame_count_reg[15]_i_1_n_4\ : STD_LOGIC;
  signal \frame_count_reg[15]_i_1_n_5\ : STD_LOGIC;
  signal \frame_count_reg[15]_i_1_n_6\ : STD_LOGIC;
  signal \frame_count_reg[15]_i_1_n_7\ : STD_LOGIC;
  signal \frame_count_reg[19]_i_1_n_0\ : STD_LOGIC;
  signal \frame_count_reg[19]_i_1_n_1\ : STD_LOGIC;
  signal \frame_count_reg[19]_i_1_n_2\ : STD_LOGIC;
  signal \frame_count_reg[19]_i_1_n_3\ : STD_LOGIC;
  signal \frame_count_reg[19]_i_1_n_4\ : STD_LOGIC;
  signal \frame_count_reg[19]_i_1_n_5\ : STD_LOGIC;
  signal \frame_count_reg[19]_i_1_n_6\ : STD_LOGIC;
  signal \frame_count_reg[19]_i_1_n_7\ : STD_LOGIC;
  signal \frame_count_reg[23]_i_1_n_0\ : STD_LOGIC;
  signal \frame_count_reg[23]_i_1_n_1\ : STD_LOGIC;
  signal \frame_count_reg[23]_i_1_n_2\ : STD_LOGIC;
  signal \frame_count_reg[23]_i_1_n_3\ : STD_LOGIC;
  signal \frame_count_reg[23]_i_1_n_4\ : STD_LOGIC;
  signal \frame_count_reg[23]_i_1_n_5\ : STD_LOGIC;
  signal \frame_count_reg[23]_i_1_n_6\ : STD_LOGIC;
  signal \frame_count_reg[23]_i_1_n_7\ : STD_LOGIC;
  signal \frame_count_reg[27]_i_1_n_0\ : STD_LOGIC;
  signal \frame_count_reg[27]_i_1_n_1\ : STD_LOGIC;
  signal \frame_count_reg[27]_i_1_n_2\ : STD_LOGIC;
  signal \frame_count_reg[27]_i_1_n_3\ : STD_LOGIC;
  signal \frame_count_reg[27]_i_1_n_4\ : STD_LOGIC;
  signal \frame_count_reg[27]_i_1_n_5\ : STD_LOGIC;
  signal \frame_count_reg[27]_i_1_n_6\ : STD_LOGIC;
  signal \frame_count_reg[27]_i_1_n_7\ : STD_LOGIC;
  signal \frame_count_reg[31]_i_3_n_1\ : STD_LOGIC;
  signal \frame_count_reg[31]_i_3_n_2\ : STD_LOGIC;
  signal \frame_count_reg[31]_i_3_n_3\ : STD_LOGIC;
  signal \frame_count_reg[31]_i_3_n_4\ : STD_LOGIC;
  signal \frame_count_reg[31]_i_3_n_5\ : STD_LOGIC;
  signal \frame_count_reg[31]_i_3_n_6\ : STD_LOGIC;
  signal \frame_count_reg[31]_i_3_n_7\ : STD_LOGIC;
  signal \frame_count_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \frame_count_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \frame_count_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \frame_count_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \frame_count_reg[3]_i_1_n_4\ : STD_LOGIC;
  signal \frame_count_reg[3]_i_1_n_5\ : STD_LOGIC;
  signal \frame_count_reg[3]_i_1_n_6\ : STD_LOGIC;
  signal \frame_count_reg[3]_i_1_n_7\ : STD_LOGIC;
  signal \frame_count_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \frame_count_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \frame_count_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \frame_count_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \frame_count_reg[7]_i_1_n_4\ : STD_LOGIC;
  signal \frame_count_reg[7]_i_1_n_5\ : STD_LOGIC;
  signal \frame_count_reg[7]_i_1_n_6\ : STD_LOGIC;
  signal \frame_count_reg[7]_i_1_n_7\ : STD_LOGIC;
  signal frame_end : STD_LOGIC;
  signal frame_end_d1 : STD_LOGIC;
  signal frame_end_d2_i_1_n_0 : STD_LOGIC;
  signal frame_start : STD_LOGIC;
  signal horizontal_crosshair0 : STD_LOGIC;
  signal horizontal_crosshair1 : STD_LOGIC;
  signal horizontal_crosshair13_in : STD_LOGIC;
  signal left_edge0 : STD_LOGIC;
  signal left_edge1 : STD_LOGIC;
  signal left_edge10_in : STD_LOGIC;
  signal object_center_calculator_insta_n_0 : STD_LOGIC;
  signal object_center_calculator_insta_n_1 : STD_LOGIC;
  signal object_center_calculator_insta_n_10 : STD_LOGIC;
  signal object_center_calculator_insta_n_11 : STD_LOGIC;
  signal object_center_calculator_insta_n_12 : STD_LOGIC;
  signal object_center_calculator_insta_n_13 : STD_LOGIC;
  signal object_center_calculator_insta_n_14 : STD_LOGIC;
  signal object_center_calculator_insta_n_15 : STD_LOGIC;
  signal object_center_calculator_insta_n_16 : STD_LOGIC;
  signal object_center_calculator_insta_n_17 : STD_LOGIC;
  signal object_center_calculator_insta_n_18 : STD_LOGIC;
  signal object_center_calculator_insta_n_19 : STD_LOGIC;
  signal object_center_calculator_insta_n_2 : STD_LOGIC;
  signal object_center_calculator_insta_n_20 : STD_LOGIC;
  signal object_center_calculator_insta_n_3 : STD_LOGIC;
  signal object_center_calculator_insta_n_4 : STD_LOGIC;
  signal object_center_calculator_insta_n_5 : STD_LOGIC;
  signal object_center_calculator_insta_n_6 : STD_LOGIC;
  signal object_center_calculator_insta_n_7 : STD_LOGIC;
  signal object_center_calculator_insta_n_8 : STD_LOGIC;
  signal object_center_calculator_insta_n_9 : STD_LOGIC;
  signal \^object_valid_reg_0\ : STD_LOGIC;
  signal \^object_valid_reg_2\ : STD_LOGIC;
  signal \^object_valid_reg_3\ : STD_LOGIC;
  signal \^object_valid_reg_4\ : STD_LOGIC;
  signal \^object_valid_reg_5\ : STD_LOGIC;
  signal \^object_valid_reg_6\ : STD_LOGIC;
  signal \^object_valid_reg_7\ : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_0 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_14 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_26 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_27 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_28 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_29 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_30 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_31 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_32 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_33 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_34 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_35 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_36 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_37 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_38 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_39 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_40 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_41 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_42 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_43 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_44 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_45 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_46 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_47 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_48 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_49 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_50 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_51 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_52 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_53 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_54 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_55 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_56 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_57 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_58 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_59 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_60 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_61 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_62 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_63 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_64 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_65 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_66 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_67 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_68 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_69 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_70 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_71 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_72 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_73 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_74 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_75 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_76 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_77 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_78 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_79 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_80 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_81 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_82 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_83 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_84 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_85 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_86 : STD_LOGIC;
  signal pixel_coordinate_generator_insta_n_87 : STD_LOGIC;
  signal pixel_x : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal pixel_x0 : STD_LOGIC;
  signal pixel_y : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal right_edge0 : STD_LOGIC;
  signal top_edge0 : STD_LOGIC;
  signal top_edge1 : STD_LOGIC;
  signal top_edge11_in : STD_LOGIC;
  signal vertical_crosshair0 : STD_LOGIC;
  signal vertical_crosshair1 : STD_LOGIC;
  signal vertical_crosshair12_in : STD_LOGIC;
  signal \^x_center\ : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal \^x_max_reg[10]\ : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal x_max_work : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal \^x_min_reg[10]\ : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal x_min_work : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal \^y_center\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal y_max_work : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \^y_min_reg[9]\ : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal y_min_work : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \NLW_frame_count_reg[31]_i_3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \frame_count_reg[11]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \frame_count_reg[15]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \frame_count_reg[19]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \frame_count_reg[23]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \frame_count_reg[27]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \frame_count_reg[31]_i_3\ : label is 11;
  attribute ADDER_THRESHOLD of \frame_count_reg[3]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \frame_count_reg[7]_i_1\ : label is 11;
begin
  Q(9 downto 0) <= \^q\(9 downto 0);
  frame_count(31 downto 0) <= \^frame_count\(31 downto 0);
  object_valid_reg_0 <= \^object_valid_reg_0\;
  object_valid_reg_2 <= \^object_valid_reg_2\;
  object_valid_reg_3 <= \^object_valid_reg_3\;
  object_valid_reg_4 <= \^object_valid_reg_4\;
  object_valid_reg_5 <= \^object_valid_reg_5\;
  object_valid_reg_6 <= \^object_valid_reg_6\;
  object_valid_reg_7 <= \^object_valid_reg_7\;
  x_center(10 downto 0) <= \^x_center\(10 downto 0);
  \x_max_reg[10]\(10 downto 0) <= \^x_max_reg[10]\(10 downto 0);
  \x_min_reg[10]\(10 downto 0) <= \^x_min_reg[10]\(10 downto 0);
  y_center(1 downto 0) <= \^y_center\(1 downto 0);
  \y_min_reg[9]\(9 downto 0) <= \^y_min_reg[9]\(9 downto 0);
bounding_box_tracker_insta: entity work.object_tracker_system_object_tracker_top_0_0_bounding_box_tracker
     port map (
      CO(0) => left_edge1,
      D(10 downto 0) => x_min_work(10 downto 0),
      DI(3) => pixel_coordinate_generator_insta_n_32,
      DI(2) => pixel_coordinate_generator_insta_n_33,
      DI(1) => pixel_coordinate_generator_insta_n_34,
      DI(0) => pixel_coordinate_generator_insta_n_35,
      Q(9 downto 0) => pixel_y(9 downto 0),
      S(3) => pixel_coordinate_generator_insta_n_26,
      S(2) => pixel_coordinate_generator_insta_n_27,
      S(1) => pixel_coordinate_generator_insta_n_28,
      S(0) => pixel_coordinate_generator_insta_n_29,
      b_max(7 downto 0) => b_max(7 downto 0),
      \b_max[6]\(3) => bounding_box_tracker_insta_n_55,
      \b_max[6]\(2) => bounding_box_tracker_insta_n_56,
      \b_max[6]\(1) => bounding_box_tracker_insta_n_57,
      \b_max[6]\(0) => bounding_box_tracker_insta_n_58,
      b_min(7 downto 0) => b_min(7 downto 0),
      \b_min[7]\(3) => bounding_box_tracker_insta_n_91,
      \b_min[7]\(2) => bounding_box_tracker_insta_n_92,
      \b_min[7]\(1) => bounding_box_tracker_insta_n_93,
      \b_min[7]\(0) => bounding_box_tracker_insta_n_94,
      color_detected => color_detected,
      frame_end_d_reg_0 => pixel_coordinate_generator_insta_n_86,
      frame_start => frame_start,
      g_max(7 downto 0) => g_max(7 downto 0),
      \g_max[6]\(3) => bounding_box_tracker_insta_n_63,
      \g_max[6]\(2) => bounding_box_tracker_insta_n_64,
      \g_max[6]\(1) => bounding_box_tracker_insta_n_65,
      \g_max[6]\(0) => bounding_box_tracker_insta_n_66,
      g_min(7 downto 0) => g_min(7 downto 0),
      \g_min[7]\(3) => bounding_box_tracker_insta_n_83,
      \g_min[7]\(2) => bounding_box_tracker_insta_n_84,
      \g_min[7]\(1) => bounding_box_tracker_insta_n_85,
      \g_min[7]\(0) => bounding_box_tracker_insta_n_86,
      object_found_reg_0 => bounding_box_tracker_insta_n_0,
      object_found_reg_1 => pixel_coordinate_generator_insta_n_0,
      object_valid_reg_0 => object_valid_reg,
      object_valid_reg_1(0) => bounding_box_tracker_insta_n_2,
      object_valid_reg_10 => \^x_center\(2),
      object_valid_reg_11 => \^x_center\(3),
      object_valid_reg_12(1) => bounding_box_tracker_insta_n_226,
      object_valid_reg_12(0) => bounding_box_tracker_insta_n_227,
      object_valid_reg_13 => \^x_center\(8),
      object_valid_reg_14 => \^x_center\(9),
      object_valid_reg_15 => \^x_center\(6),
      object_valid_reg_16 => \^x_center\(7),
      object_valid_reg_17 => \^x_center\(4),
      object_valid_reg_18 => \^x_center\(5),
      object_valid_reg_19(1) => bounding_box_tracker_insta_n_246,
      object_valid_reg_19(0) => bounding_box_tracker_insta_n_247,
      object_valid_reg_2 => \^object_valid_reg_0\,
      object_valid_reg_3 => object_valid_reg_1,
      object_valid_reg_4 => \^object_valid_reg_2\,
      object_valid_reg_5 => \^object_valid_reg_3\,
      object_valid_reg_6 => \^object_valid_reg_4\,
      object_valid_reg_7 => \^object_valid_reg_5\,
      object_valid_reg_8 => \^object_valid_reg_6\,
      object_valid_reg_9 => \^object_valid_reg_7\,
      overlay_en => overlay_en,
      pixel_clk => pixel_clk,
      pixel_x0 => pixel_x0,
      \pixel_x_reg[10]\(1) => bounding_box_tracker_insta_n_228,
      \pixel_x_reg[10]\(0) => bounding_box_tracker_insta_n_229,
      \pixel_x_reg[10]_0\(1) => bounding_box_tracker_insta_n_244,
      \pixel_x_reg[10]_0\(0) => bounding_box_tracker_insta_n_245,
      \pixel_x_reg[6]\(3) => bounding_box_tracker_insta_n_222,
      \pixel_x_reg[6]\(2) => bounding_box_tracker_insta_n_223,
      \pixel_x_reg[6]\(1) => bounding_box_tracker_insta_n_224,
      \pixel_x_reg[6]\(0) => bounding_box_tracker_insta_n_225,
      \pixel_x_reg[6]_0\(3) => bounding_box_tracker_insta_n_240,
      \pixel_x_reg[6]_0\(2) => bounding_box_tracker_insta_n_241,
      \pixel_x_reg[6]_0\(1) => bounding_box_tracker_insta_n_242,
      \pixel_x_reg[6]_0\(0) => bounding_box_tracker_insta_n_243,
      \pixel_x_reg[7]\(3) => bounding_box_tracker_insta_n_216,
      \pixel_x_reg[7]\(2) => bounding_box_tracker_insta_n_217,
      \pixel_x_reg[7]\(1) => bounding_box_tracker_insta_n_218,
      \pixel_x_reg[7]\(0) => bounding_box_tracker_insta_n_219,
      \pixel_x_reg[7]_0\(3) => bounding_box_tracker_insta_n_236,
      \pixel_x_reg[7]_0\(2) => bounding_box_tracker_insta_n_237,
      \pixel_x_reg[7]_0\(1) => bounding_box_tracker_insta_n_238,
      \pixel_x_reg[7]_0\(0) => bounding_box_tracker_insta_n_239,
      \pixel_x_reg[9]\(0) => bounding_box_tracker_insta_n_251,
      \pixel_y_reg[6]\(3) => bounding_box_tracker_insta_n_196,
      \pixel_y_reg[6]\(2) => bounding_box_tracker_insta_n_197,
      \pixel_y_reg[6]\(1) => bounding_box_tracker_insta_n_198,
      \pixel_y_reg[6]\(0) => bounding_box_tracker_insta_n_199,
      \pixel_y_reg[6]_0\(3) => bounding_box_tracker_insta_n_204,
      \pixel_y_reg[6]_0\(2) => bounding_box_tracker_insta_n_205,
      \pixel_y_reg[6]_0\(1) => bounding_box_tracker_insta_n_206,
      \pixel_y_reg[6]_0\(0) => bounding_box_tracker_insta_n_207,
      \pixel_y_reg[7]\(3) => bounding_box_tracker_insta_n_190,
      \pixel_y_reg[7]\(2) => bounding_box_tracker_insta_n_191,
      \pixel_y_reg[7]\(1) => bounding_box_tracker_insta_n_192,
      \pixel_y_reg[7]\(0) => bounding_box_tracker_insta_n_193,
      \pixel_y_reg[7]_0\(3) => bounding_box_tracker_insta_n_208,
      \pixel_y_reg[7]_0\(2) => bounding_box_tracker_insta_n_209,
      \pixel_y_reg[7]_0\(1) => bounding_box_tracker_insta_n_210,
      \pixel_y_reg[7]_0\(0) => bounding_box_tracker_insta_n_211,
      \pixel_y_reg[8]\(0) => bounding_box_tracker_insta_n_189,
      \pixel_y_reg[8]_0\(0) => bounding_box_tracker_insta_n_213,
      \pixel_y_reg[9]\(0) => bounding_box_tracker_insta_n_186,
      \pixel_y_reg[9]_0\(0) => bounding_box_tracker_insta_n_212,
      r_max(7 downto 0) => r_max(7 downto 0),
      \r_max[6]\(3) => bounding_box_tracker_insta_n_71,
      \r_max[6]\(2) => bounding_box_tracker_insta_n_72,
      \r_max[6]\(1) => bounding_box_tracker_insta_n_73,
      \r_max[6]\(0) => bounding_box_tracker_insta_n_74,
      r_min(7 downto 0) => r_min(7 downto 0),
      \r_min[7]\(3) => bounding_box_tracker_insta_n_99,
      \r_min[7]\(2) => bounding_box_tracker_insta_n_100,
      \r_min[7]\(1) => bounding_box_tracker_insta_n_101,
      \r_min[7]\(0) => bounding_box_tracker_insta_n_102,
      rgb_in(23 downto 0) => rgb_in(23 downto 0),
      \rgb_in[14]\(3) => bounding_box_tracker_insta_n_79,
      \rgb_in[14]\(2) => bounding_box_tracker_insta_n_80,
      \rgb_in[14]\(1) => bounding_box_tracker_insta_n_81,
      \rgb_in[14]\(0) => bounding_box_tracker_insta_n_82,
      \rgb_in[15]\(3) => bounding_box_tracker_insta_n_67,
      \rgb_in[15]\(2) => bounding_box_tracker_insta_n_68,
      \rgb_in[15]\(1) => bounding_box_tracker_insta_n_69,
      \rgb_in[15]\(0) => bounding_box_tracker_insta_n_70,
      \rgb_in[22]\(3) => bounding_box_tracker_insta_n_95,
      \rgb_in[22]\(2) => bounding_box_tracker_insta_n_96,
      \rgb_in[22]\(1) => bounding_box_tracker_insta_n_97,
      \rgb_in[22]\(0) => bounding_box_tracker_insta_n_98,
      \rgb_in[23]\(3) => bounding_box_tracker_insta_n_75,
      \rgb_in[23]\(2) => bounding_box_tracker_insta_n_76,
      \rgb_in[23]\(1) => bounding_box_tracker_insta_n_77,
      \rgb_in[23]\(0) => bounding_box_tracker_insta_n_78,
      \rgb_in[6]\(3) => bounding_box_tracker_insta_n_87,
      \rgb_in[6]\(2) => bounding_box_tracker_insta_n_88,
      \rgb_in[6]\(1) => bounding_box_tracker_insta_n_89,
      \rgb_in[6]\(0) => bounding_box_tracker_insta_n_90,
      \rgb_in[7]\(3) => bounding_box_tracker_insta_n_59,
      \rgb_in[7]\(2) => bounding_box_tracker_insta_n_60,
      \rgb_in[7]\(1) => bounding_box_tracker_insta_n_61,
      \rgb_in[7]\(0) => bounding_box_tracker_insta_n_62,
      rgb_out(23 downto 0) => rgb_out(23 downto 0),
      \rgb_out[23]_INST_0_i_1_0\(0) => top_edge1,
      \rgb_out[23]_INST_0_i_1_1\(0) => top_edge11_in,
      \rgb_out[23]_INST_0_i_1_2\(0) => top_edge0,
      \rgb_out[23]_INST_0_i_1_3\(0) => bottom_edge0,
      \rgb_out[23]_INST_0_i_2_0\(0) => horizontal_crosshair1,
      \rgb_out[23]_INST_0_i_2_1\(0) => horizontal_crosshair13_in,
      \rgb_out[23]_INST_0_i_2_2\(0) => horizontal_crosshair0,
      \rgb_out[8]\(0) => left_edge10_in,
      \rgb_out[8]_0\(0) => right_edge0,
      \rgb_out[8]_1\(0) => left_edge0,
      \rgb_out[8]_2\(0) => vertical_crosshair1,
      \rgb_out[8]_3\(0) => vertical_crosshair12_in,
      \rgb_out[8]_4\(0) => vertical_crosshair0,
      rst_n => rst_n,
      tracker_en => tracker_en,
      vertical_crosshair0_carry(10 downto 0) => pixel_x(10 downto 0),
      vsync_in => vsync_in,
      x_center(2) => \^x_center\(10),
      x_center(1 downto 0) => \^x_center\(1 downto 0),
      \x_center[10]\(2) => object_center_calculator_insta_n_18,
      \x_center[10]\(1) => object_center_calculator_insta_n_19,
      \x_center[10]\(0) => object_center_calculator_insta_n_20,
      \x_center[2]\(3) => object_center_calculator_insta_n_10,
      \x_center[2]\(2) => object_center_calculator_insta_n_11,
      \x_center[2]\(1) => object_center_calculator_insta_n_12,
      \x_center[2]\(0) => object_center_calculator_insta_n_13,
      \x_center[6]\(3) => object_center_calculator_insta_n_14,
      \x_center[6]\(2) => object_center_calculator_insta_n_15,
      \x_center[6]\(1) => object_center_calculator_insta_n_16,
      \x_center[6]\(0) => object_center_calculator_insta_n_17,
      \x_max_reg[10]_0\(10 downto 0) => \^x_max_reg[10]\(10 downto 0),
      \x_max_reg[10]_1\(1) => bounding_box_tracker_insta_n_164,
      \x_max_reg[10]_1\(0) => bounding_box_tracker_insta_n_165,
      \x_max_reg[6]_0\(3) => bounding_box_tracker_insta_n_145,
      \x_max_reg[6]_0\(2) => bounding_box_tracker_insta_n_146,
      \x_max_reg[6]_0\(1) => bounding_box_tracker_insta_n_147,
      \x_max_reg[6]_0\(0) => bounding_box_tracker_insta_n_148,
      \x_max_reg[9]_0\(3) => bounding_box_tracker_insta_n_160,
      \x_max_reg[9]_0\(2) => bounding_box_tracker_insta_n_161,
      \x_max_reg[9]_0\(1) => bounding_box_tracker_insta_n_162,
      \x_max_reg[9]_0\(0) => bounding_box_tracker_insta_n_163,
      \x_max_work_reg[0]_0\(1) => pixel_coordinate_generator_insta_n_36,
      \x_max_work_reg[0]_0\(0) => pixel_coordinate_generator_insta_n_37,
      \x_max_work_reg[10]_0\(10 downto 0) => x_max_work(10 downto 0),
      \x_min_reg[10]_0\(10 downto 0) => \^x_min_reg[10]\(10 downto 0),
      \x_min_reg[10]_1\(0) => bounding_box_tracker_insta_n_252,
      \x_min_reg[9]_0\(3) => bounding_box_tracker_insta_n_166,
      \x_min_reg[9]_0\(2) => bounding_box_tracker_insta_n_167,
      \x_min_reg[9]_0\(1) => bounding_box_tracker_insta_n_168,
      \x_min_reg[9]_0\(0) => bounding_box_tracker_insta_n_169,
      \x_min_work_reg[0]_0\(1) => pixel_coordinate_generator_insta_n_30,
      \x_min_work_reg[0]_0\(0) => pixel_coordinate_generator_insta_n_31,
      \x_min_work_reg[10]_0\(10) => bounding_box_tracker_insta_n_103,
      \x_min_work_reg[10]_0\(9) => bounding_box_tracker_insta_n_104,
      \x_min_work_reg[10]_0\(8) => bounding_box_tracker_insta_n_105,
      \x_min_work_reg[10]_0\(7) => bounding_box_tracker_insta_n_106,
      \x_min_work_reg[10]_0\(6) => bounding_box_tracker_insta_n_107,
      \x_min_work_reg[10]_0\(5) => bounding_box_tracker_insta_n_108,
      \x_min_work_reg[10]_0\(4) => bounding_box_tracker_insta_n_109,
      \x_min_work_reg[10]_0\(3) => bounding_box_tracker_insta_n_110,
      \x_min_work_reg[10]_0\(2) => bounding_box_tracker_insta_n_111,
      \x_min_work_reg[10]_0\(1) => bounding_box_tracker_insta_n_112,
      \x_min_work_reg[10]_0\(0) => bounding_box_tracker_insta_n_113,
      y_center(1 downto 0) => \^y_center\(1 downto 0),
      \y_center[2]\(3) => object_center_calculator_insta_n_0,
      \y_center[2]\(2) => object_center_calculator_insta_n_1,
      \y_center[2]\(1) => object_center_calculator_insta_n_2,
      \y_center[2]\(0) => object_center_calculator_insta_n_3,
      \y_center[6]\(3) => object_center_calculator_insta_n_4,
      \y_center[6]\(2) => object_center_calculator_insta_n_5,
      \y_center[6]\(1) => object_center_calculator_insta_n_6,
      \y_center[6]\(0) => object_center_calculator_insta_n_7,
      \y_center[9]\(1) => object_center_calculator_insta_n_8,
      \y_center[9]\(0) => object_center_calculator_insta_n_9,
      \y_max_reg[6]_0\(3) => bounding_box_tracker_insta_n_181,
      \y_max_reg[6]_0\(2) => bounding_box_tracker_insta_n_182,
      \y_max_reg[6]_0\(1) => bounding_box_tracker_insta_n_183,
      \y_max_reg[6]_0\(0) => bounding_box_tracker_insta_n_184,
      \y_max_reg[8]_0\(0) => bounding_box_tracker_insta_n_185,
      \y_max_reg[9]_0\(3) => bounding_box_tracker_insta_n_3,
      \y_max_reg[9]_0\(2) => bounding_box_tracker_insta_n_4,
      \y_max_reg[9]_0\(1) => bounding_box_tracker_insta_n_5,
      \y_max_reg[9]_0\(0) => bounding_box_tracker_insta_n_6,
      \y_max_reg[9]_1\(9 downto 0) => \^q\(9 downto 0),
      \y_max_work0_carry__0_0\(3) => pixel_coordinate_generator_insta_n_43,
      \y_max_work0_carry__0_0\(2) => pixel_coordinate_generator_insta_n_44,
      \y_max_work0_carry__0_0\(1) => pixel_coordinate_generator_insta_n_45,
      \y_max_work0_carry__0_0\(0) => pixel_coordinate_generator_insta_n_46,
      \y_max_work_reg[0]_0\(0) => pixel_coordinate_generator_insta_n_47,
      \y_max_work_reg[9]_0\(9 downto 0) => y_max_work(9 downto 0),
      \y_min_reg[9]_0\(3) => bounding_box_tracker_insta_n_17,
      \y_min_reg[9]_0\(2) => bounding_box_tracker_insta_n_18,
      \y_min_reg[9]_0\(1) => bounding_box_tracker_insta_n_19,
      \y_min_reg[9]_0\(0) => bounding_box_tracker_insta_n_20,
      \y_min_reg[9]_1\(9 downto 0) => \^y_min_reg[9]\(9 downto 0),
      \y_min_work0_carry__0_0\(3) => pixel_coordinate_generator_insta_n_38,
      \y_min_work0_carry__0_0\(2) => pixel_coordinate_generator_insta_n_39,
      \y_min_work0_carry__0_0\(1) => pixel_coordinate_generator_insta_n_40,
      \y_min_work0_carry__0_0\(0) => pixel_coordinate_generator_insta_n_41,
      \y_min_work_reg[0]_0\(0) => pixel_coordinate_generator_insta_n_42,
      \y_min_work_reg[9]_0\(9) => bounding_box_tracker_insta_n_125,
      \y_min_work_reg[9]_0\(8) => bounding_box_tracker_insta_n_126,
      \y_min_work_reg[9]_0\(7) => bounding_box_tracker_insta_n_127,
      \y_min_work_reg[9]_0\(6) => bounding_box_tracker_insta_n_128,
      \y_min_work_reg[9]_0\(5) => bounding_box_tracker_insta_n_129,
      \y_min_work_reg[9]_0\(4) => bounding_box_tracker_insta_n_130,
      \y_min_work_reg[9]_0\(3) => bounding_box_tracker_insta_n_131,
      \y_min_work_reg[9]_0\(2) => bounding_box_tracker_insta_n_132,
      \y_min_work_reg[9]_0\(1) => bounding_box_tracker_insta_n_133,
      \y_min_work_reg[9]_0\(0) => bounding_box_tracker_insta_n_134,
      \y_min_work_reg[9]_1\(9 downto 0) => y_min_work(9 downto 0)
    );
color_detector_insta: entity work.object_tracker_system_object_tracker_top_0_0_color_detector
     port map (
      D(10 downto 0) => x_min_work(10 downto 0),
      Q(9 downto 0) => pixel_y(9 downto 0),
      color_detected => color_detected,
      pixel_x0 => pixel_x0,
      \pixel_y_reg[9]\(9 downto 0) => y_min_work(9 downto 0),
      tracker_en => tracker_en,
      \x_min_work[10]_i_4_0\(3) => bounding_box_tracker_insta_n_79,
      \x_min_work[10]_i_4_0\(2) => bounding_box_tracker_insta_n_80,
      \x_min_work[10]_i_4_0\(1) => bounding_box_tracker_insta_n_81,
      \x_min_work[10]_i_4_0\(0) => bounding_box_tracker_insta_n_82,
      \x_min_work[10]_i_4_1\(3) => bounding_box_tracker_insta_n_83,
      \x_min_work[10]_i_4_1\(2) => bounding_box_tracker_insta_n_84,
      \x_min_work[10]_i_4_1\(1) => bounding_box_tracker_insta_n_85,
      \x_min_work[10]_i_4_1\(0) => bounding_box_tracker_insta_n_86,
      \x_min_work[10]_i_4_2\(3) => bounding_box_tracker_insta_n_87,
      \x_min_work[10]_i_4_2\(2) => bounding_box_tracker_insta_n_88,
      \x_min_work[10]_i_4_2\(1) => bounding_box_tracker_insta_n_89,
      \x_min_work[10]_i_4_2\(0) => bounding_box_tracker_insta_n_90,
      \x_min_work[10]_i_4_3\(3) => bounding_box_tracker_insta_n_91,
      \x_min_work[10]_i_4_3\(2) => bounding_box_tracker_insta_n_92,
      \x_min_work[10]_i_4_3\(1) => bounding_box_tracker_insta_n_93,
      \x_min_work[10]_i_4_3\(0) => bounding_box_tracker_insta_n_94,
      \x_min_work[10]_i_4_4\(3) => bounding_box_tracker_insta_n_95,
      \x_min_work[10]_i_4_4\(2) => bounding_box_tracker_insta_n_96,
      \x_min_work[10]_i_4_4\(1) => bounding_box_tracker_insta_n_97,
      \x_min_work[10]_i_4_4\(0) => bounding_box_tracker_insta_n_98,
      \x_min_work[10]_i_4_5\(3) => bounding_box_tracker_insta_n_99,
      \x_min_work[10]_i_4_5\(2) => bounding_box_tracker_insta_n_100,
      \x_min_work[10]_i_4_5\(1) => bounding_box_tracker_insta_n_101,
      \x_min_work[10]_i_4_5\(0) => bounding_box_tracker_insta_n_102,
      \x_min_work[10]_i_6_0\(3) => bounding_box_tracker_insta_n_55,
      \x_min_work[10]_i_6_0\(2) => bounding_box_tracker_insta_n_56,
      \x_min_work[10]_i_6_0\(1) => bounding_box_tracker_insta_n_57,
      \x_min_work[10]_i_6_0\(0) => bounding_box_tracker_insta_n_58,
      \x_min_work[10]_i_6_1\(3) => bounding_box_tracker_insta_n_59,
      \x_min_work[10]_i_6_1\(2) => bounding_box_tracker_insta_n_60,
      \x_min_work[10]_i_6_1\(1) => bounding_box_tracker_insta_n_61,
      \x_min_work[10]_i_6_1\(0) => bounding_box_tracker_insta_n_62,
      \x_min_work[10]_i_6_2\(3) => bounding_box_tracker_insta_n_63,
      \x_min_work[10]_i_6_2\(2) => bounding_box_tracker_insta_n_64,
      \x_min_work[10]_i_6_2\(1) => bounding_box_tracker_insta_n_65,
      \x_min_work[10]_i_6_2\(0) => bounding_box_tracker_insta_n_66,
      \x_min_work[10]_i_6_3\(3) => bounding_box_tracker_insta_n_67,
      \x_min_work[10]_i_6_3\(2) => bounding_box_tracker_insta_n_68,
      \x_min_work[10]_i_6_3\(1) => bounding_box_tracker_insta_n_69,
      \x_min_work[10]_i_6_3\(0) => bounding_box_tracker_insta_n_70,
      \x_min_work[10]_i_6_4\(3) => bounding_box_tracker_insta_n_71,
      \x_min_work[10]_i_6_4\(2) => bounding_box_tracker_insta_n_72,
      \x_min_work[10]_i_6_4\(1) => bounding_box_tracker_insta_n_73,
      \x_min_work[10]_i_6_4\(0) => bounding_box_tracker_insta_n_74,
      \x_min_work[10]_i_6_5\(3) => bounding_box_tracker_insta_n_75,
      \x_min_work[10]_i_6_5\(2) => bounding_box_tracker_insta_n_76,
      \x_min_work[10]_i_6_5\(1) => bounding_box_tracker_insta_n_77,
      \x_min_work[10]_i_6_5\(0) => bounding_box_tracker_insta_n_78,
      \x_min_work_reg[10]\(10 downto 0) => pixel_x(10 downto 0),
      \y_min_work_reg[0]\ => pixel_coordinate_generator_insta_n_14
    );
\frame_count[31]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst_n,
      O => clear
    );
\frame_count[3]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^frame_count\(0),
      O => \frame_count[3]_i_2_n_0\
    );
\frame_count_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[3]_i_1_n_7\,
      Q => \^frame_count\(0),
      R => clear
    );
\frame_count_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[11]_i_1_n_5\,
      Q => \^frame_count\(10),
      R => clear
    );
\frame_count_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[11]_i_1_n_4\,
      Q => \^frame_count\(11),
      R => clear
    );
\frame_count_reg[11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \frame_count_reg[7]_i_1_n_0\,
      CO(3) => \frame_count_reg[11]_i_1_n_0\,
      CO(2) => \frame_count_reg[11]_i_1_n_1\,
      CO(1) => \frame_count_reg[11]_i_1_n_2\,
      CO(0) => \frame_count_reg[11]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \frame_count_reg[11]_i_1_n_4\,
      O(2) => \frame_count_reg[11]_i_1_n_5\,
      O(1) => \frame_count_reg[11]_i_1_n_6\,
      O(0) => \frame_count_reg[11]_i_1_n_7\,
      S(3 downto 0) => \^frame_count\(11 downto 8)
    );
\frame_count_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[15]_i_1_n_7\,
      Q => \^frame_count\(12),
      R => clear
    );
\frame_count_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[15]_i_1_n_6\,
      Q => \^frame_count\(13),
      R => clear
    );
\frame_count_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[15]_i_1_n_5\,
      Q => \^frame_count\(14),
      R => clear
    );
\frame_count_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[15]_i_1_n_4\,
      Q => \^frame_count\(15),
      R => clear
    );
\frame_count_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \frame_count_reg[11]_i_1_n_0\,
      CO(3) => \frame_count_reg[15]_i_1_n_0\,
      CO(2) => \frame_count_reg[15]_i_1_n_1\,
      CO(1) => \frame_count_reg[15]_i_1_n_2\,
      CO(0) => \frame_count_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \frame_count_reg[15]_i_1_n_4\,
      O(2) => \frame_count_reg[15]_i_1_n_5\,
      O(1) => \frame_count_reg[15]_i_1_n_6\,
      O(0) => \frame_count_reg[15]_i_1_n_7\,
      S(3 downto 0) => \^frame_count\(15 downto 12)
    );
\frame_count_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[19]_i_1_n_7\,
      Q => \^frame_count\(16),
      R => clear
    );
\frame_count_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[19]_i_1_n_6\,
      Q => \^frame_count\(17),
      R => clear
    );
\frame_count_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[19]_i_1_n_5\,
      Q => \^frame_count\(18),
      R => clear
    );
\frame_count_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[19]_i_1_n_4\,
      Q => \^frame_count\(19),
      R => clear
    );
\frame_count_reg[19]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \frame_count_reg[15]_i_1_n_0\,
      CO(3) => \frame_count_reg[19]_i_1_n_0\,
      CO(2) => \frame_count_reg[19]_i_1_n_1\,
      CO(1) => \frame_count_reg[19]_i_1_n_2\,
      CO(0) => \frame_count_reg[19]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \frame_count_reg[19]_i_1_n_4\,
      O(2) => \frame_count_reg[19]_i_1_n_5\,
      O(1) => \frame_count_reg[19]_i_1_n_6\,
      O(0) => \frame_count_reg[19]_i_1_n_7\,
      S(3 downto 0) => \^frame_count\(19 downto 16)
    );
\frame_count_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[3]_i_1_n_6\,
      Q => \^frame_count\(1),
      R => clear
    );
\frame_count_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[23]_i_1_n_7\,
      Q => \^frame_count\(20),
      R => clear
    );
\frame_count_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[23]_i_1_n_6\,
      Q => \^frame_count\(21),
      R => clear
    );
\frame_count_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[23]_i_1_n_5\,
      Q => \^frame_count\(22),
      R => clear
    );
\frame_count_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[23]_i_1_n_4\,
      Q => \^frame_count\(23),
      R => clear
    );
\frame_count_reg[23]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \frame_count_reg[19]_i_1_n_0\,
      CO(3) => \frame_count_reg[23]_i_1_n_0\,
      CO(2) => \frame_count_reg[23]_i_1_n_1\,
      CO(1) => \frame_count_reg[23]_i_1_n_2\,
      CO(0) => \frame_count_reg[23]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \frame_count_reg[23]_i_1_n_4\,
      O(2) => \frame_count_reg[23]_i_1_n_5\,
      O(1) => \frame_count_reg[23]_i_1_n_6\,
      O(0) => \frame_count_reg[23]_i_1_n_7\,
      S(3 downto 0) => \^frame_count\(23 downto 20)
    );
\frame_count_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[27]_i_1_n_7\,
      Q => \^frame_count\(24),
      R => clear
    );
\frame_count_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[27]_i_1_n_6\,
      Q => \^frame_count\(25),
      R => clear
    );
\frame_count_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[27]_i_1_n_5\,
      Q => \^frame_count\(26),
      R => clear
    );
\frame_count_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[27]_i_1_n_4\,
      Q => \^frame_count\(27),
      R => clear
    );
\frame_count_reg[27]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \frame_count_reg[23]_i_1_n_0\,
      CO(3) => \frame_count_reg[27]_i_1_n_0\,
      CO(2) => \frame_count_reg[27]_i_1_n_1\,
      CO(1) => \frame_count_reg[27]_i_1_n_2\,
      CO(0) => \frame_count_reg[27]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \frame_count_reg[27]_i_1_n_4\,
      O(2) => \frame_count_reg[27]_i_1_n_5\,
      O(1) => \frame_count_reg[27]_i_1_n_6\,
      O(0) => \frame_count_reg[27]_i_1_n_7\,
      S(3 downto 0) => \^frame_count\(27 downto 24)
    );
\frame_count_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[31]_i_3_n_7\,
      Q => \^frame_count\(28),
      R => clear
    );
\frame_count_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[31]_i_3_n_6\,
      Q => \^frame_count\(29),
      R => clear
    );
\frame_count_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[3]_i_1_n_5\,
      Q => \^frame_count\(2),
      R => clear
    );
\frame_count_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[31]_i_3_n_5\,
      Q => \^frame_count\(30),
      R => clear
    );
\frame_count_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[31]_i_3_n_4\,
      Q => \^frame_count\(31),
      R => clear
    );
\frame_count_reg[31]_i_3\: unisim.vcomponents.CARRY4
     port map (
      CI => \frame_count_reg[27]_i_1_n_0\,
      CO(3) => \NLW_frame_count_reg[31]_i_3_CO_UNCONNECTED\(3),
      CO(2) => \frame_count_reg[31]_i_3_n_1\,
      CO(1) => \frame_count_reg[31]_i_3_n_2\,
      CO(0) => \frame_count_reg[31]_i_3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \frame_count_reg[31]_i_3_n_4\,
      O(2) => \frame_count_reg[31]_i_3_n_5\,
      O(1) => \frame_count_reg[31]_i_3_n_6\,
      O(0) => \frame_count_reg[31]_i_3_n_7\,
      S(3 downto 0) => \^frame_count\(31 downto 28)
    );
\frame_count_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[3]_i_1_n_4\,
      Q => \^frame_count\(3),
      R => clear
    );
\frame_count_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \frame_count_reg[3]_i_1_n_0\,
      CO(2) => \frame_count_reg[3]_i_1_n_1\,
      CO(1) => \frame_count_reg[3]_i_1_n_2\,
      CO(0) => \frame_count_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \frame_count_reg[3]_i_1_n_4\,
      O(2) => \frame_count_reg[3]_i_1_n_5\,
      O(1) => \frame_count_reg[3]_i_1_n_6\,
      O(0) => \frame_count_reg[3]_i_1_n_7\,
      S(3 downto 1) => \^frame_count\(3 downto 1),
      S(0) => \frame_count[3]_i_2_n_0\
    );
\frame_count_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[7]_i_1_n_7\,
      Q => \^frame_count\(4),
      R => clear
    );
\frame_count_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[7]_i_1_n_6\,
      Q => \^frame_count\(5),
      R => clear
    );
\frame_count_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[7]_i_1_n_5\,
      Q => \^frame_count\(6),
      R => clear
    );
\frame_count_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[7]_i_1_n_4\,
      Q => \^frame_count\(7),
      R => clear
    );
\frame_count_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \frame_count_reg[3]_i_1_n_0\,
      CO(3) => \frame_count_reg[7]_i_1_n_0\,
      CO(2) => \frame_count_reg[7]_i_1_n_1\,
      CO(1) => \frame_count_reg[7]_i_1_n_2\,
      CO(0) => \frame_count_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \frame_count_reg[7]_i_1_n_4\,
      O(2) => \frame_count_reg[7]_i_1_n_5\,
      O(1) => \frame_count_reg[7]_i_1_n_6\,
      O(0) => \frame_count_reg[7]_i_1_n_7\,
      S(3 downto 0) => \^frame_count\(7 downto 4)
    );
\frame_count_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[11]_i_1_n_7\,
      Q => \^frame_count\(8),
      R => clear
    );
\frame_count_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => frame_end,
      D => \frame_count_reg[11]_i_1_n_6\,
      Q => \^frame_count\(9),
      R => clear
    );
frame_end_d1_reg: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => '1',
      D => pixel_coordinate_generator_insta_n_87,
      Q => frame_end_d1,
      R => '0'
    );
frame_end_d2_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => frame_end_d1,
      I1 => rst_n,
      O => frame_end_d2_i_1_n_0
    );
frame_end_d2_reg: unisim.vcomponents.FDRE
     port map (
      C => pixel_clk,
      CE => '1',
      D => frame_end_d2_i_1_n_0,
      Q => pixel_result_valid,
      R => '0'
    );
object_center_calculator_insta: entity work.object_tracker_system_object_tracker_top_0_0_object_center_calculator
     port map (
      Q(9 downto 0) => \^q\(9 downto 0),
      \x_center[10]_INST_0_i_1\(10 downto 0) => \^x_min_reg[10]\(10 downto 0),
      \x_center[10]_INST_0_i_1_0\(10 downto 0) => \^x_max_reg[10]\(10 downto 0),
      \x_min_reg[10]\(2) => object_center_calculator_insta_n_18,
      \x_min_reg[10]\(1) => object_center_calculator_insta_n_19,
      \x_min_reg[10]\(0) => object_center_calculator_insta_n_20,
      \x_min_reg[3]\(3) => object_center_calculator_insta_n_10,
      \x_min_reg[3]\(2) => object_center_calculator_insta_n_11,
      \x_min_reg[3]\(1) => object_center_calculator_insta_n_12,
      \x_min_reg[3]\(0) => object_center_calculator_insta_n_13,
      \x_min_reg[7]\(3) => object_center_calculator_insta_n_14,
      \x_min_reg[7]\(2) => object_center_calculator_insta_n_15,
      \x_min_reg[7]\(1) => object_center_calculator_insta_n_16,
      \x_min_reg[7]\(0) => object_center_calculator_insta_n_17,
      \y_center[9]_INST_0_i_1\(9 downto 0) => \^y_min_reg[9]\(9 downto 0),
      \y_min_reg[3]\(3) => object_center_calculator_insta_n_0,
      \y_min_reg[3]\(2) => object_center_calculator_insta_n_1,
      \y_min_reg[3]\(1) => object_center_calculator_insta_n_2,
      \y_min_reg[3]\(0) => object_center_calculator_insta_n_3,
      \y_min_reg[7]\(3) => object_center_calculator_insta_n_4,
      \y_min_reg[7]\(2) => object_center_calculator_insta_n_5,
      \y_min_reg[7]\(1) => object_center_calculator_insta_n_6,
      \y_min_reg[7]\(0) => object_center_calculator_insta_n_7,
      \y_min_reg[9]\(1) => object_center_calculator_insta_n_8,
      \y_min_reg[9]\(0) => object_center_calculator_insta_n_9
    );
pixel_coordinate_generator_insta: entity work.object_tracker_system_object_tracker_top_0_0_pixel_coordinate_generator
     port map (
      DI(3) => pixel_coordinate_generator_insta_n_32,
      DI(2) => pixel_coordinate_generator_insta_n_33,
      DI(1) => pixel_coordinate_generator_insta_n_34,
      DI(0) => pixel_coordinate_generator_insta_n_35,
      Q(10 downto 0) => pixel_x(10 downto 0),
      S(3) => pixel_coordinate_generator_insta_n_26,
      S(2) => pixel_coordinate_generator_insta_n_27,
      S(1) => pixel_coordinate_generator_insta_n_28,
      S(0) => pixel_coordinate_generator_insta_n_29,
      color_detected => color_detected,
      de_in => de_in,
      frame_end => frame_end,
      frame_start => frame_start,
      horizontal_crosshair0_carry => \^object_valid_reg_6\,
      horizontal_crosshair0_carry_0 => \^object_valid_reg_4\,
      horizontal_crosshair0_carry_1 => \^object_valid_reg_7\,
      horizontal_crosshair0_carry_2 => \^object_valid_reg_5\,
      horizontal_crosshair0_carry_3 => \^object_valid_reg_3\,
      horizontal_crosshair0_carry_4 => \^object_valid_reg_2\,
      horizontal_crosshair0_carry_5 => \^object_valid_reg_0\,
      \left_edge1__4_carry__0\(9 downto 0) => \^y_min_reg[9]\(9 downto 0),
      \left_edge1_carry__0\(9 downto 0) => \^q\(9 downto 0),
      object_found_reg => pixel_coordinate_generator_insta_n_0,
      object_found_reg_0 => bounding_box_tracker_insta_n_0,
      pixel_clk => pixel_clk,
      pixel_x0 => pixel_x0,
      \pixel_x_reg[10]_0\(1) => pixel_coordinate_generator_insta_n_30,
      \pixel_x_reg[10]_0\(0) => pixel_coordinate_generator_insta_n_31,
      \pixel_x_reg[10]_1\(1) => pixel_coordinate_generator_insta_n_36,
      \pixel_x_reg[10]_1\(0) => pixel_coordinate_generator_insta_n_37,
      \pixel_x_reg[10]_2\(1) => pixel_coordinate_generator_insta_n_52,
      \pixel_x_reg[10]_2\(0) => pixel_coordinate_generator_insta_n_53,
      \pixel_x_reg[10]_3\(1) => pixel_coordinate_generator_insta_n_62,
      \pixel_x_reg[10]_3\(0) => pixel_coordinate_generator_insta_n_63,
      \pixel_x_reg[6]_0\(3) => pixel_coordinate_generator_insta_n_48,
      \pixel_x_reg[6]_0\(2) => pixel_coordinate_generator_insta_n_49,
      \pixel_x_reg[6]_0\(1) => pixel_coordinate_generator_insta_n_50,
      \pixel_x_reg[6]_0\(0) => pixel_coordinate_generator_insta_n_51,
      \pixel_x_reg[6]_1\(3) => pixel_coordinate_generator_insta_n_54,
      \pixel_x_reg[6]_1\(2) => pixel_coordinate_generator_insta_n_55,
      \pixel_x_reg[6]_1\(1) => pixel_coordinate_generator_insta_n_56,
      \pixel_x_reg[6]_1\(0) => pixel_coordinate_generator_insta_n_57,
      \pixel_x_reg[6]_2\(3) => pixel_coordinate_generator_insta_n_58,
      \pixel_x_reg[6]_2\(2) => pixel_coordinate_generator_insta_n_59,
      \pixel_x_reg[6]_2\(1) => pixel_coordinate_generator_insta_n_60,
      \pixel_x_reg[6]_2\(0) => pixel_coordinate_generator_insta_n_61,
      \pixel_x_reg[7]_0\(2) => pixel_coordinate_generator_insta_n_83,
      \pixel_x_reg[7]_0\(1) => pixel_coordinate_generator_insta_n_84,
      \pixel_x_reg[7]_0\(0) => pixel_coordinate_generator_insta_n_85,
      \pixel_x_reg[8]_0\(0) => pixel_coordinate_generator_insta_n_64,
      \pixel_y_reg[6]_0\(3) => pixel_coordinate_generator_insta_n_43,
      \pixel_y_reg[6]_0\(2) => pixel_coordinate_generator_insta_n_44,
      \pixel_y_reg[6]_0\(1) => pixel_coordinate_generator_insta_n_45,
      \pixel_y_reg[6]_0\(0) => pixel_coordinate_generator_insta_n_46,
      \pixel_y_reg[6]_1\(3) => pixel_coordinate_generator_insta_n_65,
      \pixel_y_reg[6]_1\(2) => pixel_coordinate_generator_insta_n_66,
      \pixel_y_reg[6]_1\(1) => pixel_coordinate_generator_insta_n_67,
      \pixel_y_reg[6]_1\(0) => pixel_coordinate_generator_insta_n_68,
      \pixel_y_reg[6]_2\(3) => pixel_coordinate_generator_insta_n_70,
      \pixel_y_reg[6]_2\(2) => pixel_coordinate_generator_insta_n_71,
      \pixel_y_reg[6]_2\(1) => pixel_coordinate_generator_insta_n_72,
      \pixel_y_reg[6]_2\(0) => pixel_coordinate_generator_insta_n_73,
      \pixel_y_reg[6]_3\(3) => pixel_coordinate_generator_insta_n_74,
      \pixel_y_reg[6]_3\(2) => pixel_coordinate_generator_insta_n_75,
      \pixel_y_reg[6]_3\(1) => pixel_coordinate_generator_insta_n_76,
      \pixel_y_reg[6]_3\(0) => pixel_coordinate_generator_insta_n_77,
      \pixel_y_reg[7]_0\(3) => pixel_coordinate_generator_insta_n_38,
      \pixel_y_reg[7]_0\(2) => pixel_coordinate_generator_insta_n_39,
      \pixel_y_reg[7]_0\(1) => pixel_coordinate_generator_insta_n_40,
      \pixel_y_reg[7]_0\(0) => pixel_coordinate_generator_insta_n_41,
      \pixel_y_reg[7]_1\(2) => pixel_coordinate_generator_insta_n_80,
      \pixel_y_reg[7]_1\(1) => pixel_coordinate_generator_insta_n_81,
      \pixel_y_reg[7]_1\(0) => pixel_coordinate_generator_insta_n_82,
      \pixel_y_reg[8]_0\(0) => pixel_coordinate_generator_insta_n_47,
      \pixel_y_reg[8]_1\(0) => pixel_coordinate_generator_insta_n_69,
      \pixel_y_reg[8]_2\(0) => pixel_coordinate_generator_insta_n_78,
      \pixel_y_reg[8]_3\(0) => pixel_coordinate_generator_insta_n_79,
      \pixel_y_reg[9]_0\(9 downto 0) => pixel_y(9 downto 0),
      \pixel_y_reg[9]_1\(0) => pixel_coordinate_generator_insta_n_42,
      rst_n => rst_n,
      rst_n_0 => pixel_coordinate_generator_insta_n_87,
      \top_edge1__6_carry__0\(10 downto 0) => \^x_min_reg[10]\(10 downto 0),
      \top_edge1_carry__0\(10 downto 0) => \^x_max_reg[10]\(10 downto 0),
      tracker_en => tracker_en,
      tracker_en_0 => pixel_coordinate_generator_insta_n_86,
      vsync_in => vsync_in,
      vsync_in_0 => pixel_coordinate_generator_insta_n_14,
      x_center(8 downto 0) => \^x_center\(8 downto 0),
      \x_max_work0_carry__0\(10 downto 0) => x_max_work(10 downto 0),
      \x_min_work0_carry__0\(10) => bounding_box_tracker_insta_n_103,
      \x_min_work0_carry__0\(9) => bounding_box_tracker_insta_n_104,
      \x_min_work0_carry__0\(8) => bounding_box_tracker_insta_n_105,
      \x_min_work0_carry__0\(7) => bounding_box_tracker_insta_n_106,
      \x_min_work0_carry__0\(6) => bounding_box_tracker_insta_n_107,
      \x_min_work0_carry__0\(5) => bounding_box_tracker_insta_n_108,
      \x_min_work0_carry__0\(4) => bounding_box_tracker_insta_n_109,
      \x_min_work0_carry__0\(3) => bounding_box_tracker_insta_n_110,
      \x_min_work0_carry__0\(2) => bounding_box_tracker_insta_n_111,
      \x_min_work0_carry__0\(1) => bounding_box_tracker_insta_n_112,
      \x_min_work0_carry__0\(0) => bounding_box_tracker_insta_n_113,
      y_center(1 downto 0) => \^y_center\(1 downto 0),
      \y_max_work0_carry__0\(9 downto 0) => y_max_work(9 downto 0),
      \y_min_work0_carry__0\(9) => bounding_box_tracker_insta_n_125,
      \y_min_work0_carry__0\(8) => bounding_box_tracker_insta_n_126,
      \y_min_work0_carry__0\(7) => bounding_box_tracker_insta_n_127,
      \y_min_work0_carry__0\(6) => bounding_box_tracker_insta_n_128,
      \y_min_work0_carry__0\(5) => bounding_box_tracker_insta_n_129,
      \y_min_work0_carry__0\(4) => bounding_box_tracker_insta_n_130,
      \y_min_work0_carry__0\(3) => bounding_box_tracker_insta_n_131,
      \y_min_work0_carry__0\(2) => bounding_box_tracker_insta_n_132,
      \y_min_work0_carry__0\(1) => bounding_box_tracker_insta_n_133,
      \y_min_work0_carry__0\(0) => bounding_box_tracker_insta_n_134
    );
video_overlay_generator_insta: entity work.object_tracker_system_object_tracker_top_0_0_video_overlay_generator
     port map (
      CO(0) => left_edge1,
      S(1) => bounding_box_tracker_insta_n_252,
      S(0) => pixel_coordinate_generator_insta_n_64,
      \horizontal_crosshair1__6_carry__0_0\(3) => bounding_box_tracker_insta_n_240,
      \horizontal_crosshair1__6_carry__0_0\(2) => bounding_box_tracker_insta_n_241,
      \horizontal_crosshair1__6_carry__0_0\(1) => bounding_box_tracker_insta_n_242,
      \horizontal_crosshair1__6_carry__0_0\(0) => bounding_box_tracker_insta_n_243,
      \horizontal_crosshair1__6_carry__0_1\(3) => bounding_box_tracker_insta_n_236,
      \horizontal_crosshair1__6_carry__0_1\(2) => bounding_box_tracker_insta_n_237,
      \horizontal_crosshair1__6_carry__0_1\(1) => bounding_box_tracker_insta_n_238,
      \horizontal_crosshair1__6_carry__0_1\(0) => bounding_box_tracker_insta_n_239,
      \horizontal_crosshair1_carry__0_0\(3) => bounding_box_tracker_insta_n_222,
      \horizontal_crosshair1_carry__0_0\(2) => bounding_box_tracker_insta_n_223,
      \horizontal_crosshair1_carry__0_0\(1) => bounding_box_tracker_insta_n_224,
      \horizontal_crosshair1_carry__0_0\(0) => bounding_box_tracker_insta_n_225,
      \horizontal_crosshair1_carry__0_1\(3) => bounding_box_tracker_insta_n_216,
      \horizontal_crosshair1_carry__0_1\(2) => bounding_box_tracker_insta_n_217,
      \horizontal_crosshair1_carry__0_1\(1) => bounding_box_tracker_insta_n_218,
      \horizontal_crosshair1_carry__0_1\(0) => bounding_box_tracker_insta_n_219,
      \left_edge1__4_carry__0_0\(3) => pixel_coordinate_generator_insta_n_70,
      \left_edge1__4_carry__0_0\(2) => pixel_coordinate_generator_insta_n_71,
      \left_edge1__4_carry__0_0\(1) => pixel_coordinate_generator_insta_n_72,
      \left_edge1__4_carry__0_0\(0) => pixel_coordinate_generator_insta_n_73,
      \left_edge1__4_carry__0_1\(3) => pixel_coordinate_generator_insta_n_74,
      \left_edge1__4_carry__0_1\(2) => pixel_coordinate_generator_insta_n_75,
      \left_edge1__4_carry__0_1\(1) => pixel_coordinate_generator_insta_n_76,
      \left_edge1__4_carry__0_1\(0) => pixel_coordinate_generator_insta_n_77,
      \left_edge1_carry__0_0\(3) => bounding_box_tracker_insta_n_181,
      \left_edge1_carry__0_0\(2) => bounding_box_tracker_insta_n_182,
      \left_edge1_carry__0_0\(1) => bounding_box_tracker_insta_n_183,
      \left_edge1_carry__0_0\(0) => bounding_box_tracker_insta_n_184,
      \left_edge1_carry__0_1\(3) => pixel_coordinate_generator_insta_n_65,
      \left_edge1_carry__0_1\(2) => pixel_coordinate_generator_insta_n_66,
      \left_edge1_carry__0_1\(1) => pixel_coordinate_generator_insta_n_67,
      \left_edge1_carry__0_1\(0) => pixel_coordinate_generator_insta_n_68,
      object_valid_reg(0) => horizontal_crosshair1,
      object_valid_reg_0(0) => horizontal_crosshair0,
      \pixel_x_reg[10]\(0) => top_edge11_in,
      \pixel_x_reg[10]_0\(0) => horizontal_crosshair13_in,
      \pixel_x_reg[9]\(0) => vertical_crosshair0,
      \pixel_y_reg[8]\(0) => left_edge10_in,
      \pixel_y_reg[8]_0\(0) => vertical_crosshair1,
      \pixel_y_reg[8]_1\(0) => vertical_crosshair12_in,
      \rgb_out[23]_INST_0_i_1\(0) => bounding_box_tracker_insta_n_185,
      \rgb_out[23]_INST_0_i_1_0\(0) => pixel_coordinate_generator_insta_n_69,
      \rgb_out[23]_INST_0_i_1_1\(0) => pixel_coordinate_generator_insta_n_78,
      \rgb_out[23]_INST_0_i_1_2\(0) => pixel_coordinate_generator_insta_n_79,
      \rgb_out[23]_INST_0_i_1_3\(3) => bounding_box_tracker_insta_n_166,
      \rgb_out[23]_INST_0_i_1_3\(2) => bounding_box_tracker_insta_n_167,
      \rgb_out[23]_INST_0_i_1_3\(1) => bounding_box_tracker_insta_n_168,
      \rgb_out[23]_INST_0_i_1_3\(0) => bounding_box_tracker_insta_n_169,
      \rgb_out[23]_INST_0_i_1_4\(3) => bounding_box_tracker_insta_n_160,
      \rgb_out[23]_INST_0_i_1_4\(2) => bounding_box_tracker_insta_n_161,
      \rgb_out[23]_INST_0_i_1_4\(1) => bounding_box_tracker_insta_n_162,
      \rgb_out[23]_INST_0_i_1_4\(0) => bounding_box_tracker_insta_n_163,
      \rgb_out[23]_INST_0_i_2\(0) => bounding_box_tracker_insta_n_189,
      \rgb_out[23]_INST_0_i_2_0\(0) => bounding_box_tracker_insta_n_186,
      \rgb_out[23]_INST_0_i_2_1\(0) => bounding_box_tracker_insta_n_213,
      \rgb_out[23]_INST_0_i_2_2\(0) => bounding_box_tracker_insta_n_212,
      \rgb_out[23]_INST_0_i_2_3\(3) => bounding_box_tracker_insta_n_251,
      \rgb_out[23]_INST_0_i_2_3\(2) => pixel_coordinate_generator_insta_n_83,
      \rgb_out[23]_INST_0_i_2_3\(1) => pixel_coordinate_generator_insta_n_84,
      \rgb_out[23]_INST_0_i_2_3\(0) => pixel_coordinate_generator_insta_n_85,
      \rgb_out[23]_INST_0_i_3\(1) => bounding_box_tracker_insta_n_164,
      \rgb_out[23]_INST_0_i_3\(0) => bounding_box_tracker_insta_n_165,
      \rgb_out[23]_INST_0_i_3_0\(1) => pixel_coordinate_generator_insta_n_52,
      \rgb_out[23]_INST_0_i_3_0\(0) => pixel_coordinate_generator_insta_n_53,
      \rgb_out[23]_INST_0_i_3_1\(1) => pixel_coordinate_generator_insta_n_62,
      \rgb_out[23]_INST_0_i_3_1\(0) => pixel_coordinate_generator_insta_n_63,
      \rgb_out[23]_INST_0_i_3_2\(3) => bounding_box_tracker_insta_n_3,
      \rgb_out[23]_INST_0_i_3_2\(2) => bounding_box_tracker_insta_n_4,
      \rgb_out[23]_INST_0_i_3_2\(1) => bounding_box_tracker_insta_n_5,
      \rgb_out[23]_INST_0_i_3_2\(0) => bounding_box_tracker_insta_n_6,
      \rgb_out[23]_INST_0_i_3_3\(3) => bounding_box_tracker_insta_n_17,
      \rgb_out[23]_INST_0_i_3_3\(2) => bounding_box_tracker_insta_n_18,
      \rgb_out[23]_INST_0_i_3_3\(1) => bounding_box_tracker_insta_n_19,
      \rgb_out[23]_INST_0_i_3_3\(0) => bounding_box_tracker_insta_n_20,
      \rgb_out[23]_INST_0_i_5\(1) => bounding_box_tracker_insta_n_226,
      \rgb_out[23]_INST_0_i_5\(0) => bounding_box_tracker_insta_n_227,
      \rgb_out[23]_INST_0_i_5_0\(1) => bounding_box_tracker_insta_n_228,
      \rgb_out[23]_INST_0_i_5_0\(0) => bounding_box_tracker_insta_n_229,
      \rgb_out[23]_INST_0_i_5_1\(1) => bounding_box_tracker_insta_n_244,
      \rgb_out[23]_INST_0_i_5_1\(0) => bounding_box_tracker_insta_n_245,
      \rgb_out[23]_INST_0_i_5_2\(1) => bounding_box_tracker_insta_n_246,
      \rgb_out[23]_INST_0_i_5_2\(0) => bounding_box_tracker_insta_n_247,
      \rgb_out[23]_INST_0_i_5_3\(3) => bounding_box_tracker_insta_n_2,
      \rgb_out[23]_INST_0_i_5_3\(2) => pixel_coordinate_generator_insta_n_80,
      \rgb_out[23]_INST_0_i_5_3\(1) => pixel_coordinate_generator_insta_n_81,
      \rgb_out[23]_INST_0_i_5_3\(0) => pixel_coordinate_generator_insta_n_82,
      \top_edge1__6_carry__0_0\(3) => pixel_coordinate_generator_insta_n_54,
      \top_edge1__6_carry__0_0\(2) => pixel_coordinate_generator_insta_n_55,
      \top_edge1__6_carry__0_0\(1) => pixel_coordinate_generator_insta_n_56,
      \top_edge1__6_carry__0_0\(0) => pixel_coordinate_generator_insta_n_57,
      \top_edge1__6_carry__0_1\(3) => pixel_coordinate_generator_insta_n_58,
      \top_edge1__6_carry__0_1\(2) => pixel_coordinate_generator_insta_n_59,
      \top_edge1__6_carry__0_1\(1) => pixel_coordinate_generator_insta_n_60,
      \top_edge1__6_carry__0_1\(0) => pixel_coordinate_generator_insta_n_61,
      \top_edge1_carry__0_0\(3) => bounding_box_tracker_insta_n_145,
      \top_edge1_carry__0_0\(2) => bounding_box_tracker_insta_n_146,
      \top_edge1_carry__0_0\(1) => bounding_box_tracker_insta_n_147,
      \top_edge1_carry__0_0\(0) => bounding_box_tracker_insta_n_148,
      \top_edge1_carry__0_1\(3) => pixel_coordinate_generator_insta_n_48,
      \top_edge1_carry__0_1\(2) => pixel_coordinate_generator_insta_n_49,
      \top_edge1_carry__0_1\(1) => pixel_coordinate_generator_insta_n_50,
      \top_edge1_carry__0_1\(0) => pixel_coordinate_generator_insta_n_51,
      \vertical_crosshair1__4_carry__0_0\(3) => bounding_box_tracker_insta_n_204,
      \vertical_crosshair1__4_carry__0_0\(2) => bounding_box_tracker_insta_n_205,
      \vertical_crosshair1__4_carry__0_0\(1) => bounding_box_tracker_insta_n_206,
      \vertical_crosshair1__4_carry__0_0\(0) => bounding_box_tracker_insta_n_207,
      \vertical_crosshair1__4_carry__0_1\(3) => bounding_box_tracker_insta_n_208,
      \vertical_crosshair1__4_carry__0_1\(2) => bounding_box_tracker_insta_n_209,
      \vertical_crosshair1__4_carry__0_1\(1) => bounding_box_tracker_insta_n_210,
      \vertical_crosshair1__4_carry__0_1\(0) => bounding_box_tracker_insta_n_211,
      \vertical_crosshair1_carry__0_0\(3) => bounding_box_tracker_insta_n_196,
      \vertical_crosshair1_carry__0_0\(2) => bounding_box_tracker_insta_n_197,
      \vertical_crosshair1_carry__0_0\(1) => bounding_box_tracker_insta_n_198,
      \vertical_crosshair1_carry__0_0\(0) => bounding_box_tracker_insta_n_199,
      \vertical_crosshair1_carry__0_1\(3) => bounding_box_tracker_insta_n_190,
      \vertical_crosshair1_carry__0_1\(2) => bounding_box_tracker_insta_n_191,
      \vertical_crosshair1_carry__0_1\(1) => bounding_box_tracker_insta_n_192,
      \vertical_crosshair1_carry__0_1\(0) => bounding_box_tracker_insta_n_193,
      \x_max_reg[10]\(0) => top_edge1,
      \x_max_reg[9]\(0) => right_edge0,
      \x_min_reg[9]\(0) => left_edge0,
      \y_max_reg[9]\(0) => bottom_edge0,
      \y_min_reg[9]\(0) => top_edge0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity object_tracker_system_object_tracker_top_0_0 is
  port (
    pixel_clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    rgb_in : in STD_LOGIC_VECTOR ( 23 downto 0 );
    de_in : in STD_LOGIC;
    vsync_in : in STD_LOGIC;
    hsync_in : in STD_LOGIC;
    r_min : in STD_LOGIC_VECTOR ( 7 downto 0 );
    r_max : in STD_LOGIC_VECTOR ( 7 downto 0 );
    g_min : in STD_LOGIC_VECTOR ( 7 downto 0 );
    g_max : in STD_LOGIC_VECTOR ( 7 downto 0 );
    b_min : in STD_LOGIC_VECTOR ( 7 downto 0 );
    b_max : in STD_LOGIC_VECTOR ( 7 downto 0 );
    tracker_en : in STD_LOGIC;
    overlay_en : in STD_LOGIC;
    rgb_out : out STD_LOGIC_VECTOR ( 23 downto 0 );
    de_out : out STD_LOGIC;
    vsync_out : out STD_LOGIC;
    hsync_out : out STD_LOGIC;
    x_min : out STD_LOGIC_VECTOR ( 10 downto 0 );
    x_max : out STD_LOGIC_VECTOR ( 10 downto 0 );
    y_min : out STD_LOGIC_VECTOR ( 9 downto 0 );
    y_max : out STD_LOGIC_VECTOR ( 9 downto 0 );
    object_valid : out STD_LOGIC;
    x_center : out STD_LOGIC_VECTOR ( 10 downto 0 );
    y_center : out STD_LOGIC_VECTOR ( 9 downto 0 );
    center_valid : out STD_LOGIC;
    frame_count : out STD_LOGIC_VECTOR ( 31 downto 0 );
    pixel_result_valid : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of object_tracker_system_object_tracker_top_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of object_tracker_system_object_tracker_top_0_0 : entity is "object_tracker_system_object_tracker_top_0_0,object_tracker_top,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of object_tracker_system_object_tracker_top_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of object_tracker_system_object_tracker_top_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of object_tracker_system_object_tracker_top_0_0 : entity is "object_tracker_top,Vivado 2023.1";
end object_tracker_system_object_tracker_top_0_0;

architecture STRUCTURE of object_tracker_system_object_tracker_top_0_0 is
  signal \^de_in\ : STD_LOGIC;
  signal \^hsync_in\ : STD_LOGIC;
  signal \^object_valid\ : STD_LOGIC;
  signal \^vsync_in\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of pixel_clk : signal is "xilinx.com:signal:clock:1.0 pixel_clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of pixel_clk : signal is "XIL_INTERFACENAME pixel_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN object_tracker_system_dvi2rgb_0_0_PixelClk, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute X_INTERFACE_PARAMETER of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
  \^de_in\ <= de_in;
  \^hsync_in\ <= hsync_in;
  \^vsync_in\ <= vsync_in;
  center_valid <= \^object_valid\;
  de_out <= \^de_in\;
  hsync_out <= \^hsync_in\;
  object_valid <= \^object_valid\;
  vsync_out <= \^vsync_in\;
inst: entity work.object_tracker_system_object_tracker_top_0_0_object_tracker_top
     port map (
      Q(9 downto 0) => y_max(9 downto 0),
      b_max(7 downto 0) => b_max(7 downto 0),
      b_min(7 downto 0) => b_min(7 downto 0),
      de_in => \^de_in\,
      frame_count(31 downto 0) => frame_count(31 downto 0),
      g_max(7 downto 0) => g_max(7 downto 0),
      g_min(7 downto 0) => g_min(7 downto 0),
      object_valid_reg => \^object_valid\,
      object_valid_reg_0 => y_center(8),
      object_valid_reg_1 => y_center(9),
      object_valid_reg_2 => y_center(6),
      object_valid_reg_3 => y_center(7),
      object_valid_reg_4 => y_center(4),
      object_valid_reg_5 => y_center(5),
      object_valid_reg_6 => y_center(2),
      object_valid_reg_7 => y_center(3),
      overlay_en => overlay_en,
      pixel_clk => pixel_clk,
      pixel_result_valid => pixel_result_valid,
      r_max(7 downto 0) => r_max(7 downto 0),
      r_min(7 downto 0) => r_min(7 downto 0),
      rgb_in(23 downto 0) => rgb_in(23 downto 0),
      rgb_out(23 downto 0) => rgb_out(23 downto 0),
      rst_n => rst_n,
      tracker_en => tracker_en,
      vsync_in => \^vsync_in\,
      x_center(10 downto 0) => x_center(10 downto 0),
      \x_max_reg[10]\(10 downto 0) => x_max(10 downto 0),
      \x_min_reg[10]\(10 downto 0) => x_min(10 downto 0),
      y_center(1 downto 0) => y_center(1 downto 0),
      \y_min_reg[9]\(9 downto 0) => y_min(9 downto 0)
    );
end STRUCTURE;
