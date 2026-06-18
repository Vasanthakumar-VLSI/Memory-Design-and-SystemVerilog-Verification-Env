class mem_tx;

rand bit [`WIDTH-1:0]wdata;
randc bit [`ADDR_WIDTH-1:0]addr;
rand bit wt_rd;
	 bit [`WIDTH-1:0]rdata;

	 function void print(input string str="");
	 	$display("%0t %0s",$time,str);
	 	$display("Wt_rd=%0d",wt_rd);
	 	$display("wdata=%0d",wdata);
	 	$display("Addr=%0d",addr);
	 	$display("rdata=%0d",rdata);
	 endfunction

endclass
