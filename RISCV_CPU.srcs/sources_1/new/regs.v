`timescale 1ns / 1ps
`include "Instructions.v"
//////////////////////////////////////////////////////////////////////////////////
// Company: ECUST
// Engineer: Jerry Dai
// 
// Create Date: 2025/05/04 13:09:54
// Design Name: 
// Module Name: regs
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 内部寄存器模块
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module regs(
	input clk,//寄存器回写时钟信号
	input rst,//寄存器复位信号
	//从id模块输入的参与二元运算的寄存器地址
    input [4:0] rs1_in,
    input [4:0] rs2_in,
    //输出到id模块的参与二元运算的数据
    output reg [31:0] rs1_data_out,
    output reg [31:0] rs2_data_out,
    //从ex模块输入的回写信息
    input [4:0] reg_waddr_in,
    input [31:0] reg_wdata_in,
    input reg_wen
    );
    
    reg[31:0] regs[0:31];
    integer i;
    always @(*)
    begin
    	if (rst == 0)
    		rs1_data_out <= 32'h0000_0000;
    	else if (rs1_in == 5'b0_0000)
    		rs1_data_out <= 32'h0000_0000;
    	else if (reg_wen && rs1_in==reg_waddr_in)//条件很重要，避免了旧数据与写入数据的冒险行为，下同
    		rs1_data_out <= reg_wdata_in;
    	else
    		rs1_data_out <= regs[rs1_in];
    end
    
    always @(*)
    begin
    	if (rst == 0)
    		rs2_data_out <= 32'h0000_0000;
    	else if (rs2_in == 5'b0_0000)
    		rs2_data_out <= 32'h0000_0000;
    	else if (reg_wen && rs2_in==reg_waddr_in)
    		rs2_data_out <= reg_wdata_in;
    	else
    		rs2_data_out <= regs[rs2_in];
    end
    
    always @(posedge clk)
    begin
    	if (rst == 0)
    	begin
    		for (i=0;i<32;i=i+1)
    			regs[i] <= 32'h0000_0000;
    	end
    	else if (reg_wen && reg_waddr_in!=5'b0_0000)//x0寄存器设定为从不使用
    		regs[reg_waddr_in] <= reg_wdata_in;
    end

endmodule
