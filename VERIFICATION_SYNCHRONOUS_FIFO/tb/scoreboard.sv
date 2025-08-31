

/////////////////////////////////////////////////////////////

class scoreboard extends uvm_scoreboard;

	`uvm_component_utils(scoreboard)

	function new(string name="scoreboard",uvm_component parent);
		super.new(name,parent);
	endfunction

	uvm_tlm_analysis_fifo#(write_trans) wrm2sb;
	uvm_tlm_analysis_fifo#(read_trans) rdm2sb;

	write_trans wth;
	read_trans rth;

	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);

		wrm2sb=new("wrm2sb",this);	
		rdm2sb=new("rdm2sb",this);
		
	endfunction

	virtual task run_phase(uvm_phase phase);

		forever
		begin
			wrm2sb.get(wth);
			rdm2sb.get(rth);
			`uvm_info("SCOREBOARD","DATAS RECIEVED FROM WRITE MONITOR CLASS",UVM_NONE);
			wth.print();
			`uvm_info("SCOREBOARD","DATAS RECIEVED FROM READ MONITOR CLASS",UVM_NONE);
			rth.print();
			to_check_datas(wth);
		end
		
	endtask

	virtual task to_check_datas(write_trans wth);
	
		$display("");
		$display("wr_data = %0d     rd_data = %0d",wth.wr_data,rth.rd_data);
		$display("");
			
		if(wth.wr_data == rth.rd_data)
		begin
			$display("##############################################");
			$display("");
			$display("#############       SUCCESS     ##############");
			$display("");
			$display("##############################################");
		end

		else
		begin
			$display("##############################################");
			$display("");
			$display("#############       FAILURE     ##############");
			$display("");
			$display("##############################################");
		end

	endtask

endclass

/////////////////////////////////////////////////////////////