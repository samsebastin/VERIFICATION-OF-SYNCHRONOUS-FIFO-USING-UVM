

/////////////////////////////////////////////////////////

class write_driver extends uvm_driver#(write_trans);

	`uvm_component_utils(write_driver)

	function new(string name="write_driver",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	virtual fifo_intf.WR_DRV_MP vif;
	
	env_config ch;
	
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db#(env_config)::get(this,"","env_config",ch))
			`uvm_fatal("WRITE DRIVER","FAILED TO GET CONFIG INSIDE WRITE DRIVER CLASS");
			
	endfunction
	
	virtual function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		foreach(ch.write_cfg[i])
		begin
			if(ch.write_cfg[i].is_active==UVM_ACTIVE)
			begin
				this.vif = ch.write_cfg[i].vif;
			end
		end
		
	endfunction

	virtual task run_phase(uvm_phase phase);

		to_reset_fifo();
		forever
		begin
			seq_item_port.get_next_item(req);
			data_to_dut(req);
			seq_item_port.item_done();
		end

	endtask
	
	task to_reset_fifo();
	
		@(vif.wr_drv_cb);
		vif.wr_drv_cb.reset <= 1;
		
		@(vif.wr_drv_cb);
		vif.wr_drv_cb.reset <= 0;
		
	endtask
	
	task data_to_dut(write_trans th);
		
		while(vif.wr_drv_cb.full==1)
		begin
			@(vif.wr_drv_cb);
		end
		
		vif.wr_drv_cb.wr_en <= 1;
		vif.wr_drv_cb.wr_data <= th.wr_data;
		@(vif.wr_drv_cb);
		vif.wr_drv_cb.wr_en <= 0;
		
	endtask

endclass

////////////////////////////////////////////////////////