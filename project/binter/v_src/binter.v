module binter(
	input				APP_CLK,
	input               APP_RSTN,
	input               APP_CS,

	output 		        APP_RD,
	input        [15:0] APP_DI,
	input               APP_Empty,

	output 		        APP_WR,
	output       [15:0] APP_DO,	
	input               APP_Full
);

	reg					fifo_rd;
	reg					fifo_wr;
	reg			 [7:0]	sum_temp;
	reg			 [7:0]	sum_temp_dly;
	wire		 [7:0]	ram_rd_data;
	reg			 [7:0]	result;
	reg			 [3:0]	wr_addr;
	reg			 [3:0]	rd_addr;
	reg					data_valid;
	reg					out_phase;
	reg					sum_valid;
	wire				ram_wr;
	wire				ram_rd;
	reg					rd_valid;
	
	// read data from fifo interface
	always @(posedge APP_CLK or negedge APP_RSTN)
	begin
		if(!APP_RSTN)
			fifo_rd <= 1'b0;
		else if(!APP_Empty) 
			fifo_rd <= 1'b1;
		else
			fifo_rd <= 1'b0;
	end
	assign APP_RD = fifo_rd & (!APP_Empty);
	
	always @(posedge APP_CLK or negedge APP_RSTN)
	begin
		if(!APP_RSTN) begin
			data_valid <= 1'b0;
			sum_valid <= 1'b0;
			rd_valid <= 1'b0;
		end
		else begin
			data_valid <= APP_RD;
			sum_valid <= data_valid;
			rd_valid <= ram_rd;
		end
	end
		
	always @(posedge APP_CLK or negedge APP_RSTN)
	begin
		if(!APP_RSTN)
			sum_temp <= 8'h0;
		else if(data_valid)
			sum_temp <= (APP_DI[15:8] >> 1) + (APP_DI[7:0] >> 1);
	end
	assign ram_wr = sum_valid && (!out_phase);
	
	always @(posedge APP_CLK or negedge APP_RSTN)
	begin
		if(!APP_RSTN)
			wr_addr <= 4'h0;
		else if(ram_wr)
			wr_addr <= wr_addr + 1'b1;
	end
	
	always @(posedge APP_CLK or negedge APP_RSTN)
	begin
		if(!APP_RSTN)
			rd_addr <= 4'h0;
		else if(ram_rd)
			rd_addr <= rd_addr + 1'b1;
	end
	
	ram	ram_inst(
		.clk		(APP_CLK),
		.rstn		(APP_RSTN),
		.write		(ram_wr),
		.wr_addr	(wr_addr),
		.wr_data	(sum_temp),
		.read		(ram_rd),
		.rd_addr	(rd_addr),
		.rd_data	(ram_rd_data)
	);
	
	always @(posedge APP_CLK or negedge APP_RSTN)
	begin
		if(!APP_RSTN)
			out_phase <= 1'b0;
		else if((wr_addr == 4'hf) && sum_valid)
			out_phase <= 1'b1;
		else if((rd_addr == 4'hf) && sum_valid)
			out_phase <= 1'b0;
	end
	assign ram_rd = out_phase && sum_valid;
	
	always @(posedge APP_CLK or negedge APP_RSTN)
	begin
		if(!APP_RSTN)
			sum_temp_dly <= 8'h0;
		else
			sum_temp_dly <= sum_temp;
	end
	
	always @(posedge APP_CLK or negedge APP_RSTN)
	begin
		if(!APP_RSTN)
			result <= 8'h0;
		else if(rd_valid)
			result <= (sum_temp_dly >> 1) + (ram_rd_data >> 1);
	end
	
	always @(posedge APP_CLK or negedge APP_RSTN)
	begin
		if(!APP_RSTN)
			fifo_wr <= 1'b0;
		else
			fifo_wr <= rd_valid;
	end
	assign APP_WR = fifo_wr && (!APP_Full);
	assign APP_DO = {8'h00,result};
  	
endmodule