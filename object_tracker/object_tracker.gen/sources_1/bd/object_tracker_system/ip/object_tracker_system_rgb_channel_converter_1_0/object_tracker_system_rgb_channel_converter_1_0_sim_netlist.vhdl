-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Sat Dec  5 20:31:18 2026
-- Host        : GilsLaptop running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/gilst/Documents/FPGAProject/object_tracker/object_tracker.gen/sources_1/bd/object_tracker_system/ip/object_tracker_system_rgb_channel_converter_1_0/object_tracker_system_rgb_channel_converter_1_0_sim_netlist.vhdl
-- Design      : object_tracker_system_rgb_channel_converter_1_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity object_tracker_system_rgb_channel_converter_1_0 is
  port (
    rgb_in : in STD_LOGIC_VECTOR ( 23 downto 0 );
    rgb_out : out STD_LOGIC_VECTOR ( 23 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of object_tracker_system_rgb_channel_converter_1_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of object_tracker_system_rgb_channel_converter_1_0 : entity is "object_tracker_system_rgb_channel_converter_1_0,rgb_channel_converter,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of object_tracker_system_rgb_channel_converter_1_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of object_tracker_system_rgb_channel_converter_1_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of object_tracker_system_rgb_channel_converter_1_0 : entity is "rgb_channel_converter,Vivado 2023.1";
end object_tracker_system_rgb_channel_converter_1_0;

architecture STRUCTURE of object_tracker_system_rgb_channel_converter_1_0 is
  signal \^rgb_in\ : STD_LOGIC_VECTOR ( 23 downto 0 );
begin
  \^rgb_in\(23 downto 0) <= rgb_in(23 downto 0);
  rgb_out(23 downto 16) <= \^rgb_in\(23 downto 16);
  rgb_out(15 downto 8) <= \^rgb_in\(7 downto 0);
  rgb_out(7 downto 0) <= \^rgb_in\(15 downto 8);
end STRUCTURE;
