
//////////////////////////////////////////////////////

class write_monitor extends uvm_monitor;

	`uvm_component_utils(write_monitor)

	function new(string name="write_monitor",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	virtual fifo_intf.WR_MON_MP vif;
	write_trans th;
	uvm_analysis_port#(write_trans) wrm2sb;
	
	env_config ch;
	
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db#(env_config)::get(this,"","env_config",ch))
			`uvm_fatal("WRITE MONITOR","CONFIG FAILED INSIDE WRITE MONITOR CLASS");
		
		wrm2sb=new("wrm2sb",this);
	
	endfunction
	
	virtual function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		foreach(ch.write_cfg[i])
		begin
			this.vif = ch.write_cfg[i].vif;
		end
		
	endfunction
	
	virtual task run_phase(uvm_phase phase);
	
		forever
		begin
			th=write_trans::type_id::create("th");
			data_from_dut();
			wrm2sb.write(th);
		end
		
	endtask
	
	task data_from_dut();
		
		while(vif.wr_mon_cb.full==1)
		begin
			@(vif.wr_mon_cb);
		end
		
		@(vif.wr_mon_cb);

		th.wr_en <= vif.wr_mon_cb.wr_en;
		th.wr_data <= vif.wr_mon_cb.wr_data;
		th.full <= vif.wr_mon_cb.full;
		th.reset <= vif.wr_mon_cb.reset;

	endtask
		
endclass

////////////////////////////////////////////////////