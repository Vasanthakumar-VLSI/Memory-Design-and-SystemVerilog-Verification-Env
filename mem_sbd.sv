class mem_sbd;
	mem_tx tx;
	int asso[*];
	task run();
		int i=0;
		forever begin
			mem_common::mon2sbd.get(tx);
			tx.print($sformatf("Mem_sbd_%0d",++i));
			if(tx.wt_rd==1) asso[tx.addr] =tx.wdata;
			else begin
				if(asso[tx.addr]==tx.rdata)
					mem_common::Matching++;
				else
					mem_common::Mismatching++;
			end
		end
	endtask

endclass
