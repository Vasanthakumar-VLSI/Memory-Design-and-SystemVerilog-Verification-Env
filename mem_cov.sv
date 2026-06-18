class mem_cov;
	mem_tx tx;
	covergroup CG;
		coverpoint tx.addr{
			bins ADDR[]={[0:mem_common::N]};
			//bins ADDR0 ={4'b0000};
			//bins ADDR1 ={4'b0001};
			//bins ADDR2={4'b0010};
			//bins ADDR3 ={4'b0011};
			//bins ADDR4 ={4'b0100};
			//bins ADDR5 ={4'b0101};
			//bins ADDR6 ={4'b0110};
			//bins ADDR7 ={4'b0111};
			//bins ADDR8 ={4'b1000};
			//bins ADDR9 ={4'b1001};
			//bins ADDR10 ={4'b1010};
			//bins ADDR11 ={4'b1011};
			//bins ADDR12 ={4'b1000};
			//bins ADDR13 ={4'b1001};
			//bins ADDR14 ={4'b1010};
			//bins ADDR15 ={4'b1011};
		
		}
		coverpoint tx.wt_rd{
			bins WRITE ={1'b0};
			bins READ ={1'b1};
		}
	endgroup;
	function new();
		CG=new;
	endfunction

	task run();
	int i=0;
	forever begin
		mem_common::mon2cov.get(tx);
		tx.print($sformatf("Mem_cov_%0d",++i));
		CG.sample();
	end
	endtask
endclass
