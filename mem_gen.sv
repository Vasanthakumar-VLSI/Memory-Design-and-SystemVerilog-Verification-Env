class  mem_gen;
	mem_tx tx,temp,temp_q[$];
	task run();
	case(mem_common::test_name)
		"1WT":begin
			tx=new();
			assert(tx.randomize() with{tx.wt_rd==1;});
			mem_common::gen2bfm.put(tx);
			//tx.print("mem_gen_wt");
		end
		"5WT":begin
				tx=new();
		repeat(5)begin
				assert(tx.randomize() with{tx.wt_rd==1;});
				mem_common::gen2bfm.put(tx);
				//tx.print("mem_gen_wt");
			end
		end
		"1WT_1RD":begin
			tx=new();
			assert(tx.randomize() with{tx.wt_rd==1;});
			//tx.print("mem_gen_wt");
			temp=new tx;
			mem_common::gen2bfm.put(temp);
			tx=new();
			assert(tx.randomize() with{tx.addr==temp.addr;tx.wdata==0;tx.wt_rd==0;});
			mem_common::gen2bfm.put(tx);
			//tx.print("mem_gen_rd");
		end
		"5WT_5RD":begin
				tx=new();
			repeat(5)begin
				assert(tx.randomize() with{tx.wt_rd==1;});
				//tx.print("mem_gen_wt");
				temp=new  tx;
				mem_common::gen2bfm.put(temp);
				temp_q.push_back(temp);
			end
			repeat(5)begin
				tx=new();
				temp=temp_q.pop_front();
				assert(tx.randomize() with{tx.addr==temp.addr;tx.wdata==0;tx.wt_rd==0;});
				mem_common::gen2bfm.put(tx);
				//tx.print("mem_gen_rd");
			end
		end
		"NWT_NRD":begin
				tx=new();
			repeat(mem_common::N)begin
				assert(tx.randomize() with{tx.wt_rd==1;});
				//tx.print("Mem_gen_wt");
				temp=new tx;
				mem_common::gen2bfm.put(temp);
				temp_q.push_back(temp);
			end
			repeat(mem_common::N)begin
				tx=new();
				temp=temp_q.pop_front();
				assert(tx.randomize() with{tx.addr==temp.addr;tx.wdata==0;tx.wt_rd==0;});
				mem_common::gen2bfm.put(tx);
				//tx.print("Mem_gen_rd");
			end
			end
	endcase
	endtask
endclass

