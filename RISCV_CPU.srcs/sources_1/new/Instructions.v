`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/04 10:16:08
// Design Name: 
// Module Name: Instructions
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 此文件为一些常用指令的宏定义，便于编码
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

`define NOP 32'h0000_0013

//I型指令：
`define I_TYPE 7'b001_0011
`define ADDI   10'b00_0000_0000
`define XORI   10'b00_0000_0100
`define ORI    10'b00_0000_0110
`define ANDI   10'b00_0000_0111

//R型指令：
`define R_TYPE 7'b011_0011
`define ADD    10'b00_0000_0000
`define SUB	   10'b01_0000_0000
`define XOR    10'b00_0000_0100
`define OR     10'b00_0000_0110
`define AND    10'b00_0000_0111

//B型指令：
`define B_TYPE 7'b110_0011
`define BEQ    10'b00_0110_0011
`define BGE    10'b10_1110_0011
`define BLT	   10'b10_0110_0011
`define BNE    10'b00_1110_0011
