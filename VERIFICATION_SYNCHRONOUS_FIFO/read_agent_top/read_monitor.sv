

////////////////////////////////////////////////////

class read_monitor extends uvm_monitor;
	
	`uvm_component_utils(read_monitor)

	function new(string name="read_monitor",uvm_component parent);
		super.new(name,parent);
	endfunction

	virtual fifo_intf.RD_MON_MP vif;
	read_trans th1;
	uvm_analysis_port#(read_trans) rdm2sb;

	env_config ch;	

	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db#(env_config)::get(this,"","env_config",ch))
			`uvm_fatal("READ MONITOR","CONFIG FAILED INSIDE READ MONITOR CLASS");
		rdm2sb=new("rdm2sb",this);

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
			th1=read_trans::type_id::create("th1");
			data_from_dut();
			rdm2sb.write(th1);
		end
	
	endtask

	task data_from_dut();

		while(vif.rd_mon_cb.empty==1)
			@(vif.rd_mon_cb);

		while(vif.rd_mon_cb.rd_en==0)
			@(vif.rd_mon_cb);

		this.th1.rd_data <= vif.rd_mon_cb.rd_data;
			
		@(vif.rd_mon_cb);

	endtask		

endclass

/////////////////////////////////////////////////////////