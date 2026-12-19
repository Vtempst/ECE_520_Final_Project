`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/05/2026 07:36:28 PM
// Design Name: 
// Module Name: rgb_channel_converter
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


module rgb_channel_converter(
input [23:0] rgb_in,
output wire [23:0] rgb_out
    );
    
assign rgb_out[23:16] = rgb_in[23:16];
assign rgb_out[15:8] = rgb_in[7:0];
assign rgb_out[7:0] = rgb_in[15:8];

endmodule
