`timescale 1ns / 1ps
`include "Instructions.v"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/03 22:18:40
// Design Name: 
// Module Name: ROM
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


module ROM(
    input [31:0] inst_addr,
    output [31:0] inst
    );
    reg [31:0] mem[0:11];
    assign inst = mem[inst_addr>>2];
    
endmodule
