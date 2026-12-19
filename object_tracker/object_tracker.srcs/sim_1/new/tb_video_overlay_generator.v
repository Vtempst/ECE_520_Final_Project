`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/05/2026 08:11:55 AM
// Design Name: 
// Module Name: tb_video_overlay_generator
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


module tb_video_overlay_generator();
parameter H_ACTIVE = 1280;
parameter V_ACTIVE = 720;
parameter CROSSHAIR_SIZE = 5;
parameter [23:0] BOX_COLOR = 24'h00FF00;
parameter [23:0] CROSSHAIR_COLOR = 24'hFFFFFF;

reg [$clog2(H_ACTIVE)-1:0] pixel_x;
reg [$clog2(V_ACTIVE)-1:0] pixel_y;
reg pixel_valid;
reg [23:0] rgb_in;
reg [$clog2(H_ACTIVE)-1:0] x_min;
reg [$clog2(H_ACTIVE)-1:0] x_max;
reg [$clog2(V_ACTIVE)-1:0] y_min;
reg [$clog2(V_ACTIVE)-1:0] y_max;
reg object_valid;
reg [$clog2(H_ACTIVE)-1:0] x_center;
reg [$clog2(V_ACTIVE)-1:0] y_center;
reg center_valid;
wire [23:0] rgb_out;

integer error_count = 0;

video_overlay_generator #(
    .H_ACTIVE(H_ACTIVE),
    .V_ACTIVE(V_ACTIVE),
    .CROSSHAIR_SIZE(CROSSHAIR_SIZE),
    .BOX_COLOR(BOX_COLOR),
    .CROSSHAIR_COLOR(CROSSHAIR_COLOR)
) uut (
    .pixel_x(pixel_x),
    .pixel_y(pixel_y),
    .pixel_valid(pixel_valid),
    .rgb_in(rgb_in),
    .x_min(x_min),
    .x_max(x_max),
    .y_min(y_min),
    .y_max(y_max),
    .object_valid(object_valid),
    .x_center(x_center),
    .y_center(y_center),
    .center_valid(center_valid),
    .rgb_out(rgb_out)
);

initial begin
// Test Case 1: No valid object
pixel_x = 0;
pixel_y = 0;
pixel_valid = 1;
rgb_in = 24'h123456;
x_min = 0;
x_max = 0;
y_min = 0;
y_max = 0;
object_valid = 0;
x_center = 0;
y_center = 0;
center_valid = 0;
#10;
if((uut.top_edge !== 1) || (uut.bottom_edge !== 1) || (uut.left_edge !== 1) || (uut.right_edge !== 1) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== 0) || (uut.crosshair_x_max !== CROSSHAIR_SIZE) ||
   (uut.crosshair_y_min !== 0) || (uut.crosshair_y_max !== CROSSHAIR_SIZE) || (uut.horizontal_crosshair !== 1) ||
   (uut.vertical_crosshair !== 1) || (uut.crosshair_detected !== 0) || (rgb_out !== 24'h123456)) begin
        $error("Test 1: No valid object FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 1: No valid object PASSED");
    end
    
// Test Case 2: Invalid pixel
pixel_x = 0;
pixel_y = 0;
pixel_valid = 0;
rgb_in = 24'hABCDEF;
x_min = 0;
x_max = 0;
y_min = 0;
y_max = 0;
object_valid = 1;
x_center = 0;
y_center = 0;
center_valid = 1;
#10;
if((uut.top_edge !== 1) || (uut.bottom_edge !== 1) || (uut.left_edge !== 1) || (uut.right_edge !== 1) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== 0) || (uut.crosshair_x_max !== CROSSHAIR_SIZE) ||
   (uut.crosshair_y_min !== 0) || (uut.crosshair_y_max !== CROSSHAIR_SIZE) || (uut.horizontal_crosshair !== 1) ||
   (uut.vertical_crosshair !== 1) || (uut.crosshair_detected !== 0) || (rgb_out !== 24'hABCDEF)) begin
        $error("Test 2: Invalid pixel FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 2: Invalid pixel PASSED");
    end
    
// Test Case 3: Top edge detection
pixel_x = 150;
pixel_y = 50;
pixel_valid = 1;
rgb_in = 24'h123456;
x_min = 100;
x_max = 200;
y_min = 50;
y_max = 150;
object_valid = 1;
x_center = 150;
y_center = 100;
center_valid = 1;
#10;
if((uut.top_edge !== 1) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 1) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== BOX_COLOR)) begin
        $error("Test 3: Top edge detection FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 3: Top edge detection PASSED");
    end
    
// Test Case 4: Bottom edge detection
pixel_x = 150;
pixel_y = 150;
pixel_valid = 1;
rgb_in = 24'h123456;
x_min = 100;
x_max = 200;
y_min = 50;
y_max = 150;
object_valid = 1;
x_center = 150;
y_center = 100;
center_valid = 1;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 1) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 1) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== BOX_COLOR)) begin
        $error("Test 4: Bottom edge detection FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 4: Bottom edge detection PASSED");
    end
    
// Test Case 5: Left edge detection
pixel_x = 100;
pixel_y = 100;
pixel_valid = 1;
rgb_in = 24'h123456;
x_min = 100;
x_max = 200;
y_min = 50;
y_max = 150;
object_valid = 1;
x_center = 150;
y_center = 100;
center_valid = 1;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 1) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 1) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== BOX_COLOR)) begin
        $error("Test 5: Left edge detection FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 5: Left edge detection PASSED");
    end
        
// Test Case 6: Right edge detection
pixel_x = 200;
pixel_y = 100;
pixel_valid = 1;
rgb_in = 24'h123456;
x_min = 100;
x_max = 200;
y_min = 50;
y_max = 150;
object_valid = 1;
x_center = 150;
y_center = 100;
center_valid = 1;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 1) || 
   (uut.box_detected !== 1) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== BOX_COLOR)) begin
        $error("Test 6: Right edge detection FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 6: Right edge detection PASSED");
    end

// Test Case 7: Bounding box corners

// Test Case 7a: (100,50) top left
pixel_x = 100;
pixel_y = 50;
pixel_valid = 1;
object_valid = 1;
center_valid = 1;
#10;
if((uut.top_edge !== 1) || (uut.bottom_edge !== 0) || (uut.left_edge !== 1) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 1) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== BOX_COLOR)) begin
        $error("Test 7a: (100,50) top left FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 7a:(100,50) top left PASSED");
    end
    
// Test Case 7b: (200,50) top right
pixel_x = 200;
pixel_y = 50;
pixel_valid = 1;
object_valid = 1;
center_valid = 1;
#10;
if((uut.top_edge !== 1) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 1) || 
   (uut.box_detected !== 1) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== BOX_COLOR)) begin
        $error("Test 7b: (200, 50) top right FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 7b: (200,50) top right PASSED");
    end
    
// Test Case 7c: (100,150) bottom left
pixel_x = 100;
pixel_y = 150;
pixel_valid = 1;
object_valid = 1;
center_valid = 1;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 1) || (uut.left_edge !== 1) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 1) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== BOX_COLOR)) begin
        $error("Test 7c: (100,150) bottom left FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 7c:(100,150) bottom left PASSED");
    end
    
// Test Case 7d: (200,150) bottom right
pixel_x = 200;
pixel_y = 150;
pixel_valid = 1;
object_valid = 1;
center_valid = 1;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 1) || (uut.left_edge !== 0) || (uut.right_edge !== 1) || 
   (uut.box_detected !== 1) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== BOX_COLOR)) begin
        $error("Test 7d:(200,150) bottom right FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 7d:(200,150) bottom right PASSED");
    end
 
// Test Case 8: Bounding box interior
pixel_x = 125;
pixel_y = 75;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== 24'h123456 )) begin
        $error("Test 8: Bounding box interior FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 8: Bounding box interior PASSED");
    end
    
// Test Case 9: Bounding box exterior

// Test Case 9a: (75,50)
pixel_x = 75;
pixel_y = 50;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== 24'h123456 )) begin
        $error("Test 9a: (75,50) FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 9a: (75,50) PASSED");
    end

// Test Case 9b: (225,150)
pixel_x = 225;
pixel_y = 150;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== 24'h123456 )) begin
        $error("Test 9b: (225,150) FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 9b: (225,150) PASSED");
    end

// Test Case 9c: (100,25)
pixel_x = 100;
pixel_y = 25;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== 24'h123456 )) begin
        $error("Test 9c: (100,25) FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 9c: (100,25) PASSED");
    end

// Test Case 9d: (200,175)
pixel_x = 200;
pixel_y = 175;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== 24'h123456 )) begin
        $error("Test 9d: (200,175) FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 9d: (200,175) PASSED");
    end
    
// Test Case 10: Horizontal crosshair detection
pixel_x = 152;
pixel_y = 100;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 1) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 1) || (rgb_out !== CROSSHAIR_COLOR)) begin
        $error("Test 10: Horizontal crosshair detection FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 10: Horizontal crosshair detection PASSED");
    end
    
// Test Case 11: Vertical crosshair detection
pixel_x = 150;
pixel_y = 102;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 1) || (uut.crosshair_detected !== 1) || (rgb_out !== CROSSHAIR_COLOR)) begin
        $error("Test 11: Vertical crosshair detection FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 11: Vertical crosshair detection PASSED");
    end                                           

// Test Case 12: Center pixel detection
pixel_y = 100;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 1) ||
   (uut.vertical_crosshair !== 1) || (uut.crosshair_detected !== 1) || (rgb_out !== CROSSHAIR_COLOR)) begin
        $error("Test 12: Center pixel detection FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 12: Center pixel detection PASSED");
    end
    
// Test Case 13: Crosshair endpoints

// Test Case 13a: (145, 100) Left
pixel_x = 150 - CROSSHAIR_SIZE;
pixel_y = 100;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 1) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 1) || (rgb_out !== CROSSHAIR_COLOR)) begin
        $error("Test 13a: (%0d,%0d) left FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                pixel_x, pixel_y, uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 13a: (%0d,%0d) left PASSED", pixel_x, pixel_y);
    end

// Test Case 13b: (155, 100) right
pixel_x = 150 + CROSSHAIR_SIZE;
pixel_y = 100;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 1) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 1) || (rgb_out !== CROSSHAIR_COLOR)) begin
        $error("Test 13b: (%0d,%0d) right FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                pixel_x, pixel_y, uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 13b: (%0d,%0d) right PASSED", pixel_x, pixel_y);
    end
    
// Test Case 13c: (150,95) top
pixel_x = 150;
pixel_y = 100 - CROSSHAIR_SIZE;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 1) || (uut.crosshair_detected !== 1) || (rgb_out !== CROSSHAIR_COLOR)) begin
        $error("Test 13c: (%0d,%0d) top FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                pixel_x, pixel_y, uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 13c: (%0d,%0d) top PASSED", pixel_x, pixel_y);
    end
    
// Test Case 13d: (150,105) bottom
pixel_x = 150;
pixel_y = 100 + CROSSHAIR_SIZE;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 1) || (uut.crosshair_detected !== 1) || (rgb_out !== CROSSHAIR_COLOR)) begin
        $error("Test 13d: (%0d,%0d) bottom FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                pixel_x, pixel_y, uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 13d: (%0d,%0d) bottom PASSED", pixel_x, pixel_y);
    end
    
// Test Case 14: Outside crosshair endpoints

// Test Case 14a: (144, 100) Left
pixel_x = 150 - CROSSHAIR_SIZE - 1;
pixel_y = 100;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== 24'h123456)) begin
        $error("Test 14a: (%0d,%0d) left FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                pixel_x, pixel_y, uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 14a: (%0d,%0d) left PASSED", pixel_x, pixel_y);
    end

// Test Case 14b: (156, 100) right
pixel_x = 150 + CROSSHAIR_SIZE + 1;
pixel_y = 100;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== 24'h123456)) begin
        $error("Test 14b: (%0d, %0d) right FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                pixel_x, pixel_y, uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 14b: (%0d,%0d) right PASSED", pixel_x, pixel_y);
    end
    
// Test Case 14c: (150,94) top
pixel_x = 150;
pixel_y = 100 - CROSSHAIR_SIZE - 1;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== 24'h123456)) begin
        $error("Test 14c: (%0d,%0d) top FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                pixel_x, pixel_y, uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 14c: (%0d,%0d) top PASSED", pixel_x, pixel_y);
    end
    
// Test Case 14d: (150,106) bottom
pixel_x = 150;
pixel_y = 100 + CROSSHAIR_SIZE + 1;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (150 - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (150 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (100 - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (100 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== 24'h123456)) begin
        $error("Test 14d: (%0d,%0d) bottom FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                pixel_x, pixel_y, uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 14d: (%0d,%0d) bottom PASSED", pixel_x, pixel_y);
    end

// Test Case 15: Minimum boundary

// Test Case 15a: (1, 3) left clamp
pixel_x = 1;
pixel_y = 3;
pixel_valid = 1;
rgb_in = 24'h123456;
x_min = 0;
x_max = 4;
y_min = 0;
y_max = 6;
object_valid = 1;
x_center = 2;
y_center = 3;
center_valid = 1;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== 0) || (uut.crosshair_x_max !== (2 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== 0) || (uut.crosshair_y_max !== (3 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 1) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 1) || (rgb_out !== CROSSHAIR_COLOR)) begin
        $error("Test 15a: (1,3) left clamp FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 15a: (1,3) left clamp PASSED");
    end
    
// Test Case 15b: (2, 1) top clamp
pixel_x = 2;
pixel_y = 1;
pixel_valid = 1;
rgb_in = 24'h123456;
x_min = 0;
x_max = 4;
y_min = 0;
y_max = 6;
object_valid = 1;
x_center = 2;
y_center = 3;
center_valid = 1;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== 0) || (uut.crosshair_x_max !== (2 + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== 0) || (uut.crosshair_y_max !== (3 + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 1) || (uut.crosshair_detected !== 1) || (rgb_out !== CROSSHAIR_COLOR)) begin
        $error("Test 15b: (2,1) top clamp FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 15b: (2,1) top clamp PASSED");
    end
    
// Test Case 16: Maximum boundary

// Test Case 16a: (1276, 717) right clamp
pixel_x = H_ACTIVE - 4;
pixel_y = V_ACTIVE - 3;
pixel_valid = 1;
rgb_in = 24'h123456;
x_min = H_ACTIVE - 5;
x_max = H_ACTIVE - 1;
y_min = V_ACTIVE - 5;
y_max = V_ACTIVE - 1;
object_valid = 1;
x_center = H_ACTIVE - 3;
y_center = V_ACTIVE - 3;
center_valid = 1;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (x_center - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (H_ACTIVE-1)) ||
   (uut.crosshair_y_min !== (y_center - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (V_ACTIVE-1)) || (uut.horizontal_crosshair !== 1) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 1) || (rgb_out !== CROSSHAIR_COLOR)) begin
        $error("Test 16a: (%0d,%0d) right clamp FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                pixel_x, pixel_y, uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 16a: (%0d,%0d) right clamp PASSED", pixel_x, pixel_y);
    end
    
// Test Case 16b: (1277, 716) bottom clamp
pixel_x = H_ACTIVE - 3;
pixel_y = V_ACTIVE - 4;
pixel_valid = 1;
rgb_in = 24'h123456;
x_min = H_ACTIVE - 5;
x_max = H_ACTIVE - 1;
y_min = V_ACTIVE - 5;
y_max = V_ACTIVE - 1;
object_valid = 1;
x_center = H_ACTIVE - 3;
y_center = V_ACTIVE - 3;
center_valid = 1;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (x_center - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (H_ACTIVE-1)) ||
   (uut.crosshair_y_min !== (y_center - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (V_ACTIVE-1)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 1) || (uut.crosshair_detected !== 1) || (rgb_out !== CROSSHAIR_COLOR)) begin
        $error("Test 16b: (%0d,%0d) bottom clamp FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                 pixel_x, pixel_y, uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 16b: (%0d,%0d) bottom clamp PASSED", pixel_x, pixel_y);
    end

// Test Case 17; Overlay priority
pixel_x = 100;
pixel_y = 55;
pixel_valid = 1;
rgb_in = 24'h123456;
x_min = 100;
x_max = 110;
y_min = 50;
y_max = 60;
object_valid = 1;
x_center = 105;
y_center = 55;
center_valid = 1;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 1) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 1) || (uut.crosshair_x_min !== (x_center - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (x_center + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (y_center - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (y_center + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 1) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 1) || (rgb_out !== CROSSHAIR_COLOR)) begin
        $error("Test 17: Overlay priority FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 17: Overlay priority PASSED");
    end
    
// Test Case 18: Independent validity handling

// Test Case 18a: Object Valid
pixel_x = 100;
pixel_y = 55;
pixel_valid = 1;
rgb_in = 24'h123456;
x_min = 100;
x_max = 110;
y_min = 50;
y_max = 60;
object_valid = 1;
x_center = 105;
y_center = 55;
center_valid = 0;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 1) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 1) || (uut.crosshair_x_min !== (x_center - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (x_center + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (y_center - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (y_center + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 1) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== BOX_COLOR)) begin
        $error("Test 18a: Object Valid FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 18a: Object Valid PASSED");
    end

// Test Case 18b: Center Valid
pixel_x = 100;
pixel_y = 55;
pixel_valid = 1;
rgb_in = 24'h123456;
x_min = 100;
x_max = 110;
y_min = 50;
y_max = 60;
object_valid = 0;
x_center = 105;
y_center = 55;
center_valid = 1;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 1) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (x_center - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (x_center + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (y_center - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (y_center + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 1) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 1) || (rgb_out !== CROSSHAIR_COLOR)) begin
        $error("Test 18b: Center Valid FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 18b: Center Valid PASSED");
    end 
                                   
// Test Case 19: Degenerate bounding boxes

// Test Case 19a: Single-pixel bounding box
pixel_x = 400;
pixel_y = 300;
pixel_valid = 1;
rgb_in = 24'h123456;
x_min = 400;
x_max = 400;
y_min = 300;
y_max = 300;
object_valid = 1;
x_center = 400;
y_center = 300;
center_valid = 0;
#10;
if((uut.top_edge !== 1) || (uut.bottom_edge !== 1) || (uut.left_edge !== 1) || (uut.right_edge !== 1) || 
   (uut.box_detected !== 1) || (uut.crosshair_x_min !== (x_center - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (x_center + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (y_center - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (y_center + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 1) ||
   (uut.vertical_crosshair !== 1) || (uut.crosshair_detected !== 0) || (rgb_out !== BOX_COLOR)) begin
        $error("Test 19a: Single-pixel bounding box FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 19a: Single-pixel bounding box PASSED");
    end

// Test Case 19b: Horizontal line
pixel_x = 390;
pixel_y = 300;
pixel_valid = 1;
rgb_in = 24'h123456;
x_min = 380;
x_max = 420;
y_min = 300;
y_max = 300;
object_valid = 1;
x_center = 400;
y_center = 300;
center_valid = 1;
#10;
if((uut.top_edge !== 1) || (uut.bottom_edge !== 1) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 1) || (uut.crosshair_x_min !== (x_center - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (x_center + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (y_center - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (y_center + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== BOX_COLOR)) begin
        $error("Test 19b: Horizontal line FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 19b: Horizontal line PASSED");
    end    

// Test Case 19c: Vertical line
pixel_x = 400;
pixel_y = 290;
pixel_valid = 1;
rgb_in = 24'h123456;
x_min = 400;
x_max = 400;
y_min = 280;
y_max = 320;
object_valid = 1;
x_center = 400;
y_center = 300;
center_valid = 1;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 1) || (uut.right_edge !== 1) || 
   (uut.box_detected !== 1) || (uut.crosshair_x_min !== (x_center - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (x_center + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (y_center - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (y_center + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== BOX_COLOR)) begin
        $error("Test 19c: Vertical line FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 19c: Vertical line PASSED");
    end
    
// Test Case 20: Dynamic input changes

// Test Case 20a: Initial bounding box detection
pixel_x = 400;
pixel_y = 300;
pixel_valid = 1;
rgb_in = 24'h123456;
x_min = 300;
x_max = 400;
y_min = 200;
y_max = 300;
object_valid = 1;
x_center = 350;
y_center = 250;
center_valid = 1;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 1) || (uut.left_edge !== 0) || (uut.right_edge !== 1) || 
   (uut.box_detected !== 1) || (uut.crosshair_x_min !== (x_center - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (x_center + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (y_center - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (y_center + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== BOX_COLOR)) begin
        $error("Test 20a: Initial bounding box detection FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 20a: Initial bounding box detection PASSED");
    end

// Test Case 20b: Bounding box to crosshair transition
pixel_x = 400;
pixel_y = 300;
pixel_valid = 1;
rgb_in = 24'h123456;
x_min = 350;
x_max = 450;
y_min = 250;
y_max = 350;
object_valid = 1;
x_center = 400;
y_center = 300;
center_valid = 1;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (x_center - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (x_center + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (y_center - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (y_center + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 1) ||
   (uut.vertical_crosshair !== 1) || (uut.crosshair_detected !== 1) || (rgb_out !== CROSSHAIR_COLOR)) begin
        $error("Test 20b: Bounding box to crosshair transition FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 20b: Bounding box to crosshair transition PASSED");
    end
    
// Test Case 20c: Overlay to original RGB transition
pixel_x = 400;
pixel_y = 300;
pixel_valid = 1;
rgb_in = 24'h123456;
x_min = 450;
x_max = 550;
y_min = 350;
y_max = 450;
object_valid = 1;
x_center = 500;
y_center = 400;
center_valid = 1;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (x_center - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (x_center + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (y_center - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (y_center + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== rgb_in)) begin
        $error("Test 20c: Overlay to original RGB transition FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 20c: Overlay to original RGB transition PASSED");
    end
    
// Test Case 20d: Dynamic RGB Passthrough
rgb_in = 24'hABCDEF;
#10;
if((uut.top_edge !== 0) || (uut.bottom_edge !== 0) || (uut.left_edge !== 0) || (uut.right_edge !== 0) || 
   (uut.box_detected !== 0) || (uut.crosshair_x_min !== (x_center - CROSSHAIR_SIZE)) || (uut.crosshair_x_max !== (x_center + CROSSHAIR_SIZE)) ||
   (uut.crosshair_y_min !== (y_center - CROSSHAIR_SIZE)) || (uut.crosshair_y_max !== (y_center + CROSSHAIR_SIZE)) || (uut.horizontal_crosshair !== 0) ||
   (uut.vertical_crosshair !== 0) || (uut.crosshair_detected !== 0) || (rgb_out !== 24'hABCDEF)) begin
        $error("Test 20d: Dynamic RGB Passthrough FAILED: top_edge=%0d, bottom_edge=%0d, left_edge=%0d, right_edge=%0d, \
                box_detected=%0d, crosshair_x_min=%0d, crosshair_x_max=%0d, crosshair_y_min=%0d, crosshair_y_max=%0d, \
                horizontal_crosshair=%0d, vertical_crosshair=%0d, crosshair_detected=%0d, rgb_out=0x%06h",
                uut.top_edge, uut.bottom_edge, uut.left_edge, uut.right_edge, uut.box_detected, uut.crosshair_x_min,
                uut.crosshair_x_max, uut.crosshair_y_min, uut.crosshair_y_max, uut.horizontal_crosshair, uut.vertical_crosshair,
                uut.crosshair_detected, rgb_out);
        error_count = error_count + 1;
    end else begin
        $display("TEST 20d: Dynamic RGB Passthrough PASSED");
    end
        
//Final TB Summary
if(error_count == 0) begin
    $display("ALL TESTS PASSED");
end else begin
    $display("TESTBENCH FAILED - TOTAL ERRORS: %0d", error_count);
end
$finish;                        
end            
endmodule
