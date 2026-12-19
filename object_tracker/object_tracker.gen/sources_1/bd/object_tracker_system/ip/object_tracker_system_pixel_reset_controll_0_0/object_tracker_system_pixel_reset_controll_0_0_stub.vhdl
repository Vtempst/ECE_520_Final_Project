-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Mon Dec  7 03:46:50 2026
-- Host        : GilsLaptop running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/gilst/Documents/FPGAProject/object_tracker/object_tracker.gen/sources_1/bd/object_tracker_system/ip/object_tracker_system_pixel_reset_controll_0_0/object_tracker_system_pixel_reset_controll_0_0_stub.vhdl
-- Design      : object_tracker_system_pixel_reset_controll_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity object_tracker_system_pixel_reset_controll_0_0 is
  Port ( 
    pixel_clk : in STD_LOGIC;
    sys_rst_n : in STD_LOGIC;
    pixel_clk_locked : in STD_LOGIC;
    pixel_rst_n : out STD_LOGIC
  );

end object_tracker_system_pixel_reset_controll_0_0;

architecture stub of object_tracker_system_pixel_reset_controll_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "pixel_clk,sys_rst_n,pixel_clk_locked,pixel_rst_n";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "pixel_reset_controller,Vivado 2023.1";
begin
end;
