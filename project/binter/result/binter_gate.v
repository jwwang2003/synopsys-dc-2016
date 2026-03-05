/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : L-2016.03-SP1
// Date      : Thu Mar  5 03:18:01 2026
/////////////////////////////////////////////////////////////


module binter ( APP_CLK, APP_RSTN, APP_CS, APP_RD, APP_DI, APP_Empty, APP_WR, 
        APP_DO, APP_Full );
  input [15:0] APP_DI;
  output [15:0] APP_DO;
  input APP_CLK, APP_RSTN, APP_CS, APP_Empty, APP_Full;
  output APP_RD, APP_WR;
  wire   \*Logic0* , APP_DI_7, APP_DI_6, APP_DI_5, APP_DI_4, APP_DI_3,
         APP_DI_2, APP_DI_1, fifo_rd, sum_valid, rd_valid, data_valid, ram_rd,
         N8, N9, N10, N11, N12, N13, N14, out_phase, N43, N44, N45, N46, N47,
         N48, N49, N50, fifo_wr, \ram_inst/data_buf[15][7] ,
         \ram_inst/data_buf[15][6] , \ram_inst/data_buf[15][5] ,
         \ram_inst/data_buf[15][4] , \ram_inst/data_buf[15][3] ,
         \ram_inst/data_buf[15][2] , \ram_inst/data_buf[15][1] ,
         \ram_inst/data_buf[14][7] , \ram_inst/data_buf[14][6] ,
         \ram_inst/data_buf[14][5] , \ram_inst/data_buf[14][4] ,
         \ram_inst/data_buf[14][3] , \ram_inst/data_buf[14][2] ,
         \ram_inst/data_buf[14][1] , \ram_inst/data_buf[13][7] ,
         \ram_inst/data_buf[13][6] , \ram_inst/data_buf[13][5] ,
         \ram_inst/data_buf[13][4] , \ram_inst/data_buf[13][3] ,
         \ram_inst/data_buf[13][2] , \ram_inst/data_buf[13][1] ,
         \ram_inst/data_buf[12][7] , \ram_inst/data_buf[12][6] ,
         \ram_inst/data_buf[12][5] , \ram_inst/data_buf[12][4] ,
         \ram_inst/data_buf[12][3] , \ram_inst/data_buf[12][2] ,
         \ram_inst/data_buf[12][1] , \ram_inst/data_buf[11][7] ,
         \ram_inst/data_buf[11][6] , \ram_inst/data_buf[11][5] ,
         \ram_inst/data_buf[11][4] , \ram_inst/data_buf[11][3] ,
         \ram_inst/data_buf[11][2] , \ram_inst/data_buf[11][1] ,
         \ram_inst/data_buf[10][7] , \ram_inst/data_buf[10][6] ,
         \ram_inst/data_buf[10][5] , \ram_inst/data_buf[10][4] ,
         \ram_inst/data_buf[10][3] , \ram_inst/data_buf[10][2] ,
         \ram_inst/data_buf[10][1] , \ram_inst/data_buf[9][7] ,
         \ram_inst/data_buf[9][6] , \ram_inst/data_buf[9][5] ,
         \ram_inst/data_buf[9][4] , \ram_inst/data_buf[9][3] ,
         \ram_inst/data_buf[9][2] , \ram_inst/data_buf[9][1] ,
         \ram_inst/data_buf[8][7] , \ram_inst/data_buf[8][6] ,
         \ram_inst/data_buf[8][5] , \ram_inst/data_buf[8][4] ,
         \ram_inst/data_buf[8][3] , \ram_inst/data_buf[8][2] ,
         \ram_inst/data_buf[8][1] , \ram_inst/data_buf[7][7] ,
         \ram_inst/data_buf[7][6] , \ram_inst/data_buf[7][5] ,
         \ram_inst/data_buf[7][4] , \ram_inst/data_buf[7][3] ,
         \ram_inst/data_buf[7][2] , \ram_inst/data_buf[7][1] ,
         \ram_inst/data_buf[6][7] , \ram_inst/data_buf[6][6] ,
         \ram_inst/data_buf[6][5] , \ram_inst/data_buf[6][4] ,
         \ram_inst/data_buf[6][3] , \ram_inst/data_buf[6][2] ,
         \ram_inst/data_buf[6][1] , \ram_inst/data_buf[5][7] ,
         \ram_inst/data_buf[5][6] , \ram_inst/data_buf[5][5] ,
         \ram_inst/data_buf[5][4] , \ram_inst/data_buf[5][3] ,
         \ram_inst/data_buf[5][2] , \ram_inst/data_buf[5][1] ,
         \ram_inst/data_buf[4][7] , \ram_inst/data_buf[4][6] ,
         \ram_inst/data_buf[4][5] , \ram_inst/data_buf[4][4] ,
         \ram_inst/data_buf[4][3] , \ram_inst/data_buf[4][2] ,
         \ram_inst/data_buf[4][1] , \ram_inst/data_buf[3][7] ,
         \ram_inst/data_buf[3][6] , \ram_inst/data_buf[3][5] ,
         \ram_inst/data_buf[3][4] , \ram_inst/data_buf[3][3] ,
         \ram_inst/data_buf[3][2] , \ram_inst/data_buf[3][1] ,
         \ram_inst/data_buf[2][7] , \ram_inst/data_buf[2][6] ,
         \ram_inst/data_buf[2][5] , \ram_inst/data_buf[2][4] ,
         \ram_inst/data_buf[2][3] , \ram_inst/data_buf[2][2] ,
         \ram_inst/data_buf[2][1] , \ram_inst/data_buf[1][7] ,
         \ram_inst/data_buf[1][6] , \ram_inst/data_buf[1][5] ,
         \ram_inst/data_buf[1][4] , \ram_inst/data_buf[1][3] ,
         \ram_inst/data_buf[1][2] , \ram_inst/data_buf[1][1] ,
         \ram_inst/data_buf[0][7] , \ram_inst/data_buf[0][6] ,
         \ram_inst/data_buf[0][5] , \ram_inst/data_buf[0][4] ,
         \ram_inst/data_buf[0][3] , \ram_inst/data_buf[0][2] ,
         \ram_inst/data_buf[0][1] , n200, n201, n202, n203, n204, n205, n206,
         n207, n208, n209, n210, n211, n212, n213, n214, n215, n216, n217,
         n218, n219, n220, n221, n222, n223, n224, n225, n226, n227, n228,
         n229, n231, n232, n233, n234, n235, n236, n237, n238, n239, n240,
         n241, n242, n243, n244, n245, n246, n247, n248, n249, n250, n251,
         n252, n253, n254, n255, n256, n257, n258, n259, n260, n261, n262,
         n263, n264, n265, n266, n267, n268, n269, n270, n271, n272, n273,
         n274, n275, n276, n277, n278, n279, n280, n281, n282, n283, n284,
         n285, n286, n287, n288, n289, n290, n291, n292, n293, n294, n295,
         n296, n297, n298, n299, n300, n301, n302, n303, n304, n305, n306,
         n307, n308, n309, n310, n311, n312, n313, n314, n315, n316, n317,
         n318, n319, n320, n321, n322, n323, n324, n325, n326, n327, n328,
         n329, n330, n331, n332, n333, n334, n335, n336, n337, n338, n339,
         n340, n341, n342, n343, n344, n345, n346, n347, n348, n349, n350,
         n351, n352, n353, n354, n355, n356, n357, n358, n359, n360, n361,
         n362, n363, n364, n365, n366, n367, n368, n369, n370, n371, n372,
         n373, n374, n375, n376, n377, n378, n379, n380, n381, n382, n383,
         n384, n385, n386, n387, n388, n389, n390, n391, n392, n393, n394,
         n395, n396, n397, n398, n399, n400, n401, n402, n403, n404, n405,
         n406, n407, n408, n409, n410, n411, n412, n413, n414, n415, n416,
         n417, n418, n419, n420, n421, n422, n423, n424, n425, n426, n427,
         n428, n429, n430, n431, n432, n433, n434, n435, n436, n437, n438,
         n439, n440, n441, n442, n443, n444, n445, n446, n447, n448, n449,
         n450, n451, n452, n453, n454, n455, n456, n457, n458, n459, n460,
         n461, n462, n463, n464, n465, n466, n467, n468, n469, n470, n471,
         n472, n473, n474, n475, n476, n477, n478, n479, n480, n481, n482,
         n483, n484, n485, n486, n487, n488, n489, n490, n491, n492, n493,
         n494, n495, n496, n497, n498, n499, n500, n501, n502, n503, n504,
         n505, n506, n507, n508, n509, n510, n511, n512, n513, n514, n515,
         n516, n517, n518, n519, n520, n521, n522, n523, n524, n525, n526,
         n527, n528, n529, n530;
  wire   [7:0] sum_temp;
  wire   [3:0] wr_addr;
  wire   [3:0] rd_addr;
  wire   [7:0] ram_rd_data;
  wire   [7:1] sum_temp_dly;
  wire   [7:1] \add_116/carry ;
  wire   [7:1] \add_61/carry ;
  assign APP_DO[8] = \*Logic0* ;
  assign APP_DO[9] = \*Logic0* ;
  assign APP_DO[10] = \*Logic0* ;
  assign APP_DO[11] = \*Logic0* ;
  assign APP_DO[12] = \*Logic0* ;
  assign APP_DO[13] = \*Logic0* ;
  assign APP_DO[14] = \*Logic0* ;
  assign APP_DO[15] = \*Logic0* ;
  assign APP_DI_7 = APP_DI[7];
  assign APP_DI_6 = APP_DI[6];
  assign APP_DI_5 = APP_DI[5];
  assign APP_DI_4 = APP_DI[4];
  assign APP_DI_3 = APP_DI[3];
  assign APP_DI_2 = APP_DI[2];
  assign APP_DI_1 = APP_DI[1];

  DFFRHQ fifo_rd_reg ( .D(n530), .CK(APP_CLK), .RN(APP_RSTN), .Q(fifo_rd) );
  DFFRHQ data_valid_reg ( .D(APP_RD), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        data_valid) );
  DFFRHQ sum_valid_reg ( .D(data_valid), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        sum_valid) );
  DFFRHQ \sum_temp_reg[7]  ( .D(n229), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        sum_temp[7]) );
  DFFRHQ \sum_temp_reg[6]  ( .D(n228), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        sum_temp[6]) );
  DFFRHQ \sum_temp_reg[5]  ( .D(n227), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        sum_temp[5]) );
  DFFRHQ \sum_temp_reg[4]  ( .D(n226), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        sum_temp[4]) );
  DFFRHQ \sum_temp_reg[3]  ( .D(n225), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        sum_temp[3]) );
  DFFRHQ \sum_temp_reg[2]  ( .D(n224), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        sum_temp[2]) );
  DFFRHQ \sum_temp_reg[1]  ( .D(n223), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        sum_temp[1]) );
  DFFRHQ out_phase_reg ( .D(n343), .CK(APP_CLK), .RN(APP_RSTN), .Q(out_phase)
         );
  DFFRHQ rd_valid_reg ( .D(n354), .CK(APP_CLK), .RN(APP_RSTN), .Q(rd_valid) );
  DFFRHQ \rd_addr_reg[0]  ( .D(n222), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        rd_addr[0]) );
  DFFRHQ \rd_addr_reg[1]  ( .D(n221), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        rd_addr[1]) );
  DFFRHQ \rd_addr_reg[2]  ( .D(n220), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        rd_addr[2]) );
  DFFRHQ \rd_addr_reg[3]  ( .D(n219), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        rd_addr[3]) );
  DFFRHQ \wr_addr_reg[0]  ( .D(n218), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        wr_addr[0]) );
  DFFRHQ \wr_addr_reg[1]  ( .D(n217), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        wr_addr[1]) );
  DFFRHQ \wr_addr_reg[2]  ( .D(n216), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        wr_addr[2]) );
  DFFRHQ \wr_addr_reg[3]  ( .D(n215), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        wr_addr[3]) );
  DFFRHQ \sum_temp_dly_reg[7]  ( .D(n362), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        sum_temp_dly[7]) );
  DFFRHQ \sum_temp_dly_reg[6]  ( .D(n363), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        sum_temp_dly[6]) );
  DFFRHQ \sum_temp_dly_reg[5]  ( .D(n364), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        sum_temp_dly[5]) );
  DFFRHQ \sum_temp_dly_reg[4]  ( .D(n365), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        sum_temp_dly[4]) );
  DFFRHQ \sum_temp_dly_reg[3]  ( .D(n366), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        sum_temp_dly[3]) );
  DFFRHQ \sum_temp_dly_reg[2]  ( .D(n367), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        sum_temp_dly[2]) );
  DFFRHQ \sum_temp_dly_reg[1]  ( .D(n368), .CK(APP_CLK), .RN(APP_RSTN), .Q(
        sum_temp_dly[1]) );
  DFFRHQ fifo_wr_reg ( .D(n346), .CK(APP_CLK), .RN(APP_RSTN), .Q(fifo_wr) );
  DFFRHQ \ram_inst/data_buf_reg[0][1]  ( .D(n342), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[0][1] ) );
  DFFRHQ \ram_inst/data_buf_reg[0][2]  ( .D(n341), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[0][2] ) );
  DFFRHQ \ram_inst/data_buf_reg[0][3]  ( .D(n340), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[0][3] ) );
  DFFRHQ \ram_inst/data_buf_reg[0][4]  ( .D(n339), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[0][4] ) );
  DFFRHQ \ram_inst/data_buf_reg[0][5]  ( .D(n338), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[0][5] ) );
  DFFRHQ \ram_inst/data_buf_reg[0][6]  ( .D(n337), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[0][6] ) );
  DFFRHQ \ram_inst/data_buf_reg[0][7]  ( .D(n336), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[0][7] ) );
  DFFRHQ \ram_inst/data_buf_reg[1][1]  ( .D(n335), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[1][1] ) );
  DFFRHQ \ram_inst/data_buf_reg[1][2]  ( .D(n334), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[1][2] ) );
  DFFRHQ \ram_inst/data_buf_reg[1][3]  ( .D(n333), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[1][3] ) );
  DFFRHQ \ram_inst/data_buf_reg[1][4]  ( .D(n332), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[1][4] ) );
  DFFRHQ \ram_inst/data_buf_reg[1][5]  ( .D(n331), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[1][5] ) );
  DFFRHQ \ram_inst/data_buf_reg[1][6]  ( .D(n330), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[1][6] ) );
  DFFRHQ \ram_inst/data_buf_reg[1][7]  ( .D(n329), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[1][7] ) );
  DFFRHQ \ram_inst/data_buf_reg[2][1]  ( .D(n328), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[2][1] ) );
  DFFRHQ \ram_inst/data_buf_reg[2][2]  ( .D(n327), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[2][2] ) );
  DFFRHQ \ram_inst/data_buf_reg[2][3]  ( .D(n326), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[2][3] ) );
  DFFRHQ \ram_inst/data_buf_reg[2][4]  ( .D(n325), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[2][4] ) );
  DFFRHQ \ram_inst/data_buf_reg[2][5]  ( .D(n324), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[2][5] ) );
  DFFRHQ \ram_inst/data_buf_reg[2][6]  ( .D(n323), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[2][6] ) );
  DFFRHQ \ram_inst/data_buf_reg[2][7]  ( .D(n322), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[2][7] ) );
  DFFRHQ \ram_inst/data_buf_reg[3][1]  ( .D(n321), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[3][1] ) );
  DFFRHQ \ram_inst/data_buf_reg[3][2]  ( .D(n320), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[3][2] ) );
  DFFRHQ \ram_inst/data_buf_reg[3][3]  ( .D(n319), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[3][3] ) );
  DFFRHQ \ram_inst/data_buf_reg[3][4]  ( .D(n318), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[3][4] ) );
  DFFRHQ \ram_inst/data_buf_reg[3][5]  ( .D(n317), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[3][5] ) );
  DFFRHQ \ram_inst/data_buf_reg[3][6]  ( .D(n316), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[3][6] ) );
  DFFRHQ \ram_inst/data_buf_reg[3][7]  ( .D(n315), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[3][7] ) );
  DFFRHQ \ram_inst/data_buf_reg[4][1]  ( .D(n314), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[4][1] ) );
  DFFRHQ \ram_inst/data_buf_reg[4][2]  ( .D(n313), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[4][2] ) );
  DFFRHQ \ram_inst/data_buf_reg[4][3]  ( .D(n312), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[4][3] ) );
  DFFRHQ \ram_inst/data_buf_reg[4][4]  ( .D(n311), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[4][4] ) );
  DFFRHQ \ram_inst/data_buf_reg[4][5]  ( .D(n310), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[4][5] ) );
  DFFRHQ \ram_inst/data_buf_reg[4][6]  ( .D(n309), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[4][6] ) );
  DFFRHQ \ram_inst/data_buf_reg[4][7]  ( .D(n308), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[4][7] ) );
  DFFRHQ \ram_inst/data_buf_reg[5][1]  ( .D(n307), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[5][1] ) );
  DFFRHQ \ram_inst/data_buf_reg[5][2]  ( .D(n306), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[5][2] ) );
  DFFRHQ \ram_inst/data_buf_reg[5][3]  ( .D(n305), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[5][3] ) );
  DFFRHQ \ram_inst/data_buf_reg[5][4]  ( .D(n304), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[5][4] ) );
  DFFRHQ \ram_inst/data_buf_reg[5][5]  ( .D(n303), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[5][5] ) );
  DFFRHQ \ram_inst/data_buf_reg[5][6]  ( .D(n302), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[5][6] ) );
  DFFRHQ \ram_inst/data_buf_reg[5][7]  ( .D(n301), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[5][7] ) );
  DFFRHQ \ram_inst/data_buf_reg[6][1]  ( .D(n300), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[6][1] ) );
  DFFRHQ \ram_inst/data_buf_reg[6][2]  ( .D(n299), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[6][2] ) );
  DFFRHQ \ram_inst/data_buf_reg[6][3]  ( .D(n298), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[6][3] ) );
  DFFRHQ \ram_inst/data_buf_reg[6][4]  ( .D(n297), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[6][4] ) );
  DFFRHQ \ram_inst/data_buf_reg[6][5]  ( .D(n296), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[6][5] ) );
  DFFRHQ \ram_inst/data_buf_reg[6][6]  ( .D(n295), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[6][6] ) );
  DFFRHQ \ram_inst/data_buf_reg[6][7]  ( .D(n294), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[6][7] ) );
  DFFRHQ \ram_inst/data_buf_reg[7][1]  ( .D(n293), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[7][1] ) );
  DFFRHQ \ram_inst/data_buf_reg[7][2]  ( .D(n292), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[7][2] ) );
  DFFRHQ \ram_inst/data_buf_reg[7][3]  ( .D(n291), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[7][3] ) );
  DFFRHQ \ram_inst/data_buf_reg[7][4]  ( .D(n290), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[7][4] ) );
  DFFRHQ \ram_inst/data_buf_reg[7][5]  ( .D(n289), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[7][5] ) );
  DFFRHQ \ram_inst/data_buf_reg[7][6]  ( .D(n288), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[7][6] ) );
  DFFRHQ \ram_inst/data_buf_reg[7][7]  ( .D(n287), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[7][7] ) );
  DFFRHQ \ram_inst/data_buf_reg[8][1]  ( .D(n286), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[8][1] ) );
  DFFRHQ \ram_inst/data_buf_reg[8][2]  ( .D(n285), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[8][2] ) );
  DFFRHQ \ram_inst/data_buf_reg[8][3]  ( .D(n284), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[8][3] ) );
  DFFRHQ \ram_inst/data_buf_reg[8][4]  ( .D(n283), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[8][4] ) );
  DFFRHQ \ram_inst/data_buf_reg[8][5]  ( .D(n282), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[8][5] ) );
  DFFRHQ \ram_inst/data_buf_reg[8][6]  ( .D(n281), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[8][6] ) );
  DFFRHQ \ram_inst/data_buf_reg[8][7]  ( .D(n280), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[8][7] ) );
  DFFRHQ \ram_inst/data_buf_reg[9][1]  ( .D(n279), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[9][1] ) );
  DFFRHQ \ram_inst/data_buf_reg[9][2]  ( .D(n278), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[9][2] ) );
  DFFRHQ \ram_inst/data_buf_reg[9][3]  ( .D(n277), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[9][3] ) );
  DFFRHQ \ram_inst/data_buf_reg[9][4]  ( .D(n276), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[9][4] ) );
  DFFRHQ \ram_inst/data_buf_reg[9][5]  ( .D(n275), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[9][5] ) );
  DFFRHQ \ram_inst/data_buf_reg[9][6]  ( .D(n274), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[9][6] ) );
  DFFRHQ \ram_inst/data_buf_reg[9][7]  ( .D(n273), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(\ram_inst/data_buf[9][7] ) );
  DFFRHQ \ram_inst/data_buf_reg[10][1]  ( .D(n272), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[10][1] ) );
  DFFRHQ \ram_inst/data_buf_reg[10][2]  ( .D(n271), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[10][2] ) );
  DFFRHQ \ram_inst/data_buf_reg[10][3]  ( .D(n270), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[10][3] ) );
  DFFRHQ \ram_inst/data_buf_reg[10][4]  ( .D(n269), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[10][4] ) );
  DFFRHQ \ram_inst/data_buf_reg[10][5]  ( .D(n268), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[10][5] ) );
  DFFRHQ \ram_inst/data_buf_reg[10][6]  ( .D(n267), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[10][6] ) );
  DFFRHQ \ram_inst/data_buf_reg[10][7]  ( .D(n266), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[10][7] ) );
  DFFRHQ \ram_inst/data_buf_reg[11][1]  ( .D(n265), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[11][1] ) );
  DFFRHQ \ram_inst/data_buf_reg[11][2]  ( .D(n264), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[11][2] ) );
  DFFRHQ \ram_inst/data_buf_reg[11][3]  ( .D(n263), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[11][3] ) );
  DFFRHQ \ram_inst/data_buf_reg[11][4]  ( .D(n262), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[11][4] ) );
  DFFRHQ \ram_inst/data_buf_reg[11][5]  ( .D(n261), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[11][5] ) );
  DFFRHQ \ram_inst/data_buf_reg[11][6]  ( .D(n260), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[11][6] ) );
  DFFRHQ \ram_inst/data_buf_reg[11][7]  ( .D(n259), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[11][7] ) );
  DFFRHQ \ram_inst/data_buf_reg[12][1]  ( .D(n258), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[12][1] ) );
  DFFRHQ \ram_inst/data_buf_reg[12][2]  ( .D(n257), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[12][2] ) );
  DFFRHQ \ram_inst/data_buf_reg[12][3]  ( .D(n256), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[12][3] ) );
  DFFRHQ \ram_inst/data_buf_reg[12][4]  ( .D(n255), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[12][4] ) );
  DFFRHQ \ram_inst/data_buf_reg[12][5]  ( .D(n254), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[12][5] ) );
  DFFRHQ \ram_inst/data_buf_reg[12][6]  ( .D(n253), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[12][6] ) );
  DFFRHQ \ram_inst/data_buf_reg[12][7]  ( .D(n252), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[12][7] ) );
  DFFRHQ \ram_inst/data_buf_reg[13][1]  ( .D(n251), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[13][1] ) );
  DFFRHQ \ram_inst/data_buf_reg[13][2]  ( .D(n250), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[13][2] ) );
  DFFRHQ \ram_inst/data_buf_reg[13][3]  ( .D(n249), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[13][3] ) );
  DFFRHQ \ram_inst/data_buf_reg[13][4]  ( .D(n248), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[13][4] ) );
  DFFRHQ \ram_inst/data_buf_reg[13][5]  ( .D(n247), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[13][5] ) );
  DFFRHQ \ram_inst/data_buf_reg[13][6]  ( .D(n246), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[13][6] ) );
  DFFRHQ \ram_inst/data_buf_reg[13][7]  ( .D(n245), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[13][7] ) );
  DFFRHQ \ram_inst/data_buf_reg[14][1]  ( .D(n244), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[14][1] ) );
  DFFRHQ \ram_inst/data_buf_reg[14][2]  ( .D(n243), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[14][2] ) );
  DFFRHQ \ram_inst/data_buf_reg[14][3]  ( .D(n242), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[14][3] ) );
  DFFRHQ \ram_inst/data_buf_reg[14][4]  ( .D(n241), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[14][4] ) );
  DFFRHQ \ram_inst/data_buf_reg[14][5]  ( .D(n240), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[14][5] ) );
  DFFRHQ \ram_inst/data_buf_reg[14][6]  ( .D(n239), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[14][6] ) );
  DFFRHQ \ram_inst/data_buf_reg[14][7]  ( .D(n238), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[14][7] ) );
  DFFRHQ \ram_inst/data_buf_reg[15][1]  ( .D(n237), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[15][1] ) );
  DFFRHQ \ram_inst/rd_data_reg[1]  ( .D(n214), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(ram_rd_data[1]) );
  DFFRHQ \ram_inst/data_buf_reg[15][2]  ( .D(n236), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[15][2] ) );
  DFFRHQ \ram_inst/rd_data_reg[2]  ( .D(n213), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(ram_rd_data[2]) );
  DFFRHQ \ram_inst/data_buf_reg[15][3]  ( .D(n235), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[15][3] ) );
  DFFRHQ \ram_inst/rd_data_reg[3]  ( .D(n212), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(ram_rd_data[3]) );
  DFFRHQ \ram_inst/data_buf_reg[15][4]  ( .D(n234), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[15][4] ) );
  DFFRHQ \ram_inst/rd_data_reg[4]  ( .D(n211), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(ram_rd_data[4]) );
  DFFRHQ \ram_inst/data_buf_reg[15][5]  ( .D(n233), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[15][5] ) );
  DFFRHQ \ram_inst/rd_data_reg[5]  ( .D(n210), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(ram_rd_data[5]) );
  DFFRHQ \ram_inst/data_buf_reg[15][6]  ( .D(n232), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[15][6] ) );
  DFFRHQ \ram_inst/rd_data_reg[6]  ( .D(n209), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(ram_rd_data[6]) );
  DFFRHQ \ram_inst/data_buf_reg[15][7]  ( .D(n231), .CK(APP_CLK), .RN(APP_RSTN), .Q(\ram_inst/data_buf[15][7] ) );
  DFFRHQ \ram_inst/rd_data_reg[7]  ( .D(n208), .CK(APP_CLK), .RN(APP_RSTN), 
        .Q(ram_rd_data[7]) );
  DFFRHQ \result_reg[0]  ( .D(n207), .CK(APP_CLK), .RN(APP_RSTN), .Q(APP_DO[0]) );
  DFFRHQ \result_reg[1]  ( .D(n206), .CK(APP_CLK), .RN(APP_RSTN), .Q(APP_DO[1]) );
  DFFRHQ \result_reg[2]  ( .D(n205), .CK(APP_CLK), .RN(APP_RSTN), .Q(APP_DO[2]) );
  DFFRHQ \result_reg[3]  ( .D(n204), .CK(APP_CLK), .RN(APP_RSTN), .Q(APP_DO[3]) );
  DFFRHQ \result_reg[4]  ( .D(n203), .CK(APP_CLK), .RN(APP_RSTN), .Q(APP_DO[4]) );
  DFFRHQ \result_reg[5]  ( .D(n202), .CK(APP_CLK), .RN(APP_RSTN), .Q(APP_DO[5]) );
  DFFRHQ \result_reg[6]  ( .D(n201), .CK(APP_CLK), .RN(APP_RSTN), .Q(APP_DO[6]) );
  DFFRHQ \result_reg[7]  ( .D(n200), .CK(APP_CLK), .RN(APP_RSTN), .Q(APP_DO[7]) );
  ADDF \add_116/U1_1  ( .A(sum_temp_dly[2]), .B(ram_rd_data[2]), .CI(n344), 
        .CO(\add_116/carry [2]), .S(N44) );
  ADDF \add_116/U1_2  ( .A(sum_temp_dly[3]), .B(ram_rd_data[3]), .CI(
        \add_116/carry [2]), .CO(\add_116/carry [3]), .S(N45) );
  ADDF \add_116/U1_3  ( .A(sum_temp_dly[4]), .B(ram_rd_data[4]), .CI(
        \add_116/carry [3]), .CO(\add_116/carry [4]), .S(N46) );
  ADDF \add_116/U1_4  ( .A(sum_temp_dly[5]), .B(ram_rd_data[5]), .CI(
        \add_116/carry [4]), .CO(\add_116/carry [5]), .S(N47) );
  ADDF \add_116/U1_5  ( .A(sum_temp_dly[6]), .B(ram_rd_data[6]), .CI(
        \add_116/carry [5]), .CO(\add_116/carry [6]), .S(N48) );
  ADDF \add_116/U1_6  ( .A(sum_temp_dly[7]), .B(ram_rd_data[7]), .CI(
        \add_116/carry [6]), .CO(N50), .S(N49) );
  ADDF \add_61/U1_1  ( .A(APP_DI[10]), .B(APP_DI_2), .CI(\add_61/carry [1]), 
        .CO(\add_61/carry [2]), .S(N8) );
  ADDF \add_61/U1_2  ( .A(APP_DI[11]), .B(APP_DI_3), .CI(\add_61/carry [2]), 
        .CO(\add_61/carry [3]), .S(N9) );
  ADDF \add_61/U1_3  ( .A(APP_DI[12]), .B(APP_DI_4), .CI(\add_61/carry [3]), 
        .CO(\add_61/carry [4]), .S(N10) );
  ADDF \add_61/U1_4  ( .A(APP_DI[13]), .B(APP_DI_5), .CI(\add_61/carry [4]), 
        .CO(\add_61/carry [5]), .S(N11) );
  ADDF \add_61/U1_5  ( .A(APP_DI[14]), .B(APP_DI_6), .CI(\add_61/carry [5]), 
        .CO(\add_61/carry [6]), .S(N12) );
  ADDF \add_61/U1_6  ( .A(APP_DI[15]), .B(APP_DI_7), .CI(\add_61/carry [6]), 
        .CO(N14), .S(N13) );
  AND2 U347 ( .A(ram_rd_data[1]), .B(sum_temp_dly[1]), .Y(n344) );
  INV U348 ( .A(rd_valid), .Y(n345) );
  INV U349 ( .A(n345), .Y(n346) );
  BUF U350 ( .I(n391), .O(n347) );
  BUF U351 ( .I(n402), .O(n348) );
  BUF U352 ( .I(n405), .O(n349) );
  BUF U353 ( .I(n393), .O(n350) );
  BUF U354 ( .I(n398), .O(n351) );
  BUF U355 ( .I(n400), .O(n352) );
  BUF U356 ( .I(n407), .O(n353) );
  BUF U357 ( .I(ram_rd), .O(n354) );
  BUF U358 ( .I(n389), .O(n355) );
  BUF U359 ( .I(n395), .O(n356) );
  BUF U360 ( .I(n404), .O(n357) );
  BUF U361 ( .I(n408), .O(n358) );
  INV U362 ( .A(n418), .Y(n359) );
  BUF U363 ( .I(n431), .O(n360) );
  BUF U364 ( .I(n394), .O(n361) );
  BUF U365 ( .I(sum_temp[7]), .O(n362) );
  BUF U366 ( .I(sum_temp[6]), .O(n363) );
  BUF U367 ( .I(sum_temp[5]), .O(n364) );
  BUF U368 ( .I(sum_temp[4]), .O(n365) );
  BUF U369 ( .I(sum_temp[3]), .O(n366) );
  BUF U370 ( .I(sum_temp[2]), .O(n367) );
  BUF U371 ( .I(sum_temp[1]), .O(n368) );
  BUF U372 ( .I(n432), .O(n369) );
  BUF U373 ( .I(n435), .O(n370) );
  BUF U374 ( .I(n383), .O(n371) );
  BUF U375 ( .I(n386), .O(n372) );
  BUF U376 ( .I(n397), .O(n373) );
  BUF U377 ( .I(n403), .O(n374) );
  BUF U378 ( .I(n409), .O(n375) );
  BUF U379 ( .I(n425), .O(n376) );
  BUF U380 ( .I(n436), .O(n377) );
  LOGIC_0 U381 ( .LOGIC_0_PIN(\*Logic0* ) );
  XOR2 U382 ( .A(ram_rd_data[1]), .B(sum_temp_dly[1]), .Y(N43) );
  INV U383 ( .A(APP_Empty), .Y(n530) );
  OAI32 U384 ( .A0(n378), .A1(n379), .A2(n380), .B0(n381), .B1(n382), .Y(n343)
         );
  NOR2B U385 ( .AN(n371), .B(n384), .Y(n381) );
  INV U386 ( .A(sum_valid), .Y(n384) );
  NAND2 U387 ( .A(sum_valid), .B(n385), .Y(n378) );
  MX2 U388 ( .A(\ram_inst/data_buf[0][1] ), .B(n368), .S0(n372), .Y(n342) );
  MX2 U389 ( .A(\ram_inst/data_buf[0][2] ), .B(n367), .S0(n372), .Y(n341) );
  MX2 U390 ( .A(\ram_inst/data_buf[0][3] ), .B(n366), .S0(n372), .Y(n340) );
  MX2 U391 ( .A(\ram_inst/data_buf[0][4] ), .B(n365), .S0(n372), .Y(n339) );
  MX2 U392 ( .A(\ram_inst/data_buf[0][5] ), .B(n364), .S0(n372), .Y(n338) );
  MX2 U393 ( .A(\ram_inst/data_buf[0][6] ), .B(n363), .S0(n372), .Y(n337) );
  MX2 U394 ( .A(\ram_inst/data_buf[0][7] ), .B(n362), .S0(n372), .Y(n336) );
  NOR2B U395 ( .AN(n387), .B(n388), .Y(n386) );
  MX2 U396 ( .A(\ram_inst/data_buf[1][1] ), .B(n368), .S0(n355), .Y(n335) );
  MX2 U397 ( .A(\ram_inst/data_buf[1][2] ), .B(n367), .S0(n355), .Y(n334) );
  MX2 U398 ( .A(\ram_inst/data_buf[1][3] ), .B(n366), .S0(n355), .Y(n333) );
  MX2 U399 ( .A(\ram_inst/data_buf[1][4] ), .B(n365), .S0(n355), .Y(n332) );
  MX2 U400 ( .A(\ram_inst/data_buf[1][5] ), .B(n364), .S0(n355), .Y(n331) );
  MX2 U401 ( .A(\ram_inst/data_buf[1][6] ), .B(n363), .S0(n355), .Y(n330) );
  MX2 U402 ( .A(\ram_inst/data_buf[1][7] ), .B(n362), .S0(n355), .Y(n329) );
  NOR2B U403 ( .AN(n390), .B(n388), .Y(n389) );
  MX2 U404 ( .A(\ram_inst/data_buf[2][1] ), .B(n368), .S0(n347), .Y(n328) );
  MX2 U405 ( .A(\ram_inst/data_buf[2][2] ), .B(n367), .S0(n347), .Y(n327) );
  MX2 U406 ( .A(\ram_inst/data_buf[2][3] ), .B(n366), .S0(n347), .Y(n326) );
  MX2 U407 ( .A(\ram_inst/data_buf[2][4] ), .B(n365), .S0(n347), .Y(n325) );
  MX2 U408 ( .A(\ram_inst/data_buf[2][5] ), .B(n364), .S0(n347), .Y(n324) );
  MX2 U409 ( .A(\ram_inst/data_buf[2][6] ), .B(n363), .S0(n347), .Y(n323) );
  MX2 U410 ( .A(\ram_inst/data_buf[2][7] ), .B(n362), .S0(n347), .Y(n322) );
  NOR2B U411 ( .AN(n392), .B(n388), .Y(n391) );
  MX2 U412 ( .A(\ram_inst/data_buf[3][1] ), .B(n368), .S0(n350), .Y(n321) );
  MX2 U413 ( .A(\ram_inst/data_buf[3][2] ), .B(n367), .S0(n350), .Y(n320) );
  MX2 U414 ( .A(\ram_inst/data_buf[3][3] ), .B(n366), .S0(n350), .Y(n319) );
  MX2 U415 ( .A(\ram_inst/data_buf[3][4] ), .B(n365), .S0(n350), .Y(n318) );
  MX2 U416 ( .A(\ram_inst/data_buf[3][5] ), .B(n364), .S0(n350), .Y(n317) );
  MX2 U417 ( .A(\ram_inst/data_buf[3][6] ), .B(n363), .S0(n350), .Y(n316) );
  MX2 U418 ( .A(\ram_inst/data_buf[3][7] ), .B(n362), .S0(n350), .Y(n315) );
  NOR2B U419 ( .AN(n385), .B(n388), .Y(n393) );
  NAND3B U420 ( .AN(wr_addr[3]), .B(n379), .C(n361), .Y(n388) );
  MX2 U421 ( .A(\ram_inst/data_buf[4][1] ), .B(n368), .S0(n356), .Y(n314) );
  MX2 U422 ( .A(\ram_inst/data_buf[4][2] ), .B(n367), .S0(n356), .Y(n313) );
  MX2 U423 ( .A(\ram_inst/data_buf[4][3] ), .B(n366), .S0(n356), .Y(n312) );
  MX2 U424 ( .A(\ram_inst/data_buf[4][4] ), .B(n365), .S0(n356), .Y(n311) );
  MX2 U425 ( .A(\ram_inst/data_buf[4][5] ), .B(n364), .S0(n356), .Y(n310) );
  MX2 U426 ( .A(\ram_inst/data_buf[4][6] ), .B(n363), .S0(n356), .Y(n309) );
  MX2 U427 ( .A(\ram_inst/data_buf[4][7] ), .B(n362), .S0(n356), .Y(n308) );
  NOR2B U428 ( .AN(n387), .B(n396), .Y(n395) );
  MX2 U429 ( .A(\ram_inst/data_buf[5][1] ), .B(n368), .S0(n373), .Y(n307) );
  MX2 U430 ( .A(\ram_inst/data_buf[5][2] ), .B(n367), .S0(n373), .Y(n306) );
  MX2 U431 ( .A(\ram_inst/data_buf[5][3] ), .B(n366), .S0(n373), .Y(n305) );
  MX2 U432 ( .A(\ram_inst/data_buf[5][4] ), .B(n365), .S0(n373), .Y(n304) );
  MX2 U433 ( .A(\ram_inst/data_buf[5][5] ), .B(n364), .S0(n373), .Y(n303) );
  MX2 U434 ( .A(\ram_inst/data_buf[5][6] ), .B(n363), .S0(n373), .Y(n302) );
  MX2 U435 ( .A(\ram_inst/data_buf[5][7] ), .B(n362), .S0(n373), .Y(n301) );
  NOR2B U436 ( .AN(n390), .B(n396), .Y(n397) );
  MX2 U437 ( .A(\ram_inst/data_buf[6][1] ), .B(n368), .S0(n351), .Y(n300) );
  MX2 U438 ( .A(\ram_inst/data_buf[6][2] ), .B(n367), .S0(n351), .Y(n299) );
  MX2 U439 ( .A(\ram_inst/data_buf[6][3] ), .B(n366), .S0(n351), .Y(n298) );
  MX2 U440 ( .A(\ram_inst/data_buf[6][4] ), .B(n365), .S0(n351), .Y(n297) );
  MX2 U441 ( .A(\ram_inst/data_buf[6][5] ), .B(n364), .S0(n351), .Y(n296) );
  MX2 U442 ( .A(\ram_inst/data_buf[6][6] ), .B(n363), .S0(n351), .Y(n295) );
  MX2 U443 ( .A(\ram_inst/data_buf[6][7] ), .B(n362), .S0(n351), .Y(n294) );
  NOR2B U444 ( .AN(n392), .B(n396), .Y(n398) );
  MX2 U445 ( .A(n368), .B(\ram_inst/data_buf[7][1] ), .S0(n399), .Y(n293) );
  MX2 U446 ( .A(n367), .B(\ram_inst/data_buf[7][2] ), .S0(n399), .Y(n292) );
  MX2 U447 ( .A(n366), .B(\ram_inst/data_buf[7][3] ), .S0(n399), .Y(n291) );
  MX2 U448 ( .A(n365), .B(\ram_inst/data_buf[7][4] ), .S0(n399), .Y(n290) );
  MX2 U449 ( .A(n364), .B(\ram_inst/data_buf[7][5] ), .S0(n399), .Y(n289) );
  MX2 U450 ( .A(n363), .B(\ram_inst/data_buf[7][6] ), .S0(n399), .Y(n288) );
  MX2 U451 ( .A(n362), .B(\ram_inst/data_buf[7][7] ), .S0(n399), .Y(n287) );
  MX2 U452 ( .A(\ram_inst/data_buf[8][1] ), .B(n368), .S0(n352), .Y(n286) );
  MX2 U453 ( .A(\ram_inst/data_buf[8][2] ), .B(n367), .S0(n352), .Y(n285) );
  MX2 U454 ( .A(\ram_inst/data_buf[8][3] ), .B(n366), .S0(n352), .Y(n284) );
  MX2 U455 ( .A(\ram_inst/data_buf[8][4] ), .B(n365), .S0(n352), .Y(n283) );
  MX2 U456 ( .A(\ram_inst/data_buf[8][5] ), .B(n364), .S0(n352), .Y(n282) );
  MX2 U457 ( .A(\ram_inst/data_buf[8][6] ), .B(n363), .S0(n352), .Y(n281) );
  MX2 U458 ( .A(\ram_inst/data_buf[8][7] ), .B(n362), .S0(n352), .Y(n280) );
  NOR2B U459 ( .AN(n387), .B(n401), .Y(n400) );
  MX2 U460 ( .A(\ram_inst/data_buf[9][1] ), .B(n368), .S0(n348), .Y(n279) );
  MX2 U461 ( .A(\ram_inst/data_buf[9][2] ), .B(n367), .S0(n348), .Y(n278) );
  MX2 U462 ( .A(\ram_inst/data_buf[9][3] ), .B(n366), .S0(n348), .Y(n277) );
  MX2 U463 ( .A(\ram_inst/data_buf[9][4] ), .B(n365), .S0(n348), .Y(n276) );
  MX2 U464 ( .A(\ram_inst/data_buf[9][5] ), .B(n364), .S0(n348), .Y(n275) );
  MX2 U465 ( .A(\ram_inst/data_buf[9][6] ), .B(n363), .S0(n348), .Y(n274) );
  MX2 U466 ( .A(\ram_inst/data_buf[9][7] ), .B(n362), .S0(n348), .Y(n273) );
  NOR2B U467 ( .AN(n390), .B(n401), .Y(n402) );
  MX2 U468 ( .A(\ram_inst/data_buf[10][1] ), .B(n368), .S0(n374), .Y(n272) );
  MX2 U469 ( .A(\ram_inst/data_buf[10][2] ), .B(n367), .S0(n374), .Y(n271) );
  MX2 U470 ( .A(\ram_inst/data_buf[10][3] ), .B(n366), .S0(n374), .Y(n270) );
  MX2 U471 ( .A(\ram_inst/data_buf[10][4] ), .B(n365), .S0(n374), .Y(n269) );
  MX2 U472 ( .A(\ram_inst/data_buf[10][5] ), .B(n364), .S0(n374), .Y(n268) );
  MX2 U473 ( .A(\ram_inst/data_buf[10][6] ), .B(n363), .S0(n374), .Y(n267) );
  MX2 U474 ( .A(\ram_inst/data_buf[10][7] ), .B(n362), .S0(n374), .Y(n266) );
  NOR2B U475 ( .AN(n392), .B(n401), .Y(n403) );
  MX2 U476 ( .A(\ram_inst/data_buf[11][1] ), .B(n368), .S0(n357), .Y(n265) );
  MX2 U477 ( .A(\ram_inst/data_buf[11][2] ), .B(n367), .S0(n357), .Y(n264) );
  MX2 U478 ( .A(\ram_inst/data_buf[11][3] ), .B(n366), .S0(n357), .Y(n263) );
  MX2 U479 ( .A(\ram_inst/data_buf[11][4] ), .B(n365), .S0(n357), .Y(n262) );
  MX2 U480 ( .A(\ram_inst/data_buf[11][5] ), .B(n364), .S0(n357), .Y(n261) );
  MX2 U481 ( .A(\ram_inst/data_buf[11][6] ), .B(n363), .S0(n357), .Y(n260) );
  MX2 U482 ( .A(\ram_inst/data_buf[11][7] ), .B(n362), .S0(n357), .Y(n259) );
  NOR2B U483 ( .AN(n385), .B(n401), .Y(n404) );
  NAND3B U484 ( .AN(wr_addr[2]), .B(wr_addr[3]), .C(n361), .Y(n401) );
  MX2 U485 ( .A(\ram_inst/data_buf[12][1] ), .B(n368), .S0(n349), .Y(n258) );
  MX2 U486 ( .A(\ram_inst/data_buf[12][2] ), .B(n367), .S0(n349), .Y(n257) );
  MX2 U487 ( .A(\ram_inst/data_buf[12][3] ), .B(n366), .S0(n349), .Y(n256) );
  MX2 U488 ( .A(\ram_inst/data_buf[12][4] ), .B(n365), .S0(n349), .Y(n255) );
  MX2 U489 ( .A(\ram_inst/data_buf[12][5] ), .B(n364), .S0(n349), .Y(n254) );
  MX2 U490 ( .A(\ram_inst/data_buf[12][6] ), .B(n363), .S0(n349), .Y(n253) );
  MX2 U491 ( .A(\ram_inst/data_buf[12][7] ), .B(n362), .S0(n349), .Y(n252) );
  NOR2B U492 ( .AN(n387), .B(n406), .Y(n405) );
  NOR2 U493 ( .A(wr_addr[1]), .B(wr_addr[0]), .Y(n387) );
  MX2 U494 ( .A(\ram_inst/data_buf[13][1] ), .B(n368), .S0(n353), .Y(n251) );
  MX2 U495 ( .A(\ram_inst/data_buf[13][2] ), .B(n367), .S0(n353), .Y(n250) );
  MX2 U496 ( .A(\ram_inst/data_buf[13][3] ), .B(n366), .S0(n353), .Y(n249) );
  MX2 U497 ( .A(\ram_inst/data_buf[13][4] ), .B(n365), .S0(n353), .Y(n248) );
  MX2 U498 ( .A(\ram_inst/data_buf[13][5] ), .B(n364), .S0(n353), .Y(n247) );
  MX2 U499 ( .A(\ram_inst/data_buf[13][6] ), .B(n363), .S0(n353), .Y(n246) );
  MX2 U500 ( .A(\ram_inst/data_buf[13][7] ), .B(n362), .S0(n353), .Y(n245) );
  NOR2B U501 ( .AN(n390), .B(n406), .Y(n407) );
  MX2 U502 ( .A(\ram_inst/data_buf[14][1] ), .B(n368), .S0(n358), .Y(n244) );
  MX2 U503 ( .A(\ram_inst/data_buf[14][2] ), .B(n367), .S0(n358), .Y(n243) );
  MX2 U504 ( .A(\ram_inst/data_buf[14][3] ), .B(n366), .S0(n358), .Y(n242) );
  MX2 U505 ( .A(\ram_inst/data_buf[14][4] ), .B(n365), .S0(n358), .Y(n241) );
  MX2 U506 ( .A(\ram_inst/data_buf[14][5] ), .B(n364), .S0(n358), .Y(n240) );
  MX2 U507 ( .A(\ram_inst/data_buf[14][6] ), .B(n363), .S0(n358), .Y(n239) );
  MX2 U508 ( .A(\ram_inst/data_buf[14][7] ), .B(n362), .S0(n358), .Y(n238) );
  NOR2B U509 ( .AN(n392), .B(n406), .Y(n408) );
  MX2 U510 ( .A(\ram_inst/data_buf[15][1] ), .B(n368), .S0(n375), .Y(n237) );
  MX2 U511 ( .A(\ram_inst/data_buf[15][2] ), .B(n367), .S0(n375), .Y(n236) );
  MX2 U512 ( .A(\ram_inst/data_buf[15][3] ), .B(n366), .S0(n375), .Y(n235) );
  MX2 U513 ( .A(\ram_inst/data_buf[15][4] ), .B(n365), .S0(n375), .Y(n234) );
  MX2 U514 ( .A(\ram_inst/data_buf[15][5] ), .B(n364), .S0(n375), .Y(n233) );
  MX2 U515 ( .A(\ram_inst/data_buf[15][6] ), .B(n363), .S0(n375), .Y(n232) );
  MX2 U516 ( .A(\ram_inst/data_buf[15][7] ), .B(n362), .S0(n375), .Y(n231) );
  NOR2B U517 ( .AN(n385), .B(n406), .Y(n409) );
  NAND3B U518 ( .AN(n379), .B(wr_addr[3]), .C(n361), .Y(n406) );
  MX2 U519 ( .A(n362), .B(N14), .S0(data_valid), .Y(n229) );
  MX2 U520 ( .A(n363), .B(N13), .S0(data_valid), .Y(n228) );
  MX2 U521 ( .A(n364), .B(N12), .S0(data_valid), .Y(n227) );
  MX2 U522 ( .A(n365), .B(N11), .S0(data_valid), .Y(n226) );
  MX2 U523 ( .A(n366), .B(N10), .S0(data_valid), .Y(n225) );
  MX2 U524 ( .A(n367), .B(N9), .S0(data_valid), .Y(n224) );
  MX2 U525 ( .A(n368), .B(N8), .S0(data_valid), .Y(n223) );
  XNOR2 U526 ( .A(n354), .B(n410), .Y(n222) );
  OAI22 U527 ( .A0(n411), .A1(n412), .B0(n410), .B1(n413), .Y(n221) );
  NOR2B U528 ( .AN(n354), .B(n410), .Y(n411) );
  XNOR2 U529 ( .A(n414), .B(n415), .Y(n220) );
  OAI21 U530 ( .A0(n416), .A1(n417), .B0(n418), .Y(n219) );
  INV U531 ( .A(n419), .Y(n418) );
  NOR2B U532 ( .AN(n415), .B(n414), .Y(n416) );
  XOR2 U533 ( .A(n361), .B(wr_addr[0]), .Y(n218) );
  OR2 U534 ( .A(n420), .B(n392), .Y(n217) );
  NOR2 U535 ( .A(n421), .B(wr_addr[0]), .Y(n392) );
  MX2 U536 ( .A(wr_addr[1]), .B(n390), .S0(n361), .Y(n420) );
  NOR2B U537 ( .AN(wr_addr[0]), .B(wr_addr[1]), .Y(n390) );
  XNOR2 U538 ( .A(n422), .B(n379), .Y(n216) );
  OAI21 U539 ( .A0(n423), .A1(n380), .B0(n399), .Y(n215) );
  NAND2B U540 ( .AN(n396), .B(n385), .Y(n399) );
  NAND3 U541 ( .A(n380), .B(wr_addr[2]), .C(n361), .Y(n396) );
  INV U542 ( .A(wr_addr[3]), .Y(n380) );
  NOR2B U543 ( .AN(n422), .B(n379), .Y(n423) );
  INV U544 ( .A(wr_addr[2]), .Y(n379) );
  AND2 U545 ( .A(n385), .B(n361), .Y(n422) );
  NOR2B U546 ( .AN(sum_valid), .B(out_phase), .Y(n394) );
  NOR2B U547 ( .AN(wr_addr[0]), .B(n421), .Y(n385) );
  INV U548 ( .A(wr_addr[1]), .Y(n421) );
  INV U549 ( .A(n424), .Y(n214) );
  AOI221 U550 ( .A0(\ram_inst/data_buf[7][1] ), .A1(n359), .B0(
        \ram_inst/data_buf[6][1] ), .B1(n376), .C0(n426), .Y(n424) );
  NAND2B U551 ( .AN(n427), .B(n428), .Y(n426) );
  MX2 U552 ( .A(n429), .B(n430), .S0(n410), .Y(n428) );
  AOI221 U553 ( .A0(n360), .A1(\ram_inst/data_buf[12][1] ), .B0(n369), .B1(
        \ram_inst/data_buf[10][1] ), .C0(n433), .Y(n430) );
  INV U554 ( .A(n434), .Y(n433) );
  AOI22 U555 ( .A0(\ram_inst/data_buf[4][1] ), .A1(n370), .B0(
        \ram_inst/data_buf[0][1] ), .B1(n377), .Y(n434) );
  AOI221 U556 ( .A0(n360), .A1(\ram_inst/data_buf[13][1] ), .B0(n369), .B1(
        \ram_inst/data_buf[11][1] ), .C0(n437), .Y(n429) );
  INV U557 ( .A(n438), .Y(n437) );
  AOI22 U558 ( .A0(\ram_inst/data_buf[5][1] ), .A1(n370), .B0(
        \ram_inst/data_buf[1][1] ), .B1(n377), .Y(n438) );
  MX2 U559 ( .A(ram_rd_data[1]), .B(n439), .S0(n354), .Y(n427) );
  NAND2 U560 ( .A(n440), .B(n441), .Y(n439) );
  AOI222 U561 ( .A0(\ram_inst/data_buf[3][1] ), .A1(n442), .B0(
        \ram_inst/data_buf[8][1] ), .B1(n443), .C0(\ram_inst/data_buf[2][1] ), 
        .C1(n444), .Y(n441) );
  AOI222 U562 ( .A0(\ram_inst/data_buf[9][1] ), .A1(n445), .B0(
        \ram_inst/data_buf[14][1] ), .B1(n446), .C0(n371), .C1(
        \ram_inst/data_buf[15][1] ), .Y(n440) );
  INV U563 ( .A(n447), .Y(n213) );
  AOI221 U564 ( .A0(\ram_inst/data_buf[7][2] ), .A1(n359), .B0(
        \ram_inst/data_buf[6][2] ), .B1(n376), .C0(n448), .Y(n447) );
  NAND2B U565 ( .AN(n449), .B(n450), .Y(n448) );
  MX2 U566 ( .A(n451), .B(n452), .S0(n410), .Y(n450) );
  AOI221 U567 ( .A0(n360), .A1(\ram_inst/data_buf[12][2] ), .B0(n369), .B1(
        \ram_inst/data_buf[10][2] ), .C0(n453), .Y(n452) );
  INV U568 ( .A(n454), .Y(n453) );
  AOI22 U569 ( .A0(\ram_inst/data_buf[4][2] ), .A1(n370), .B0(
        \ram_inst/data_buf[0][2] ), .B1(n377), .Y(n454) );
  AOI221 U570 ( .A0(n360), .A1(\ram_inst/data_buf[13][2] ), .B0(n369), .B1(
        \ram_inst/data_buf[11][2] ), .C0(n455), .Y(n451) );
  INV U571 ( .A(n456), .Y(n455) );
  AOI22 U572 ( .A0(\ram_inst/data_buf[5][2] ), .A1(n370), .B0(
        \ram_inst/data_buf[1][2] ), .B1(n377), .Y(n456) );
  MX2 U573 ( .A(ram_rd_data[2]), .B(n457), .S0(n354), .Y(n449) );
  NAND2 U574 ( .A(n458), .B(n459), .Y(n457) );
  AOI222 U575 ( .A0(\ram_inst/data_buf[3][2] ), .A1(n442), .B0(
        \ram_inst/data_buf[8][2] ), .B1(n443), .C0(\ram_inst/data_buf[2][2] ), 
        .C1(n444), .Y(n459) );
  AOI222 U576 ( .A0(\ram_inst/data_buf[9][2] ), .A1(n445), .B0(
        \ram_inst/data_buf[14][2] ), .B1(n446), .C0(n371), .C1(
        \ram_inst/data_buf[15][2] ), .Y(n458) );
  INV U577 ( .A(n460), .Y(n212) );
  AOI221 U578 ( .A0(\ram_inst/data_buf[7][3] ), .A1(n359), .B0(
        \ram_inst/data_buf[6][3] ), .B1(n376), .C0(n461), .Y(n460) );
  NAND2B U579 ( .AN(n462), .B(n463), .Y(n461) );
  MX2 U580 ( .A(n464), .B(n465), .S0(n410), .Y(n463) );
  AOI221 U581 ( .A0(n360), .A1(\ram_inst/data_buf[12][3] ), .B0(n369), .B1(
        \ram_inst/data_buf[10][3] ), .C0(n466), .Y(n465) );
  INV U582 ( .A(n467), .Y(n466) );
  AOI22 U583 ( .A0(\ram_inst/data_buf[4][3] ), .A1(n370), .B0(
        \ram_inst/data_buf[0][3] ), .B1(n377), .Y(n467) );
  AOI221 U584 ( .A0(n360), .A1(\ram_inst/data_buf[13][3] ), .B0(n369), .B1(
        \ram_inst/data_buf[11][3] ), .C0(n468), .Y(n464) );
  INV U585 ( .A(n469), .Y(n468) );
  AOI22 U586 ( .A0(\ram_inst/data_buf[5][3] ), .A1(n370), .B0(
        \ram_inst/data_buf[1][3] ), .B1(n377), .Y(n469) );
  MX2 U587 ( .A(ram_rd_data[3]), .B(n470), .S0(n354), .Y(n462) );
  NAND2 U588 ( .A(n471), .B(n472), .Y(n470) );
  AOI222 U589 ( .A0(\ram_inst/data_buf[3][3] ), .A1(n442), .B0(
        \ram_inst/data_buf[8][3] ), .B1(n443), .C0(\ram_inst/data_buf[2][3] ), 
        .C1(n444), .Y(n472) );
  AOI222 U590 ( .A0(\ram_inst/data_buf[9][3] ), .A1(n445), .B0(
        \ram_inst/data_buf[14][3] ), .B1(n446), .C0(n371), .C1(
        \ram_inst/data_buf[15][3] ), .Y(n471) );
  INV U591 ( .A(n473), .Y(n211) );
  AOI221 U592 ( .A0(\ram_inst/data_buf[7][4] ), .A1(n359), .B0(
        \ram_inst/data_buf[6][4] ), .B1(n376), .C0(n474), .Y(n473) );
  NAND2B U593 ( .AN(n475), .B(n476), .Y(n474) );
  MX2 U594 ( .A(n477), .B(n478), .S0(n410), .Y(n476) );
  AOI221 U595 ( .A0(n360), .A1(\ram_inst/data_buf[12][4] ), .B0(n369), .B1(
        \ram_inst/data_buf[10][4] ), .C0(n479), .Y(n478) );
  INV U596 ( .A(n480), .Y(n479) );
  AOI22 U597 ( .A0(\ram_inst/data_buf[4][4] ), .A1(n370), .B0(
        \ram_inst/data_buf[0][4] ), .B1(n377), .Y(n480) );
  AOI221 U598 ( .A0(n360), .A1(\ram_inst/data_buf[13][4] ), .B0(n369), .B1(
        \ram_inst/data_buf[11][4] ), .C0(n481), .Y(n477) );
  INV U599 ( .A(n482), .Y(n481) );
  AOI22 U600 ( .A0(\ram_inst/data_buf[5][4] ), .A1(n370), .B0(
        \ram_inst/data_buf[1][4] ), .B1(n377), .Y(n482) );
  MX2 U601 ( .A(ram_rd_data[4]), .B(n483), .S0(n354), .Y(n475) );
  NAND2 U602 ( .A(n484), .B(n485), .Y(n483) );
  AOI222 U603 ( .A0(\ram_inst/data_buf[3][4] ), .A1(n442), .B0(
        \ram_inst/data_buf[8][4] ), .B1(n443), .C0(\ram_inst/data_buf[2][4] ), 
        .C1(n444), .Y(n485) );
  AOI222 U604 ( .A0(\ram_inst/data_buf[9][4] ), .A1(n445), .B0(
        \ram_inst/data_buf[14][4] ), .B1(n446), .C0(n371), .C1(
        \ram_inst/data_buf[15][4] ), .Y(n484) );
  INV U605 ( .A(n486), .Y(n210) );
  AOI221 U606 ( .A0(\ram_inst/data_buf[7][5] ), .A1(n419), .B0(
        \ram_inst/data_buf[6][5] ), .B1(n376), .C0(n487), .Y(n486) );
  NAND2B U607 ( .AN(n488), .B(n489), .Y(n487) );
  MX2 U608 ( .A(n490), .B(n491), .S0(n410), .Y(n489) );
  AOI221 U609 ( .A0(n360), .A1(\ram_inst/data_buf[12][5] ), .B0(n369), .B1(
        \ram_inst/data_buf[10][5] ), .C0(n492), .Y(n491) );
  INV U610 ( .A(n493), .Y(n492) );
  AOI22 U611 ( .A0(\ram_inst/data_buf[4][5] ), .A1(n370), .B0(
        \ram_inst/data_buf[0][5] ), .B1(n377), .Y(n493) );
  AOI221 U612 ( .A0(n360), .A1(\ram_inst/data_buf[13][5] ), .B0(n369), .B1(
        \ram_inst/data_buf[11][5] ), .C0(n494), .Y(n490) );
  INV U613 ( .A(n495), .Y(n494) );
  AOI22 U614 ( .A0(\ram_inst/data_buf[5][5] ), .A1(n370), .B0(
        \ram_inst/data_buf[1][5] ), .B1(n377), .Y(n495) );
  MX2 U615 ( .A(ram_rd_data[5]), .B(n496), .S0(n354), .Y(n488) );
  NAND2 U616 ( .A(n497), .B(n498), .Y(n496) );
  AOI222 U617 ( .A0(\ram_inst/data_buf[3][5] ), .A1(n442), .B0(
        \ram_inst/data_buf[8][5] ), .B1(n443), .C0(\ram_inst/data_buf[2][5] ), 
        .C1(n444), .Y(n498) );
  AOI222 U618 ( .A0(\ram_inst/data_buf[9][5] ), .A1(n445), .B0(
        \ram_inst/data_buf[14][5] ), .B1(n446), .C0(n371), .C1(
        \ram_inst/data_buf[15][5] ), .Y(n497) );
  INV U619 ( .A(n499), .Y(n209) );
  AOI221 U620 ( .A0(\ram_inst/data_buf[7][6] ), .A1(n419), .B0(
        \ram_inst/data_buf[6][6] ), .B1(n376), .C0(n500), .Y(n499) );
  NAND2B U621 ( .AN(n501), .B(n502), .Y(n500) );
  MX2 U622 ( .A(n503), .B(n504), .S0(n410), .Y(n502) );
  AOI221 U623 ( .A0(n360), .A1(\ram_inst/data_buf[12][6] ), .B0(n369), .B1(
        \ram_inst/data_buf[10][6] ), .C0(n505), .Y(n504) );
  INV U624 ( .A(n506), .Y(n505) );
  AOI22 U625 ( .A0(\ram_inst/data_buf[4][6] ), .A1(n370), .B0(
        \ram_inst/data_buf[0][6] ), .B1(n377), .Y(n506) );
  AOI221 U626 ( .A0(n360), .A1(\ram_inst/data_buf[13][6] ), .B0(n369), .B1(
        \ram_inst/data_buf[11][6] ), .C0(n507), .Y(n503) );
  INV U627 ( .A(n508), .Y(n507) );
  AOI22 U628 ( .A0(\ram_inst/data_buf[5][6] ), .A1(n370), .B0(
        \ram_inst/data_buf[1][6] ), .B1(n377), .Y(n508) );
  MX2 U629 ( .A(ram_rd_data[6]), .B(n509), .S0(n354), .Y(n501) );
  NAND2 U630 ( .A(n510), .B(n511), .Y(n509) );
  AOI222 U631 ( .A0(\ram_inst/data_buf[3][6] ), .A1(n442), .B0(
        \ram_inst/data_buf[8][6] ), .B1(n443), .C0(\ram_inst/data_buf[2][6] ), 
        .C1(n444), .Y(n511) );
  AOI222 U632 ( .A0(\ram_inst/data_buf[9][6] ), .A1(n445), .B0(
        \ram_inst/data_buf[14][6] ), .B1(n446), .C0(n371), .C1(
        \ram_inst/data_buf[15][6] ), .Y(n510) );
  INV U633 ( .A(n512), .Y(n208) );
  AOI221 U634 ( .A0(\ram_inst/data_buf[7][7] ), .A1(n419), .B0(
        \ram_inst/data_buf[6][7] ), .B1(n376), .C0(n513), .Y(n512) );
  NAND2B U635 ( .AN(n514), .B(n515), .Y(n513) );
  MX2 U636 ( .A(n516), .B(n517), .S0(n410), .Y(n515) );
  AOI221 U637 ( .A0(n360), .A1(\ram_inst/data_buf[12][7] ), .B0(n369), .B1(
        \ram_inst/data_buf[10][7] ), .C0(n518), .Y(n517) );
  INV U638 ( .A(n519), .Y(n518) );
  AOI22 U639 ( .A0(\ram_inst/data_buf[4][7] ), .A1(n370), .B0(
        \ram_inst/data_buf[0][7] ), .B1(n377), .Y(n519) );
  AOI221 U640 ( .A0(n360), .A1(\ram_inst/data_buf[13][7] ), .B0(n369), .B1(
        \ram_inst/data_buf[11][7] ), .C0(n520), .Y(n516) );
  INV U641 ( .A(n521), .Y(n520) );
  AOI22 U642 ( .A0(\ram_inst/data_buf[5][7] ), .A1(n370), .B0(
        \ram_inst/data_buf[1][7] ), .B1(n377), .Y(n521) );
  NOR3B U643 ( .AN(n414), .B(rd_addr[3]), .C(n413), .Y(n436) );
  NOR3B U644 ( .AN(rd_addr[2]), .B(rd_addr[3]), .C(n413), .Y(n435) );
  NOR3B U645 ( .AN(n414), .B(n417), .C(n522), .Y(n432) );
  NOR3B U646 ( .AN(rd_addr[2]), .B(n417), .C(n413), .Y(n431) );
  NAND2 U647 ( .A(n412), .B(n354), .Y(n413) );
  MX2 U648 ( .A(ram_rd_data[7]), .B(n523), .S0(n354), .Y(n514) );
  NAND2 U649 ( .A(n524), .B(n525), .Y(n523) );
  AOI222 U650 ( .A0(\ram_inst/data_buf[3][7] ), .A1(n442), .B0(
        \ram_inst/data_buf[8][7] ), .B1(n443), .C0(\ram_inst/data_buf[2][7] ), 
        .C1(n444), .Y(n525) );
  NOR2B U651 ( .AN(n526), .B(rd_addr[0]), .Y(n444) );
  NOR2B U652 ( .AN(n527), .B(rd_addr[0]), .Y(n443) );
  NOR2B U653 ( .AN(n526), .B(n410), .Y(n442) );
  NOR3B U654 ( .AN(n414), .B(n412), .C(rd_addr[3]), .Y(n526) );
  AOI222 U655 ( .A0(\ram_inst/data_buf[9][7] ), .A1(n445), .B0(
        \ram_inst/data_buf[14][7] ), .B1(n446), .C0(n371), .C1(
        \ram_inst/data_buf[15][7] ), .Y(n524) );
  NOR2B U656 ( .AN(n528), .B(n410), .Y(n383) );
  NOR2B U657 ( .AN(n528), .B(rd_addr[0]), .Y(n446) );
  NOR3B U658 ( .AN(rd_addr[2]), .B(n417), .C(n412), .Y(n528) );
  NOR2B U659 ( .AN(n527), .B(n410), .Y(n445) );
  NOR3B U660 ( .AN(n414), .B(n417), .C(rd_addr[1]), .Y(n527) );
  NOR4BB U661 ( .AN(rd_addr[2]), .BN(n417), .C(n522), .D(rd_addr[0]), .Y(n425)
         );
  INV U662 ( .A(n529), .Y(n522) );
  INV U663 ( .A(rd_addr[3]), .Y(n417) );
  NOR3B U664 ( .AN(n415), .B(n414), .C(rd_addr[3]), .Y(n419) );
  INV U665 ( .A(rd_addr[2]), .Y(n414) );
  NOR2B U666 ( .AN(n529), .B(n410), .Y(n415) );
  INV U667 ( .A(rd_addr[0]), .Y(n410) );
  NOR2B U668 ( .AN(n354), .B(n412), .Y(n529) );
  INV U669 ( .A(rd_addr[1]), .Y(n412) );
  NOR2B U670 ( .AN(sum_valid), .B(n382), .Y(ram_rd) );
  INV U671 ( .A(out_phase), .Y(n382) );
  MX2 U672 ( .A(APP_DO[0]), .B(N43), .S0(n346), .Y(n207) );
  MX2 U673 ( .A(APP_DO[1]), .B(N44), .S0(n346), .Y(n206) );
  MX2 U674 ( .A(APP_DO[2]), .B(N45), .S0(n346), .Y(n205) );
  MX2 U675 ( .A(APP_DO[3]), .B(N46), .S0(n346), .Y(n204) );
  MX2 U676 ( .A(APP_DO[4]), .B(N47), .S0(n346), .Y(n203) );
  MX2 U677 ( .A(APP_DO[5]), .B(N48), .S0(n346), .Y(n202) );
  MX2 U678 ( .A(APP_DO[6]), .B(N49), .S0(n346), .Y(n201) );
  MX2 U679 ( .A(APP_DO[7]), .B(N50), .S0(n346), .Y(n200) );
  AND2 U680 ( .A(APP_DI[9]), .B(APP_DI_1), .Y(\add_61/carry [1]) );
  NOR2B U681 ( .AN(fifo_wr), .B(APP_Full), .Y(APP_WR) );
  NOR2B U682 ( .AN(fifo_rd), .B(APP_Empty), .Y(APP_RD) );
endmodule

