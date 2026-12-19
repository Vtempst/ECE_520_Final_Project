`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2026 05:25:35 AM
// Design Name: 
// Module Name: color_detector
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


module color_detector(
input [7:0] red,
input [7:0] green,
input [7:0] blue,
input pixel_valid,
input [7:0] red_min,
input [7:0] red_max,
input [7:0] green_min,
input [7:0] green_max,
input [7:0] blue_min,
input [7:0] blue_max,
output wire color_detected
    );
    
wire red_match;
wire green_match;
wire blue_match;
 
assign red_match = ((red >= red_min) && (red <= red_max));
assign green_match = ((green >= green_min) && (green <= green_max));
assign blue_match = ((blue >= blue_min) && (blue <= blue_max));

assign color_detected = (red_match && green_match && blue_match && pixel_valid);

endmodule
