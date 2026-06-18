class mem_mon;
	mem_tx tx;
	virtual mem_if vif;
	task run();
		int i=0;
		vif=top.i_f;
		forever begin
		@(vif.mon_cb);
		tx=new();
		if(vif.mon_cb.valid==1 && vif.mon_cb.ready==1)begin
		tx.wt_rd=vif.mon_cb.wt_rd;
		tx.addr=vif.mon_cb.addr;
		if(vif.mon_cb.wt_rd==1) tx.wdata=vif.mon_cb.wdata;
		if(vif.mon_cb.wt_rd==0)begin
			@(vif.mon_cb);
			tx.rdata=vif.mon_cb.rdata;
			end
		tx.print($sformatf("Mem_mon_%0d",++i));
		mem_common::mon2cov.put(tx);
		mem_common::mon2sbd.put(tx);
		end
		end
	endtask
endclass
