/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : L-2016.03-SP1
// Date      : Thu Mar  5 03:16:26 2026
/////////////////////////////////////////////////////////////


module traffic_light ( clk, rst, nsr, nsy, nsg, wer, wey, weg, seg_out00, 
        seg_out01, seg_out10, seg_out11 );
  output [7:0] seg_out00;
  output [7:0] seg_out01;
  output [7:0] seg_out10;
  output [7:0] seg_out11;
  input clk, rst;
  output nsr, nsy, nsg, wer, wey, weg;
  wire   N11, N79, N80, N81, N82, N83, N84, seg_en0, seg_en1, N157, n258, n259,
         n260, n261, n262, n263, \seg_out10[7] , n281, n282, n283, n284, n285,
         n286, n287, n288, n289, n290, n291, n292, n293, n294, n295, n296,
         n297, n298, n299, n300, n301, n302, n303, n304, n305, n306, n307,
         n308, n309, n310, n311, n312, n313, n314, n315, n316, n317, n318,
         n319, n320, n321, n322, n323, n324, n325, n326, n327, n328, n329,
         n330, n331, n332, n333, n334, n335, n336, n337, n338, n339, n340,
         n341, n342, n343, n344, n345, n346, n347, n348, n349, n350, n351,
         n352, n353, n354, n355, n356, n357, n358, n359, n360, n361, n362,
         n363, n364, n365, n366, n367, n368, n369, n370, n371, n372, n373,
         n374, n375, n376, n377, n378, n379, n380, n381, n382, n383, n384,
         n385, n386, n387, n388, n389, n390, n391, n392, n393, n394, n395,
         n396, n397, n398, n399, n400, n401, n402, n403, n404, n405, n406,
         n407, n408, n409, n410, n411, n412, n413, n414, n415, n416, n417,
         n418, n419, n420, n421, n422, n423, n424, n425, n426, n427, n428,
         n429, n430, n431, n432, n433, n434, n435, n436, n437, n438, n439,
         n440, n441, n442, n443, n444, n445, n446, n447, n448, n449, n450,
         n451, n452;
  wire   [5:0] cnt;
  wire   [3:0] cnt_dn00;
  wire   [3:0] cnt_dn01;
  wire   [3:0] cnt_dn10;
  wire   [3:0] cnt_dn11;
  assign seg_out01[0] = seg_out01[3];
  assign seg_out11[0] = seg_out11[3];
  assign seg_out01[1] = seg_en0;
  assign seg_out11[1] = seg_en1;
  assign seg_out01[7] = \seg_out10[7] ;
  assign seg_out00[7] = \seg_out10[7] ;
  assign seg_out11[7] = \seg_out10[7] ;
  assign seg_out10[7] = \seg_out10[7] ;

  DFFHQ \cnt_reg[0]  ( .D(N11), .CK(clk), .Q(cnt[0]) );
  DFFHQ \cnt_reg[5]  ( .D(n448), .CK(clk), .Q(cnt[5]) );
  DFFHQ \cnt_reg[1]  ( .D(n452), .CK(clk), .Q(cnt[1]) );
  DFFHQ \cnt_reg[2]  ( .D(n451), .CK(clk), .Q(cnt[2]) );
  DFFHQ \cnt_reg[3]  ( .D(n450), .CK(clk), .Q(cnt[3]) );
  DFFHQ \cnt_reg[4]  ( .D(n449), .CK(clk), .Q(cnt[4]) );
  DFFHQ \cnt_dn00_reg[3]  ( .D(N82), .CK(clk), .Q(cnt_dn00[3]) );
  DFFHQ \cnt_dn00_reg[2]  ( .D(N81), .CK(clk), .Q(cnt_dn00[2]) );
  DFFHQ \cnt_dn00_reg[1]  ( .D(N80), .CK(clk), .Q(cnt_dn00[1]) );
  DFFHQ \cnt_dn00_reg[0]  ( .D(N79), .CK(clk), .Q(cnt_dn00[0]) );
  DFFHQ \cnt_dn01_reg[1]  ( .D(N84), .CK(clk), .Q(cnt_dn01[1]) );
  DFFHQ \cnt_dn01_reg[0]  ( .D(N83), .CK(clk), .Q(cnt_dn01[0]) );
  DFFHQ \cnt_dn10_reg[3]  ( .D(n263), .CK(clk), .Q(cnt_dn10[3]) );
  DFFHQ \cnt_dn10_reg[2]  ( .D(n262), .CK(clk), .Q(cnt_dn10[2]) );
  DFFHQ \cnt_dn10_reg[1]  ( .D(n261), .CK(clk), .Q(cnt_dn10[1]) );
  DFFHQ \cnt_dn10_reg[0]  ( .D(n260), .CK(clk), .Q(cnt_dn10[0]) );
  DFFHQ \cnt_dn11_reg[1]  ( .D(n259), .CK(clk), .Q(cnt_dn11[1]) );
  DFFHQ \cnt_dn11_reg[0]  ( .D(n258), .CK(clk), .Q(cnt_dn11[0]) );
  DFFHQ seg_en0_reg ( .D(n447), .CK(clk), .Q(seg_en0) );
  DFFHQ seg_en1_reg ( .D(N157), .CK(clk), .Q(seg_en1) );
  OR2 U333 ( .A(cnt[0]), .B(cnt[1]), .Y(n281) );
  INV U334 ( .A(n281), .Y(n282) );
  LOGIC_0 U335 ( .LOGIC_0_PIN(\seg_out10[7] ) );
  NOR2 U336 ( .A(n283), .B(weg), .Y(wey) );
  NOR3B U337 ( .AN(n283), .B(n284), .C(weg), .Y(wer) );
  NOR2 U338 ( .A(n285), .B(n286), .Y(n283) );
  NOR2B U339 ( .AN(n287), .B(n288), .Y(n285) );
  OAI22 U340 ( .A0(cnt[5]), .A1(n289), .B0(cnt[0]), .B1(n288), .Y(weg) );
  NOR2B U341 ( .AN(seg_out11[4]), .B(cnt_dn11[1]), .Y(seg_out11[5]) );
  NOR2 U342 ( .A(n290), .B(n291), .Y(seg_out11[2]) );
  NOR2B U343 ( .AN(cnt_dn11[1]), .B(cnt_dn11[0]), .Y(n290) );
  OR2 U344 ( .A(seg_out11[6]), .B(seg_out11[4]), .Y(seg_out11[3]) );
  NOR2B U345 ( .AN(cnt_dn11[1]), .B(n291), .Y(seg_out11[6]) );
  NOR2B U346 ( .AN(n292), .B(n291), .Y(seg_out10[6]) );
  OAI211 U347 ( .A0(cnt_dn10[2]), .A1(n293), .B0(n294), .C0(n295), .Y(n292) );
  NOR2 U348 ( .A(n296), .B(n291), .Y(seg_out10[5]) );
  NOR2B U349 ( .AN(n294), .B(n297), .Y(n296) );
  NOR2 U350 ( .A(n298), .B(n299), .Y(n294) );
  MX2 U351 ( .A(n300), .B(n301), .S0(cnt_dn10[1]), .Y(n299) );
  OAI21 U352 ( .A0(cnt_dn10[0]), .A1(n302), .B0(n295), .Y(n301) );
  NOR2 U353 ( .A(n303), .B(n291), .Y(seg_out10[3]) );
  NOR2B U354 ( .AN(n304), .B(n297), .Y(n303) );
  NOR2 U355 ( .A(cnt_dn10[0]), .B(n305), .Y(n297) );
  MX2 U356 ( .A(cnt_dn10[1]), .B(n306), .S0(cnt_dn10[2]), .Y(n305) );
  MX2 U357 ( .A(n293), .B(n307), .S0(cnt_dn10[0]), .Y(n304) );
  XNOR2 U358 ( .A(cnt_dn10[2]), .B(cnt_dn10[1]), .Y(n307) );
  NOR2B U359 ( .AN(seg_en1), .B(n308), .Y(seg_out10[2]) );
  NOR4 U360 ( .A(n298), .B(n300), .C(n309), .D(n310), .Y(n308) );
  NOR2B U361 ( .AN(cnt_dn10[0]), .B(cnt_dn10[2]), .Y(n310) );
  NOR2 U362 ( .A(cnt_dn10[1]), .B(n311), .Y(n309) );
  NOR2B U363 ( .AN(cnt_dn10[2]), .B(n312), .Y(n311) );
  NOR2 U364 ( .A(n313), .B(n291), .Y(seg_out10[1]) );
  AOI2BB1 U365 ( .A0N(cnt_dn10[1]), .A1N(n314), .B0(n315), .Y(n313) );
  OAI22 U366 ( .A0(cnt_dn10[2]), .A1(n316), .B0(n293), .B1(n317), .Y(n315) );
  AOI2BB1 U367 ( .A0N(cnt_dn10[3]), .A1N(cnt_dn10[0]), .B0(n316), .Y(n314) );
  AOI31 U368 ( .A0(n318), .A1(n319), .A2(n293), .B0(n291), .Y(seg_out10[0]) );
  NAND2B U369 ( .AN(cnt_dn10[3]), .B(cnt_dn10[1]), .Y(n293) );
  XOR2 U370 ( .A(n300), .B(cnt_dn10[0]), .Y(n319) );
  MX2 U371 ( .A(n320), .B(n295), .S0(cnt_dn10[1]), .Y(n318) );
  INV U372 ( .A(n298), .Y(n320) );
  NOR2 U373 ( .A(n321), .B(n322), .Y(seg_out01[2]) );
  NOR2B U374 ( .AN(cnt_dn01[1]), .B(cnt_dn01[0]), .Y(n321) );
  OR2 U375 ( .A(seg_out01[6]), .B(seg_out01[4]), .Y(seg_out01[3]) );
  NOR2B U376 ( .AN(cnt_dn01[1]), .B(n322), .Y(seg_out01[6]) );
  NOR2 U377 ( .A(n323), .B(n322), .Y(seg_out00[6]) );
  AOI211 U378 ( .A0(n324), .A1(n325), .B0(n326), .C0(n327), .Y(n323) );
  NOR2 U379 ( .A(n328), .B(n322), .Y(seg_out00[5]) );
  AOI211 U380 ( .A0(n327), .A1(cnt_dn00[1]), .B0(n326), .C0(n329), .Y(n328) );
  INV U381 ( .A(n330), .Y(n329) );
  MX2 U382 ( .A(cnt_dn00[3]), .B(n331), .S0(cnt_dn00[2]), .Y(n326) );
  MX2 U383 ( .A(n332), .B(n333), .S0(cnt_dn00[1]), .Y(n331) );
  AOI31 U384 ( .A0(n334), .A1(n335), .A2(n336), .B0(n322), .Y(seg_out00[4]) );
  OAI2BB1 U385 ( .A0N(cnt_dn00[0]), .A1N(n332), .B0(cnt_dn00[1]), .Y(n336) );
  AOI31 U386 ( .A0(n337), .A1(n330), .A2(n338), .B0(n322), .Y(seg_out00[3]) );
  OAI211 U387 ( .A0(cnt_dn00[2]), .A1(n339), .B0(n333), .C0(n340), .Y(n330) );
  INV U388 ( .A(cnt_dn00[1]), .Y(n339) );
  MX2 U389 ( .A(n341), .B(n342), .S0(cnt_dn00[1]), .Y(n337) );
  NAND2B U390 ( .AN(cnt_dn00[2]), .B(cnt_dn00[0]), .Y(n342) );
  NOR2B U391 ( .AN(n335), .B(n343), .Y(n341) );
  NOR2 U392 ( .A(n344), .B(n322), .Y(seg_out00[2]) );
  AOI211 U393 ( .A0(n325), .A1(n338), .B0(n345), .C0(n346), .Y(n344) );
  INV U394 ( .A(n340), .Y(n346) );
  NAND2B U395 ( .AN(cnt_dn00[3]), .B(cnt_dn00[2]), .Y(n340) );
  NOR2 U396 ( .A(cnt_dn00[1]), .B(n335), .Y(n345) );
  NAND2B U397 ( .AN(cnt_dn00[0]), .B(n324), .Y(n338) );
  INV U398 ( .A(cnt_dn00[2]), .Y(n325) );
  NOR2 U399 ( .A(n347), .B(n322), .Y(seg_out00[1]) );
  AOI2BB1 U400 ( .A0N(cnt_dn00[1]), .A1N(n348), .B0(n349), .Y(n347) );
  OAI2BB2 U401 ( .B0(n350), .B1(cnt_dn00[2]), .A0N(cnt_dn00[0]), .A1N(n324), 
        .Y(n349) );
  AOI21 U402 ( .A0(n333), .A1(n332), .B0(n350), .Y(n348) );
  INV U403 ( .A(cnt_dn00[3]), .Y(n332) );
  NOR2 U404 ( .A(n351), .B(n322), .Y(seg_out00[0]) );
  NOR4B U405 ( .AN(n334), .B(n324), .C(n343), .D(n352), .Y(n351) );
  MX2 U406 ( .A(n353), .B(n327), .S0(cnt_dn00[1]), .Y(n352) );
  INV U407 ( .A(n335), .Y(n327) );
  NAND2 U408 ( .A(n350), .B(cnt_dn00[2]), .Y(n335) );
  NOR2B U409 ( .AN(cnt_dn00[3]), .B(n333), .Y(n350) );
  NOR2B U410 ( .AN(cnt_dn00[3]), .B(cnt_dn00[2]), .Y(n353) );
  NOR2B U411 ( .AN(n354), .B(n333), .Y(n343) );
  INV U412 ( .A(cnt_dn00[0]), .Y(n333) );
  NOR2B U413 ( .AN(cnt_dn00[1]), .B(cnt_dn00[3]), .Y(n324) );
  OR2 U414 ( .A(cnt_dn00[0]), .B(n354), .Y(n334) );
  NOR2B U415 ( .AN(cnt_dn00[2]), .B(cnt_dn00[3]), .Y(n354) );
  NOR2B U416 ( .AN(n355), .B(nsg), .Y(nsy) );
  AOI211 U417 ( .A0(n356), .A1(n357), .B0(n355), .C0(nsg), .Y(nsr) );
  NOR4BB U418 ( .AN(n358), .BN(cnt[4]), .C(cnt[5]), .D(n359), .Y(n355) );
  MX2 U419 ( .A(n360), .B(n361), .S0(cnt[4]), .Y(n356) );
  NOR2B U420 ( .AN(n362), .B(cnt[3]), .Y(n361) );
  OAI2BB2 U421 ( .B0(n363), .B1(n364), .A0N(n365), .A1N(n366), .Y(nsg) );
  NOR2 U422 ( .A(cnt[0]), .B(cnt[5]), .Y(n366) );
  MX2 U423 ( .A(n287), .B(n367), .S0(cnt[4]), .Y(n365) );
  MX2 U424 ( .A(n360), .B(n367), .S0(n282), .Y(n364) );
  INV U425 ( .A(n368), .Y(n447) );
  NOR4B U426 ( .AN(n369), .B(cnt[5]), .C(rst), .D(n370), .Y(n368) );
  NOR2B U427 ( .AN(cnt[1]), .B(n371), .Y(n369) );
  NOR2B U428 ( .AN(n372), .B(n373), .Y(n448) );
  XNOR2 U429 ( .A(cnt[5]), .B(n374), .Y(n373) );
  NOR2B U430 ( .AN(n372), .B(n375), .Y(n449) );
  XNOR2 U431 ( .A(cnt[4]), .B(n376), .Y(n375) );
  NOR2B U432 ( .AN(n372), .B(n377), .Y(n450) );
  XNOR2 U433 ( .A(cnt[3]), .B(n378), .Y(n377) );
  NOR2B U434 ( .AN(n372), .B(n379), .Y(n451) );
  XNOR2 U435 ( .A(cnt[2]), .B(n380), .Y(n379) );
  MX2 U436 ( .A(n381), .B(n382), .S0(cnt[1]), .Y(n452) );
  NOR2B U437 ( .AN(n372), .B(cnt[0]), .Y(n382) );
  INV U438 ( .A(N11), .Y(n381) );
  NOR2B U439 ( .AN(seg_out01[4]), .B(cnt_dn01[1]), .Y(seg_out01[5]) );
  NOR2 U440 ( .A(cnt_dn01[0]), .B(n322), .Y(seg_out01[4]) );
  INV U441 ( .A(seg_en0), .Y(n322) );
  NOR2B U442 ( .AN(n383), .B(n291), .Y(seg_out10[4]) );
  OAI211 U443 ( .A0(n300), .A1(cnt_dn10[0]), .B0(n384), .C0(n295), .Y(n383) );
  INV U444 ( .A(n312), .Y(n295) );
  NOR2B U445 ( .AN(n316), .B(n302), .Y(n312) );
  NOR2B U446 ( .AN(cnt_dn10[3]), .B(n317), .Y(n316) );
  OAI21 U447 ( .A0(n298), .A1(n317), .B0(cnt_dn10[1]), .Y(n384) );
  NOR2B U448 ( .AN(cnt_dn10[3]), .B(cnt_dn10[2]), .Y(n298) );
  NOR2B U449 ( .AN(cnt_dn10[2]), .B(cnt_dn10[3]), .Y(n300) );
  NOR2 U450 ( .A(cnt_dn11[0]), .B(n291), .Y(seg_out11[4]) );
  INV U451 ( .A(seg_en1), .Y(n291) );
  OAI2BB2 U452 ( .B0(n306), .B1(n385), .A0N(n386), .A1N(n387), .Y(n263) );
  OAI2BB2 U453 ( .B0(n388), .B1(n389), .A0N(n390), .A1N(n391), .Y(n387) );
  NOR2 U454 ( .A(n390), .B(n391), .Y(n389) );
  NOR2 U455 ( .A(n392), .B(n393), .Y(n386) );
  XNOR2 U456 ( .A(cnt[3]), .B(n394), .Y(n393) );
  INV U457 ( .A(cnt_dn10[3]), .Y(n306) );
  OAI22 U458 ( .A0(n392), .A1(n395), .B0(n302), .B1(n385), .Y(n262) );
  INV U459 ( .A(cnt_dn10[2]), .Y(n302) );
  ADDF U460 ( .A(n390), .B(n388), .CI(n391), .S(n395) );
  AOI2BB1 U461 ( .A0N(n380), .A1N(n396), .B0(n282), .Y(n388) );
  OAI2BB2 U462 ( .B0(n392), .B1(n397), .A0N(cnt_dn10[1]), .A1N(n398), .Y(n261)
         );
  XOR2 U463 ( .A(n359), .B(n396), .Y(n397) );
  NOR2B U464 ( .AN(n399), .B(n400), .Y(n396) );
  OAI22 U465 ( .A0(n392), .A1(n401), .B0(n317), .B1(n385), .Y(n260) );
  INV U466 ( .A(cnt_dn10[0]), .Y(n317) );
  OAI2BB1 U467 ( .A0N(cnt_dn11[1]), .A1N(n392), .B0(n372), .Y(n259) );
  OAI2BB1 U468 ( .A0N(n398), .A1N(cnt_dn11[0]), .B0(n402), .Y(n258) );
  INV U469 ( .A(n394), .Y(n402) );
  NOR2 U470 ( .A(rst), .B(n403), .Y(n394) );
  AOI31 U471 ( .A0(n404), .A1(n371), .A2(n363), .B0(n400), .Y(n403) );
  INV U472 ( .A(n367), .Y(n371) );
  INV U473 ( .A(n385), .Y(n398) );
  NAND2 U474 ( .A(n372), .B(n392), .Y(n385) );
  NOR2B U475 ( .AN(n399), .B(n405), .Y(n392) );
  NOR2B U476 ( .AN(n404), .B(rst), .Y(n405) );
  INV U477 ( .A(n406), .Y(n404) );
  OAI211 U478 ( .A0(n407), .A1(n357), .B0(n390), .C0(n406), .Y(n399) );
  OAI31 U479 ( .A0(n282), .A1(n370), .A2(n408), .B0(n357), .Y(n406) );
  INV U480 ( .A(n360), .Y(n408) );
  NOR2 U481 ( .A(rst), .B(n400), .Y(n390) );
  NOR2B U482 ( .AN(n409), .B(n363), .Y(n400) );
  OAI21 U483 ( .A0(cnt[2]), .A1(n380), .B0(cnt[3]), .Y(n409) );
  NOR2B U484 ( .AN(n410), .B(n287), .Y(n407) );
  NAND3 U485 ( .A(n411), .B(n412), .C(n413), .Y(N83) );
  OAI31 U486 ( .A0(cnt[3]), .A1(n414), .A2(n412), .B0(n415), .Y(N82) );
  NOR2B U487 ( .AN(n411), .B(n416), .Y(n415) );
  MX2 U488 ( .A(n417), .B(n418), .S0(n419), .Y(n416) );
  NOR2 U489 ( .A(n360), .B(n420), .Y(n419) );
  MX2 U490 ( .A(n367), .B(cnt[3]), .S0(n421), .Y(n420) );
  NOR2 U491 ( .A(cnt[3]), .B(cnt[2]), .Y(n367) );
  NOR2B U492 ( .AN(cnt[3]), .B(n391), .Y(n360) );
  NOR2 U493 ( .A(rst), .B(n422), .Y(n411) );
  INV U494 ( .A(n423), .Y(n412) );
  OAI22 U495 ( .A0(n424), .A1(n425), .B0(n426), .B1(n427), .Y(N81) );
  XNOR2 U496 ( .A(cnt[2]), .B(n421), .Y(n427) );
  NOR2 U497 ( .A(n282), .B(n428), .Y(n421) );
  NOR2B U498 ( .AN(n418), .B(n380), .Y(n428) );
  AOI2BB1 U499 ( .A0N(cnt[2]), .A1N(n429), .B0(n414), .Y(n425) );
  NOR2B U500 ( .AN(n429), .B(n391), .Y(n414) );
  NOR2 U501 ( .A(n282), .B(n430), .Y(n429) );
  NOR2B U502 ( .AN(n423), .B(n380), .Y(n430) );
  INV U503 ( .A(n431), .Y(N80) );
  MX2 U504 ( .A(n432), .B(n433), .S0(n359), .Y(n431) );
  NOR2 U505 ( .A(n282), .B(n380), .Y(n359) );
  NOR2 U506 ( .A(N84), .B(n417), .Y(n433) );
  NOR2 U507 ( .A(n423), .B(n418), .Y(n432) );
  AOI21 U508 ( .A0(n426), .A1(n424), .B0(n401), .Y(N79) );
  NOR2 U509 ( .A(N84), .B(n423), .Y(n424) );
  NOR3B U510 ( .AN(n434), .B(n289), .C(n435), .Y(n423) );
  NOR2B U511 ( .AN(n289), .B(n435), .Y(N84) );
  NOR2 U512 ( .A(cnt[5]), .B(n436), .Y(n289) );
  NOR2B U513 ( .AN(cnt[4]), .B(n358), .Y(n436) );
  NOR2 U514 ( .A(cnt[3]), .B(n437), .Y(n358) );
  NOR2B U515 ( .AN(cnt[2]), .B(n282), .Y(n437) );
  NOR2 U516 ( .A(n418), .B(n417), .Y(n426) );
  OAI2BB2 U517 ( .B0(rst), .B1(n413), .A0N(n438), .A1N(n439), .Y(n417) );
  INV U518 ( .A(n434), .Y(n439) );
  NOR2 U519 ( .A(cnt[5]), .B(n374), .Y(n434) );
  NOR2B U520 ( .AN(n376), .B(n370), .Y(n374) );
  INV U521 ( .A(cnt[4]), .Y(n370) );
  NOR2B U522 ( .AN(n378), .B(n440), .Y(n376) );
  NOR2B U523 ( .AN(n380), .B(n391), .Y(n378) );
  NOR2B U524 ( .AN(cnt[1]), .B(n401), .Y(n380) );
  INV U525 ( .A(cnt[0]), .Y(n401) );
  NOR2B U526 ( .AN(n441), .B(n422), .Y(n438) );
  NOR2 U527 ( .A(n410), .B(n357), .Y(n422) );
  INV U528 ( .A(n435), .Y(n441) );
  NAND2B U529 ( .AN(rst), .B(n442), .Y(n435) );
  NOR3 U530 ( .A(rst), .B(n442), .C(n443), .Y(n418) );
  INV U531 ( .A(n413), .Y(n443) );
  OAI21 U532 ( .A0(n444), .A1(n440), .B0(n445), .Y(n413) );
  NOR2 U533 ( .A(cnt[2]), .B(n281), .Y(n444) );
  AOI31 U534 ( .A0(n362), .A1(n440), .A2(n357), .B0(n445), .Y(n442) );
  INV U535 ( .A(n363), .Y(n445) );
  OR2 U536 ( .A(cnt[4]), .B(cnt[5]), .Y(n363) );
  INV U537 ( .A(cnt[5]), .Y(n357) );
  INV U538 ( .A(cnt[3]), .Y(n440) );
  NOR2 U539 ( .A(cnt[1]), .B(cnt[2]), .Y(n362) );
  NAND3B U540 ( .AN(rst), .B(n287), .C(n284), .Y(N157) );
  INV U541 ( .A(n288), .Y(n284) );
  NAND2 U542 ( .A(n410), .B(cnt[5]), .Y(n288) );
  NOR2 U543 ( .A(cnt[4]), .B(cnt[3]), .Y(n410) );
  NOR2B U544 ( .AN(cnt[1]), .B(n391), .Y(n287) );
  INV U545 ( .A(cnt[2]), .Y(n391) );
  NAND2 U546 ( .A(cnt[0]), .B(n372), .Y(N11) );
  NOR2 U547 ( .A(n286), .B(rst), .Y(n372) );
  NOR4BB U548 ( .AN(cnt[5]), .BN(n446), .C(cnt[4]), .D(cnt[2]), .Y(n286) );
  NOR2B U549 ( .AN(cnt[3]), .B(n281), .Y(n446) );
endmodule

