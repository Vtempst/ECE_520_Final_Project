`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 01:36:49 AM
// Design Name: 
// Module Name: snapshot_cdc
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


module snapshot_cdc #(
    parameter integer SNAPSHOT_WIDTH = 97
)(
    input  wire                      axi_clk,
    input  wire                      axi_rst_n,
    input  wire                      pixel_clk,
    input  wire                      pixel_rst_n,
    input  wire                      capture_snapshot,
    output wire                      snapshot_busy,
    output reg                       snapshot_valid,
    output reg  [SNAPSHOT_WIDTH-1:0] snapshot_axi,
    input  wire [SNAPSHOT_WIDTH-1:0] result_pixel,
    input  wire                      pixel_result_valid
);
    reg req_axi;
    reg ack_pixel;
    reg [SNAPSHOT_WIDTH-1:0] snapshot_hold_pixel;
    (* ASYNC_REG = "TRUE", SHREG_EXTRACT = "NO" *) reg [1:0] req_sync_pixel;
    (* ASYNC_REG = "TRUE", SHREG_EXTRACT = "NO" *) reg [1:0] ack_sync_axi;

    assign snapshot_busy = req_axi | ack_sync_axi[1];

    always @(posedge axi_clk or negedge axi_rst_n) begin
        if (!axi_rst_n)
            ack_sync_axi <= 2'b00;
        else
            ack_sync_axi <= {ack_sync_axi[0], ack_pixel};
    end

    // Update the entire AXI snapshot in one clock cycle. Keep the previous
    // snapshot readable while busy; snapshot_valid is sticky until reset.
    always @(posedge axi_clk or negedge axi_rst_n) begin
        if (!axi_rst_n) begin
            req_axi <= 1'b0;
            snapshot_valid <= 1'b0;
            snapshot_axi <= {SNAPSHOT_WIDTH{1'b0}};
        end
        else if (req_axi && ack_sync_axi[1]) begin
            snapshot_axi <= snapshot_hold_pixel;
            snapshot_valid <= 1'b1;
            req_axi <= 1'b0;
        end
        else if (capture_snapshot && !snapshot_busy) begin
            req_axi <= 1'b1;
        end
    end

    always @(posedge pixel_clk or negedge pixel_rst_n) begin
        if (!pixel_rst_n)
            req_sync_pixel <= 2'b00;
        else
            req_sync_pixel <= {req_sync_pixel[0], req_axi};
    end

    // Capture exactly once per request, at the next coherent frame result.
    // Hold the entire payload stable while acknowledgement travels to AXI.
    always @(posedge pixel_clk or negedge pixel_rst_n) begin
        if (!pixel_rst_n) begin
            ack_pixel <= 1'b0;
            snapshot_hold_pixel <= {SNAPSHOT_WIDTH{1'b0}};
        end
        else if (!req_sync_pixel[1]) begin
            ack_pixel <= 1'b0;
        end
        else if (!ack_pixel && pixel_result_valid) begin
            snapshot_hold_pixel <= result_pixel;
            ack_pixel <= 1'b1;
        end
    end
endmodule

