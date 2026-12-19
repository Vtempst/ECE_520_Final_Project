`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 02:22:31 AM
// Design Name: 
// Module Name: tb_object_tracker_system
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb_object_tracker_system();
parameter clk_period = 10;
parameter C_S_AXI_DATA_WIDTH = 32;
parameter C_S_AXI_ADDR_WIDTH = 6;

reg S_AXI_ACLK;
reg S_AXI_ARESETN;
reg [C_S_AXI_ADDR_WIDTH-1:0] S_AXI_AWADDR;
reg [2:0] S_AXI_AWPROT;
reg S_AXI_AWVALID;
wire S_AXI_AWREADY;
reg [C_S_AXI_DATA_WIDTH-1:0] S_AXI_WDATA;
reg [(C_S_AXI_DATA_WIDTH/8)-1:0] S_AXI_WSTRB;
reg S_AXI_WVALID;
wire S_AXI_WREADY;
wire [1:0] S_AXI_BRESP;
wire S_AXI_BVALID;
reg S_AXI_BREADY;
reg [C_S_AXI_ADDR_WIDTH-1:0] S_AXI_ARADDR;
reg [2:0] S_AXI_ARPROT;
reg S_AXI_ARVALID;
wire S_AXI_ARREADY;
wire [C_S_AXI_DATA_WIDTH-1:0] S_AXI_RDATA;
wire [1:0] S_AXI_RRESP;
wire S_AXI_RVALID;
reg S_AXI_RREADY;

integer error_count = 0;
integer check_count = 0;
integer apply_count = 0;
integer snapshot_count = 0;
reg previous_apply = 1'b0;
reg previous_snapshot = 1'b0;
reg [C_S_AXI_DATA_WIDTH-1:0] read_data;

reg  pixel_clk = 0;
reg  pixel_rst_n = 0;
reg  pixel_clk_locked_in = 0;
reg  vsync_pixel = 0;
reg  de_pixel = 0;
wire pixel_result_valid;
wire [3:0] x_min_small, x_max_small, x_center_small;
wire [3:0] y_min_small, y_max_small, y_center_small;
wire [10:0] x_min_pixel = {7'd0,x_min_small};
wire [10:0] x_max_pixel = {7'd0,x_max_small};
wire [10:0] x_center_pixel = {7'd0,x_center_small};
wire [9:0] y_min_pixel = {6'd0,y_min_small};
wire [9:0] y_max_pixel = {6'd0,y_max_small};
wire [9:0] y_center_pixel = {6'd0,y_center_small};
wire object_valid_pixel, center_valid_pixel;
wire [31:0] frame_count_pixel;
reg [23:0] rgb_in = 0;
reg hsync_in = 0;
wire [23:0] rgb_out;
wire de_out, vsync_out, hsync_out;
wire  tracker_en_pixel;
wire  overlay_en_pixel;
wire [7:0] r_min_pixel;
wire [7:0] r_max_pixel;
wire [7:0] g_min_pixel;
wire [7:0] g_max_pixel;
wire [7:0] b_min_pixel;
wire [7:0] b_max_pixel;
object_tracker_controller_v1_0 uut (
    .pixel_clk(pixel_clk),
    .pixel_rst_n(pixel_rst_n),
    .pixel_clk_locked_in(pixel_clk_locked_in),
    .vsync_pixel(vsync_pixel),
    .de_pixel(de_pixel),
    .pixel_result_valid(pixel_result_valid),
    .x_min_pixel(x_min_pixel),
    .x_max_pixel(x_max_pixel),
    .y_min_pixel(y_min_pixel),
    .y_max_pixel(y_max_pixel),
    .x_center_pixel(x_center_pixel),
    .y_center_pixel(y_center_pixel),
    .object_valid_pixel(object_valid_pixel),
    .center_valid_pixel(center_valid_pixel),
    .frame_count_pixel(frame_count_pixel),
    .tracker_en_pixel(tracker_en_pixel),
    .overlay_en_pixel(overlay_en_pixel),
    .r_min_pixel(r_min_pixel),
    .r_max_pixel(r_max_pixel),
    .g_min_pixel(g_min_pixel),
    .g_max_pixel(g_max_pixel),
    .b_min_pixel(b_min_pixel),
    .b_max_pixel(b_max_pixel),
    .s00_axi_aclk(S_AXI_ACLK),
    .s00_axi_aresetn(S_AXI_ARESETN),
    .s00_axi_awaddr(S_AXI_AWADDR),
    .s00_axi_awprot(S_AXI_AWPROT),
    .s00_axi_awvalid(S_AXI_AWVALID),
    .s00_axi_awready(S_AXI_AWREADY),
    .s00_axi_wdata(S_AXI_WDATA),
    .s00_axi_wstrb(S_AXI_WSTRB),
    .s00_axi_wvalid(S_AXI_WVALID),
    .s00_axi_wready(S_AXI_WREADY),
    .s00_axi_bresp(S_AXI_BRESP),
    .s00_axi_bvalid(S_AXI_BVALID),
    .s00_axi_bready(S_AXI_BREADY),
    .s00_axi_araddr(S_AXI_ARADDR),
    .s00_axi_arprot(S_AXI_ARPROT),
    .s00_axi_arvalid(S_AXI_ARVALID),
    .s00_axi_arready(S_AXI_ARREADY),
    .s00_axi_rdata(S_AXI_RDATA),
    .s00_axi_rresp(S_AXI_RRESP),
    .s00_axi_rvalid(S_AXI_RVALID),
    .s00_axi_rready(S_AXI_RREADY)
);

object_tracker_top #(.H_ACTIVE(16), .V_ACTIVE(12),
    .VSYNC_POLARITY(1'b1), .CROSSHAIR_SIZE(2)) tracker (
    .pixel_clk(pixel_clk), .rst_n(pixel_rst_n), .rgb_in(rgb_in),
    .de_in(de_pixel), .vsync_in(vsync_pixel), .hsync_in(hsync_in),
    .r_min(r_min_pixel), .r_max(r_max_pixel), .g_min(g_min_pixel),
    .g_max(g_max_pixel), .b_min(b_min_pixel), .b_max(b_max_pixel),
    .tracker_en(tracker_en_pixel), .overlay_en(overlay_en_pixel),
    .rgb_out(rgb_out), .de_out(de_out), .vsync_out(vsync_out), .hsync_out(hsync_out),
    .x_min(x_min_small), .x_max(x_max_small), .y_min(y_min_small), .y_max(y_max_small),
    .x_center(x_center_small), .y_center(y_center_small),
    .object_valid(object_valid_pixel), .center_valid(center_valid_pixel),
    .frame_count(frame_count_pixel), .pixel_result_valid(pixel_result_valid)
);

initial begin S_AXI_ACLK=0; forever #5 S_AXI_ACLK=~S_AXI_ACLK; end
always #6.734 pixel_clk=~pixel_clk;
initial begin #2000000; $error("Full system timeout"); $finish; end
task check;
    input [8*128-1:0] label_text;
    input condition;
    begin
        check_count = check_count + 1;
        if (condition !== 1'b1) begin
            $error("%0s Failed", label_text);
            error_count = error_count + 1;
        end
        else $display("%0s Passed", label_text);
    end
endtask

// Write address and data may arrive at different times.
// Each VALID is held until its own rising-edge handshake.
// delay_aw and delay_w are measured in AXI cycles from the first falling edge.
task axi_write_delayed;
    input [C_S_AXI_ADDR_WIDTH-1:0] addr;
    input [C_S_AXI_DATA_WIDTH-1:0] data;
    input [(C_S_AXI_DATA_WIDTH/8)-1:0] strb;
    input integer delay_aw;
    input integer delay_w;
    integer cycle;
    reg aw_done;
    reg w_done;
    begin
        @(negedge S_AXI_ACLK);
        S_AXI_AWADDR = addr;
        S_AXI_WDATA = data;
        S_AXI_WSTRB = strb;
        S_AXI_BREADY = 1'b1;
        aw_done = 1'b0;
        w_done = 1'b0;
        cycle = 0;
        while (!(aw_done && w_done)) begin
            S_AXI_AWVALID = !aw_done && (cycle >= delay_aw);
            S_AXI_WVALID = !w_done && (cycle >= delay_w);
            @(posedge S_AXI_ACLK);
            if ((S_AXI_AWVALID && S_AXI_AWREADY) === 1'b1) aw_done = 1'b1;
            if ((S_AXI_WVALID && S_AXI_WREADY) === 1'b1) w_done = 1'b1;
            @(negedge S_AXI_ACLK);
            cycle = cycle + 1;
        end
        S_AXI_AWVALID = 1'b0;
        S_AXI_WVALID = 1'b0;
        @(posedge S_AXI_ACLK);
        while ((S_AXI_BVALID && S_AXI_BREADY) !== 1'b1)
            @(posedge S_AXI_ACLK);
        if (S_AXI_BRESP !== 2'b00) begin
            $error("AXI Write Failed: ADDR=0x%02h, WDATA=0x%08h, WSTRB=%04b, Expected BRESP=00, Actual BRESP=%02b",
                   addr, data, strb, S_AXI_BRESP);
            error_count = error_count + 1;
        end
        @(negedge S_AXI_ACLK);
        S_AXI_BREADY = 1'b0;
    end
endtask

task axi_write;
    input [C_S_AXI_ADDR_WIDTH-1:0] addr;
    input [C_S_AXI_DATA_WIDTH-1:0] data;
    input [(C_S_AXI_DATA_WIDTH/8)-1:0] strb;
    begin
        axi_write_delayed(addr, data, strb, 0, 0);
    end
endtask

task axi_read;
    input [C_S_AXI_ADDR_WIDTH-1:0] addr;
    output [C_S_AXI_DATA_WIDTH-1:0] data;
    begin
        @(negedge S_AXI_ACLK);
        S_AXI_ARADDR = addr;
        S_AXI_ARVALID = 1'b1;
        S_AXI_RREADY = 1'b1;
        @(posedge S_AXI_ACLK);
        while ((S_AXI_ARVALID && S_AXI_ARREADY) !== 1'b1)
            @(posedge S_AXI_ACLK);
        @(negedge S_AXI_ACLK);
        S_AXI_ARVALID = 1'b0;
        @(posedge S_AXI_ACLK);
        while ((S_AXI_RVALID && S_AXI_RREADY) !== 1'b1)
            @(posedge S_AXI_ACLK);
        data = S_AXI_RDATA;
        if (S_AXI_RRESP !== 2'b00) begin
            $error("AXI Read Failed: ADDR=0x%02h Expected RRESP=00 Actual RRESP=%02b", addr, S_AXI_RRESP);
            error_count = error_count + 1;
        end
        @(negedge S_AXI_ACLK);
        S_AXI_RREADY = 1'b0;
    end
endtask

// Readback helper for all register addresses.
task expect_read;
    input [8*128-1:0] label_text;
    input [5:0] addr;
    input [31:0] expected;
    begin
        axi_read(addr, read_data);
        check_count = check_count + 1;
        if (read_data !== expected) begin
            $error("%0s Failed: ADDR=0x%02h Expected=0x%08h Actual=0x%08h", label_text, addr, expected, read_data);
            error_count = error_count + 1;
        end
        else $display("%0s Passed", label_text);
    end
endtask

// Drive video on falling edges; inspect combinational outputs after settling.
task vertical_sync;
    begin
        @(negedge pixel_clk); de_pixel=0; vsync_pixel=1;
        repeat(20) @(negedge pixel_clk);
        vsync_pixel=0;
        repeat(4) @(negedge pixel_clk);
    end
endtask

// Red rectangle (3,2)-(9,8); green rectangle (10,3)-(14,7).
// mode: 0 = black, 1 = red, 2 = green.
// overlay_check: 0 = no check, 1 = passthrough, 2 = red box/crosshair.
task send_frame;
    input integer mode;
    input integer overlay_check;
    integer x,y;
    reg [23:0] expected;
    reg video_ok, box_ok, center_ok, background_ok;
    begin
        video_ok=1; box_ok=0; center_ok=0; background_ok=0;
        for(y=0;y<12;y=y+1) begin
            for(x=0;x<16;x=x+1) begin
                @(negedge pixel_clk);
                de_pixel=1; hsync_in=0; rgb_in=24'h000000;
                if(mode==1 && x>=3 && x<=9 && y>=2 && y<=8) rgb_in=24'hFF0000;
                if(mode==2 && x>=10 && x<=14 && y>=3 && y<=7) rgb_in=24'h00FF00;
                #1;
                if({de_out,vsync_out,hsync_out} !== {de_pixel,vsync_pixel,hsync_in}) video_ok=0;
                if(overlay_check==1 && rgb_out !== rgb_in) video_ok=0;
                if(overlay_check==2) begin
                    if(x==3 && y==2) box_ok=(rgb_out===24'h00FF00);
                    if(x==6 && y==5) center_ok=(rgb_out===24'hFFFFFF);
                    if(x==0 && y==0) background_ok=(rgb_out===rgb_in);
                end
            end
            @(negedge pixel_clk); de_pixel=0; hsync_in=1;
            #1; if({de_out,vsync_out,hsync_out} !== {de_pixel,vsync_pixel,hsync_in}) video_ok=0;
            repeat(3) @(negedge pixel_clk); hsync_in=0;
        end
        repeat(6) @(negedge pixel_clk);
        check("Video timing/passthrough",video_ok);
        if(overlay_check==2) begin
            check("Green box corner",box_ok);
            check("White center crosshair",center_ok);
            check("Background unchanged",background_ok);
        end
    end
endtask

task wait_cdc;
    begin repeat(20) @(negedge S_AXI_ACLK); end
endtask

task expect_snapshot;
    input [31:0] frame_number;
    input valid;
    input [31:0] xmin,xmax,ymin,ymax,xc,yc;
    begin
        wait_cdc;
        expect_read("Snapshot status",6'h04,valid ? 32'h33 : 32'h30);
        expect_read("X min",6'h14,xmin); expect_read("X max",6'h18,xmax);
        expect_read("Y min",6'h1C,ymin); expect_read("Y max",6'h20,ymax);
        expect_read("X center",6'h24,xc); expect_read("Y center",6'h28,yc);
        expect_read("Frame count",6'h2C,frame_number);
    end
endtask

initial begin
    S_AXI_ARESETN=0; S_AXI_AWADDR=0; S_AXI_AWPROT=0; S_AXI_AWVALID=0;
    S_AXI_WDATA=0; S_AXI_WSTRB=0; S_AXI_WVALID=0; S_AXI_BREADY=0;
    S_AXI_ARADDR=0; S_AXI_ARPROT=0; S_AXI_ARVALID=0; S_AXI_RREADY=0;
    read_data=0;
    repeat(5) @(negedge S_AXI_ACLK); S_AXI_ARESETN=1;
    @(negedge pixel_clk); pixel_rst_n=1; pixel_clk_locked_in=1;
    wait_cdc;
    expect_read("Reset control",6'h00,0);
    expect_read("Ready",6'h04,32'h20);
    expect_read("Red defaults",6'h08,32'hFFC8);
    expect_read("Green defaults",6'h0C,32'h3200);
    expect_read("Blue defaults",6'h10,32'h3200);
    check("Tracking disabled",{tracker_en_pixel,overlay_en_pixel}===2'b00);
    vertical_sync; send_frame(1,1);
    check("Disabled frame",frame_count_pixel===32'd1 && object_valid_pixel===1'b0);

    axi_write(6'h00,3,4'hF); axi_write(6'h30,1,4'hF);
    expect_read("Apply busy",6'h04,32'h24);
    vertical_sync; wait_cdc;
    check("Tracking enabled",{tracker_en_pixel,overlay_en_pixel}===2'b11);
    expect_read("Apply complete",6'h04,32'h20);
    axi_write(6'h30,2,4'hF); wait_cdc;
    expect_read("Snapshot pending",6'h04,32'h28);
    send_frame(1,0); expect_snapshot(2,1,3,9,2,8,6,5);
    vertical_sync; send_frame(1,2);
    expect_read("Snapshot retained",6'h2C,2);

    // Update thresholds during active video, not during vertical sync.
    vertical_sync;
    fork
        send_frame(1,0);
        begin
            repeat(25) @(negedge pixel_clk);
            axi_write(6'h08,32'h3200,4'hF);
            axi_write(6'h0C,32'hFFC8,4'hF);
            axi_write(6'h30,1,4'hF);
            check("Mid-frame thresholds unchanged",r_min_pixel===8'd200 && g_min_pixel===8'd0);
            expect_read("Config pending with old snapshot",6'h04,32'h37);
        end
    join
    check("Old thresholds used for entire frame",object_valid_pixel===1'b1 && x_min_small===4'd3);
    vertical_sync; wait_cdc;
    check("Green thresholds applied",r_max_pixel===8'd50 && g_min_pixel===8'd200);
    axi_write(6'h30,2,4'hF); wait_cdc;
    send_frame(2,0); expect_snapshot(5,1,10,14,3,7,12,5);
    vertical_sync; axi_write(6'h30,2,4'hF); wait_cdc;
    send_frame(0,0); expect_snapshot(6,0,0,0,0,0,0,0);
    axi_write(6'h00,1,4'hF); axi_write(6'h30,1,4'hF);
    vertical_sync; wait_cdc;
    check("Overlay disabled",tracker_en_pixel===1'b1 && overlay_en_pixel===1'b0);
    send_frame(2,1);
    vertical_sync; send_frame(2,1);
    check("Detection still active",object_valid_pixel===1'b1);
    axi_write(6'h00,0,4'hF); axi_write(6'h30,1,4'hF);
    vertical_sync; wait_cdc;
    axi_write(6'h30,2,4'hF); wait_cdc;
    send_frame(2,1); expect_snapshot(9,0,0,0,0,0,0,0);
    @(negedge pixel_clk); pixel_rst_n=0; pixel_clk_locked_in=0;
    wait_cdc; expect_read("Loss of lock",6'h04,0);
    check("Frame counter reset",frame_count_pixel===32'd0);
    @(negedge pixel_clk); pixel_rst_n=1; pixel_clk_locked_in=1;
    wait_cdc; expect_read("Recovery ready",6'h04,32'h20);
    axi_write(6'h00,3,4'hF); axi_write(6'h30,1,4'hF);
    vertical_sync; wait_cdc; axi_write(6'h30,2,4'hF); wait_cdc;
    send_frame(2,0); expect_snapshot(1,1,10,14,3,7,12,5);
    $display("----------------------------------------");
    if(error_count==0) $display("ALL SYSTEM TESTS PASSED (%0d checks)",check_count);
    else $display("SYSTEM TEST FAILED: %0d errors (%0d checks)",error_count,check_count);
    $finish;
end
endmodule

