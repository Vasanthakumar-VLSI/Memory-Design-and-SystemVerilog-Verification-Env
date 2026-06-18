module mem(clk,rst,wt_rd,wdata,rdata,valid,ready,addr);


input wt_rd,clk,rst;
input [`WIDTH-1:0]wdata;
input valid;
input [`ADDR_WIDTH-1:0]addr;
output reg [`WIDTH-1:0]rdata;
output reg ready;
reg [`WIDTH-1:0]mem[`DEPTH-1:0];
integer i;

always @(posedge clk)begin
	if(rst==1)
		begin
		rdata=0;
		ready=0;
		for(i=0;i<`DEPTH;i=i+1)	mem[i]=0;
		end
	else begin
		if(valid==1)begin
			ready=1;
			if(wt_rd==1) begin
				mem[addr]=wdata;
			end
			else
				rdata=mem[addr];
		end
		else ready=0;
	end
	end
endmodule
