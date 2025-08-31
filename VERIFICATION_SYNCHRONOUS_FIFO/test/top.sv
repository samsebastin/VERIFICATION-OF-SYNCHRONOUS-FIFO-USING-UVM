

///////////////////////////////////////////////////////////

module top;
	
	import uvm_pkg::*;
	
	import fifo_pkg::*;

	bit clock;
	
	fifo_intf vif(clock);
	
	synchronous_fifo dut   (
							.clock(clock),
							.reset(vif.reset),
							.wr_en(vif.wr_en),
							.rd_en(vif.rd_en),
							.wr_data(vif.wr_data),
							.rd_data(vif.rd_data),
							.full(vif.full),
							.empty(vif.empty)
							);
							
initial
begin

	forever #5 clock = ~clock;
	
end

initial
begin

	uvm_config_db#(virtual fifo_intf)::set(null,"*","fifo_intf",vif);
	run_test("test");

end

endmodule

/////////////////////////////////////////////////////////