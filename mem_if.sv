interface  mem_if(input reg clk,rst);
//logic rst;
logic wt_rd;
logic [`WIDTH-1:0]wdata;
logic [`WIDTH-1:0]rdata;
logic valid,ready;
logic [`ADDR_WIDTH-1:0]addr;

clocking  bfm_cb @(posedge clk);
default	input #0 output #1;
	input rdata,ready;
	output wt_rd;
	output valid;
	output wdata;
	output addr;
endclocking

clocking mon_cb @(posedge clk);
	default input #1;
	input wt_rd;
	input valid;
	input wdata;
	input rdata;
	input addr;
	input ready;
endclocking

endinterface
