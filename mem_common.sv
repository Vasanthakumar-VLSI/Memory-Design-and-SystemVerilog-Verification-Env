`define WIDTH 8
`define DEPTH 16
`define ADDR_WIDTH $clog2(`DEPTH)
class mem_common;
static mailbox gen2bfm=new();
static mailbox mon2cov=new();
static mailbox mon2sbd=new();
	static string test_name;
	static int N;
	static int Mismatching;
	static int Matching;
endclass
