`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/04 10:55:28
// Design Name: 
// Module Name: DFF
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


module DFF#(parameter DW = 32)
(
    input clk,
    input rst,
    input [DW-1:0] rst_inst,
    input [DW-1:0] data_in,
    output reg [DW-1:0] data_out
    );
    always @(posedge clk)
    if (rst == 0)data_out <= rst_inst;
    else data_out <= data_in;
    
endmodule
