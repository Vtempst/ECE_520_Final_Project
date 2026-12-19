// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Mon Dec  7 03:46:50 2026
// Host        : GilsLaptop running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/gilst/Documents/FPGAProject/object_tracker/object_tracker.gen/sources_1/bd/object_tracker_system/ip/object_tracker_system_pixel_reset_controll_0_0/object_tracker_system_pixel_reset_controll_0_0_sim_netlist.v
// Design      : object_tracker_system_pixel_reset_controll_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "object_tracker_system_pixel_reset_controll_0_0,pixel_reset_controller,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "pixel_reset_controller,Vivado 2023.1" *) 
(* NotValidForBitStream *)
module object_tracker_system_pixel_reset_controll_0_0
   (pixel_clk,
    sys_rst_n,
    pixel_clk_locked,
    pixel_rst_n);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 pixel_clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pixel_clk, ASSOCIATED_RESET pixel_rst_n, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN object_tracker_system_dvi2rgb_0_0_PixelClk, INSERT_VIP 0" *) input pixel_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 sys_rst_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME sys_rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input sys_rst_n;
  input pixel_clk_locked;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 pixel_rst_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pixel_rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) output pixel_rst_n;

  wire pixel_clk;
  wire pixel_clk_locked;
  wire pixel_rst_n;
  wire sys_rst_n;

  object_tracker_system_pixel_reset_controll_0_0_pixel_reset_controller inst
       (.pixel_clk(pixel_clk),
        .pixel_clk_locked(pixel_clk_locked),
        .pixel_rst_n(pixel_rst_n),
        .sys_rst_n(sys_rst_n));
endmodule

(* ORIG_REF_NAME = "pixel_reset_controller" *) 
module object_tracker_system_pixel_reset_controll_0_0_pixel_reset_controller
   (pixel_rst_n,
    sys_rst_n,
    pixel_clk_locked,
    pixel_clk);
  output pixel_rst_n;
  input sys_rst_n;
  input pixel_clk_locked;
  input pixel_clk;

  wire pixel_clk;
  wire pixel_clk_locked;
  (* async_reg = "true" *) (* shreg_extract = "no" *) wire [3:0]reset_sync;
  wire \reset_sync[3]_i_1_n_0 ;
  wire sys_rst_n;

  assign pixel_rst_n = reset_sync[3];
  LUT2 #(
    .INIT(4'h7)) 
    \reset_sync[3]_i_1 
       (.I0(sys_rst_n),
        .I1(pixel_clk_locked),
        .O(\reset_sync[3]_i_1_n_0 ));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  (* SHREG_EXTRACT = "no" *) 
  FDCE #(
    .INIT(1'b0)) 
    \reset_sync_reg[0] 
       (.C(pixel_clk),
        .CE(1'b1),
        .CLR(\reset_sync[3]_i_1_n_0 ),
        .D(1'b1),
        .Q(reset_sync[0]));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  (* SHREG_EXTRACT = "no" *) 
  FDCE #(
    .INIT(1'b0)) 
    \reset_sync_reg[1] 
       (.C(pixel_clk),
        .CE(1'b1),
        .CLR(\reset_sync[3]_i_1_n_0 ),
        .D(reset_sync[0]),
        .Q(reset_sync[1]));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  (* SHREG_EXTRACT = "no" *) 
  FDCE #(
    .INIT(1'b0)) 
    \reset_sync_reg[2] 
       (.C(pixel_clk),
        .CE(1'b1),
        .CLR(\reset_sync[3]_i_1_n_0 ),
        .D(reset_sync[1]),
        .Q(reset_sync[2]));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  (* SHREG_EXTRACT = "no" *) 
  FDCE #(
    .INIT(1'b0)) 
    \reset_sync_reg[3] 
       (.C(pixel_clk),
        .CE(1'b1),
        .CLR(\reset_sync[3]_i_1_n_0 ),
        .D(reset_sync[2]),
        .Q(reset_sync[3]));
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
