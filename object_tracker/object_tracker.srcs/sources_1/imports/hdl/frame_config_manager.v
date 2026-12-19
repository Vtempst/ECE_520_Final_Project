`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 01:36:49 AM
// Design Name: 
// Module Name: frame_config_manager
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


module frame_config_manager #(
    parameter VSYNC_POLARITY = 1'b1,
    parameter [49:0] RESET_CONFIG = {2'b00, 8'd200, 8'd255,
                                      8'd0, 8'd50, 8'd0, 8'd50}
)(
    input  wire        pixel_clk,
    input  wire        pixel_rst_n,
    input  wire        vsync,
    input  wire        de,
    input  wire [49:0] config_pixel,
    input  wire        config_valid_pixel,
    output wire        config_accept_pixel,
    output wire        tracker_en,
    output wire        overlay_en,
    output wire [7:0]  r_min,
    output wire [7:0]  r_max,
    output wire [7:0]  g_min,
    output wire [7:0]  g_max,
    output wire [7:0]  b_min,
    output wire [7:0]  b_max
);
    reg [49:0] active_config;

    assign {tracker_en, overlay_en, r_min, r_max, g_min, g_max,
            b_min, b_max} = active_config;

    // Valid/accept handshake is entirely within the pixel clock domain.
    assign config_accept_pixel = pixel_rst_n && config_valid_pixel &&
                                 (vsync == VSYNC_POLARITY) && !de;

    always @(posedge pixel_clk or negedge pixel_rst_n) begin
        if (!pixel_rst_n)
            active_config <= RESET_CONFIG;
        else if (config_accept_pixel)
            active_config <= config_pixel;
    end
endmodule
