class  mem_bfm;
	mem_tx tx;
	virtual mem_if vif;
	task run();
		int i=0;
		vif=top.i_f;
		forever begin
			mem_common::gen2bfm.get(tx);
			drive(tx);
			tx.print($sformatf("Mem_bfm_%0d",++i));
		end
	endtask
	task drive(input mem_tx tx);
		@(vif.bfm_cb);
		vif.bfm_cb.wt_rd<=tx.wt_rd;
		vif.bfm_cb.addr<=tx.addr;

		if(tx.wt_rd==1) vif.bfm_cb.wdata<=tx.wdata;
		else vif.bfm_cb.wdata<=0;

		vif.bfm_cb.valid<=1;
		wait(vif.bfm_cb.ready==1);

		if(tx.wt_rd==0)begin
			@(vif.bfm_cb);
			tx.rdata=vif.bfm_cb.rdata;
		end
		else tx.rdata=0;
		@(vif.bfm_cb);
			vif.bfm_cb.valid<=0;
			vif.bfm_cb.wdata<=0;
			vif.bfm_cb.wt_rd<=0;
			vif.bfm_cb.addr<=0;
	endtask
endclass



