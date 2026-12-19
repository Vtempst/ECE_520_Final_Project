`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2026 07:19:50 AM
// Design Name: 
// Module Name: bounding_box_tracker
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


module bounding_box_tracker #(
parameter H_ACTIVE = 1280,
parameter V_ACTIVE = 720
)(
input pixel_clk,
input rst_n,
input [$clog2(H_ACTIVE)-1:0] pixel_x,
input [$clog2(V_ACTIVE)-1:0] pixel_y,
input color_detected,
input frame_start,
input frame_end,
input tracker_en,
output reg [$clog2(H_ACTIVE)-1:0] x_min,
output reg [$clog2(H_ACTIVE)-1:0] x_max,
output reg [$clog2(V_ACTIVE)-1:0] y_min,
output reg [$clog2(V_ACTIVE)-1:0] y_max,
//indicates whether an object was 
//detected in the most recently completed frame
output reg object_valid 
    );
//current frame
reg [$clog2(H_ACTIVE)-1:0] x_min_work;
reg [$clog2(H_ACTIVE)-1:0] x_max_work;
reg [$clog2(V_ACTIVE)-1:0] y_min_work;
reg [$clog2(V_ACTIVE)-1:0] y_max_work;
//at least on matching pixel has been processed
//in the current frame
reg object_found;
reg frame_end_d; //store the previous clock cycle's frame_end value


always @(posedge pixel_clk) begin
    if(!rst_n || !tracker_en) begin
        x_min_work <= 0; // overwriting not comparing
        x_max_work <= 0;
        y_min_work <= 0;
        y_max_work <= 0;
        object_found <= 0;
        x_min <= 0;
        x_max <= 0;
        y_min <= 0;
        y_max <= 0;
        object_valid <= 0;
        frame_end_d <= 0;
    end else begin
        frame_end_d <= frame_end;    
        if(color_detected) begin
            if(frame_start || !object_found) begin
                x_min_work <= pixel_x;
                x_max_work <= pixel_x;
                y_min_work <= pixel_y;
                y_max_work <= pixel_y;
                object_found <= 1;
            end else begin
                if(pixel_x < x_min_work) begin
                    x_min_work <= pixel_x;
                end
                if(pixel_x > x_max_work) begin
                    x_max_work <= pixel_x;
                end
                if(pixel_y < y_min_work) begin
                    y_min_work <= pixel_y;
                end
                if(pixel_y > y_max_work) begin
                    y_max_work <= pixel_y;
                end
            end
        end else if(frame_start) begin
            x_min_work <= 0;
            x_max_work <= 0;
            y_min_work <= 0;
            y_max_work <= 0;
            object_found <= 0;
        end
        if(frame_end_d) begin
            if(object_found) begin
                x_min <= x_min_work;
                x_max <= x_max_work;
                y_min <= y_min_work;
                y_max <= y_max_work;
                object_valid <= 1;
            end else begin
                x_min <= 0;
                x_max <= 0;
                y_min <= 0;
                y_max <= 0;
                object_valid <= 0;
            end
        end     
    end
end
endmodule
