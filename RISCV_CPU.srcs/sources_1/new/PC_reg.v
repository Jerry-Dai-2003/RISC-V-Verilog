`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: ECUST
// Engineer: Jerry Dai
// 
// Create Date: 2025/05/03 22:18:40
// Design Name: 
// Module Name: PC_reg
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 程序寄存器PC模块，第一级流水线
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module PC_reg(
    input clk,//时钟信号
    input rst,//复位信号
    output reg [31:0] pc//pc指针
    );
    
   	always @(posedge clk)
   	begin
   		if (rst == 0)
   			pc <= 32'h0000_0000;
  	 	else
   			pc <= pc+4;//指令在ROM中每隔四字节存放，这样就做到了对齐
   	end
   
endmodule
