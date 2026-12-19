`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 02:07:54 AM
// Design Name: 
// Module Name: tb_object_tracker_controller_integration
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


module tb_object_tracker_controller_integration();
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
reg  pixel_result_valid = 0;
reg [10:0] x_min_pixel = 0;
reg [10:0] x_max_pixel = 0;
reg [9:0] y_min_pixel = 0;
reg [9:0] y_max_pixel = 0;
reg [10:0] x_center_pixel = 0;
reg [9:0] y_center_pixel = 0;
reg  object_valid_pixel = 0;
reg  center_valid_pixel = 0;
reg [31:0] frame_count_pixel = 0;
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

initial begin S_AXI_ACLK=0; forever #5 S_AXI_ACLK=~S_AXI_ACLK; end
always #6.734 pixel_clk=~pixel_clk;
initial begin #100000; $error("Integration timeout"); $finish; end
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

initial begin
    S_AXI_ARESETN = 1'b0;
    S_AXI_AWADDR = 0;
    S_AXI_AWPROT = 0;
    S_AXI_AWVALID = 0;
    S_AXI_WDATA = 0;
    S_AXI_WSTRB = 0;
    S_AXI_WVALID = 0;
    S_AXI_BREADY = 0;
    S_AXI_ARADDR = 0;
    S_AXI_ARPROT = 0;
    S_AXI_ARVALID = 0;
    S_AXI_RREADY = 0;
    read_data = 0;
    
    repeat (5) @(negedge S_AXI_ACLK);
    S_AXI_ARESETN = 1;
    repeat (5) @(negedge S_AXI_ACLK);
    axi_write(6'h30, 32'h3, 4'hF);
    expect_read("Commands blocked without video", 6'h04, 0);
    @(negedge pixel_clk); pixel_rst_n = 1; pixel_clk_locked_in = 1;
    repeat (12) @(negedge S_AXI_ACLK);
    expect_read("CDC ready", 6'h04, 32'h20);
    check("Default active config", {tracker_en_pixel,overlay_en_pixel,r_min_pixel,r_max_pixel,g_min_pixel,g_max_pixel,b_min_pixel,b_max_pixel} === {2'b00,8'd200,8'd255,8'd0,8'd50,8'd0,8'd50});
    axi_write(6'h00, 3, 4'hF);
    axi_write(6'h08, 32'hFA64, 4'hF);
    axi_write(6'h0C, 32'h5010, 4'hF);
    axi_write(6'h10, 32'h6020, 4'hF);
    @(negedge pixel_clk); de_pixel = 1;
    axi_write(6'h30, 1, 4'hF);
    expect_read("Config busy", 6'h04, 32'h24);
    axi_write(6'h08, 32'hFF01, 4'hF);
    axi_write(6'h30, 1, 4'hF);
    check("No midframe apply", tracker_en_pixel === 0 && r_min_pixel === 8'd200);
    @(negedge pixel_clk); de_pixel = 0; vsync_pixel = 1;
    repeat (12) @(negedge pixel_clk);
    vsync_pixel = 0;
    expect_read("Config complete", 6'h04, 32'h20);
    check("Frozen payload applied", {tracker_en_pixel,overlay_en_pixel,r_min_pixel,r_max_pixel,g_min_pixel,g_max_pixel,b_min_pixel,b_max_pixel} === {2'b11,8'd100,8'd250,8'd16,8'd80,8'd32,8'd96});
    axi_write(6'h30, 2, 4'hF);
    expect_read("Snapshot busy", 6'h04, 32'h28);
    repeat (8) @(negedge pixel_clk);
    frame_count_pixel = 42; object_valid_pixel = 1; center_valid_pixel = 1;
    x_min_pixel = 100; x_max_pixel = 300; y_min_pixel = 50; y_max_pixel = 150;
    x_center_pixel = 200; y_center_pixel = 100; pixel_result_valid = 1;
    @(negedge pixel_clk); pixel_result_valid = 0; frame_count_pixel = 43; x_min_pixel = 1;
    repeat (15) @(negedge S_AXI_ACLK);
    expect_read("Snapshot complete", 6'h04, 32'h33);
    expect_read("X min", 6'h14, 100); expect_read("X max", 6'h18, 300);
    expect_read("Y min", 6'h1C, 50); expect_read("Y max", 6'h20, 150);
    expect_read("X center", 6'h24, 200); expect_read("Y center", 6'h28, 100);
    expect_read("Frame count", 6'h2C, 42);
    axi_write(6'h30, 3, 4'hF);
    expect_read("Both transfers busy", 6'h04, 32'h3F);
    @(negedge pixel_clk); pixel_clk_locked_in = 0;
    repeat (8) @(negedge S_AXI_ACLK);
    expect_read("Lock loss clears snapshot and busy", 6'h04, 0);
    expect_read("Staging retained", 6'h08, 32'hFF01);
    check("Active config reset", tracker_en_pixel === 0 && overlay_en_pixel === 0);
    @(negedge pixel_clk); pixel_clk_locked_in = 1;
    repeat (12) @(negedge S_AXI_ACLK);
    expect_read("Recovery ready", 6'h04, 32'h20);
    axi_write(6'h30, 1, 4'hF);
    repeat (8) @(negedge pixel_clk); vsync_pixel = 1;
    repeat (12) @(negedge pixel_clk); vsync_pixel = 0;
    expect_read("Reapply complete", 6'h04, 32'h20);
    check("Reapply retained config", tracker_en_pixel === 1 && r_min_pixel === 8'd1);
    if (error_count == 0) $display("ALL CONTROLLER INTEGRATION TESTS PASSED (%0d checks)", check_count);
    else $error("Integration failed: %0d errors", error_count);
    $finish;
end
endmodule

