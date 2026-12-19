-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Mon Dec  7 03:46:50 2026
-- Host        : GilsLaptop running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/gilst/Documents/FPGAProject/object_tracker/object_tracker.gen/sources_1/bd/object_tracker_system/ip/object_tracker_system_pixel_reset_controll_0_0/object_tracker_system_pixel_reset_controll_0_0_sim_netlist.vhdl
-- Design      : object_tracker_system_pixel_reset_controll_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity object_tracker_system_pixel_reset_controll_0_0_pixel_reset_controller is
  port (
    pixel_rst_n : out STD_LOGIC;
    sys_rst_n : in STD_LOGIC;
    pixel_clk_locked : in STD_LOGIC;
    pixel_clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of object_tracker_system_pixel_reset_controll_0_0_pixel_reset_controller : entity is "pixel_reset_controller";
end object_tracker_system_pixel_reset_controll_0_0_pixel_reset_controller;

architecture STRUCTURE of object_tracker_system_pixel_reset_controll_0_0_pixel_reset_controller is
  signal reset_sync : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute async_reg : string;
  attribute async_reg of reset_sync : signal is "true";
  attribute shreg_extract : string;
  attribute shreg_extract of reset_sync : signal is "no";
  signal \reset_sync[3]_i_1_n_0\ : STD_LOGIC;
  attribute ASYNC_REG_boolean : boolean;
  attribute ASYNC_REG_boolean of \reset_sync_reg[0]\ : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of \reset_sync_reg[0]\ : label is "yes";
  attribute SHREG_EXTRACT of \reset_sync_reg[0]\ : label is "no";
  attribute ASYNC_REG_boolean of \reset_sync_reg[1]\ : label is std.standard.true;
  attribute KEEP of \reset_sync_reg[1]\ : label is "yes";
  attribute SHREG_EXTRACT of \reset_sync_reg[1]\ : label is "no";
  attribute ASYNC_REG_boolean of \reset_sync_reg[2]\ : label is std.standard.true;
  attribute KEEP of \reset_sync_reg[2]\ : label is "yes";
  attribute SHREG_EXTRACT of \reset_sync_reg[2]\ : label is "no";
  attribute ASYNC_REG_boolean of \reset_sync_reg[3]\ : label is std.standard.true;
  attribute KEEP of \reset_sync_reg[3]\ : label is "yes";
  attribute SHREG_EXTRACT of \reset_sync_reg[3]\ : label is "no";
begin
  pixel_rst_n <= reset_sync(3);
\reset_sync[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => sys_rst_n,
      I1 => pixel_clk_locked,
      O => \reset_sync[3]_i_1_n_0\
    );
\reset_sync_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixel_clk,
      CE => '1',
      CLR => \reset_sync[3]_i_1_n_0\,
      D => '1',
      Q => reset_sync(0)
    );
\reset_sync_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixel_clk,
      CE => '1',
      CLR => \reset_sync[3]_i_1_n_0\,
      D => reset_sync(0),
      Q => reset_sync(1)
    );
\reset_sync_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixel_clk,
      CE => '1',
      CLR => \reset_sync[3]_i_1_n_0\,
      D => reset_sync(1),
      Q => reset_sync(2)
    );
\reset_sync_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixel_clk,
      CE => '1',
      CLR => \reset_sync[3]_i_1_n_0\,
      D => reset_sync(2),
      Q => reset_sync(3)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity object_tracker_system_pixel_reset_controll_0_0 is
  port (
    pixel_clk : in STD_LOGIC;
    sys_rst_n : in STD_LOGIC;
    pixel_clk_locked : in STD_LOGIC;
    pixel_rst_n : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of object_tracker_system_pixel_reset_controll_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of object_tracker_system_pixel_reset_controll_0_0 : entity is "object_tracker_system_pixel_reset_controll_0_0,pixel_reset_controller,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of object_tracker_system_pixel_reset_controll_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of object_tracker_system_pixel_reset_controll_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of object_tracker_system_pixel_reset_controll_0_0 : entity is "pixel_reset_controller,Vivado 2023.1";
end object_tracker_system_pixel_reset_controll_0_0;

architecture STRUCTURE of object_tracker_system_pixel_reset_controll_0_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of pixel_clk : signal is "xilinx.com:signal:clock:1.0 pixel_clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of pixel_clk : signal is "XIL_INTERFACENAME pixel_clk, ASSOCIATED_RESET pixel_rst_n, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN object_tracker_system_dvi2rgb_0_0_PixelClk, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of pixel_rst_n : signal is "xilinx.com:signal:reset:1.0 pixel_rst_n RST";
  attribute X_INTERFACE_PARAMETER of pixel_rst_n : signal is "XIL_INTERFACENAME pixel_rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of sys_rst_n : signal is "xilinx.com:signal:reset:1.0 sys_rst_n RST";
  attribute X_INTERFACE_PARAMETER of sys_rst_n : signal is "XIL_INTERFACENAME sys_rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
inst: entity work.object_tracker_system_pixel_reset_controll_0_0_pixel_reset_controller
     port map (
      pixel_clk => pixel_clk,
      pixel_clk_locked => pixel_clk_locked,
      pixel_rst_n => pixel_rst_n,
      sys_rst_n => sys_rst_n
    );
end STRUCTURE;
