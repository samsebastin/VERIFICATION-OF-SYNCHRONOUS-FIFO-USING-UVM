

////////////////////////////////////////////////////////////

class write_trans extends uvm_sequence_item;

	`uvm_object_utils(write_trans)

	function new(string name="write_trans");
		super.new(name);
	endfunction

	bit reset;
	bit wr_en;
	rand bit[7:0] wr_data;
	bit full;

	virtual function void do_print(uvm_printer printer);
		super.do_print(printer);
		printer.print_field("reset",this.reset,$bits(reset),UVM_DEC);
		printer.print_field("wr_en",this.wr_en,$bits(wr_en),UVM_DEC);
		printer.print_field("wr_data",this.wr_data,$bits(wr_data),UVM_DEC);
		printer.print_field("full",this.full,$bits(full),UVM_DEC);
	endfunction

endclass

/////////////////////////////////////////////////////////////