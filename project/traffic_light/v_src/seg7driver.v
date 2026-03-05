module seg7driver(
	input		[3:0]	num,			// show number
	input				point,
	input				en,				// on or off
	output		[7:0]	seg				// output to light each segment
);

	parameter	SEG1	=	7'b000_0110,
                SEG2	=	7'b101_1011,
                SEG3	=	7'b100_1111,
                SEG4	=	7'b110_0110,
                SEG5	=	7'b110_1101,
                SEG6	=	7'b111_1101,
                SEG7	=	7'b000_0111,
                SEG8	=	7'b111_1111,
                SEG9	=	7'b110_0111,
                SEG10	=	7'b111_0111,
                SEG11	=	7'b111_1100,
                SEG12	=	7'b011_1001,
                SEG13	=	7'b101_1110,
                SEG14	=	7'b111_1001,
                SEG15	=	7'b111_0001,
				SEG0	=	7'b011_1111,
				SEGOFF	=	7'b000_0000;
	
	reg		[6:0]	seg_r;
				
	always @(num)
		case(num)
			4'h0:	seg_r = SEG0;
			4'h1:	seg_r = SEG1;
			4'h2:	seg_r = SEG2;
			4'h3:	seg_r = SEG3;
			4'h4:	seg_r = SEG4;
			4'h5:	seg_r = SEG5;
			4'h6:	seg_r = SEG6;
			4'h7:	seg_r = SEG7;
			4'h8:	seg_r = SEG8;
			4'h9:	seg_r = SEG9;
			4'ha:	seg_r = SEG10;
			4'hb:	seg_r = SEG11;
			4'hc:	seg_r = SEG12;
			4'hd:	seg_r = SEG13;
			4'he:	seg_r = SEG14;
			4'hf:	seg_r = SEG15;
			default:	seg_r = SEGOFF;
		endcase
	
	assign seg[0] = seg_r[0] & en;  
	assign seg[1] = seg_r[1] & en;
	assign seg[2] = seg_r[2] & en;  
	assign seg[3] = seg_r[3] & en; 
	assign seg[4] = seg_r[4] & en;
	assign seg[5] = seg_r[5] & en;  
	assign seg[6] = seg_r[6] & en; 
	assign seg[7] = point & en;

endmodule