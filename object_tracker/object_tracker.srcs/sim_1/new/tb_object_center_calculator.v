`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/05/2026 04:39:11 AM
// Design Name: 
// Module Name: tb_object_center_calculator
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


module tb_object_center_calculator();
parameter H_ACTIVE = 1280;
parameter V_ACTIVE = 720;

reg [$clog2(H_ACTIVE)-1:0] x_min;
reg [$clog2(H_ACTIVE)-1:0] x_max;
reg [$clog2(V_ACTIVE)-1:0] y_min;
reg [$clog2(V_ACTIVE)-1:0] y_max;
reg object_valid;
wire [$clog2(H_ACTIVE)-1:0] x_center;
wire [$clog2(V_ACTIVE)-1:0] y_center;
wire center_valid;


object_center_calculator #(
    .H_ACTIVE(H_ACTIVE),
    .V_ACTIVE(V_ACTIVE)
) uut (
    .x_min(x_min),
    .x_max(x_max),
    .y_min(y_min),
    .y_max(y_max),
    .object_valid(object_valid),
    .x_center(x_center),
    .y_center(y_center),
    .center_valid(center_valid)
);

integer error_count = 0;

initial begin
    // Test Case 1: Invalid object with zero coordinates
    x_min = 0;
    x_max = 0;
    y_min = 0;
    y_max = 0;
    object_valid = 0;
    #10;
    if((uut.x_sum !== 0) || (uut.y_sum !== 0) || (x_center !== 0) || (y_center !== 0) || 
       (center_valid !== 0)) begin
        $error("TEST 1: Invalid object with zero coordinates FAILED, x_sum = %0d, y_sum = %0d, \
                x_center = %0d, y_center=%0d, center_valid=%0d", uut.x_sum, uut.y_sum, x_center, 
                y_center, center_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 1: Invalid object with zero coordinates PASSED");
    end
    
    // Test Case 2: Valid object with even coordinate sums
    x_min = 100;
    x_max = 200;
    y_min = 50;
    y_max = 150;
    object_valid = 1;
    #10;
    if((uut.x_sum !== 300) || (uut.y_sum !== 200) || (x_center !== 150) || (y_center !== 100) || 
       (center_valid !== 1)) begin
        $error("TEST 2: Valid object with even coordinate sums FAILED, x_sum = %0d, y_sum = %0d, \
                x_center = %0d, y_center=%0d, center_valid=%0d", uut.x_sum, uut.y_sum, x_center, 
                y_center, center_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 2: Valid object with even coordinate sums PASSED");
    end
    
    // Test Case 3: Valid object with odd coordinate sums
    x_min = 100;
    x_max = 201;
    y_min = 50;
    y_max = 151;
    object_valid = 1;
    #10;
    if((uut.x_sum !== 301) || (uut.y_sum !== 201) || (x_center !== 150) || (y_center !== 100) || 
       (center_valid !== 1)) begin
        $error("TEST 3: Valid object with odd coordinate sums FAILED, x_sum = %0d, y_sum = %0d, \
                x_center = %0d, y_center=%0d, center_valid=%0d", uut.x_sum, uut.y_sum, x_center, 
                y_center, center_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 3: Valid object with odd coordinate sums PASSED");
    end
    
    // Test Case 4: Single-pixel object
    x_min = 400;
    x_max = 400;
    y_min = 300;
    y_max = 300;
    object_valid = 1;
    #10;
    if((uut.x_sum !== 800) || (uut.y_sum !== 600) || (x_center !== 400) || (y_center !== 300) || 
       (center_valid !== 1)) begin
        $error("TEST 4: Single-pixel object FAILED, x_sum = %0d, y_sum = %0d, \
                x_center = %0d, y_center=%0d, center_valid=%0d", uut.x_sum, uut.y_sum, x_center, 
                y_center, center_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 4: Single-pixel object PASSED");
    end
    
    // Test Case 5: Object at origin
    x_min = 0;
    x_max = 0;
    y_min = 0;
    y_max = 0;
    object_valid = 1;
    #10;
    if((uut.x_sum !== 0) || (uut.y_sum !== 0) || (x_center !== 0) || (y_center !== 0) || 
       (center_valid !== 1)) begin
        $error("TEST 5: Object at origin FAILED, x_sum = %0d, y_sum = %0d, \
                x_center = %0d, y_center=%0d, center_valid=%0d", uut.x_sum, uut.y_sum, x_center, 
                y_center, center_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 5: Object at origin PASSED");
    end
    
    // Test Case 6: Full-screen bounding box
    x_min = 0;
    x_max = H_ACTIVE - 1;
    y_min = 0;
    y_max = V_ACTIVE - 1;
    object_valid = 1;
    #10;
    if((uut.x_sum !== (H_ACTIVE - 1)) || (uut.y_sum !== (V_ACTIVE - 1)) || (x_center !== ((H_ACTIVE - 1) / 2)) || (y_center !== ((V_ACTIVE - 1) / 2)) || 
       (center_valid !== 1)) begin
        $error("TEST 6: Full-screen bounding box FAILED, x_sum = %0d, y_sum = %0d, \
                x_center = %0d, y_center=%0d, center_valid=%0d", uut.x_sum, uut.y_sum, x_center, 
                y_center, center_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 6: Full-screen bounding box PASSED");
    end
    
    // Test Case 7: Horizontal arithmetic overflow prevention
    x_min = 1200;
    x_max = 1279;
    y_min = 100;
    y_max = 200;
    object_valid = 1;
    #10;
    if((uut.x_sum !== 2479) || (uut.y_sum !== 300) || (x_center !== 1239) || (y_center !== 150) || 
       (center_valid !== 1)) begin
        $error("TEST 7: Horizontal arithmetic overflow prevention FAILED, x_sum = %0d, y_sum = %0d, \
                x_center = %0d, y_center=%0d, center_valid=%0d", uut.x_sum, uut.y_sum, x_center, 
                y_center, center_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 7: Horizontal arithmetic overflow prevention PASSED");
    end
    
    // Test Case 8: Vertical arithmetic overflow prevention
    x_min = 100;
    x_max = 200;
    y_min = 650;
    y_max = 719;
    object_valid = 1;
    #10;
    if((uut.x_sum !== 300) || (uut.y_sum !== 1369) || (x_center !== 150) || (y_center !== 684) || 
       (center_valid !== 1)) begin
        $error("TEST 8: Vertical arithmetic overflow prevention FAILED, x_sum = %0d, y_sum = %0d, \
                x_center = %0d, y_center=%0d, center_valid=%0d", uut.x_sum, uut.y_sum, x_center, 
                y_center, center_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 8: Vertical arithmetic overflow prevention PASSED");
    end
    
    // Test Case 9: Max coordinate values
    x_min = 1279;
    x_max = 1279;
    y_min = 719;
    y_max = 719;
    object_valid = 1;
    #10;
    if((uut.x_sum !== 2558) || (uut.y_sum !== 1438) || (x_center !== 1279) || (y_center !== 719) || 
       (center_valid !== 1)) begin
        $error("TEST 9: Max coordinate values FAILED, x_sum = %0d, y_sum = %0d, \
                x_center = %0d, y_center=%0d, center_valid=%0d", uut.x_sum, uut.y_sum, x_center, 
                y_center, center_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 9: Max coordinate values PASSED");
    end
    
    // Test Case 10: Invalid object with nonzero coordinates
    x_min = 100;
    x_max = 200;
    y_min = 50;
    y_max = 150;
    object_valid = 0;
    #10;
    if((uut.x_sum !== 300) || (uut.y_sum !== 200) || (x_center !== 0) || (y_center !== 0) || 
       (center_valid !== 0)) begin
        $error("TEST 10: Invalid object with nonzero coordinates FAILED, x_sum = %0d, y_sum = %0d, \
                x_center = %0d, y_center=%0d, center_valid=%0d", uut.x_sum, uut.y_sum, x_center, 
                y_center, center_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 10: Invalid object with nonzero coordinates PASSED");
    end
    
    // Test Case 11: Changing coordinates while valid
    
    // Test Case 11a: (150,100)
    x_min = 100;
    x_max = 200;
    y_min = 50;
    y_max = 150;
    object_valid = 1;
    #10;
    if((uut.x_sum !== 300) || (uut.y_sum !== 200) || (x_center !== 150) || (y_center !== 100) || 
       (center_valid !== 1)) begin
        $error("TEST 11a: (150,100) FAILED, x_sum = %0d, y_sum = %0d, \
                x_center = %0d, y_center=%0d, center_valid=%0d", uut.x_sum, uut.y_sum, x_center, 
                y_center, center_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 11a: (150,100) PASSED");
    end
    
    // Test Case 11b: (450, 300)
    x_min = 400;
    x_max = 500;
    y_min = 250;
    y_max = 350;
    #10;
    if((uut.x_sum !== 900) || (uut.y_sum !== 600) || (x_center !== 450) || (y_center !== 300) || 
       (center_valid !== 1)) begin
        $error("TEST 11b: (450, 300) FAILED, x_sum = %0d, y_sum = %0d, \
                x_center = %0d, y_center=%0d, center_valid=%0d", uut.x_sum, uut.y_sum, x_center, 
                y_center, center_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 11b: (450, 300) PASSED");
    end
    
    // Test Case 11c: (850,500)
    x_min = 800;
    x_max = 900;
    y_min = 450;
    y_max = 550;
    #10;
    if((uut.x_sum !== 1700) || (uut.y_sum !== 1000) || (x_center !== 850) || (y_center !== 500) || 
       (center_valid !== 1)) begin
        $error("TEST 11c: (850,500) FAILED, x_sum = %0d, y_sum = %0d, \
                x_center = %0d, y_center=%0d, center_valid=%0d", uut.x_sum, uut.y_sum, x_center, 
                y_center, center_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 11c: (850,500) PASSED");
    end
    
    // Test Case 12: Transition between valid and invalid objects
    
    // Test Case 12a: Valid to invalid transition
    object_valid = 0;
    #10;
    if((uut.x_sum !== 1700) || (uut.y_sum !== 1000) || (x_center !== 0) || (y_center !== 0) || 
       (center_valid !== 0)) begin
        $error("TEST 12a: Valid to invalid transition FAILED, x_sum = %0d, y_sum = %0d, \
                x_center = %0d, y_center=%0d, center_valid=%0d", uut.x_sum, uut.y_sum, x_center, 
                y_center, center_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 12a: Valid to invalid transition PASSED");
    end
    
    // Test Case 12b: Invalid to valid transition
    object_valid = 1;
    #10;
    if((uut.x_sum !== 1700) || (uut.y_sum !== 1000) || (x_center !== 850) || (y_center !== 500) || 
       (center_valid !== 1)) begin
        $error("TEST 12b: Invalid to valid transition FAILED, x_sum = %0d, y_sum = %0d, \
                x_center = %0d, y_center=%0d, center_valid=%0d", uut.x_sum, uut.y_sum, x_center, 
                y_center, center_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 12b: Invalid to valid transition PASSED");
    end
    
    // Test Case 12c: Second valid to invalid transition
    object_valid = 0;
    #10;
    if((uut.x_sum !== 1700) || (uut.y_sum !== 1000) || (x_center !== 0) || (y_center !== 0) || 
       (center_valid !== 0)) begin
        $error("TEST 12c: Second valid to invalid transition FAILED, x_sum = %0d, y_sum = %0d, \
                x_center = %0d, y_center=%0d, center_valid=%0d", uut.x_sum, uut.y_sum, x_center, 
                y_center, center_valid);
        error_count = error_count + 1;
    end else begin
        $display("TEST 12c: Second valid to invalid transition PASSED");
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
