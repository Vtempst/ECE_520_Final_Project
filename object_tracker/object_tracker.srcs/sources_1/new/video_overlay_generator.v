`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/05/2026 05:30:02 AM
// Design Name: 
// Module Name: video_overlay_generator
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


module video_overlay_generator#(
parameter H_ACTIVE = 1280,
parameter V_ACTIVE = 720,
parameter CROSSHAIR_SIZE = 5,
parameter [23:0] BOX_COLOR = 24'h00FF00, // explicit declared width ensures width remains fixed even when overridden
parameter [23:0] CROSSHAIR_COLOR = 24'hFFFFFF
)(
input [$clog2(H_ACTIVE)-1:0] pixel_x,
input [$clog2(V_ACTIVE)-1:0] pixel_y,
input pixel_valid,
input [23:0] rgb_in,
input [$clog2(H_ACTIVE)-1:0] x_min,
input [$clog2(H_ACTIVE)-1:0] x_max,
input [$clog2(V_ACTIVE)-1:0] y_min,
input [$clog2(V_ACTIVE)-1:0] y_max,
input object_valid,
input [$clog2(H_ACTIVE)-1:0] x_center,
input [$clog2(V_ACTIVE)-1:0] y_center,
input center_valid,
output wire [23:0] rgb_out
    );
    
wire top_edge;
wire bottom_edge;
wire left_edge;
wire right_edge;
wire box_detected;

wire horizontal_crosshair;
wire vertical_crosshair;
wire crosshair_detected;

wire [$clog2(H_ACTIVE)-1:0] crosshair_x_min;
wire [$clog2(H_ACTIVE)-1:0] crosshair_x_max;
wire [$clog2(V_ACTIVE)-1:0] crosshair_y_min;
wire [$clog2(V_ACTIVE)-1:0] crosshair_y_max;

assign top_edge = (pixel_y == y_min) && (x_min <= pixel_x && pixel_x <= x_max);
assign bottom_edge = (pixel_y == y_max) && (x_min <= pixel_x && pixel_x <= x_max);
assign left_edge = (pixel_x == x_min) && (y_min <= pixel_y && pixel_y <= y_max);
assign right_edge = (pixel_x == x_max) && (y_min <= pixel_y && pixel_y <= y_max);

assign box_detected = (top_edge || bottom_edge || left_edge || right_edge ) && (object_valid) && (pixel_valid);

assign crosshair_x_min = (x_center <= CROSSHAIR_SIZE) ? 0 : (x_center - CROSSHAIR_SIZE);
assign crosshair_y_min = (y_center <= CROSSHAIR_SIZE) ? 0 : (y_center - CROSSHAIR_SIZE);
assign crosshair_x_max = (x_center + CROSSHAIR_SIZE >= ((H_ACTIVE)-1)) ? ((H_ACTIVE)-1) : (x_center + CROSSHAIR_SIZE);
assign crosshair_y_max = (y_center + CROSSHAIR_SIZE >= ((V_ACTIVE)-1)) ? ((V_ACTIVE)-1) : (y_center + CROSSHAIR_SIZE);

assign horizontal_crosshair = ((pixel_y == y_center) && (crosshair_x_min <= pixel_x && pixel_x <= crosshair_x_max));
assign vertical_crosshair = ((pixel_x == x_center) && (crosshair_y_min <= pixel_y && pixel_y <= crosshair_y_max));

assign crosshair_detected = (horizontal_crosshair || vertical_crosshair) && (center_valid) && (pixel_valid);

assign rgb_out = crosshair_detected ? CROSSHAIR_COLOR:
                 (box_detected ? BOX_COLOR : rgb_in);

endmodule
