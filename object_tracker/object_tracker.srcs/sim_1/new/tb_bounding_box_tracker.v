`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/04/2026 08:09:12 PM
// Design Name: 
// Module Name: tb_bounding_box_tracker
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


module tb_bounding_box_tracker();
parameter clk_period = 13.468;
parameter H_ACTIVE = 8;
parameter V_ACTIVE = 6;

reg pixel_clk;
reg rst_n;
reg [$clog2(H_ACTIVE)-1:0] pixel_x;
reg [$clog2(V_ACTIVE)-1:0] pixel_y;
reg color_detected;
reg frame_start;
reg frame_end;
reg tracker_en;
wire [$clog2(H_ACTIVE)-1:0] x_min;
wire [$clog2(H_ACTIVE)-1:0] x_max;
wire [$clog2(V_ACTIVE)-1:0] y_min;
wire [$clog2(V_ACTIVE)-1:0] y_max;
wire object_valid ;

integer error_count = 0;
integer i;

bounding_box_tracker #(
    .H_ACTIVE(H_ACTIVE),
    .V_ACTIVE(V_ACTIVE)
) uut (
    .pixel_clk(pixel_clk),
    .rst_n(rst_n),
    .pixel_x(pixel_x),
    .pixel_y(pixel_y),
    .color_detected(color_detected),
    .frame_start(frame_start),
    .frame_end(frame_end),
    .tracker_en(tracker_en),
    .x_min(x_min),
    .x_max(x_max),
    .y_min(y_min),
    .y_max(y_max),
    .object_valid(object_valid)
);

initial begin
    pixel_clk = 1'b0;
    forever #(clk_period / 2) pixel_clk = ~pixel_clk;
end

initial begin
// Test Case 1: Reset
rst_n = 0;
pixel_x = 0;
pixel_y = 0;
color_detected = 0;
frame_start = 0;
frame_end = 0;
tracker_en = 1;
repeat (5) @(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 1: Reset FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 1: Reset PASSED");
    end
rst_n = 1;

// Test Case 2: working registers cleared when new frame begins without a matching pixel
pixel_x = 0;
pixel_y = 0;
color_detected = 0;
frame_start = 1;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 2: Frame Initialization without detection FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 2: Frame Initialization without detection PASSED");
    end
frame_start = 0;

// Test Case 3: First matching pixel
pixel_x = 3;
pixel_y = 2;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 3) || (uut.x_max_work !== 3) || (uut.y_min_work !== 2) || (uut.y_max_work !== 2) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 3: First matching pixel FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 3: First matching pixel PASSED");
    end
    
// Test Case 4: X Min expanded
pixel_x = 1;
pixel_y = 3;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 1) || (uut.x_max_work !== 3) || (uut.y_min_work !== 2) || (uut.y_max_work !== 3) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 4: X Min expanded FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 4: X Min expanded PASSED");
    end

// Test Case 5: X Max expanded
pixel_x = 5;
pixel_y = 3;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 1) || (uut.x_max_work !== 5) || (uut.y_min_work !== 2) || (uut.y_max_work !== 3) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 5: X Max expanded FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 5: X Max expanded PASSED");
    end

// Test Case 6: Y Max expanded
pixel_x = 4;
pixel_y = 4;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 1) || (uut.x_max_work !== 5) || (uut.y_min_work !== 2) || (uut.y_max_work !== 4) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 6: Y Max expanded FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 6: Y Max expanded PASSED");
    end
    
// Test Case 7: Simultaneous coordinate updates
pixel_x = 6;
pixel_y = 5;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 1) || (uut.x_max_work !== 6) || (uut.y_min_work !== 2) || (uut.y_max_work !== 5) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 7: Simultaneous coordinate updates FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 7: Simultaneous coordinate updates PASSED");
    end
// Test Case 8: Matching pixel inside the bounding box
pixel_x = 3;
pixel_y = 4;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 1) || (uut.x_max_work !== 6) || (uut.y_min_work !== 2) || (uut.y_max_work !== 5) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 8: Matching pixel FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 8: Matching pixel PASSED");
    end

// Test Case 9: Nonmatching pixel
pixel_x = 0;
pixel_y = 1;
color_detected = 0;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 1) || (uut.x_max_work !== 6) || (uut.y_min_work !== 2) || (uut.y_max_work !== 5) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 9: Nonmatching pixel FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 9: Nonmatching pixel PASSED");
    end
    
// Test Case 10: Frame end and completed bounding box

// Test Case 10a: Final pixel processing 
pixel_x = 7;
pixel_y = 5;
color_detected = 0;
frame_start = 0;
frame_end = 1;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 1) || (uut.x_max_work !== 6) || (uut.y_min_work !== 2) || (uut.y_max_work !== 5) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 1) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 10a: Final pixel processing  FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 10a: Final pixel processing  PASSED");
    end
frame_end = 0;

// Test Case 10b: Completed bounding box   
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 1) || (uut.x_max_work !== 6) || (uut.y_min_work !== 2) || (uut.y_max_work !== 5) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 1) || (x_max !== 6) ||
   (y_min !== 2) || (y_max !== 5) || (object_valid !== 1)) begin
        $error("Test 10b: Completed bounding box FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 10b: Completed bounding box PASSED");
    end
    
// Test Case 11: Empty Frame

// Test Case 11a: New Frame Initialization
pixel_x = 0;
pixel_y = 0;
color_detected = 0;
frame_start = 1;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 1) || (x_max !== 6) ||
   (y_min !== 2) || (y_max !== 5) || (object_valid !== 1)) begin
        $error("Test 11a: New Frame Initialization FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 11a: New Frame Initialization PASSED");
    end

// Test Case 11b: End of empty frame processing
pixel_x = 7;
pixel_y = 5;
color_detected = 0;
frame_start = 0;
frame_end = 1;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 1) || (x_min !== 1) || (x_max !== 6) ||
   (y_min !== 2) || (y_max !== 5) || (object_valid !== 1)) begin
        $error("Test 11b: End of empty frame processing FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 11b: End of empty frame processing PASSED");
    end
frame_end = 0;

// Test Case 11c: Completed empty frame
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 11c: Completed empty frame FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 11c: Completed empty frame PASSED");
    end

// Test Case 12: Single-pixel object

// Test Case 12a: Single pixel frame initialization
pixel_x = 0;
pixel_y = 0;
color_detected = 0;
frame_start = 1;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 12a: Single pixel frame initialization FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 12a:Single pixel frame initialization PASSED");
    end

// Test Case 12b: Single matching pixel
pixel_x = 4;
pixel_y = 2;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 4) || (uut.x_max_work !== 4) || (uut.y_min_work !== 2) || (uut.y_max_work !== 2) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 12b: Single matching pixel FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 12b: Single matching pixel PASSED");
    end
    
// Test Case 12c: Final pixel processing
pixel_x = 7;
pixel_y = 5;
color_detected = 0;
frame_start = 0;
frame_end = 1;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 4) || (uut.x_max_work !== 4) || (uut.y_min_work !== 2) || (uut.y_max_work !== 2) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 1) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 12c: Final pixel processing FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 12c: Final pixel processing PASSED");
    end
frame_end = 0;

// Test Case 12d: Completed single pixel frame
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 4) || (uut.x_max_work !== 4) || (uut.y_min_work !== 2) || (uut.y_max_work !== 2) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 4) || (x_max !== 4) ||
   (y_min !== 2) || (y_max !== 2) || (object_valid !== 1)) begin
        $error("Test 12d: Completed single pixel frame FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 12d: Completed single pixel frame PASSED");
    end
    
// Test Case 13: Matching pixel at start of frame

// Test Case 13a: Matching pixel at start of frame initialization
pixel_x = 0;
pixel_y = 0;
color_detected = 1;
frame_start = 1;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 4) || (x_max !== 4) ||
   (y_min !== 2) || (y_max !== 2) || (object_valid !== 1)) begin
        $error("Test 13a: Matching pixel at start of frame initialization FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 13a: Matching pixel at start of frame initialization PASSED");
    end

// Test Case 13b: Final pixel processing
pixel_x = 7;
pixel_y = 5;
color_detected = 0;
frame_start = 0;
frame_end = 1;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 1) || (x_min !== 4) || (x_max !== 4) ||
   (y_min !== 2) || (y_max !== 2) || (object_valid !== 1)) begin
        $error("Test 13b: Final pixel processing FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 13b: Final pixel processing PASSED");
    end
frame_end = 0;

// Test Case 13c: Completed first pixel frame
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 1)) begin
        $error("Test 13c: Completed first pixel frame FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 13c: Completed first pixel frame PASSED");
    end
    
// Test Case 14: Matching pixel at end of frame

// Test Case 14a: Matching pixel at end of frame Initialization
pixel_x = 0;
pixel_y = 0;
color_detected = 0;
frame_start = 1;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 1)) begin
        $error("Test 14a: Matching pixel at end of frame Initialization FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 14a: Matching pixel at end of frame Initialization PASSED");
    end

// Test Case 14b: First matching pixel
pixel_x = 2;
pixel_y = 3;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 2) || (uut.x_max_work !== 2) || (uut.y_min_work !== 3) || (uut.y_max_work !== 3) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 1)) begin
        $error("Test 14b: First matching pixel FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 14b: First matching pixel PASSED");
    end

// Test Case 14c: Matching final pixel
pixel_x = 7;
pixel_y = 5;
color_detected = 1;
frame_start = 0;
frame_end = 1;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 2) || (uut.x_max_work !== 7) || (uut.y_min_work !== 3) || (uut.y_max_work !== 5) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 1) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 1)) begin
        $error("Test 14c: Matching final pixel FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 14c: Matching final pixel PASSED");
    end
frame_end = 0;
color_detected = 0;

// Test Case 14d: Completed bounding box
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 2) || (uut.x_max_work !== 7) || (uut.y_min_work !== 3) || (uut.y_max_work !== 5) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 2) || (x_max !== 7) ||
   (y_min !== 3) || (y_max !== 5) || (object_valid !== 1)) begin
        $error("Test 14d: Completed bounding box FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 14d: Completed bounding box PASSED");
    end
    
// Test Case 15: Last pixel is the only matching pixel

// Test Case 15a: New frame intialization
pixel_x = 0;
pixel_y = 0;
color_detected = 0;
frame_start = 1;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 2) || (x_max !== 7) ||
   (y_min !== 3) || (y_max !== 5) || (object_valid !== 1)) begin
        $error("Test 15a: New frame intialization FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 15a: New frame intialization PASSED");
    end

// Test Case 15b: First detection at the final pixel
pixel_x = 7;
pixel_y = 5;
color_detected = 1;
frame_start = 0;
frame_end = 1;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 7) || (uut.x_max_work !== 7) || (uut.y_min_work !== 5) || (uut.y_max_work !== 5) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 1) || (x_min !== 2) || (x_max !== 7) ||
   (y_min !== 3) || (y_max !== 5) || (object_valid !== 1)) begin
        $error("Test 15b: First detection at the final pixel FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 15b: First detection at the final pixel PASSED");
    end
frame_end = 0;
color_detected = 0;

// Test Case 15c: Completed bounding box
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 7) || (uut.x_max_work !== 7) || (uut.y_min_work !== 5) || (uut.y_max_work !== 5) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 7) || (x_max !== 7) ||
   (y_min !== 5) || (y_max !== 5) || (object_valid !== 1)) begin
        $error("Test 15c: Completed bounding box FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 15c: Completed bounding box PASSED");
    end
    
// Test Case 16: Consecutive frames with moving objects

// Test Case 16a: First frame Initialization
pixel_x = 0;
pixel_y = 0;
color_detected = 0;
frame_start = 1;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 7) || (x_max !== 7) ||
   (y_min !== 5) || (y_max !== 5) || (object_valid !== 1)) begin
        $error("Test 16a: First frame Initialization FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 16a: First frame Initialization PASSED");
    end

// Test Case 16b: First matching pixel of first frame
pixel_x = 1;
pixel_y = 1;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 1) || (uut.x_max_work !== 1) || (uut.y_min_work !== 1) || (uut.y_max_work !== 1) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 7) || (x_max !== 7) ||
   (y_min !== 5) || (y_max !== 5) || (object_valid !== 1)) begin
        $error("Test 16b: First matching pixel of first frame FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 16b: First matching pixel of first frame PASSED");
    end

// Test Case 16c: Second matching pixel of first frame
pixel_x = 3;
pixel_y = 2;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 1) || (uut.x_max_work !== 3) || (uut.y_min_work !== 1) || (uut.y_max_work !== 2) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 7) || (x_max !== 7) ||
   (y_min !== 5) || (y_max !== 5) || (object_valid !== 1)) begin
        $error("Test 16c: Second matching pixel of first frame FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 16c: Second matching pixel of first frame PASSED");
    end
    
// Test Case 16d: Processing last pixel of first frame
pixel_x = 7;
pixel_y = 5;
color_detected = 0;
frame_start = 0;
frame_end = 1;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 1) || (uut.x_max_work !== 3) || (uut.y_min_work !== 1) || (uut.y_max_work !== 2) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 1) || (x_min !== 7) || (x_max !== 7) ||
   (y_min !== 5) || (y_max !== 5) || (object_valid !== 1)) begin
        $error("Test 16d: Processing last pixel of first frame FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 16d: Processing last pixel of first frame PASSED");
    end
frame_end = 0;

// Test Case 16e: Completed bounding box of first frame
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 1) || (uut.x_max_work !== 3) || (uut.y_min_work !== 1) || (uut.y_max_work !== 2) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 1) || (x_max !== 3) ||
   (y_min !== 1) || (y_max !== 2) || (object_valid !== 1)) begin
        $error("Test 16e: Completed bounding box of first frame FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 16e: Completed bounding box of first frame PASSED");
    end

// Test Case 16f: Second frame Initialization
pixel_x = 0;
pixel_y = 0;
color_detected = 0;
frame_start = 1;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 1) || (x_max !== 3) ||
   (y_min !== 1) || (y_max !== 2) || (object_valid !== 1)) begin
        $error("Test 16f: Second frame Initialization FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 16f: Second frame Initialization PASSED");
    end

// Test Case 16g: First matching pixel of second frame
pixel_x = 4;
pixel_y = 3;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 4) || (uut.x_max_work !== 4) || (uut.y_min_work !== 3) || (uut.y_max_work !== 3) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 1) || (x_max !== 3) ||
   (y_min !== 1) || (y_max !== 2) || (object_valid !== 1)) begin
        $error("Test 16g: First matching pixel of second frame FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 16g: First matching pixel of second frame PASSED");
    end

// Test Case 16h: Second matching pixel of second frame
pixel_x = 6;
pixel_y = 4;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 4) || (uut.x_max_work !== 6) || (uut.y_min_work !== 3) || (uut.y_max_work !== 4) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 1) || (x_max !== 3) ||
   (y_min !== 1) || (y_max !== 2) || (object_valid !== 1)) begin
        $error("Test 16h: Second matching pixel of second frame FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 16h: Second matching pixel of second frame PASSED");
    end
    
// Test Case 16i: Processing last pixel of second frame
pixel_x = 7;
pixel_y = 5;
color_detected = 0;
frame_start = 0;
frame_end = 1;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 4) || (uut.x_max_work !== 6) || (uut.y_min_work !== 3) || (uut.y_max_work !== 4) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 1) || (x_min !== 1) || (x_max !== 3) ||
   (y_min !== 1) || (y_max !== 2) || (object_valid !== 1)) begin
        $error("Test 16i: Processing last pixel of second frame FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 16i: Processing last pixel of second frame PASSED");
    end
frame_end = 0;

// Test Case 16j: Completed bounding box of second frame
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 4) || (uut.x_max_work !== 6) || (uut.y_min_work !== 3) || (uut.y_max_work !== 4) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 4) || (x_max !== 6) ||
   (y_min !== 3) || (y_max !== 4) || (object_valid !== 1)) begin
        $error("Test 16j: Completed bounding box of second frame FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 16j: Completed bounding box of second frame PASSED");
    end
    
/// Test Case 17: Previous frame output retention

// Test Case 17a: frame Initialization
pixel_x = 0;
pixel_y = 0;
color_detected = 0;
frame_start = 1;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 4) || (x_max !== 6) ||
   (y_min !== 3) || (y_max !== 4) || (object_valid !== 1)) begin
        $error("Test 17a: frame Initialization FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 17a: frame Initialization PASSED");
    end

// Test Case 17b: First matching pixel
pixel_x = 1;
pixel_y = 1;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 1) || (uut.x_max_work !== 1) || (uut.y_min_work !== 1) || (uut.y_max_work !== 1) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 4) || (x_max !== 6) ||
   (y_min !== 3) || (y_max !== 4) || (object_valid !== 1)) begin
        $error("Test 17b: First matching pixel FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 17b: First matching pixel PASSED");
    end

// Test Case 17c: Second matching pixel
pixel_x = 7;
pixel_y = 3;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 1) || (uut.x_max_work !== 7) || (uut.y_min_work !== 1) || (uut.y_max_work !== 3) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 4) || (x_max !== 6) ||
   (y_min !== 3) || (y_max !== 4) || (object_valid !== 1)) begin
        $error("Test 17c: Second matching pixel FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 17c: Second matching pixel PASSED");
    end
    
// Test Case 17d: Holding bounding box
color_detected = 0;
frame_start = 0;
frame_end = 0;
for (i = 0; i < 10; i = i + 1) begin
    @(posedge pixel_clk);
    @(negedge pixel_clk);
    if((uut.x_min_work !== 1) || (uut.x_max_work !== 7) || (uut.y_min_work !== 1) || (uut.y_max_work !== 3) || 
       (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 4) || (x_max !== 6) ||
   (y_min !== 3) || (y_max !== 4) || (object_valid !== 1)) begin
            $error("Test 17d: Holding box check %0d FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                    object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                    i+1, $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                    x_min, x_max, y_min, y_max, object_valid);
            error_count = error_count + 1;
        end else begin
            $display("Test 17d: Holding box check %0d PASSED", i+1);
        end
end

// Test Case 18: Reset during active frame

// Test Case 18a: Assert reset during color detection
rst_n = 0;
pixel_x = 3;
pixel_y = 4;
color_detected = 1;
frame_start = 0;
frame_end = 0;

@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 18a: Assert reset during color detection FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 18a: Assert reset during color detection PASSED");
    end
    
// Test Case 18b: Deassert reset without color detection
rst_n = 1;
pixel_x = 0;
pixel_y = 0;
color_detected = 0;
frame_start = 0;
frame_end = 0;

@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 18b: Deassert reset without color detection FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 18b: Deassert reset without color detection PASSED");
   end
   
// Test Case 19: Reset during pending bounding box

// Test Case 19a: New frame intialization
pixel_x = 0;
pixel_y = 0;
color_detected = 0;
frame_start = 1;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 19a: New frame intialization FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 19a: New frame intialization PASSED");
   end

// Test Case 19b: First matching pixel
pixel_x = 2;
pixel_y = 3;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 2) || (uut.x_max_work !== 2) || (uut.y_min_work !== 3) || (uut.y_max_work !== 3) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 19b: First matching pixel FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 19b: First matching pixel PASSED");
   end

// Test Case 19c: Pending bounding box
pixel_x = 7;
pixel_y = 5;
color_detected = 1;
frame_start = 0;
frame_end = 1;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 2) || (uut.x_max_work !== 7) || (uut.y_min_work !== 3) || (uut.y_max_work !== 5) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 1) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 19c: Pending bounding box FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 19c: Pending bounding box PASSED");
   end
   
// Test Case 19d: Reset during pending bounding box
rst_n = 0;
color_detected = 0;
frame_start = 0;
frame_end= 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 19d: Reset during pending bounding box FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 19d: Reset during pending bounding box PASSED");
    end

// Test Case 19e: Releasing reset after pending bounding box
rst_n = 1;
pixel_x = 0;
pixel_y = 0;
color_detected = 0;
frame_start = 0;
frame_end= 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 19e: Releasing reset after pending bounding box FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 19e: Releasing reset after pending bounding box PASSED");
    end

// Test Case 20: Disable tracking during an active frame

// Establishing a valid bounding box
// Initialize frame
rst_n = 1;
tracker_en = 1;
pixel_x = 0;
pixel_y = 0;
color_detected = 0;
frame_start = 1;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
// first matching pixel
pixel_x = 2;
pixel_y = 3;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
// final detection
pixel_x = 7;
pixel_y = 5;
color_detected = 1;
frame_start = 0;
frame_end = 1;
@(posedge pixel_clk);
@(negedge pixel_clk);
// completed bounding box
pixel_x = 7;
pixel_y = 5;
color_detected = 0;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
 
// Start a new bounding box
// Initialize frame
pixel_x = 0;
pixel_y = 0;
color_detected = 0;
frame_start = 1;
frame_end = 0;
tracker_en = 1;
@(posedge pixel_clk);
@(negedge pixel_clk);

// first matching pixel
pixel_x = 4;
pixel_y = 2;
color_detected = 1;
frame_start = 0;
frame_end = 0;
tracker_en = 1;
@(posedge pixel_clk);
@(negedge pixel_clk);

// Registers before disabling
if((uut.x_min_work !== 4) || (uut.x_max_work !== 4) || (uut.y_min_work !== 2) || (uut.y_max_work !== 2) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 2) || (x_max !== 7) ||
   (y_min !== 3) || (y_max !== 5) || (object_valid !== 1)) begin
        $error("Test 20a: Registers before disabling tracker FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 20a: Registers before disabling tracker PASSED");
    end

// Disable tracking
tracker_en = 0;
rst_n = 1;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
// Registers after disabling
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 20b: Registers after disabling tracker FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 20b: Registers after disabling tracker PASSED");
    end

// Test Case 21: Ignore matching pixels while tracking is disabled

// Test 21a: Ignore frame initialization while tracking is disabled 
pixel_x = 0;
pixel_y = 0;
color_detected = 1;
frame_start = 1;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 21a: Ignore frame initialization while tracking is disabled FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 21a: Ignore frame initialization while tracking is disabled PASSED");
    end
    
// Test 21b: Ignore first matching pixel while tracking is disabled 
pixel_x = 3;
pixel_y = 2;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 21b: Ignore first matching pixel while tracking is disabled FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 21b: Ignore first matching pixel while tracking is disabled PASSED");
    end
    
// Test 21c: Ignore final pixel detection while tracking is disabled
pixel_x = 7;
pixel_y = 5;
color_detected = 1;
frame_start = 0;
frame_end = 1;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 21c: Ignore final pixel detection while tracking is disabled FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 21c: Ignore final pixel detection while tracking is disabled PASSED");
    end
    
// Test Case 21d: Ignore completed bounding box while tracking is disabled
tracker_en = 0;
rst_n = 1;
pixel_x = 7;
pixel_y = 5;
color_detected = 0;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 21d: Ignore completed bounding box while tracking is disabled FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 21d: Ignore completed bounding box while tracking is disabled PASSED");
    end

// Test Case 22: Reenabling tracking
tracker_en = 1;
rst_n = 1;

// Test 22a: frame initialization after tracking reenabled 
pixel_x = 0;
pixel_y = 0;
color_detected = 0;
frame_start = 1;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 22a: frame initialization after tracking reenabled FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 22a: frame initialization after tracking reenabled PASSED");
    end
    
// Test 22b: first matching pixel after tracking reenabled 
pixel_x = 2;
pixel_y = 1;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 2) || (uut.x_max_work !== 2) || (uut.y_min_work !== 1) || (uut.y_max_work !== 1) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 22b: first matching pixel after tracking reenabled FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 22b: first matching pixel after tracking reenabled  PASSED");
    end
    
// Test 22c: Expanding bounding box after tracking reenabled
pixel_x = 5;
pixel_y = 4;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 2) || (uut.x_max_work !== 5) || (uut.y_min_work !== 1) || (uut.y_max_work !== 4) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 22c: Expanding bounding box after tracking reenabled FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 22c: Expanding bounding box after tracking reenabled PASSED");
    end
    
// Test Case 22d: Final pixel processing after tracking reenabled
pixel_x = 7;
pixel_y = 5;
color_detected = 0;
frame_start = 0;
frame_end = 1;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 2) || (uut.x_max_work !== 5) || (uut.y_min_work !== 1) || (uut.y_max_work !== 4) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 1) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 22d: Final pixel processing after tracking reenabled FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 22d: Final pixel processing after tracking reenabled PASSED");
    end
    
// Test Case 22e: Completed bounding box after tracking reenabled
pixel_x = 7;
pixel_y = 5;
color_detected = 0;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 2) || (uut.x_max_work !== 5) || (uut.y_min_work !== 1) || (uut.y_max_work !== 4) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 2) || (x_max !== 5) ||
   (y_min !== 1) || (y_max !== 4) || (object_valid !== 1)) begin
        $error("Test 22e: Completed bounding box after tracking reenabled FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 22e: Completed bounding box after tracking reenabled PASSED");
    end    

// Test Case 23: Cancel pending bounding box

// Test 23a: frame initialization
rst_n = 1;
tracker_en = 1;
pixel_x = 0;
pixel_y = 0;
color_detected = 0;
frame_start = 1;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 2) || (x_max !== 5) ||
   (y_min !== 1) || (y_max !== 4) || (object_valid !== 1)) begin
        $error("Test 23a: frame initialization FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 23a: frame initialization PASSED");
    end
    
// Test 23b: first matching pixel
pixel_x = 3;
pixel_y = 2;
color_detected = 1;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 3) || (uut.x_max_work !== 3) || (uut.y_min_work !== 2) || (uut.y_max_work !== 2) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 0) || (x_min !== 2) || (x_max !== 5) ||
   (y_min !== 1) || (y_max !== 4) || (object_valid !== 1)) begin
        $error("Test 23b: first matching pixel FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 23b: first matching pixel PASSED");
    end
    
// Test 23c: Processing final matching pixel
pixel_x = 7;
pixel_y = 5;
color_detected = 1;
frame_start = 0;
frame_end = 1;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 3) || (uut.x_max_work !== 7) || (uut.y_min_work !== 2) || (uut.y_max_work !== 5) || 
   (uut.object_found !== 1) || (uut.frame_end_d !== 1) || (x_min !== 2) || (x_max !== 5) ||
   (y_min !== 1) || (y_max !== 4) || (object_valid !== 1)) begin
        $error("Test 23c: Processing final matching pixel FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 23c: Processing final matching pixel PASSED");
    end
    
// Test Case 23d: Disable tracking and cancel bounding box
tracker_en = 0;
pixel_x = 7;
pixel_y = 5;
color_detected = 0;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 23d: Disable tracking and cancel bounding box FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 23d: Disable tracking and cancel bounding box PASSED");
    end
    
// Test Case 23e: Reenable tracking without completing bounding box
tracker_en = 1;
pixel_x = 7;
pixel_y = 5;
color_detected = 0;
frame_start = 0;
frame_end = 0;
@(posedge pixel_clk);
@(negedge pixel_clk);
if((uut.x_min_work !== 0) || (uut.x_max_work !== 0) || (uut.y_min_work !== 0) || (uut.y_max_work !== 0) || 
   (uut.object_found !== 0) || (uut.frame_end_d !== 0) || (x_min !== 0) || (x_max !== 0) ||
   (y_min !== 0) || (y_max !== 0) || (object_valid !== 0)) begin
        $error("Test 23e: Reenable tracking without completing bounding box FAILED at %0t: x_min_work=%0d, x_max_work=%0d, y_min_work=%0d, y_max_work=%0d, \
                object_found=%0d, frame_end_d=%0d, x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d",
                $time, uut.x_min_work, uut.x_max_work, uut.y_min_work, uut.y_max_work, uut.object_found, uut.frame_end_d,
                x_min, x_max, y_min, y_max, object_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 23e: Reenable tracking without completing bounding box PASSED");
    end 
    
// Final TB Summary
if(error_count == 0) begin
    $display("ALL TESTS PASSED");
end else begin
    $display("TESTBENCH FAILED - TOTAL ERRORS: %0d", error_count);
end
$finish;       
end
endmodule
