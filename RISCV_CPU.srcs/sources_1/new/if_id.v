`timescale 1ns / 1ps
`include "Instructions.v"
//////////////////////////////////////////////////////////////////////////////////
// Company: ECUST
// Engineer: Jerry Dai
// 
// Create Date: 2025/05/03 22:18:40
// Design Name: 
// Module Name: if_id
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 这是一个从if模块传输到id模块的中间过程模块，第二级流水线
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module if_id(
	input clk,//时钟信号
	input rst,//复位信号
	//从if模块输入的指令及其地址
	input [31:0] inst_in,
	input [31:0] inst_addr_in,
	//向id模块输出的指令和地址
	output [31:0] inst_addr_out,
	output [31:0] inst_out
    );
    
    //实际上，指令的输出采用了上升沿触发的D触发器
    DFF#(32) dff1(
    	.clk(clk),
    	.rst(rst),
    	.rst_inst(`NOP),
    	.data_in(inst_in),
    	.data_out(inst_out)
    	);
    DFF#(32) dff2(
    	.clk(clk),
    	.rst(rst),
    	.rst_inst(32'b0),
    	.data_in(inst_addr_in),
    	.data_out(inst_addr_out)
    	);
    	
endmodule
