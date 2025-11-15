`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: ECUST
// Engineer: Jerry Dai
// 
// Create Date: 2025/05/05 12:01:00
// Design Name: 
// Module Name: CPUTest
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 这是CPU+ROM模块的综合测试文档
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module CPUTest(
    input clk,
    input rst
    );
    
    wire [31:0] cpu_inst_addr_out;//CPU指令地址输出到ROM
    wire [31:0]	rom_inst_out;	  //ROM指令回传到CPU
    CPU m_cpu(
    	.clk(clk),
    	.rst(rst),
    	.inst_in(rom_inst_out),
    	.addr_out(cpu_inst_addr_out)
    	);
    ROM m_rom(
    	.inst_addr(cpu_inst_addr_out),
    	.inst(rom_inst_out)
    	);
    
endmodule
