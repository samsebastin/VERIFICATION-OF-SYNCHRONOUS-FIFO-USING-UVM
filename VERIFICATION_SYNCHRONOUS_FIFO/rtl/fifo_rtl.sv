

///////////////////////////////////////////////////////////

module synchronous_fifo (clock,reset,wr_en,rd_en,wr_data,rd_data,full,empty);

    input  logic clock;
    input  logic reset;
    input  logic wr_en;
    input  logic rd_en;
    input  logic [7:0] wr_data;
    output logic [7:0] rd_data;
    output logic full;
    output logic empty;


    logic [7:0] mem [0:15];            // 16-depth, 8-bit wide memory
    logic [4:0] write_ptr, read_ptr;   // 5-bit pointers (for wrap-around detection)

    assign full  = (write_ptr[4] != read_ptr[4]) && (write_ptr[3:0] == read_ptr[3:0]);
	
    assign empty = (write_ptr == read_ptr);

    // Write operation
    always_ff @(posedge clock or posedge reset)
	begin
        if (reset)
            write_ptr <= 0;
        else if (wr_en && !full)
		begin
            mem[write_ptr[3:0]] <= wr_data;
            write_ptr <= write_ptr + 1;
        end
    end

    // Read operation
    always_ff @(posedge clock or posedge reset)
	begin
        if (reset)
		begin
            read_ptr <= 0;
            rd_data  <= 0;
        end
        else if (rd_en && !empty)
		begin
            rd_data <= mem[read_ptr[3:0]];
            read_ptr <= read_ptr + 1;
        end
	end

endmodule

//////////////////////////////////////////////////////////////////