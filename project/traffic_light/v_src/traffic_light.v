module traffic_light(
	input			clk,
	input			rst,
	output	reg		nsr,			// north and south red 
	output	reg		nsy,			// north and south yellow
	output	reg		nsg,			// north and south green

	output	reg		wer,			// east and west
	output	reg		wey,
	output	reg		weg,
	
	output	[7:0]	seg_out00,
	output	[7:0]	seg_out01,
	output	[7:0]	seg_out10,
	output	[7:0]	seg_out11
);

	reg		[5:0]	cnt;		// second counter
	reg		[5:0]	cnt_dn00;		// count down for ns
	reg		[3:0]	cnt_dn01;
	reg		[5:0]	cnt_dn10;		// count down for we
	reg		[3:0]	cnt_dn11;
	reg				seg_en0;
	reg				seg_en1;
	
	always @(posedge clk)		// count for light change
	begin
		if(rst)
			cnt <= 6'h1;
		else if(cnt == 6'd40)
			cnt <= 6'h1;
		else
			cnt <= cnt + 1'b1;
	end
	
	always @(cnt)		// get light state in each second
	begin
		if((1 <= cnt && cnt <= 12) || (cnt == 14 || cnt == 16 || cnt == 18)) begin
			nsr = 1'b0;
			nsy = 1'b0;
			nsg = 1'b1;
		end
		else if(cnt == 13 || cnt == 15 || cnt == 17) begin
			nsr = 1'b0;
			nsy = 1'b0;
			nsg = 1'b0;
		end
		else if(cnt == 19 || cnt == 20) begin
			nsr = 1'b0;
			nsy = 1'b1;
			nsg = 1'b0;
		end
		else begin
			nsr = 1'b1;
			nsy = 1'b0;
			nsg = 1'b0;
		end
		
		if((cnt >= 21 && cnt <= 32) || (cnt == 34 || cnt == 36 || cnt == 38)) begin
			wer = 1'b0;
			wey = 1'b0;
			weg = 1'b1;
		end
		else if(cnt == 33 || cnt == 35 || cnt == 37) begin
			wer = 1'b0;
			wey = 1'b0;
			weg = 1'b0;
		end
		else if(cnt == 39 || cnt == 40) begin
			wer = 1'b0;
			wey = 1'b1;
			weg = 1'b0;
		end
		else begin
			wer = 1'b1;
			wey = 1'b0;
			weg = 1'b0;
		end
	end 
	
	// count down part
	always @(posedge clk)					// for ns
	begin
		if(rst) begin
			cnt_dn00 <= 4'h8;
			cnt_dn01 <= 4'h1;
		end
		else begin
			if(cnt < 6'd9) begin
				cnt_dn00 <= 6'd8 - cnt;
				cnt_dn01 <= 4'h1;
			end
			else if(cnt < 6'd18) begin
				cnt_dn00 <= 6'd18 - cnt;
				cnt_dn01 <= 4'h0;
			end
			else if(cnt < 6'd21) begin
				cnt_dn00 <= 6'd20 - cnt;
				cnt_dn01 <= 4'h2;
			end
			else if(cnt < 6'd31) begin
				cnt_dn00 <= 6'd30 - cnt;
				cnt_dn01 <= 4'h1;
			end
			else if(cnt < 6'd40) begin
				cnt_dn00 <= 6'd40 - cnt;
				cnt_dn01 <= 4'h0;
			end
			else begin
				cnt_dn00 <= 4'd8;
				cnt_dn01 <= 4'h1;
			end
		end
	end
	
	always @(posedge clk)					// for we
	begin
		if(rst) begin
			cnt_dn10 <= 4'h0;
			cnt_dn11 <= 4'h2;
		end
		else begin
			if(cnt < 6'd11) begin
				cnt_dn10 <= 6'd10 - cnt;
				cnt_dn11 <= 4'h1;
			end
			else if(cnt < 6'd20) begin
				cnt_dn10 <= 6'd20 - cnt;
				cnt_dn11 <= 4'h0;
			end
			else if(cnt < 6'd29) begin
				cnt_dn10 <= 6'd28 - cnt;
				cnt_dn11 <= 4'h1;
			end
			else if(cnt < 6'd38) begin
				cnt_dn10 <= 6'd38 - cnt;
				cnt_dn11 <= 4'h0;
			end
			else if(cnt == 6'd40) begin
				cnt_dn10 <= 4'h0;
				cnt_dn11 <= 4'h2;
			end
		end
	end
	
	always @(posedge clk)	// seg enable control
	begin
		if(rst)
			seg_en0 <= 1'b1;
		else if((cnt == 6'd18) || (cnt == 6'd19))
			seg_en0 <= 1'b0;
		else
			seg_en0 <= 1'b1;
	end
	
	always @(posedge clk)	// seg enable control
	begin
		if(rst)
			seg_en1 <= 1'b1;
		else if((cnt == 6'd38) || (cnt == 6'd39))
			seg_en1 <= 1'b0;
		else
			seg_en1 <= 1'b1;
	end
	
	seg7driver	seg00_inst(
		.num(cnt_dn00[3:0]),
		.point(1'b0),
		.en(seg_en0),
		.seg(seg_out00)
	);
	
	seg7driver	seg01_inst(
		.num(cnt_dn01),
		.point(1'b0),
		.en(seg_en0),
		.seg(seg_out01)
	);
	
	seg7driver	seg10_inst(
		.num(cnt_dn10[3:0]),
		.point(1'b0),
		.en(seg_en1),
		.seg(seg_out10)
	);
	
	seg7driver	seg11_inst(
		.num(cnt_dn11),
		.point(1'b0),
		.en(seg_en1),
		.seg(seg_out11)
	);

endmodule