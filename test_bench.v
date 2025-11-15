//Created by Jerry Dai
//Description：这个测试平台用来测试整个CPU模块的运行情况，使用到了三个简单的加法指令，指令在ADD_inst.txt中


module tb;
	reg clk;
	reg rst;
	initial
	begin
		clk = 1;
		rst = 0;
		
		#30
		rst = 1;
	end
	initial
	begin
		$display("Reading data from test bench...\n");
		$readmemb("D:/Project/HDL/RISCV_CPU/ADD_inst.txt",tb.uut.m_rom.mem);//指令读入
		$display("Success!\n");
	end
	always
		#10 clk = clk^1;
	CPUTest uut(
		.clk(clk),
		.rst(rst)
		);
	always @(posedge clk)
		$strobe("x25=%b, x1=%b, x2=%b",tb.uut.m_cpu.Reg.regs[25],tb.uut.m_cpu.Reg.regs[1],tb.uut.m_cpu.Reg.regs[2]);//时刻监控三个寄存器的值
	
endmodule
