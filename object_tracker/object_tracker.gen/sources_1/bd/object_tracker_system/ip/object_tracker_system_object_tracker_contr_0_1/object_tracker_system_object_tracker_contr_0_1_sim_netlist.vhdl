-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Mon Dec  7 03:10:10 2026
-- Host        : GilsLaptop running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/gilst/Documents/FPGAProject/object_tracker/object_tracker.gen/sources_1/bd/object_tracker_system/ip/object_tracker_system_object_tracker_contr_0_1/object_tracker_system_object_tracker_contr_0_1_sim_netlist.vhdl
-- Design      : object_tracker_system_object_tracker_contr_0_1
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity object_tracker_system_object_tracker_contr_0_1_cdc_reset_sync is
  port (
    \out\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \g_min_reg[5]\ : out STD_LOGIC;
    \reset_sync_reg[1]_0\ : out STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 1 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \axi_rdata_reg[5]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_aclk : in STD_LOGIC;
    \reset_sync_reg[1]_1\ : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of object_tracker_system_object_tracker_contr_0_1_cdc_reset_sync : entity is "cdc_reset_sync";
end object_tracker_system_object_tracker_contr_0_1_cdc_reset_sync;

architecture STRUCTURE of object_tracker_system_object_tracker_contr_0_1_cdc_reset_sync is
  signal reset_sync : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute async_reg : string;
  attribute async_reg of reset_sync : signal is "true";
  attribute shreg_extract : string;
  attribute shreg_extract of reset_sync : signal is "no";
  attribute ASYNC_REG_boolean : boolean;
  attribute ASYNC_REG_boolean of \reset_sync_reg[0]\ : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of \reset_sync_reg[0]\ : label is "yes";
  attribute SHREG_EXTRACT of \reset_sync_reg[0]\ : label is "no";
  attribute ASYNC_REG_boolean of \reset_sync_reg[1]\ : label is std.standard.true;
  attribute KEEP of \reset_sync_reg[1]\ : label is "yes";
  attribute SHREG_EXTRACT of \reset_sync_reg[1]\ : label is "no";
begin
  \out\(0) <= reset_sync(1);
\ack_sync_axi[1]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => reset_sync(1),
      O => \reset_sync_reg[1]_0\
    );
\axi_rdata[5]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFC0A0C0A0C0A0C0"
    )
        port map (
      I0 => D(0),
      I1 => D(1),
      I2 => Q(1),
      I3 => Q(0),
      I4 => reset_sync(1),
      I5 => \axi_rdata_reg[5]\(0),
      O => \g_min_reg[5]\
    );
\reset_sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \reset_sync_reg[1]_1\,
      D => '1',
      Q => reset_sync(0)
    );
\reset_sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \reset_sync_reg[1]_1\,
      D => reset_sync(0),
      Q => reset_sync(1)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity object_tracker_system_object_tracker_contr_0_1_cdc_reset_sync_0 is
  port (
    \out\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    pixel_rst_n_0 : out STD_LOGIC;
    \reset_sync_reg[1]_0\ : out STD_LOGIC;
    pixel_rst_n : in STD_LOGIC;
    pixel_clk_locked_in : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    pixel_clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of object_tracker_system_object_tracker_contr_0_1_cdc_reset_sync_0 : entity is "cdc_reset_sync";
end object_tracker_system_object_tracker_contr_0_1_cdc_reset_sync_0;

architecture STRUCTURE of object_tracker_system_object_tracker_contr_0_1_cdc_reset_sync_0 is
  signal \^pixel_rst_n_0\ : STD_LOGIC;
  signal reset_sync : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute async_reg : string;
  attribute async_reg of reset_sync : signal is "true";
  attribute shreg_extract : string;
  attribute shreg_extract of reset_sync : signal is "no";
  attribute ASYNC_REG_boolean : boolean;
  attribute ASYNC_REG_boolean of \reset_sync_reg[0]\ : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of \reset_sync_reg[0]\ : label is "yes";
  attribute SHREG_EXTRACT of \reset_sync_reg[0]\ : label is "no";
  attribute ASYNC_REG_boolean of \reset_sync_reg[1]\ : label is std.standard.true;
  attribute KEEP of \reset_sync_reg[1]\ : label is "yes";
  attribute SHREG_EXTRACT of \reset_sync_reg[1]\ : label is "no";
begin
  \out\(0) <= reset_sync(1);
  pixel_rst_n_0 <= \^pixel_rst_n_0\;
\active_config[49]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => reset_sync(1),
      O => \reset_sync_reg[1]_0\
    );
\reset_sync[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => pixel_rst_n,
      I1 => pixel_clk_locked_in,
      I2 => s00_axi_aresetn,
      O => \^pixel_rst_n_0\
    );
\reset_sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => '1',
      CLR => \^pixel_rst_n_0\,
      D => '1',
      Q => reset_sync(0)
    );
\reset_sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => '1',
      CLR => \^pixel_rst_n_0\,
      D => reset_sync(0),
      Q => reset_sync(1)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity object_tracker_system_object_tracker_contr_0_1_config_cdc is
  port (
    config_valid_pixel : out STD_LOGIC;
    \g_min_reg[2]\ : out STD_LOGIC;
    \axi_awaddr_reg[5]\ : out STD_LOGIC;
    \config_pixel_reg[49]_0\ : out STD_LOGIC_VECTOR ( 49 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    \config_hold_axi_reg[0]_0\ : in STD_LOGIC;
    pixel_clk : in STD_LOGIC;
    \config_pixel_reg[0]_0\ : in STD_LOGIC;
    \out\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    req_axi_reg_0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    req_axi_reg_1 : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 49 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 0 to 0 );
    vsync_pixel : in STD_LOGIC;
    de_pixel : in STD_LOGIC;
    ack_pixel_reg_0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    apply_config_reg : in STD_LOGIC_VECTOR ( 3 downto 0 );
    apply_config_reg_0 : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of object_tracker_system_object_tracker_contr_0_1_config_cdc : entity is "config_cdc";
end object_tracker_system_object_tracker_contr_0_1_config_cdc;

architecture STRUCTURE of object_tracker_system_object_tracker_contr_0_1_config_cdc is
  signal ack_pixel : STD_LOGIC;
  signal ack_pixel_i_1_n_0 : STD_LOGIC;
  signal ack_sync_axi : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute async_reg : string;
  attribute async_reg of ack_sync_axi : signal is "true";
  attribute shreg_extract : string;
  attribute shreg_extract of ack_sync_axi : signal is "no";
  signal \apply_config__0\ : STD_LOGIC;
  signal config_hold_axi : STD_LOGIC_VECTOR ( 49 downto 0 );
  signal \config_hold_axi[49]_i_1_n_0\ : STD_LOGIC;
  signal \config_pixel[49]_i_1_n_0\ : STD_LOGIC;
  signal \^config_valid_pixel\ : STD_LOGIC;
  signal config_valid_pixel_i_1_n_0 : STD_LOGIC;
  signal req_axi_i_1_n_0 : STD_LOGIC;
  signal req_axi_reg_n_0 : STD_LOGIC;
  signal req_sync_pixel : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute async_reg of req_sync_pixel : signal is "true";
  attribute shreg_extract of req_sync_pixel : signal is "no";
  attribute ASYNC_REG_boolean : boolean;
  attribute ASYNC_REG_boolean of \ack_sync_axi_reg[0]\ : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of \ack_sync_axi_reg[0]\ : label is "yes";
  attribute SHREG_EXTRACT of \ack_sync_axi_reg[0]\ : label is "no";
  attribute ASYNC_REG_boolean of \ack_sync_axi_reg[1]\ : label is std.standard.true;
  attribute KEEP of \ack_sync_axi_reg[1]\ : label is "yes";
  attribute SHREG_EXTRACT of \ack_sync_axi_reg[1]\ : label is "no";
  attribute ASYNC_REG_boolean of \req_sync_pixel_reg[0]\ : label is std.standard.true;
  attribute KEEP of \req_sync_pixel_reg[0]\ : label is "yes";
  attribute SHREG_EXTRACT of \req_sync_pixel_reg[0]\ : label is "no";
  attribute ASYNC_REG_boolean of \req_sync_pixel_reg[1]\ : label is std.standard.true;
  attribute KEEP of \req_sync_pixel_reg[1]\ : label is "yes";
  attribute SHREG_EXTRACT of \req_sync_pixel_reg[1]\ : label is "no";
begin
  config_valid_pixel <= \^config_valid_pixel\;
ack_pixel_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAEAAAAA00000000"
    )
        port map (
      I0 => ack_pixel,
      I1 => vsync_pixel,
      I2 => \^config_valid_pixel\,
      I3 => de_pixel,
      I4 => ack_pixel_reg_0(0),
      I5 => req_sync_pixel(1),
      O => ack_pixel_i_1_n_0
    );
ack_pixel_reg: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => '1',
      CLR => \config_pixel_reg[0]_0\,
      D => ack_pixel_i_1_n_0,
      Q => ack_pixel
    );
\ack_sync_axi_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \config_hold_axi_reg[0]_0\,
      D => ack_pixel,
      Q => ack_sync_axi(0)
    );
\ack_sync_axi_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \config_hold_axi_reg[0]_0\,
      D => ack_sync_axi(0),
      Q => ack_sync_axi(1)
    );
apply_config_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000002000"
    )
        port map (
      I0 => apply_config_reg(3),
      I1 => apply_config_reg(0),
      I2 => \apply_config__0\,
      I3 => apply_config_reg(2),
      I4 => apply_config_reg(1),
      I5 => apply_config_reg_0,
      O => \axi_awaddr_reg[5]\
    );
apply_config_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0008000000000000"
    )
        port map (
      I0 => req_axi_reg_0(0),
      I1 => \out\(0),
      I2 => req_axi_reg_n_0,
      I3 => ack_sync_axi(1),
      I4 => s00_axi_wstrb(0),
      I5 => s00_axi_wdata(0),
      O => \apply_config__0\
    );
\axi_rdata[2]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFC0AFC0AFC0A0C0"
    )
        port map (
      I0 => D(26),
      I1 => D(42),
      I2 => Q(1),
      I3 => Q(0),
      I4 => ack_sync_axi(1),
      I5 => req_axi_reg_n_0,
      O => \g_min_reg[2]\
    );
\config_hold_axi[49]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000080"
    )
        port map (
      I0 => \out\(0),
      I1 => req_axi_reg_0(0),
      I2 => req_axi_reg_1,
      I3 => ack_sync_axi(1),
      I4 => req_axi_reg_n_0,
      O => \config_hold_axi[49]_i_1_n_0\
    );
\config_hold_axi_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(0),
      Q => config_hold_axi(0)
    );
\config_hold_axi_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(10),
      Q => config_hold_axi(10)
    );
\config_hold_axi_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(11),
      Q => config_hold_axi(11)
    );
\config_hold_axi_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(12),
      Q => config_hold_axi(12)
    );
\config_hold_axi_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(13),
      Q => config_hold_axi(13)
    );
\config_hold_axi_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(14),
      Q => config_hold_axi(14)
    );
\config_hold_axi_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(15),
      Q => config_hold_axi(15)
    );
\config_hold_axi_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(16),
      Q => config_hold_axi(16)
    );
\config_hold_axi_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(17),
      Q => config_hold_axi(17)
    );
\config_hold_axi_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(18),
      Q => config_hold_axi(18)
    );
\config_hold_axi_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(19),
      Q => config_hold_axi(19)
    );
\config_hold_axi_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(1),
      Q => config_hold_axi(1)
    );
\config_hold_axi_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(20),
      Q => config_hold_axi(20)
    );
\config_hold_axi_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(21),
      Q => config_hold_axi(21)
    );
\config_hold_axi_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(22),
      Q => config_hold_axi(22)
    );
\config_hold_axi_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(23),
      Q => config_hold_axi(23)
    );
\config_hold_axi_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(24),
      Q => config_hold_axi(24)
    );
\config_hold_axi_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(25),
      Q => config_hold_axi(25)
    );
\config_hold_axi_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(26),
      Q => config_hold_axi(26)
    );
\config_hold_axi_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(27),
      Q => config_hold_axi(27)
    );
\config_hold_axi_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(28),
      Q => config_hold_axi(28)
    );
\config_hold_axi_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(29),
      Q => config_hold_axi(29)
    );
\config_hold_axi_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(2),
      Q => config_hold_axi(2)
    );
\config_hold_axi_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(30),
      Q => config_hold_axi(30)
    );
\config_hold_axi_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(31),
      Q => config_hold_axi(31)
    );
\config_hold_axi_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(32),
      Q => config_hold_axi(32)
    );
\config_hold_axi_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(33),
      Q => config_hold_axi(33)
    );
\config_hold_axi_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(34),
      Q => config_hold_axi(34)
    );
\config_hold_axi_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(35),
      Q => config_hold_axi(35)
    );
\config_hold_axi_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(36),
      Q => config_hold_axi(36)
    );
\config_hold_axi_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(37),
      Q => config_hold_axi(37)
    );
\config_hold_axi_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(38),
      Q => config_hold_axi(38)
    );
\config_hold_axi_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(39),
      Q => config_hold_axi(39)
    );
\config_hold_axi_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(3),
      Q => config_hold_axi(3)
    );
\config_hold_axi_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(40),
      Q => config_hold_axi(40)
    );
\config_hold_axi_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(41),
      Q => config_hold_axi(41)
    );
\config_hold_axi_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(42),
      Q => config_hold_axi(42)
    );
\config_hold_axi_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(43),
      Q => config_hold_axi(43)
    );
\config_hold_axi_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(44),
      Q => config_hold_axi(44)
    );
\config_hold_axi_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(45),
      Q => config_hold_axi(45)
    );
\config_hold_axi_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(46),
      Q => config_hold_axi(46)
    );
\config_hold_axi_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(47),
      Q => config_hold_axi(47)
    );
\config_hold_axi_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(48),
      Q => config_hold_axi(48)
    );
\config_hold_axi_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(49),
      Q => config_hold_axi(49)
    );
\config_hold_axi_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(4),
      Q => config_hold_axi(4)
    );
\config_hold_axi_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(5),
      Q => config_hold_axi(5)
    );
\config_hold_axi_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(6),
      Q => config_hold_axi(6)
    );
\config_hold_axi_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(7),
      Q => config_hold_axi(7)
    );
\config_hold_axi_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(8),
      Q => config_hold_axi(8)
    );
\config_hold_axi_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \config_hold_axi[49]_i_1_n_0\,
      CLR => \config_hold_axi_reg[0]_0\,
      D => D(9),
      Q => config_hold_axi(9)
    );
\config_pixel[49]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => req_sync_pixel(1),
      I1 => \^config_valid_pixel\,
      I2 => ack_pixel,
      O => \config_pixel[49]_i_1_n_0\
    );
\config_pixel_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(0),
      Q => \config_pixel_reg[49]_0\(0)
    );
\config_pixel_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(10),
      Q => \config_pixel_reg[49]_0\(10)
    );
\config_pixel_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(11),
      Q => \config_pixel_reg[49]_0\(11)
    );
\config_pixel_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(12),
      Q => \config_pixel_reg[49]_0\(12)
    );
\config_pixel_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(13),
      Q => \config_pixel_reg[49]_0\(13)
    );
\config_pixel_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(14),
      Q => \config_pixel_reg[49]_0\(14)
    );
\config_pixel_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(15),
      Q => \config_pixel_reg[49]_0\(15)
    );
\config_pixel_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(16),
      Q => \config_pixel_reg[49]_0\(16)
    );
\config_pixel_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(17),
      Q => \config_pixel_reg[49]_0\(17)
    );
\config_pixel_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(18),
      Q => \config_pixel_reg[49]_0\(18)
    );
\config_pixel_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(19),
      Q => \config_pixel_reg[49]_0\(19)
    );
\config_pixel_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(1),
      Q => \config_pixel_reg[49]_0\(1)
    );
\config_pixel_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(20),
      Q => \config_pixel_reg[49]_0\(20)
    );
\config_pixel_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(21),
      Q => \config_pixel_reg[49]_0\(21)
    );
\config_pixel_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(22),
      Q => \config_pixel_reg[49]_0\(22)
    );
\config_pixel_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(23),
      Q => \config_pixel_reg[49]_0\(23)
    );
\config_pixel_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(24),
      Q => \config_pixel_reg[49]_0\(24)
    );
\config_pixel_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(25),
      Q => \config_pixel_reg[49]_0\(25)
    );
\config_pixel_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(26),
      Q => \config_pixel_reg[49]_0\(26)
    );
\config_pixel_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(27),
      Q => \config_pixel_reg[49]_0\(27)
    );
\config_pixel_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(28),
      Q => \config_pixel_reg[49]_0\(28)
    );
\config_pixel_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(29),
      Q => \config_pixel_reg[49]_0\(29)
    );
\config_pixel_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(2),
      Q => \config_pixel_reg[49]_0\(2)
    );
\config_pixel_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(30),
      Q => \config_pixel_reg[49]_0\(30)
    );
\config_pixel_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(31),
      Q => \config_pixel_reg[49]_0\(31)
    );
\config_pixel_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(32),
      Q => \config_pixel_reg[49]_0\(32)
    );
\config_pixel_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(33),
      Q => \config_pixel_reg[49]_0\(33)
    );
\config_pixel_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(34),
      Q => \config_pixel_reg[49]_0\(34)
    );
\config_pixel_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(35),
      Q => \config_pixel_reg[49]_0\(35)
    );
\config_pixel_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(36),
      Q => \config_pixel_reg[49]_0\(36)
    );
\config_pixel_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(37),
      Q => \config_pixel_reg[49]_0\(37)
    );
\config_pixel_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(38),
      Q => \config_pixel_reg[49]_0\(38)
    );
\config_pixel_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(39),
      Q => \config_pixel_reg[49]_0\(39)
    );
\config_pixel_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(3),
      Q => \config_pixel_reg[49]_0\(3)
    );
\config_pixel_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(40),
      Q => \config_pixel_reg[49]_0\(40)
    );
\config_pixel_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(41),
      Q => \config_pixel_reg[49]_0\(41)
    );
\config_pixel_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(42),
      Q => \config_pixel_reg[49]_0\(42)
    );
\config_pixel_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(43),
      Q => \config_pixel_reg[49]_0\(43)
    );
\config_pixel_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(44),
      Q => \config_pixel_reg[49]_0\(44)
    );
\config_pixel_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(45),
      Q => \config_pixel_reg[49]_0\(45)
    );
\config_pixel_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(46),
      Q => \config_pixel_reg[49]_0\(46)
    );
\config_pixel_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(47),
      Q => \config_pixel_reg[49]_0\(47)
    );
\config_pixel_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(48),
      Q => \config_pixel_reg[49]_0\(48)
    );
\config_pixel_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(49),
      Q => \config_pixel_reg[49]_0\(49)
    );
\config_pixel_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(4),
      Q => \config_pixel_reg[49]_0\(4)
    );
\config_pixel_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(5),
      Q => \config_pixel_reg[49]_0\(5)
    );
\config_pixel_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(6),
      Q => \config_pixel_reg[49]_0\(6)
    );
\config_pixel_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(7),
      Q => \config_pixel_reg[49]_0\(7)
    );
\config_pixel_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(8),
      Q => \config_pixel_reg[49]_0\(8)
    );
\config_pixel_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_pixel[49]_i_1_n_0\,
      CLR => \config_pixel_reg[0]_0\,
      D => config_hold_axi(9),
      Q => \config_pixel_reg[49]_0\(9)
    );
config_valid_pixel_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBFF555500000000"
    )
        port map (
      I0 => ack_pixel,
      I1 => vsync_pixel,
      I2 => de_pixel,
      I3 => ack_pixel_reg_0(0),
      I4 => \^config_valid_pixel\,
      I5 => req_sync_pixel(1),
      O => config_valid_pixel_i_1_n_0
    );
config_valid_pixel_reg: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => '1',
      CLR => \config_pixel_reg[0]_0\,
      D => config_valid_pixel_i_1_n_0,
      Q => \^config_valid_pixel\
    );
req_axi_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"32222222"
    )
        port map (
      I0 => req_axi_reg_n_0,
      I1 => ack_sync_axi(1),
      I2 => \out\(0),
      I3 => req_axi_reg_0(0),
      I4 => req_axi_reg_1,
      O => req_axi_i_1_n_0
    );
req_axi_reg: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \config_hold_axi_reg[0]_0\,
      D => req_axi_i_1_n_0,
      Q => req_axi_reg_n_0
    );
\req_sync_pixel_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => '1',
      CLR => \config_pixel_reg[0]_0\,
      D => req_axi_reg_n_0,
      Q => req_sync_pixel(0)
    );
\req_sync_pixel_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => '1',
      CLR => \config_pixel_reg[0]_0\,
      D => req_sync_pixel(0),
      Q => req_sync_pixel(1)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity object_tracker_system_object_tracker_contr_0_1_frame_config_manager is
  port (
    Q : out STD_LOGIC_VECTOR ( 49 downto 0 );
    \out\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    de_pixel : in STD_LOGIC;
    config_valid_pixel : in STD_LOGIC;
    vsync_pixel : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 49 downto 0 );
    pixel_clk : in STD_LOGIC;
    \active_config_reg[49]_0\ : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of object_tracker_system_object_tracker_contr_0_1_frame_config_manager : entity is "frame_config_manager";
end object_tracker_system_object_tracker_contr_0_1_frame_config_manager;

architecture STRUCTURE of object_tracker_system_object_tracker_contr_0_1_frame_config_manager is
  signal \config_accept_pixel__0\ : STD_LOGIC;
begin
\active_config_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(0),
      Q => Q(0)
    );
\active_config_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(10),
      Q => Q(10)
    );
\active_config_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(11),
      Q => Q(11)
    );
\active_config_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(12),
      Q => Q(12)
    );
\active_config_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(13),
      Q => Q(13)
    );
\active_config_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(14),
      Q => Q(14)
    );
\active_config_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(15),
      Q => Q(15)
    );
\active_config_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(16),
      Q => Q(16)
    );
\active_config_reg[17]\: unisim.vcomponents.FDPE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      D => D(17),
      PRE => \active_config_reg[49]_0\,
      Q => Q(17)
    );
\active_config_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(18),
      Q => Q(18)
    );
\active_config_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(19),
      Q => Q(19)
    );
\active_config_reg[1]\: unisim.vcomponents.FDPE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      D => D(1),
      PRE => \active_config_reg[49]_0\,
      Q => Q(1)
    );
\active_config_reg[20]\: unisim.vcomponents.FDPE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      D => D(20),
      PRE => \active_config_reg[49]_0\,
      Q => Q(20)
    );
\active_config_reg[21]\: unisim.vcomponents.FDPE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      D => D(21),
      PRE => \active_config_reg[49]_0\,
      Q => Q(21)
    );
\active_config_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(22),
      Q => Q(22)
    );
\active_config_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(23),
      Q => Q(23)
    );
\active_config_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(24),
      Q => Q(24)
    );
\active_config_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(25),
      Q => Q(25)
    );
\active_config_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(26),
      Q => Q(26)
    );
\active_config_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(27),
      Q => Q(27)
    );
\active_config_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(28),
      Q => Q(28)
    );
\active_config_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(29),
      Q => Q(29)
    );
\active_config_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(2),
      Q => Q(2)
    );
\active_config_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(30),
      Q => Q(30)
    );
\active_config_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(31),
      Q => Q(31)
    );
\active_config_reg[32]\: unisim.vcomponents.FDPE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      D => D(32),
      PRE => \active_config_reg[49]_0\,
      Q => Q(32)
    );
\active_config_reg[33]\: unisim.vcomponents.FDPE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      D => D(33),
      PRE => \active_config_reg[49]_0\,
      Q => Q(33)
    );
\active_config_reg[34]\: unisim.vcomponents.FDPE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      D => D(34),
      PRE => \active_config_reg[49]_0\,
      Q => Q(34)
    );
\active_config_reg[35]\: unisim.vcomponents.FDPE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      D => D(35),
      PRE => \active_config_reg[49]_0\,
      Q => Q(35)
    );
\active_config_reg[36]\: unisim.vcomponents.FDPE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      D => D(36),
      PRE => \active_config_reg[49]_0\,
      Q => Q(36)
    );
\active_config_reg[37]\: unisim.vcomponents.FDPE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      D => D(37),
      PRE => \active_config_reg[49]_0\,
      Q => Q(37)
    );
\active_config_reg[38]\: unisim.vcomponents.FDPE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      D => D(38),
      PRE => \active_config_reg[49]_0\,
      Q => Q(38)
    );
\active_config_reg[39]\: unisim.vcomponents.FDPE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      D => D(39),
      PRE => \active_config_reg[49]_0\,
      Q => Q(39)
    );
\active_config_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(3),
      Q => Q(3)
    );
\active_config_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(40),
      Q => Q(40)
    );
\active_config_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(41),
      Q => Q(41)
    );
\active_config_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(42),
      Q => Q(42)
    );
\active_config_reg[43]\: unisim.vcomponents.FDPE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      D => D(43),
      PRE => \active_config_reg[49]_0\,
      Q => Q(43)
    );
\active_config_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(44),
      Q => Q(44)
    );
\active_config_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(45),
      Q => Q(45)
    );
\active_config_reg[46]\: unisim.vcomponents.FDPE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      D => D(46),
      PRE => \active_config_reg[49]_0\,
      Q => Q(46)
    );
\active_config_reg[47]\: unisim.vcomponents.FDPE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      D => D(47),
      PRE => \active_config_reg[49]_0\,
      Q => Q(47)
    );
\active_config_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(48),
      Q => Q(48)
    );
\active_config_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(49),
      Q => Q(49)
    );
\active_config_reg[4]\: unisim.vcomponents.FDPE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      D => D(4),
      PRE => \active_config_reg[49]_0\,
      Q => Q(4)
    );
\active_config_reg[5]\: unisim.vcomponents.FDPE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      D => D(5),
      PRE => \active_config_reg[49]_0\,
      Q => Q(5)
    );
\active_config_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(6),
      Q => Q(6)
    );
\active_config_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(7),
      Q => Q(7)
    );
\active_config_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(8),
      Q => Q(8)
    );
\active_config_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => \config_accept_pixel__0\,
      CLR => \active_config_reg[49]_0\,
      D => D(9),
      Q => Q(9)
    );
config_accept_pixel: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \out\(0),
      I1 => de_pixel,
      I2 => config_valid_pixel,
      I3 => vsync_pixel,
      O => \config_accept_pixel__0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity object_tracker_system_object_tracker_contr_0_1_snapshot_cdc is
  port (
    D : out STD_LOGIC_VECTOR ( 31 downto 0 );
    \axi_awaddr_reg[5]\ : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    \snapshot_axi_reg[96]_0\ : in STD_LOGIC;
    pixel_clk : in STD_LOGIC;
    \snapshot_hold_pixel_reg[0]_0\ : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \axi_rdata_reg[2]\ : in STD_LOGIC;
    \axi_rdata_reg[0]\ : in STD_LOGIC_VECTOR ( 20 downto 0 );
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 0 to 0 );
    \out\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    req_axi_reg_0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    \axi_rdata_reg[5]\ : in STD_LOGIC;
    \axi_rdata_reg[6]\ : in STD_LOGIC;
    \axi_rdata_reg[7]\ : in STD_LOGIC;
    \axi_rdata_reg[8]\ : in STD_LOGIC;
    \axi_rdata_reg[9]\ : in STD_LOGIC;
    \axi_rdata_reg[10]\ : in STD_LOGIC;
    \axi_rdata_reg[11]\ : in STD_LOGIC;
    \axi_rdata_reg[12]\ : in STD_LOGIC;
    \axi_rdata_reg[13]\ : in STD_LOGIC;
    \axi_rdata_reg[14]\ : in STD_LOGIC;
    \axi_rdata_reg[15]\ : in STD_LOGIC;
    pixel_result_valid : in STD_LOGIC;
    req_axi_reg_1 : in STD_LOGIC;
    capture_snapshot_reg : in STD_LOGIC_VECTOR ( 3 downto 0 );
    capture_snapshot_reg_0 : in STD_LOGIC;
    \snapshot_hold_pixel_reg[96]_0\ : in STD_LOGIC_VECTOR ( 96 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of object_tracker_system_object_tracker_contr_0_1_snapshot_cdc : entity is "snapshot_cdc";
end object_tracker_system_object_tracker_contr_0_1_snapshot_cdc;

architecture STRUCTURE of object_tracker_system_object_tracker_contr_0_1_snapshot_cdc is
  signal \ack_pixel_i_1__0_n_0\ : STD_LOGIC;
  signal ack_pixel_reg_n_0 : STD_LOGIC;
  signal ack_sync_axi : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute async_reg : string;
  attribute async_reg of ack_sync_axi : signal is "true";
  attribute shreg_extract : string;
  attribute shreg_extract of ack_sync_axi : signal is "no";
  signal \axi_rdata[0]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[0]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[0]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[10]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[10]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[2]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[2]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[3]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[3]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[3]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[4]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[4]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[4]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[5]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[5]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[6]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[6]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[7]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[7]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[8]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[8]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[9]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[9]_i_3_n_0\ : STD_LOGIC;
  signal capture_snapshot_i_2_n_0 : STD_LOGIC;
  signal data11 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal data5 : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal data6 : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal data7 : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal data8 : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal data9 : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal req_axi16_out : STD_LOGIC;
  signal \req_axi_i_1__0_n_0\ : STD_LOGIC;
  signal req_axi_reg_n_0 : STD_LOGIC;
  signal req_sync_pixel : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute async_reg of req_sync_pixel : signal is "true";
  attribute shreg_extract of req_sync_pixel : signal is "no";
  signal \snapshot_axi_reg_n_0_[0]\ : STD_LOGIC;
  signal \snapshot_axi_reg_n_0_[1]\ : STD_LOGIC;
  signal \snapshot_axi_reg_n_0_[2]\ : STD_LOGIC;
  signal \snapshot_axi_reg_n_0_[3]\ : STD_LOGIC;
  signal \snapshot_axi_reg_n_0_[4]\ : STD_LOGIC;
  signal \snapshot_axi_reg_n_0_[5]\ : STD_LOGIC;
  signal \snapshot_axi_reg_n_0_[63]\ : STD_LOGIC;
  signal \snapshot_axi_reg_n_0_[64]\ : STD_LOGIC;
  signal \snapshot_axi_reg_n_0_[6]\ : STD_LOGIC;
  signal \snapshot_axi_reg_n_0_[7]\ : STD_LOGIC;
  signal \snapshot_axi_reg_n_0_[8]\ : STD_LOGIC;
  signal \snapshot_axi_reg_n_0_[9]\ : STD_LOGIC;
  signal snapshot_hold_pixel : STD_LOGIC_VECTOR ( 96 downto 0 );
  signal snapshot_hold_pixel_0 : STD_LOGIC;
  signal snapshot_valid : STD_LOGIC;
  attribute ASYNC_REG_boolean : boolean;
  attribute ASYNC_REG_boolean of \ack_sync_axi_reg[0]\ : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of \ack_sync_axi_reg[0]\ : label is "yes";
  attribute SHREG_EXTRACT of \ack_sync_axi_reg[0]\ : label is "no";
  attribute ASYNC_REG_boolean of \ack_sync_axi_reg[1]\ : label is std.standard.true;
  attribute KEEP of \ack_sync_axi_reg[1]\ : label is "yes";
  attribute SHREG_EXTRACT of \ack_sync_axi_reg[1]\ : label is "no";
  attribute ASYNC_REG_boolean of \req_sync_pixel_reg[0]\ : label is std.standard.true;
  attribute KEEP of \req_sync_pixel_reg[0]\ : label is "yes";
  attribute SHREG_EXTRACT of \req_sync_pixel_reg[0]\ : label is "no";
  attribute ASYNC_REG_boolean of \req_sync_pixel_reg[1]\ : label is std.standard.true;
  attribute KEEP of \req_sync_pixel_reg[1]\ : label is "yes";
  attribute SHREG_EXTRACT of \req_sync_pixel_reg[1]\ : label is "no";
begin
\ack_pixel_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E0"
    )
        port map (
      I0 => ack_pixel_reg_n_0,
      I1 => pixel_result_valid,
      I2 => req_sync_pixel(1),
      O => \ack_pixel_i_1__0_n_0\
    );
ack_pixel_reg: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => '1',
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \ack_pixel_i_1__0_n_0\,
      Q => ack_pixel_reg_n_0
    );
\ack_sync_axi_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \snapshot_axi_reg[96]_0\,
      D => ack_pixel_reg_n_0,
      Q => ack_sync_axi(0)
    );
\ack_sync_axi_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \snapshot_axi_reg[96]_0\,
      D => ack_sync_axi(0),
      Q => ack_sync_axi(1)
    );
\axi_rdata[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \axi_rdata[0]_i_2_n_0\,
      I1 => Q(3),
      I2 => \axi_rdata[0]_i_3_n_0\,
      I3 => Q(2),
      I4 => \axi_rdata[0]_i_4_n_0\,
      O => D(0)
    );
\axi_rdata[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data11(0),
      I1 => \snapshot_axi_reg_n_0_[0]\,
      I2 => Q(1),
      I3 => data9(0),
      I4 => Q(0),
      I5 => data8(0),
      O => \axi_rdata[0]_i_2_n_0\
    );
\axi_rdata[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data7(0),
      I1 => data6(0),
      I2 => Q(1),
      I3 => data5(0),
      I4 => Q(0),
      I5 => \axi_rdata_reg[0]\(3),
      O => \axi_rdata[0]_i_3_n_0\
    );
\axi_rdata[0]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \axi_rdata_reg[0]\(11),
      I1 => \axi_rdata_reg[0]\(15),
      I2 => Q(1),
      I3 => \snapshot_axi_reg_n_0_[64]\,
      I4 => Q(0),
      I5 => \axi_rdata_reg[0]\(20),
      O => \axi_rdata[0]_i_4_n_0\
    );
\axi_rdata[10]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \axi_rdata[10]_i_2_n_0\,
      I1 => Q(3),
      I2 => \axi_rdata[10]_i_3_n_0\,
      I3 => Q(2),
      I4 => \axi_rdata_reg[10]\,
      O => D(10)
    );
\axi_rdata[10]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000C808"
    )
        port map (
      I0 => data9(10),
      I1 => Q(0),
      I2 => Q(1),
      I3 => data11(10),
      I4 => Q(2),
      O => \axi_rdata[10]_i_2_n_0\
    );
\axi_rdata[10]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => data6(10),
      I1 => Q(1),
      I2 => data5(10),
      I3 => Q(0),
      I4 => \axi_rdata_reg[0]\(2),
      O => \axi_rdata[10]_i_3_n_0\
    );
\axi_rdata[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0080FFFF00800000"
    )
        port map (
      I0 => Q(0),
      I1 => data11(11),
      I2 => Q(1),
      I3 => Q(2),
      I4 => Q(3),
      I5 => \axi_rdata_reg[11]\,
      O => D(11)
    );
\axi_rdata[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0080FFFF00800000"
    )
        port map (
      I0 => Q(0),
      I1 => data11(12),
      I2 => Q(1),
      I3 => Q(2),
      I4 => Q(3),
      I5 => \axi_rdata_reg[12]\,
      O => D(12)
    );
\axi_rdata[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0080FFFF00800000"
    )
        port map (
      I0 => Q(0),
      I1 => data11(13),
      I2 => Q(1),
      I3 => Q(2),
      I4 => Q(3),
      I5 => \axi_rdata_reg[13]\,
      O => D(13)
    );
\axi_rdata[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0080FFFF00800000"
    )
        port map (
      I0 => Q(0),
      I1 => data11(14),
      I2 => Q(1),
      I3 => Q(2),
      I4 => Q(3),
      I5 => \axi_rdata_reg[14]\,
      O => D(14)
    );
\axi_rdata[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0080FFFF00800000"
    )
        port map (
      I0 => Q(0),
      I1 => data11(15),
      I2 => Q(1),
      I3 => Q(2),
      I4 => Q(3),
      I5 => \axi_rdata_reg[15]\,
      O => D(15)
    );
\axi_rdata[16]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => Q(3),
      I1 => Q(2),
      I2 => Q(1),
      I3 => data11(16),
      I4 => Q(0),
      O => D(16)
    );
\axi_rdata[17]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => Q(3),
      I1 => Q(2),
      I2 => Q(1),
      I3 => data11(17),
      I4 => Q(0),
      O => D(17)
    );
\axi_rdata[18]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => Q(3),
      I1 => Q(2),
      I2 => Q(1),
      I3 => data11(18),
      I4 => Q(0),
      O => D(18)
    );
\axi_rdata[19]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => Q(3),
      I1 => Q(2),
      I2 => Q(1),
      I3 => data11(19),
      I4 => Q(0),
      O => D(19)
    );
\axi_rdata[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \axi_rdata[1]_i_2_n_0\,
      I1 => Q(3),
      I2 => \axi_rdata[1]_i_3_n_0\,
      I3 => Q(2),
      I4 => \axi_rdata[1]_i_4_n_0\,
      O => D(1)
    );
\axi_rdata[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data11(1),
      I1 => \snapshot_axi_reg_n_0_[1]\,
      I2 => Q(1),
      I3 => data9(1),
      I4 => Q(0),
      I5 => data8(1),
      O => \axi_rdata[1]_i_2_n_0\
    );
\axi_rdata[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data7(1),
      I1 => data6(1),
      I2 => Q(1),
      I3 => data5(1),
      I4 => Q(0),
      I5 => \axi_rdata_reg[0]\(4),
      O => \axi_rdata[1]_i_3_n_0\
    );
\axi_rdata[1]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \axi_rdata_reg[0]\(12),
      I1 => \axi_rdata_reg[0]\(16),
      I2 => Q(1),
      I3 => \snapshot_axi_reg_n_0_[63]\,
      I4 => Q(0),
      I5 => \axi_rdata_reg[0]\(19),
      O => \axi_rdata[1]_i_4_n_0\
    );
\axi_rdata[20]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => Q(3),
      I1 => Q(2),
      I2 => Q(1),
      I3 => data11(20),
      I4 => Q(0),
      O => D(20)
    );
\axi_rdata[21]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => Q(3),
      I1 => Q(2),
      I2 => Q(1),
      I3 => data11(21),
      I4 => Q(0),
      O => D(21)
    );
\axi_rdata[22]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => Q(3),
      I1 => Q(2),
      I2 => Q(1),
      I3 => data11(22),
      I4 => Q(0),
      O => D(22)
    );
\axi_rdata[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => Q(3),
      I1 => Q(2),
      I2 => Q(1),
      I3 => data11(23),
      I4 => Q(0),
      O => D(23)
    );
\axi_rdata[24]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => Q(3),
      I1 => Q(2),
      I2 => Q(1),
      I3 => data11(24),
      I4 => Q(0),
      O => D(24)
    );
\axi_rdata[25]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => Q(3),
      I1 => Q(2),
      I2 => Q(1),
      I3 => data11(25),
      I4 => Q(0),
      O => D(25)
    );
\axi_rdata[26]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => Q(3),
      I1 => Q(2),
      I2 => Q(1),
      I3 => data11(26),
      I4 => Q(0),
      O => D(26)
    );
\axi_rdata[27]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => Q(3),
      I1 => Q(2),
      I2 => Q(1),
      I3 => data11(27),
      I4 => Q(0),
      O => D(27)
    );
\axi_rdata[28]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => Q(3),
      I1 => Q(2),
      I2 => Q(1),
      I3 => data11(28),
      I4 => Q(0),
      O => D(28)
    );
\axi_rdata[29]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => Q(3),
      I1 => Q(2),
      I2 => Q(1),
      I3 => data11(29),
      I4 => Q(0),
      O => D(29)
    );
\axi_rdata[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \axi_rdata[2]_i_2_n_0\,
      I1 => Q(3),
      I2 => \axi_rdata[2]_i_3_n_0\,
      I3 => Q(2),
      I4 => \axi_rdata_reg[2]\,
      O => D(2)
    );
\axi_rdata[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data11(2),
      I1 => \snapshot_axi_reg_n_0_[2]\,
      I2 => Q(1),
      I3 => data9(2),
      I4 => Q(0),
      I5 => data8(2),
      O => \axi_rdata[2]_i_2_n_0\
    );
\axi_rdata[2]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data7(2),
      I1 => data6(2),
      I2 => Q(1),
      I3 => data5(2),
      I4 => Q(0),
      I5 => \axi_rdata_reg[0]\(5),
      O => \axi_rdata[2]_i_3_n_0\
    );
\axi_rdata[30]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => Q(3),
      I1 => Q(2),
      I2 => Q(1),
      I3 => data11(30),
      I4 => Q(0),
      O => D(30)
    );
\axi_rdata[31]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => Q(3),
      I1 => Q(2),
      I2 => Q(1),
      I3 => data11(31),
      I4 => Q(0),
      O => D(31)
    );
\axi_rdata[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \axi_rdata[3]_i_2_n_0\,
      I1 => Q(3),
      I2 => \axi_rdata[3]_i_3_n_0\,
      I3 => Q(2),
      I4 => \axi_rdata[3]_i_4_n_0\,
      O => D(3)
    );
\axi_rdata[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data11(3),
      I1 => \snapshot_axi_reg_n_0_[3]\,
      I2 => Q(1),
      I3 => data9(3),
      I4 => Q(0),
      I5 => data8(3),
      O => \axi_rdata[3]_i_2_n_0\
    );
\axi_rdata[3]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data7(3),
      I1 => data6(3),
      I2 => Q(1),
      I3 => data5(3),
      I4 => Q(0),
      I5 => \axi_rdata_reg[0]\(6),
      O => \axi_rdata[3]_i_3_n_0\
    );
\axi_rdata[3]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFC0AFC0AFC0A0C0"
    )
        port map (
      I0 => \axi_rdata_reg[0]\(13),
      I1 => \axi_rdata_reg[0]\(17),
      I2 => Q(1),
      I3 => Q(0),
      I4 => ack_sync_axi(1),
      I5 => req_axi_reg_n_0,
      O => \axi_rdata[3]_i_4_n_0\
    );
\axi_rdata[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \axi_rdata[4]_i_2_n_0\,
      I1 => Q(3),
      I2 => \axi_rdata[4]_i_3_n_0\,
      I3 => Q(2),
      I4 => \axi_rdata[4]_i_4_n_0\,
      O => D(4)
    );
\axi_rdata[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data11(4),
      I1 => \snapshot_axi_reg_n_0_[4]\,
      I2 => Q(1),
      I3 => data9(4),
      I4 => Q(0),
      I5 => data8(4),
      O => \axi_rdata[4]_i_2_n_0\
    );
\axi_rdata[4]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data7(4),
      I1 => data6(4),
      I2 => Q(1),
      I3 => data5(4),
      I4 => Q(0),
      I5 => \axi_rdata_reg[0]\(7),
      O => \axi_rdata[4]_i_3_n_0\
    );
\axi_rdata[4]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => \axi_rdata_reg[0]\(14),
      I1 => \axi_rdata_reg[0]\(18),
      I2 => Q(1),
      I3 => Q(0),
      I4 => snapshot_valid,
      O => \axi_rdata[4]_i_4_n_0\
    );
\axi_rdata[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \axi_rdata[5]_i_2_n_0\,
      I1 => Q(3),
      I2 => \axi_rdata[5]_i_3_n_0\,
      I3 => Q(2),
      I4 => \axi_rdata_reg[5]\,
      O => D(5)
    );
\axi_rdata[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data11(5),
      I1 => \snapshot_axi_reg_n_0_[5]\,
      I2 => Q(1),
      I3 => data9(5),
      I4 => Q(0),
      I5 => data8(5),
      O => \axi_rdata[5]_i_2_n_0\
    );
\axi_rdata[5]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data7(5),
      I1 => data6(5),
      I2 => Q(1),
      I3 => data5(5),
      I4 => Q(0),
      I5 => \axi_rdata_reg[0]\(8),
      O => \axi_rdata[5]_i_3_n_0\
    );
\axi_rdata[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \axi_rdata[6]_i_2_n_0\,
      I1 => Q(3),
      I2 => \axi_rdata[6]_i_3_n_0\,
      I3 => Q(2),
      I4 => \axi_rdata_reg[6]\,
      O => D(6)
    );
\axi_rdata[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data11(6),
      I1 => \snapshot_axi_reg_n_0_[6]\,
      I2 => Q(1),
      I3 => data9(6),
      I4 => Q(0),
      I5 => data8(6),
      O => \axi_rdata[6]_i_2_n_0\
    );
\axi_rdata[6]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data7(6),
      I1 => data6(6),
      I2 => Q(1),
      I3 => data5(6),
      I4 => Q(0),
      I5 => \axi_rdata_reg[0]\(9),
      O => \axi_rdata[6]_i_3_n_0\
    );
\axi_rdata[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \axi_rdata[7]_i_2_n_0\,
      I1 => Q(3),
      I2 => \axi_rdata[7]_i_3_n_0\,
      I3 => Q(2),
      I4 => \axi_rdata_reg[7]\,
      O => D(7)
    );
\axi_rdata[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data11(7),
      I1 => \snapshot_axi_reg_n_0_[7]\,
      I2 => Q(1),
      I3 => data9(7),
      I4 => Q(0),
      I5 => data8(7),
      O => \axi_rdata[7]_i_2_n_0\
    );
\axi_rdata[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data7(7),
      I1 => data6(7),
      I2 => Q(1),
      I3 => data5(7),
      I4 => Q(0),
      I5 => \axi_rdata_reg[0]\(10),
      O => \axi_rdata[7]_i_3_n_0\
    );
\axi_rdata[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \axi_rdata[8]_i_2_n_0\,
      I1 => Q(3),
      I2 => \axi_rdata[8]_i_3_n_0\,
      I3 => Q(2),
      I4 => \axi_rdata_reg[8]\,
      O => D(8)
    );
\axi_rdata[8]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data11(8),
      I1 => \snapshot_axi_reg_n_0_[8]\,
      I2 => Q(1),
      I3 => data9(8),
      I4 => Q(0),
      I5 => data8(8),
      O => \axi_rdata[8]_i_2_n_0\
    );
\axi_rdata[8]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data7(8),
      I1 => data6(8),
      I2 => Q(1),
      I3 => data5(8),
      I4 => Q(0),
      I5 => \axi_rdata_reg[0]\(0),
      O => \axi_rdata[8]_i_3_n_0\
    );
\axi_rdata[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \axi_rdata[9]_i_2_n_0\,
      I1 => Q(3),
      I2 => \axi_rdata[9]_i_3_n_0\,
      I3 => Q(2),
      I4 => \axi_rdata_reg[9]\,
      O => D(9)
    );
\axi_rdata[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data11(9),
      I1 => \snapshot_axi_reg_n_0_[9]\,
      I2 => Q(1),
      I3 => data9(9),
      I4 => Q(0),
      I5 => data8(9),
      O => \axi_rdata[9]_i_2_n_0\
    );
\axi_rdata[9]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => data7(9),
      I1 => data6(9),
      I2 => Q(1),
      I3 => data5(9),
      I4 => Q(0),
      I5 => \axi_rdata_reg[0]\(1),
      O => \axi_rdata[9]_i_3_n_0\
    );
capture_snapshot_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000002000"
    )
        port map (
      I0 => capture_snapshot_reg(3),
      I1 => capture_snapshot_reg(0),
      I2 => capture_snapshot_i_2_n_0,
      I3 => capture_snapshot_reg(2),
      I4 => capture_snapshot_reg(1),
      I5 => capture_snapshot_reg_0,
      O => \axi_awaddr_reg[5]\
    );
capture_snapshot_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0200000000000000"
    )
        port map (
      I0 => s00_axi_wdata(0),
      I1 => req_axi_reg_n_0,
      I2 => ack_sync_axi(1),
      I3 => s00_axi_wstrb(0),
      I4 => \out\(0),
      I5 => req_axi_reg_0(0),
      O => capture_snapshot_i_2_n_0
    );
\req_axi_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"32222222"
    )
        port map (
      I0 => req_axi_reg_n_0,
      I1 => ack_sync_axi(1),
      I2 => req_axi_reg_0(0),
      I3 => \out\(0),
      I4 => req_axi_reg_1,
      O => \req_axi_i_1__0_n_0\
    );
req_axi_reg: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \snapshot_axi_reg[96]_0\,
      D => \req_axi_i_1__0_n_0\,
      Q => req_axi_reg_n_0
    );
\req_sync_pixel_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => '1',
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => req_axi_reg_n_0,
      Q => req_sync_pixel(0)
    );
\req_sync_pixel_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => '1',
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => req_sync_pixel(0),
      Q => req_sync_pixel(1)
    );
\snapshot_axi[96]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => req_axi_reg_n_0,
      I1 => ack_sync_axi(1),
      O => req_axi16_out
    );
\snapshot_axi_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(0),
      Q => \snapshot_axi_reg_n_0_[0]\
    );
\snapshot_axi_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(10),
      Q => data9(0)
    );
\snapshot_axi_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(11),
      Q => data9(1)
    );
\snapshot_axi_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(12),
      Q => data9(2)
    );
\snapshot_axi_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(13),
      Q => data9(3)
    );
\snapshot_axi_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(14),
      Q => data9(4)
    );
\snapshot_axi_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(15),
      Q => data9(5)
    );
\snapshot_axi_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(16),
      Q => data9(6)
    );
\snapshot_axi_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(17),
      Q => data9(7)
    );
\snapshot_axi_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(18),
      Q => data9(8)
    );
\snapshot_axi_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(19),
      Q => data9(9)
    );
\snapshot_axi_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(1),
      Q => \snapshot_axi_reg_n_0_[1]\
    );
\snapshot_axi_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(20),
      Q => data9(10)
    );
\snapshot_axi_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(21),
      Q => data8(0)
    );
\snapshot_axi_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(22),
      Q => data8(1)
    );
\snapshot_axi_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(23),
      Q => data8(2)
    );
\snapshot_axi_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(24),
      Q => data8(3)
    );
\snapshot_axi_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(25),
      Q => data8(4)
    );
\snapshot_axi_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(26),
      Q => data8(5)
    );
\snapshot_axi_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(27),
      Q => data8(6)
    );
\snapshot_axi_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(28),
      Q => data8(7)
    );
\snapshot_axi_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(29),
      Q => data8(8)
    );
\snapshot_axi_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(2),
      Q => \snapshot_axi_reg_n_0_[2]\
    );
\snapshot_axi_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(30),
      Q => data8(9)
    );
\snapshot_axi_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(31),
      Q => data7(0)
    );
\snapshot_axi_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(32),
      Q => data7(1)
    );
\snapshot_axi_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(33),
      Q => data7(2)
    );
\snapshot_axi_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(34),
      Q => data7(3)
    );
\snapshot_axi_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(35),
      Q => data7(4)
    );
\snapshot_axi_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(36),
      Q => data7(5)
    );
\snapshot_axi_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(37),
      Q => data7(6)
    );
\snapshot_axi_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(38),
      Q => data7(7)
    );
\snapshot_axi_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(39),
      Q => data7(8)
    );
\snapshot_axi_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(3),
      Q => \snapshot_axi_reg_n_0_[3]\
    );
\snapshot_axi_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(40),
      Q => data7(9)
    );
\snapshot_axi_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(41),
      Q => data6(0)
    );
\snapshot_axi_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(42),
      Q => data6(1)
    );
\snapshot_axi_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(43),
      Q => data6(2)
    );
\snapshot_axi_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(44),
      Q => data6(3)
    );
\snapshot_axi_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(45),
      Q => data6(4)
    );
\snapshot_axi_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(46),
      Q => data6(5)
    );
\snapshot_axi_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(47),
      Q => data6(6)
    );
\snapshot_axi_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(48),
      Q => data6(7)
    );
\snapshot_axi_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(49),
      Q => data6(8)
    );
\snapshot_axi_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(4),
      Q => \snapshot_axi_reg_n_0_[4]\
    );
\snapshot_axi_reg[50]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(50),
      Q => data6(9)
    );
\snapshot_axi_reg[51]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(51),
      Q => data6(10)
    );
\snapshot_axi_reg[52]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(52),
      Q => data5(0)
    );
\snapshot_axi_reg[53]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(53),
      Q => data5(1)
    );
\snapshot_axi_reg[54]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(54),
      Q => data5(2)
    );
\snapshot_axi_reg[55]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(55),
      Q => data5(3)
    );
\snapshot_axi_reg[56]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(56),
      Q => data5(4)
    );
\snapshot_axi_reg[57]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(57),
      Q => data5(5)
    );
\snapshot_axi_reg[58]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(58),
      Q => data5(6)
    );
\snapshot_axi_reg[59]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(59),
      Q => data5(7)
    );
\snapshot_axi_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(5),
      Q => \snapshot_axi_reg_n_0_[5]\
    );
\snapshot_axi_reg[60]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(60),
      Q => data5(8)
    );
\snapshot_axi_reg[61]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(61),
      Q => data5(9)
    );
\snapshot_axi_reg[62]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(62),
      Q => data5(10)
    );
\snapshot_axi_reg[63]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(63),
      Q => \snapshot_axi_reg_n_0_[63]\
    );
\snapshot_axi_reg[64]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(64),
      Q => \snapshot_axi_reg_n_0_[64]\
    );
\snapshot_axi_reg[65]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(65),
      Q => data11(0)
    );
\snapshot_axi_reg[66]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(66),
      Q => data11(1)
    );
\snapshot_axi_reg[67]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(67),
      Q => data11(2)
    );
\snapshot_axi_reg[68]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(68),
      Q => data11(3)
    );
\snapshot_axi_reg[69]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(69),
      Q => data11(4)
    );
\snapshot_axi_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(6),
      Q => \snapshot_axi_reg_n_0_[6]\
    );
\snapshot_axi_reg[70]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(70),
      Q => data11(5)
    );
\snapshot_axi_reg[71]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(71),
      Q => data11(6)
    );
\snapshot_axi_reg[72]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(72),
      Q => data11(7)
    );
\snapshot_axi_reg[73]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(73),
      Q => data11(8)
    );
\snapshot_axi_reg[74]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(74),
      Q => data11(9)
    );
\snapshot_axi_reg[75]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(75),
      Q => data11(10)
    );
\snapshot_axi_reg[76]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(76),
      Q => data11(11)
    );
\snapshot_axi_reg[77]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(77),
      Q => data11(12)
    );
\snapshot_axi_reg[78]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(78),
      Q => data11(13)
    );
\snapshot_axi_reg[79]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(79),
      Q => data11(14)
    );
\snapshot_axi_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(7),
      Q => \snapshot_axi_reg_n_0_[7]\
    );
\snapshot_axi_reg[80]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(80),
      Q => data11(15)
    );
\snapshot_axi_reg[81]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(81),
      Q => data11(16)
    );
\snapshot_axi_reg[82]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(82),
      Q => data11(17)
    );
\snapshot_axi_reg[83]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(83),
      Q => data11(18)
    );
\snapshot_axi_reg[84]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(84),
      Q => data11(19)
    );
\snapshot_axi_reg[85]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(85),
      Q => data11(20)
    );
\snapshot_axi_reg[86]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(86),
      Q => data11(21)
    );
\snapshot_axi_reg[87]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(87),
      Q => data11(22)
    );
\snapshot_axi_reg[88]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(88),
      Q => data11(23)
    );
\snapshot_axi_reg[89]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(89),
      Q => data11(24)
    );
\snapshot_axi_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(8),
      Q => \snapshot_axi_reg_n_0_[8]\
    );
\snapshot_axi_reg[90]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(90),
      Q => data11(25)
    );
\snapshot_axi_reg[91]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(91),
      Q => data11(26)
    );
\snapshot_axi_reg[92]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(92),
      Q => data11(27)
    );
\snapshot_axi_reg[93]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(93),
      Q => data11(28)
    );
\snapshot_axi_reg[94]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(94),
      Q => data11(29)
    );
\snapshot_axi_reg[95]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(95),
      Q => data11(30)
    );
\snapshot_axi_reg[96]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(96),
      Q => data11(31)
    );
\snapshot_axi_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => snapshot_hold_pixel(9),
      Q => \snapshot_axi_reg_n_0_[9]\
    );
\snapshot_hold_pixel[96]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => req_sync_pixel(1),
      I1 => ack_pixel_reg_n_0,
      I2 => pixel_result_valid,
      O => snapshot_hold_pixel_0
    );
\snapshot_hold_pixel_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(0),
      Q => snapshot_hold_pixel(0)
    );
\snapshot_hold_pixel_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(10),
      Q => snapshot_hold_pixel(10)
    );
\snapshot_hold_pixel_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(11),
      Q => snapshot_hold_pixel(11)
    );
\snapshot_hold_pixel_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(12),
      Q => snapshot_hold_pixel(12)
    );
\snapshot_hold_pixel_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(13),
      Q => snapshot_hold_pixel(13)
    );
\snapshot_hold_pixel_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(14),
      Q => snapshot_hold_pixel(14)
    );
\snapshot_hold_pixel_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(15),
      Q => snapshot_hold_pixel(15)
    );
\snapshot_hold_pixel_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(16),
      Q => snapshot_hold_pixel(16)
    );
\snapshot_hold_pixel_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(17),
      Q => snapshot_hold_pixel(17)
    );
\snapshot_hold_pixel_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(18),
      Q => snapshot_hold_pixel(18)
    );
\snapshot_hold_pixel_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(19),
      Q => snapshot_hold_pixel(19)
    );
\snapshot_hold_pixel_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(1),
      Q => snapshot_hold_pixel(1)
    );
\snapshot_hold_pixel_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(20),
      Q => snapshot_hold_pixel(20)
    );
\snapshot_hold_pixel_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(21),
      Q => snapshot_hold_pixel(21)
    );
\snapshot_hold_pixel_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(22),
      Q => snapshot_hold_pixel(22)
    );
\snapshot_hold_pixel_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(23),
      Q => snapshot_hold_pixel(23)
    );
\snapshot_hold_pixel_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(24),
      Q => snapshot_hold_pixel(24)
    );
\snapshot_hold_pixel_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(25),
      Q => snapshot_hold_pixel(25)
    );
\snapshot_hold_pixel_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(26),
      Q => snapshot_hold_pixel(26)
    );
\snapshot_hold_pixel_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(27),
      Q => snapshot_hold_pixel(27)
    );
\snapshot_hold_pixel_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(28),
      Q => snapshot_hold_pixel(28)
    );
\snapshot_hold_pixel_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(29),
      Q => snapshot_hold_pixel(29)
    );
\snapshot_hold_pixel_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(2),
      Q => snapshot_hold_pixel(2)
    );
\snapshot_hold_pixel_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(30),
      Q => snapshot_hold_pixel(30)
    );
\snapshot_hold_pixel_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(31),
      Q => snapshot_hold_pixel(31)
    );
\snapshot_hold_pixel_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(32),
      Q => snapshot_hold_pixel(32)
    );
\snapshot_hold_pixel_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(33),
      Q => snapshot_hold_pixel(33)
    );
\snapshot_hold_pixel_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(34),
      Q => snapshot_hold_pixel(34)
    );
\snapshot_hold_pixel_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(35),
      Q => snapshot_hold_pixel(35)
    );
\snapshot_hold_pixel_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(36),
      Q => snapshot_hold_pixel(36)
    );
\snapshot_hold_pixel_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(37),
      Q => snapshot_hold_pixel(37)
    );
\snapshot_hold_pixel_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(38),
      Q => snapshot_hold_pixel(38)
    );
\snapshot_hold_pixel_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(39),
      Q => snapshot_hold_pixel(39)
    );
\snapshot_hold_pixel_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(3),
      Q => snapshot_hold_pixel(3)
    );
\snapshot_hold_pixel_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(40),
      Q => snapshot_hold_pixel(40)
    );
\snapshot_hold_pixel_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(41),
      Q => snapshot_hold_pixel(41)
    );
\snapshot_hold_pixel_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(42),
      Q => snapshot_hold_pixel(42)
    );
\snapshot_hold_pixel_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(43),
      Q => snapshot_hold_pixel(43)
    );
\snapshot_hold_pixel_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(44),
      Q => snapshot_hold_pixel(44)
    );
\snapshot_hold_pixel_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(45),
      Q => snapshot_hold_pixel(45)
    );
\snapshot_hold_pixel_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(46),
      Q => snapshot_hold_pixel(46)
    );
\snapshot_hold_pixel_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(47),
      Q => snapshot_hold_pixel(47)
    );
\snapshot_hold_pixel_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(48),
      Q => snapshot_hold_pixel(48)
    );
\snapshot_hold_pixel_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(49),
      Q => snapshot_hold_pixel(49)
    );
\snapshot_hold_pixel_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(4),
      Q => snapshot_hold_pixel(4)
    );
\snapshot_hold_pixel_reg[50]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(50),
      Q => snapshot_hold_pixel(50)
    );
\snapshot_hold_pixel_reg[51]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(51),
      Q => snapshot_hold_pixel(51)
    );
\snapshot_hold_pixel_reg[52]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(52),
      Q => snapshot_hold_pixel(52)
    );
\snapshot_hold_pixel_reg[53]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(53),
      Q => snapshot_hold_pixel(53)
    );
\snapshot_hold_pixel_reg[54]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(54),
      Q => snapshot_hold_pixel(54)
    );
\snapshot_hold_pixel_reg[55]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(55),
      Q => snapshot_hold_pixel(55)
    );
\snapshot_hold_pixel_reg[56]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(56),
      Q => snapshot_hold_pixel(56)
    );
\snapshot_hold_pixel_reg[57]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(57),
      Q => snapshot_hold_pixel(57)
    );
\snapshot_hold_pixel_reg[58]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(58),
      Q => snapshot_hold_pixel(58)
    );
\snapshot_hold_pixel_reg[59]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(59),
      Q => snapshot_hold_pixel(59)
    );
\snapshot_hold_pixel_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(5),
      Q => snapshot_hold_pixel(5)
    );
\snapshot_hold_pixel_reg[60]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(60),
      Q => snapshot_hold_pixel(60)
    );
\snapshot_hold_pixel_reg[61]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(61),
      Q => snapshot_hold_pixel(61)
    );
\snapshot_hold_pixel_reg[62]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(62),
      Q => snapshot_hold_pixel(62)
    );
\snapshot_hold_pixel_reg[63]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(63),
      Q => snapshot_hold_pixel(63)
    );
\snapshot_hold_pixel_reg[64]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(64),
      Q => snapshot_hold_pixel(64)
    );
\snapshot_hold_pixel_reg[65]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(65),
      Q => snapshot_hold_pixel(65)
    );
\snapshot_hold_pixel_reg[66]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(66),
      Q => snapshot_hold_pixel(66)
    );
\snapshot_hold_pixel_reg[67]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(67),
      Q => snapshot_hold_pixel(67)
    );
\snapshot_hold_pixel_reg[68]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(68),
      Q => snapshot_hold_pixel(68)
    );
\snapshot_hold_pixel_reg[69]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(69),
      Q => snapshot_hold_pixel(69)
    );
\snapshot_hold_pixel_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(6),
      Q => snapshot_hold_pixel(6)
    );
\snapshot_hold_pixel_reg[70]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(70),
      Q => snapshot_hold_pixel(70)
    );
\snapshot_hold_pixel_reg[71]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(71),
      Q => snapshot_hold_pixel(71)
    );
\snapshot_hold_pixel_reg[72]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(72),
      Q => snapshot_hold_pixel(72)
    );
\snapshot_hold_pixel_reg[73]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(73),
      Q => snapshot_hold_pixel(73)
    );
\snapshot_hold_pixel_reg[74]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(74),
      Q => snapshot_hold_pixel(74)
    );
\snapshot_hold_pixel_reg[75]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(75),
      Q => snapshot_hold_pixel(75)
    );
\snapshot_hold_pixel_reg[76]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(76),
      Q => snapshot_hold_pixel(76)
    );
\snapshot_hold_pixel_reg[77]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(77),
      Q => snapshot_hold_pixel(77)
    );
\snapshot_hold_pixel_reg[78]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(78),
      Q => snapshot_hold_pixel(78)
    );
\snapshot_hold_pixel_reg[79]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(79),
      Q => snapshot_hold_pixel(79)
    );
\snapshot_hold_pixel_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(7),
      Q => snapshot_hold_pixel(7)
    );
\snapshot_hold_pixel_reg[80]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(80),
      Q => snapshot_hold_pixel(80)
    );
\snapshot_hold_pixel_reg[81]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(81),
      Q => snapshot_hold_pixel(81)
    );
\snapshot_hold_pixel_reg[82]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(82),
      Q => snapshot_hold_pixel(82)
    );
\snapshot_hold_pixel_reg[83]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(83),
      Q => snapshot_hold_pixel(83)
    );
\snapshot_hold_pixel_reg[84]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(84),
      Q => snapshot_hold_pixel(84)
    );
\snapshot_hold_pixel_reg[85]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(85),
      Q => snapshot_hold_pixel(85)
    );
\snapshot_hold_pixel_reg[86]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(86),
      Q => snapshot_hold_pixel(86)
    );
\snapshot_hold_pixel_reg[87]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(87),
      Q => snapshot_hold_pixel(87)
    );
\snapshot_hold_pixel_reg[88]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(88),
      Q => snapshot_hold_pixel(88)
    );
\snapshot_hold_pixel_reg[89]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(89),
      Q => snapshot_hold_pixel(89)
    );
\snapshot_hold_pixel_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(8),
      Q => snapshot_hold_pixel(8)
    );
\snapshot_hold_pixel_reg[90]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(90),
      Q => snapshot_hold_pixel(90)
    );
\snapshot_hold_pixel_reg[91]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(91),
      Q => snapshot_hold_pixel(91)
    );
\snapshot_hold_pixel_reg[92]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(92),
      Q => snapshot_hold_pixel(92)
    );
\snapshot_hold_pixel_reg[93]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(93),
      Q => snapshot_hold_pixel(93)
    );
\snapshot_hold_pixel_reg[94]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(94),
      Q => snapshot_hold_pixel(94)
    );
\snapshot_hold_pixel_reg[95]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(95),
      Q => snapshot_hold_pixel(95)
    );
\snapshot_hold_pixel_reg[96]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(96),
      Q => snapshot_hold_pixel(96)
    );
\snapshot_hold_pixel_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => pixel_clk,
      CE => snapshot_hold_pixel_0,
      CLR => \snapshot_hold_pixel_reg[0]_0\,
      D => \snapshot_hold_pixel_reg[96]_0\(9),
      Q => snapshot_hold_pixel(9)
    );
snapshot_valid_reg: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => req_axi16_out,
      CLR => \snapshot_axi_reg[96]_0\,
      D => '1',
      Q => snapshot_valid
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity object_tracker_system_object_tracker_contr_0_1_object_tracker_controller_v1_0_S00_AXI is
  port (
    S_AXI_AWREADY : out STD_LOGIC;
    S_AXI_WREADY : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 49 downto 0 );
    S_AXI_ARREADY : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    axi_rvalid_reg_0 : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    pixel_rst_n : in STD_LOGIC;
    pixel_clk_locked_in : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    pixel_clk : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    D : in STD_LOGIC_VECTOR ( 96 downto 0 );
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 1 downto 0 );
    de_pixel : in STD_LOGIC;
    vsync_pixel : in STD_LOGIC;
    pixel_result_valid : in STD_LOGIC;
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of object_tracker_system_object_tracker_contr_0_1_object_tracker_controller_v1_0_S00_AXI : entity is "object_tracker_controller_v1_0_S00_AXI";
end object_tracker_system_object_tracker_contr_0_1_object_tracker_controller_v1_0_S00_AXI;

architecture STRUCTURE of object_tracker_system_object_tracker_contr_0_1_object_tracker_controller_v1_0_S00_AXI is
  signal \^s_axi_arready\ : STD_LOGIC;
  signal \^s_axi_awready\ : STD_LOGIC;
  signal \^s_axi_wready\ : STD_LOGIC;
  signal apply_config_reg_n_0 : STD_LOGIC;
  signal aw_en_i_1_n_0 : STD_LOGIC;
  signal aw_en_reg_n_0 : STD_LOGIC;
  signal axi_arready0 : STD_LOGIC;
  signal axi_awready0 : STD_LOGIC;
  signal axi_awready_i_1_n_0 : STD_LOGIC;
  signal axi_bvalid_i_1_n_0 : STD_LOGIC;
  signal axi_cdc_rst_n : STD_LOGIC;
  signal \axi_rdata[10]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[11]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[12]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[13]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[14]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[15]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[6]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[7]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[8]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[9]_i_4_n_0\ : STD_LOGIC;
  signal axi_reset_insta_n_1 : STD_LOGIC;
  signal axi_reset_insta_n_2 : STD_LOGIC;
  signal axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal \^axi_rvalid_reg_0\ : STD_LOGIC;
  signal axi_wready_i_1_n_0 : STD_LOGIC;
  signal b_max : STD_LOGIC;
  signal \b_max[7]_i_2_n_0\ : STD_LOGIC;
  signal b_min : STD_LOGIC;
  signal capture_snapshot_i_3_n_0 : STD_LOGIC;
  signal capture_snapshot_reg_n_0 : STD_LOGIC;
  signal config_axi : STD_LOGIC_VECTOR ( 49 downto 0 );
  signal config_cdc_insta_n_1 : STD_LOGIC;
  signal config_cdc_insta_n_2 : STD_LOGIC;
  signal config_pixel : STD_LOGIC_VECTOR ( 49 downto 0 );
  signal config_valid_pixel : STD_LOGIC;
  signal g_max : STD_LOGIC;
  signal g_min : STD_LOGIC;
  signal overlay_en : STD_LOGIC;
  signal overlay_en_i_1_n_0 : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal pixel_cdc_rst_n : STD_LOGIC;
  signal pixel_ready_sync : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute async_reg : string;
  attribute async_reg of pixel_ready_sync : signal is "true";
  attribute shreg_extract : string;
  attribute shreg_extract of pixel_ready_sync : signal is "no";
  signal pixel_reset_insta_n_1 : STD_LOGIC;
  signal pixel_reset_insta_n_2 : STD_LOGIC;
  signal r_max : STD_LOGIC;
  signal r_min : STD_LOGIC;
  signal reg_data_out : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \^s00_axi_bvalid\ : STD_LOGIC;
  signal sel0 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal slv_reg_rden : STD_LOGIC;
  signal snapshot_cdc_insta_n_32 : STD_LOGIC;
  signal tracker_en_i_1_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \b_max[7]_i_2\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of capture_snapshot_i_3 : label is "soft_lutpair0";
  attribute ASYNC_REG_boolean : boolean;
  attribute ASYNC_REG_boolean of \pixel_ready_sync_reg[0]\ : label is std.standard.true;
  attribute KEEP : string;
  attribute KEEP of \pixel_ready_sync_reg[0]\ : label is "yes";
  attribute SHREG_EXTRACT of \pixel_ready_sync_reg[0]\ : label is "no";
  attribute ASYNC_REG_boolean of \pixel_ready_sync_reg[1]\ : label is std.standard.true;
  attribute KEEP of \pixel_ready_sync_reg[1]\ : label is "yes";
  attribute SHREG_EXTRACT of \pixel_ready_sync_reg[1]\ : label is "no";
begin
  S_AXI_ARREADY <= \^s_axi_arready\;
  S_AXI_AWREADY <= \^s_axi_awready\;
  S_AXI_WREADY <= \^s_axi_wready\;
  axi_rvalid_reg_0 <= \^axi_rvalid_reg_0\;
  s00_axi_bvalid <= \^s00_axi_bvalid\;
apply_config_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => config_cdc_insta_n_2,
      Q => apply_config_reg_n_0,
      R => '0'
    );
aw_en_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F7FFF700F700F700"
    )
        port map (
      I0 => s00_axi_wvalid,
      I1 => s00_axi_awvalid,
      I2 => \^s_axi_awready\,
      I3 => aw_en_reg_n_0,
      I4 => s00_axi_bready,
      I5 => \^s00_axi_bvalid\,
      O => aw_en_i_1_n_0
    );
aw_en_reg: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => aw_en_i_1_n_0,
      Q => aw_en_reg_n_0,
      S => axi_awready_i_1_n_0
    );
\axi_araddr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_arready0,
      D => s00_axi_araddr(0),
      Q => sel0(0),
      R => axi_awready_i_1_n_0
    );
\axi_araddr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_arready0,
      D => s00_axi_araddr(1),
      Q => sel0(1),
      R => axi_awready_i_1_n_0
    );
\axi_araddr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_arready0,
      D => s00_axi_araddr(2),
      Q => sel0(2),
      R => axi_awready_i_1_n_0
    );
\axi_araddr_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_arready0,
      D => s00_axi_araddr(3),
      Q => sel0(3),
      R => axi_awready_i_1_n_0
    );
axi_arready_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \^axi_rvalid_reg_0\,
      I1 => s00_axi_arvalid,
      I2 => \^s_axi_arready\,
      O => axi_arready0
    );
axi_arready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_arready0,
      Q => \^s_axi_arready\,
      R => axi_awready_i_1_n_0
    );
\axi_awaddr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_awready0,
      D => s00_axi_awaddr(0),
      Q => p_1_in(0),
      R => axi_awready_i_1_n_0
    );
\axi_awaddr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_awready0,
      D => s00_axi_awaddr(1),
      Q => p_1_in(1),
      R => axi_awready_i_1_n_0
    );
\axi_awaddr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_awready0,
      D => s00_axi_awaddr(2),
      Q => p_1_in(2),
      R => axi_awready_i_1_n_0
    );
\axi_awaddr_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_awready0,
      D => s00_axi_awaddr(3),
      Q => p_1_in(3),
      R => axi_awready_i_1_n_0
    );
axi_awready_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s00_axi_aresetn,
      O => axi_awready_i_1_n_0
    );
axi_awready_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => aw_en_reg_n_0,
      I1 => \^s_axi_awready\,
      I2 => s00_axi_awvalid,
      I3 => s00_axi_wvalid,
      O => axi_awready0
    );
axi_awready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_awready0,
      Q => \^s_axi_awready\,
      R => axi_awready_i_1_n_0
    );
axi_bvalid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FFFF80008000"
    )
        port map (
      I0 => s00_axi_awvalid,
      I1 => s00_axi_wvalid,
      I2 => \^s_axi_awready\,
      I3 => \^s_axi_wready\,
      I4 => s00_axi_bready,
      I5 => \^s00_axi_bvalid\,
      O => axi_bvalid_i_1_n_0
    );
axi_bvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_bvalid_i_1_n_0,
      Q => \^s00_axi_bvalid\,
      R => axi_awready_i_1_n_0
    );
\axi_rdata[10]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A808"
    )
        port map (
      I0 => sel0(1),
      I1 => config_axi(34),
      I2 => sel0(0),
      I3 => config_axi(18),
      O => \axi_rdata[10]_i_4_n_0\
    );
\axi_rdata[11]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030380800003808"
    )
        port map (
      I0 => config_axi(3),
      I1 => sel0(2),
      I2 => sel0(1),
      I3 => config_axi(35),
      I4 => sel0(0),
      I5 => config_axi(19),
      O => \axi_rdata[11]_i_2_n_0\
    );
\axi_rdata[12]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030380800003808"
    )
        port map (
      I0 => config_axi(4),
      I1 => sel0(2),
      I2 => sel0(1),
      I3 => config_axi(36),
      I4 => sel0(0),
      I5 => config_axi(20),
      O => \axi_rdata[12]_i_2_n_0\
    );
\axi_rdata[13]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030380800003808"
    )
        port map (
      I0 => config_axi(5),
      I1 => sel0(2),
      I2 => sel0(1),
      I3 => config_axi(37),
      I4 => sel0(0),
      I5 => config_axi(21),
      O => \axi_rdata[13]_i_2_n_0\
    );
\axi_rdata[14]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030380800003808"
    )
        port map (
      I0 => config_axi(6),
      I1 => sel0(2),
      I2 => sel0(1),
      I3 => config_axi(38),
      I4 => sel0(0),
      I5 => config_axi(22),
      O => \axi_rdata[14]_i_2_n_0\
    );
\axi_rdata[15]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3030380800003808"
    )
        port map (
      I0 => config_axi(7),
      I1 => sel0(2),
      I2 => sel0(1),
      I3 => config_axi(39),
      I4 => sel0(0),
      I5 => config_axi(23),
      O => \axi_rdata[15]_i_2_n_0\
    );
\axi_rdata[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => \^axi_rvalid_reg_0\,
      I1 => s00_axi_arvalid,
      I2 => \^s_axi_arready\,
      O => slv_reg_rden
    );
\axi_rdata[6]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A808"
    )
        port map (
      I0 => sel0(1),
      I1 => config_axi(46),
      I2 => sel0(0),
      I3 => config_axi(30),
      O => \axi_rdata[6]_i_4_n_0\
    );
\axi_rdata[7]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A808"
    )
        port map (
      I0 => sel0(1),
      I1 => config_axi(47),
      I2 => sel0(0),
      I3 => config_axi(31),
      O => \axi_rdata[7]_i_4_n_0\
    );
\axi_rdata[8]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A808"
    )
        port map (
      I0 => sel0(1),
      I1 => config_axi(32),
      I2 => sel0(0),
      I3 => config_axi(16),
      O => \axi_rdata[8]_i_4_n_0\
    );
\axi_rdata[9]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A808"
    )
        port map (
      I0 => sel0(1),
      I1 => config_axi(33),
      I2 => sel0(0),
      I3 => config_axi(17),
      O => \axi_rdata[9]_i_4_n_0\
    );
\axi_rdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(0),
      Q => s00_axi_rdata(0),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(10),
      Q => s00_axi_rdata(10),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(11),
      Q => s00_axi_rdata(11),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(12),
      Q => s00_axi_rdata(12),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(13),
      Q => s00_axi_rdata(13),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(14),
      Q => s00_axi_rdata(14),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(15),
      Q => s00_axi_rdata(15),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(16),
      Q => s00_axi_rdata(16),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(17),
      Q => s00_axi_rdata(17),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(18),
      Q => s00_axi_rdata(18),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(19),
      Q => s00_axi_rdata(19),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(1),
      Q => s00_axi_rdata(1),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(20),
      Q => s00_axi_rdata(20),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(21),
      Q => s00_axi_rdata(21),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(22),
      Q => s00_axi_rdata(22),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(23),
      Q => s00_axi_rdata(23),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(24),
      Q => s00_axi_rdata(24),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(25),
      Q => s00_axi_rdata(25),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(26),
      Q => s00_axi_rdata(26),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(27),
      Q => s00_axi_rdata(27),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(28),
      Q => s00_axi_rdata(28),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(29),
      Q => s00_axi_rdata(29),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(2),
      Q => s00_axi_rdata(2),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(30),
      Q => s00_axi_rdata(30),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(31),
      Q => s00_axi_rdata(31),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(3),
      Q => s00_axi_rdata(3),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(4),
      Q => s00_axi_rdata(4),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(5),
      Q => s00_axi_rdata(5),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(6),
      Q => s00_axi_rdata(6),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(7),
      Q => s00_axi_rdata(7),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(8),
      Q => s00_axi_rdata(8),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(9),
      Q => s00_axi_rdata(9),
      R => axi_awready_i_1_n_0
    );
axi_reset_insta: entity work.object_tracker_system_object_tracker_contr_0_1_cdc_reset_sync
     port map (
      D(1) => config_axi(45),
      D(0) => config_axi(29),
      Q(1 downto 0) => sel0(1 downto 0),
      \axi_rdata_reg[5]\(0) => pixel_ready_sync(1),
      \g_min_reg[5]\ => axi_reset_insta_n_1,
      \out\(0) => axi_cdc_rst_n,
      \reset_sync_reg[1]_0\ => axi_reset_insta_n_2,
      \reset_sync_reg[1]_1\ => pixel_reset_insta_n_1,
      s00_axi_aclk => s00_axi_aclk
    );
axi_rvalid_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08F8"
    )
        port map (
      I0 => \^s_axi_arready\,
      I1 => s00_axi_arvalid,
      I2 => \^axi_rvalid_reg_0\,
      I3 => s00_axi_rready,
      O => axi_rvalid_i_1_n_0
    );
axi_rvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_rvalid_i_1_n_0,
      Q => \^axi_rvalid_reg_0\,
      R => axi_awready_i_1_n_0
    );
axi_wready_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => \^s_axi_wready\,
      I1 => aw_en_reg_n_0,
      I2 => s00_axi_awvalid,
      I3 => s00_axi_wvalid,
      O => axi_wready_i_1_n_0
    );
axi_wready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_wready_i_1_n_0,
      Q => \^s_axi_wready\,
      R => axi_awready_i_1_n_0
    );
\b_max[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000020000000000"
    )
        port map (
      I0 => \b_max[7]_i_2_n_0\,
      I1 => p_1_in(1),
      I2 => p_1_in(3),
      I3 => s00_axi_wstrb(1),
      I4 => p_1_in(0),
      I5 => p_1_in(2),
      O => b_max
    );
\b_max[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \^s_axi_wready\,
      I1 => \^s_axi_awready\,
      I2 => s00_axi_awvalid,
      I3 => s00_axi_wvalid,
      O => \b_max[7]_i_2_n_0\
    );
\b_max_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => b_max,
      D => s00_axi_wdata(8),
      Q => config_axi(0),
      R => axi_awready_i_1_n_0
    );
\b_max_reg[1]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => b_max,
      D => s00_axi_wdata(9),
      Q => config_axi(1),
      S => axi_awready_i_1_n_0
    );
\b_max_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => b_max,
      D => s00_axi_wdata(10),
      Q => config_axi(2),
      R => axi_awready_i_1_n_0
    );
\b_max_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => b_max,
      D => s00_axi_wdata(11),
      Q => config_axi(3),
      R => axi_awready_i_1_n_0
    );
\b_max_reg[4]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => b_max,
      D => s00_axi_wdata(12),
      Q => config_axi(4),
      S => axi_awready_i_1_n_0
    );
\b_max_reg[5]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => b_max,
      D => s00_axi_wdata(13),
      Q => config_axi(5),
      S => axi_awready_i_1_n_0
    );
\b_max_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => b_max,
      D => s00_axi_wdata(14),
      Q => config_axi(6),
      R => axi_awready_i_1_n_0
    );
\b_max_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => b_max,
      D => s00_axi_wdata(15),
      Q => config_axi(7),
      R => axi_awready_i_1_n_0
    );
\b_min[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000020000000000"
    )
        port map (
      I0 => \b_max[7]_i_2_n_0\,
      I1 => p_1_in(1),
      I2 => p_1_in(3),
      I3 => s00_axi_wstrb(0),
      I4 => p_1_in(0),
      I5 => p_1_in(2),
      O => b_min
    );
\b_min_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => b_min,
      D => s00_axi_wdata(0),
      Q => config_axi(8),
      R => axi_awready_i_1_n_0
    );
\b_min_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => b_min,
      D => s00_axi_wdata(1),
      Q => config_axi(9),
      R => axi_awready_i_1_n_0
    );
\b_min_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => b_min,
      D => s00_axi_wdata(2),
      Q => config_axi(10),
      R => axi_awready_i_1_n_0
    );
\b_min_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => b_min,
      D => s00_axi_wdata(3),
      Q => config_axi(11),
      R => axi_awready_i_1_n_0
    );
\b_min_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => b_min,
      D => s00_axi_wdata(4),
      Q => config_axi(12),
      R => axi_awready_i_1_n_0
    );
\b_min_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => b_min,
      D => s00_axi_wdata(5),
      Q => config_axi(13),
      R => axi_awready_i_1_n_0
    );
\b_min_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => b_min,
      D => s00_axi_wdata(6),
      Q => config_axi(14),
      R => axi_awready_i_1_n_0
    );
\b_min_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => b_min,
      D => s00_axi_wdata(7),
      Q => config_axi(15),
      R => axi_awready_i_1_n_0
    );
capture_snapshot_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => s00_axi_aresetn,
      I1 => s00_axi_wvalid,
      I2 => s00_axi_awvalid,
      I3 => \^s_axi_awready\,
      I4 => \^s_axi_wready\,
      O => capture_snapshot_i_3_n_0
    );
capture_snapshot_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => snapshot_cdc_insta_n_32,
      Q => capture_snapshot_reg_n_0,
      R => '0'
    );
config_cdc_insta: entity work.object_tracker_system_object_tracker_contr_0_1_config_cdc
     port map (
      D(49 downto 0) => config_axi(49 downto 0),
      Q(1 downto 0) => sel0(1 downto 0),
      ack_pixel_reg_0(0) => pixel_cdc_rst_n,
      apply_config_reg(3 downto 0) => p_1_in(3 downto 0),
      apply_config_reg_0 => capture_snapshot_i_3_n_0,
      \axi_awaddr_reg[5]\ => config_cdc_insta_n_2,
      \config_hold_axi_reg[0]_0\ => axi_reset_insta_n_2,
      \config_pixel_reg[0]_0\ => pixel_reset_insta_n_2,
      \config_pixel_reg[49]_0\(49 downto 0) => config_pixel(49 downto 0),
      config_valid_pixel => config_valid_pixel,
      de_pixel => de_pixel,
      \g_min_reg[2]\ => config_cdc_insta_n_1,
      \out\(0) => axi_cdc_rst_n,
      pixel_clk => pixel_clk,
      req_axi_reg_0(0) => pixel_ready_sync(1),
      req_axi_reg_1 => apply_config_reg_n_0,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_wdata(0) => s00_axi_wdata(0),
      s00_axi_wstrb(0) => s00_axi_wstrb(0),
      vsync_pixel => vsync_pixel
    );
frame_config_manager_insta: entity work.object_tracker_system_object_tracker_contr_0_1_frame_config_manager
     port map (
      D(49 downto 0) => config_pixel(49 downto 0),
      Q(49 downto 0) => Q(49 downto 0),
      \active_config_reg[49]_0\ => pixel_reset_insta_n_2,
      config_valid_pixel => config_valid_pixel,
      de_pixel => de_pixel,
      \out\(0) => pixel_cdc_rst_n,
      pixel_clk => pixel_clk,
      vsync_pixel => vsync_pixel
    );
\g_max[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000008000000"
    )
        port map (
      I0 => \b_max[7]_i_2_n_0\,
      I1 => s00_axi_wstrb(1),
      I2 => p_1_in(2),
      I3 => p_1_in(0),
      I4 => p_1_in(1),
      I5 => p_1_in(3),
      O => g_max
    );
\g_max_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => g_max,
      D => s00_axi_wdata(8),
      Q => config_axi(16),
      R => axi_awready_i_1_n_0
    );
\g_max_reg[1]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => g_max,
      D => s00_axi_wdata(9),
      Q => config_axi(17),
      S => axi_awready_i_1_n_0
    );
\g_max_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => g_max,
      D => s00_axi_wdata(10),
      Q => config_axi(18),
      R => axi_awready_i_1_n_0
    );
\g_max_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => g_max,
      D => s00_axi_wdata(11),
      Q => config_axi(19),
      R => axi_awready_i_1_n_0
    );
\g_max_reg[4]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => g_max,
      D => s00_axi_wdata(12),
      Q => config_axi(20),
      S => axi_awready_i_1_n_0
    );
\g_max_reg[5]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => g_max,
      D => s00_axi_wdata(13),
      Q => config_axi(21),
      S => axi_awready_i_1_n_0
    );
\g_max_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => g_max,
      D => s00_axi_wdata(14),
      Q => config_axi(22),
      R => axi_awready_i_1_n_0
    );
\g_max_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => g_max,
      D => s00_axi_wdata(15),
      Q => config_axi(23),
      R => axi_awready_i_1_n_0
    );
\g_min[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000008000000"
    )
        port map (
      I0 => \b_max[7]_i_2_n_0\,
      I1 => s00_axi_wstrb(0),
      I2 => p_1_in(2),
      I3 => p_1_in(0),
      I4 => p_1_in(1),
      I5 => p_1_in(3),
      O => g_min
    );
\g_min_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => g_min,
      D => s00_axi_wdata(0),
      Q => config_axi(24),
      R => axi_awready_i_1_n_0
    );
\g_min_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => g_min,
      D => s00_axi_wdata(1),
      Q => config_axi(25),
      R => axi_awready_i_1_n_0
    );
\g_min_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => g_min,
      D => s00_axi_wdata(2),
      Q => config_axi(26),
      R => axi_awready_i_1_n_0
    );
\g_min_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => g_min,
      D => s00_axi_wdata(3),
      Q => config_axi(27),
      R => axi_awready_i_1_n_0
    );
\g_min_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => g_min,
      D => s00_axi_wdata(4),
      Q => config_axi(28),
      R => axi_awready_i_1_n_0
    );
\g_min_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => g_min,
      D => s00_axi_wdata(5),
      Q => config_axi(29),
      R => axi_awready_i_1_n_0
    );
\g_min_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => g_min,
      D => s00_axi_wdata(6),
      Q => config_axi(30),
      R => axi_awready_i_1_n_0
    );
\g_min_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => g_min,
      D => s00_axi_wdata(7),
      Q => config_axi(31),
      R => axi_awready_i_1_n_0
    );
overlay_en_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BF80"
    )
        port map (
      I0 => s00_axi_wdata(1),
      I1 => overlay_en,
      I2 => \b_max[7]_i_2_n_0\,
      I3 => config_axi(48),
      O => overlay_en_i_1_n_0
    );
overlay_en_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000002"
    )
        port map (
      I0 => s00_axi_wstrb(0),
      I1 => p_1_in(2),
      I2 => p_1_in(1),
      I3 => p_1_in(3),
      I4 => p_1_in(0),
      O => overlay_en
    );
overlay_en_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => overlay_en_i_1_n_0,
      Q => config_axi(48),
      R => axi_awready_i_1_n_0
    );
\pixel_ready_sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => axi_reset_insta_n_2,
      D => pixel_cdc_rst_n,
      Q => pixel_ready_sync(0)
    );
\pixel_ready_sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => axi_reset_insta_n_2,
      D => pixel_ready_sync(0),
      Q => pixel_ready_sync(1)
    );
pixel_reset_insta: entity work.object_tracker_system_object_tracker_contr_0_1_cdc_reset_sync_0
     port map (
      \out\(0) => pixel_cdc_rst_n,
      pixel_clk => pixel_clk,
      pixel_clk_locked_in => pixel_clk_locked_in,
      pixel_rst_n => pixel_rst_n,
      pixel_rst_n_0 => pixel_reset_insta_n_1,
      \reset_sync_reg[1]_0\ => pixel_reset_insta_n_2,
      s00_axi_aresetn => s00_axi_aresetn
    );
\r_max[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000020000000000"
    )
        port map (
      I0 => \b_max[7]_i_2_n_0\,
      I1 => p_1_in(0),
      I2 => p_1_in(3),
      I3 => s00_axi_wstrb(1),
      I4 => p_1_in(2),
      I5 => p_1_in(1),
      O => r_max
    );
\r_max_reg[0]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => r_max,
      D => s00_axi_wdata(8),
      Q => config_axi(32),
      S => axi_awready_i_1_n_0
    );
\r_max_reg[1]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => r_max,
      D => s00_axi_wdata(9),
      Q => config_axi(33),
      S => axi_awready_i_1_n_0
    );
\r_max_reg[2]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => r_max,
      D => s00_axi_wdata(10),
      Q => config_axi(34),
      S => axi_awready_i_1_n_0
    );
\r_max_reg[3]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => r_max,
      D => s00_axi_wdata(11),
      Q => config_axi(35),
      S => axi_awready_i_1_n_0
    );
\r_max_reg[4]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => r_max,
      D => s00_axi_wdata(12),
      Q => config_axi(36),
      S => axi_awready_i_1_n_0
    );
\r_max_reg[5]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => r_max,
      D => s00_axi_wdata(13),
      Q => config_axi(37),
      S => axi_awready_i_1_n_0
    );
\r_max_reg[6]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => r_max,
      D => s00_axi_wdata(14),
      Q => config_axi(38),
      S => axi_awready_i_1_n_0
    );
\r_max_reg[7]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => r_max,
      D => s00_axi_wdata(15),
      Q => config_axi(39),
      S => axi_awready_i_1_n_0
    );
\r_min[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000020000000000"
    )
        port map (
      I0 => \b_max[7]_i_2_n_0\,
      I1 => p_1_in(0),
      I2 => p_1_in(3),
      I3 => s00_axi_wstrb(0),
      I4 => p_1_in(2),
      I5 => p_1_in(1),
      O => r_min
    );
\r_min_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => r_min,
      D => s00_axi_wdata(0),
      Q => config_axi(40),
      R => axi_awready_i_1_n_0
    );
\r_min_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => r_min,
      D => s00_axi_wdata(1),
      Q => config_axi(41),
      R => axi_awready_i_1_n_0
    );
\r_min_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => r_min,
      D => s00_axi_wdata(2),
      Q => config_axi(42),
      R => axi_awready_i_1_n_0
    );
\r_min_reg[3]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => r_min,
      D => s00_axi_wdata(3),
      Q => config_axi(43),
      S => axi_awready_i_1_n_0
    );
\r_min_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => r_min,
      D => s00_axi_wdata(4),
      Q => config_axi(44),
      R => axi_awready_i_1_n_0
    );
\r_min_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => r_min,
      D => s00_axi_wdata(5),
      Q => config_axi(45),
      R => axi_awready_i_1_n_0
    );
\r_min_reg[6]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => r_min,
      D => s00_axi_wdata(6),
      Q => config_axi(46),
      S => axi_awready_i_1_n_0
    );
\r_min_reg[7]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => r_min,
      D => s00_axi_wdata(7),
      Q => config_axi(47),
      S => axi_awready_i_1_n_0
    );
snapshot_cdc_insta: entity work.object_tracker_system_object_tracker_contr_0_1_snapshot_cdc
     port map (
      D(31 downto 0) => reg_data_out(31 downto 0),
      Q(3 downto 0) => sel0(3 downto 0),
      \axi_awaddr_reg[5]\ => snapshot_cdc_insta_n_32,
      \axi_rdata_reg[0]\(20 downto 19) => config_axi(49 downto 48),
      \axi_rdata_reg[0]\(18 downto 17) => config_axi(44 downto 43),
      \axi_rdata_reg[0]\(16 downto 15) => config_axi(41 downto 40),
      \axi_rdata_reg[0]\(14 downto 13) => config_axi(28 downto 27),
      \axi_rdata_reg[0]\(12 downto 11) => config_axi(25 downto 24),
      \axi_rdata_reg[0]\(10 downto 3) => config_axi(15 downto 8),
      \axi_rdata_reg[0]\(2 downto 0) => config_axi(2 downto 0),
      \axi_rdata_reg[10]\ => \axi_rdata[10]_i_4_n_0\,
      \axi_rdata_reg[11]\ => \axi_rdata[11]_i_2_n_0\,
      \axi_rdata_reg[12]\ => \axi_rdata[12]_i_2_n_0\,
      \axi_rdata_reg[13]\ => \axi_rdata[13]_i_2_n_0\,
      \axi_rdata_reg[14]\ => \axi_rdata[14]_i_2_n_0\,
      \axi_rdata_reg[15]\ => \axi_rdata[15]_i_2_n_0\,
      \axi_rdata_reg[2]\ => config_cdc_insta_n_1,
      \axi_rdata_reg[5]\ => axi_reset_insta_n_1,
      \axi_rdata_reg[6]\ => \axi_rdata[6]_i_4_n_0\,
      \axi_rdata_reg[7]\ => \axi_rdata[7]_i_4_n_0\,
      \axi_rdata_reg[8]\ => \axi_rdata[8]_i_4_n_0\,
      \axi_rdata_reg[9]\ => \axi_rdata[9]_i_4_n_0\,
      capture_snapshot_reg(3 downto 0) => p_1_in(3 downto 0),
      capture_snapshot_reg_0 => capture_snapshot_i_3_n_0,
      \out\(0) => pixel_ready_sync(1),
      pixel_clk => pixel_clk,
      pixel_result_valid => pixel_result_valid,
      req_axi_reg_0(0) => axi_cdc_rst_n,
      req_axi_reg_1 => capture_snapshot_reg_n_0,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_wdata(0) => s00_axi_wdata(1),
      s00_axi_wstrb(0) => s00_axi_wstrb(0),
      \snapshot_axi_reg[96]_0\ => axi_reset_insta_n_2,
      \snapshot_hold_pixel_reg[0]_0\ => pixel_reset_insta_n_2,
      \snapshot_hold_pixel_reg[96]_0\(96 downto 0) => D(96 downto 0)
    );
tracker_en_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BF80"
    )
        port map (
      I0 => s00_axi_wdata(0),
      I1 => overlay_en,
      I2 => \b_max[7]_i_2_n_0\,
      I3 => config_axi(49),
      O => tracker_en_i_1_n_0
    );
tracker_en_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tracker_en_i_1_n_0,
      Q => config_axi(49),
      R => axi_awready_i_1_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity object_tracker_system_object_tracker_contr_0_1_object_tracker_controller_v1_0 is
  port (
    S_AXI_AWREADY : out STD_LOGIC;
    S_AXI_WREADY : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 49 downto 0 );
    S_AXI_ARREADY : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    axi_rvalid_reg : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    pixel_rst_n : in STD_LOGIC;
    pixel_clk_locked_in : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    pixel_clk : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    D : in STD_LOGIC_VECTOR ( 96 downto 0 );
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 1 downto 0 );
    de_pixel : in STD_LOGIC;
    vsync_pixel : in STD_LOGIC;
    pixel_result_valid : in STD_LOGIC;
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of object_tracker_system_object_tracker_contr_0_1_object_tracker_controller_v1_0 : entity is "object_tracker_controller_v1_0";
end object_tracker_system_object_tracker_contr_0_1_object_tracker_controller_v1_0;

architecture STRUCTURE of object_tracker_system_object_tracker_contr_0_1_object_tracker_controller_v1_0 is
begin
object_tracker_controller_v1_0_S00_AXI_inst: entity work.object_tracker_system_object_tracker_contr_0_1_object_tracker_controller_v1_0_S00_AXI
     port map (
      D(96 downto 0) => D(96 downto 0),
      Q(49 downto 0) => Q(49 downto 0),
      S_AXI_ARREADY => S_AXI_ARREADY,
      S_AXI_AWREADY => S_AXI_AWREADY,
      S_AXI_WREADY => S_AXI_WREADY,
      axi_rvalid_reg_0 => axi_rvalid_reg,
      de_pixel => de_pixel,
      pixel_clk => pixel_clk,
      pixel_clk_locked_in => pixel_clk_locked_in,
      pixel_result_valid => pixel_result_valid,
      pixel_rst_n => pixel_rst_n,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(3 downto 0) => s00_axi_araddr(3 downto 0),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(3 downto 0) => s00_axi_awaddr(3 downto 0),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(31 downto 0) => s00_axi_rdata(31 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_wdata(15 downto 0) => s00_axi_wdata(15 downto 0),
      s00_axi_wstrb(1 downto 0) => s00_axi_wstrb(1 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      vsync_pixel => vsync_pixel
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity object_tracker_system_object_tracker_contr_0_1 is
  port (
    pixel_clk : in STD_LOGIC;
    pixel_rst_n : in STD_LOGIC;
    pixel_clk_locked_in : in STD_LOGIC;
    vsync_pixel : in STD_LOGIC;
    de_pixel : in STD_LOGIC;
    pixel_result_valid : in STD_LOGIC;
    x_min_pixel : in STD_LOGIC_VECTOR ( 10 downto 0 );
    x_max_pixel : in STD_LOGIC_VECTOR ( 10 downto 0 );
    y_min_pixel : in STD_LOGIC_VECTOR ( 9 downto 0 );
    y_max_pixel : in STD_LOGIC_VECTOR ( 9 downto 0 );
    x_center_pixel : in STD_LOGIC_VECTOR ( 10 downto 0 );
    y_center_pixel : in STD_LOGIC_VECTOR ( 9 downto 0 );
    object_valid_pixel : in STD_LOGIC;
    center_valid_pixel : in STD_LOGIC;
    frame_count_pixel : in STD_LOGIC_VECTOR ( 31 downto 0 );
    tracker_en_pixel : out STD_LOGIC;
    overlay_en_pixel : out STD_LOGIC;
    r_min_pixel : out STD_LOGIC_VECTOR ( 7 downto 0 );
    r_max_pixel : out STD_LOGIC_VECTOR ( 7 downto 0 );
    g_min_pixel : out STD_LOGIC_VECTOR ( 7 downto 0 );
    g_max_pixel : out STD_LOGIC_VECTOR ( 7 downto 0 );
    b_min_pixel : out STD_LOGIC_VECTOR ( 7 downto 0 );
    b_max_pixel : out STD_LOGIC_VECTOR ( 7 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s00_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_awready : out STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s00_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of object_tracker_system_object_tracker_contr_0_1 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of object_tracker_system_object_tracker_contr_0_1 : entity is "object_tracker_system_object_tracker_contr_0_1,object_tracker_controller_v1_0,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of object_tracker_system_object_tracker_contr_0_1 : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of object_tracker_system_object_tracker_contr_0_1 : entity is "object_tracker_controller_v1_0,Vivado 2023.1";
end object_tracker_system_object_tracker_contr_0_1;

architecture STRUCTURE of object_tracker_system_object_tracker_contr_0_1 is
  signal \<const0>\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of pixel_clk : signal is "xilinx.com:signal:clock:1.0 pixel_clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of pixel_clk : signal is "XIL_INTERFACENAME pixel_clk, ASSOCIATED_RESET pixel_rst_n, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN object_tracker_system_dvi2rgb_0_0_PixelClk, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of pixel_rst_n : signal is "xilinx.com:signal:reset:1.0 pixel_rst_n RST";
  attribute X_INTERFACE_PARAMETER of pixel_rst_n : signal is "XIL_INTERFACENAME pixel_rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axi_aclk : signal is "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK";
  attribute X_INTERFACE_PARAMETER of s00_axi_aclk : signal is "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN object_tracker_system_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 S00_AXI_RST RST";
  attribute X_INTERFACE_PARAMETER of s00_axi_aresetn : signal is "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axi_arready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY";
  attribute X_INTERFACE_INFO of s00_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID";
  attribute X_INTERFACE_INFO of s00_axi_awready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY";
  attribute X_INTERFACE_INFO of s00_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID";
  attribute X_INTERFACE_INFO of s00_axi_bready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BREADY";
  attribute X_INTERFACE_INFO of s00_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BVALID";
  attribute X_INTERFACE_INFO of s00_axi_rready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RREADY";
  attribute X_INTERFACE_PARAMETER of s00_axi_rready : signal is "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 16, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 6, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN object_tracker_system_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RVALID";
  attribute X_INTERFACE_INFO of s00_axi_wready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WREADY";
  attribute X_INTERFACE_INFO of s00_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WVALID";
  attribute X_INTERFACE_INFO of s00_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR";
  attribute X_INTERFACE_INFO of s00_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT";
  attribute X_INTERFACE_INFO of s00_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR";
  attribute X_INTERFACE_INFO of s00_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT";
  attribute X_INTERFACE_INFO of s00_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BRESP";
  attribute X_INTERFACE_INFO of s00_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RDATA";
  attribute X_INTERFACE_INFO of s00_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RRESP";
  attribute X_INTERFACE_INFO of s00_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WDATA";
  attribute X_INTERFACE_INFO of s00_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB";
begin
  s00_axi_bresp(1) <= \<const0>\;
  s00_axi_bresp(0) <= \<const0>\;
  s00_axi_rresp(1) <= \<const0>\;
  s00_axi_rresp(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.object_tracker_system_object_tracker_contr_0_1_object_tracker_controller_v1_0
     port map (
      D(96 downto 65) => frame_count_pixel(31 downto 0),
      D(64) => object_valid_pixel,
      D(63) => center_valid_pixel,
      D(62 downto 52) => x_min_pixel(10 downto 0),
      D(51 downto 41) => x_max_pixel(10 downto 0),
      D(40 downto 31) => y_min_pixel(9 downto 0),
      D(30 downto 21) => y_max_pixel(9 downto 0),
      D(20 downto 10) => x_center_pixel(10 downto 0),
      D(9 downto 0) => y_center_pixel(9 downto 0),
      Q(49) => tracker_en_pixel,
      Q(48) => overlay_en_pixel,
      Q(47 downto 40) => r_min_pixel(7 downto 0),
      Q(39 downto 32) => r_max_pixel(7 downto 0),
      Q(31 downto 24) => g_min_pixel(7 downto 0),
      Q(23 downto 16) => g_max_pixel(7 downto 0),
      Q(15 downto 8) => b_min_pixel(7 downto 0),
      Q(7 downto 0) => b_max_pixel(7 downto 0),
      S_AXI_ARREADY => s00_axi_arready,
      S_AXI_AWREADY => s00_axi_awready,
      S_AXI_WREADY => s00_axi_wready,
      axi_rvalid_reg => s00_axi_rvalid,
      de_pixel => de_pixel,
      pixel_clk => pixel_clk,
      pixel_clk_locked_in => pixel_clk_locked_in,
      pixel_result_valid => pixel_result_valid,
      pixel_rst_n => pixel_rst_n,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(3 downto 0) => s00_axi_araddr(5 downto 2),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(3 downto 0) => s00_axi_awaddr(5 downto 2),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(31 downto 0) => s00_axi_rdata(31 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_wdata(15 downto 0) => s00_axi_wdata(15 downto 0),
      s00_axi_wstrb(1 downto 0) => s00_axi_wstrb(1 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      vsync_pixel => vsync_pixel
    );
end STRUCTURE;
