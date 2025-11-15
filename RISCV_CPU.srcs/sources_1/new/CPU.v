`timescale 1ns / 1ps
`include "Instructions.v"
//////////////////////////////////////////////////////////////////////////////////
// Company: ECUST
// Engineer: Jerry Dai
// 
// Create Date: 2025/05/04 14:18:33
// Design Name: 
// Module Name: CPU
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 这是CPU的顶层模块，为实现方便，将CPU设置为三级流水线，分别为：取指if->译码id->执行/回写ex
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module CPU(
    input clk,//时钟信号
    input rst,//复位信号
    input [31:0] inst_in,//ROM指令
    output [31:0] addr_out//输出到ROM进行寻指的数据
    );
    
    //PC端口
    wire [31:0] pc_addr;
    //if端口
    wire [31:0] if_inst_out;
    wire [31:0] if_addr_out;
    //if_id端口
    wire [31:0] if_id_addr_out;
    wire [31:0] if_id_inst_out;
    //寄存器端口
    wire [31:0] rs1_data;
    wire [31:0] rs2_data;
    wire [4:0] rs1_addr;
    wire [4:0] rs2_addr;
    wire [4:0] rd_addr;
    //id端口
    wire [31:0] id_inst_out;
    wire [31:0] id_addr_out;
    wire [31:0] id_op1_out;
    wire [31:0] id_op2_out;
    wire id_reg_wen_out;
    //id_ex端口
    wire [31:0] id_ex_addr_out;
    wire [31:0] id_ex_inst_out;
    wire [31:0] id_ex_op1_out;
    wire [31:0] id_ex_op2_out;
    wire [4:0] id_ex_rd_out;
    wire id_ex_reg_wen_out;
    //ex端口
    wire [31:0] ex_data_out;
    wire [4:0] ex_addr_out;
    wire ex_reg_wen_out;
    
    PC_reg PC(
    	.clk(clk),
    	.rst(rst),
    	.pc(pc_addr)
    	);
    Instruction_fetch IF(
    	.pc_addr(pc_addr),
    	.rom_inst(inst_in),
    	.if2rom_addr(addr_out),
    	.inst_addr(if_addr_out),
    	.inst(if_inst_out)
    	);
    if_id m_if_id(
    	.clk(clk),
    	.rst(rst),
    	.inst_in(if_inst_out),
    	.inst_addr_in(if_addr_out),
    	.inst_addr_out(if_id_addr_out),
    	.inst_out(if_id_inst_out)
    	);
    Instruction_decoder id(
    	.inst_in(if_id_inst_out),
    	.inst_addr_in(if_id_addr_out),
    	.rs1_data_in(rs1_data),
    	.rs2_data_in(rs2_data),
    	.rs1_addr_out(rs1_addr),
    	.rs2_addr_out(rs2_addr),
    	.rd_addr_out(rd_addr),
    	.inst_out(id_inst_out),
    	.inst_addr_out(id_addr_out),
    	.op1_out(id_op1_out),
    	.op2_out(id_op2_out),
    	.reg_wen(id_reg_wen_out)
    	);
    id_ex m_id_ex(
    	.clk(clk),
    	.rst(rst),
    	.inst_in(id_inst_out),
    	.inst_addr_in(id_addr_out),
    	.op1_in(id_op1_out),
    	.op2_in(id_op2_out),
    	.rd_addr_in(rd_addr),
    	.reg_wen_in(id_reg_wen_out),
    	.op1_out(id_ex_op1_out),
    	.op2_out(id_ex_op2_out),
    	.rd_addr_out(id_ex_rd_out),
    	.inst_out(id_ex_inst_out),
    	.inst_addr_out(id_ex_addr_out),
    	.reg_wen_out(id_ex_reg_wen_out)
    	);
    Executer ex(
    	.inst_in(id_ex_inst_out),
    	.inst_addr_in(id_ex_addr_out),
    	.op1_in(id_ex_op1_out),
    	.op2_in(id_ex_op2_out),
    	.rd_addr_in(id_ex_rd_out),
    	.reg_wen_in(id_ex_reg_wen_out),
    	.rd_addr_out(ex_addr_out),
    	.rd_data_out(ex_data_out),
    	.rd_wen_out(ex_reg_wen_out)
    	);
    regs Reg(
    	.clk(clk),
    	.rst(rst),
    	.rs1_in(rs1_addr),
    	.rs2_in(rs2_addr),
    	.rs1_data_out(rs1_data),
    	.rs2_data_out(rs2_data),
    	.reg_waddr_in(ex_addr_out),
    	.reg_wdata_in(ex_data_out),
    	.reg_wen(ex_reg_wen_out)
    	);
    
endmodule
