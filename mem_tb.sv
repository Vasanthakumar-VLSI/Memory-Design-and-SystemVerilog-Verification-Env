module top;
	mem_env env;
	reg clk,rst;
	mem_if i_f(clk,rst);
	 mem dut(	.clk(i_f.clk),
	 	 		.rst(i_f.rst),
	 	 		.wt_rd(i_f.wt_rd),
	 	 		.wdata(i_f.wdata),
	 	 		.rdata(i_f.rdata),
	 	 		.valid(i_f.valid),
	 	 		.ready(i_f.ready),
	 	 		.addr(i_f.addr)
			);

always #5 clk=~clk;

initial begin
	void'($value$plusargs("test_name=%0s",mem_common::test_name));
	void'($value$plusargs("N=%0d",mem_common::N));
	clk=0;
	rst=1;
	repeat(2) @(posedge clk);
		rst=0;
	env=new();
	env.run();
	if(mem_common::matching!=0 && mem_common::mismatching==0) $display("Test Passed");
	else $display("Test Failed");
end
initial begin 
	#1000;
	$finish;
end
//initial begin 
//	$dumpfile("wave.vcd");
//	$dumpvars;
//end  
endmodule
