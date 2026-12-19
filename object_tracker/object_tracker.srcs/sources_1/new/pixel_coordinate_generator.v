`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/01/2026 08:19:45 AM
// Design Name: 
// Module Name: pixel_coordinate_generator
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


module pixel_coordinate_generator #(
parameter H_ACTIVE = 1280,
parameter V_ACTIVE = 720,
parameter VSYNC_POLARITY = 1'b1
)(
input pixel_clk, // Clock used to process each incomming pixel
input rst_n,
input vsync,
input de, // data enable - indicates whether the current pixel is visible
output reg [$clog2(H_ACTIVE)-1:0] pixel_x, // current x coordinate
output reg [$clog2(V_ACTIVE)-1:0] pixel_y, // current y coordinate
output wire pixel_valid, // valid pixel coordinate
output wire frame_start, // first active pixel
output wire frame_end // last active pixel
    );
    
reg frame_synced; // vsync worked and frame is at starting position
reg frame_complete; // all active pixels have been processed, no additiona pixels should be accepted

always @(posedge pixel_clk) begin
    if(!rst_n) begin
        pixel_x <= 0;
        pixel_y <= 0;
        frame_synced <= 0;
        frame_complete <= 0;
    end else if(vsync == VSYNC_POLARITY) begin
        pixel_x <= 0;
        pixel_y <= 0;
        frame_synced <= 1;
        frame_complete <= 0;
    end else if(de && frame_synced && !frame_complete) begin
        if(pixel_x == (H_ACTIVE - 1)) begin
            if(pixel_y == (V_ACTIVE - 1)) begin
                pixel_x <= 0;
                pixel_y <= 0;
                frame_complete <= 1;
            end else begin
                pixel_x <= 0;
                pixel_y <= pixel_y + 1;           
            end
        end else begin
            pixel_x <= pixel_x + 1;
        end
    end    
end
// continuous assignments require no storage and conditional signals
assign pixel_valid = (rst_n && de && frame_synced && !frame_complete && (vsync != VSYNC_POLARITY));
assign frame_start = (pixel_valid && (pixel_x == 0) && (pixel_y == 0));
assign frame_end = (pixel_valid && (pixel_x == (H_ACTIVE - 1)) && (pixel_y == (V_ACTIVE - 1)));

endmodule