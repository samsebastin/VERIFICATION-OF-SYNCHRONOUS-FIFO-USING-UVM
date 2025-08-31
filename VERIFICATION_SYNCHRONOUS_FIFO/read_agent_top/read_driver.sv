

////////////////////////////////////////////////////////

class read_driver extends uvm_driver#(read_trans);

	`uvm_component_utils(read_driver)

	function new(string name="read_driver",uvm_component parent);
		super.new(name,parent);
	endfunction

	virtual fifo_intf.RD_DRV_MP vif;

	env_config ch;

	read_trans th;

	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);

		if(!uvm_config_db#(env_config)::get(this,"","env_config",ch))
			`uvm_fatal("READ DRIVER","CONFIG FAILED INSIDE READ DRIVER CLASS");

		th=read_trans::type_id::create("th");

	endfunction

	virtual function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);

		foreach(ch.read_cfg[i])
		begin
			if(ch.read_cfg[i].is_active==UVM_ACTIVE)
			begin
				this.vif = ch.read_cfg[i].vif;
			end
		end

	endfunction

	virtual task run_phase(uvm_phase phase);

		forever
		begin
			data_from_dut(th);
		end

	endtask

	task data_from_dut(read_trans h);
		
		while(vif.rd_drv_cb.empty==1)
			@(vif.rd_drv_cb);

		vif.rd_drv_cb.rd_en <= 1;
		
		@(vif.rd_drv_cb);
		vif.rd_drv_cb.rd_en <= 0;

	endtask

endclass

//////////////////////////////////////////////////////