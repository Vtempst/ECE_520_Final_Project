// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Mon Dec  7 03:10:10 2026
// Host        : GilsLaptop running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/gilst/Documents/FPGAProject/object_tracker/object_tracker.gen/sources_1/bd/object_tracker_system/ip/object_tracker_system_object_tracker_contr_0_1/object_tracker_system_object_tracker_contr_0_1_sim_netlist.v
// Design      : object_tracker_system_object_tracker_contr_0_1
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "object_tracker_system_object_tracker_contr_0_1,object_tracker_controller_v1_0,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "object_tracker_controller_v1_0,Vivado 2023.1" *) 
(* NotValidForBitStream *)
module object_tracker_system_object_tracker_contr_0_1
   (pixel_clk,
    pixel_rst_n,
    pixel_clk_locked_in,
    vsync_pixel,
    de_pixel,
    pixel_result_valid,
    x_min_pixel,
    x_max_pixel,
    y_min_pixel,
    y_max_pixel,
    x_center_pixel,
    y_center_pixel,
    object_valid_pixel,
    center_valid_pixel,
    frame_count_pixel,
    tracker_en_pixel,
    overlay_en_pixel,
    r_min_pixel,
    r_max_pixel,
    g_min_pixel,
    g_max_pixel,
    b_min_pixel,
    b_max_pixel,
    s00_axi_aclk,
    s00_axi_aresetn,
    s00_axi_awaddr,
    s00_axi_awprot,
    s00_axi_awvalid,
    s00_axi_awready,
    s00_axi_wdata,
    s00_axi_wstrb,
    s00_axi_wvalid,
    s00_axi_wready,
    s00_axi_bresp,
    s00_axi_bvalid,
    s00_axi_bready,
    s00_axi_araddr,
    s00_axi_arprot,
    s00_axi_arvalid,
    s00_axi_arready,
    s00_axi_rdata,
    s00_axi_rresp,
    s00_axi_rvalid,
    s00_axi_rready);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 pixel_clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pixel_clk, ASSOCIATED_RESET pixel_rst_n, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN object_tracker_system_dvi2rgb_0_0_PixelClk, INSERT_VIP 0" *) input pixel_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 pixel_rst_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pixel_rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input pixel_rst_n;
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
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN object_tracker_system_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input s00_axi_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 S00_AXI_RST RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s00_axi_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR" *) input [5:0]s00_axi_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT" *) input [2:0]s00_axi_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID" *) input s00_axi_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY" *) output s00_axi_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WDATA" *) input [31:0]s00_axi_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB" *) input [3:0]s00_axi_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WVALID" *) input s00_axi_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WREADY" *) output s00_axi_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BRESP" *) output [1:0]s00_axi_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BVALID" *) output s00_axi_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BREADY" *) input s00_axi_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR" *) input [5:0]s00_axi_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT" *) input [2:0]s00_axi_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID" *) input s00_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY" *) output s00_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RDATA" *) output [31:0]s00_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RRESP" *) output [1:0]s00_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RVALID" *) output s00_axi_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RREADY" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 16, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 6, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN object_tracker_system_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input s00_axi_rready;

  wire \<const0> ;
  wire [7:0]b_max_pixel;
  wire [7:0]b_min_pixel;
  wire center_valid_pixel;
  wire de_pixel;
  wire [31:0]frame_count_pixel;
  wire [7:0]g_max_pixel;
  wire [7:0]g_min_pixel;
  wire object_valid_pixel;
  wire overlay_en_pixel;
  wire pixel_clk;
  wire pixel_clk_locked_in;
  wire pixel_result_valid;
  wire pixel_rst_n;
  wire [7:0]r_max_pixel;
  wire [7:0]r_min_pixel;
  wire s00_axi_aclk;
  wire [5:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arready;
  wire s00_axi_arvalid;
  wire [5:0]s00_axi_awaddr;
  wire s00_axi_awready;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wready;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire tracker_en_pixel;
  wire vsync_pixel;
  wire [10:0]x_center_pixel;
  wire [10:0]x_max_pixel;
  wire [10:0]x_min_pixel;
  wire [9:0]y_center_pixel;
  wire [9:0]y_max_pixel;
  wire [9:0]y_min_pixel;

  assign s00_axi_bresp[1] = \<const0> ;
  assign s00_axi_bresp[0] = \<const0> ;
  assign s00_axi_rresp[1] = \<const0> ;
  assign s00_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  object_tracker_system_object_tracker_contr_0_1_object_tracker_controller_v1_0 inst
       (.D({frame_count_pixel,object_valid_pixel,center_valid_pixel,x_min_pixel,x_max_pixel,y_min_pixel,y_max_pixel,x_center_pixel,y_center_pixel}),
        .Q({tracker_en_pixel,overlay_en_pixel,r_min_pixel,r_max_pixel,g_min_pixel,g_max_pixel,b_min_pixel,b_max_pixel}),
        .S_AXI_ARREADY(s00_axi_arready),
        .S_AXI_AWREADY(s00_axi_awready),
        .S_AXI_WREADY(s00_axi_wready),
        .axi_rvalid_reg(s00_axi_rvalid),
        .de_pixel(de_pixel),
        .pixel_clk(pixel_clk),
        .pixel_clk_locked_in(pixel_clk_locked_in),
        .pixel_result_valid(pixel_result_valid),
        .pixel_rst_n(pixel_rst_n),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr[5:2]),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr[5:2]),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_wdata(s00_axi_wdata[15:0]),
        .s00_axi_wstrb(s00_axi_wstrb[1:0]),
        .s00_axi_wvalid(s00_axi_wvalid),
        .vsync_pixel(vsync_pixel));
endmodule

(* ORIG_REF_NAME = "cdc_reset_sync" *) 
module object_tracker_system_object_tracker_contr_0_1_cdc_reset_sync
   (out,
    \g_min_reg[5] ,
    \reset_sync_reg[1]_0 ,
    D,
    Q,
    \axi_rdata_reg[5] ,
    s00_axi_aclk,
    \reset_sync_reg[1]_1 );
  output [0:0]out;
  output \g_min_reg[5] ;
  output \reset_sync_reg[1]_0 ;
  input [1:0]D;
  input [1:0]Q;
  input [0:0]\axi_rdata_reg[5] ;
  input s00_axi_aclk;
  input \reset_sync_reg[1]_1 ;

  wire [1:0]D;
  wire [1:0]Q;
  wire [0:0]\axi_rdata_reg[5] ;
  wire \g_min_reg[5] ;
  (* async_reg = "true" *) (* shreg_extract = "no" *) wire [1:0]reset_sync;
  wire \reset_sync_reg[1]_0 ;
  wire \reset_sync_reg[1]_1 ;
  wire s00_axi_aclk;

  assign out[0] = reset_sync[1];
  LUT1 #(
    .INIT(2'h1)) 
    \ack_sync_axi[1]_i_1 
       (.I0(reset_sync[1]),
        .O(\reset_sync_reg[1]_0 ));
  LUT6 #(
    .INIT(64'hAFC0A0C0A0C0A0C0)) 
    \axi_rdata[5]_i_4 
       (.I0(D[0]),
        .I1(D[1]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(reset_sync[1]),
        .I5(\axi_rdata_reg[5] ),
        .O(\g_min_reg[5] ));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  (* SHREG_EXTRACT = "no" *) 
  FDCE \reset_sync_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(\reset_sync_reg[1]_1 ),
        .D(1'b1),
        .Q(reset_sync[0]));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  (* SHREG_EXTRACT = "no" *) 
  FDCE \reset_sync_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(\reset_sync_reg[1]_1 ),
        .D(reset_sync[0]),
        .Q(reset_sync[1]));
endmodule

(* ORIG_REF_NAME = "cdc_reset_sync" *) 
module object_tracker_system_object_tracker_contr_0_1_cdc_reset_sync_0
   (out,
    pixel_rst_n_0,
    \reset_sync_reg[1]_0 ,
    pixel_rst_n,
    pixel_clk_locked_in,
    s00_axi_aresetn,
    pixel_clk);
  output [0:0]out;
  output pixel_rst_n_0;
  output \reset_sync_reg[1]_0 ;
  input pixel_rst_n;
  input pixel_clk_locked_in;
  input s00_axi_aresetn;
  input pixel_clk;

  wire pixel_clk;
  wire pixel_clk_locked_in;
  wire pixel_rst_n;
  wire pixel_rst_n_0;
  (* async_reg = "true" *) (* shreg_extract = "no" *) wire [1:0]reset_sync;
  wire \reset_sync_reg[1]_0 ;
  wire s00_axi_aresetn;

  assign out[0] = reset_sync[1];
  LUT1 #(
    .INIT(2'h1)) 
    \active_config[49]_i_1 
       (.I0(reset_sync[1]),
        .O(\reset_sync_reg[1]_0 ));
  LUT3 #(
    .INIT(8'h7F)) 
    \reset_sync[1]_i_1 
       (.I0(pixel_rst_n),
        .I1(pixel_clk_locked_in),
        .I2(s00_axi_aresetn),
        .O(pixel_rst_n_0));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  (* SHREG_EXTRACT = "no" *) 
  FDCE \reset_sync_reg[0] 
       (.C(pixel_clk),
        .CE(1'b1),
        .CLR(pixel_rst_n_0),
        .D(1'b1),
        .Q(reset_sync[0]));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  (* SHREG_EXTRACT = "no" *) 
  FDCE \reset_sync_reg[1] 
       (.C(pixel_clk),
        .CE(1'b1),
        .CLR(pixel_rst_n_0),
        .D(reset_sync[0]),
        .Q(reset_sync[1]));
endmodule

(* ORIG_REF_NAME = "config_cdc" *) 
module object_tracker_system_object_tracker_contr_0_1_config_cdc
   (config_valid_pixel,
    \g_min_reg[2] ,
    \axi_awaddr_reg[5] ,
    \config_pixel_reg[49]_0 ,
    s00_axi_aclk,
    \config_hold_axi_reg[0]_0 ,
    pixel_clk,
    \config_pixel_reg[0]_0 ,
    out,
    req_axi_reg_0,
    req_axi_reg_1,
    D,
    Q,
    s00_axi_wstrb,
    s00_axi_wdata,
    vsync_pixel,
    de_pixel,
    ack_pixel_reg_0,
    apply_config_reg,
    apply_config_reg_0);
  output config_valid_pixel;
  output \g_min_reg[2] ;
  output \axi_awaddr_reg[5] ;
  output [49:0]\config_pixel_reg[49]_0 ;
  input s00_axi_aclk;
  input \config_hold_axi_reg[0]_0 ;
  input pixel_clk;
  input \config_pixel_reg[0]_0 ;
  input [0:0]out;
  input [0:0]req_axi_reg_0;
  input req_axi_reg_1;
  input [49:0]D;
  input [1:0]Q;
  input [0:0]s00_axi_wstrb;
  input [0:0]s00_axi_wdata;
  input vsync_pixel;
  input de_pixel;
  input [0:0]ack_pixel_reg_0;
  input [3:0]apply_config_reg;
  input apply_config_reg_0;

  wire [49:0]D;
  wire [1:0]Q;
  wire ack_pixel;
  wire ack_pixel_i_1_n_0;
  wire [0:0]ack_pixel_reg_0;
  (* async_reg = "true" *) (* shreg_extract = "no" *) wire [1:0]ack_sync_axi;
  wire apply_config__0;
  wire [3:0]apply_config_reg;
  wire apply_config_reg_0;
  wire \axi_awaddr_reg[5] ;
  wire [49:0]config_hold_axi;
  wire \config_hold_axi[49]_i_1_n_0 ;
  wire \config_hold_axi_reg[0]_0 ;
  wire \config_pixel[49]_i_1_n_0 ;
  wire \config_pixel_reg[0]_0 ;
  wire [49:0]\config_pixel_reg[49]_0 ;
  wire config_valid_pixel;
  wire config_valid_pixel_i_1_n_0;
  wire de_pixel;
  wire \g_min_reg[2] ;
  wire [0:0]out;
  wire pixel_clk;
  wire req_axi_i_1_n_0;
  wire [0:0]req_axi_reg_0;
  wire req_axi_reg_1;
  wire req_axi_reg_n_0;
  (* async_reg = "true" *) (* shreg_extract = "no" *) wire [1:0]req_sync_pixel;
  wire s00_axi_aclk;
  wire [0:0]s00_axi_wdata;
  wire [0:0]s00_axi_wstrb;
  wire vsync_pixel;

  LUT6 #(
    .INIT(64'hAAEAAAAA00000000)) 
    ack_pixel_i_1
       (.I0(ack_pixel),
        .I1(vsync_pixel),
        .I2(config_valid_pixel),
        .I3(de_pixel),
        .I4(ack_pixel_reg_0),
        .I5(req_sync_pixel[1]),
        .O(ack_pixel_i_1_n_0));
  FDCE ack_pixel_reg
       (.C(pixel_clk),
        .CE(1'b1),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(ack_pixel_i_1_n_0),
        .Q(ack_pixel));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  (* SHREG_EXTRACT = "no" *) 
  FDCE \ack_sync_axi_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(ack_pixel),
        .Q(ack_sync_axi[0]));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  (* SHREG_EXTRACT = "no" *) 
  FDCE \ack_sync_axi_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(ack_sync_axi[0]),
        .Q(ack_sync_axi[1]));
  LUT6 #(
    .INIT(64'h0000000000002000)) 
    apply_config_i_1
       (.I0(apply_config_reg[3]),
        .I1(apply_config_reg[0]),
        .I2(apply_config__0),
        .I3(apply_config_reg[2]),
        .I4(apply_config_reg[1]),
        .I5(apply_config_reg_0),
        .O(\axi_awaddr_reg[5] ));
  LUT6 #(
    .INIT(64'h0008000000000000)) 
    apply_config_i_2
       (.I0(req_axi_reg_0),
        .I1(out),
        .I2(req_axi_reg_n_0),
        .I3(ack_sync_axi[1]),
        .I4(s00_axi_wstrb),
        .I5(s00_axi_wdata),
        .O(apply_config__0));
  LUT6 #(
    .INIT(64'hAFC0AFC0AFC0A0C0)) 
    \axi_rdata[2]_i_4 
       (.I0(D[26]),
        .I1(D[42]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(ack_sync_axi[1]),
        .I5(req_axi_reg_n_0),
        .O(\g_min_reg[2] ));
  LUT5 #(
    .INIT(32'h00000080)) 
    \config_hold_axi[49]_i_1 
       (.I0(out),
        .I1(req_axi_reg_0),
        .I2(req_axi_reg_1),
        .I3(ack_sync_axi[1]),
        .I4(req_axi_reg_n_0),
        .O(\config_hold_axi[49]_i_1_n_0 ));
  FDCE \config_hold_axi_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[0]),
        .Q(config_hold_axi[0]));
  FDCE \config_hold_axi_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[10]),
        .Q(config_hold_axi[10]));
  FDCE \config_hold_axi_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[11]),
        .Q(config_hold_axi[11]));
  FDCE \config_hold_axi_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[12]),
        .Q(config_hold_axi[12]));
  FDCE \config_hold_axi_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[13]),
        .Q(config_hold_axi[13]));
  FDCE \config_hold_axi_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[14]),
        .Q(config_hold_axi[14]));
  FDCE \config_hold_axi_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[15]),
        .Q(config_hold_axi[15]));
  FDCE \config_hold_axi_reg[16] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[16]),
        .Q(config_hold_axi[16]));
  FDCE \config_hold_axi_reg[17] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[17]),
        .Q(config_hold_axi[17]));
  FDCE \config_hold_axi_reg[18] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[18]),
        .Q(config_hold_axi[18]));
  FDCE \config_hold_axi_reg[19] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[19]),
        .Q(config_hold_axi[19]));
  FDCE \config_hold_axi_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[1]),
        .Q(config_hold_axi[1]));
  FDCE \config_hold_axi_reg[20] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[20]),
        .Q(config_hold_axi[20]));
  FDCE \config_hold_axi_reg[21] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[21]),
        .Q(config_hold_axi[21]));
  FDCE \config_hold_axi_reg[22] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[22]),
        .Q(config_hold_axi[22]));
  FDCE \config_hold_axi_reg[23] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[23]),
        .Q(config_hold_axi[23]));
  FDCE \config_hold_axi_reg[24] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[24]),
        .Q(config_hold_axi[24]));
  FDCE \config_hold_axi_reg[25] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[25]),
        .Q(config_hold_axi[25]));
  FDCE \config_hold_axi_reg[26] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[26]),
        .Q(config_hold_axi[26]));
  FDCE \config_hold_axi_reg[27] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[27]),
        .Q(config_hold_axi[27]));
  FDCE \config_hold_axi_reg[28] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[28]),
        .Q(config_hold_axi[28]));
  FDCE \config_hold_axi_reg[29] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[29]),
        .Q(config_hold_axi[29]));
  FDCE \config_hold_axi_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[2]),
        .Q(config_hold_axi[2]));
  FDCE \config_hold_axi_reg[30] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[30]),
        .Q(config_hold_axi[30]));
  FDCE \config_hold_axi_reg[31] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[31]),
        .Q(config_hold_axi[31]));
  FDCE \config_hold_axi_reg[32] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[32]),
        .Q(config_hold_axi[32]));
  FDCE \config_hold_axi_reg[33] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[33]),
        .Q(config_hold_axi[33]));
  FDCE \config_hold_axi_reg[34] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[34]),
        .Q(config_hold_axi[34]));
  FDCE \config_hold_axi_reg[35] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[35]),
        .Q(config_hold_axi[35]));
  FDCE \config_hold_axi_reg[36] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[36]),
        .Q(config_hold_axi[36]));
  FDCE \config_hold_axi_reg[37] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[37]),
        .Q(config_hold_axi[37]));
  FDCE \config_hold_axi_reg[38] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[38]),
        .Q(config_hold_axi[38]));
  FDCE \config_hold_axi_reg[39] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[39]),
        .Q(config_hold_axi[39]));
  FDCE \config_hold_axi_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[3]),
        .Q(config_hold_axi[3]));
  FDCE \config_hold_axi_reg[40] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[40]),
        .Q(config_hold_axi[40]));
  FDCE \config_hold_axi_reg[41] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[41]),
        .Q(config_hold_axi[41]));
  FDCE \config_hold_axi_reg[42] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[42]),
        .Q(config_hold_axi[42]));
  FDCE \config_hold_axi_reg[43] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[43]),
        .Q(config_hold_axi[43]));
  FDCE \config_hold_axi_reg[44] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[44]),
        .Q(config_hold_axi[44]));
  FDCE \config_hold_axi_reg[45] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[45]),
        .Q(config_hold_axi[45]));
  FDCE \config_hold_axi_reg[46] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[46]),
        .Q(config_hold_axi[46]));
  FDCE \config_hold_axi_reg[47] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[47]),
        .Q(config_hold_axi[47]));
  FDCE \config_hold_axi_reg[48] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[48]),
        .Q(config_hold_axi[48]));
  FDCE \config_hold_axi_reg[49] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[49]),
        .Q(config_hold_axi[49]));
  FDCE \config_hold_axi_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[4]),
        .Q(config_hold_axi[4]));
  FDCE \config_hold_axi_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[5]),
        .Q(config_hold_axi[5]));
  FDCE \config_hold_axi_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[6]),
        .Q(config_hold_axi[6]));
  FDCE \config_hold_axi_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[7]),
        .Q(config_hold_axi[7]));
  FDCE \config_hold_axi_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[8]),
        .Q(config_hold_axi[8]));
  FDCE \config_hold_axi_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\config_hold_axi[49]_i_1_n_0 ),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(D[9]),
        .Q(config_hold_axi[9]));
  LUT3 #(
    .INIT(8'h02)) 
    \config_pixel[49]_i_1 
       (.I0(req_sync_pixel[1]),
        .I1(config_valid_pixel),
        .I2(ack_pixel),
        .O(\config_pixel[49]_i_1_n_0 ));
  FDCE \config_pixel_reg[0] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[0]),
        .Q(\config_pixel_reg[49]_0 [0]));
  FDCE \config_pixel_reg[10] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[10]),
        .Q(\config_pixel_reg[49]_0 [10]));
  FDCE \config_pixel_reg[11] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[11]),
        .Q(\config_pixel_reg[49]_0 [11]));
  FDCE \config_pixel_reg[12] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[12]),
        .Q(\config_pixel_reg[49]_0 [12]));
  FDCE \config_pixel_reg[13] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[13]),
        .Q(\config_pixel_reg[49]_0 [13]));
  FDCE \config_pixel_reg[14] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[14]),
        .Q(\config_pixel_reg[49]_0 [14]));
  FDCE \config_pixel_reg[15] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[15]),
        .Q(\config_pixel_reg[49]_0 [15]));
  FDCE \config_pixel_reg[16] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[16]),
        .Q(\config_pixel_reg[49]_0 [16]));
  FDCE \config_pixel_reg[17] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[17]),
        .Q(\config_pixel_reg[49]_0 [17]));
  FDCE \config_pixel_reg[18] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[18]),
        .Q(\config_pixel_reg[49]_0 [18]));
  FDCE \config_pixel_reg[19] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[19]),
        .Q(\config_pixel_reg[49]_0 [19]));
  FDCE \config_pixel_reg[1] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[1]),
        .Q(\config_pixel_reg[49]_0 [1]));
  FDCE \config_pixel_reg[20] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[20]),
        .Q(\config_pixel_reg[49]_0 [20]));
  FDCE \config_pixel_reg[21] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[21]),
        .Q(\config_pixel_reg[49]_0 [21]));
  FDCE \config_pixel_reg[22] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[22]),
        .Q(\config_pixel_reg[49]_0 [22]));
  FDCE \config_pixel_reg[23] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[23]),
        .Q(\config_pixel_reg[49]_0 [23]));
  FDCE \config_pixel_reg[24] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[24]),
        .Q(\config_pixel_reg[49]_0 [24]));
  FDCE \config_pixel_reg[25] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[25]),
        .Q(\config_pixel_reg[49]_0 [25]));
  FDCE \config_pixel_reg[26] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[26]),
        .Q(\config_pixel_reg[49]_0 [26]));
  FDCE \config_pixel_reg[27] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[27]),
        .Q(\config_pixel_reg[49]_0 [27]));
  FDCE \config_pixel_reg[28] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[28]),
        .Q(\config_pixel_reg[49]_0 [28]));
  FDCE \config_pixel_reg[29] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[29]),
        .Q(\config_pixel_reg[49]_0 [29]));
  FDCE \config_pixel_reg[2] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[2]),
        .Q(\config_pixel_reg[49]_0 [2]));
  FDCE \config_pixel_reg[30] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[30]),
        .Q(\config_pixel_reg[49]_0 [30]));
  FDCE \config_pixel_reg[31] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[31]),
        .Q(\config_pixel_reg[49]_0 [31]));
  FDCE \config_pixel_reg[32] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[32]),
        .Q(\config_pixel_reg[49]_0 [32]));
  FDCE \config_pixel_reg[33] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[33]),
        .Q(\config_pixel_reg[49]_0 [33]));
  FDCE \config_pixel_reg[34] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[34]),
        .Q(\config_pixel_reg[49]_0 [34]));
  FDCE \config_pixel_reg[35] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[35]),
        .Q(\config_pixel_reg[49]_0 [35]));
  FDCE \config_pixel_reg[36] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[36]),
        .Q(\config_pixel_reg[49]_0 [36]));
  FDCE \config_pixel_reg[37] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[37]),
        .Q(\config_pixel_reg[49]_0 [37]));
  FDCE \config_pixel_reg[38] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[38]),
        .Q(\config_pixel_reg[49]_0 [38]));
  FDCE \config_pixel_reg[39] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[39]),
        .Q(\config_pixel_reg[49]_0 [39]));
  FDCE \config_pixel_reg[3] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[3]),
        .Q(\config_pixel_reg[49]_0 [3]));
  FDCE \config_pixel_reg[40] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[40]),
        .Q(\config_pixel_reg[49]_0 [40]));
  FDCE \config_pixel_reg[41] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[41]),
        .Q(\config_pixel_reg[49]_0 [41]));
  FDCE \config_pixel_reg[42] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[42]),
        .Q(\config_pixel_reg[49]_0 [42]));
  FDCE \config_pixel_reg[43] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[43]),
        .Q(\config_pixel_reg[49]_0 [43]));
  FDCE \config_pixel_reg[44] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[44]),
        .Q(\config_pixel_reg[49]_0 [44]));
  FDCE \config_pixel_reg[45] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[45]),
        .Q(\config_pixel_reg[49]_0 [45]));
  FDCE \config_pixel_reg[46] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[46]),
        .Q(\config_pixel_reg[49]_0 [46]));
  FDCE \config_pixel_reg[47] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[47]),
        .Q(\config_pixel_reg[49]_0 [47]));
  FDCE \config_pixel_reg[48] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[48]),
        .Q(\config_pixel_reg[49]_0 [48]));
  FDCE \config_pixel_reg[49] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[49]),
        .Q(\config_pixel_reg[49]_0 [49]));
  FDCE \config_pixel_reg[4] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[4]),
        .Q(\config_pixel_reg[49]_0 [4]));
  FDCE \config_pixel_reg[5] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[5]),
        .Q(\config_pixel_reg[49]_0 [5]));
  FDCE \config_pixel_reg[6] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[6]),
        .Q(\config_pixel_reg[49]_0 [6]));
  FDCE \config_pixel_reg[7] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[7]),
        .Q(\config_pixel_reg[49]_0 [7]));
  FDCE \config_pixel_reg[8] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[8]),
        .Q(\config_pixel_reg[49]_0 [8]));
  FDCE \config_pixel_reg[9] 
       (.C(pixel_clk),
        .CE(\config_pixel[49]_i_1_n_0 ),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_hold_axi[9]),
        .Q(\config_pixel_reg[49]_0 [9]));
  LUT6 #(
    .INIT(64'hFBFF555500000000)) 
    config_valid_pixel_i_1
       (.I0(ack_pixel),
        .I1(vsync_pixel),
        .I2(de_pixel),
        .I3(ack_pixel_reg_0),
        .I4(config_valid_pixel),
        .I5(req_sync_pixel[1]),
        .O(config_valid_pixel_i_1_n_0));
  FDCE config_valid_pixel_reg
       (.C(pixel_clk),
        .CE(1'b1),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(config_valid_pixel_i_1_n_0),
        .Q(config_valid_pixel));
  LUT5 #(
    .INIT(32'h32222222)) 
    req_axi_i_1
       (.I0(req_axi_reg_n_0),
        .I1(ack_sync_axi[1]),
        .I2(out),
        .I3(req_axi_reg_0),
        .I4(req_axi_reg_1),
        .O(req_axi_i_1_n_0));
  FDCE req_axi_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(\config_hold_axi_reg[0]_0 ),
        .D(req_axi_i_1_n_0),
        .Q(req_axi_reg_n_0));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  (* SHREG_EXTRACT = "no" *) 
  FDCE \req_sync_pixel_reg[0] 
       (.C(pixel_clk),
        .CE(1'b1),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(req_axi_reg_n_0),
        .Q(req_sync_pixel[0]));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  (* SHREG_EXTRACT = "no" *) 
  FDCE \req_sync_pixel_reg[1] 
       (.C(pixel_clk),
        .CE(1'b1),
        .CLR(\config_pixel_reg[0]_0 ),
        .D(req_sync_pixel[0]),
        .Q(req_sync_pixel[1]));
endmodule

(* ORIG_REF_NAME = "frame_config_manager" *) 
module object_tracker_system_object_tracker_contr_0_1_frame_config_manager
   (Q,
    out,
    de_pixel,
    config_valid_pixel,
    vsync_pixel,
    D,
    pixel_clk,
    \active_config_reg[49]_0 );
  output [49:0]Q;
  input [0:0]out;
  input de_pixel;
  input config_valid_pixel;
  input vsync_pixel;
  input [49:0]D;
  input pixel_clk;
  input \active_config_reg[49]_0 ;

  wire [49:0]D;
  wire [49:0]Q;
  wire \active_config_reg[49]_0 ;
  wire config_accept_pixel__0;
  wire config_valid_pixel;
  wire de_pixel;
  wire [0:0]out;
  wire pixel_clk;
  wire vsync_pixel;

  FDCE \active_config_reg[0] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[0]),
        .Q(Q[0]));
  FDCE \active_config_reg[10] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[10]),
        .Q(Q[10]));
  FDCE \active_config_reg[11] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[11]),
        .Q(Q[11]));
  FDCE \active_config_reg[12] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[12]),
        .Q(Q[12]));
  FDCE \active_config_reg[13] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[13]),
        .Q(Q[13]));
  FDCE \active_config_reg[14] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[14]),
        .Q(Q[14]));
  FDCE \active_config_reg[15] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[15]),
        .Q(Q[15]));
  FDCE \active_config_reg[16] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[16]),
        .Q(Q[16]));
  FDPE \active_config_reg[17] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .D(D[17]),
        .PRE(\active_config_reg[49]_0 ),
        .Q(Q[17]));
  FDCE \active_config_reg[18] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[18]),
        .Q(Q[18]));
  FDCE \active_config_reg[19] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[19]),
        .Q(Q[19]));
  FDPE \active_config_reg[1] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .D(D[1]),
        .PRE(\active_config_reg[49]_0 ),
        .Q(Q[1]));
  FDPE \active_config_reg[20] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .D(D[20]),
        .PRE(\active_config_reg[49]_0 ),
        .Q(Q[20]));
  FDPE \active_config_reg[21] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .D(D[21]),
        .PRE(\active_config_reg[49]_0 ),
        .Q(Q[21]));
  FDCE \active_config_reg[22] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[22]),
        .Q(Q[22]));
  FDCE \active_config_reg[23] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[23]),
        .Q(Q[23]));
  FDCE \active_config_reg[24] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[24]),
        .Q(Q[24]));
  FDCE \active_config_reg[25] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[25]),
        .Q(Q[25]));
  FDCE \active_config_reg[26] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[26]),
        .Q(Q[26]));
  FDCE \active_config_reg[27] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[27]),
        .Q(Q[27]));
  FDCE \active_config_reg[28] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[28]),
        .Q(Q[28]));
  FDCE \active_config_reg[29] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[29]),
        .Q(Q[29]));
  FDCE \active_config_reg[2] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[2]),
        .Q(Q[2]));
  FDCE \active_config_reg[30] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[30]),
        .Q(Q[30]));
  FDCE \active_config_reg[31] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[31]),
        .Q(Q[31]));
  FDPE \active_config_reg[32] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .D(D[32]),
        .PRE(\active_config_reg[49]_0 ),
        .Q(Q[32]));
  FDPE \active_config_reg[33] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .D(D[33]),
        .PRE(\active_config_reg[49]_0 ),
        .Q(Q[33]));
  FDPE \active_config_reg[34] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .D(D[34]),
        .PRE(\active_config_reg[49]_0 ),
        .Q(Q[34]));
  FDPE \active_config_reg[35] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .D(D[35]),
        .PRE(\active_config_reg[49]_0 ),
        .Q(Q[35]));
  FDPE \active_config_reg[36] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .D(D[36]),
        .PRE(\active_config_reg[49]_0 ),
        .Q(Q[36]));
  FDPE \active_config_reg[37] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .D(D[37]),
        .PRE(\active_config_reg[49]_0 ),
        .Q(Q[37]));
  FDPE \active_config_reg[38] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .D(D[38]),
        .PRE(\active_config_reg[49]_0 ),
        .Q(Q[38]));
  FDPE \active_config_reg[39] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .D(D[39]),
        .PRE(\active_config_reg[49]_0 ),
        .Q(Q[39]));
  FDCE \active_config_reg[3] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[3]),
        .Q(Q[3]));
  FDCE \active_config_reg[40] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[40]),
        .Q(Q[40]));
  FDCE \active_config_reg[41] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[41]),
        .Q(Q[41]));
  FDCE \active_config_reg[42] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[42]),
        .Q(Q[42]));
  FDPE \active_config_reg[43] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .D(D[43]),
        .PRE(\active_config_reg[49]_0 ),
        .Q(Q[43]));
  FDCE \active_config_reg[44] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[44]),
        .Q(Q[44]));
  FDCE \active_config_reg[45] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[45]),
        .Q(Q[45]));
  FDPE \active_config_reg[46] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .D(D[46]),
        .PRE(\active_config_reg[49]_0 ),
        .Q(Q[46]));
  FDPE \active_config_reg[47] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .D(D[47]),
        .PRE(\active_config_reg[49]_0 ),
        .Q(Q[47]));
  FDCE \active_config_reg[48] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[48]),
        .Q(Q[48]));
  FDCE \active_config_reg[49] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[49]),
        .Q(Q[49]));
  FDPE \active_config_reg[4] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .D(D[4]),
        .PRE(\active_config_reg[49]_0 ),
        .Q(Q[4]));
  FDPE \active_config_reg[5] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .D(D[5]),
        .PRE(\active_config_reg[49]_0 ),
        .Q(Q[5]));
  FDCE \active_config_reg[6] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[6]),
        .Q(Q[6]));
  FDCE \active_config_reg[7] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[7]),
        .Q(Q[7]));
  FDCE \active_config_reg[8] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[8]),
        .Q(Q[8]));
  FDCE \active_config_reg[9] 
       (.C(pixel_clk),
        .CE(config_accept_pixel__0),
        .CLR(\active_config_reg[49]_0 ),
        .D(D[9]),
        .Q(Q[9]));
  LUT4 #(
    .INIT(16'h2000)) 
    config_accept_pixel
       (.I0(out),
        .I1(de_pixel),
        .I2(config_valid_pixel),
        .I3(vsync_pixel),
        .O(config_accept_pixel__0));
endmodule

(* ORIG_REF_NAME = "object_tracker_controller_v1_0" *) 
module object_tracker_system_object_tracker_contr_0_1_object_tracker_controller_v1_0
   (S_AXI_AWREADY,
    S_AXI_WREADY,
    Q,
    S_AXI_ARREADY,
    s00_axi_rdata,
    axi_rvalid_reg,
    s00_axi_bvalid,
    s00_axi_aresetn,
    s00_axi_wvalid,
    s00_axi_awvalid,
    pixel_rst_n,
    pixel_clk_locked_in,
    s00_axi_aclk,
    pixel_clk,
    s00_axi_wdata,
    s00_axi_awaddr,
    D,
    s00_axi_araddr,
    s00_axi_wstrb,
    de_pixel,
    vsync_pixel,
    pixel_result_valid,
    s00_axi_arvalid,
    s00_axi_bready,
    s00_axi_rready);
  output S_AXI_AWREADY;
  output S_AXI_WREADY;
  output [49:0]Q;
  output S_AXI_ARREADY;
  output [31:0]s00_axi_rdata;
  output axi_rvalid_reg;
  output s00_axi_bvalid;
  input s00_axi_aresetn;
  input s00_axi_wvalid;
  input s00_axi_awvalid;
  input pixel_rst_n;
  input pixel_clk_locked_in;
  input s00_axi_aclk;
  input pixel_clk;
  input [15:0]s00_axi_wdata;
  input [3:0]s00_axi_awaddr;
  input [96:0]D;
  input [3:0]s00_axi_araddr;
  input [1:0]s00_axi_wstrb;
  input de_pixel;
  input vsync_pixel;
  input pixel_result_valid;
  input s00_axi_arvalid;
  input s00_axi_bready;
  input s00_axi_rready;

  wire [96:0]D;
  wire [49:0]Q;
  wire S_AXI_ARREADY;
  wire S_AXI_AWREADY;
  wire S_AXI_WREADY;
  wire axi_rvalid_reg;
  wire de_pixel;
  wire pixel_clk;
  wire pixel_clk_locked_in;
  wire pixel_result_valid;
  wire pixel_rst_n;
  wire s00_axi_aclk;
  wire [3:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arvalid;
  wire [3:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire [15:0]s00_axi_wdata;
  wire [1:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire vsync_pixel;

  object_tracker_system_object_tracker_contr_0_1_object_tracker_controller_v1_0_S00_AXI object_tracker_controller_v1_0_S00_AXI_inst
       (.D(D),
        .Q(Q),
        .S_AXI_ARREADY(S_AXI_ARREADY),
        .S_AXI_AWREADY(S_AXI_AWREADY),
        .S_AXI_WREADY(S_AXI_WREADY),
        .axi_rvalid_reg_0(axi_rvalid_reg),
        .de_pixel(de_pixel),
        .pixel_clk(pixel_clk),
        .pixel_clk_locked_in(pixel_clk_locked_in),
        .pixel_result_valid(pixel_result_valid),
        .pixel_rst_n(pixel_rst_n),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wstrb(s00_axi_wstrb),
        .s00_axi_wvalid(s00_axi_wvalid),
        .vsync_pixel(vsync_pixel));
endmodule

(* ORIG_REF_NAME = "object_tracker_controller_v1_0_S00_AXI" *) 
module object_tracker_system_object_tracker_contr_0_1_object_tracker_controller_v1_0_S00_AXI
   (S_AXI_AWREADY,
    S_AXI_WREADY,
    Q,
    S_AXI_ARREADY,
    s00_axi_rdata,
    axi_rvalid_reg_0,
    s00_axi_bvalid,
    s00_axi_aresetn,
    s00_axi_wvalid,
    s00_axi_awvalid,
    pixel_rst_n,
    pixel_clk_locked_in,
    s00_axi_aclk,
    pixel_clk,
    s00_axi_wdata,
    s00_axi_awaddr,
    D,
    s00_axi_araddr,
    s00_axi_wstrb,
    de_pixel,
    vsync_pixel,
    pixel_result_valid,
    s00_axi_arvalid,
    s00_axi_bready,
    s00_axi_rready);
  output S_AXI_AWREADY;
  output S_AXI_WREADY;
  output [49:0]Q;
  output S_AXI_ARREADY;
  output [31:0]s00_axi_rdata;
  output axi_rvalid_reg_0;
  output s00_axi_bvalid;
  input s00_axi_aresetn;
  input s00_axi_wvalid;
  input s00_axi_awvalid;
  input pixel_rst_n;
  input pixel_clk_locked_in;
  input s00_axi_aclk;
  input pixel_clk;
  input [15:0]s00_axi_wdata;
  input [3:0]s00_axi_awaddr;
  input [96:0]D;
  input [3:0]s00_axi_araddr;
  input [1:0]s00_axi_wstrb;
  input de_pixel;
  input vsync_pixel;
  input pixel_result_valid;
  input s00_axi_arvalid;
  input s00_axi_bready;
  input s00_axi_rready;

  wire [96:0]D;
  wire [49:0]Q;
  wire S_AXI_ARREADY;
  wire S_AXI_AWREADY;
  wire S_AXI_WREADY;
  wire apply_config_reg_n_0;
  wire aw_en_i_1_n_0;
  wire aw_en_reg_n_0;
  wire axi_arready0;
  wire axi_awready0;
  wire axi_awready_i_1_n_0;
  wire axi_bvalid_i_1_n_0;
  wire axi_cdc_rst_n;
  wire \axi_rdata[10]_i_4_n_0 ;
  wire \axi_rdata[11]_i_2_n_0 ;
  wire \axi_rdata[12]_i_2_n_0 ;
  wire \axi_rdata[13]_i_2_n_0 ;
  wire \axi_rdata[14]_i_2_n_0 ;
  wire \axi_rdata[15]_i_2_n_0 ;
  wire \axi_rdata[6]_i_4_n_0 ;
  wire \axi_rdata[7]_i_4_n_0 ;
  wire \axi_rdata[8]_i_4_n_0 ;
  wire \axi_rdata[9]_i_4_n_0 ;
  wire axi_reset_insta_n_1;
  wire axi_reset_insta_n_2;
  wire axi_rvalid_i_1_n_0;
  wire axi_rvalid_reg_0;
  wire axi_wready_i_1_n_0;
  wire b_max;
  wire \b_max[7]_i_2_n_0 ;
  wire b_min;
  wire capture_snapshot_i_3_n_0;
  wire capture_snapshot_reg_n_0;
  wire [49:0]config_axi;
  wire config_cdc_insta_n_1;
  wire config_cdc_insta_n_2;
  wire [49:0]config_pixel;
  wire config_valid_pixel;
  wire de_pixel;
  wire g_max;
  wire g_min;
  wire overlay_en;
  wire overlay_en_i_1_n_0;
  wire [3:0]p_1_in;
  wire pixel_cdc_rst_n;
  wire pixel_clk;
  wire pixel_clk_locked_in;
  (* async_reg = "true" *) (* shreg_extract = "no" *) wire [1:0]pixel_ready_sync;
  wire pixel_reset_insta_n_1;
  wire pixel_reset_insta_n_2;
  wire pixel_result_valid;
  wire pixel_rst_n;
  wire r_max;
  wire r_min;
  wire [31:0]reg_data_out;
  wire s00_axi_aclk;
  wire [3:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arvalid;
  wire [3:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire [15:0]s00_axi_wdata;
  wire [1:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire [3:0]sel0;
  wire slv_reg_rden;
  wire snapshot_cdc_insta_n_32;
  wire tracker_en_i_1_n_0;
  wire vsync_pixel;

  FDRE apply_config_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(config_cdc_insta_n_2),
        .Q(apply_config_reg_n_0),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hF7FFF700F700F700)) 
    aw_en_i_1
       (.I0(s00_axi_wvalid),
        .I1(s00_axi_awvalid),
        .I2(S_AXI_AWREADY),
        .I3(aw_en_reg_n_0),
        .I4(s00_axi_bready),
        .I5(s00_axi_bvalid),
        .O(aw_en_i_1_n_0));
  FDSE aw_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(aw_en_i_1_n_0),
        .Q(aw_en_reg_n_0),
        .S(axi_awready_i_1_n_0));
  FDRE \axi_araddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(axi_arready0),
        .D(s00_axi_araddr[0]),
        .Q(sel0[0]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_araddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(axi_arready0),
        .D(s00_axi_araddr[1]),
        .Q(sel0[1]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_araddr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(axi_arready0),
        .D(s00_axi_araddr[2]),
        .Q(sel0[2]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_araddr_reg[5] 
       (.C(s00_axi_aclk),
        .CE(axi_arready0),
        .D(s00_axi_araddr[3]),
        .Q(sel0[3]),
        .R(axi_awready_i_1_n_0));
  LUT3 #(
    .INIT(8'h04)) 
    axi_arready_i_1
       (.I0(axi_rvalid_reg_0),
        .I1(s00_axi_arvalid),
        .I2(S_AXI_ARREADY),
        .O(axi_arready0));
  FDRE axi_arready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_arready0),
        .Q(S_AXI_ARREADY),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_awaddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(axi_awready0),
        .D(s00_axi_awaddr[0]),
        .Q(p_1_in[0]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_awaddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(axi_awready0),
        .D(s00_axi_awaddr[1]),
        .Q(p_1_in[1]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_awaddr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(axi_awready0),
        .D(s00_axi_awaddr[2]),
        .Q(p_1_in[2]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_awaddr_reg[5] 
       (.C(s00_axi_aclk),
        .CE(axi_awready0),
        .D(s00_axi_awaddr[3]),
        .Q(p_1_in[3]),
        .R(axi_awready_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    axi_awready_i_1
       (.I0(s00_axi_aresetn),
        .O(axi_awready_i_1_n_0));
  LUT4 #(
    .INIT(16'h2000)) 
    axi_awready_i_2
       (.I0(aw_en_reg_n_0),
        .I1(S_AXI_AWREADY),
        .I2(s00_axi_awvalid),
        .I3(s00_axi_wvalid),
        .O(axi_awready0));
  FDRE axi_awready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_awready0),
        .Q(S_AXI_AWREADY),
        .R(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000FFFF80008000)) 
    axi_bvalid_i_1
       (.I0(s00_axi_awvalid),
        .I1(s00_axi_wvalid),
        .I2(S_AXI_AWREADY),
        .I3(S_AXI_WREADY),
        .I4(s00_axi_bready),
        .I5(s00_axi_bvalid),
        .O(axi_bvalid_i_1_n_0));
  FDRE axi_bvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_bvalid_i_1_n_0),
        .Q(s00_axi_bvalid),
        .R(axi_awready_i_1_n_0));
  LUT4 #(
    .INIT(16'hA808)) 
    \axi_rdata[10]_i_4 
       (.I0(sel0[1]),
        .I1(config_axi[34]),
        .I2(sel0[0]),
        .I3(config_axi[18]),
        .O(\axi_rdata[10]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h3030380800003808)) 
    \axi_rdata[11]_i_2 
       (.I0(config_axi[3]),
        .I1(sel0[2]),
        .I2(sel0[1]),
        .I3(config_axi[35]),
        .I4(sel0[0]),
        .I5(config_axi[19]),
        .O(\axi_rdata[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h3030380800003808)) 
    \axi_rdata[12]_i_2 
       (.I0(config_axi[4]),
        .I1(sel0[2]),
        .I2(sel0[1]),
        .I3(config_axi[36]),
        .I4(sel0[0]),
        .I5(config_axi[20]),
        .O(\axi_rdata[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h3030380800003808)) 
    \axi_rdata[13]_i_2 
       (.I0(config_axi[5]),
        .I1(sel0[2]),
        .I2(sel0[1]),
        .I3(config_axi[37]),
        .I4(sel0[0]),
        .I5(config_axi[21]),
        .O(\axi_rdata[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h3030380800003808)) 
    \axi_rdata[14]_i_2 
       (.I0(config_axi[6]),
        .I1(sel0[2]),
        .I2(sel0[1]),
        .I3(config_axi[38]),
        .I4(sel0[0]),
        .I5(config_axi[22]),
        .O(\axi_rdata[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h3030380800003808)) 
    \axi_rdata[15]_i_2 
       (.I0(config_axi[7]),
        .I1(sel0[2]),
        .I2(sel0[1]),
        .I3(config_axi[39]),
        .I4(sel0[0]),
        .I5(config_axi[23]),
        .O(\axi_rdata[15]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h40)) 
    \axi_rdata[31]_i_1 
       (.I0(axi_rvalid_reg_0),
        .I1(s00_axi_arvalid),
        .I2(S_AXI_ARREADY),
        .O(slv_reg_rden));
  LUT4 #(
    .INIT(16'hA808)) 
    \axi_rdata[6]_i_4 
       (.I0(sel0[1]),
        .I1(config_axi[46]),
        .I2(sel0[0]),
        .I3(config_axi[30]),
        .O(\axi_rdata[6]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \axi_rdata[7]_i_4 
       (.I0(sel0[1]),
        .I1(config_axi[47]),
        .I2(sel0[0]),
        .I3(config_axi[31]),
        .O(\axi_rdata[7]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \axi_rdata[8]_i_4 
       (.I0(sel0[1]),
        .I1(config_axi[32]),
        .I2(sel0[0]),
        .I3(config_axi[16]),
        .O(\axi_rdata[8]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \axi_rdata[9]_i_4 
       (.I0(sel0[1]),
        .I1(config_axi[33]),
        .I2(sel0[0]),
        .I3(config_axi[17]),
        .O(\axi_rdata[9]_i_4_n_0 ));
  FDRE \axi_rdata_reg[0] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[0]),
        .Q(s00_axi_rdata[0]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[10] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[10]),
        .Q(s00_axi_rdata[10]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[11] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[11]),
        .Q(s00_axi_rdata[11]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[12] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[12]),
        .Q(s00_axi_rdata[12]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[13] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[13]),
        .Q(s00_axi_rdata[13]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[14] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[14]),
        .Q(s00_axi_rdata[14]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[15] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[15]),
        .Q(s00_axi_rdata[15]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[16] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[16]),
        .Q(s00_axi_rdata[16]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[17] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[17]),
        .Q(s00_axi_rdata[17]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[18] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[18]),
        .Q(s00_axi_rdata[18]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[19] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[19]),
        .Q(s00_axi_rdata[19]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[1] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[1]),
        .Q(s00_axi_rdata[1]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[20] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[20]),
        .Q(s00_axi_rdata[20]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[21] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[21]),
        .Q(s00_axi_rdata[21]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[22] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[22]),
        .Q(s00_axi_rdata[22]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[23] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[23]),
        .Q(s00_axi_rdata[23]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[24] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[24]),
        .Q(s00_axi_rdata[24]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[25] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[25]),
        .Q(s00_axi_rdata[25]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[26] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[26]),
        .Q(s00_axi_rdata[26]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[27] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[27]),
        .Q(s00_axi_rdata[27]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[28] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[28]),
        .Q(s00_axi_rdata[28]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[29] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[29]),
        .Q(s00_axi_rdata[29]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[2] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[2]),
        .Q(s00_axi_rdata[2]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[30] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[30]),
        .Q(s00_axi_rdata[30]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[31] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[31]),
        .Q(s00_axi_rdata[31]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[3] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[3]),
        .Q(s00_axi_rdata[3]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[4] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[4]),
        .Q(s00_axi_rdata[4]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[5] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[5]),
        .Q(s00_axi_rdata[5]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[6] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[6]),
        .Q(s00_axi_rdata[6]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[7] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[7]),
        .Q(s00_axi_rdata[7]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[8] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[8]),
        .Q(s00_axi_rdata[8]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[9] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[9]),
        .Q(s00_axi_rdata[9]),
        .R(axi_awready_i_1_n_0));
  object_tracker_system_object_tracker_contr_0_1_cdc_reset_sync axi_reset_insta
       (.D({config_axi[45],config_axi[29]}),
        .Q(sel0[1:0]),
        .\axi_rdata_reg[5] (pixel_ready_sync[1]),
        .\g_min_reg[5] (axi_reset_insta_n_1),
        .out(axi_cdc_rst_n),
        .\reset_sync_reg[1]_0 (axi_reset_insta_n_2),
        .\reset_sync_reg[1]_1 (pixel_reset_insta_n_1),
        .s00_axi_aclk(s00_axi_aclk));
  LUT4 #(
    .INIT(16'h08F8)) 
    axi_rvalid_i_1
       (.I0(S_AXI_ARREADY),
        .I1(s00_axi_arvalid),
        .I2(axi_rvalid_reg_0),
        .I3(s00_axi_rready),
        .O(axi_rvalid_i_1_n_0));
  FDRE axi_rvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_rvalid_i_1_n_0),
        .Q(axi_rvalid_reg_0),
        .R(axi_awready_i_1_n_0));
  LUT4 #(
    .INIT(16'h4000)) 
    axi_wready_i_1
       (.I0(S_AXI_WREADY),
        .I1(aw_en_reg_n_0),
        .I2(s00_axi_awvalid),
        .I3(s00_axi_wvalid),
        .O(axi_wready_i_1_n_0));
  FDRE axi_wready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_wready_i_1_n_0),
        .Q(S_AXI_WREADY),
        .R(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000020000000000)) 
    \b_max[7]_i_1 
       (.I0(\b_max[7]_i_2_n_0 ),
        .I1(p_1_in[1]),
        .I2(p_1_in[3]),
        .I3(s00_axi_wstrb[1]),
        .I4(p_1_in[0]),
        .I5(p_1_in[2]),
        .O(b_max));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \b_max[7]_i_2 
       (.I0(S_AXI_WREADY),
        .I1(S_AXI_AWREADY),
        .I2(s00_axi_awvalid),
        .I3(s00_axi_wvalid),
        .O(\b_max[7]_i_2_n_0 ));
  FDRE \b_max_reg[0] 
       (.C(s00_axi_aclk),
        .CE(b_max),
        .D(s00_axi_wdata[8]),
        .Q(config_axi[0]),
        .R(axi_awready_i_1_n_0));
  FDSE \b_max_reg[1] 
       (.C(s00_axi_aclk),
        .CE(b_max),
        .D(s00_axi_wdata[9]),
        .Q(config_axi[1]),
        .S(axi_awready_i_1_n_0));
  FDRE \b_max_reg[2] 
       (.C(s00_axi_aclk),
        .CE(b_max),
        .D(s00_axi_wdata[10]),
        .Q(config_axi[2]),
        .R(axi_awready_i_1_n_0));
  FDRE \b_max_reg[3] 
       (.C(s00_axi_aclk),
        .CE(b_max),
        .D(s00_axi_wdata[11]),
        .Q(config_axi[3]),
        .R(axi_awready_i_1_n_0));
  FDSE \b_max_reg[4] 
       (.C(s00_axi_aclk),
        .CE(b_max),
        .D(s00_axi_wdata[12]),
        .Q(config_axi[4]),
        .S(axi_awready_i_1_n_0));
  FDSE \b_max_reg[5] 
       (.C(s00_axi_aclk),
        .CE(b_max),
        .D(s00_axi_wdata[13]),
        .Q(config_axi[5]),
        .S(axi_awready_i_1_n_0));
  FDRE \b_max_reg[6] 
       (.C(s00_axi_aclk),
        .CE(b_max),
        .D(s00_axi_wdata[14]),
        .Q(config_axi[6]),
        .R(axi_awready_i_1_n_0));
  FDRE \b_max_reg[7] 
       (.C(s00_axi_aclk),
        .CE(b_max),
        .D(s00_axi_wdata[15]),
        .Q(config_axi[7]),
        .R(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000020000000000)) 
    \b_min[7]_i_1 
       (.I0(\b_max[7]_i_2_n_0 ),
        .I1(p_1_in[1]),
        .I2(p_1_in[3]),
        .I3(s00_axi_wstrb[0]),
        .I4(p_1_in[0]),
        .I5(p_1_in[2]),
        .O(b_min));
  FDRE \b_min_reg[0] 
       (.C(s00_axi_aclk),
        .CE(b_min),
        .D(s00_axi_wdata[0]),
        .Q(config_axi[8]),
        .R(axi_awready_i_1_n_0));
  FDRE \b_min_reg[1] 
       (.C(s00_axi_aclk),
        .CE(b_min),
        .D(s00_axi_wdata[1]),
        .Q(config_axi[9]),
        .R(axi_awready_i_1_n_0));
  FDRE \b_min_reg[2] 
       (.C(s00_axi_aclk),
        .CE(b_min),
        .D(s00_axi_wdata[2]),
        .Q(config_axi[10]),
        .R(axi_awready_i_1_n_0));
  FDRE \b_min_reg[3] 
       (.C(s00_axi_aclk),
        .CE(b_min),
        .D(s00_axi_wdata[3]),
        .Q(config_axi[11]),
        .R(axi_awready_i_1_n_0));
  FDRE \b_min_reg[4] 
       (.C(s00_axi_aclk),
        .CE(b_min),
        .D(s00_axi_wdata[4]),
        .Q(config_axi[12]),
        .R(axi_awready_i_1_n_0));
  FDRE \b_min_reg[5] 
       (.C(s00_axi_aclk),
        .CE(b_min),
        .D(s00_axi_wdata[5]),
        .Q(config_axi[13]),
        .R(axi_awready_i_1_n_0));
  FDRE \b_min_reg[6] 
       (.C(s00_axi_aclk),
        .CE(b_min),
        .D(s00_axi_wdata[6]),
        .Q(config_axi[14]),
        .R(axi_awready_i_1_n_0));
  FDRE \b_min_reg[7] 
       (.C(s00_axi_aclk),
        .CE(b_min),
        .D(s00_axi_wdata[7]),
        .Q(config_axi[15]),
        .R(axi_awready_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    capture_snapshot_i_3
       (.I0(s00_axi_aresetn),
        .I1(s00_axi_wvalid),
        .I2(s00_axi_awvalid),
        .I3(S_AXI_AWREADY),
        .I4(S_AXI_WREADY),
        .O(capture_snapshot_i_3_n_0));
  FDRE capture_snapshot_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(snapshot_cdc_insta_n_32),
        .Q(capture_snapshot_reg_n_0),
        .R(1'b0));
  object_tracker_system_object_tracker_contr_0_1_config_cdc config_cdc_insta
       (.D(config_axi),
        .Q(sel0[1:0]),
        .ack_pixel_reg_0(pixel_cdc_rst_n),
        .apply_config_reg(p_1_in),
        .apply_config_reg_0(capture_snapshot_i_3_n_0),
        .\axi_awaddr_reg[5] (config_cdc_insta_n_2),
        .\config_hold_axi_reg[0]_0 (axi_reset_insta_n_2),
        .\config_pixel_reg[0]_0 (pixel_reset_insta_n_2),
        .\config_pixel_reg[49]_0 (config_pixel),
        .config_valid_pixel(config_valid_pixel),
        .de_pixel(de_pixel),
        .\g_min_reg[2] (config_cdc_insta_n_1),
        .out(axi_cdc_rst_n),
        .pixel_clk(pixel_clk),
        .req_axi_reg_0(pixel_ready_sync[1]),
        .req_axi_reg_1(apply_config_reg_n_0),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_wdata(s00_axi_wdata[0]),
        .s00_axi_wstrb(s00_axi_wstrb[0]),
        .vsync_pixel(vsync_pixel));
  object_tracker_system_object_tracker_contr_0_1_frame_config_manager frame_config_manager_insta
       (.D(config_pixel),
        .Q(Q),
        .\active_config_reg[49]_0 (pixel_reset_insta_n_2),
        .config_valid_pixel(config_valid_pixel),
        .de_pixel(de_pixel),
        .out(pixel_cdc_rst_n),
        .pixel_clk(pixel_clk),
        .vsync_pixel(vsync_pixel));
  LUT6 #(
    .INIT(64'h0000000008000000)) 
    \g_max[7]_i_1 
       (.I0(\b_max[7]_i_2_n_0 ),
        .I1(s00_axi_wstrb[1]),
        .I2(p_1_in[2]),
        .I3(p_1_in[0]),
        .I4(p_1_in[1]),
        .I5(p_1_in[3]),
        .O(g_max));
  FDRE \g_max_reg[0] 
       (.C(s00_axi_aclk),
        .CE(g_max),
        .D(s00_axi_wdata[8]),
        .Q(config_axi[16]),
        .R(axi_awready_i_1_n_0));
  FDSE \g_max_reg[1] 
       (.C(s00_axi_aclk),
        .CE(g_max),
        .D(s00_axi_wdata[9]),
        .Q(config_axi[17]),
        .S(axi_awready_i_1_n_0));
  FDRE \g_max_reg[2] 
       (.C(s00_axi_aclk),
        .CE(g_max),
        .D(s00_axi_wdata[10]),
        .Q(config_axi[18]),
        .R(axi_awready_i_1_n_0));
  FDRE \g_max_reg[3] 
       (.C(s00_axi_aclk),
        .CE(g_max),
        .D(s00_axi_wdata[11]),
        .Q(config_axi[19]),
        .R(axi_awready_i_1_n_0));
  FDSE \g_max_reg[4] 
       (.C(s00_axi_aclk),
        .CE(g_max),
        .D(s00_axi_wdata[12]),
        .Q(config_axi[20]),
        .S(axi_awready_i_1_n_0));
  FDSE \g_max_reg[5] 
       (.C(s00_axi_aclk),
        .CE(g_max),
        .D(s00_axi_wdata[13]),
        .Q(config_axi[21]),
        .S(axi_awready_i_1_n_0));
  FDRE \g_max_reg[6] 
       (.C(s00_axi_aclk),
        .CE(g_max),
        .D(s00_axi_wdata[14]),
        .Q(config_axi[22]),
        .R(axi_awready_i_1_n_0));
  FDRE \g_max_reg[7] 
       (.C(s00_axi_aclk),
        .CE(g_max),
        .D(s00_axi_wdata[15]),
        .Q(config_axi[23]),
        .R(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000000008000000)) 
    \g_min[7]_i_1 
       (.I0(\b_max[7]_i_2_n_0 ),
        .I1(s00_axi_wstrb[0]),
        .I2(p_1_in[2]),
        .I3(p_1_in[0]),
        .I4(p_1_in[1]),
        .I5(p_1_in[3]),
        .O(g_min));
  FDRE \g_min_reg[0] 
       (.C(s00_axi_aclk),
        .CE(g_min),
        .D(s00_axi_wdata[0]),
        .Q(config_axi[24]),
        .R(axi_awready_i_1_n_0));
  FDRE \g_min_reg[1] 
       (.C(s00_axi_aclk),
        .CE(g_min),
        .D(s00_axi_wdata[1]),
        .Q(config_axi[25]),
        .R(axi_awready_i_1_n_0));
  FDRE \g_min_reg[2] 
       (.C(s00_axi_aclk),
        .CE(g_min),
        .D(s00_axi_wdata[2]),
        .Q(config_axi[26]),
        .R(axi_awready_i_1_n_0));
  FDRE \g_min_reg[3] 
       (.C(s00_axi_aclk),
        .CE(g_min),
        .D(s00_axi_wdata[3]),
        .Q(config_axi[27]),
        .R(axi_awready_i_1_n_0));
  FDRE \g_min_reg[4] 
       (.C(s00_axi_aclk),
        .CE(g_min),
        .D(s00_axi_wdata[4]),
        .Q(config_axi[28]),
        .R(axi_awready_i_1_n_0));
  FDRE \g_min_reg[5] 
       (.C(s00_axi_aclk),
        .CE(g_min),
        .D(s00_axi_wdata[5]),
        .Q(config_axi[29]),
        .R(axi_awready_i_1_n_0));
  FDRE \g_min_reg[6] 
       (.C(s00_axi_aclk),
        .CE(g_min),
        .D(s00_axi_wdata[6]),
        .Q(config_axi[30]),
        .R(axi_awready_i_1_n_0));
  FDRE \g_min_reg[7] 
       (.C(s00_axi_aclk),
        .CE(g_min),
        .D(s00_axi_wdata[7]),
        .Q(config_axi[31]),
        .R(axi_awready_i_1_n_0));
  LUT4 #(
    .INIT(16'hBF80)) 
    overlay_en_i_1
       (.I0(s00_axi_wdata[1]),
        .I1(overlay_en),
        .I2(\b_max[7]_i_2_n_0 ),
        .I3(config_axi[48]),
        .O(overlay_en_i_1_n_0));
  LUT5 #(
    .INIT(32'h00000002)) 
    overlay_en_i_2
       (.I0(s00_axi_wstrb[0]),
        .I1(p_1_in[2]),
        .I2(p_1_in[1]),
        .I3(p_1_in[3]),
        .I4(p_1_in[0]),
        .O(overlay_en));
  FDRE overlay_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(overlay_en_i_1_n_0),
        .Q(config_axi[48]),
        .R(axi_awready_i_1_n_0));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  (* SHREG_EXTRACT = "no" *) 
  FDCE \pixel_ready_sync_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(axi_reset_insta_n_2),
        .D(pixel_cdc_rst_n),
        .Q(pixel_ready_sync[0]));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  (* SHREG_EXTRACT = "no" *) 
  FDCE \pixel_ready_sync_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(axi_reset_insta_n_2),
        .D(pixel_ready_sync[0]),
        .Q(pixel_ready_sync[1]));
  object_tracker_system_object_tracker_contr_0_1_cdc_reset_sync_0 pixel_reset_insta
       (.out(pixel_cdc_rst_n),
        .pixel_clk(pixel_clk),
        .pixel_clk_locked_in(pixel_clk_locked_in),
        .pixel_rst_n(pixel_rst_n),
        .pixel_rst_n_0(pixel_reset_insta_n_1),
        .\reset_sync_reg[1]_0 (pixel_reset_insta_n_2),
        .s00_axi_aresetn(s00_axi_aresetn));
  LUT6 #(
    .INIT(64'h0000020000000000)) 
    \r_max[7]_i_1 
       (.I0(\b_max[7]_i_2_n_0 ),
        .I1(p_1_in[0]),
        .I2(p_1_in[3]),
        .I3(s00_axi_wstrb[1]),
        .I4(p_1_in[2]),
        .I5(p_1_in[1]),
        .O(r_max));
  FDSE \r_max_reg[0] 
       (.C(s00_axi_aclk),
        .CE(r_max),
        .D(s00_axi_wdata[8]),
        .Q(config_axi[32]),
        .S(axi_awready_i_1_n_0));
  FDSE \r_max_reg[1] 
       (.C(s00_axi_aclk),
        .CE(r_max),
        .D(s00_axi_wdata[9]),
        .Q(config_axi[33]),
        .S(axi_awready_i_1_n_0));
  FDSE \r_max_reg[2] 
       (.C(s00_axi_aclk),
        .CE(r_max),
        .D(s00_axi_wdata[10]),
        .Q(config_axi[34]),
        .S(axi_awready_i_1_n_0));
  FDSE \r_max_reg[3] 
       (.C(s00_axi_aclk),
        .CE(r_max),
        .D(s00_axi_wdata[11]),
        .Q(config_axi[35]),
        .S(axi_awready_i_1_n_0));
  FDSE \r_max_reg[4] 
       (.C(s00_axi_aclk),
        .CE(r_max),
        .D(s00_axi_wdata[12]),
        .Q(config_axi[36]),
        .S(axi_awready_i_1_n_0));
  FDSE \r_max_reg[5] 
       (.C(s00_axi_aclk),
        .CE(r_max),
        .D(s00_axi_wdata[13]),
        .Q(config_axi[37]),
        .S(axi_awready_i_1_n_0));
  FDSE \r_max_reg[6] 
       (.C(s00_axi_aclk),
        .CE(r_max),
        .D(s00_axi_wdata[14]),
        .Q(config_axi[38]),
        .S(axi_awready_i_1_n_0));
  FDSE \r_max_reg[7] 
       (.C(s00_axi_aclk),
        .CE(r_max),
        .D(s00_axi_wdata[15]),
        .Q(config_axi[39]),
        .S(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000020000000000)) 
    \r_min[7]_i_1 
       (.I0(\b_max[7]_i_2_n_0 ),
        .I1(p_1_in[0]),
        .I2(p_1_in[3]),
        .I3(s00_axi_wstrb[0]),
        .I4(p_1_in[2]),
        .I5(p_1_in[1]),
        .O(r_min));
  FDRE \r_min_reg[0] 
       (.C(s00_axi_aclk),
        .CE(r_min),
        .D(s00_axi_wdata[0]),
        .Q(config_axi[40]),
        .R(axi_awready_i_1_n_0));
  FDRE \r_min_reg[1] 
       (.C(s00_axi_aclk),
        .CE(r_min),
        .D(s00_axi_wdata[1]),
        .Q(config_axi[41]),
        .R(axi_awready_i_1_n_0));
  FDRE \r_min_reg[2] 
       (.C(s00_axi_aclk),
        .CE(r_min),
        .D(s00_axi_wdata[2]),
        .Q(config_axi[42]),
        .R(axi_awready_i_1_n_0));
  FDSE \r_min_reg[3] 
       (.C(s00_axi_aclk),
        .CE(r_min),
        .D(s00_axi_wdata[3]),
        .Q(config_axi[43]),
        .S(axi_awready_i_1_n_0));
  FDRE \r_min_reg[4] 
       (.C(s00_axi_aclk),
        .CE(r_min),
        .D(s00_axi_wdata[4]),
        .Q(config_axi[44]),
        .R(axi_awready_i_1_n_0));
  FDRE \r_min_reg[5] 
       (.C(s00_axi_aclk),
        .CE(r_min),
        .D(s00_axi_wdata[5]),
        .Q(config_axi[45]),
        .R(axi_awready_i_1_n_0));
  FDSE \r_min_reg[6] 
       (.C(s00_axi_aclk),
        .CE(r_min),
        .D(s00_axi_wdata[6]),
        .Q(config_axi[46]),
        .S(axi_awready_i_1_n_0));
  FDSE \r_min_reg[7] 
       (.C(s00_axi_aclk),
        .CE(r_min),
        .D(s00_axi_wdata[7]),
        .Q(config_axi[47]),
        .S(axi_awready_i_1_n_0));
  object_tracker_system_object_tracker_contr_0_1_snapshot_cdc snapshot_cdc_insta
       (.D(reg_data_out),
        .Q(sel0),
        .\axi_awaddr_reg[5] (snapshot_cdc_insta_n_32),
        .\axi_rdata_reg[0] ({config_axi[49:48],config_axi[44:43],config_axi[41:40],config_axi[28:27],config_axi[25:24],config_axi[15:8],config_axi[2:0]}),
        .\axi_rdata_reg[10] (\axi_rdata[10]_i_4_n_0 ),
        .\axi_rdata_reg[11] (\axi_rdata[11]_i_2_n_0 ),
        .\axi_rdata_reg[12] (\axi_rdata[12]_i_2_n_0 ),
        .\axi_rdata_reg[13] (\axi_rdata[13]_i_2_n_0 ),
        .\axi_rdata_reg[14] (\axi_rdata[14]_i_2_n_0 ),
        .\axi_rdata_reg[15] (\axi_rdata[15]_i_2_n_0 ),
        .\axi_rdata_reg[2] (config_cdc_insta_n_1),
        .\axi_rdata_reg[5] (axi_reset_insta_n_1),
        .\axi_rdata_reg[6] (\axi_rdata[6]_i_4_n_0 ),
        .\axi_rdata_reg[7] (\axi_rdata[7]_i_4_n_0 ),
        .\axi_rdata_reg[8] (\axi_rdata[8]_i_4_n_0 ),
        .\axi_rdata_reg[9] (\axi_rdata[9]_i_4_n_0 ),
        .capture_snapshot_reg(p_1_in),
        .capture_snapshot_reg_0(capture_snapshot_i_3_n_0),
        .out(pixel_ready_sync[1]),
        .pixel_clk(pixel_clk),
        .pixel_result_valid(pixel_result_valid),
        .req_axi_reg_0(axi_cdc_rst_n),
        .req_axi_reg_1(capture_snapshot_reg_n_0),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_wdata(s00_axi_wdata[1]),
        .s00_axi_wstrb(s00_axi_wstrb[0]),
        .\snapshot_axi_reg[96]_0 (axi_reset_insta_n_2),
        .\snapshot_hold_pixel_reg[0]_0 (pixel_reset_insta_n_2),
        .\snapshot_hold_pixel_reg[96]_0 (D));
  LUT4 #(
    .INIT(16'hBF80)) 
    tracker_en_i_1
       (.I0(s00_axi_wdata[0]),
        .I1(overlay_en),
        .I2(\b_max[7]_i_2_n_0 ),
        .I3(config_axi[49]),
        .O(tracker_en_i_1_n_0));
  FDRE tracker_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tracker_en_i_1_n_0),
        .Q(config_axi[49]),
        .R(axi_awready_i_1_n_0));
endmodule

(* ORIG_REF_NAME = "snapshot_cdc" *) 
module object_tracker_system_object_tracker_contr_0_1_snapshot_cdc
   (D,
    \axi_awaddr_reg[5] ,
    s00_axi_aclk,
    \snapshot_axi_reg[96]_0 ,
    pixel_clk,
    \snapshot_hold_pixel_reg[0]_0 ,
    Q,
    \axi_rdata_reg[2] ,
    \axi_rdata_reg[0] ,
    s00_axi_wdata,
    s00_axi_wstrb,
    out,
    req_axi_reg_0,
    \axi_rdata_reg[5] ,
    \axi_rdata_reg[6] ,
    \axi_rdata_reg[7] ,
    \axi_rdata_reg[8] ,
    \axi_rdata_reg[9] ,
    \axi_rdata_reg[10] ,
    \axi_rdata_reg[11] ,
    \axi_rdata_reg[12] ,
    \axi_rdata_reg[13] ,
    \axi_rdata_reg[14] ,
    \axi_rdata_reg[15] ,
    pixel_result_valid,
    req_axi_reg_1,
    capture_snapshot_reg,
    capture_snapshot_reg_0,
    \snapshot_hold_pixel_reg[96]_0 );
  output [31:0]D;
  output \axi_awaddr_reg[5] ;
  input s00_axi_aclk;
  input \snapshot_axi_reg[96]_0 ;
  input pixel_clk;
  input \snapshot_hold_pixel_reg[0]_0 ;
  input [3:0]Q;
  input \axi_rdata_reg[2] ;
  input [20:0]\axi_rdata_reg[0] ;
  input [0:0]s00_axi_wdata;
  input [0:0]s00_axi_wstrb;
  input [0:0]out;
  input [0:0]req_axi_reg_0;
  input \axi_rdata_reg[5] ;
  input \axi_rdata_reg[6] ;
  input \axi_rdata_reg[7] ;
  input \axi_rdata_reg[8] ;
  input \axi_rdata_reg[9] ;
  input \axi_rdata_reg[10] ;
  input \axi_rdata_reg[11] ;
  input \axi_rdata_reg[12] ;
  input \axi_rdata_reg[13] ;
  input \axi_rdata_reg[14] ;
  input \axi_rdata_reg[15] ;
  input pixel_result_valid;
  input req_axi_reg_1;
  input [3:0]capture_snapshot_reg;
  input capture_snapshot_reg_0;
  input [96:0]\snapshot_hold_pixel_reg[96]_0 ;

  wire [31:0]D;
  wire [3:0]Q;
  wire ack_pixel_i_1__0_n_0;
  wire ack_pixel_reg_n_0;
  (* async_reg = "true" *) (* shreg_extract = "no" *) wire [1:0]ack_sync_axi;
  wire \axi_awaddr_reg[5] ;
  wire \axi_rdata[0]_i_2_n_0 ;
  wire \axi_rdata[0]_i_3_n_0 ;
  wire \axi_rdata[0]_i_4_n_0 ;
  wire \axi_rdata[10]_i_2_n_0 ;
  wire \axi_rdata[10]_i_3_n_0 ;
  wire \axi_rdata[1]_i_2_n_0 ;
  wire \axi_rdata[1]_i_3_n_0 ;
  wire \axi_rdata[1]_i_4_n_0 ;
  wire \axi_rdata[2]_i_2_n_0 ;
  wire \axi_rdata[2]_i_3_n_0 ;
  wire \axi_rdata[3]_i_2_n_0 ;
  wire \axi_rdata[3]_i_3_n_0 ;
  wire \axi_rdata[3]_i_4_n_0 ;
  wire \axi_rdata[4]_i_2_n_0 ;
  wire \axi_rdata[4]_i_3_n_0 ;
  wire \axi_rdata[4]_i_4_n_0 ;
  wire \axi_rdata[5]_i_2_n_0 ;
  wire \axi_rdata[5]_i_3_n_0 ;
  wire \axi_rdata[6]_i_2_n_0 ;
  wire \axi_rdata[6]_i_3_n_0 ;
  wire \axi_rdata[7]_i_2_n_0 ;
  wire \axi_rdata[7]_i_3_n_0 ;
  wire \axi_rdata[8]_i_2_n_0 ;
  wire \axi_rdata[8]_i_3_n_0 ;
  wire \axi_rdata[9]_i_2_n_0 ;
  wire \axi_rdata[9]_i_3_n_0 ;
  wire [20:0]\axi_rdata_reg[0] ;
  wire \axi_rdata_reg[10] ;
  wire \axi_rdata_reg[11] ;
  wire \axi_rdata_reg[12] ;
  wire \axi_rdata_reg[13] ;
  wire \axi_rdata_reg[14] ;
  wire \axi_rdata_reg[15] ;
  wire \axi_rdata_reg[2] ;
  wire \axi_rdata_reg[5] ;
  wire \axi_rdata_reg[6] ;
  wire \axi_rdata_reg[7] ;
  wire \axi_rdata_reg[8] ;
  wire \axi_rdata_reg[9] ;
  wire capture_snapshot_i_2_n_0;
  wire [3:0]capture_snapshot_reg;
  wire capture_snapshot_reg_0;
  wire [31:0]data11;
  wire [10:0]data5;
  wire [10:0]data6;
  wire [9:0]data7;
  wire [9:0]data8;
  wire [10:0]data9;
  wire [0:0]out;
  wire pixel_clk;
  wire pixel_result_valid;
  wire req_axi16_out;
  wire req_axi_i_1__0_n_0;
  wire [0:0]req_axi_reg_0;
  wire req_axi_reg_1;
  wire req_axi_reg_n_0;
  (* async_reg = "true" *) (* shreg_extract = "no" *) wire [1:0]req_sync_pixel;
  wire s00_axi_aclk;
  wire [0:0]s00_axi_wdata;
  wire [0:0]s00_axi_wstrb;
  wire \snapshot_axi_reg[96]_0 ;
  wire \snapshot_axi_reg_n_0_[0] ;
  wire \snapshot_axi_reg_n_0_[1] ;
  wire \snapshot_axi_reg_n_0_[2] ;
  wire \snapshot_axi_reg_n_0_[3] ;
  wire \snapshot_axi_reg_n_0_[4] ;
  wire \snapshot_axi_reg_n_0_[5] ;
  wire \snapshot_axi_reg_n_0_[63] ;
  wire \snapshot_axi_reg_n_0_[64] ;
  wire \snapshot_axi_reg_n_0_[6] ;
  wire \snapshot_axi_reg_n_0_[7] ;
  wire \snapshot_axi_reg_n_0_[8] ;
  wire \snapshot_axi_reg_n_0_[9] ;
  wire [96:0]snapshot_hold_pixel;
  wire snapshot_hold_pixel_0;
  wire \snapshot_hold_pixel_reg[0]_0 ;
  wire [96:0]\snapshot_hold_pixel_reg[96]_0 ;
  wire snapshot_valid;

  LUT3 #(
    .INIT(8'hE0)) 
    ack_pixel_i_1__0
       (.I0(ack_pixel_reg_n_0),
        .I1(pixel_result_valid),
        .I2(req_sync_pixel[1]),
        .O(ack_pixel_i_1__0_n_0));
  FDCE ack_pixel_reg
       (.C(pixel_clk),
        .CE(1'b1),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(ack_pixel_i_1__0_n_0),
        .Q(ack_pixel_reg_n_0));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  (* SHREG_EXTRACT = "no" *) 
  FDCE \ack_sync_axi_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(ack_pixel_reg_n_0),
        .Q(ack_sync_axi[0]));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  (* SHREG_EXTRACT = "no" *) 
  FDCE \ack_sync_axi_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(ack_sync_axi[0]),
        .Q(ack_sync_axi[1]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[0]_i_1 
       (.I0(\axi_rdata[0]_i_2_n_0 ),
        .I1(Q[3]),
        .I2(\axi_rdata[0]_i_3_n_0 ),
        .I3(Q[2]),
        .I4(\axi_rdata[0]_i_4_n_0 ),
        .O(D[0]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[0]_i_2 
       (.I0(data11[0]),
        .I1(\snapshot_axi_reg_n_0_[0] ),
        .I2(Q[1]),
        .I3(data9[0]),
        .I4(Q[0]),
        .I5(data8[0]),
        .O(\axi_rdata[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[0]_i_3 
       (.I0(data7[0]),
        .I1(data6[0]),
        .I2(Q[1]),
        .I3(data5[0]),
        .I4(Q[0]),
        .I5(\axi_rdata_reg[0] [3]),
        .O(\axi_rdata[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[0]_i_4 
       (.I0(\axi_rdata_reg[0] [11]),
        .I1(\axi_rdata_reg[0] [15]),
        .I2(Q[1]),
        .I3(\snapshot_axi_reg_n_0_[64] ),
        .I4(Q[0]),
        .I5(\axi_rdata_reg[0] [20]),
        .O(\axi_rdata[0]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \axi_rdata[10]_i_1 
       (.I0(\axi_rdata[10]_i_2_n_0 ),
        .I1(Q[3]),
        .I2(\axi_rdata[10]_i_3_n_0 ),
        .I3(Q[2]),
        .I4(\axi_rdata_reg[10] ),
        .O(D[10]));
  LUT5 #(
    .INIT(32'h0000C808)) 
    \axi_rdata[10]_i_2 
       (.I0(data9[10]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(data11[10]),
        .I4(Q[2]),
        .O(\axi_rdata[10]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[10]_i_3 
       (.I0(data6[10]),
        .I1(Q[1]),
        .I2(data5[10]),
        .I3(Q[0]),
        .I4(\axi_rdata_reg[0] [2]),
        .O(\axi_rdata[10]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0080FFFF00800000)) 
    \axi_rdata[11]_i_1 
       (.I0(Q[0]),
        .I1(data11[11]),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(\axi_rdata_reg[11] ),
        .O(D[11]));
  LUT6 #(
    .INIT(64'h0080FFFF00800000)) 
    \axi_rdata[12]_i_1 
       (.I0(Q[0]),
        .I1(data11[12]),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(\axi_rdata_reg[12] ),
        .O(D[12]));
  LUT6 #(
    .INIT(64'h0080FFFF00800000)) 
    \axi_rdata[13]_i_1 
       (.I0(Q[0]),
        .I1(data11[13]),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(\axi_rdata_reg[13] ),
        .O(D[13]));
  LUT6 #(
    .INIT(64'h0080FFFF00800000)) 
    \axi_rdata[14]_i_1 
       (.I0(Q[0]),
        .I1(data11[14]),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(\axi_rdata_reg[14] ),
        .O(D[14]));
  LUT6 #(
    .INIT(64'h0080FFFF00800000)) 
    \axi_rdata[15]_i_1 
       (.I0(Q[0]),
        .I1(data11[15]),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(\axi_rdata_reg[15] ),
        .O(D[15]));
  LUT5 #(
    .INIT(32'h20000000)) 
    \axi_rdata[16]_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(data11[16]),
        .I4(Q[0]),
        .O(D[16]));
  LUT5 #(
    .INIT(32'h20000000)) 
    \axi_rdata[17]_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(data11[17]),
        .I4(Q[0]),
        .O(D[17]));
  LUT5 #(
    .INIT(32'h20000000)) 
    \axi_rdata[18]_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(data11[18]),
        .I4(Q[0]),
        .O(D[18]));
  LUT5 #(
    .INIT(32'h20000000)) 
    \axi_rdata[19]_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(data11[19]),
        .I4(Q[0]),
        .O(D[19]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[1]_i_1 
       (.I0(\axi_rdata[1]_i_2_n_0 ),
        .I1(Q[3]),
        .I2(\axi_rdata[1]_i_3_n_0 ),
        .I3(Q[2]),
        .I4(\axi_rdata[1]_i_4_n_0 ),
        .O(D[1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[1]_i_2 
       (.I0(data11[1]),
        .I1(\snapshot_axi_reg_n_0_[1] ),
        .I2(Q[1]),
        .I3(data9[1]),
        .I4(Q[0]),
        .I5(data8[1]),
        .O(\axi_rdata[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[1]_i_3 
       (.I0(data7[1]),
        .I1(data6[1]),
        .I2(Q[1]),
        .I3(data5[1]),
        .I4(Q[0]),
        .I5(\axi_rdata_reg[0] [4]),
        .O(\axi_rdata[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[1]_i_4 
       (.I0(\axi_rdata_reg[0] [12]),
        .I1(\axi_rdata_reg[0] [16]),
        .I2(Q[1]),
        .I3(\snapshot_axi_reg_n_0_[63] ),
        .I4(Q[0]),
        .I5(\axi_rdata_reg[0] [19]),
        .O(\axi_rdata[1]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h20000000)) 
    \axi_rdata[20]_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(data11[20]),
        .I4(Q[0]),
        .O(D[20]));
  LUT5 #(
    .INIT(32'h20000000)) 
    \axi_rdata[21]_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(data11[21]),
        .I4(Q[0]),
        .O(D[21]));
  LUT5 #(
    .INIT(32'h20000000)) 
    \axi_rdata[22]_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(data11[22]),
        .I4(Q[0]),
        .O(D[22]));
  LUT5 #(
    .INIT(32'h20000000)) 
    \axi_rdata[23]_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(data11[23]),
        .I4(Q[0]),
        .O(D[23]));
  LUT5 #(
    .INIT(32'h20000000)) 
    \axi_rdata[24]_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(data11[24]),
        .I4(Q[0]),
        .O(D[24]));
  LUT5 #(
    .INIT(32'h20000000)) 
    \axi_rdata[25]_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(data11[25]),
        .I4(Q[0]),
        .O(D[25]));
  LUT5 #(
    .INIT(32'h20000000)) 
    \axi_rdata[26]_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(data11[26]),
        .I4(Q[0]),
        .O(D[26]));
  LUT5 #(
    .INIT(32'h20000000)) 
    \axi_rdata[27]_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(data11[27]),
        .I4(Q[0]),
        .O(D[27]));
  LUT5 #(
    .INIT(32'h20000000)) 
    \axi_rdata[28]_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(data11[28]),
        .I4(Q[0]),
        .O(D[28]));
  LUT5 #(
    .INIT(32'h20000000)) 
    \axi_rdata[29]_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(data11[29]),
        .I4(Q[0]),
        .O(D[29]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[2]_i_1 
       (.I0(\axi_rdata[2]_i_2_n_0 ),
        .I1(Q[3]),
        .I2(\axi_rdata[2]_i_3_n_0 ),
        .I3(Q[2]),
        .I4(\axi_rdata_reg[2] ),
        .O(D[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[2]_i_2 
       (.I0(data11[2]),
        .I1(\snapshot_axi_reg_n_0_[2] ),
        .I2(Q[1]),
        .I3(data9[2]),
        .I4(Q[0]),
        .I5(data8[2]),
        .O(\axi_rdata[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[2]_i_3 
       (.I0(data7[2]),
        .I1(data6[2]),
        .I2(Q[1]),
        .I3(data5[2]),
        .I4(Q[0]),
        .I5(\axi_rdata_reg[0] [5]),
        .O(\axi_rdata[2]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h20000000)) 
    \axi_rdata[30]_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(data11[30]),
        .I4(Q[0]),
        .O(D[30]));
  LUT5 #(
    .INIT(32'h20000000)) 
    \axi_rdata[31]_i_2 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(data11[31]),
        .I4(Q[0]),
        .O(D[31]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[3]_i_1 
       (.I0(\axi_rdata[3]_i_2_n_0 ),
        .I1(Q[3]),
        .I2(\axi_rdata[3]_i_3_n_0 ),
        .I3(Q[2]),
        .I4(\axi_rdata[3]_i_4_n_0 ),
        .O(D[3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[3]_i_2 
       (.I0(data11[3]),
        .I1(\snapshot_axi_reg_n_0_[3] ),
        .I2(Q[1]),
        .I3(data9[3]),
        .I4(Q[0]),
        .I5(data8[3]),
        .O(\axi_rdata[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[3]_i_3 
       (.I0(data7[3]),
        .I1(data6[3]),
        .I2(Q[1]),
        .I3(data5[3]),
        .I4(Q[0]),
        .I5(\axi_rdata_reg[0] [6]),
        .O(\axi_rdata[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFC0AFC0AFC0A0C0)) 
    \axi_rdata[3]_i_4 
       (.I0(\axi_rdata_reg[0] [13]),
        .I1(\axi_rdata_reg[0] [17]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(ack_sync_axi[1]),
        .I5(req_axi_reg_n_0),
        .O(\axi_rdata[3]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[4]_i_1 
       (.I0(\axi_rdata[4]_i_2_n_0 ),
        .I1(Q[3]),
        .I2(\axi_rdata[4]_i_3_n_0 ),
        .I3(Q[2]),
        .I4(\axi_rdata[4]_i_4_n_0 ),
        .O(D[4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[4]_i_2 
       (.I0(data11[4]),
        .I1(\snapshot_axi_reg_n_0_[4] ),
        .I2(Q[1]),
        .I3(data9[4]),
        .I4(Q[0]),
        .I5(data8[4]),
        .O(\axi_rdata[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[4]_i_3 
       (.I0(data7[4]),
        .I1(data6[4]),
        .I2(Q[1]),
        .I3(data5[4]),
        .I4(Q[0]),
        .I5(\axi_rdata_reg[0] [7]),
        .O(\axi_rdata[4]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[4]_i_4 
       (.I0(\axi_rdata_reg[0] [14]),
        .I1(\axi_rdata_reg[0] [18]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(snapshot_valid),
        .O(\axi_rdata[4]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[5]_i_1 
       (.I0(\axi_rdata[5]_i_2_n_0 ),
        .I1(Q[3]),
        .I2(\axi_rdata[5]_i_3_n_0 ),
        .I3(Q[2]),
        .I4(\axi_rdata_reg[5] ),
        .O(D[5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[5]_i_2 
       (.I0(data11[5]),
        .I1(\snapshot_axi_reg_n_0_[5] ),
        .I2(Q[1]),
        .I3(data9[5]),
        .I4(Q[0]),
        .I5(data8[5]),
        .O(\axi_rdata[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[5]_i_3 
       (.I0(data7[5]),
        .I1(data6[5]),
        .I2(Q[1]),
        .I3(data5[5]),
        .I4(Q[0]),
        .I5(\axi_rdata_reg[0] [8]),
        .O(\axi_rdata[5]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[6]_i_1 
       (.I0(\axi_rdata[6]_i_2_n_0 ),
        .I1(Q[3]),
        .I2(\axi_rdata[6]_i_3_n_0 ),
        .I3(Q[2]),
        .I4(\axi_rdata_reg[6] ),
        .O(D[6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[6]_i_2 
       (.I0(data11[6]),
        .I1(\snapshot_axi_reg_n_0_[6] ),
        .I2(Q[1]),
        .I3(data9[6]),
        .I4(Q[0]),
        .I5(data8[6]),
        .O(\axi_rdata[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[6]_i_3 
       (.I0(data7[6]),
        .I1(data6[6]),
        .I2(Q[1]),
        .I3(data5[6]),
        .I4(Q[0]),
        .I5(\axi_rdata_reg[0] [9]),
        .O(\axi_rdata[6]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[7]_i_1 
       (.I0(\axi_rdata[7]_i_2_n_0 ),
        .I1(Q[3]),
        .I2(\axi_rdata[7]_i_3_n_0 ),
        .I3(Q[2]),
        .I4(\axi_rdata_reg[7] ),
        .O(D[7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[7]_i_2 
       (.I0(data11[7]),
        .I1(\snapshot_axi_reg_n_0_[7] ),
        .I2(Q[1]),
        .I3(data9[7]),
        .I4(Q[0]),
        .I5(data8[7]),
        .O(\axi_rdata[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[7]_i_3 
       (.I0(data7[7]),
        .I1(data6[7]),
        .I2(Q[1]),
        .I3(data5[7]),
        .I4(Q[0]),
        .I5(\axi_rdata_reg[0] [10]),
        .O(\axi_rdata[7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[8]_i_1 
       (.I0(\axi_rdata[8]_i_2_n_0 ),
        .I1(Q[3]),
        .I2(\axi_rdata[8]_i_3_n_0 ),
        .I3(Q[2]),
        .I4(\axi_rdata_reg[8] ),
        .O(D[8]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[8]_i_2 
       (.I0(data11[8]),
        .I1(\snapshot_axi_reg_n_0_[8] ),
        .I2(Q[1]),
        .I3(data9[8]),
        .I4(Q[0]),
        .I5(data8[8]),
        .O(\axi_rdata[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[8]_i_3 
       (.I0(data7[8]),
        .I1(data6[8]),
        .I2(Q[1]),
        .I3(data5[8]),
        .I4(Q[0]),
        .I5(\axi_rdata_reg[0] [0]),
        .O(\axi_rdata[8]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[9]_i_1 
       (.I0(\axi_rdata[9]_i_2_n_0 ),
        .I1(Q[3]),
        .I2(\axi_rdata[9]_i_3_n_0 ),
        .I3(Q[2]),
        .I4(\axi_rdata_reg[9] ),
        .O(D[9]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[9]_i_2 
       (.I0(data11[9]),
        .I1(\snapshot_axi_reg_n_0_[9] ),
        .I2(Q[1]),
        .I3(data9[9]),
        .I4(Q[0]),
        .I5(data8[9]),
        .O(\axi_rdata[9]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[9]_i_3 
       (.I0(data7[9]),
        .I1(data6[9]),
        .I2(Q[1]),
        .I3(data5[9]),
        .I4(Q[0]),
        .I5(\axi_rdata_reg[0] [1]),
        .O(\axi_rdata[9]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000002000)) 
    capture_snapshot_i_1
       (.I0(capture_snapshot_reg[3]),
        .I1(capture_snapshot_reg[0]),
        .I2(capture_snapshot_i_2_n_0),
        .I3(capture_snapshot_reg[2]),
        .I4(capture_snapshot_reg[1]),
        .I5(capture_snapshot_reg_0),
        .O(\axi_awaddr_reg[5] ));
  LUT6 #(
    .INIT(64'h0200000000000000)) 
    capture_snapshot_i_2
       (.I0(s00_axi_wdata),
        .I1(req_axi_reg_n_0),
        .I2(ack_sync_axi[1]),
        .I3(s00_axi_wstrb),
        .I4(out),
        .I5(req_axi_reg_0),
        .O(capture_snapshot_i_2_n_0));
  LUT5 #(
    .INIT(32'h32222222)) 
    req_axi_i_1__0
       (.I0(req_axi_reg_n_0),
        .I1(ack_sync_axi[1]),
        .I2(req_axi_reg_0),
        .I3(out),
        .I4(req_axi_reg_1),
        .O(req_axi_i_1__0_n_0));
  FDCE req_axi_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(req_axi_i_1__0_n_0),
        .Q(req_axi_reg_n_0));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  (* SHREG_EXTRACT = "no" *) 
  FDCE \req_sync_pixel_reg[0] 
       (.C(pixel_clk),
        .CE(1'b1),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(req_axi_reg_n_0),
        .Q(req_sync_pixel[0]));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  (* SHREG_EXTRACT = "no" *) 
  FDCE \req_sync_pixel_reg[1] 
       (.C(pixel_clk),
        .CE(1'b1),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(req_sync_pixel[0]),
        .Q(req_sync_pixel[1]));
  LUT2 #(
    .INIT(4'h8)) 
    \snapshot_axi[96]_i_1 
       (.I0(req_axi_reg_n_0),
        .I1(ack_sync_axi[1]),
        .O(req_axi16_out));
  FDCE \snapshot_axi_reg[0] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[0]),
        .Q(\snapshot_axi_reg_n_0_[0] ));
  FDCE \snapshot_axi_reg[10] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[10]),
        .Q(data9[0]));
  FDCE \snapshot_axi_reg[11] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[11]),
        .Q(data9[1]));
  FDCE \snapshot_axi_reg[12] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[12]),
        .Q(data9[2]));
  FDCE \snapshot_axi_reg[13] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[13]),
        .Q(data9[3]));
  FDCE \snapshot_axi_reg[14] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[14]),
        .Q(data9[4]));
  FDCE \snapshot_axi_reg[15] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[15]),
        .Q(data9[5]));
  FDCE \snapshot_axi_reg[16] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[16]),
        .Q(data9[6]));
  FDCE \snapshot_axi_reg[17] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[17]),
        .Q(data9[7]));
  FDCE \snapshot_axi_reg[18] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[18]),
        .Q(data9[8]));
  FDCE \snapshot_axi_reg[19] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[19]),
        .Q(data9[9]));
  FDCE \snapshot_axi_reg[1] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[1]),
        .Q(\snapshot_axi_reg_n_0_[1] ));
  FDCE \snapshot_axi_reg[20] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[20]),
        .Q(data9[10]));
  FDCE \snapshot_axi_reg[21] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[21]),
        .Q(data8[0]));
  FDCE \snapshot_axi_reg[22] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[22]),
        .Q(data8[1]));
  FDCE \snapshot_axi_reg[23] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[23]),
        .Q(data8[2]));
  FDCE \snapshot_axi_reg[24] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[24]),
        .Q(data8[3]));
  FDCE \snapshot_axi_reg[25] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[25]),
        .Q(data8[4]));
  FDCE \snapshot_axi_reg[26] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[26]),
        .Q(data8[5]));
  FDCE \snapshot_axi_reg[27] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[27]),
        .Q(data8[6]));
  FDCE \snapshot_axi_reg[28] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[28]),
        .Q(data8[7]));
  FDCE \snapshot_axi_reg[29] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[29]),
        .Q(data8[8]));
  FDCE \snapshot_axi_reg[2] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[2]),
        .Q(\snapshot_axi_reg_n_0_[2] ));
  FDCE \snapshot_axi_reg[30] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[30]),
        .Q(data8[9]));
  FDCE \snapshot_axi_reg[31] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[31]),
        .Q(data7[0]));
  FDCE \snapshot_axi_reg[32] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[32]),
        .Q(data7[1]));
  FDCE \snapshot_axi_reg[33] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[33]),
        .Q(data7[2]));
  FDCE \snapshot_axi_reg[34] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[34]),
        .Q(data7[3]));
  FDCE \snapshot_axi_reg[35] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[35]),
        .Q(data7[4]));
  FDCE \snapshot_axi_reg[36] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[36]),
        .Q(data7[5]));
  FDCE \snapshot_axi_reg[37] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[37]),
        .Q(data7[6]));
  FDCE \snapshot_axi_reg[38] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[38]),
        .Q(data7[7]));
  FDCE \snapshot_axi_reg[39] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[39]),
        .Q(data7[8]));
  FDCE \snapshot_axi_reg[3] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[3]),
        .Q(\snapshot_axi_reg_n_0_[3] ));
  FDCE \snapshot_axi_reg[40] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[40]),
        .Q(data7[9]));
  FDCE \snapshot_axi_reg[41] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[41]),
        .Q(data6[0]));
  FDCE \snapshot_axi_reg[42] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[42]),
        .Q(data6[1]));
  FDCE \snapshot_axi_reg[43] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[43]),
        .Q(data6[2]));
  FDCE \snapshot_axi_reg[44] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[44]),
        .Q(data6[3]));
  FDCE \snapshot_axi_reg[45] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[45]),
        .Q(data6[4]));
  FDCE \snapshot_axi_reg[46] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[46]),
        .Q(data6[5]));
  FDCE \snapshot_axi_reg[47] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[47]),
        .Q(data6[6]));
  FDCE \snapshot_axi_reg[48] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[48]),
        .Q(data6[7]));
  FDCE \snapshot_axi_reg[49] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[49]),
        .Q(data6[8]));
  FDCE \snapshot_axi_reg[4] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[4]),
        .Q(\snapshot_axi_reg_n_0_[4] ));
  FDCE \snapshot_axi_reg[50] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[50]),
        .Q(data6[9]));
  FDCE \snapshot_axi_reg[51] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[51]),
        .Q(data6[10]));
  FDCE \snapshot_axi_reg[52] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[52]),
        .Q(data5[0]));
  FDCE \snapshot_axi_reg[53] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[53]),
        .Q(data5[1]));
  FDCE \snapshot_axi_reg[54] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[54]),
        .Q(data5[2]));
  FDCE \snapshot_axi_reg[55] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[55]),
        .Q(data5[3]));
  FDCE \snapshot_axi_reg[56] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[56]),
        .Q(data5[4]));
  FDCE \snapshot_axi_reg[57] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[57]),
        .Q(data5[5]));
  FDCE \snapshot_axi_reg[58] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[58]),
        .Q(data5[6]));
  FDCE \snapshot_axi_reg[59] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[59]),
        .Q(data5[7]));
  FDCE \snapshot_axi_reg[5] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[5]),
        .Q(\snapshot_axi_reg_n_0_[5] ));
  FDCE \snapshot_axi_reg[60] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[60]),
        .Q(data5[8]));
  FDCE \snapshot_axi_reg[61] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[61]),
        .Q(data5[9]));
  FDCE \snapshot_axi_reg[62] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[62]),
        .Q(data5[10]));
  FDCE \snapshot_axi_reg[63] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[63]),
        .Q(\snapshot_axi_reg_n_0_[63] ));
  FDCE \snapshot_axi_reg[64] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[64]),
        .Q(\snapshot_axi_reg_n_0_[64] ));
  FDCE \snapshot_axi_reg[65] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[65]),
        .Q(data11[0]));
  FDCE \snapshot_axi_reg[66] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[66]),
        .Q(data11[1]));
  FDCE \snapshot_axi_reg[67] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[67]),
        .Q(data11[2]));
  FDCE \snapshot_axi_reg[68] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[68]),
        .Q(data11[3]));
  FDCE \snapshot_axi_reg[69] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[69]),
        .Q(data11[4]));
  FDCE \snapshot_axi_reg[6] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[6]),
        .Q(\snapshot_axi_reg_n_0_[6] ));
  FDCE \snapshot_axi_reg[70] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[70]),
        .Q(data11[5]));
  FDCE \snapshot_axi_reg[71] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[71]),
        .Q(data11[6]));
  FDCE \snapshot_axi_reg[72] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[72]),
        .Q(data11[7]));
  FDCE \snapshot_axi_reg[73] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[73]),
        .Q(data11[8]));
  FDCE \snapshot_axi_reg[74] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[74]),
        .Q(data11[9]));
  FDCE \snapshot_axi_reg[75] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[75]),
        .Q(data11[10]));
  FDCE \snapshot_axi_reg[76] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[76]),
        .Q(data11[11]));
  FDCE \snapshot_axi_reg[77] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[77]),
        .Q(data11[12]));
  FDCE \snapshot_axi_reg[78] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[78]),
        .Q(data11[13]));
  FDCE \snapshot_axi_reg[79] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[79]),
        .Q(data11[14]));
  FDCE \snapshot_axi_reg[7] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[7]),
        .Q(\snapshot_axi_reg_n_0_[7] ));
  FDCE \snapshot_axi_reg[80] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[80]),
        .Q(data11[15]));
  FDCE \snapshot_axi_reg[81] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[81]),
        .Q(data11[16]));
  FDCE \snapshot_axi_reg[82] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[82]),
        .Q(data11[17]));
  FDCE \snapshot_axi_reg[83] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[83]),
        .Q(data11[18]));
  FDCE \snapshot_axi_reg[84] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[84]),
        .Q(data11[19]));
  FDCE \snapshot_axi_reg[85] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[85]),
        .Q(data11[20]));
  FDCE \snapshot_axi_reg[86] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[86]),
        .Q(data11[21]));
  FDCE \snapshot_axi_reg[87] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[87]),
        .Q(data11[22]));
  FDCE \snapshot_axi_reg[88] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[88]),
        .Q(data11[23]));
  FDCE \snapshot_axi_reg[89] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[89]),
        .Q(data11[24]));
  FDCE \snapshot_axi_reg[8] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[8]),
        .Q(\snapshot_axi_reg_n_0_[8] ));
  FDCE \snapshot_axi_reg[90] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[90]),
        .Q(data11[25]));
  FDCE \snapshot_axi_reg[91] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[91]),
        .Q(data11[26]));
  FDCE \snapshot_axi_reg[92] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[92]),
        .Q(data11[27]));
  FDCE \snapshot_axi_reg[93] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[93]),
        .Q(data11[28]));
  FDCE \snapshot_axi_reg[94] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[94]),
        .Q(data11[29]));
  FDCE \snapshot_axi_reg[95] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[95]),
        .Q(data11[30]));
  FDCE \snapshot_axi_reg[96] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[96]),
        .Q(data11[31]));
  FDCE \snapshot_axi_reg[9] 
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(snapshot_hold_pixel[9]),
        .Q(\snapshot_axi_reg_n_0_[9] ));
  LUT3 #(
    .INIT(8'h20)) 
    \snapshot_hold_pixel[96]_i_1 
       (.I0(req_sync_pixel[1]),
        .I1(ack_pixel_reg_n_0),
        .I2(pixel_result_valid),
        .O(snapshot_hold_pixel_0));
  FDCE \snapshot_hold_pixel_reg[0] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [0]),
        .Q(snapshot_hold_pixel[0]));
  FDCE \snapshot_hold_pixel_reg[10] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [10]),
        .Q(snapshot_hold_pixel[10]));
  FDCE \snapshot_hold_pixel_reg[11] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [11]),
        .Q(snapshot_hold_pixel[11]));
  FDCE \snapshot_hold_pixel_reg[12] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [12]),
        .Q(snapshot_hold_pixel[12]));
  FDCE \snapshot_hold_pixel_reg[13] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [13]),
        .Q(snapshot_hold_pixel[13]));
  FDCE \snapshot_hold_pixel_reg[14] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [14]),
        .Q(snapshot_hold_pixel[14]));
  FDCE \snapshot_hold_pixel_reg[15] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [15]),
        .Q(snapshot_hold_pixel[15]));
  FDCE \snapshot_hold_pixel_reg[16] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [16]),
        .Q(snapshot_hold_pixel[16]));
  FDCE \snapshot_hold_pixel_reg[17] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [17]),
        .Q(snapshot_hold_pixel[17]));
  FDCE \snapshot_hold_pixel_reg[18] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [18]),
        .Q(snapshot_hold_pixel[18]));
  FDCE \snapshot_hold_pixel_reg[19] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [19]),
        .Q(snapshot_hold_pixel[19]));
  FDCE \snapshot_hold_pixel_reg[1] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [1]),
        .Q(snapshot_hold_pixel[1]));
  FDCE \snapshot_hold_pixel_reg[20] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [20]),
        .Q(snapshot_hold_pixel[20]));
  FDCE \snapshot_hold_pixel_reg[21] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [21]),
        .Q(snapshot_hold_pixel[21]));
  FDCE \snapshot_hold_pixel_reg[22] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [22]),
        .Q(snapshot_hold_pixel[22]));
  FDCE \snapshot_hold_pixel_reg[23] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [23]),
        .Q(snapshot_hold_pixel[23]));
  FDCE \snapshot_hold_pixel_reg[24] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [24]),
        .Q(snapshot_hold_pixel[24]));
  FDCE \snapshot_hold_pixel_reg[25] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [25]),
        .Q(snapshot_hold_pixel[25]));
  FDCE \snapshot_hold_pixel_reg[26] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [26]),
        .Q(snapshot_hold_pixel[26]));
  FDCE \snapshot_hold_pixel_reg[27] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [27]),
        .Q(snapshot_hold_pixel[27]));
  FDCE \snapshot_hold_pixel_reg[28] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [28]),
        .Q(snapshot_hold_pixel[28]));
  FDCE \snapshot_hold_pixel_reg[29] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [29]),
        .Q(snapshot_hold_pixel[29]));
  FDCE \snapshot_hold_pixel_reg[2] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [2]),
        .Q(snapshot_hold_pixel[2]));
  FDCE \snapshot_hold_pixel_reg[30] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [30]),
        .Q(snapshot_hold_pixel[30]));
  FDCE \snapshot_hold_pixel_reg[31] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [31]),
        .Q(snapshot_hold_pixel[31]));
  FDCE \snapshot_hold_pixel_reg[32] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [32]),
        .Q(snapshot_hold_pixel[32]));
  FDCE \snapshot_hold_pixel_reg[33] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [33]),
        .Q(snapshot_hold_pixel[33]));
  FDCE \snapshot_hold_pixel_reg[34] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [34]),
        .Q(snapshot_hold_pixel[34]));
  FDCE \snapshot_hold_pixel_reg[35] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [35]),
        .Q(snapshot_hold_pixel[35]));
  FDCE \snapshot_hold_pixel_reg[36] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [36]),
        .Q(snapshot_hold_pixel[36]));
  FDCE \snapshot_hold_pixel_reg[37] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [37]),
        .Q(snapshot_hold_pixel[37]));
  FDCE \snapshot_hold_pixel_reg[38] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [38]),
        .Q(snapshot_hold_pixel[38]));
  FDCE \snapshot_hold_pixel_reg[39] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [39]),
        .Q(snapshot_hold_pixel[39]));
  FDCE \snapshot_hold_pixel_reg[3] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [3]),
        .Q(snapshot_hold_pixel[3]));
  FDCE \snapshot_hold_pixel_reg[40] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [40]),
        .Q(snapshot_hold_pixel[40]));
  FDCE \snapshot_hold_pixel_reg[41] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [41]),
        .Q(snapshot_hold_pixel[41]));
  FDCE \snapshot_hold_pixel_reg[42] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [42]),
        .Q(snapshot_hold_pixel[42]));
  FDCE \snapshot_hold_pixel_reg[43] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [43]),
        .Q(snapshot_hold_pixel[43]));
  FDCE \snapshot_hold_pixel_reg[44] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [44]),
        .Q(snapshot_hold_pixel[44]));
  FDCE \snapshot_hold_pixel_reg[45] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [45]),
        .Q(snapshot_hold_pixel[45]));
  FDCE \snapshot_hold_pixel_reg[46] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [46]),
        .Q(snapshot_hold_pixel[46]));
  FDCE \snapshot_hold_pixel_reg[47] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [47]),
        .Q(snapshot_hold_pixel[47]));
  FDCE \snapshot_hold_pixel_reg[48] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [48]),
        .Q(snapshot_hold_pixel[48]));
  FDCE \snapshot_hold_pixel_reg[49] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [49]),
        .Q(snapshot_hold_pixel[49]));
  FDCE \snapshot_hold_pixel_reg[4] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [4]),
        .Q(snapshot_hold_pixel[4]));
  FDCE \snapshot_hold_pixel_reg[50] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [50]),
        .Q(snapshot_hold_pixel[50]));
  FDCE \snapshot_hold_pixel_reg[51] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [51]),
        .Q(snapshot_hold_pixel[51]));
  FDCE \snapshot_hold_pixel_reg[52] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [52]),
        .Q(snapshot_hold_pixel[52]));
  FDCE \snapshot_hold_pixel_reg[53] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [53]),
        .Q(snapshot_hold_pixel[53]));
  FDCE \snapshot_hold_pixel_reg[54] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [54]),
        .Q(snapshot_hold_pixel[54]));
  FDCE \snapshot_hold_pixel_reg[55] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [55]),
        .Q(snapshot_hold_pixel[55]));
  FDCE \snapshot_hold_pixel_reg[56] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [56]),
        .Q(snapshot_hold_pixel[56]));
  FDCE \snapshot_hold_pixel_reg[57] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [57]),
        .Q(snapshot_hold_pixel[57]));
  FDCE \snapshot_hold_pixel_reg[58] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [58]),
        .Q(snapshot_hold_pixel[58]));
  FDCE \snapshot_hold_pixel_reg[59] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [59]),
        .Q(snapshot_hold_pixel[59]));
  FDCE \snapshot_hold_pixel_reg[5] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [5]),
        .Q(snapshot_hold_pixel[5]));
  FDCE \snapshot_hold_pixel_reg[60] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [60]),
        .Q(snapshot_hold_pixel[60]));
  FDCE \snapshot_hold_pixel_reg[61] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [61]),
        .Q(snapshot_hold_pixel[61]));
  FDCE \snapshot_hold_pixel_reg[62] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [62]),
        .Q(snapshot_hold_pixel[62]));
  FDCE \snapshot_hold_pixel_reg[63] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [63]),
        .Q(snapshot_hold_pixel[63]));
  FDCE \snapshot_hold_pixel_reg[64] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [64]),
        .Q(snapshot_hold_pixel[64]));
  FDCE \snapshot_hold_pixel_reg[65] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [65]),
        .Q(snapshot_hold_pixel[65]));
  FDCE \snapshot_hold_pixel_reg[66] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [66]),
        .Q(snapshot_hold_pixel[66]));
  FDCE \snapshot_hold_pixel_reg[67] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [67]),
        .Q(snapshot_hold_pixel[67]));
  FDCE \snapshot_hold_pixel_reg[68] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [68]),
        .Q(snapshot_hold_pixel[68]));
  FDCE \snapshot_hold_pixel_reg[69] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [69]),
        .Q(snapshot_hold_pixel[69]));
  FDCE \snapshot_hold_pixel_reg[6] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [6]),
        .Q(snapshot_hold_pixel[6]));
  FDCE \snapshot_hold_pixel_reg[70] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [70]),
        .Q(snapshot_hold_pixel[70]));
  FDCE \snapshot_hold_pixel_reg[71] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [71]),
        .Q(snapshot_hold_pixel[71]));
  FDCE \snapshot_hold_pixel_reg[72] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [72]),
        .Q(snapshot_hold_pixel[72]));
  FDCE \snapshot_hold_pixel_reg[73] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [73]),
        .Q(snapshot_hold_pixel[73]));
  FDCE \snapshot_hold_pixel_reg[74] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [74]),
        .Q(snapshot_hold_pixel[74]));
  FDCE \snapshot_hold_pixel_reg[75] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [75]),
        .Q(snapshot_hold_pixel[75]));
  FDCE \snapshot_hold_pixel_reg[76] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [76]),
        .Q(snapshot_hold_pixel[76]));
  FDCE \snapshot_hold_pixel_reg[77] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [77]),
        .Q(snapshot_hold_pixel[77]));
  FDCE \snapshot_hold_pixel_reg[78] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [78]),
        .Q(snapshot_hold_pixel[78]));
  FDCE \snapshot_hold_pixel_reg[79] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [79]),
        .Q(snapshot_hold_pixel[79]));
  FDCE \snapshot_hold_pixel_reg[7] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [7]),
        .Q(snapshot_hold_pixel[7]));
  FDCE \snapshot_hold_pixel_reg[80] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [80]),
        .Q(snapshot_hold_pixel[80]));
  FDCE \snapshot_hold_pixel_reg[81] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [81]),
        .Q(snapshot_hold_pixel[81]));
  FDCE \snapshot_hold_pixel_reg[82] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [82]),
        .Q(snapshot_hold_pixel[82]));
  FDCE \snapshot_hold_pixel_reg[83] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [83]),
        .Q(snapshot_hold_pixel[83]));
  FDCE \snapshot_hold_pixel_reg[84] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [84]),
        .Q(snapshot_hold_pixel[84]));
  FDCE \snapshot_hold_pixel_reg[85] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [85]),
        .Q(snapshot_hold_pixel[85]));
  FDCE \snapshot_hold_pixel_reg[86] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [86]),
        .Q(snapshot_hold_pixel[86]));
  FDCE \snapshot_hold_pixel_reg[87] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [87]),
        .Q(snapshot_hold_pixel[87]));
  FDCE \snapshot_hold_pixel_reg[88] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [88]),
        .Q(snapshot_hold_pixel[88]));
  FDCE \snapshot_hold_pixel_reg[89] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [89]),
        .Q(snapshot_hold_pixel[89]));
  FDCE \snapshot_hold_pixel_reg[8] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [8]),
        .Q(snapshot_hold_pixel[8]));
  FDCE \snapshot_hold_pixel_reg[90] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [90]),
        .Q(snapshot_hold_pixel[90]));
  FDCE \snapshot_hold_pixel_reg[91] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [91]),
        .Q(snapshot_hold_pixel[91]));
  FDCE \snapshot_hold_pixel_reg[92] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [92]),
        .Q(snapshot_hold_pixel[92]));
  FDCE \snapshot_hold_pixel_reg[93] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [93]),
        .Q(snapshot_hold_pixel[93]));
  FDCE \snapshot_hold_pixel_reg[94] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [94]),
        .Q(snapshot_hold_pixel[94]));
  FDCE \snapshot_hold_pixel_reg[95] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [95]),
        .Q(snapshot_hold_pixel[95]));
  FDCE \snapshot_hold_pixel_reg[96] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [96]),
        .Q(snapshot_hold_pixel[96]));
  FDCE \snapshot_hold_pixel_reg[9] 
       (.C(pixel_clk),
        .CE(snapshot_hold_pixel_0),
        .CLR(\snapshot_hold_pixel_reg[0]_0 ),
        .D(\snapshot_hold_pixel_reg[96]_0 [9]),
        .Q(snapshot_hold_pixel[9]));
  FDCE snapshot_valid_reg
       (.C(s00_axi_aclk),
        .CE(req_axi16_out),
        .CLR(\snapshot_axi_reg[96]_0 ),
        .D(1'b1),
        .Q(snapshot_valid));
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
