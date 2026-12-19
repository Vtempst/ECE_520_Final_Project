`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/05/2026 04:20:07 AM
// Design Name: 
// Module Name: object_center_calculator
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


module object_center_calculator #(
parameter H_ACTIVE = 1280,
parameter V_ACTIVE = 720
)(
input [$clog2(H_ACTIVE)-1:0] x_min,
input [$clog2(H_ACTIVE)-1:0] x_max,
input [$clog2(V_ACTIVE)-1:0] y_min,
input [$clog2(V_ACTIVE)-1:0] y_max,
input object_valid,
output wire [$clog2(H_ACTIVE)-1:0] x_center,
output wire [$clog2(V_ACTIVE)-1:0] y_center,
output wire center_valid
    );
    
wire [$clog2(H_ACTIVE):0] x_sum;
wire [$clog2(V_ACTIVE):0] y_sum;

assign x_sum = x_min + x_max;
assign y_sum = y_min + y_max;

assign x_center = object_valid ? (x_sum >> 1) : 1'b0;
assign y_center = object_valid ? (y_sum >> 1) : 1'b0;

assign center_valid = object_valid;

endmodule
