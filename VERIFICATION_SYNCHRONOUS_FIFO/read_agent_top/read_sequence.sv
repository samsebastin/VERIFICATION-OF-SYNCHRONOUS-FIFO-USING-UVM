

///////////////////////////////////////////////////////////

class read_sequence extends uvm_sequence#(read_trans);

	`uvm_object_utils(read_sequence)

	function new(string name="read_trans");
		super.new(name);
	endfunction

endclass

/////////////////////////////////////////////////////////