`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 01:43:27 AM
// Design Name: 
// Module Name: tb_snapshot_cdc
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


module tb_snapshot_cdc;
    reg axi_clk = 1'b0;
    reg pixel_clk = 1'b0;
    reg pixel_run = 1'b1;
    reg cdc_arst_n = 1'b0;
    wire axi_rst_n, pixel_rst_n;
    always #5 axi_clk = ~axi_clk;
    always #6.734 if (pixel_run) pixel_clk = ~pixel_clk;
    cdc_reset_sync rst_axi(axi_clk, cdc_arst_n, axi_rst_n);
    cdc_reset_sync rst_pixel(pixel_clk, cdc_arst_n, pixel_rst_n);

    reg capture_snapshot = 1'b0;
    reg [96:0] result_pixel = 97'd0;
    reg pixel_result_valid = 1'b0;
    wire snapshot_busy, snapshot_valid;
    wire [96:0] snapshot_axi;
    // {frame_count, object_valid, center_valid, x_min, x_max,
    //  y_min, y_max, x_center, y_center}
    localparam [96:0] A = {32'd8, 2'b11, 11'd100, 11'd300, 10'd60, 10'd140, 11'd200, 10'd100};
    localparam [96:0] B = {32'd9, 2'b00, 11'd0, 11'd0, 10'd0, 10'd0, 11'd0, 10'd0};
    localparam [96:0] C = {32'hABCDEF12, 2'b11, 11'd1024, 11'd1279, 10'd512, 10'd719, 11'd1151, 10'd615};
    integer checks = 0;
    integer errors = 0;

    snapshot_cdc uut (
        .axi_clk(axi_clk), .axi_rst_n(axi_rst_n), .pixel_clk(pixel_clk), .pixel_rst_n(pixel_rst_n),
        .capture_snapshot(capture_snapshot), .snapshot_busy(snapshot_busy),
        .snapshot_valid(snapshot_valid), .snapshot_axi(snapshot_axi),
        .result_pixel(result_pixel), .pixel_result_valid(pixel_result_valid)
    );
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
    task request_snapshot;
        begin
            @(negedge axi_clk); capture_snapshot = 1'b1;
            @(negedge axi_clk); capture_snapshot = 1'b0;
        end
    endtask
    task publish_result;
        input [96:0] value;
        begin
            @(negedge pixel_clk); result_pixel = value; pixel_result_valid = 1'b1;
            @(negedge pixel_clk); pixel_result_valid = 1'b0;
        end
    endtask
    initial begin
        #20000; $fatal(1, "snapshot CDC watchdog: handshake timed out");
    end
    initial begin
        repeat (5) @(negedge axi_clk);
        check(snapshot_busy === 0 && snapshot_valid === 0 && snapshot_axi === 97'd0,
              "1: reset clears snapshot state");
        cdc_arst_n = 1'b1;
        wait (axi_rst_n === 1'b1 && pixel_rst_n === 1'b1);
        publish_result(A);
        repeat (5) @(negedge axi_clk);
        check(snapshot_valid === 0 && snapshot_axi === 97'd0, "2: unsolicited frame is ignored");
        request_snapshot;
        check(snapshot_busy === 1'b1, "3: snapshot command asserts busy");
        repeat (8) @(negedge pixel_clk);
        check(snapshot_busy === 1'b1 && snapshot_valid === 0,
              "4: waits for coherent frame result");
        request_snapshot; // must not create another request
        publish_result(A);
        // Change live results before the synchronized acknowledgement can return.
        result_pixel = C;
        wait (snapshot_busy === 1'b0);
        check(snapshot_valid === 1'b1 && snapshot_axi === A,
              "5: complete first payload captured atomically");
        publish_result(C);
        repeat (8) @(negedge axi_clk);
        check(snapshot_axi === A && snapshot_valid === 1'b1 && snapshot_busy === 0,
              "6: snapshot remains stable; no duplicate or unsolicited capture");

        request_snapshot;
        repeat (5) @(negedge pixel_clk);
        check(snapshot_busy === 1'b1 && snapshot_valid === 1'b1 && snapshot_axi === A,
              "7: previous snapshot readable during next request");
        publish_result(B);
        wait (snapshot_busy === 1'b0);
        check(snapshot_axi === B && snapshot_valid === 1'b1,
              "8: frame with no object is still a valid snapshot");
        request_snapshot;
        repeat (5) @(negedge pixel_clk);
        publish_result(C);
        wait (snapshot_busy === 1'b0);
        check(snapshot_axi === C, "9: wide coordinates and frame count retained");

        // Stop the pixel clock while a request is pending; shared asynchronous
        // reset must clear both domains without needing a pixel clock edge.
        @(negedge pixel_clk); pixel_run = 1'b0;
        request_snapshot;
        repeat (10) @(negedge axi_clk);
        check(snapshot_busy === 1'b1 && snapshot_axi === C,
              "10: stopped pixel clock holds pending request");
        cdc_arst_n = 1'b0;
        repeat (3) @(negedge axi_clk);
        check(snapshot_busy === 0 && snapshot_valid === 0 && snapshot_axi === 97'd0 && pixel_rst_n === 0,
              "11: shared reset aborts even with pixel clock stopped");
        cdc_arst_n = 1'b1;
        repeat (5) @(negedge axi_clk);
        check(axi_rst_n === 1'b1 && pixel_rst_n === 0,
              "12: pixel reset release waits for pixel clock");
        pixel_run = 1'b1;
        wait (pixel_rst_n === 1'b1);
        repeat (6) @(negedge pixel_clk);
        publish_result(A);
        repeat (5) @(negedge axi_clk);
        check(snapshot_busy === 0 && snapshot_valid === 0,
              "13: no phantom capture after reset/relock");
        request_snapshot;
        repeat (5) @(negedge pixel_clk);
        publish_result(C);
        wait (snapshot_busy === 1'b0);
        check(snapshot_valid === 1'b1 && snapshot_axi === C, "14: snapshot recovers after reset");
        if (errors == 0) $display("ALL SNAPSHOT CDC TESTS PASSED (%0d checks)", checks);
        else $fatal(1, "SNAPSHOT CDC FAILED: %0d errors", errors);
        $finish;
    end
endmodule

