-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Mon Dec  7 03:10:10 2026
-- Host        : GilsLaptop running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/gilst/Documents/FPGAProject/object_tracker/object_tracker.gen/sources_1/bd/object_tracker_system/ip/object_tracker_system_object_tracker_contr_0_1/object_tracker_system_object_tracker_contr_0_1_stub.vhdl
-- Design      : object_tracker_system_object_tracker_contr_0_1
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity object_tracker_system_object_tracker_contr_0_1 is
  Port ( 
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

end object_tracker_system_object_tracker_contr_0_1;

architecture stub of object_tracker_system_object_tracker_contr_0_1 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "pixel_clk,pixel_rst_n,pixel_clk_locked_in,vsync_pixel,de_pixel,pixel_result_valid,x_min_pixel[10:0],x_max_pixel[10:0],y_min_pixel[9:0],y_max_pixel[9:0],x_center_pixel[10:0],y_center_pixel[9:0],object_valid_pixel,center_valid_pixel,frame_count_pixel[31:0],tracker_en_pixel,overlay_en_pixel,r_min_pixel[7:0],r_max_pixel[7:0],g_min_pixel[7:0],g_max_pixel[7:0],b_min_pixel[7:0],b_max_pixel[7:0],s00_axi_aclk,s00_axi_aresetn,s00_axi_awaddr[5:0],s00_axi_awprot[2:0],s00_axi_awvalid,s00_axi_awready,s00_axi_wdata[31:0],s00_axi_wstrb[3:0],s00_axi_wvalid,s00_axi_wready,s00_axi_bresp[1:0],s00_axi_bvalid,s00_axi_bready,s00_axi_araddr[5:0],s00_axi_arprot[2:0],s00_axi_arvalid,s00_axi_arready,s00_axi_rdata[31:0],s00_axi_rresp[1:0],s00_axi_rvalid,s00_axi_rready";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "object_tracker_controller_v1_0,Vivado 2023.1";
begin
end;
