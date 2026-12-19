`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2026 05:52:17 AM
// Design Name: 
// Module Name: tb_color_detector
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


module tb_color_detector();
reg [7:0] red;
reg [7:0] green;
reg [7:0] blue;
reg pixel_valid;
reg [7:0] red_min;
reg [7:0] red_max;
reg [7:0] green_min;
reg [7:0] green_max;
reg [7:0] blue_min;
reg [7:0] blue_max;
wire color_detected;

integer error_count = 0;

color_detector uut(
    .red(red),
    .green(green),
    .blue(blue),
    .pixel_valid(pixel_valid),
    .red_min(red_min),
    .red_max(red_max),
    .green_min(green_min),
    .green_max(green_max),
    .blue_min(blue_min),
    .blue_max(blue_max),
    .color_detected(color_detected)
    );
    
initial begin
    red = 0;
    green = 0;
    blue = 0;
    
    pixel_valid = 0;
    
    red_min = 150;
    red_max = 230;
    green_min = 10;
    green_max = 80;
    blue_min = 10;
    blue_max = 80;
    
    // Test Case 1: Valid color
    #1;
    red = 200;
    green = 40;
    blue = 30;
    pixel_valid = 1;
    #1;
    if((uut.red_match !== 1) || (uut.green_match !== 1) || (uut.blue_match !== 1) || (color_detected !== 1)) begin
        $error("TEST 1: Color Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 1: Valid Color Detection PASSED");
    end
    
    // Test Case 2: Red below min
    #1;
    red = 149;
    green = 40;
    blue = 30;
    pixel_valid = 1;
    #1;
    if((uut.red_match !== 0) || (uut.green_match !== 1) || (uut.blue_match !== 1) || (color_detected !== 0)) begin
        $error("TEST 2: Red below min Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 2: Red below min Color Detection PASSED");
    end
    
    //Test Case 3: Red above max
    #1;
    red = 231;
    green = 40;
    blue = 30;
    pixel_valid = 1;
    #1;
    if((uut.red_match !== 0) || (uut.green_match !== 1) || (uut.blue_match !== 1) || (color_detected !== 0)) begin
        $error("TEST 3: Red above max Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 3: Red above max Detection PASSED");
    end
    
    //Test Case 4: Green below min
    #1;
    red = 200;
    green = 9;
    blue = 30;
    pixel_valid = 1;
    #1;
    if((uut.red_match !== 1) || (uut.green_match !== 0) || (uut.blue_match !== 1) || (color_detected !== 0)) begin
        $error("TEST 4: Green below min Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 4: Green below min Detection PASSED");
    end
    
    // Test Case 5: Green above max
    #1;
    red = 200;
    green = 81;
    blue = 30;
    pixel_valid = 1;
    #1;
    if((uut.red_match !== 1) || (uut.green_match !== 0) || (uut.blue_match !== 1) || (color_detected !== 0)) begin
        $error("TEST 5: Green above max Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 5: Green above max Detection PASSED");
    end
    
    // Test Case 6: Blue below min
    #1;
    red = 200;
    green = 40;
    blue = 9;
    pixel_valid = 1;
    #1;
    if((uut.red_match !== 1) || (uut.green_match !== 1) || (uut.blue_match !== 0) || (color_detected !== 0)) begin
        $error("TEST 6: Blue below min Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 6: Blue below min Detection PASSED");
    end
    
    // Test Case 7: Blue above max
    #1;
    red = 200;
    green = 40;
    blue = 81;
    pixel_valid = 1;
    #1;
    if((uut.red_match !== 1) || (uut.green_match !== 1) || (uut.blue_match !== 0) || (color_detected !== 0)) begin
        $error("TEST 7: Blue above max Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 7: Blue above max Detection PASSED");
    end
    
    // Test Case 8: Exact min thresholds
    #1;
    red = red_min;
    green = green_min;
    blue = blue_min;
    pixel_valid = 1;
    #1;
    if((uut.red_match !== 1) || (uut.green_match !== 1) || (uut.blue_match !== 1) || (color_detected !== 1)) begin
        $error("TEST 8: Exact min thresholds Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 8: Exact min thresholds Detection PASSED");
    end
    
    // Test Case 9: Exact max threshold
    #1;
    red = red_max;
    green = green_max;
    blue = blue_max;
    pixel_valid = 1;
    #1;
    if((uut.red_match !== 1) || (uut.green_match !== 1) || (uut.blue_match !== 1) || (color_detected !== 1)) begin
        $error("TEST 9: Exact max thresholds Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 9: Exact max thresholds Detection PASSED");
    end
    
    // Test Case 10: Matching color with an invalid pixel
    #1;
    red = 200;
    green = 40;
    blue = 30;
    pixel_valid = 0;
    #1;
    if((uut.red_match !== 1) || (uut.green_match !== 1) || (uut.blue_match !== 1) || (color_detected !== 0)) begin
        $error("TEST 10: Matching color with an invalid pixel Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 10: Matching color with an invalid pixel Detection PASSED");
    end
    
    // Test Case 11: Min greater than max
    #1;
    red = 150;
    green = 40;
    blue = 30;
    pixel_valid = 1;
    red_min = 200;
    red_max = 100;
    #1;
    if((uut.red_match !== 0) || (uut.green_match !== 1) || (uut.blue_match !== 1) || (color_detected !== 0)) begin
        $error("TEST 11: Min greater than max Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 11: Min greater than max Detection PASSED");
    end
    
    // Test Case 12: Min equal to max
    red_min = 150;
    red_max = 150;
    
    // Test Case 12a: RGB (149,40,30)
    #1;
    red = 149;
    green = 40;
    blue = 30;
    pixel_valid = 1;
    #1;
    if((uut.red_match !== 0) || (uut.green_match !== 1) || (uut.blue_match !== 1) || (color_detected !== 0)) begin
        $error("TEST 12a: RGB (149,40,30) FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 12a: RGB (149,40,30) Detection PASSED");
    end
    
    // Test Case 12b: RGB (150,40,30)
    #1;
    red = 150;
    green = 40;
    blue = 30;
    pixel_valid = 1;
    #1;
    if((uut.red_match !== 1) || (uut.green_match !== 1) || (uut.blue_match !== 1) || (color_detected !== 1)) begin
        $error("TEST 12b: RGB (150,40,30) FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 12b: RGB (150,40,30) Detection PASSED");
    end 
    
    // Test Case 12c: RGB (151,40,30)
    #1;
    red = 151;
    green = 40;
    blue = 30;
    pixel_valid = 1;
    #1;
    if((uut.red_match !== 0) || (uut.green_match !== 1) || (uut.blue_match !== 1) || (color_detected !== 0)) begin
        $error("TEST 12c: RGB (151,40,30) Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 12c: RGB (151,40,30) Detection PASSED");
    end
    
    // Test Case 13: Full RGB threshold range
    red_min = 0;
    red_max = 255;
    green_min = 0;
    green_max = 255;
    blue_min = 0;
    blue_max = 255;
    
    // Test Case 13a: RGB (0,0,0)
    #1;
    red = 0;
    green = 0;
    blue = 0;
    pixel_valid = 1;
    #1;
    if((uut.red_match !== 1) || (uut.green_match !== 1) || (uut.blue_match !== 1) || (color_detected !== 1)) begin
        $error("TEST 13a: RGB (0,0,0) Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 13a: RGB (0,0,0) Detection PASSED");
    end
    
    // Test Case 13b: RGB (255,255,255)
    #1;
    red = 255;
    green = 255;
    blue = 255;
    pixel_valid = 1;
    #1;
    if((uut.red_match !== 1) || (uut.green_match !== 1) || (uut.blue_match !== 1) || (color_detected !== 1)) begin
        $error("TEST 13b: RGB (255,255,255) Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 13b: RGB (255,255,255) Detection PASSED");
    end 
    
    // Test Case 13c: RGB (100,150,200)
    #1;
    red = 100;
    green = 150;
    blue = 200;
    pixel_valid = 1;
    #1;
    if((uut.red_match !== 1) || (uut.green_match !== 1) || (uut.blue_match !== 1) || (color_detected !== 1)) begin
        $error("TEST 13c: RGB (100,150,200) Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 13c: RGB (100,150,200) Detection PASSED");
    end
    
    // Test Case 13d: RGB (255,255,255) but pixel invalid
    #1;
    red = 255;
    green = 255;
    blue = 255;
    pixel_valid = 0;
    #1;
    if((uut.red_match !== 1) || (uut.green_match !== 1) || (uut.blue_match !== 1) || (color_detected !== 0)) begin
        $error("TEST 13d: RGB (255,255,255) but invalid pixel Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 13d: RGB (255,255,255) but invalid pixel Detection PASSED");
    end
    
    // Test Case 14: Color Detector response to changes in threshold without
    // changing the incoming RGB pixel
    #1;
    red = 200;
    green = 40;
    blue = 30;
    pixel_valid = 1;
    #1;
    
    // Test Case 14a: Control
    red_min = 150;
    red_max = 230;
    green_min = 10;
    green_max = 80;    
    blue_min = 10;
    blue_max = 80;
    #1;
    
    if((uut.red_match !== 1) || (uut.green_match !== 1) || (uut.blue_match !== 1) || (color_detected !== 1)) begin
        $error("TEST 14a: Control Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 14a: Control Detection PASSED");
    end
    
    // Test Case 14b: Red_min = 210
    red_min = 210;
    red_max = 230;
    green_min = 10;
    green_max = 80;
    blue_min = 10;
    blue_max = 80;
    #1;
    
    if((uut.red_match !== 0) || (uut.green_match !== 1) || (uut.blue_match !== 1) || (color_detected !== 0)) begin
        $error("TEST 14b: red_min = 210 FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 14b: red_min = 210 Detection PASSED");
    end
        
    // Test Case 14c: green_min = 50
    red_min = 150;
    red_max = 230;
    green_min = 50;
    green_max = 80;
    blue_min = 10;
    blue_max = 80;
    #1;
    
    if((uut.red_match !== 1) || (uut.green_match !== 0) || (uut.blue_match !== 1) || (color_detected !== 0)) begin
        $error("TEST 14c: green_min = 50 Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 14c: green_min = 50 Detection PASSED");
    end
        
    // Test Case 14d: blue_min = 40
    red_min = 150;
    red_max = 230;
    green_min = 10;
    green_max = 80;
    blue_min = 40;
    blue_max = 80;
    #1;
    
    if((uut.red_match !== 1) || (uut.green_match !== 1) || (uut.blue_match !== 0) || (color_detected !== 0)) begin
        $error("TEST 14d: blue_min = 40 Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 14d: blue_min = 40 Detection PASSED");
    end
        
    // Test Case 14e: Control again
    red_min = 150;
    red_max = 230;
    green_min = 10;
    green_max = 80;
    blue_min = 10;
    blue_max = 80;
    #1;
    
    if((uut.red_match !== 1) || (uut.green_match !== 1) || (uut.blue_match !== 1) || (color_detected !== 1)) begin
        $error("TEST 14e: control again Detection FAILED, red_match = %0d, green_match = %0d, \
                blue_match = %0d, color_detected=%0d", uut.red_match, uut.green_match, 
                uut.blue_match, color_detected);  
        error_count = error_count + 1;
    end else begin
        $display("TEST 14e: Control again Detection PASSED");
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
