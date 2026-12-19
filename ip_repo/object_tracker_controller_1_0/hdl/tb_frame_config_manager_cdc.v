`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 01:43:27 AM
// Design Name: 
// Module Name: tb_frame_config_manager_cdc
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


module tb_frame_config_manager;
    reg pixel_clk = 1'b0;
    always #6.734 pixel_clk = ~pixel_clk;
    reg pixel_rst_n = 1'b0;
    reg vsync = 1'b0;
    reg de = 1'b0;
    reg [49:0] config_pixel = 50'd0;
    reg config_valid_pixel = 1'b0;
    wire config_accept_pixel;
    wire tracker_en, overlay_en;
    wire [7:0] r_min, r_max, g_min, g_max, b_min, b_max;
    wire [49:0] active_config = {tracker_en, overlay_en, r_min, r_max, g_min, g_max, b_min, b_max};
    localparam [49:0] DEFAULT_CONFIG = {2'b00, 8'd200, 8'd255, 8'd0, 8'd50, 8'd0, 8'd50};
    localparam [49:0] A = {2'b11, 8'd25, 8'd100, 8'd120, 8'd250, 8'd5, 8'd90};
    localparam [49:0] B = {2'b01, 8'd10, 8'd20, 8'd30, 8'd40, 8'd50, 8'd60};
    localparam [49:0] C = {2'b00, 8'h10, 8'h20, 8'h30, 8'h40, 8'h50, 8'h60};
    integer checks = 0;
    integer errors = 0;
    integer accepted = 0;

    frame_config_manager uut (
        .pixel_clk(pixel_clk), .pixel_rst_n(pixel_rst_n), .vsync(vsync), .de(de),
        .config_pixel(config_pixel), .config_valid_pixel(config_valid_pixel),
        .config_accept_pixel(config_accept_pixel), .tracker_en(tracker_en),
        .overlay_en(overlay_en), .r_min(r_min), .r_max(r_max),
        .g_min(g_min), .g_max(g_max), .b_min(b_min), .b_max(b_max)
    );
    always @(posedge pixel_clk or negedge pixel_rst_n) begin
        if (!pixel_rst_n) accepted <= 0;
        else if (config_accept_pixel) accepted <= accepted + 1;
    end
    task check;
        input condition;
        input [8*100-1:0] message;
        begin
            checks = checks + 1;
            if (condition !== 1'b1) begin
                $error("FAIL: %0s", message); errors = errors + 1;
            end else $display("PASS: %0s", message);
        end
    endtask
    initial begin
        #20000; $fatal(1, "frame config watchdog: timed out");
    end
    initial begin
        repeat (5) @(negedge pixel_clk);
        check(active_config === DEFAULT_CONFIG && config_accept_pixel === 0,
              "1: reset disables tracking and overlay, preserves red defaults");
        pixel_rst_n = 1'b1;
        de = 1'b1; config_pixel = A; config_valid_pixel = 1'b1;
        repeat (4) @(negedge pixel_clk);
        check(active_config === DEFAULT_CONFIG && config_accept_pixel === 0,
              "2: active video blocks configuration");
        de = 1'b0;
        repeat (4) @(negedge pixel_clk);
        check(active_config === DEFAULT_CONFIG && config_accept_pixel === 0,
              "3: horizontal blanking alone does not apply configuration");
        vsync = 1'b1; de = 1'b1;
        repeat (3) @(negedge pixel_clk);
        check(active_config === DEFAULT_CONFIG && config_accept_pixel === 0,
              "4: DE high blocks configuration even if VSYNC active");
        de = 1'b0;
        #1;
        check(config_accept_pixel === 1'b1, "5: safe boundary asserts acceptance");
        @(negedge pixel_clk); config_valid_pixel = 1'b0;
        #1;
        check(active_config === A && accepted === 1 && config_accept_pixel === 0,
              "6: all 50 bits applied atomically");
        config_pixel = B;
        repeat (4) @(negedge pixel_clk);
        check(active_config === A && accepted === 1, "7: data changes without valid ignored");
        vsync = 1'b0; de = 1'b1; config_valid_pixel = 1'b1;
        repeat (4) @(negedge pixel_clk);
        check(active_config === A, "8: second configuration deferred during frame");
        vsync = 1'b1; de = 1'b0;
        @(negedge pixel_clk); config_valid_pixel = 1'b0;
        #1;
        check(active_config === B && accepted === 2, "9: second configuration applied");
        // Request already valid at a boundary; a reset still wins.
        @(negedge pixel_clk); pixel_rst_n = 1'b0; config_pixel = C; config_valid_pixel = 1'b1;
        repeat (2) @(negedge pixel_clk);
        check(active_config === DEFAULT_CONFIG && config_accept_pixel === 0,
              "10: reset overrides pending configuration");
        config_valid_pixel = 1'b0; vsync = 1'b0; pixel_rst_n = 1'b1;
        repeat (3) @(negedge pixel_clk);
        check(active_config === DEFAULT_CONFIG && accepted === 0,
              "11: no phantom apply after reset");
        if (errors == 0) $display("ALL FRAME CONFIG TESTS PASSED (%0d checks)", checks);
        else $fatal(1, "FRAME CONFIG FAILED: %0d errors", errors);
        $finish;
    end
endmodule
