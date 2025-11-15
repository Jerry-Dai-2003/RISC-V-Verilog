`timescale 1ns / 1ps
`include "Instructions.v"
//////////////////////////////////////////////////////////////////////////////////
// Company: ECUST
// Engineer: Jerry Dai
// 
// Create Date: 2025/05/03 22:18:40
// Design Name: 
// Module Name: id_ex
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 这是一个从id模块传输到ex模块的中间过程模块，第三级流水线
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module id_ex(
	//从id模块输入的端口
	input clk,
	input rst,
	input [31:0] inst_in,
	input [31:0] inst_addr_in,
	input [31:0] op1_in,
	input [31:0] op2_in,
	input [4:0] rd_addr_in,
	input reg_wen_in,
	//输出到ex模块的端口
	output [31:0] inst_out,
	output [31:0] inst_addr_out,
	output [31:0] op1_out,
	output [31:0] op2_out,
	output [4:0] rd_addr_out,
	output reg_wen_out
    );
    
    //此处的输出依然是五个上升沿触发的D触发器
    DFF#(32) dff1(
    	.clk(clk),
    	.rst(rst),
    	.rst_inst(32'b0),
    	.data_in(op1_in),
    	.data_out(op1_out)
    	);
    DFF#(32) dff2(
    	.clk(clk),
    	.rst(rst),
    	.rst_inst(32'b0),
    	.data_in(op2_in),
    	.data_out(op2_out)
    	);
    DFF#(32) dff3(
    	.clk(clk),
    	.rst(rst),
    	.rst_inst(`NOP),
    	.data_in(inst_in),
    	.data_out(inst_out)
    	);
    DFF#(5) dff4(
    	.clk(clk),
    	.rst(rst),
    	.rst_inst(5'b0),
    	.data_in(rd_addr_in),
    	.data_out(rd_addr_out)
    	);
    DFF#(1) dff5(
    	.clk(clk),
    	.rst(rst),
    	.rst_inst(0),
    	.data_in(reg_wen_in),
    	.data_out(reg_wen_out)
    	);

endmodule
