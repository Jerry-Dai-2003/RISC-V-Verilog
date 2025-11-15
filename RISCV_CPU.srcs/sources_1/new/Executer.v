`timescale 1ns / 1ps
`include "Instructions.v"
//////////////////////////////////////////////////////////////////////////////////
// Company: ECUST
// Engineer: Jerry Dai
// 
// Create Date: 2025/05/04 13:44:40
// Design Name: 
// Module Name: ex
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// ex模块
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Executer(
	//id模块输入
    input [31:0] inst_in,
    input [31:0] inst_addr_in,
    input [31:0] op1_in,
    input [31:0] op2_in,
    input [4:0] rd_addr_in,
    input reg_wen_in,
    //回写Reg模块
    output reg [4:0] rd_addr_out,
    output reg [31:0] rd_data_out,
    output reg rd_wen_out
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
    assign funct7 = inst_in[31_25];
    assign imm = inst_in[31:20];
    
    always @(*)
    begin
    	casex (opcode)
    		`I_TYPE:
    		begin
    			casex (funct3)
    				`ADDI:
    				begin
    					rd_data_out = op1_in+op2_in;
    					rd_addr_out = rd;
    					rd_wen_out = reg_wen_in;
    				end
    				`XORI:
    				begin
    					rd_data_out = op1_in^op2_in;
    					rd_addr_out = rd;
    					rd_wen_out = reg_wen_in;
    				end
    				`ORI:
    				begin
    					rd_data_out = op1_in|op2_in;
    					rd_addr_out = rd;
    					rd_wen_out = reg_wen_in;
    				end
    				`ANDI:
    				begin
    					rd_data_out = op1_in&op2_in;
    					rd_addr_out = rd;
    					rd_wen_out = reg_wen_in;
    				end
    				default:
    				begin
    					rd_data_out = 32'h0000_0000;
    					rd_addr_out = 5'b0_0000;
    					rd_wen_out = 0;
    				end
    			endcase
    		end
    		`R_TYPE:
    		begin
    			casex(funct3)
    				`ADD:
    				begin
    					rd_data_out = op1_in+op2_in;
    					rd_addr_out = rd;
    					rd_wen_out = reg_wen_in;
    				end
    				`XOR:
    				begin
    					rd_data_out = op1_in^op2_in;
    					rd_addr_out = rd;
    					rd_wen_out = reg_wen_in;
    				end
    				`OR:
    				begin
    					rd_data_out = op1_in|op2_in;
    					rd_addr_out = rd;
    					rd_wen_out = reg_wen_in;
    				end
    				`AND:
    				begin
    					rd_data_out = op1_in&op2_in;
    					rd_addr_out = rd;
    					rd_wen_out = reg_wen_in;
    				end
    				default:
    				begin
    					rd_data_out = 32'h0000_0000;
    					rd_addr_out = 5'b0_0000;
    					rd_wen_out = 0;
    				end
    			endcase
    		end
    		default:
    		begin
				rd_data_out = 32'h0000_0000;
				rd_addr_out = 5'b0_0000;
				rd_wen_out = 0;
			end
		endcase
	end

endmodule
