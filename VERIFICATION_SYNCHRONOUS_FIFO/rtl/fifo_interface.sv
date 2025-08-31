

//////////////////////////////////////////////////////////////////

interface fifo_intf(input bit clock);

	bit reset;
	bit wr_en;
	bit rd_en;
	bit [7:0] wr_data;
	logic [7:0] rd_data;
	logic full;
	logic empty;

	clocking wr_drv_cb @(posedge clock);
	
		default input #1 output #1;
		
		input full;
		output reset;
		output wr_en;
		output wr_data;

	endclocking

	clocking wr_mon_cb @(posedge clock);

		default input #1 output #1;

		input full;	
		input reset;
		input wr_en;
		input wr_data;

	endclocking 	

	clocking rd_drv_cb @(posedge clock);

		default input #1 output #1;
	
		input empty;
		output rd_en;

	endclocking

	clocking rd_mon_cb @(posedge clock);

		default input #1 output #1;

		input empty;
		input rd_en;
		input rd_data;

	endclocking

	modport WR_DRV_MP (clocking wr_drv_cb);
	modport WR_MON_MP (clocking wr_mon_cb);
	modport RD_DRV_MP (clocking rd_drv_cb);
	modport RD_MON_MP (clocking rd_mon_cb);

endinterface

///////////////////////////////////////////////////////////////////