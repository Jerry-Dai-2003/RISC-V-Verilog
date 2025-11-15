`timescale 1ns / 1ps
`include "Instructions.v"
//////////////////////////////////////////////////////////////////////////////////
// Company: ECUST
// Engineer: Jerry Dai
// 
// Create Date: 2025/05/03 22:18:40
// Design Name: 
// Module Name: id_decoder
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 指令译码模块
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Instruction_decoder(
	//从if_id模块输入的指令和其地址
	input [31:0] inst_in,
	input [31:0] inst_addr_in,
	//从寄存器接收到的数据
	input [31:0] rs1_data_in,
	input [31:0] rs2_data_in,
	//参与二元运算的寄存器的读地址位
	output reg [4:0] rs1_addr_out,
	output reg [4:0] rs2_addr_out,
	//输出到ex模块的指令和其地址
	output reg [31:0] inst_out,
	output reg [31:0] inst_addr_out,
	//二元运算的操作数
	output reg [31:0] op1_out,
	output reg [31:0] op2_out,
	//储存运算结果的寄存器的读地址位
	output reg [4:0] rd_addr_out,
	//寄存器写使能信号
	output reg reg_wen
    );
    wire [6:0] opcode;
    wire [4:0] rd;
    wire [4:0] rs1;
    wire [4:0] rs2;
    wire [2:0] funct3;
    wire [6:0] funct7;
    wire [11:0] imm;
    
    assign opcode = inst_in[6:0];
    assign rd = inst_in[11:7];
    assign funct3 = inst_in[14:12];
    assign rs1 = inst_in[19:15];
    assign rs2 = inst_in[24:20];
    assign funct7 = inst_in[31:25];
    assign imm = inst_in[31:20];
    
    always @(*)
    begin
    	casex (opcode)
    	`I_TYPE:
    		casex (funct3)
				`ADDI:
				begin
					rs1_addr_out = rs1;
					rs2_addr_out = 5'b0_0000;
					op1_out = rs1_data_in;
					op2_out = {{20{imm[11]}},imm};//符号位扩展
					rd_addr_out = rd;
					reg_wen = 1;
					inst_addr_out = inst_addr_in;
					inst_out = inst_in;
				end
				`XORI:
				begin
					rs1_addr_out = rs1;
					rs2_addr_out = 5'b0_0000;
					op1_out = rs1_data_in;
					op2_out = {{20{imm[11]}},imm};
					rd_addr_out = rd;
					reg_wen = 1;
					inst_addr_out = inst_addr_in;
					inst_out = inst_in;
				end
				`ORI:
				begin
					rs1_addr_out = rs1;
					rs2_addr_out = 5'b0_0000;
					op1_out = rs1_data_in;
					op2_out = {{20{imm[11]}},imm};
					rd_addr_out = rd;
					reg_wen = 1;
					inst_addr_out = inst_addr_in;
					inst_out = inst_in;
				end
				`ANDI:
				begin
					rs1_addr_out = rs1;
					rs2_addr_out = 5'b0_0000;
					op1_out = rs1_data_in;
					op2_out = {{20{imm[11]}},imm};
					rd_addr_out = rd;
					reg_wen = 1;
					inst_addr_out = inst_addr_in;
					inst_out = inst_in;
				end
				default:
				begin
					rs1_addr_out = 5'b0_0000;
					rs2_addr_out = 5'b0_0000;
					op1_out = 32'h0000_0000;
					op2_out = 32'h0000_0000;
					rd_addr_out = 32'h0000_0000;
					reg_wen = 0;
					inst_addr_out = 32'h0000_0000;
					inst_out = `NOP;
				end
				endcase
		`R_TYPE:
			casex (funct3)
				`ADD:
				begin
					rs1_addr_out = rs1;
					rs2_addr_out = rs2;
					op1_out = rs1_data_in;
					op2_out = rs2_data_in;
					rd_addr_out = rd;
					reg_wen = 1;
					inst_addr_out = inst_addr_in;
					inst_out = inst_in;
				end
				`XOR:
				begin
					rs1_addr_out = rs1;
					rs2_addr_out = rs2;
					op1_out = rs1_data_in;
					op2_out = rs2_data_in;
					rd_addr_out = rd;
					reg_wen = 1;
					inst_addr_out = inst_addr_in;
					inst_out = inst_in;
				end
				`OR:
				begin
					rs1_addr_out = rs1;
					rs2_addr_out = rs2;
					op1_out = rs1_data_in;
					op2_out = rs2_data_in;
					rd_addr_out = rd;
					reg_wen = 1;
					inst_addr_out = inst_addr_in;
					inst_out = inst_in;
				end
				`AND:
				begin
					rs1_addr_out = rs1;
					rs2_addr_out = rs2;
					op1_out = rs1_data_in;
					op2_out = rs2_data_in;
					rd_addr_out = rd;
					reg_wen = 1;
					inst_addr_out = inst_addr_in;
					inst_out = inst_in;
				end
				default:
				begin
					rs1_addr_out = 5'b0_0000;
					rs2_addr_out = 5'b0_0000;
					op1_out = 32'h0000_0000;
					op2_out = 32'h0000_0000;
					rd_addr_out = 32'h0000_0000;
					reg_wen = 0;
					inst_addr_out = 32'h0000_0000;
					inst_out = `NOP;
				end
			endcase
		default:
		begin
			rs1_addr_out = 5'b0_0000;
			rs2_addr_out = 5'b0_0000;
			op1_out = 32'h0000_0000;
			op2_out = 32'h0000_0000;
			rd_addr_out = 32'h0000_0000;
			reg_wen = 0;
			inst_addr_out = 32'h0000_0000;
			inst_out = `NOP;
		end
		endcase
	end
	

endmodule
