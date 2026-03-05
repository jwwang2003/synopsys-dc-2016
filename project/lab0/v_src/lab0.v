/*============================================================
 *	Description : 	This lab presents some examples of using 
 *					some virtual instruments provided by VriInstrument.
 *					For more detail information, please refer to 
 *					the  VeriInstrumentHelp.chm
 *	Author		:	310 laboratory
 *  Update INFO :	(1) file created @2014/3/13
 *===========================================================*/
 
 module		lab0(
				// global signal
					iClk,
					iRst,
				// for 7-segment
					oSeg7,
				// for 4x4 keypad
					iKeyPad,
				// for scanning 7-segment 
					oScanSeg2,
				// for led
					oLed,
				// for Text LCD display
					oLcdEn,
					oLcdRs,
					oLcdRw,
					oLcdData,
					oLcdRst,
				// for button
					iButton1,			// rst for scanning 7seg	
					iButton2,			// button for lcd display
				// for switch		
					iSw1				// switch for led

				);
// 7-segment parameters
parameter		SEG1	=	8'b0000_0110,
                SEG2	=	8'b0101_1011,
                SEG3	=	8'b0100_1111,
                SEG4	=	8'b0110_0110,
                SEG5	=	8'b0110_1101,
                SEG6	=	8'b0111_1101,
                SEG7	=	8'b0000_0111,
                SEG8	=	8'b0111_1111,
                SEG9	=	8'b0110_0111,
                SEG10	=	8'b0111_0111,
                SEG11	=	8'b0111_1100,
                SEG12	=	8'b0011_1001,
                SEG13	=	8'b0101_1110,
                SEG14	=	8'b0111_1001,
                SEG15	=	8'b0111_0001,
				SEG0	=	8'b0011_1111;
// text lcd parameters
parameter		WORD0	=	8'h00,				//	space
				WORD1	=	8'h00,				//	space
				WORD2	=	8'h28,				//	H
				WORD3	=	8'h45,				//	e
				WORD4	=	8'h4c,				//	l
				WORD5	=	8'h4c,				//	l
				WORD6	=	8'h4f,				//  o
				WORD7	=	8'h00,				//	space
				WORD8	=	8'h00,				//	space
				WORD9	=	8'h37,				//	W
				WORD10	=	8'h4f,				//	o
				WORD11	=	8'h52,				//	r
				WORD12	=	8'h4c,				//	l
				WORD13	=	8'h44,				//	d
				WORD14	=	8'h00,				//	space
				WORD15	=	8'h00;				//	space
//=======================================
input			iClk;
input			iRst;

//
output	[7:0]	oSeg7;
input	[7:0]	iKeyPad;
output			oLed;
output	[9:0]	oScanSeg2;

output			oLcdEn;
output			oLcdRs;
output			oLcdRw;
output	[7:0]	oLcdData;
output			oLcdRst;

//
input			iButton1;
input			iButton2;

input			iSw1;		

//

reg		[7:0]	oSeg7;
reg		[7:0]	countlcd;	
reg				oLcdRw;
reg		[7:0]	oLcdData;
wire			countlimit;
//======================================




// for 7-segment and keypad; the number which you push on the keypad 
// will be showed by the 7-segment.
					
reg		[3:0]	colreg;
reg		[3:0]	rowreg;

always @(iKeyPad or iRst)
	if(iRst) begin
		colreg	=	4'b0;
		rowreg	=	4'b0;
	end else begin
		colreg	=	iKeyPad[3:0];
		rowreg	=	iKeyPad[7:4];
	end
	
always @(posedge iClk)
	case(1)
		rowreg[0] :	
			case(1)
				colreg[0] : oSeg7 = SEG1;		// 1
				colreg[1] : oSeg7 = SEG2;		// 2
				colreg[2] : oSeg7 = SEG3;		// 3
				colreg[3] : oSeg7 = SEG4;		// 4
				default	  : oSeg7 = oSeg7;
			endcase
		rowreg[1] :
			case(1)
				colreg[0] : oSeg7 = SEG5;		// 5
				colreg[1] : oSeg7 = SEG6;		// 6
				colreg[2] : oSeg7 = SEG7;	    // 7
				colreg[3] :	oSeg7 = SEG8;		// 8
				default   : oSeg7 = oSeg7;
			endcase
		rowreg[2] :
			case(1)
				colreg[0] :	oSeg7 = SEG9;		// 9
				colreg[1] : oSeg7 = SEG0;		// a
				colreg[2] : oSeg7 = SEG10;		// b
				colreg[3] : oSeg7 = SEG11;		// c
				default   : oSeg7 = oSeg7;
			endcase
		rowreg[3] :
			case(1)
				colreg[0] : oSeg7 = SEG12;		// d
				colreg[1] : oSeg7 = SEG13;		// e
				colreg[2] : oSeg7 = SEG14;		// f
				colreg[3] : oSeg7 = SEG15;		// 0
				default   : oSeg7 = oSeg7;
			endcase
		default   : oSeg7 = oSeg7;
	endcase

// for scanning 7-segment, show a constant number

reg		[1:0]	seg_enable;

always @(posedge iClk)
	if(iRst | iButton1)
		seg_enable	<=	2'b01;
	else
		seg_enable	<=	{seg_enable[0],seg_enable[1]};

assign	oScanSeg2[7:0]	=	oSeg7;
assign	oScanSeg2[9:8]	=	seg_enable;

// for 	switch and led. 

assign	oLed = iSw1 ;

// for text lcd display 

always @(posedge iClk)
	if(oLcdRst)
		countlcd	<=	8'd0;
	else if(countlimit)
		countlcd	<=	countlcd;
	else
		countlcd	<=	countlcd + 1'b1;
always @(posedge iClk)
	if(oLcdRst)
		oLcdRw	<=	1'b0;
	else if(countlimit)
		oLcdRw	<=	1'b1;
		
assign	oLcdRst	=	iRst || iButton2 ;
assign	oLcdRs	=	1'b1;
assign	countlimit = (countlcd == 8'd127);
assign	oLcdEn = ~countlcd[2];
always @(countlcd[3] or countlcd[4] or countlcd[5] or countlcd[6] )
	case(countlcd[6:3])
		4'd0	:	oLcdData	<=	WORD0 ;
		4'd1	:	oLcdData	<=	WORD1 ;
		4'd2	:	oLcdData	<=	WORD2 ;
		4'd3	:	oLcdData	<=	WORD3 ;
		4'd4	:	oLcdData	<=	WORD4 ;
		4'd5	:	oLcdData	<=	WORD5 ;
		4'd6	:	oLcdData	<=	WORD6 ;
		4'd7	:	oLcdData	<=	WORD7 ;
		4'd8	:	oLcdData	<=	WORD8 ;
		4'd9	:	oLcdData	<=	WORD9 ;
		4'd10	:	oLcdData	<=	WORD10;
		4'd11	:	oLcdData	<=	WORD11;
		4'd12	:	oLcdData	<=	WORD12;
		4'd13	:	oLcdData	<=	WORD13;
		4'd14	:	oLcdData	<=	WORD14;
		4'd15	:	oLcdData	<=	WORD15;
	endcase


endmodule
					

		
 
