-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Mon Dec  7 03:10:13 2026
-- Host        : GilsLaptop running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/gilst/Documents/FPGAProject/object_tracker/object_tracker.gen/sources_1/bd/object_tracker_system/ip/object_tracker_system_object_tracker_top_0_0/object_tracker_system_object_tracker_top_0_0_stub.vhdl
-- Design      : object_tracker_system_object_tracker_top_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity object_tracker_system_object_tracker_top_0_0 is
  Port ( 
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

end object_tracker_system_object_tracker_top_0_0;

architecture stub of object_tracker_system_object_tracker_top_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "pixel_clk,rst_n,rgb_in[23:0],de_in,vsync_in,hsync_in,r_min[7:0],r_max[7:0],g_min[7:0],g_max[7:0],b_min[7:0],b_max[7:0],tracker_en,overlay_en,rgb_out[23:0],de_out,vsync_out,hsync_out,x_min[10:0],x_max[10:0],y_min[9:0],y_max[9:0],object_valid,x_center[10:0],y_center[9:0],center_valid,frame_count[31:0],pixel_result_valid";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "object_tracker_top,Vivado 2023.1";
begin
end;
