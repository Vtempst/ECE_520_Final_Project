`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 01:36:49 AM
// Design Name: 
// Module Name: config_cdc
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


module config_cdc #(
    parameter integer CONFIG_WIDTH = 50
)(
    input  wire                    axi_clk,
    input  wire                    axi_rst_n,
    input  wire                    pixel_clk,
    input  wire                    pixel_rst_n,
    input  wire                    apply_config,
    input  wire [CONFIG_WIDTH-1:0] config_axi,
    output wire                    config_busy,
    output reg  [CONFIG_WIDTH-1:0] config_pixel,
    output reg                     config_valid_pixel,
    input  wire                    config_accept_pixel
);
    reg [CONFIG_WIDTH-1:0] config_hold_axi;
    reg req_axi;
    reg ack_pixel;
    (* ASYNC_REG = "TRUE", SHREG_EXTRACT = "NO" *) reg [1:0] req_sync_pixel;
    (* ASYNC_REG = "TRUE", SHREG_EXTRACT = "NO" *) reg [1:0] ack_sync_axi;

    assign config_busy = req_axi | ack_sync_axi[1];

    // Acknowledge synchronizer (pixel -> AXI).
    always @(posedge axi_clk or negedge axi_rst_n) begin
        if (!axi_rst_n)
            ack_sync_axi <= 2'b00;
        else
            ack_sync_axi <= {ack_sync_axi[0], ack_pixel};
    end

    // Freeze the source payload for the entire handshake.
    always @(posedge axi_clk or negedge axi_rst_n) begin
        if (!axi_rst_n) begin
            req_axi <= 1'b0;
            config_hold_axi <= {CONFIG_WIDTH{1'b0}};
        end
        else if (req_axi && ack_sync_axi[1]) begin
            req_axi <= 1'b0;
        end
        else if (apply_config && !config_busy) begin
            config_hold_axi <= config_axi;
            req_axi <= 1'b1;
        end
    end

    // Request synchronizer (AXI -> pixel).
    always @(posedge pixel_clk or negedge pixel_rst_n) begin
        if (!pixel_rst_n)
            req_sync_pixel <= 2'b00;
        else
            req_sync_pixel <= {req_sync_pixel[0], req_axi};
    end

    // Capture the stable bus only after the synchronized request arrives.
    // Keep valid and data stable until the frame manager accepts them.
    always @(posedge pixel_clk or negedge pixel_rst_n) begin
        if (!pixel_rst_n) begin
            config_pixel <= {CONFIG_WIDTH{1'b0}};
            config_valid_pixel <= 1'b0;
            ack_pixel <= 1'b0;
        end
        else if (!req_sync_pixel[1]) begin
            config_valid_pixel <= 1'b0;
            ack_pixel <= 1'b0;
        end
        else if (!ack_pixel) begin
            if (!config_valid_pixel) begin
                config_pixel <= config_hold_axi;
                config_valid_pixel <= 1'b1;
            end
            else if (config_accept_pixel) begin
                config_valid_pixel <= 1'b0;
                ack_pixel <= 1'b1;
            end
        end
    end
endmodule

