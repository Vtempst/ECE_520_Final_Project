`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/05/2026 12:19:49 PM
// Design Name: 
// Module Name: tb_object_tracker_top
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


module tb_object_tracker_top();
parameter clk_period = 13.468;
parameter H_ACTIVE = 16;
parameter V_ACTIVE = 12;
parameter VSYNC_POLARITY = 1'b1;
parameter CROSSHAIR_SIZE = 2;
parameter [23:0] BOX_COLOR = 24'h00FF00;
parameter [23:0] CROSSHAIR_COLOR = 24'hFFFFFF;
reg pixel_clk;
reg rst_n;
reg [23:0] rgb_in;
reg de_in;
reg vsync_in;
reg hsync_in;
reg [7:0] r_min;
reg [7:0] r_max;
reg [7:0] g_min;
reg [7:0] g_max;
reg [7:0] b_min;
reg [7:0] b_max;
reg tracker_en;
reg overlay_en;
wire [23:0] rgb_out;
wire de_out;
wire vsync_out;
wire hsync_out;
wire [$clog2(H_ACTIVE)-1:0] x_min;
wire [$clog2(H_ACTIVE)-1:0] x_max;
wire [$clog2(V_ACTIVE)-1:0] y_min;
wire [$clog2(V_ACTIVE)-1:0] y_max;
wire object_valid;
wire [$clog2(H_ACTIVE)-1:0] x_center;
wire [$clog2(V_ACTIVE)-1:0] y_center;
wire center_valid;
wire [31:0] frame_count;

integer error_count = 0;
integer i;
integer errors_before_frame = 0;

object_tracker_top#(
    .H_ACTIVE(H_ACTIVE),
    .V_ACTIVE(V_ACTIVE),
    .VSYNC_POLARITY(VSYNC_POLARITY),
    .CROSSHAIR_SIZE(CROSSHAIR_SIZE),
    .BOX_COLOR(BOX_COLOR),
    .CROSSHAIR_COLOR(CROSSHAIR_COLOR)
) uut (
    .pixel_clk(pixel_clk),
    .rst_n(rst_n),
    .rgb_in(rgb_in),
    .de_in(de_in),
    .vsync_in(vsync_in),
    .hsync_in(hsync_in),
    .r_min(r_min),
    .r_max(r_max),
    .g_min(g_min),
    .g_max(g_max),
    .b_min(b_min),
    .b_max(b_max),
    .tracker_en(tracker_en),
    .overlay_en(overlay_en),
    .rgb_out(rgb_out),
    .de_out(de_out),
    .vsync_out(vsync_out),
    .hsync_out(hsync_out),
    .x_min(x_min),
    .x_max(x_max),
    .y_min(y_min),
    .y_max(y_max),
    .object_valid(object_valid),
    .x_center(x_center),
    .y_center(y_center),
    .center_valid(center_valid),
    .frame_count(frame_count)
    );

initial begin
    pixel_clk = 1'b0;
    forever #(clk_period / 2) pixel_clk = ~pixel_clk;
end

task generate_frame;
    input has_object;
    input integer obj_x_min;
    input integer obj_x_max;
    input integer obj_y_min;
    input integer obj_y_max;
    input [23:0] object_color;
    input [23:0] background_color;
    input check_alignment;
    input check_overlay;
    input integer expected_x_min;
    input integer expected_x_max;
    input integer expected_y_min;
    input integer expected_y_max;
    input integer expected_x_center;
    input integer expected_y_center;
    input expected_object_valid;
    input expected_center_valid;
    reg expected_on_box;
    reg expected_on_crosshair;
    reg [23:0] expected_rgb_out;
    reg expected_color_detected;
    reg expected_frame_start;
    reg expected_frame_end;
    integer x;
    integer y;
    integer expected_blank_x;
    integer expected_blank_y;
    
    begin
        @(negedge pixel_clk);
        vsync_in = VSYNC_POLARITY;
        de_in = 0;
        hsync_in = 0;
        rgb_in = 24'h000000;
        repeat (2) @(posedge pixel_clk);
        @(negedge pixel_clk);
        vsync_in = ~VSYNC_POLARITY;
        repeat (2) @(posedge pixel_clk);
        @(negedge pixel_clk);
        for (y = 0; y < V_ACTIVE; y = y + 1) begin
            for (x = 0; x < H_ACTIVE; x = x + 1) begin
                de_in = 1;
                if (has_object && (x >= obj_x_min) && (x <= obj_x_max) && 
                   (y >= obj_y_min) && (y <= obj_y_max)) begin
                    rgb_in = object_color;
                end else begin
                    rgb_in = background_color;
                end
                if(check_alignment) begin
                    expected_color_detected = tracker_en &&
                        ((rgb_in[23:16] >= r_min) && (rgb_in[23:16] <= r_max) && 
                         (rgb_in[15:8]  >= g_min) && (rgb_in[15:8]  <= g_max) && 
                         (rgb_in[7:0]   >= b_min) && (rgb_in[7:0]   <= b_max));
                    expected_frame_start = (x == 0) && (y == 0);
                    expected_frame_end = (x == (H_ACTIVE - 1)) && (y == (V_ACTIVE - 1));
                    #1;
                    if ((uut.pixel_x !== x) || (uut.pixel_y !== y) || (uut.pixel_valid !== 1'b1) || 
                        (uut.color_detected !== expected_color_detected) || (uut.frame_start !== expected_frame_start) || 
                        (uut.frame_end !== expected_frame_end)) begin
                    $error("Active pixel alignment FAILED: \
                            Expected coordinate=(%0d,%0d), Actual coordinate=(%0d,%0d), \
                            RGB=%06h, pixel_valid=%0d, \
                            Expected color_detected=%0d, Actual color_detected=%0d, \
                            Expected frame_start=%0d, Actual frame_start=%0d, \
                            Expected frame_end=%0d, Actual frame_end=%0d",
                    x, y, uut.pixel_x, uut.pixel_y, rgb_in, uut.pixel_valid, expected_color_detected, uut.color_detected, 
                    expected_frame_start, uut.frame_start, expected_frame_end, uut.frame_end);
                    error_count = error_count + 1;
                    end
                end
                if (check_overlay) begin
                    expected_on_box = (expected_object_valid == 1'b1) && 
                                      (((x == expected_x_min) && (y >= expected_y_min) && (y <= expected_y_max)) ||
                                      ((x == expected_x_max) && (y >= expected_y_min) && (y <= expected_y_max)) ||
                                      ((x >= expected_x_min) && (x <= expected_x_max) && (y == expected_y_min)) ||
                                      ((x >= expected_x_min) && (x <= expected_x_max) && (y == expected_y_max)));  
                    expected_on_crosshair = expected_center_valid &&
                                         (((x >= (expected_x_center - CROSSHAIR_SIZE)) && (x <= (expected_x_center + CROSSHAIR_SIZE)) && (y == expected_y_center)) ||
                                          ((x == expected_x_center) && (y >= (expected_y_center - CROSSHAIR_SIZE)) && (y <= (expected_y_center + CROSSHAIR_SIZE))));
                    if(!tracker_en || !overlay_en) begin
                        expected_rgb_out = rgb_in;
                    end else if(expected_on_crosshair) begin
                        expected_rgb_out = CROSSHAIR_COLOR;
                    end else if(expected_on_box) begin
                        expected_rgb_out = BOX_COLOR;
                    end else begin
                        expected_rgb_out = rgb_in;
                    end
                    #1;
                    if (rgb_out !== expected_rgb_out) begin
                    $error("Overlay verification FAILED: \
                            Coordinate=(%0d,%0d), \
                            rgb_in=%06h, \
                            expected_rgb_out=%06h, rgb_out=%06h, \
                            expected_on_box=%0d, expected_on_crosshair=%0d",
                    x, y, rgb_in, expected_rgb_out, rgb_out, expected_on_box, expected_on_crosshair); 
                    error_count = error_count + 1;
                    end                       
                end
                @(posedge pixel_clk);
                @(negedge pixel_clk);
            end
            // Horizontal blanking
            expected_blank_x = 0;
            expected_blank_y = (y == (V_ACTIVE - 1)) ? 0 : (y + 1);
            de_in = 0;
            rgb_in = 24'h000000;
            hsync_in = 0;
            if (check_alignment)
                check_blanking(expected_blank_x, expected_blank_y, 0);
            @(posedge pixel_clk);
            @(negedge pixel_clk);
            hsync_in = 1;
            if (check_alignment)
                check_blanking(expected_blank_x, expected_blank_y, 1);
            @(posedge pixel_clk);
            @(negedge pixel_clk);
            hsync_in = 0;
            if (check_alignment)
                check_blanking(expected_blank_x, expected_blank_y, 2);
            @(posedge pixel_clk);
            @(negedge pixel_clk);
        end
        // Frame completion
        de_in = 0;
        hsync_in = 0;
        vsync_in = ~VSYNC_POLARITY;
        rgb_in = 24'h000000;
        repeat (2) @(posedge pixel_clk);
        @(negedge pixel_clk);
    end
endtask

task check_blanking;
    input integer expected_x;
    input integer expected_y;
    input integer blanking_phase;
    begin
       #1;
       if((uut.pixel_x !== expected_x) || (uut.pixel_y !== expected_y) || (uut.pixel_valid !== 1'b0) ||
          (uut.color_detected !== 1'b0) || (uut.frame_start !== 1'b0) || (uut.frame_end !== 1'b0) ||
          (rgb_out !== rgb_in)) begin
          $error("Horizontal blanking FAILED: \
                  Phase=%0d, \
                  Expected coordinate=(%0d,%0d), Actual coordinate=(%0d,%0d), \
                  RGB=%06h, Actual RGB=%06h, \
                  pixel_valid=%0d, color_detected=%0d, \
                  frame_start=%0d, frame_end=%0d",
           blanking_phase, 
           expected_x, expected_y, uut.pixel_x, uut.pixel_y, 
           rgb_in, rgb_out, 
           uut.pixel_valid, uut.color_detected,
           uut.frame_start, uut.frame_end);
           error_count = error_count + 1;
       end
    end
endtask

task check_rgb_channels;
    input [23:0] test_rgb;
    input [7:0] expected_red;
    input [7:0] expected_green;
    input [7:0] expected_blue;
    begin
        @(negedge pixel_clk);
        de_in = 1'b0;
        vsync_in = ~VSYNC_POLARITY;
        hsync_in = 1'b0;
        rgb_in = test_rgb;
        #1;
        if((uut.red !== expected_red) || (uut.green !== expected_green) || (uut.blue !== expected_blue) ||
           (uut.pixel_valid !== 1'b0) || (uut.color_detected !== 1'b0) || (rgb_out !== test_rgb)) begin
            $error("Test 3: RGB=%06h FAILED: red=%02h, green=%02h, blue=%02h, pixel_valid=%0d, color_detected=%0d, \
            rgb_out=%06h", 
            test_rgb, uut.red, uut.green, uut.blue, uut.pixel_valid, uut.color_detected, rgb_out);
            error_count = error_count + 1;
        end else begin
            $display("Test 3: RGB=%06h PASSED", test_rgb);
        end
    end
endtask

initial begin
// Test Case 1: Reset
r_min = 8'hC8;
r_max = 8'hFF;
g_min = 8'h00;
g_max = 8'h32;
b_min = 8'h00;
b_max = 8'h32;
rst_n = 1'b0;
rgb_in = 24'h000000;
de_in = 1'b0;
vsync_in = ~VSYNC_POLARITY;
hsync_in = 1'b0;
tracker_en = 1'b1;
overlay_en = 1'b1;
repeat (5) @(posedge pixel_clk);
@(negedge pixel_clk);
// Test Case 1a: Tracking Output Reset
if ((x_min !== 0) || (x_max !==0) || (y_min !== 0) || (y_max !== 0) || (object_valid !== 1'b0) ||
    (x_center !== 0) || (y_center !== 0) || (center_valid !== 1'b0)) begin
    $error("Test 1a: Tracking Output Reset FAILED: x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, object_valid=%0d, \
    x_center=%0d, y_center=%0d, center_valid=%0d", 
    x_min, x_max, y_min, y_max, object_valid, x_center, y_center, center_valid);
    error_count = error_count + 1;
end else begin
    $display("Test 1a: Tracking Output Reset PASSED");
    end

// Test Case 1b: Internal signals Reset    
if ((uut.pixel_x !== 0) || (uut.pixel_y !== 0) || (uut.pixel_valid !== 1'b0) || (uut.frame_start !== 1'b0) || 
    (uut.frame_end !== 1'b0) || (uut.color_detected !== 1'b0) || (uut.red !== 8'h00) || (uut.green !== 8'h00)  || 
    (uut.blue !== 8'h00)) begin
    $error("Test 1b: Internal signals Reset FAILED: pixel_x=%0d, pixel_y=%0d, pixel_valid=%0d, frame_start=%0d, \
    frame_end=%0d, color_detected=%0d, red=%02h, green=%02h, blue=%02h", 
    uut.pixel_x, uut.pixel_y, uut.pixel_valid, uut.frame_start, uut.frame_end, uut.color_detected, uut.red, uut.green, uut.blue);
    error_count = error_count + 1;
end else begin
    $display("Test 1b: Internal signals Reset PASSED");
    end
    
// Test Case 1c: Video outputs Reset
if ((rgb_out !== 24'h000000) || (de_out !== 1'b0) || (vsync_out !== ~VSYNC_POLARITY) || (hsync_out !== 1'b0)) begin
    $error("Test 1c: Video outputs Reset FAILED: rgb_out=%06h, de_out=%0d, vsync_out=%0d, hsync_out=%0d", 
    rgb_out, de_out, vsync_out, hsync_out);
    error_count = error_count + 1;
end else begin
    $display("Test 1c: Video outputs Reset PASSED");
    end
    
// Test Case 1d: Frame counter Reset
if(frame_count !== 32'd0) begin
    $error("Test 1d: Frame counter Reset FAILED: frame_count=%0d",
    frame_count);
    error_count = error_count + 1;
end else begin
    $display("Test 1d: Frame counter Reset PASSED");
    end
rst_n = 1'b1;

// Test Case 2: Video sync passthrough
for (i = 0; i < 8; i = i + 1) begin
    @(negedge pixel_clk);
    de_in = i[2];
    vsync_in = i[1];
    hsync_in = i[0];
    #1;
    if ((de_out !== de_in) || (vsync_out !== vsync_in) || (hsync_out !== hsync_in)) begin
        $error("Test 2: Video sync cycle %0d FAILED: de_out=%0d, vsync_out=%0d, hsync_out=%0d", 
        i, de_out, vsync_out, hsync_out);
        error_count = error_count + 1;
    end else begin
        $display("Test 2: Video sync cycle %0d PASSED", i);
        end   
    end
@(negedge pixel_clk);
de_in = 0;
vsync_in = ~VSYNC_POLARITY;
hsync_in = 0;

// Test Case 3: RGB channel separation
check_rgb_channels(24'h000000, 8'h00, 8'h00, 8'h00); // black
check_rgb_channels(24'hFF0000, 8'hFF, 8'h00, 8'h00); // red           
check_rgb_channels(24'h00FF00, 8'h00, 8'hFF, 8'h00); // green            
check_rgb_channels(24'h0000FF, 8'h00, 8'h00, 8'hFF); // blue            
check_rgb_channels(24'hFFFFFF, 8'hFF, 8'hFF, 8'hFF); // white           
check_rgb_channels(24'hA53C17, 8'hA5, 8'h3C, 8'h17); // mixed           
check_rgb_channels(24'h123456, 8'h12, 8'h34, 8'h56); // background                     

// Test Case 4: Pixel and RGB Alignment
errors_before_frame = error_count;
generate_frame(1'b1, 4, 10, 3, 7, 24'hFF0000, 24'h123456, 1'b1, 1'b0, 0, 0, 0, 0, 0, 0, 1'b0, 1'b0);
if(error_count == errors_before_frame) begin
    $display("Test 4: Pixel and RGB Alignment PASSED");
end else begin
    $display("Test 4: Pixel and RGB Alignment FAILED");
end

// Test Case 5: Frame without an object
errors_before_frame = error_count;
generate_frame(1'b0, 0, 0, 0, 0, 24'hFF0000, 24'h123456, 1'b1, 1'b0, 0, 0, 0, 0, 0, 0, 1'b0, 1'b0);

// Verifying tracking outputs
if ((x_min !== 0) || (x_max !== 0) || (y_min !== 0) || (y_max !== 0) ||
    (object_valid !== 1'b0) || (center_valid !== 1'b0) || (x_center !== 0) || (y_center !== 0)) begin
    $error("Test 5: Tracking outputs FAILED: x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, \
    object_valid=%0d, center_valid=%0d, x_center=%0d, y_center=%0d", 
    x_min, x_max, y_min, y_max, object_valid, center_valid, x_center, y_center);
    error_count = error_count + 1;
end else begin
    $display("Test 5: Tracking outputs PASSED");
    end
    
// checks whether the entire test passed
if(error_count == errors_before_frame) begin
    $display("Test 5: Frame without an object PASSED");
end else begin
    $display("Test 5: Frame without an object FAILED");
end

// Test Case 6: Frame with an object
errors_before_frame = error_count;
generate_frame(1'b1, 2, 7, 4, 9, 24'hFF0000, 24'h123456, 1'b1, 1'b0, 0, 0, 0, 0, 0, 0, 1'b0, 1'b0);

// Verifying tracking outputs
if ((x_min !== 2) || (x_max !== 7) || (y_min !== 4) || (y_max !== 9) ||
    (object_valid !== 1'b1) || (center_valid !== 1'b1) || (x_center !== 4) || (y_center !== 6)) begin
    $error("Test 6: Tracking outputs FAILED: x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, \
    object_valid=%0d, center_valid=%0d, x_center=%0d, y_center=%0d", 
    x_min, x_max, y_min, y_max, object_valid, center_valid, x_center, y_center);
    error_count = error_count + 1;
end else begin
    $display("Test 6: Tracking outputs PASSED");
    end
    
// checks whether the entire test passed
if(error_count == errors_before_frame) begin
    $display("Test 6: Frame with an object PASSED");
end else begin
    $display("Test 6: Frame with an object FAILED");
end

// Test Case 7: Previous-frame overlay verification
errors_before_frame = error_count;
generate_frame(1'b1, 2, 7, 4, 9, 24'hFF0000, 24'h123456, 1'b1, 1'b1, 2, 7, 4, 9, 4, 6, 1'b1, 1'b1);

// Verifying tracking outputs
if ((x_min !== 2) || (x_max !== 7) || (y_min !== 4) || (y_max !== 9) ||
    (object_valid !== 1'b1) || (center_valid !== 1'b1) || (x_center !== 4) || (y_center !== 6)) begin
    $error("Test 7: Tracking outputs FAILED: x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, \
    object_valid=%0d, center_valid=%0d, x_center=%0d, y_center=%0d", 
    x_min, x_max, y_min, y_max, object_valid, center_valid, x_center, y_center);
    error_count = error_count + 1;
end else begin
    $display("Test 7: Tracking outputs PASSED");
    end
    
// checks whether the entire test passed
if(error_count == errors_before_frame) begin
    $display("Test 7: Previous-frame overlay verification PASSED");
end else begin
    $display("Test 7: Previous-frame overlay verification FAILED");
end

// Test Case 8: Moving object verification
errors_before_frame = error_count;
generate_frame(1'b1, 9, 14, 1, 5, 24'hFF0000, 24'h123456, 1'b1, 1'b1, 2, 7, 4, 9, 4, 6, 1'b1, 1'b1);

// Verifying tracking outputs
if ((x_min !== 9) || (x_max !== 14) || (y_min !== 1) || (y_max !== 5) ||
    (object_valid !== 1'b1) || (center_valid !== 1'b1) || (x_center !== 11) || (y_center !== 3)) begin
    $error("Test 8: Tracking outputs FAILED: x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, \
    object_valid=%0d, center_valid=%0d, x_center=%0d, y_center=%0d", 
    x_min, x_max, y_min, y_max, object_valid, center_valid, x_center, y_center);
    error_count = error_count + 1;
end else begin
    $display("Test 8: Tracking outputs PASSED");
    end

// checks whether the entire test passed
if(error_count == errors_before_frame) begin
    $display("Test 8: Moving object verification PASSED");
end else begin
    $display("Test 8: Moving object verification FAILED");
end

// Test Case 9: Object disappears
errors_before_frame = error_count;
generate_frame(1'b0, 0, 0, 0, 0, 24'hFF0000, 24'h123456, 1'b1, 1'b1, 9, 14, 1, 5, 11, 3, 1'b1, 1'b1);

// Verifying tracking outputs
if ((x_min !== 0) || (x_max !== 0) || (y_min !== 0) || (y_max !== 0) ||
    (object_valid !== 1'b0) || (center_valid !== 1'b0) || (x_center !== 0) || (y_center !== 0)) begin
    $error("Test 9: Tracking outputs FAILED: x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, \
    object_valid=%0d, center_valid=%0d, x_center=%0d, y_center=%0d", 
    x_min, x_max, y_min, y_max, object_valid, center_valid, x_center, y_center);
    error_count = error_count + 1;
end else begin
    $display("Test 9: Tracking outputs PASSED");
    end

// checks whether the entire test passed
if(error_count == errors_before_frame) begin
    $display("Test 9: Object disappears PASSED");
end else begin
    $display("Test 9: Object disappears FAILED");
end

// Test Case 10: Overlay removed
errors_before_frame = error_count;
generate_frame(1'b0, 0, 0, 0, 0, 24'hFF0000, 24'h123456, 1'b1, 1'b1, 0, 0, 0, 0, 0, 0, 1'b0, 1'b0);

// Verifying tracking outputs
if ((x_min !== 0) || (x_max !== 0) || (y_min !== 0) || (y_max !== 0) ||
    (object_valid !== 1'b0) || (center_valid !== 1'b0) || (x_center !== 0) || (y_center !== 0)) begin
    $error("Test 10: Tracking outputs FAILED: x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, \
    object_valid=%0d, center_valid=%0d, x_center=%0d, y_center=%0d", 
    x_min, x_max, y_min, y_max, object_valid, center_valid, x_center, y_center);
    error_count = error_count + 1;
end else begin
    $display("Test 10: Tracking outputs PASSED");
    end

// checks whether the entire test passed
if(error_count == errors_before_frame) begin
    $display("Test 10: Overlay removed PASSED");
end else begin
    $display("Test 10: Overlay removed FAILED");
end       

// Test case 11: Threshold reconfiguration
de_in = 0;
r_min = 0;
r_max = 50;
g_min = 0;
g_max = 50;
b_min = 200;
b_max = 255;

// Test case 11a: Reject previously detected color
errors_before_frame = error_count;
generate_frame(1'b1, 3, 9, 2, 8, 24'hFF0000, 24'h123456, 1'b1, 1'b1, 0, 0, 0, 0, 0, 0, 1'b0, 1'b0);

// Verifying tracking outputs
if ((x_min !== 0) || (x_max !== 0) || (y_min !== 0) || (y_max !== 0) ||
    (object_valid !== 1'b0) || (center_valid !== 1'b0) || (x_center !== 0) || (y_center !== 0)) begin
    $error("Test 11: Tracking outputs FAILED: x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, \
    object_valid=%0d, center_valid=%0d, x_center=%0d, y_center=%0d", 
    x_min, x_max, y_min, y_max, object_valid, center_valid, x_center, y_center);
    error_count = error_count + 1;
end else begin
    $display("Test 11: Tracking outputs PASSED");
    end
    
// checks whether the entire test passed
if(error_count == errors_before_frame) begin
    $display("Test 11a: Reject previously detected color PASSED");
end else begin
    $display("Test 11a: Reject previously detected color FAILED");
end

// Test case 11b: Detect new target color
errors_before_frame = error_count;
generate_frame(1'b1, 3, 9, 2, 8, 24'h0000FF, 24'h123456, 1'b1, 1'b1, 0, 0, 0, 0, 0, 0, 1'b0, 1'b0);

// Verifying tracking outputs
if ((x_min !== 3) || (x_max !== 9) || (y_min !== 2) || (y_max !== 8) ||
    (object_valid !== 1'b1) || (center_valid !== 1'b1) || (x_center !== 6) || (y_center !== 5)) begin
    $error("Test 11b: Tracking outputs FAILED: x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, \
    object_valid=%0d, center_valid=%0d, x_center=%0d, y_center=%0d", 
    x_min, x_max, y_min, y_max, object_valid, center_valid, x_center, y_center);
    error_count = error_count + 1;
end else begin
    $display("Test 11b: Tracking outputs PASSED");
    end
    
// checks whether the entire test passed
if(error_count == errors_before_frame) begin
    $display("Test 11b: Detect new target color PASSED");
end else begin
    $display("Test 11b: Detect new target color FAILED");
end

// Test case 11c: New target color overlay
errors_before_frame = error_count;
generate_frame(1'b1, 3, 9, 2, 8, 24'h0000FF, 24'h123456, 1'b1, 1'b1, 3, 9, 2, 8, 6, 5, 1'b1, 1'b1);

// Verifying tracking outputs
if ((x_min !== 3) || (x_max !== 9) || (y_min !== 2) || (y_max !== 8) ||
    (object_valid !== 1'b1) || (center_valid !== 1'b1) || (x_center !== 6) || (y_center !== 5)) begin
    $error("Test 11c: Tracking outputs FAILED: x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, \
    object_valid=%0d, center_valid=%0d, x_center=%0d, y_center=%0d", 
    x_min, x_max, y_min, y_max, object_valid, center_valid, x_center, y_center);
    error_count = error_count + 1;
end else begin
    $display("Test 11c: Tracking outputs PASSED");
    end
    
// checks whether the entire test passed
if(error_count == errors_before_frame) begin
    $display("Test 11c: New target color overlay PASSED");
end else begin
    $display("Test 11c: New target color overlay FAILED");
end               

// Test Case 12a: Frame counter
if(frame_count !== 32'd10) begin
    $error("Test 12a: Frame counter FAILED: frame_count=%0d",
    frame_count);
    error_count = error_count + 1;
end else begin
    $display("Test 12a: Frame counter PASSED");
    end

// Test Case 12b: Frame counter does not increment during idle clock cycles
de_in = 1'b0;
repeat (10) @(posedge pixel_clk);
@(negedge pixel_clk);
if(frame_count !== 32'd10) begin
    $error("Test 12b: Frame counter holds FAILED: frame_count=%0d",
    frame_count);
    error_count = error_count + 1;
end else begin
    $display("Test 12b: Frame counter holds PASSED");
    end

// Test Case 12c: Frame counter after another frame increment
generate_frame(1'b1, 3, 9, 2, 8, 24'h0000FF, 24'h123456, 1'b1, 1'b1, 3, 9, 2, 8, 6, 5, 1'b1, 1'b1);
if(frame_count !== 32'd11) begin
    $error("Test 12c: Frame counter after frame increment FAILED: frame_count=%0d",
    frame_count);
    error_count = error_count + 1;
end else begin
    $display("Test 12c: Frame counter after frame increment PASSED");
    end
    
// Test Case 13: Overlay disabled while tracking enabled
tracker_en = 1'b1;
overlay_en = 1'b0;
errors_before_frame = error_count;
generate_frame(1'b1, 8, 12, 4, 8, 24'h0000FF, 24'h123456, 1'b1, 1'b1, 3, 9, 2, 8, 6, 5, 1'b1, 1'b1);
// Verifying tracking outputs
if ((x_min !== 8) || (x_max !== 12) || (y_min !== 4) || (y_max !== 8) || (frame_count !== 32'd12) ||
    (object_valid !== 1'b1) || (center_valid !== 1'b1) || (x_center !== 10) || (y_center !== 6)) begin
    $error("Test 13: Tracking outputs FAILED: x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, frame_count=%0d, \
    object_valid=%0d, center_valid=%0d, x_center=%0d, y_center=%0d", 
    x_min, x_max, y_min, y_max, frame_count, object_valid, center_valid, x_center, y_center);
    error_count = error_count + 1;
end else begin
    $display("Test 13: Tracking outputs PASSED");
    end
// checks whether the entire test passed
if(error_count == errors_before_frame) begin
    $display("Test 13: Overlay disabled while tracking enabled PASSED");
end else begin
    $display("Test 13: Overlay disabled while tracking enabled FAILED");
end 

// Test Case 14: Tracking disabled with an existing object
errors_before_frame = error_count;
tracker_en = 1'b0;
overlay_en = 1'b1;
@(posedge pixel_clk);
@(negedge pixel_clk);
// Verifying tracking outputs
if ((x_min !== 0) || (x_max !== 0) || (y_min !== 0) || (y_max !== 0) || (frame_count !== 32'd12) ||
    (object_valid !== 1'b0) || (center_valid !== 1'b0) || (x_center !== 0) || (y_center !== 0)) begin
    $error("Test 14a: Immediate Tracking disabled outputs FAILED: x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, frame_count=%0d, \
    object_valid=%0d, center_valid=%0d, x_center=%0d, y_center=%0d", 
    x_min, x_max, y_min, y_max, frame_count, object_valid, center_valid, x_center, y_center);
    error_count = error_count + 1;
end else begin
    $display("Test 14a: Immediate Tracking disabled outputs PASSED");
    end
// Test 14b: After generated frame and tracking disabled outputs          
generate_frame(1'b1, 8, 12, 4, 8, 24'h0000FF, 24'h123456, 1'b1, 1'b1, 0, 0, 0, 0, 0, 0, 1'b0, 1'b0);
// Verifying tracking outputs
if ((x_min !== 0) || (x_max !== 0) || (y_min !== 0) || (y_max !== 0) || (frame_count !== 32'd13) ||
    (object_valid !== 1'b0) || (center_valid !== 1'b0) || (x_center !== 0) || (y_center !== 0)) begin
    $error("Test 14b: After generated frame and tracking disabled outputs FAILED: x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, frame_count=%0d, \
    object_valid=%0d, center_valid=%0d, x_center=%0d, y_center=%0d", 
    x_min, x_max, y_min, y_max, frame_count, object_valid, center_valid, x_center, y_center);
    error_count = error_count + 1;
end else begin
    $display("Test 14b: After generated frame tracking disabled outputs PASSED");
    end
// checks whether the entire test passed
if(error_count == errors_before_frame) begin
    $display("Test 14: Tracking disabled with an existing object PASSED");
end else begin
    $display("Test 14: Tracking disabled with an existing object FAILED");
end 

// Test Case 15: Tracking reenabled
tracker_en = 1'b1;
overlay_en = 1'b1;
errors_before_frame = error_count;
generate_frame(1'b1, 4, 10, 2, 6, 24'h0000FF, 24'h123456, 1'b1, 1'b1, 0, 0, 0, 0, 0, 0, 1'b0, 1'b0);
// Verifying tracking outputs
if ((x_min !== 4) || (x_max !== 10) || (y_min !== 2) || (y_max !== 6) || (frame_count !== 32'd14) ||
    (object_valid !== 1'b1) || (center_valid !== 1'b1) || (x_center !== 7) || (y_center !== 4)) begin
    $error("Test 15: Tracking outputs FAILED: x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, frame_count=%0d, \
    object_valid=%0d, center_valid=%0d, x_center=%0d, y_center=%0d", 
    x_min, x_max, y_min, y_max, frame_count, object_valid, center_valid, x_center, y_center);
    error_count = error_count + 1;
end else begin
    $display("Test 15: Tracking outputs PASSED");
    end
// checks whether the entire test passed
if(error_count == errors_before_frame) begin
    $display("Test 15: Tracking reenabled PASSED");
end else begin
    $display("Test 15: Tracking reenabled FAILED");
end

// Test Case 16: Overlay restoration 
tracker_en = 1'b1;
overlay_en = 1'b1;
errors_before_frame = error_count;
generate_frame(1'b1, 4, 10, 2, 6, 24'h0000FF, 24'h123456, 1'b1, 1'b1, 4, 10, 2, 6, 7, 4, 1'b1, 1'b1);
// Verifying tracking outputs
if ((x_min !== 4) || (x_max !== 10) || (y_min !== 2) || (y_max !== 6) || (frame_count !== 32'd15) ||
    (object_valid !== 1'b1) || (center_valid !== 1'b1) || (x_center !== 7) || (y_center !== 4)) begin
    $error("Test 16: Tracking outputs FAILED: x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, frame_count=%0d, \
    object_valid=%0d, center_valid=%0d, x_center=%0d, y_center=%0d", 
    x_min, x_max, y_min, y_max, frame_count, object_valid, center_valid, x_center, y_center);
    error_count = error_count + 1;
end else begin
    $display("Test 16: Tracking outputs PASSED");
    end
// checks whether the entire test passed
if(error_count == errors_before_frame) begin
    $display("Test 16: Overlay restoration PASSED");
end else begin
    $display("Test 16: Overlay restoration FAILED");
end

// Test Case 17: Both controls disabled 
tracker_en = 1'b0;
overlay_en = 1'b0;
errors_before_frame = error_count;
generate_frame(1'b1, 4, 10, 2, 6, 24'h0000FF, 24'h123456, 1'b1, 1'b1, 0, 0, 0, 0, 0, 0, 1'b0, 1'b0);
// Verifying tracking outputs
if ((x_min !== 0) || (x_max !== 0) || (y_min !== 0) || (y_max !== 0) || (frame_count !== 32'd16) ||
    (object_valid !== 1'b0) || (center_valid !== 1'b0) || (x_center !== 0) || (y_center !== 0)) begin
    $error("Test 17: Tracking outputs FAILED: x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, frame_count=%0d, \
    object_valid=%0d, center_valid=%0d, x_center=%0d, y_center=%0d", 
    x_min, x_max, y_min, y_max, frame_count, object_valid, center_valid, x_center, y_center);
    error_count = error_count + 1;
end else begin
    $display("Test 17: Tracking outputs PASSED");
    end
// checks whether the entire test passed
if(error_count == errors_before_frame) begin
    $display("Test 17: Both controls disabled PASSED");
end else begin
    $display("Test 17: Both controls disabled FAILED");
end
tracker_en = 1'b1;
overlay_en = 1'b1;

// Test case 18: Verify outputs after reset
errors_before_frame = error_count;
generate_frame(1'b1, 4, 10, 2, 6, 24'h0000FF, 24'h123456, 1'b1, 1'b1, 0, 0, 0, 0, 0, 0, 1'b0, 1'b0);
// Verifying tracking outputs
if ((x_min !== 4) || (x_max !== 10) || (y_min !== 2) || (y_max !== 6) || (frame_count !== 32'd17) ||
    (object_valid !== 1'b1) || (center_valid !== 1'b1) || (x_center !== 7) || (y_center !== 4)) begin
    $error("Test 18a: Tracking outputs before reset FAILED: x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, frame_count=%0d, \
    object_valid=%0d, center_valid=%0d, x_center=%0d, y_center=%0d", 
    x_min, x_max, y_min, y_max, frame_count, object_valid, center_valid, x_center, y_center);
    error_count = error_count + 1;
end else begin
    $display("Test 18a: Tracking outputs before reset PASSED");
    end
rst_n = 1'b0;
de_in = 1'b0;
vsync_in = ~VSYNC_POLARITY;
hsync_in = 1'b0;
rgb_in = 24'h000000;
repeat (5) @(posedge pixel_clk);
@(negedge pixel_clk);
// Verifying tracking outputs
if ((x_min !== 0) || (x_max !== 0) || (y_min !== 0) || (y_max !== 0) || (frame_count !== 32'd0) ||
    (object_valid !== 1'b0) || (center_valid !== 1'b0) || (x_center !== 0) || (y_center !== 0)) begin
    $error("Test 18b: Tracking outputs after reset FAILED: x_min=%0d, x_max=%0d, y_min=%0d, y_max=%0d, frame_count=%0d, \
    object_valid=%0d, center_valid=%0d, x_center=%0d, y_center=%0d", 
    x_min, x_max, y_min, y_max, frame_count, object_valid, center_valid, x_center, y_center);
    error_count = error_count + 1;
end else begin
    $display("Test 18b: Tracking outputs after reset PASSED");
    end
// Test Case 18c: Internal signals Reset    
if ((uut.pixel_x !== 0) || (uut.pixel_y !== 0) || (uut.pixel_valid !== 1'b0) || (uut.frame_start !== 1'b0) || 
    (uut.frame_end !== 1'b0) || (uut.color_detected !== 1'b0)) begin
    $error("Test 18c: Internal signals Reset FAILED: pixel_x=%0d, pixel_y=%0d, pixel_valid=%0d, frame_start=%0d, \
    frame_end=%0d, color_detected=%0d, red=%02h, green=%02h, blue=%02h", 
    uut.pixel_x, uut.pixel_y, uut.pixel_valid, uut.frame_start, uut.frame_end, uut.color_detected, uut.red, uut.green, uut.blue);
    error_count = error_count + 1;
end else begin
    $display("Test 18c: Internal signals Reset PASSED");
    end    
if(error_count == errors_before_frame) begin
    $display("Test 18: Verify outputs after reset PASSED");
end else begin
    $display("Test 18: Verify outputs after reset FAILED");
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
