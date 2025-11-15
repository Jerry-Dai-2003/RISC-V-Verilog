`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: ECUST
// Engineer: Jerry Dai
// 
// Create Date: 2025/05/03 22:18:40
// Design Name: 
// Module Name: Instruction_fetch
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 这是一个程序计数器取指的模块，它接收PC地址，在ROM中寻址=指
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Instruction_fetch(
    input [31:0] pc_addr,//输入的pc地址
    input [31:0] rom_inst,//输入的ROM指令
    output [31:0] inst,//准备向id模块输出的指令
    output [31:0] inst_addr,//准备向id模块输出的指令地址
    output [31:0] if2rom_addr//向ROM寻指
    );
    
    assign inst = rom_inst;//从rom中获得的指令给到if_id模块
    assign inst_addr = pc_addr;//从pc获得的地址
    assign if2rom_addr = pc_addr;//从pc获得的指令地址到rom寻指
    
endmodule
