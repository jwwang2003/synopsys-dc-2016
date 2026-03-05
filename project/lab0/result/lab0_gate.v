/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : L-2016.03-SP1
// Date      : Thu Mar  5 03:08:32 2026
/////////////////////////////////////////////////////////////


module lab0 ( iClk, iRst, oSeg7, iKeyPad, oScanSeg2, oLed, oLcdEn, oLcdRs, 
        oLcdRw, oLcdData, oLcdRst, iButton1, iButton2, iSw1 );
  output [7:0] oSeg7;
  input [7:0] iKeyPad;
  output [9:0] oScanSeg2;
  output [7:0] oLcdData;
  input iClk, iRst, iButton1, iButton2, iSw1;
  output oLed, oLcdEn, oLcdRs, oLcdRw, oLcdRst;
  wire   \*Logic1* , \*Logic0* , oLed, N75, N76, N77, N78, N79, N116, N117,
         N121, N122, N123, N124, N125, N126, N127, n73, n74, n75, n76, n77,
         n78, n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89, n90, n91,
         n92, n93, n94, n95, n96, n97, n98, n99, n100, n101, n102, n103, n104,
         n105, n106, n107, n108, n109, n110, n111, n112, n113, n114, n115,
         n116, n117, n118, n119, n120, n121, n122, n123, n124, n125, n126,
         n127, n128, n129, n130, n131, n132, n133, n134, n135, n136, n137,
         n138, n139, n140, n141, n142, n143, n144, n145, n146, n147, n148,
         n149, n150, n151, n152, n153, n154, n155, n157, n158;
  wire   [7:0] countlcd;
  assign oLcdRs = \*Logic1* ;
  assign oScanSeg2[7] = \*Logic0* ;
  assign oSeg7[7] = \*Logic0* ;
  assign oLcdData[7] = \*Logic0* ;
  assign oScanSeg2[6] = oSeg7[6];
  assign oScanSeg2[5] = oSeg7[5];
  assign oScanSeg2[4] = oSeg7[4];
  assign oScanSeg2[3] = oSeg7[3];
  assign oScanSeg2[2] = oSeg7[2];
  assign oScanSeg2[1] = oSeg7[1];
  assign oScanSeg2[0] = oSeg7[0];
  assign oLed = iSw1;

  DFFHQ \oSeg7_reg[6]  ( .D(n158), .CK(iClk), .Q(oSeg7[6]) );
  DFFHQ \oSeg7_reg[5]  ( .D(n157), .CK(iClk), .Q(oSeg7[5]) );
  DFFHQ \oSeg7_reg[4]  ( .D(N79), .CK(iClk), .Q(oSeg7[4]) );
  DFFHQ \oSeg7_reg[3]  ( .D(N78), .CK(iClk), .Q(oSeg7[3]) );
  DFFHQ \oSeg7_reg[2]  ( .D(N77), .CK(iClk), .Q(oSeg7[2]) );
  DFFHQ \oSeg7_reg[1]  ( .D(N76), .CK(iClk), .Q(oSeg7[1]) );
  DFFHQ \oSeg7_reg[0]  ( .D(N75), .CK(iClk), .Q(oSeg7[0]) );
  DFFHQ \seg_enable_reg[0]  ( .D(N116), .CK(iClk), .Q(oScanSeg2[8]) );
  DFFHQ \seg_enable_reg[1]  ( .D(N117), .CK(iClk), .Q(oScanSeg2[9]) );
  DFFHQ \countlcd_reg[0]  ( .D(n81), .CK(iClk), .Q(countlcd[0]) );
  DFFHQ \countlcd_reg[6]  ( .D(n80), .CK(iClk), .Q(countlcd[6]) );
  DFFHQ \countlcd_reg[1]  ( .D(n79), .CK(iClk), .Q(countlcd[1]) );
  DFFHQ \countlcd_reg[2]  ( .D(n78), .CK(iClk), .Q(countlcd[2]) );
  DFFHQ \countlcd_reg[3]  ( .D(n77), .CK(iClk), .Q(countlcd[3]) );
  DFFHQ \countlcd_reg[4]  ( .D(n76), .CK(iClk), .Q(countlcd[4]) );
  DFFHQ \countlcd_reg[5]  ( .D(n75), .CK(iClk), .Q(countlcd[5]) );
  DFFHQ \countlcd_reg[7]  ( .D(n74), .CK(iClk), .Q(countlcd[7]) );
  DFFHQ oLcdRw_reg ( .D(n73), .CK(iClk), .Q(oLcdRw) );
  AND2 U99 ( .A(countlcd[1]), .B(countlcd[0]), .Y(n82) );
  AND2 U100 ( .A(countlcd[2]), .B(n82), .Y(n83) );
  AND2 U101 ( .A(countlcd[3]), .B(n83), .Y(n84) );
  AND2 U102 ( .A(countlcd[4]), .B(n84), .Y(n85) );
  AND2 U103 ( .A(countlcd[5]), .B(n85), .Y(n86) );
  AND2 U104 ( .A(countlcd[6]), .B(n86), .Y(n87) );
  INV U105 ( .A(n135), .Y(n88) );
  LOGIC_1 U106 ( .LOGIC_1_PIN(\*Logic1* ) );
  XOR2 U108 ( .A(countlcd[1]), .B(countlcd[0]), .Y(N121) );
  XOR2 U109 ( .A(countlcd[2]), .B(n82), .Y(N122) );
  XOR2 U110 ( .A(countlcd[3]), .B(n83), .Y(N123) );
  XOR2 U111 ( .A(countlcd[4]), .B(n84), .Y(N124) );
  XOR2 U112 ( .A(countlcd[5]), .B(n85), .Y(N125) );
  XOR2 U113 ( .A(countlcd[6]), .B(n86), .Y(N126) );
  XOR2 U114 ( .A(countlcd[7]), .B(n87), .Y(N127) );
  INV U115 ( .A(n89), .Y(oLcdData[6]) );
  AOI211 U116 ( .A0(n90), .A1(countlcd[3]), .B0(n91), .C0(n92), .Y(n89) );
  OR2 U117 ( .A(n93), .B(n94), .Y(oLcdData[5]) );
  INV U118 ( .A(n95), .Y(oLcdData[3]) );
  AOI211 U119 ( .A0(n96), .A1(n91), .B0(n94), .C0(n92), .Y(n95) );
  NOR3B U120 ( .AN(n90), .B(countlcd[3]), .C(countlcd[6]), .Y(n94) );
  OR2 U121 ( .A(n91), .B(oLcdData[0]), .Y(oLcdData[2]) );
  NOR2B U122 ( .AN(countlcd[5]), .B(countlcd[4]), .Y(n91) );
  OR2 U123 ( .A(n92), .B(oLcdData[4]), .Y(oLcdData[1]) );
  INV U124 ( .A(n97), .Y(oLcdData[4]) );
  AOI2BB1 U125 ( .A0N(n98), .A1N(n96), .B0(n93), .Y(n97) );
  OAI31 U126 ( .A0(n99), .A1(countlcd[6]), .A2(n98), .B0(n100), .Y(oLcdData[0]) );
  NOR2 U127 ( .A(n92), .B(n93), .Y(n100) );
  NOR3B U128 ( .AN(n101), .B(countlcd[4]), .C(countlcd[5]), .Y(n93) );
  NOR3B U129 ( .AN(n102), .B(countlcd[3]), .C(n103), .Y(n92) );
  XOR2 U130 ( .A(countlcd[6]), .B(countlcd[5]), .Y(n102) );
  INV U131 ( .A(n90), .Y(n98) );
  NOR2B U132 ( .AN(countlcd[4]), .B(countlcd[5]), .Y(n90) );
  OAI221 U133 ( .A0(n104), .A1(n105), .B0(n106), .B1(n107), .C0(n108), .Y(n157) );
  AOI21 U134 ( .A0(oSeg7[5]), .A1(n109), .B0(n110), .Y(n108) );
  NOR2B U135 ( .AN(n111), .B(n112), .Y(n104) );
  INV U136 ( .A(n113), .Y(n158) );
  AOI221 U137 ( .A0(n112), .A1(n114), .B0(oSeg7[6]), .B1(n109), .C0(n115), .Y(
        n113) );
  OAI222 U138 ( .A0(n106), .A1(n107), .B0(n116), .B1(n117), .C0(n118), .C1(
        n111), .Y(n115) );
  NOR2B U139 ( .AN(n119), .B(n120), .Y(n116) );
  INV U140 ( .A(countlcd[2]), .Y(oLcdEn) );
  OAI21 U141 ( .A0(countlcd[0]), .A1(n121), .B0(n122), .Y(n81) );
  OAI2BB1 U142 ( .A0N(N126), .A1N(n123), .B0(n122), .Y(n80) );
  OAI2BB1 U143 ( .A0N(N121), .A1N(n123), .B0(n122), .Y(n79) );
  OAI2BB1 U144 ( .A0N(N122), .A1N(n123), .B0(n122), .Y(n78) );
  OAI2BB1 U145 ( .A0N(N123), .A1N(n123), .B0(n122), .Y(n77) );
  OAI2BB1 U146 ( .A0N(N124), .A1N(n123), .B0(n122), .Y(n76) );
  OAI2BB1 U147 ( .A0N(N125), .A1N(n123), .B0(n122), .Y(n75) );
  NOR2B U148 ( .AN(N127), .B(n121), .Y(n74) );
  INV U149 ( .A(n123), .Y(n121) );
  NOR2B U150 ( .AN(n122), .B(oLcdRst), .Y(n123) );
  OAI2BB1 U151 ( .A0N(oLcdRw), .A1N(n124), .B0(n122), .Y(n73) );
  NAND2 U152 ( .A(n125), .B(n126), .Y(n122) );
  NOR4BB U153 ( .AN(countlcd[5]), .BN(countlcd[2]), .C(oLcdRst), .D(
        countlcd[7]), .Y(n126) );
  INV U154 ( .A(n124), .Y(oLcdRst) );
  NOR4BB U155 ( .AN(countlcd[1]), .BN(countlcd[0]), .C(n103), .D(n96), .Y(n125) );
  INV U156 ( .A(n101), .Y(n96) );
  NOR2B U157 ( .AN(countlcd[6]), .B(n99), .Y(n101) );
  INV U158 ( .A(countlcd[3]), .Y(n99) );
  INV U159 ( .A(countlcd[4]), .Y(n103) );
  NOR2B U160 ( .AN(n127), .B(iButton2), .Y(n124) );
  OAI211 U162 ( .A0(n128), .A1(n105), .B0(n129), .C0(n130), .Y(N79) );
  AOI22 U163 ( .A0(oSeg7[4]), .A1(n109), .B0(n131), .B1(n132), .Y(n130) );
  INV U164 ( .A(n133), .Y(n129) );
  OAI221 U165 ( .A0(n134), .A1(n135), .B0(n119), .B1(n111), .C0(n136), .Y(N78)
         );
  AOI21 U166 ( .A0(oSeg7[3]), .A1(n109), .B0(n133), .Y(n136) );
  OAI22 U167 ( .A0(n137), .A1(n107), .B0(n106), .B1(n117), .Y(n133) );
  NOR2B U168 ( .AN(n119), .B(n114), .Y(n106) );
  INV U169 ( .A(n138), .Y(n107) );
  INV U170 ( .A(n112), .Y(n135) );
  NOR2B U171 ( .AN(n105), .B(n120), .Y(n134) );
  OAI211 U172 ( .A0(n128), .A1(n139), .B0(n140), .C0(n141), .Y(N77) );
  AOI222 U173 ( .A0(n142), .A1(n143), .B0(n138), .B1(n114), .C0(oSeg7[2]), 
        .C1(n109), .Y(n141) );
  NAND2 U174 ( .A(n144), .B(n145), .Y(N76) );
  AOI222 U175 ( .A0(n112), .A1(n131), .B0(n142), .B1(n146), .C0(n132), .C1(
        n114), .Y(n145) );
  INV U176 ( .A(n137), .Y(n114) );
  INV U177 ( .A(n118), .Y(n146) );
  NOR2B U178 ( .AN(n119), .B(n131), .Y(n118) );
  NOR2B U179 ( .AN(n139), .B(n143), .Y(n119) );
  INV U180 ( .A(iKeyPad[4]), .Y(n139) );
  AOI222 U181 ( .A0(iKeyPad[4]), .A1(n147), .B0(oSeg7[1]), .B1(n109), .C0(n120), .C1(n138), .Y(n144) );
  INV U182 ( .A(n128), .Y(n147) );
  OAI211 U183 ( .A0(n128), .A1(n105), .B0(n140), .C0(n148), .Y(N75) );
  AOI222 U184 ( .A0(n120), .A1(n138), .B0(iKeyPad[4]), .B1(n149), .C0(oSeg7[0]), .C1(n109), .Y(n148) );
  OAI22 U185 ( .A0(iKeyPad[7]), .A1(n150), .B0(n151), .B1(n152), .Y(n109) );
  NOR2B U186 ( .AN(iKeyPad[3]), .B(iRst), .Y(n151) );
  NAND2B U187 ( .AN(n142), .B(n111), .Y(n149) );
  AOI21 U188 ( .A0(n153), .A1(n120), .B0(n110), .Y(n140) );
  OAI2BB2 U189 ( .B0(n137), .B1(n154), .A0N(n131), .A1N(n132), .Y(n110) );
  NOR2B U190 ( .AN(n117), .B(n112), .Y(n154) );
  INV U191 ( .A(n142), .Y(n117) );
  NOR3B U192 ( .AN(iKeyPad[1]), .B(n112), .C(iRst), .Y(n142) );
  NOR2 U193 ( .A(n120), .B(n131), .Y(n137) );
  NOR3B U194 ( .AN(iKeyPad[6]), .B(iKeyPad[4]), .C(iKeyPad[5]), .Y(n131) );
  NOR2B U195 ( .AN(iKeyPad[5]), .B(iKeyPad[4]), .Y(n120) );
  INV U196 ( .A(n143), .Y(n105) );
  NOR2B U197 ( .AN(iKeyPad[7]), .B(n150), .Y(n143) );
  OR3 U198 ( .A(iKeyPad[4]), .B(iKeyPad[6]), .C(iKeyPad[5]), .Y(n150) );
  NOR3B U199 ( .AN(n111), .B(n112), .C(n138), .Y(n128) );
  NOR3B U200 ( .AN(iKeyPad[3]), .B(n152), .C(iRst), .Y(n138) );
  INV U201 ( .A(n155), .Y(n152) );
  AOI211 U202 ( .A0(n127), .A1(iKeyPad[1]), .B0(n153), .C0(n112), .Y(n155) );
  INV U203 ( .A(iRst), .Y(n127) );
  INV U204 ( .A(n132), .Y(n111) );
  NOR3B U205 ( .AN(n153), .B(iKeyPad[1]), .C(n88), .Y(n132) );
  NOR2B U206 ( .AN(iKeyPad[0]), .B(iRst), .Y(n112) );
  NOR2B U207 ( .AN(iKeyPad[2]), .B(iRst), .Y(n153) );
  NOR3B U208 ( .AN(oScanSeg2[8]), .B(iRst), .C(iButton1), .Y(N117) );
  OR3 U209 ( .A(iRst), .B(oScanSeg2[9]), .C(iButton1), .Y(N116) );
  LOGIC_0 U107 ( .LOGIC_0_PIN(\*Logic0* ) );
endmodule

