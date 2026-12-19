`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 03:36:44 AM
// Design Name: 
// Module Name: pixel_reset_controller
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


`timescale 1ns / 1ps

module pixel_reset_controller (
    input wire pixel_clk,
    input wire sys_rst_n,
    input wire pixel_clk_locked,

    output wire pixel_rst_n
);

wire async_rst_n;

assign async_rst_n = sys_rst_n & pixel_clk_locked;

(* ASYNC_REG = "TRUE", SHREG_EXTRACT = "NO" *)
reg [3:0] reset_sync = 4'b0000;

always @(posedge pixel_clk or negedge async_rst_n) begin
    if (!async_rst_n)
        reset_sync <= 4'b0000;
    else
        reset_sync <= {reset_sync[2:0], 1'b1};
end

assign pixel_rst_n = reset_sync[3];

endmodule
