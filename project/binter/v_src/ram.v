module	ram(
	input				clk,
	input				rstn,
	input				write,
	input		[3:0]	wr_addr,
	input		[7:0]	wr_data,
	input				read,
	input		[3:0]	rd_addr,
	output	reg	[7:0]	rd_data
);

	reg			[7:0]	data_buf[15:0];
	
	always @(posedge clk or negedge rstn)
	begin
		if(!rstn) begin
			data_buf[0] <= 8'h0;
			data_buf[1] <= 8'h0;
			data_buf[2] <= 8'h0;
			data_buf[3] <= 8'h0;
			data_buf[4] <= 8'h0;
			data_buf[5] <= 8'h0;
			data_buf[6] <= 8'h0;
			data_buf[7] <= 8'h0;
			data_buf[8] <= 8'h0;
			data_buf[9] <= 8'h0;
			data_buf[10] <= 8'h0;
			data_buf[11] <= 8'h0;
			data_buf[12] <= 8'h0;
			data_buf[13] <= 8'h0;
			data_buf[14] <= 8'h0;
			data_buf[15] <= 8'h0;
		end
		else if(write) begin
			case(wr_addr)
				4'h0:	data_buf[0] <= wr_data;
				4'h1:	data_buf[1] <= wr_data;
				4'h2:	data_buf[2] <= wr_data;
				4'h3:	data_buf[3] <= wr_data;
				4'h4:	data_buf[4] <= wr_data;
				4'h5:	data_buf[5] <= wr_data;
				4'h6:	data_buf[6] <= wr_data;
				4'h7:	data_buf[7] <= wr_data;
				4'h8:	data_buf[8] <= wr_data;
				4'h9:	data_buf[9] <= wr_data;
				4'ha:	data_buf[10] <= wr_data;
				4'hb:	data_buf[11] <= wr_data;
				4'hc:	data_buf[12] <= wr_data;
				4'hd:	data_buf[13] <= wr_data;
				4'he:	data_buf[14] <= wr_data;
				4'hf:	data_buf[15] <= wr_data;
			endcase
		end
	end
	
	always @(posedge clk or negedge rstn)
	begin
		if(!rstn)
			rd_data <= 8'h0;
		else if(read) begin
			case(rd_addr)
				4'h0:	rd_data <= data_buf[0];
				4'h1:	rd_data <= data_buf[1];
				4'h2:	rd_data <= data_buf[2];
				4'h3:	rd_data <= data_buf[3];
				4'h4:	rd_data <= data_buf[4];
				4'h5:	rd_data <= data_buf[5];
				4'h6:	rd_data <= data_buf[6];
				4'h7:	rd_data <= data_buf[7];
				4'h8:	rd_data <= data_buf[8];
				4'h9:	rd_data <= data_buf[9];
				4'ha:	rd_data <= data_buf[10];
				4'hb:	rd_data <= data_buf[11];
				4'hc:	rd_data <= data_buf[12];
				4'hd:	rd_data <= data_buf[13];
				4'he:	rd_data <= data_buf[14];
				4'hf:	rd_data <= data_buf[15];
			endcase
		end
	end

endmodule	