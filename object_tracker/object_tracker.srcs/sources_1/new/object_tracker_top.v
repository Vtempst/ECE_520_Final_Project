`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/05/2026 11:22:19 AM
// Design Name: 
// Module Name: object_tracker_top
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


module object_tracker_top#(
parameter H_ACTIVE = 1280,
parameter V_ACTIVE = 720,
parameter VSYNC_POLARITY = 1'b1,
parameter CROSSHAIR_SIZE = 5,
parameter [23:0] BOX_COLOR = 24'h00FF00,
parameter [23:0] CROSSHAIR_COLOR = 24'hFFFFFF
)(
input pixel_clk,
input rst_n,
input [23:0] rgb_in,
input de_in,
input vsync_in,
input hsync_in,
input [7:0] r_min,
input [7:0] r_max,
input [7:0] g_min,
input [7:0] g_max,
input [7:0] b_min,
input [7:0] b_max,
input tracker_en,
input overlay_en,
output wire [23:0] rgb_out,
output wire de_out,
output wire vsync_out,
output wire hsync_out,
output wire [$clog2(H_ACTIVE)-1:0] x_min,
output wire [$clog2(H_ACTIVE)-1:0] x_max,
output wire [$clog2(V_ACTIVE)-1:0] y_min,
output wire [$clog2(V_ACTIVE)-1:0] y_max,
output wire object_valid,
output wire [$clog2(H_ACTIVE)-1:0] x_center,
output wire [$clog2(V_ACTIVE)-1:0] y_center,
output wire center_valid,
output reg [31:0] frame_count,
output wire pixel_result_valid
    );

wire [$clog2(H_ACTIVE)-1:0] pixel_x;
wire [$clog2(V_ACTIVE)-1:0] pixel_y;
wire pixel_valid;
wire frame_start;
wire frame_end;
wire color_detected;
wire [7:0] red;
wire [7:0] green;
wire [7:0] blue;
reg frame_end_d1;
reg frame_end_d2;

pixel_coordinate_generator #(
    .H_ACTIVE(H_ACTIVE),
    .V_ACTIVE(V_ACTIVE),
    .VSYNC_POLARITY(VSYNC_POLARITY)
) pixel_coordinate_generator_insta (
    .pixel_clk(pixel_clk),
    .rst_n(rst_n),
    .vsync(vsync_in),
    .de(de_in),
    .pixel_x(pixel_x),
    .pixel_y(pixel_y),
    .pixel_valid(pixel_valid),
    .frame_start(frame_start),
    .frame_end(frame_end)
    );

color_detector color_detector_insta(
    .red(red),
    .green(green),
    .blue(blue),
    .pixel_valid(pixel_valid && tracker_en),
    .red_min(r_min),
    .red_max(r_max),
    .green_min(g_min),
    .green_max(g_max),
    .blue_min(b_min),
    .blue_max(b_max),
    .color_detected(color_detected)
    );
 
bounding_box_tracker #(
    .H_ACTIVE(H_ACTIVE),
    .V_ACTIVE(V_ACTIVE)
) bounding_box_tracker_insta (
    .pixel_clk(pixel_clk),
    .rst_n(rst_n),
    .pixel_x(pixel_x),
    .pixel_y(pixel_y),
    .color_detected(color_detected),
    .frame_start(frame_start),
    .frame_end(frame_end),
    .x_min(x_min),
    .x_max(x_max),
    .y_min(y_min),
    .y_max(y_max),
    .object_valid(object_valid),
    .tracker_en(tracker_en)
);

object_center_calculator #(
    .H_ACTIVE(H_ACTIVE),
    .V_ACTIVE(V_ACTIVE)
) object_center_calculator_insta (
    .x_min(x_min),
    .x_max(x_max),
    .y_min(y_min),
    .y_max(y_max),
    .object_valid(object_valid),
    .x_center(x_center),
    .y_center(y_center),
    .center_valid(center_valid)
);
    
video_overlay_generator #(
    .H_ACTIVE(H_ACTIVE),
    .V_ACTIVE(V_ACTIVE),
    .CROSSHAIR_SIZE(CROSSHAIR_SIZE),
    .BOX_COLOR(BOX_COLOR),
    .CROSSHAIR_COLOR(CROSSHAIR_COLOR)
) video_overlay_generator_insta (
    .pixel_x(pixel_x),
    .pixel_y(pixel_y),
    .pixel_valid(pixel_valid && overlay_en && tracker_en),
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

assign red = rgb_in[23:16];
assign green = rgb_in[15:8];
assign blue = rgb_in[7:0];

assign de_out = de_in;
assign vsync_out = vsync_in;
assign hsync_out = hsync_in;

always @(posedge pixel_clk) begin
    if(!rst_n) begin
        frame_count <= 0;
    end else if(frame_end) begin
        frame_count <= frame_count + 1;
    end
end

always @(posedge pixel_clk) begin
    if (!rst_n) begin
        frame_end_d1 <= 1'b0;
        frame_end_d2 <= 1'b0;
    end
    else begin
        frame_end_d1 <= frame_end;
        frame_end_d2 <= frame_end_d1;
    end
end

assign pixel_result_valid = frame_end_d2;
    
endmodule
