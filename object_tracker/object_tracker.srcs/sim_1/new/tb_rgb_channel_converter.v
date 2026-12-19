`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/05/2026 07:38:41 PM
// Design Name: 
// Module Name: tb_rgb_channel_converter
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


module tb_rgb_channel_converter();
reg [23:0] rgb_in;
wire [23:0] rgb_out;

integer error_count = 0;

rgb_channel_converter uut (
    .rgb_in(rgb_in),
    .rgb_out(rgb_out)
    );

initial begin
// Black
rgb_in = 24'h000000;
#1;
if(rgb_out !== 24'h000000) begin
    $error("RGB Converter FAILED: rgb_in = 0x%06h, rgb_out = 0x%06h", rgb_in, rgb_out);
    error_count = error_count + 1;
end else begin
    $display("RGB 0x%06h passed", rgb_in);
end

// Red
rgb_in = 24'hFF0000;
#1;
if(rgb_out !== 24'hFF0000) begin
    $error("RGB Converter FAILED: rgb_in = 0x%06h, rgb_out = 0x%06h", rgb_in, rgb_out);
    error_count = error_count + 1;
end else begin
    $display("RGB 0x%06h passed", rgb_in);
end

// Green
rgb_in = 24'h00FF00;
#1;
if(rgb_out !== 24'h0000FF) begin
    $error("RGB Converter FAILED: rgb_in = 0x%06h, rgb_out = 0x%06h", rgb_in, rgb_out);
    error_count = error_count + 1;
end else begin
    $display("RGB 0x%06h passed", rgb_in);
end

// Blue
rgb_in = 24'h0000FF;
#1;
if(rgb_out !== 24'h00FF00) begin
    $error("RGB Converter FAILED: rgb_in = 0x%06h, rgb_out = 0x%06h", rgb_in, rgb_out);
    error_count = error_count + 1;
end else begin
    $display("RGB 0x%06h passed", rgb_in);
end

// White
rgb_in = 24'hFFFFFF;
#1;
if(rgb_out !== 24'hFFFFFF) begin
    $error("RGB Converter FAILED: rgb_in = 0x%06h, rgb_out = 0x%06h", rgb_in, rgb_out);
    error_count = error_count + 1;
end else begin
    $display("RGB 0x%06h passed", rgb_in);
end

// Mixed
rgb_in = 24'h123456;
#1;
if(rgb_out !== 24'h125634) begin
    $error("RGB Converter FAILED: rgb_in = 0x%06h, rgb_out = 0x%06h", rgb_in, rgb_out);
    error_count = error_count + 1;
end else begin
    $display("RGB 0x%06h passed", rgb_in);
end

// Mixed
rgb_in = 24'hABCDEF;
#1;
if(rgb_out !== 24'hABEFCD) begin
    $error("RGB Converter FAILED: rgb_in = 0x%06h, rgb_out = 0x%06h", rgb_in, rgb_out);
    error_count = error_count + 1;
end else begin
    $display("RGB 0x%06h passed", rgb_in);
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
