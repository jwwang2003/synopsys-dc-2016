/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : L-2016.03-SP1
// Date      : Sat Mar  7 12:56:01 2026
/////////////////////////////////////////////////////////////


module top ( clk, rstn, start_btn, mole1_btn, mole2_btn, mole3_btn, mole4_btn, 
        mole5_btn, mole6_btn, mole7_btn, mole8_btn, mole1_led, mole2_led, 
        mole3_led, mole4_led, mole5_led, mole6_led, mole7_led, mole8_led, 
        score_sel0, score_sel1, score_sel2, score_sel3, score_A, score_B, 
        score_C, score_D, score_E, score_F, score_G, timer_A, timer_B, timer_C, 
        timer_D, timer_E, timer_F, timer_G, lvl_A, lvl_B, lvl_C, lvl_D, lvl_E, 
        lvl_F, lvl_G, mul_A, mul_B, mul_C, mul_D, mul_E, mul_F, mul_G, 
        game_over_led, hit_led );
  input clk, rstn, start_btn, mole1_btn, mole2_btn, mole3_btn, mole4_btn,
         mole5_btn, mole6_btn, mole7_btn, mole8_btn;
  output mole1_led, mole2_led, mole3_led, mole4_led, mole5_led, mole6_led,
         mole7_led, mole8_led, score_sel0, score_sel1, score_sel2, score_sel3,
         score_A, score_B, score_C, score_D, score_E, score_F, score_G,
         timer_A, timer_B, timer_C, timer_D, timer_E, timer_F, timer_G, lvl_A,
         lvl_B, lvl_C, lvl_D, lvl_E, lvl_F, lvl_G, mul_A, mul_B, mul_C, mul_D,
         mul_E, mul_F, mul_G, game_over_led, hit_led;
  wire   start_btn_db, start_btn_db_d, us_done, ic_timeout, N112, N113, N114,
         N115, N116, N117, N118, N119, N120, N121, N122, N123, N124, N125,
         N126, N127, \db_start/sync_ff1 , \db_start/sync_ff2 ,
         \db_mole1/sync_ff1 , \db_mole1/sync_ff2 , \db_mole2/sync_ff1 ,
         \db_mole2/sync_ff2 , \db_mole3/sync_ff1 , \db_mole3/sync_ff2 ,
         \db_mole4/sync_ff1 , \db_mole4/sync_ff2 , \db_mole5/sync_ff1 ,
         \db_mole5/sync_ff2 , \db_mole6/sync_ff1 , \db_mole6/sync_ff2 ,
         \db_mole7/sync_ff1 , \db_mole7/sync_ff2 , \db_mole8/sync_ff1 ,
         \db_mole8/sync_ff2 , \u_prng/feedback , \u_us/searching ,
         \u_interval_cnt/N89 , \u_interval_cnt/N83 , \u_interval_cnt/N82 ,
         \u_interval_cnt/N81 , \u_interval_cnt/N80 , \u_interval_cnt/N79 ,
         \u_interval_cnt/N78 , \u_interval_cnt/N77 , \u_interval_cnt/N76 ,
         \u_interval_cnt/N75 , \u_interval_cnt/N74 , \u_interval_cnt/N73 ,
         \u_interval_cnt/N72 , \u_interval_cnt/N71 , \u_interval_cnt/N70 ,
         \u_interval_cnt/N69 , \u_interval_cnt/N29 , \u_interval_cnt/N28 ,
         \u_interval_cnt/N27 , \u_interval_cnt/N26 , \u_interval_cnt/N25 ,
         \u_interval_cnt/N24 , \u_interval_cnt/N23 , \u_interval_cnt/N22 ,
         \u_interval_cnt/N21 , \u_interval_cnt/N20 , \u_interval_cnt/N19 ,
         \u_interval_cnt/N18 , \u_interval_cnt/N17 , \u_interval_cnt/N16 ,
         \u_interval_cnt/done , \u_score_disp/N663 , \u_score_disp/N662 ,
         \u_score_disp/N661 , \u_score_disp/N660 , \u_score_disp/N659 ,
         \u_score_disp/N658 , \u_score_disp/N657 , \u_score_disp/N656 ,
         \u_score_disp/N655 , \u_score_disp/N654 , \u_score_disp/N653 ,
         \u_score_disp/N652 , \u_score_disp/N651 , \u_score_disp/N650 ,
         \u_score_disp/N649 , \u_score_disp/N648 , \u_score_disp/N647 ,
         \u_score_disp/N646 , \u_score_disp/N645 , \u_score_disp/N644 ,
         \u_score_disp/N643 , \u_score_disp/N642 , \u_score_disp/N641 ,
         \u_score_disp/N640 , \u_score_disp/N639 , \u_score_disp/N638 ,
         \u_score_disp/N637 , \u_score_disp/N636 , \u_score_disp/N635 ,
         \u_score_disp/N634 , \u_score_disp/N633 , \u_score_disp/N377 ,
         \u_score_disp/N376 , \u_score_disp/N375 , \u_score_disp/N374 ,
         \u_score_disp/N373 , \u_score_disp/N372 , \u_score_disp/N371 ,
         \u_score_disp/N370 , \u_score_disp/N369 , \u_score_disp/N368 ,
         \u_score_disp/N367 , \u_score_disp/N366 , \u_score_disp/N365 ,
         \u_score_disp/N364 , \u_score_disp/N201 , \u_score_disp/N200 ,
         \u_score_disp/N199 , \u_score_disp/N198 , \u_score_disp/N197 ,
         \u_score_disp/N196 , \u_score_disp/N195 , \u_score_disp/N194 ,
         \u_score_disp/N193 , \u_score_disp/N192 , \u_score_disp/N191 ,
         \u_score_disp/N190 , \u_score_disp/N189 , \u_score_disp/N186 , n373,
         n394, n396, n404, n636, n666, n667, n669, n670, n672, n673, n674,
         n675, n677, n678, n679, n718, n721, n723, n724, n725, n726, n727,
         n728, n729, n730, n731, n732, n733, n734, n735, n736, n737, n738,
         n739, n740, n742, n743, n744, n745, n746, n747, n749, n750, n751,
         n752, n753, n754, n755, n756, n757, n758, n759, n760, n761, n763,
         n764, n765, n766, n767, n768, n769, n770, n771,
         \sll_307/ML_int[2][0] , \sll_307/ML_int[2][1] , \r657/A[4] ,
         \r657/A[5] , \r657/A[6] , \r657/A[7] , \r657/A[8] , \r657/A[9] ,
         \r657/A[10] , \r657/A[11] , \r657/A[12] , \r657/A[13] , \r657/A[14] ,
         \r657/A[15] , n773, n774, n775, n776, n777, n778, n779, n780, n781,
         n782, n783, n784, n785, n786, n787, n788, n789, n790, n791, n792,
         n793, n794, n795, n796, n797, n798, n799, n800, n801, n802, n803,
         n804, n805, n806, n807, n808, n809, n810, n811, n812, n813, n814,
         n815, n816, n817, n818, n819, n820, n821, n822, n823, n824, n825,
         n826, n827, n828, n829, n830, n831, n832, n833, n834, n835, n836,
         n837, n838, n839, n840, n841, n842, n843, n844, n845, n846, n847,
         n848, n849, n850, n851, n852, n853, n854, n855, n856, n857, n858,
         n859, n860, n861, n862, n863, n864, n865, n866, n867, n868, n869,
         n870, n871, n872, n873, n874, n875, n876, n877, n878, n879, n880,
         n881, n882, n883, n884, n885, n886, n887, n888, n889, n890, n891,
         n892, n893, n894, n895, n896, n897, n898, n899, n900, n901, n902,
         n903, n904, n905, n906, n907, n908, n909, n910, n911, n912, n913,
         n914, n915, n916, n917, n918, n919, n920, n921, n922, n923, n924,
         n925, n926, n927, n928, n929, n930, n931, n932, n933, n934, n935,
         n936, n937, n938, n939, n940, n941, n942, n943, n944, n945, n946,
         n947, n948, n949, n950, n951, n952, n953, n954, n955, n956, n957,
         n958, n959, n960, n961, n962, n963, n964, n965, n966, n967, n968,
         n969, n970, n971, n972, n973, n974, n975, n976, n977, n978, n979,
         n980, n981, n982, n983, n984, n985, n986, n987, n988, n989, n990,
         n991, n992, n993, n994, n995, n996, n997, n998, n999, n1000, n1001,
         n1002, n1003, n1004, n1005, n1006, n1007, n1008, n1009, n1010, n1011,
         n1012, n1013, n1014, n1015, n1016, n1017, n1018, n1019, n1020, n1021,
         n1022, n1023, n1024, n1025, n1026, n1027, n1028, n1029, n1030, n1031,
         n1032, n1033, n1034, n1035, n1036, n1037, n1038, n1039, n1040, n1041,
         n1042, n1043, n1044, n1045, n1046, n1047, n1048, n1049, n1050, n1051,
         n1052, n1053, n1054, n1055, n1056, n1057, n1058, n1059, n1060, n1061,
         n1062, n1063, n1064, n1065, n1066, n1067, n1068, n1069, n1070, n1071,
         n1072, n1073, n1074, n1075, n1076, n1077, n1078, n1079, n1080, n1081,
         n1082, n1083, n1084, n1085, n1086, n1087, n1088, n1089, n1090, n1091,
         n1092, n1093, n1094, n1095, n1096, n1097, n1098, n1099, n1100, n1101,
         n1102, n1103, n1104, n1105, n1106, n1107, n1108, n1109, n1110, n1111,
         n1112, n1113, n1114, n1115, n1116, n1117, n1118, n1119, n1120, n1121,
         n1122, n1123, n1124, n1125, n1126, n1127, n1128, n1129, n1130, n1131,
         n1132, n1133, n1134, n1135, n1136, n1137, n1138, n1139, n1140, n1141,
         n1142, n1143, n1144, n1145, n1146, n1147, n1148, n1149, n1150, n1151,
         n1152, n1153, n1154, n1155, n1156, n1157, n1158, n1159, n1160, n1161,
         n1162, n1163, n1164, n1165, n1166, n1167, n1168, n1169, n1170, n1171,
         n1172, n1173, n1174, n1175, n1176, n1177, n1178, n1179, n1180, n1181,
         n1182, n1183, n1184, n1185, n1186, n1187, n1188, n1189, n1190, n1191,
         n1192, n1193, n1194, n1195, n1196, n1197, n1198, n1199, n1200, n1201,
         n1202, n1203, n1204, n1205, n1206, n1207, n1208, n1209, n1210, n1211,
         n1212, n1213, n1214, n1215, n1216, n1217, n1218, n1219, n1220, n1221,
         n1222, n1223, n1224, n1225, n1226, n1227, n1228, n1229, n1230, n1231,
         n1232, n1233, n1234, n1235, n1236, n1237, n1238, n1239, n1240, n1241,
         n1242, n1243, n1244, n1245, n1246, n1247, n1248, n1249, n1250, n1251,
         n1252, n1253, n1254, n1255, n1256, n1257, n1258, n1259, n1260, n1261,
         n1262, n1263, n1264, n1265, n1266, n1267, n1268, n1269, n1270, n1271,
         n1272, n1273, n1274, n1275, n1276, n1277, n1278, n1279, n1280, n1281,
         n1282, n1283, n1284, n1285, n1286, n1287, n1288, n1289, n1290, n1291,
         n1292, n1293, n1294, n1295, n1296, n1297, n1298, n1299, n1300, n1301,
         n1302, n1303, n1304, n1305, n1306, n1307, n1308, n1309, n1310, n1311,
         n1312, n1313, n1314, n1315, n1316, n1317, n1318, n1319, n1320, n1321,
         n1322, n1323, n1324, n1325, n1326, n1327, n1328, n1329, n1330, n1331,
         n1332, n1333, n1334, n1335, n1336, n1337, n1338, n1339, n1340, n1341,
         n1342, n1343, n1344, n1345, n1346, n1347, n1348, n1349, n1350, n1351,
         n1352, n1353, n1354, n1355, n1356, n1357, n1358, n1359, n1360, n1361,
         n1362, n1363, n1364, n1365, n1366, n1367, n1368, n1369, n1370, n1371,
         n1372, n1373, n1374, n1375, n1376, n1377, n1378, n1379, n1380, n1381,
         n1382, n1383, n1384, n1385, n1386, n1387, n1388, n1391, n1392, n1393,
         n1394, n1395, n1404, n1411, n1412, n1413, n1414, n1415, n1416, n1417,
         n1418, n1419, n1420, n1421, n1422;
  wire   [7:0] mole_btns_db;
  wire   [7:0] mole_btns_db_d;
  wire   [7:0] rnd_out;
  wire   [2:0] state;
  wire   [2:0] us_selected_number;
  wire   [3:0] time_interval;
  wire   [2:0] ic_count;
  wire   [3:0] level;
  wire   [3:0] multiplier;
  wire   [15:0] score_reg;
  wire   [2:0] next_state;
  wire   [15:0] \db_start/shift_reg ;
  wire   [15:0] \db_mole1/shift_reg ;
  wire   [15:0] \db_mole2/shift_reg ;
  wire   [15:0] \db_mole3/shift_reg ;
  wire   [15:0] \db_mole4/shift_reg ;
  wire   [15:0] \db_mole5/shift_reg ;
  wire   [15:0] \db_mole6/shift_reg ;
  wire   [15:0] \db_mole7/shift_reg ;
  wire   [15:0] \db_mole8/shift_reg ;
  wire   [2:0] \u_us/potential_number ;
  wire   [7:0] \u_us/selected_mask ;
  wire   [14:0] \u_interval_cnt/div_cnt ;
  wire   [15:0] \u_score_disp/scan_cnt ;
  wire   [1:0] \u_score_disp/digit_idx ;
  wire   [15:0] \u_score_disp/rem1 ;
  wire   [15:1] \add_430/carry ;
  wire   [16:0] \r657/carry ;
  wire   [16:0] \r670/carry ;

  DFFRHQ \db_start/sync_ff1_reg  ( .D(start_btn), .CK(clk), .RN(rstn), .Q(
        \db_start/sync_ff1 ) );
  DFFRHQ \db_start/sync_ff2_reg  ( .D(\db_start/sync_ff1 ), .CK(clk), .RN(rstn), .Q(\db_start/sync_ff2 ) );
  DFFRHQ \db_start/shift_reg_reg[0]  ( .D(\db_start/sync_ff2 ), .CK(clk), .RN(
        rstn), .Q(\db_start/shift_reg [0]) );
  DFFRHQ \db_start/shift_reg_reg[1]  ( .D(\db_start/shift_reg [0]), .CK(clk), 
        .RN(rstn), .Q(\db_start/shift_reg [1]) );
  DFFRHQ \db_start/shift_reg_reg[2]  ( .D(\db_start/shift_reg [1]), .CK(clk), 
        .RN(rstn), .Q(\db_start/shift_reg [2]) );
  DFFRHQ \db_start/shift_reg_reg[3]  ( .D(\db_start/shift_reg [2]), .CK(clk), 
        .RN(rstn), .Q(\db_start/shift_reg [3]) );
  DFFRHQ \db_start/shift_reg_reg[4]  ( .D(\db_start/shift_reg [3]), .CK(clk), 
        .RN(rstn), .Q(\db_start/shift_reg [4]) );
  DFFRHQ \db_start/shift_reg_reg[5]  ( .D(\db_start/shift_reg [4]), .CK(clk), 
        .RN(rstn), .Q(\db_start/shift_reg [5]) );
  DFFRHQ \db_start/shift_reg_reg[6]  ( .D(\db_start/shift_reg [5]), .CK(clk), 
        .RN(rstn), .Q(\db_start/shift_reg [6]) );
  DFFRHQ \db_start/shift_reg_reg[7]  ( .D(\db_start/shift_reg [6]), .CK(clk), 
        .RN(rstn), .Q(\db_start/shift_reg [7]) );
  DFFRHQ \db_start/shift_reg_reg[8]  ( .D(\db_start/shift_reg [7]), .CK(clk), 
        .RN(rstn), .Q(\db_start/shift_reg [8]) );
  DFFRHQ \db_start/shift_reg_reg[9]  ( .D(\db_start/shift_reg [8]), .CK(clk), 
        .RN(rstn), .Q(\db_start/shift_reg [9]) );
  DFFRHQ \db_start/shift_reg_reg[10]  ( .D(\db_start/shift_reg [9]), .CK(clk), 
        .RN(rstn), .Q(\db_start/shift_reg [10]) );
  DFFRHQ \db_start/shift_reg_reg[11]  ( .D(\db_start/shift_reg [10]), .CK(clk), 
        .RN(rstn), .Q(\db_start/shift_reg [11]) );
  DFFRHQ \db_start/shift_reg_reg[12]  ( .D(\db_start/shift_reg [11]), .CK(clk), 
        .RN(rstn), .Q(\db_start/shift_reg [12]) );
  DFFRHQ \db_start/shift_reg_reg[13]  ( .D(\db_start/shift_reg [12]), .CK(clk), 
        .RN(rstn), .Q(\db_start/shift_reg [13]) );
  DFFRHQ \db_start/shift_reg_reg[14]  ( .D(\db_start/shift_reg [13]), .CK(clk), 
        .RN(rstn), .Q(\db_start/shift_reg [14]) );
  DFFRHQ \db_start/shift_reg_reg[15]  ( .D(\db_start/shift_reg [14]), .CK(clk), 
        .RN(rstn), .Q(\db_start/shift_reg [15]) );
  DFFRHQ \db_start/button_out_reg  ( .D(n771), .CK(clk), .RN(rstn), .Q(
        start_btn_db) );
  DFFRHQ start_btn_db_d_reg ( .D(start_btn_db), .CK(clk), .RN(rstn), .Q(
        start_btn_db_d) );
  DFFRHQ \db_mole1/sync_ff1_reg  ( .D(mole1_btn), .CK(clk), .RN(rstn), .Q(
        \db_mole1/sync_ff1 ) );
  DFFRHQ \db_mole1/sync_ff2_reg  ( .D(\db_mole1/sync_ff1 ), .CK(clk), .RN(rstn), .Q(\db_mole1/sync_ff2 ) );
  DFFRHQ \db_mole1/shift_reg_reg[0]  ( .D(\db_mole1/sync_ff2 ), .CK(clk), .RN(
        rstn), .Q(\db_mole1/shift_reg [0]) );
  DFFRHQ \db_mole1/shift_reg_reg[1]  ( .D(\db_mole1/shift_reg [0]), .CK(clk), 
        .RN(rstn), .Q(\db_mole1/shift_reg [1]) );
  DFFRHQ \db_mole1/shift_reg_reg[2]  ( .D(\db_mole1/shift_reg [1]), .CK(clk), 
        .RN(rstn), .Q(\db_mole1/shift_reg [2]) );
  DFFRHQ \db_mole1/shift_reg_reg[3]  ( .D(\db_mole1/shift_reg [2]), .CK(clk), 
        .RN(rstn), .Q(\db_mole1/shift_reg [3]) );
  DFFRHQ \db_mole1/shift_reg_reg[4]  ( .D(\db_mole1/shift_reg [3]), .CK(clk), 
        .RN(rstn), .Q(\db_mole1/shift_reg [4]) );
  DFFRHQ \db_mole1/shift_reg_reg[5]  ( .D(\db_mole1/shift_reg [4]), .CK(clk), 
        .RN(rstn), .Q(\db_mole1/shift_reg [5]) );
  DFFRHQ \db_mole1/shift_reg_reg[6]  ( .D(\db_mole1/shift_reg [5]), .CK(clk), 
        .RN(rstn), .Q(\db_mole1/shift_reg [6]) );
  DFFRHQ \db_mole1/shift_reg_reg[7]  ( .D(\db_mole1/shift_reg [6]), .CK(clk), 
        .RN(rstn), .Q(\db_mole1/shift_reg [7]) );
  DFFRHQ \db_mole1/shift_reg_reg[8]  ( .D(\db_mole1/shift_reg [7]), .CK(clk), 
        .RN(rstn), .Q(\db_mole1/shift_reg [8]) );
  DFFRHQ \db_mole1/shift_reg_reg[9]  ( .D(\db_mole1/shift_reg [8]), .CK(clk), 
        .RN(rstn), .Q(\db_mole1/shift_reg [9]) );
  DFFRHQ \db_mole1/shift_reg_reg[10]  ( .D(\db_mole1/shift_reg [9]), .CK(clk), 
        .RN(rstn), .Q(\db_mole1/shift_reg [10]) );
  DFFRHQ \db_mole1/shift_reg_reg[11]  ( .D(\db_mole1/shift_reg [10]), .CK(clk), 
        .RN(rstn), .Q(\db_mole1/shift_reg [11]) );
  DFFRHQ \db_mole1/shift_reg_reg[12]  ( .D(\db_mole1/shift_reg [11]), .CK(clk), 
        .RN(rstn), .Q(\db_mole1/shift_reg [12]) );
  DFFRHQ \db_mole1/shift_reg_reg[13]  ( .D(\db_mole1/shift_reg [12]), .CK(clk), 
        .RN(rstn), .Q(\db_mole1/shift_reg [13]) );
  DFFRHQ \db_mole1/shift_reg_reg[14]  ( .D(\db_mole1/shift_reg [13]), .CK(clk), 
        .RN(rstn), .Q(\db_mole1/shift_reg [14]) );
  DFFRHQ \db_mole1/shift_reg_reg[15]  ( .D(\db_mole1/shift_reg [14]), .CK(clk), 
        .RN(rstn), .Q(\db_mole1/shift_reg [15]) );
  DFFRHQ \db_mole1/button_out_reg  ( .D(n770), .CK(clk), .RN(rstn), .Q(
        mole_btns_db[0]) );
  DFFRHQ \mole_btns_db_d_reg[0]  ( .D(mole_btns_db[0]), .CK(clk), .RN(rstn), 
        .Q(mole_btns_db_d[0]) );
  DFFRHQ \db_mole2/sync_ff1_reg  ( .D(mole2_btn), .CK(clk), .RN(rstn), .Q(
        \db_mole2/sync_ff1 ) );
  DFFRHQ \db_mole2/sync_ff2_reg  ( .D(\db_mole2/sync_ff1 ), .CK(clk), .RN(rstn), .Q(\db_mole2/sync_ff2 ) );
  DFFRHQ \db_mole2/shift_reg_reg[0]  ( .D(\db_mole2/sync_ff2 ), .CK(clk), .RN(
        rstn), .Q(\db_mole2/shift_reg [0]) );
  DFFRHQ \db_mole2/shift_reg_reg[1]  ( .D(\db_mole2/shift_reg [0]), .CK(clk), 
        .RN(rstn), .Q(\db_mole2/shift_reg [1]) );
  DFFRHQ \db_mole2/shift_reg_reg[2]  ( .D(\db_mole2/shift_reg [1]), .CK(clk), 
        .RN(rstn), .Q(\db_mole2/shift_reg [2]) );
  DFFRHQ \db_mole2/shift_reg_reg[3]  ( .D(\db_mole2/shift_reg [2]), .CK(clk), 
        .RN(rstn), .Q(\db_mole2/shift_reg [3]) );
  DFFRHQ \db_mole2/shift_reg_reg[4]  ( .D(\db_mole2/shift_reg [3]), .CK(clk), 
        .RN(rstn), .Q(\db_mole2/shift_reg [4]) );
  DFFRHQ \db_mole2/shift_reg_reg[5]  ( .D(\db_mole2/shift_reg [4]), .CK(clk), 
        .RN(rstn), .Q(\db_mole2/shift_reg [5]) );
  DFFRHQ \db_mole2/shift_reg_reg[6]  ( .D(\db_mole2/shift_reg [5]), .CK(clk), 
        .RN(rstn), .Q(\db_mole2/shift_reg [6]) );
  DFFRHQ \db_mole2/shift_reg_reg[7]  ( .D(\db_mole2/shift_reg [6]), .CK(clk), 
        .RN(rstn), .Q(\db_mole2/shift_reg [7]) );
  DFFRHQ \db_mole2/shift_reg_reg[8]  ( .D(\db_mole2/shift_reg [7]), .CK(clk), 
        .RN(rstn), .Q(\db_mole2/shift_reg [8]) );
  DFFRHQ \db_mole2/shift_reg_reg[9]  ( .D(\db_mole2/shift_reg [8]), .CK(clk), 
        .RN(rstn), .Q(\db_mole2/shift_reg [9]) );
  DFFRHQ \db_mole2/shift_reg_reg[10]  ( .D(\db_mole2/shift_reg [9]), .CK(clk), 
        .RN(rstn), .Q(\db_mole2/shift_reg [10]) );
  DFFRHQ \db_mole2/shift_reg_reg[11]  ( .D(\db_mole2/shift_reg [10]), .CK(clk), 
        .RN(rstn), .Q(\db_mole2/shift_reg [11]) );
  DFFRHQ \db_mole2/shift_reg_reg[12]  ( .D(\db_mole2/shift_reg [11]), .CK(clk), 
        .RN(rstn), .Q(\db_mole2/shift_reg [12]) );
  DFFRHQ \db_mole2/shift_reg_reg[13]  ( .D(\db_mole2/shift_reg [12]), .CK(clk), 
        .RN(rstn), .Q(\db_mole2/shift_reg [13]) );
  DFFRHQ \db_mole2/shift_reg_reg[14]  ( .D(\db_mole2/shift_reg [13]), .CK(clk), 
        .RN(rstn), .Q(\db_mole2/shift_reg [14]) );
  DFFRHQ \db_mole2/shift_reg_reg[15]  ( .D(\db_mole2/shift_reg [14]), .CK(clk), 
        .RN(rstn), .Q(\db_mole2/shift_reg [15]) );
  DFFRHQ \db_mole2/button_out_reg  ( .D(n769), .CK(clk), .RN(rstn), .Q(
        mole_btns_db[1]) );
  DFFRHQ \mole_btns_db_d_reg[1]  ( .D(mole_btns_db[1]), .CK(clk), .RN(rstn), 
        .Q(mole_btns_db_d[1]) );
  DFFRHQ \db_mole3/sync_ff1_reg  ( .D(mole3_btn), .CK(clk), .RN(rstn), .Q(
        \db_mole3/sync_ff1 ) );
  DFFRHQ \db_mole3/sync_ff2_reg  ( .D(\db_mole3/sync_ff1 ), .CK(clk), .RN(rstn), .Q(\db_mole3/sync_ff2 ) );
  DFFRHQ \db_mole3/shift_reg_reg[0]  ( .D(\db_mole3/sync_ff2 ), .CK(clk), .RN(
        rstn), .Q(\db_mole3/shift_reg [0]) );
  DFFRHQ \db_mole3/shift_reg_reg[1]  ( .D(\db_mole3/shift_reg [0]), .CK(clk), 
        .RN(rstn), .Q(\db_mole3/shift_reg [1]) );
  DFFRHQ \db_mole3/shift_reg_reg[2]  ( .D(\db_mole3/shift_reg [1]), .CK(clk), 
        .RN(rstn), .Q(\db_mole3/shift_reg [2]) );
  DFFRHQ \db_mole3/shift_reg_reg[3]  ( .D(\db_mole3/shift_reg [2]), .CK(clk), 
        .RN(rstn), .Q(\db_mole3/shift_reg [3]) );
  DFFRHQ \db_mole3/shift_reg_reg[4]  ( .D(\db_mole3/shift_reg [3]), .CK(clk), 
        .RN(rstn), .Q(\db_mole3/shift_reg [4]) );
  DFFRHQ \db_mole3/shift_reg_reg[5]  ( .D(\db_mole3/shift_reg [4]), .CK(clk), 
        .RN(rstn), .Q(\db_mole3/shift_reg [5]) );
  DFFRHQ \db_mole3/shift_reg_reg[6]  ( .D(\db_mole3/shift_reg [5]), .CK(clk), 
        .RN(rstn), .Q(\db_mole3/shift_reg [6]) );
  DFFRHQ \db_mole3/shift_reg_reg[7]  ( .D(\db_mole3/shift_reg [6]), .CK(clk), 
        .RN(rstn), .Q(\db_mole3/shift_reg [7]) );
  DFFRHQ \db_mole3/shift_reg_reg[8]  ( .D(\db_mole3/shift_reg [7]), .CK(clk), 
        .RN(rstn), .Q(\db_mole3/shift_reg [8]) );
  DFFRHQ \db_mole3/shift_reg_reg[9]  ( .D(\db_mole3/shift_reg [8]), .CK(clk), 
        .RN(rstn), .Q(\db_mole3/shift_reg [9]) );
  DFFRHQ \db_mole3/shift_reg_reg[10]  ( .D(\db_mole3/shift_reg [9]), .CK(clk), 
        .RN(rstn), .Q(\db_mole3/shift_reg [10]) );
  DFFRHQ \db_mole3/shift_reg_reg[11]  ( .D(\db_mole3/shift_reg [10]), .CK(clk), 
        .RN(rstn), .Q(\db_mole3/shift_reg [11]) );
  DFFRHQ \db_mole3/shift_reg_reg[12]  ( .D(\db_mole3/shift_reg [11]), .CK(clk), 
        .RN(rstn), .Q(\db_mole3/shift_reg [12]) );
  DFFRHQ \db_mole3/shift_reg_reg[13]  ( .D(\db_mole3/shift_reg [12]), .CK(clk), 
        .RN(rstn), .Q(\db_mole3/shift_reg [13]) );
  DFFRHQ \db_mole3/shift_reg_reg[14]  ( .D(\db_mole3/shift_reg [13]), .CK(clk), 
        .RN(rstn), .Q(\db_mole3/shift_reg [14]) );
  DFFRHQ \db_mole3/shift_reg_reg[15]  ( .D(\db_mole3/shift_reg [14]), .CK(clk), 
        .RN(rstn), .Q(\db_mole3/shift_reg [15]) );
  DFFRHQ \db_mole3/button_out_reg  ( .D(n768), .CK(clk), .RN(rstn), .Q(
        mole_btns_db[2]) );
  DFFRHQ \mole_btns_db_d_reg[2]  ( .D(mole_btns_db[2]), .CK(clk), .RN(rstn), 
        .Q(mole_btns_db_d[2]) );
  DFFRHQ \db_mole4/sync_ff1_reg  ( .D(mole4_btn), .CK(clk), .RN(rstn), .Q(
        \db_mole4/sync_ff1 ) );
  DFFRHQ \db_mole4/sync_ff2_reg  ( .D(\db_mole4/sync_ff1 ), .CK(clk), .RN(rstn), .Q(\db_mole4/sync_ff2 ) );
  DFFRHQ \db_mole4/shift_reg_reg[0]  ( .D(\db_mole4/sync_ff2 ), .CK(clk), .RN(
        rstn), .Q(\db_mole4/shift_reg [0]) );
  DFFRHQ \db_mole4/shift_reg_reg[1]  ( .D(\db_mole4/shift_reg [0]), .CK(clk), 
        .RN(rstn), .Q(\db_mole4/shift_reg [1]) );
  DFFRHQ \db_mole4/shift_reg_reg[2]  ( .D(\db_mole4/shift_reg [1]), .CK(clk), 
        .RN(rstn), .Q(\db_mole4/shift_reg [2]) );
  DFFRHQ \db_mole4/shift_reg_reg[3]  ( .D(\db_mole4/shift_reg [2]), .CK(clk), 
        .RN(rstn), .Q(\db_mole4/shift_reg [3]) );
  DFFRHQ \db_mole4/shift_reg_reg[4]  ( .D(\db_mole4/shift_reg [3]), .CK(clk), 
        .RN(rstn), .Q(\db_mole4/shift_reg [4]) );
  DFFRHQ \db_mole4/shift_reg_reg[5]  ( .D(\db_mole4/shift_reg [4]), .CK(clk), 
        .RN(rstn), .Q(\db_mole4/shift_reg [5]) );
  DFFRHQ \db_mole4/shift_reg_reg[6]  ( .D(\db_mole4/shift_reg [5]), .CK(clk), 
        .RN(rstn), .Q(\db_mole4/shift_reg [6]) );
  DFFRHQ \db_mole4/shift_reg_reg[7]  ( .D(\db_mole4/shift_reg [6]), .CK(clk), 
        .RN(rstn), .Q(\db_mole4/shift_reg [7]) );
  DFFRHQ \db_mole4/shift_reg_reg[8]  ( .D(\db_mole4/shift_reg [7]), .CK(clk), 
        .RN(rstn), .Q(\db_mole4/shift_reg [8]) );
  DFFRHQ \db_mole4/shift_reg_reg[9]  ( .D(\db_mole4/shift_reg [8]), .CK(clk), 
        .RN(rstn), .Q(\db_mole4/shift_reg [9]) );
  DFFRHQ \db_mole4/shift_reg_reg[10]  ( .D(\db_mole4/shift_reg [9]), .CK(clk), 
        .RN(rstn), .Q(\db_mole4/shift_reg [10]) );
  DFFRHQ \db_mole4/shift_reg_reg[11]  ( .D(\db_mole4/shift_reg [10]), .CK(clk), 
        .RN(rstn), .Q(\db_mole4/shift_reg [11]) );
  DFFRHQ \db_mole4/shift_reg_reg[12]  ( .D(\db_mole4/shift_reg [11]), .CK(clk), 
        .RN(rstn), .Q(\db_mole4/shift_reg [12]) );
  DFFRHQ \db_mole4/shift_reg_reg[13]  ( .D(\db_mole4/shift_reg [12]), .CK(clk), 
        .RN(rstn), .Q(\db_mole4/shift_reg [13]) );
  DFFRHQ \db_mole4/shift_reg_reg[14]  ( .D(\db_mole4/shift_reg [13]), .CK(clk), 
        .RN(rstn), .Q(\db_mole4/shift_reg [14]) );
  DFFRHQ \db_mole4/shift_reg_reg[15]  ( .D(\db_mole4/shift_reg [14]), .CK(clk), 
        .RN(rstn), .Q(\db_mole4/shift_reg [15]) );
  DFFRHQ \db_mole4/button_out_reg  ( .D(n767), .CK(clk), .RN(rstn), .Q(
        mole_btns_db[3]) );
  DFFRHQ \mole_btns_db_d_reg[3]  ( .D(mole_btns_db[3]), .CK(clk), .RN(rstn), 
        .Q(mole_btns_db_d[3]) );
  DFFRHQ \db_mole5/sync_ff1_reg  ( .D(mole5_btn), .CK(clk), .RN(rstn), .Q(
        \db_mole5/sync_ff1 ) );
  DFFRHQ \db_mole5/sync_ff2_reg  ( .D(\db_mole5/sync_ff1 ), .CK(clk), .RN(rstn), .Q(\db_mole5/sync_ff2 ) );
  DFFRHQ \db_mole5/shift_reg_reg[0]  ( .D(\db_mole5/sync_ff2 ), .CK(clk), .RN(
        rstn), .Q(\db_mole5/shift_reg [0]) );
  DFFRHQ \db_mole5/shift_reg_reg[1]  ( .D(\db_mole5/shift_reg [0]), .CK(clk), 
        .RN(rstn), .Q(\db_mole5/shift_reg [1]) );
  DFFRHQ \db_mole5/shift_reg_reg[2]  ( .D(\db_mole5/shift_reg [1]), .CK(clk), 
        .RN(rstn), .Q(\db_mole5/shift_reg [2]) );
  DFFRHQ \db_mole5/shift_reg_reg[3]  ( .D(\db_mole5/shift_reg [2]), .CK(clk), 
        .RN(rstn), .Q(\db_mole5/shift_reg [3]) );
  DFFRHQ \db_mole5/shift_reg_reg[4]  ( .D(\db_mole5/shift_reg [3]), .CK(clk), 
        .RN(rstn), .Q(\db_mole5/shift_reg [4]) );
  DFFRHQ \db_mole5/shift_reg_reg[5]  ( .D(\db_mole5/shift_reg [4]), .CK(clk), 
        .RN(rstn), .Q(\db_mole5/shift_reg [5]) );
  DFFRHQ \db_mole5/shift_reg_reg[6]  ( .D(\db_mole5/shift_reg [5]), .CK(clk), 
        .RN(rstn), .Q(\db_mole5/shift_reg [6]) );
  DFFRHQ \db_mole5/shift_reg_reg[7]  ( .D(\db_mole5/shift_reg [6]), .CK(clk), 
        .RN(rstn), .Q(\db_mole5/shift_reg [7]) );
  DFFRHQ \db_mole5/shift_reg_reg[8]  ( .D(\db_mole5/shift_reg [7]), .CK(clk), 
        .RN(rstn), .Q(\db_mole5/shift_reg [8]) );
  DFFRHQ \db_mole5/shift_reg_reg[9]  ( .D(\db_mole5/shift_reg [8]), .CK(clk), 
        .RN(rstn), .Q(\db_mole5/shift_reg [9]) );
  DFFRHQ \db_mole5/shift_reg_reg[10]  ( .D(\db_mole5/shift_reg [9]), .CK(clk), 
        .RN(rstn), .Q(\db_mole5/shift_reg [10]) );
  DFFRHQ \db_mole5/shift_reg_reg[11]  ( .D(\db_mole5/shift_reg [10]), .CK(clk), 
        .RN(rstn), .Q(\db_mole5/shift_reg [11]) );
  DFFRHQ \db_mole5/shift_reg_reg[12]  ( .D(\db_mole5/shift_reg [11]), .CK(clk), 
        .RN(rstn), .Q(\db_mole5/shift_reg [12]) );
  DFFRHQ \db_mole5/shift_reg_reg[13]  ( .D(\db_mole5/shift_reg [12]), .CK(clk), 
        .RN(rstn), .Q(\db_mole5/shift_reg [13]) );
  DFFRHQ \db_mole5/shift_reg_reg[14]  ( .D(\db_mole5/shift_reg [13]), .CK(clk), 
        .RN(rstn), .Q(\db_mole5/shift_reg [14]) );
  DFFRHQ \db_mole5/shift_reg_reg[15]  ( .D(\db_mole5/shift_reg [14]), .CK(clk), 
        .RN(rstn), .Q(\db_mole5/shift_reg [15]) );
  DFFRHQ \db_mole5/button_out_reg  ( .D(n766), .CK(clk), .RN(rstn), .Q(
        mole_btns_db[4]) );
  DFFRHQ \mole_btns_db_d_reg[4]  ( .D(mole_btns_db[4]), .CK(clk), .RN(rstn), 
        .Q(mole_btns_db_d[4]) );
  DFFRHQ \db_mole6/sync_ff1_reg  ( .D(mole6_btn), .CK(clk), .RN(rstn), .Q(
        \db_mole6/sync_ff1 ) );
  DFFRHQ \db_mole6/sync_ff2_reg  ( .D(\db_mole6/sync_ff1 ), .CK(clk), .RN(rstn), .Q(\db_mole6/sync_ff2 ) );
  DFFRHQ \db_mole6/shift_reg_reg[0]  ( .D(\db_mole6/sync_ff2 ), .CK(clk), .RN(
        rstn), .Q(\db_mole6/shift_reg [0]) );
  DFFRHQ \db_mole6/shift_reg_reg[1]  ( .D(\db_mole6/shift_reg [0]), .CK(clk), 
        .RN(rstn), .Q(\db_mole6/shift_reg [1]) );
  DFFRHQ \db_mole6/shift_reg_reg[2]  ( .D(\db_mole6/shift_reg [1]), .CK(clk), 
        .RN(rstn), .Q(\db_mole6/shift_reg [2]) );
  DFFRHQ \db_mole6/shift_reg_reg[3]  ( .D(\db_mole6/shift_reg [2]), .CK(clk), 
        .RN(rstn), .Q(\db_mole6/shift_reg [3]) );
  DFFRHQ \db_mole6/shift_reg_reg[4]  ( .D(\db_mole6/shift_reg [3]), .CK(clk), 
        .RN(rstn), .Q(\db_mole6/shift_reg [4]) );
  DFFRHQ \db_mole6/shift_reg_reg[5]  ( .D(\db_mole6/shift_reg [4]), .CK(clk), 
        .RN(rstn), .Q(\db_mole6/shift_reg [5]) );
  DFFRHQ \db_mole6/shift_reg_reg[6]  ( .D(\db_mole6/shift_reg [5]), .CK(clk), 
        .RN(rstn), .Q(\db_mole6/shift_reg [6]) );
  DFFRHQ \db_mole6/shift_reg_reg[7]  ( .D(\db_mole6/shift_reg [6]), .CK(clk), 
        .RN(rstn), .Q(\db_mole6/shift_reg [7]) );
  DFFRHQ \db_mole6/shift_reg_reg[8]  ( .D(\db_mole6/shift_reg [7]), .CK(clk), 
        .RN(rstn), .Q(\db_mole6/shift_reg [8]) );
  DFFRHQ \db_mole6/shift_reg_reg[9]  ( .D(\db_mole6/shift_reg [8]), .CK(clk), 
        .RN(rstn), .Q(\db_mole6/shift_reg [9]) );
  DFFRHQ \db_mole6/shift_reg_reg[10]  ( .D(\db_mole6/shift_reg [9]), .CK(clk), 
        .RN(rstn), .Q(\db_mole6/shift_reg [10]) );
  DFFRHQ \db_mole6/shift_reg_reg[11]  ( .D(\db_mole6/shift_reg [10]), .CK(clk), 
        .RN(rstn), .Q(\db_mole6/shift_reg [11]) );
  DFFRHQ \db_mole6/shift_reg_reg[12]  ( .D(\db_mole6/shift_reg [11]), .CK(clk), 
        .RN(rstn), .Q(\db_mole6/shift_reg [12]) );
  DFFRHQ \db_mole6/shift_reg_reg[13]  ( .D(\db_mole6/shift_reg [12]), .CK(clk), 
        .RN(rstn), .Q(\db_mole6/shift_reg [13]) );
  DFFRHQ \db_mole6/shift_reg_reg[14]  ( .D(\db_mole6/shift_reg [13]), .CK(clk), 
        .RN(rstn), .Q(\db_mole6/shift_reg [14]) );
  DFFRHQ \db_mole6/shift_reg_reg[15]  ( .D(\db_mole6/shift_reg [14]), .CK(clk), 
        .RN(rstn), .Q(\db_mole6/shift_reg [15]) );
  DFFRHQ \db_mole6/button_out_reg  ( .D(n765), .CK(clk), .RN(rstn), .Q(
        mole_btns_db[5]) );
  DFFRHQ \mole_btns_db_d_reg[5]  ( .D(mole_btns_db[5]), .CK(clk), .RN(rstn), 
        .Q(mole_btns_db_d[5]) );
  DFFRHQ \db_mole7/sync_ff1_reg  ( .D(mole7_btn), .CK(clk), .RN(rstn), .Q(
        \db_mole7/sync_ff1 ) );
  DFFRHQ \db_mole7/sync_ff2_reg  ( .D(\db_mole7/sync_ff1 ), .CK(clk), .RN(rstn), .Q(\db_mole7/sync_ff2 ) );
  DFFRHQ \db_mole7/shift_reg_reg[0]  ( .D(\db_mole7/sync_ff2 ), .CK(clk), .RN(
        rstn), .Q(\db_mole7/shift_reg [0]) );
  DFFRHQ \db_mole7/shift_reg_reg[1]  ( .D(\db_mole7/shift_reg [0]), .CK(clk), 
        .RN(rstn), .Q(\db_mole7/shift_reg [1]) );
  DFFRHQ \db_mole7/shift_reg_reg[2]  ( .D(\db_mole7/shift_reg [1]), .CK(clk), 
        .RN(rstn), .Q(\db_mole7/shift_reg [2]) );
  DFFRHQ \db_mole7/shift_reg_reg[3]  ( .D(\db_mole7/shift_reg [2]), .CK(clk), 
        .RN(rstn), .Q(\db_mole7/shift_reg [3]) );
  DFFRHQ \db_mole7/shift_reg_reg[4]  ( .D(\db_mole7/shift_reg [3]), .CK(clk), 
        .RN(rstn), .Q(\db_mole7/shift_reg [4]) );
  DFFRHQ \db_mole7/shift_reg_reg[5]  ( .D(\db_mole7/shift_reg [4]), .CK(clk), 
        .RN(rstn), .Q(\db_mole7/shift_reg [5]) );
  DFFRHQ \db_mole7/shift_reg_reg[6]  ( .D(\db_mole7/shift_reg [5]), .CK(clk), 
        .RN(rstn), .Q(\db_mole7/shift_reg [6]) );
  DFFRHQ \db_mole7/shift_reg_reg[7]  ( .D(\db_mole7/shift_reg [6]), .CK(clk), 
        .RN(rstn), .Q(\db_mole7/shift_reg [7]) );
  DFFRHQ \db_mole7/shift_reg_reg[8]  ( .D(\db_mole7/shift_reg [7]), .CK(clk), 
        .RN(rstn), .Q(\db_mole7/shift_reg [8]) );
  DFFRHQ \db_mole7/shift_reg_reg[9]  ( .D(\db_mole7/shift_reg [8]), .CK(clk), 
        .RN(rstn), .Q(\db_mole7/shift_reg [9]) );
  DFFRHQ \db_mole7/shift_reg_reg[10]  ( .D(\db_mole7/shift_reg [9]), .CK(clk), 
        .RN(rstn), .Q(\db_mole7/shift_reg [10]) );
  DFFRHQ \db_mole7/shift_reg_reg[11]  ( .D(\db_mole7/shift_reg [10]), .CK(clk), 
        .RN(rstn), .Q(\db_mole7/shift_reg [11]) );
  DFFRHQ \db_mole7/shift_reg_reg[12]  ( .D(\db_mole7/shift_reg [11]), .CK(clk), 
        .RN(rstn), .Q(\db_mole7/shift_reg [12]) );
  DFFRHQ \db_mole7/shift_reg_reg[13]  ( .D(\db_mole7/shift_reg [12]), .CK(clk), 
        .RN(rstn), .Q(\db_mole7/shift_reg [13]) );
  DFFRHQ \db_mole7/shift_reg_reg[14]  ( .D(\db_mole7/shift_reg [13]), .CK(clk), 
        .RN(rstn), .Q(\db_mole7/shift_reg [14]) );
  DFFRHQ \db_mole7/shift_reg_reg[15]  ( .D(\db_mole7/shift_reg [14]), .CK(clk), 
        .RN(rstn), .Q(\db_mole7/shift_reg [15]) );
  DFFRHQ \db_mole7/button_out_reg  ( .D(n764), .CK(clk), .RN(rstn), .Q(
        mole_btns_db[6]) );
  DFFRHQ \mole_btns_db_d_reg[6]  ( .D(mole_btns_db[6]), .CK(clk), .RN(rstn), 
        .Q(mole_btns_db_d[6]) );
  DFFRHQ \db_mole8/sync_ff1_reg  ( .D(mole8_btn), .CK(clk), .RN(rstn), .Q(
        \db_mole8/sync_ff1 ) );
  DFFRHQ \db_mole8/sync_ff2_reg  ( .D(\db_mole8/sync_ff1 ), .CK(clk), .RN(rstn), .Q(\db_mole8/sync_ff2 ) );
  DFFRHQ \db_mole8/shift_reg_reg[0]  ( .D(\db_mole8/sync_ff2 ), .CK(clk), .RN(
        rstn), .Q(\db_mole8/shift_reg [0]) );
  DFFRHQ \db_mole8/shift_reg_reg[1]  ( .D(\db_mole8/shift_reg [0]), .CK(clk), 
        .RN(rstn), .Q(\db_mole8/shift_reg [1]) );
  DFFRHQ \db_mole8/shift_reg_reg[2]  ( .D(\db_mole8/shift_reg [1]), .CK(clk), 
        .RN(rstn), .Q(\db_mole8/shift_reg [2]) );
  DFFRHQ \db_mole8/shift_reg_reg[3]  ( .D(\db_mole8/shift_reg [2]), .CK(clk), 
        .RN(rstn), .Q(\db_mole8/shift_reg [3]) );
  DFFRHQ \db_mole8/shift_reg_reg[4]  ( .D(\db_mole8/shift_reg [3]), .CK(clk), 
        .RN(rstn), .Q(\db_mole8/shift_reg [4]) );
  DFFRHQ \db_mole8/shift_reg_reg[5]  ( .D(\db_mole8/shift_reg [4]), .CK(clk), 
        .RN(rstn), .Q(\db_mole8/shift_reg [5]) );
  DFFRHQ \db_mole8/shift_reg_reg[6]  ( .D(\db_mole8/shift_reg [5]), .CK(clk), 
        .RN(rstn), .Q(\db_mole8/shift_reg [6]) );
  DFFRHQ \db_mole8/shift_reg_reg[7]  ( .D(\db_mole8/shift_reg [6]), .CK(clk), 
        .RN(rstn), .Q(\db_mole8/shift_reg [7]) );
  DFFRHQ \db_mole8/shift_reg_reg[8]  ( .D(\db_mole8/shift_reg [7]), .CK(clk), 
        .RN(rstn), .Q(\db_mole8/shift_reg [8]) );
  DFFRHQ \db_mole8/shift_reg_reg[9]  ( .D(\db_mole8/shift_reg [8]), .CK(clk), 
        .RN(rstn), .Q(\db_mole8/shift_reg [9]) );
  DFFRHQ \db_mole8/shift_reg_reg[10]  ( .D(\db_mole8/shift_reg [9]), .CK(clk), 
        .RN(rstn), .Q(\db_mole8/shift_reg [10]) );
  DFFRHQ \db_mole8/shift_reg_reg[11]  ( .D(\db_mole8/shift_reg [10]), .CK(clk), 
        .RN(rstn), .Q(\db_mole8/shift_reg [11]) );
  DFFRHQ \db_mole8/shift_reg_reg[12]  ( .D(\db_mole8/shift_reg [11]), .CK(clk), 
        .RN(rstn), .Q(\db_mole8/shift_reg [12]) );
  DFFRHQ \db_mole8/shift_reg_reg[13]  ( .D(\db_mole8/shift_reg [12]), .CK(clk), 
        .RN(rstn), .Q(\db_mole8/shift_reg [13]) );
  DFFRHQ \db_mole8/shift_reg_reg[14]  ( .D(\db_mole8/shift_reg [13]), .CK(clk), 
        .RN(rstn), .Q(\db_mole8/shift_reg [14]) );
  DFFRHQ \db_mole8/shift_reg_reg[15]  ( .D(\db_mole8/shift_reg [14]), .CK(clk), 
        .RN(rstn), .Q(\db_mole8/shift_reg [15]) );
  DFFRHQ \db_mole8/button_out_reg  ( .D(n763), .CK(clk), .RN(rstn), .Q(
        mole_btns_db[7]) );
  DFFRHQ \mole_btns_db_d_reg[7]  ( .D(mole_btns_db[7]), .CK(clk), .RN(rstn), 
        .Q(mole_btns_db_d[7]) );
  DFFSHQ \u_prng/random_reg[7]  ( .D(rnd_out[6]), .CK(clk), .SN(rstn), .Q(
        rnd_out[7]) );
  DFFSHQ \u_prng/random_reg[0]  ( .D(\u_prng/feedback ), .CK(clk), .SN(rstn), 
        .Q(rnd_out[0]) );
  DFFSHQ \u_prng/random_reg[1]  ( .D(rnd_out[0]), .CK(clk), .SN(rstn), .Q(
        rnd_out[1]) );
  DFFRHQ \u_prng/random_reg[2]  ( .D(rnd_out[1]), .CK(clk), .RN(rstn), .Q(
        rnd_out[2]) );
  DFFSHQ \u_prng/random_reg[3]  ( .D(rnd_out[2]), .CK(clk), .SN(rstn), .Q(
        rnd_out[3]) );
  DFFRHQ \u_prng/random_reg[4]  ( .D(rnd_out[3]), .CK(clk), .RN(rstn), .Q(
        rnd_out[4]) );
  DFFSHQ \u_prng/random_reg[5]  ( .D(rnd_out[4]), .CK(clk), .SN(rstn), .Q(
        rnd_out[5]) );
  DFFRHQ \u_prng/random_reg[6]  ( .D(rnd_out[5]), .CK(clk), .RN(rstn), .Q(
        rnd_out[6]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[14]  ( .D(\u_interval_cnt/N83 ), .CK(clk), 
        .Q(\u_interval_cnt/div_cnt [14]) );
  DFFHQ \u_interval_cnt/count_reg[2]  ( .D(n724), .CK(clk), .Q(ic_count[2]) );
  DFFHQ \u_interval_cnt/timeout_reg  ( .D(\u_interval_cnt/N89 ), .CK(clk), .Q(
        ic_timeout) );
  DFFRHQ \state_reg[0]  ( .D(next_state[0]), .CK(clk), .RN(rstn), .Q(state[0])
         );
  DFFRHQ \state_reg[1]  ( .D(next_state[1]), .CK(clk), .RN(rstn), .Q(state[1])
         );
  DFFHQ \u_us/potential_number_reg[2]  ( .D(n752), .CK(clk), .Q(
        \u_us/potential_number [2]) );
  DFFHQ \u_us/potential_number_reg[1]  ( .D(n753), .CK(clk), .Q(
        \u_us/potential_number [1]) );
  DFFHQ \u_us/potential_number_reg[0]  ( .D(n754), .CK(clk), .Q(
        \u_us/potential_number [0]) );
  DFFRHQ \u_us/selected_number_reg[1]  ( .D(n749), .CK(clk), .RN(n1388), .Q(
        us_selected_number[1]) );
  DFFRHQ \u_us/selected_mask_reg[3]  ( .D(n675), .CK(clk), .RN(n1388), .Q(
        \u_us/selected_mask [3]) );
  DFFRHQ \u_us/selected_mask_reg[2]  ( .D(n674), .CK(clk), .RN(n1388), .Q(
        \u_us/selected_mask [2]) );
  DFFRHQ \u_us/selected_mask_reg[1]  ( .D(n673), .CK(clk), .RN(n1388), .Q(
        \u_us/selected_mask [1]) );
  DFFRHQ \u_us/selected_mask_reg[0]  ( .D(n672), .CK(clk), .RN(n1388), .Q(
        \u_us/selected_mask [0]) );
  DFFRHQ \u_us/selected_mask_reg[7]  ( .D(n1394), .CK(clk), .RN(n1388), .Q(
        \u_us/selected_mask [7]) );
  DFFRHQ \u_us/selected_mask_reg[6]  ( .D(n670), .CK(clk), .RN(n1388), .Q(
        \u_us/selected_mask [6]) );
  DFFRHQ \u_us/selected_mask_reg[5]  ( .D(n669), .CK(clk), .RN(n1388), .Q(
        \u_us/selected_mask [5]) );
  DFFRHQ \u_us/selected_mask_reg[4]  ( .D(n1395), .CK(clk), .RN(n1388), .Q(
        \u_us/selected_mask [4]) );
  DFFRHQ \state_reg[2]  ( .D(next_state[2]), .CK(clk), .RN(rstn), .Q(state[2])
         );
  DFFSHQ \time_interval_reg[1]  ( .D(n1392), .CK(clk), .SN(rstn), .Q(
        time_interval[1]) );
  DFFSHQ \time_interval_reg[2]  ( .D(n761), .CK(clk), .SN(rstn), .Q(
        time_interval[2]) );
  DFFSHQ \level_reg[0]  ( .D(n760), .CK(clk), .SN(rstn), .Q(level[0]) );
  DFFRHQ \level_reg[1]  ( .D(n759), .CK(clk), .RN(rstn), .Q(level[1]) );
  DFFSHQ \multiplier_reg[0]  ( .D(n757), .CK(clk), .SN(rstn), .Q(multiplier[0]) );
  DFFRHQ \multiplier_reg[1]  ( .D(n756), .CK(clk), .RN(rstn), .Q(multiplier[1]) );
  DFFRHQ \level_reg[2]  ( .D(n678), .CK(clk), .RN(rstn), .Q(level[2]) );
  DFFRHQ \level_reg[3]  ( .D(n758), .CK(clk), .RN(rstn), .Q(level[3]) );
  DFFRHQ \multiplier_reg[2]  ( .D(n679), .CK(clk), .RN(rstn), .Q(multiplier[2]) );
  DFFRHQ \multiplier_reg[3]  ( .D(n755), .CK(clk), .RN(rstn), .Q(multiplier[3]) );
  DFFRHQ \u_us/selected_number_reg[2]  ( .D(n1393), .CK(clk), .RN(n1388), .Q(
        us_selected_number[2]) );
  DFFRHQ \u_us/searching_reg  ( .D(n751), .CK(clk), .RN(n1388), .Q(
        \u_us/searching ) );
  DFFRHQ \u_us/done_reg  ( .D(n718), .CK(clk), .RN(n1388), .Q(us_done) );
  DFFHQ \u_interval_cnt/div_cnt_reg[0]  ( .D(\u_interval_cnt/N69 ), .CK(clk), 
        .Q(\u_interval_cnt/div_cnt [0]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[1]  ( .D(\u_interval_cnt/N70 ), .CK(clk), 
        .Q(\u_interval_cnt/div_cnt [1]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[2]  ( .D(\u_interval_cnt/N71 ), .CK(clk), 
        .Q(\u_interval_cnt/div_cnt [2]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[3]  ( .D(\u_interval_cnt/N72 ), .CK(clk), 
        .Q(\u_interval_cnt/div_cnt [3]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[4]  ( .D(\u_interval_cnt/N73 ), .CK(clk), 
        .Q(\u_interval_cnt/div_cnt [4]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[5]  ( .D(\u_interval_cnt/N74 ), .CK(clk), 
        .Q(\u_interval_cnt/div_cnt [5]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[6]  ( .D(\u_interval_cnt/N75 ), .CK(clk), 
        .Q(\u_interval_cnt/div_cnt [6]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[7]  ( .D(\u_interval_cnt/N76 ), .CK(clk), 
        .Q(\u_interval_cnt/div_cnt [7]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[8]  ( .D(\u_interval_cnt/N77 ), .CK(clk), 
        .Q(\u_interval_cnt/div_cnt [8]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[9]  ( .D(\u_interval_cnt/N78 ), .CK(clk), 
        .Q(\u_interval_cnt/div_cnt [9]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[10]  ( .D(\u_interval_cnt/N79 ), .CK(clk), 
        .Q(\u_interval_cnt/div_cnt [10]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[11]  ( .D(\u_interval_cnt/N80 ), .CK(clk), 
        .Q(\u_interval_cnt/div_cnt [11]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[12]  ( .D(\u_interval_cnt/N81 ), .CK(clk), 
        .Q(\u_interval_cnt/div_cnt [12]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[13]  ( .D(\u_interval_cnt/N82 ), .CK(clk), 
        .Q(\u_interval_cnt/div_cnt [13]) );
  DFFHQ \u_interval_cnt/count_reg[0]  ( .D(n723), .CK(clk), .Q(ic_count[0]) );
  DFFHQ \u_interval_cnt/count_reg[1]  ( .D(n1387), .CK(clk), .Q(ic_count[1])
         );
  DFFHQ \u_interval_cnt/done_reg  ( .D(n721), .CK(clk), .Q(
        \u_interval_cnt/done ) );
  DFFRHQ \u_us/selected_number_reg[0]  ( .D(n750), .CK(clk), .RN(n1388), .Q(
        us_selected_number[0]) );
  DFFRHQ \mole_pattern_reg[0]  ( .D(n747), .CK(clk), .RN(rstn), .Q(mole1_led)
         );
  DFFRHQ \mole_pattern_reg[1]  ( .D(n1391), .CK(clk), .RN(rstn), .Q(mole2_led)
         );
  DFFRHQ \mole_pattern_reg[2]  ( .D(n742), .CK(clk), .RN(rstn), .Q(mole3_led)
         );
  DFFRHQ \mole_pattern_reg[3]  ( .D(n743), .CK(clk), .RN(rstn), .Q(mole4_led)
         );
  DFFRHQ \mole_pattern_reg[4]  ( .D(n744), .CK(clk), .RN(rstn), .Q(mole5_led)
         );
  DFFRHQ \mole_pattern_reg[5]  ( .D(n677), .CK(clk), .RN(rstn), .Q(mole6_led)
         );
  DFFRHQ \mole_pattern_reg[6]  ( .D(n745), .CK(clk), .RN(rstn), .Q(mole7_led)
         );
  DFFRHQ \mole_pattern_reg[7]  ( .D(n746), .CK(clk), .RN(rstn), .Q(mole8_led)
         );
  DFFRHQ \score_reg_reg[15]  ( .D(n740), .CK(clk), .RN(rstn), .Q(score_reg[15]) );
  DFFRHQ \score_reg_reg[0]  ( .D(n739), .CK(clk), .RN(rstn), .Q(
        \u_score_disp/N186 ) );
  DFFRHQ \score_reg_reg[1]  ( .D(n738), .CK(clk), .RN(rstn), .Q(score_reg[1])
         );
  DFFRHQ \score_reg_reg[2]  ( .D(n737), .CK(clk), .RN(rstn), .Q(
        \u_score_disp/rem1 [2]) );
  DFFRHQ \score_reg_reg[3]  ( .D(n736), .CK(clk), .RN(rstn), .Q(score_reg[3])
         );
  DFFRHQ \score_reg_reg[4]  ( .D(n735), .CK(clk), .RN(rstn), .Q(score_reg[4])
         );
  DFFRHQ \score_reg_reg[5]  ( .D(n734), .CK(clk), .RN(rstn), .Q(score_reg[5])
         );
  DFFRHQ \score_reg_reg[6]  ( .D(n733), .CK(clk), .RN(rstn), .Q(score_reg[6])
         );
  DFFRHQ \score_reg_reg[7]  ( .D(n732), .CK(clk), .RN(rstn), .Q(score_reg[7])
         );
  DFFRHQ \score_reg_reg[8]  ( .D(n731), .CK(clk), .RN(rstn), .Q(score_reg[8])
         );
  DFFRHQ \score_reg_reg[9]  ( .D(n730), .CK(clk), .RN(rstn), .Q(score_reg[9])
         );
  DFFRHQ \score_reg_reg[10]  ( .D(n729), .CK(clk), .RN(rstn), .Q(score_reg[10]) );
  DFFRHQ \score_reg_reg[11]  ( .D(n728), .CK(clk), .RN(rstn), .Q(score_reg[11]) );
  DFFRHQ \score_reg_reg[12]  ( .D(n727), .CK(clk), .RN(rstn), .Q(score_reg[12]) );
  DFFRHQ \score_reg_reg[13]  ( .D(n726), .CK(clk), .RN(rstn), .Q(score_reg[13]) );
  DFFRHQ \score_reg_reg[14]  ( .D(n725), .CK(clk), .RN(rstn), .Q(score_reg[14]) );
  DFFHQ \u_score_disp/scan_cnt_reg[15]  ( .D(\u_score_disp/N663 ), .CK(clk), 
        .Q(\u_score_disp/scan_cnt [15]) );
  DFFHQ \u_score_disp/scan_cnt_reg[14]  ( .D(\u_score_disp/N662 ), .CK(clk), 
        .Q(\u_score_disp/scan_cnt [14]) );
  DFFHQ \u_score_disp/digit_idx_reg[0]  ( .D(n667), .CK(clk), .Q(
        \u_score_disp/digit_idx [0]) );
  DFFHQ \u_score_disp/digit_idx_reg[1]  ( .D(n666), .CK(clk), .Q(
        \u_score_disp/digit_idx [1]) );
  DFFHQ \u_score_disp/scan_cnt_reg[0]  ( .D(\u_score_disp/N648 ), .CK(clk), 
        .Q(\u_score_disp/scan_cnt [0]) );
  DFFHQ \u_score_disp/scan_cnt_reg[1]  ( .D(\u_score_disp/N649 ), .CK(clk), 
        .Q(\u_score_disp/scan_cnt [1]) );
  DFFHQ \u_score_disp/scan_cnt_reg[2]  ( .D(\u_score_disp/N650 ), .CK(clk), 
        .Q(\u_score_disp/scan_cnt [2]) );
  DFFHQ \u_score_disp/scan_cnt_reg[3]  ( .D(\u_score_disp/N651 ), .CK(clk), 
        .Q(\u_score_disp/scan_cnt [3]) );
  DFFHQ \u_score_disp/scan_cnt_reg[4]  ( .D(\u_score_disp/N652 ), .CK(clk), 
        .Q(\u_score_disp/scan_cnt [4]) );
  DFFHQ \u_score_disp/scan_cnt_reg[5]  ( .D(\u_score_disp/N653 ), .CK(clk), 
        .Q(\u_score_disp/scan_cnt [5]) );
  DFFHQ \u_score_disp/scan_cnt_reg[6]  ( .D(\u_score_disp/N654 ), .CK(clk), 
        .Q(\u_score_disp/scan_cnt [6]) );
  DFFHQ \u_score_disp/scan_cnt_reg[7]  ( .D(\u_score_disp/N655 ), .CK(clk), 
        .Q(\u_score_disp/scan_cnt [7]) );
  DFFHQ \u_score_disp/scan_cnt_reg[8]  ( .D(\u_score_disp/N656 ), .CK(clk), 
        .Q(\u_score_disp/scan_cnt [8]) );
  DFFHQ \u_score_disp/scan_cnt_reg[9]  ( .D(\u_score_disp/N657 ), .CK(clk), 
        .Q(\u_score_disp/scan_cnt [9]) );
  DFFHQ \u_score_disp/scan_cnt_reg[10]  ( .D(\u_score_disp/N658 ), .CK(clk), 
        .Q(\u_score_disp/scan_cnt [10]) );
  DFFHQ \u_score_disp/scan_cnt_reg[11]  ( .D(\u_score_disp/N659 ), .CK(clk), 
        .Q(\u_score_disp/scan_cnt [11]) );
  DFFHQ \u_score_disp/scan_cnt_reg[12]  ( .D(\u_score_disp/N660 ), .CK(clk), 
        .Q(\u_score_disp/scan_cnt [12]) );
  DFFHQ \u_score_disp/scan_cnt_reg[13]  ( .D(\u_score_disp/N661 ), .CK(clk), 
        .Q(\u_score_disp/scan_cnt [13]) );
  ADDF \add_430/U1_1  ( .A(score_reg[1]), .B(multiplier[1]), .CI(n819), .CO(
        \add_430/carry [2]), .S(N113) );
  ADDF \add_430/U1_2  ( .A(\u_score_disp/rem1 [2]), .B(multiplier[2]), .CI(
        \add_430/carry [2]), .CO(\add_430/carry [3]), .S(N114) );
  ADDF \add_430/U1_3  ( .A(score_reg[3]), .B(multiplier[3]), .CI(
        \add_430/carry [3]), .CO(\add_430/carry [4]), .S(N115) );
  ADDF \r657/U2_3  ( .A(\u_score_disp/rem1 [3]), .B(n1411), .CI(
        \r657/carry [3]), .CO(\r657/carry [4]), .S(\u_score_disp/N365 ) );
  ADDF \r657/U2_4  ( .A(\r657/A[4] ), .B(n373), .CI(\r657/carry [4]), .CO(
        \r657/carry [5]), .S(\u_score_disp/N366 ) );
  ADDF \r657/U2_5  ( .A(\r657/A[5] ), .B(n1415), .CI(\r657/carry [5]), .CO(
        \r657/carry [6]), .S(\u_score_disp/N367 ) );
  ADDF \r657/U2_6  ( .A(\r657/A[6] ), .B(n1412), .CI(\r657/carry [6]), .CO(
        \r657/carry [7]), .S(\u_score_disp/N368 ) );
  ADDF \r657/U2_7  ( .A(\r657/A[7] ), .B(n1417), .CI(\r657/carry [7]), .CO(
        \r657/carry [8]), .S(\u_score_disp/N369 ) );
  ADDF \r657/U2_8  ( .A(\r657/A[8] ), .B(n1416), .CI(\r657/carry [8]), .CO(
        \r657/carry [9]), .S(\u_score_disp/N370 ) );
  ADDF \r657/U2_9  ( .A(\r657/A[9] ), .B(n1413), .CI(\r657/carry [9]), .CO(
        \r657/carry [10]), .S(\u_score_disp/N371 ) );
  ADDF \r670/U2_4  ( .A(score_reg[4]), .B(n1421), .CI(\r670/carry [4]), .CO(
        \r670/carry [5]), .S(\u_score_disp/N190 ) );
  ADDF \r670/U2_5  ( .A(score_reg[5]), .B(n396), .CI(\r670/carry [5]), .CO(
        \r670/carry [6]), .S(\u_score_disp/N191 ) );
  ADDF \r670/U2_6  ( .A(score_reg[6]), .B(n636), .CI(\r670/carry [6]), .CO(
        \r670/carry [7]), .S(\u_score_disp/N192 ) );
  ADDF \r670/U2_7  ( .A(score_reg[7]), .B(n1419), .CI(\r670/carry [7]), .CO(
        \r670/carry [8]), .S(\u_score_disp/N193 ) );
  ADDF \r670/U2_10  ( .A(score_reg[10]), .B(n1420), .CI(n818), .CO(
        \r670/carry [11]), .S(\u_score_disp/N196 ) );
  ADDF \r670/U2_11  ( .A(score_reg[11]), .B(n1418), .CI(\r670/carry [11]), 
        .CO(\r670/carry [12]), .S(\u_score_disp/N197 ) );
  ADDF \r670/U2_12  ( .A(score_reg[12]), .B(n394), .CI(\r670/carry [12]), .CO(
        \r670/carry [13]), .S(\u_score_disp/N198 ) );
  ADDF \r670/U2_13  ( .A(score_reg[13]), .B(n1422), .CI(\r670/carry [13]), 
        .CO(\r670/carry [14]), .S(\u_score_disp/N199 ) );
  AND2 U733 ( .A(score_reg[4]), .B(\add_430/carry [4]), .Y(n773) );
  AND2 U734 ( .A(score_reg[5]), .B(n773), .Y(n774) );
  AND2 U735 ( .A(score_reg[6]), .B(n774), .Y(n775) );
  AND2 U736 ( .A(score_reg[7]), .B(n775), .Y(n776) );
  AND2 U737 ( .A(score_reg[8]), .B(n776), .Y(n777) );
  AND2 U738 ( .A(score_reg[9]), .B(n777), .Y(n778) );
  AND2 U739 ( .A(score_reg[10]), .B(n778), .Y(n779) );
  AND2 U740 ( .A(score_reg[11]), .B(n779), .Y(n780) );
  AND2 U741 ( .A(score_reg[12]), .B(n780), .Y(n781) );
  AND2 U742 ( .A(score_reg[13]), .B(n781), .Y(n782) );
  AND2 U743 ( .A(\u_score_disp/scan_cnt [1]), .B(\u_score_disp/scan_cnt [0]), 
        .Y(n783) );
  AND2 U744 ( .A(\u_score_disp/scan_cnt [2]), .B(n783), .Y(n784) );
  AND2 U745 ( .A(\u_score_disp/scan_cnt [3]), .B(n784), .Y(n785) );
  AND2 U746 ( .A(\u_score_disp/scan_cnt [4]), .B(n785), .Y(n786) );
  AND2 U747 ( .A(\u_score_disp/scan_cnt [5]), .B(n786), .Y(n787) );
  AND2 U748 ( .A(\u_score_disp/scan_cnt [6]), .B(n787), .Y(n788) );
  AND2 U749 ( .A(\u_score_disp/scan_cnt [7]), .B(n788), .Y(n789) );
  AND2 U750 ( .A(\u_score_disp/scan_cnt [8]), .B(n789), .Y(n790) );
  AND2 U751 ( .A(\u_score_disp/scan_cnt [9]), .B(n790), .Y(n791) );
  AND2 U752 ( .A(\u_score_disp/scan_cnt [10]), .B(n791), .Y(n792) );
  AND2 U753 ( .A(\u_score_disp/scan_cnt [11]), .B(n792), .Y(n793) );
  AND2 U754 ( .A(\u_score_disp/scan_cnt [12]), .B(n793), .Y(n794) );
  AND2 U755 ( .A(\u_score_disp/scan_cnt [13]), .B(n794), .Y(n795) );
  AND2 U756 ( .A(\r670/carry [8]), .B(score_reg[8]), .Y(n796) );
  AND2 U757 ( .A(\u_interval_cnt/div_cnt [1]), .B(\u_interval_cnt/div_cnt [0]), 
        .Y(n797) );
  AND2 U758 ( .A(\u_interval_cnt/div_cnt [2]), .B(n797), .Y(n798) );
  AND2 U759 ( .A(\u_interval_cnt/div_cnt [3]), .B(n798), .Y(n799) );
  AND2 U760 ( .A(\u_interval_cnt/div_cnt [4]), .B(n799), .Y(n800) );
  AND2 U761 ( .A(\u_interval_cnt/div_cnt [5]), .B(n800), .Y(n801) );
  AND2 U762 ( .A(\u_interval_cnt/div_cnt [6]), .B(n801), .Y(n802) );
  AND2 U763 ( .A(\u_interval_cnt/div_cnt [7]), .B(n802), .Y(n803) );
  AND2 U764 ( .A(\u_interval_cnt/div_cnt [8]), .B(n803), .Y(n804) );
  AND2 U765 ( .A(\u_interval_cnt/div_cnt [9]), .B(n804), .Y(n805) );
  AND2 U766 ( .A(\u_interval_cnt/div_cnt [10]), .B(n805), .Y(n806) );
  AND2 U767 ( .A(\u_interval_cnt/div_cnt [11]), .B(n806), .Y(n807) );
  AND2 U768 ( .A(\u_interval_cnt/div_cnt [12]), .B(n807), .Y(n808) );
  AND2 U769 ( .A(us_selected_number[1]), .B(us_selected_number[0]), .Y(n809)
         );
  AND2 U770 ( .A(us_selected_number[1]), .B(n1404), .Y(n810) );
  AND2 U771 ( .A(score_reg[14]), .B(n782), .Y(n811) );
  AND2 U772 ( .A(\u_score_disp/scan_cnt [14]), .B(n795), .Y(n812) );
  AND2 U773 ( .A(\u_interval_cnt/div_cnt [13]), .B(n808), .Y(n813) );
  AND2 U774 ( .A(us_selected_number[2]), .B(n809), .Y(n814) );
  AND2 U775 ( .A(us_selected_number[2]), .B(n810), .Y(n815) );
  AND2 U776 ( .A(us_selected_number[2]), .B(\sll_307/ML_int[2][0] ), .Y(n816)
         );
  AND2 U777 ( .A(us_selected_number[2]), .B(\sll_307/ML_int[2][1] ), .Y(n817)
         );
  AND2 U778 ( .A(n796), .B(score_reg[9]), .Y(n818) );
  AND2 U779 ( .A(multiplier[0]), .B(\u_score_disp/N186 ), .Y(n819) );
  INV U780 ( .A(n914), .Y(n820) );
  INV U781 ( .A(n820), .Y(n821) );
  INV U782 ( .A(n1292), .Y(n822) );
  INV U783 ( .A(n822), .Y(n823) );
  INV U784 ( .A(n1297), .Y(n824) );
  INV U785 ( .A(n824), .Y(n825) );
  INV U786 ( .A(n878), .Y(n826) );
  BUF U787 ( .I(n1206), .O(n827) );
  INV U788 ( .A(n888), .Y(n828) );
  INV U789 ( .A(n1083), .Y(n829) );
  BUF U790 ( .I(n1011), .O(n830) );
  BUF U791 ( .I(n1233), .O(n831) );
  BUF U792 ( .I(n995), .O(n832) );
  BUF U793 ( .I(n1010), .O(n833) );
  INV U794 ( .A(n926), .Y(n834) );
  INV U795 ( .A(n877), .Y(n835) );
  INV U796 ( .A(n1235), .Y(n836) );
  BUF U797 ( .I(n1324), .O(n837) );
  NAND2 U798 ( .A(n838), .B(n839), .Y(\r657/carry [11]) );
  XNOR2 U799 ( .A(\r657/A[10] ), .B(\r657/carry [10]), .Y(\u_score_disp/N372 )
         );
  INV U800 ( .A(\r657/A[10] ), .Y(n838) );
  INV U801 ( .A(\r657/carry [10]), .Y(n839) );
  NAND2 U802 ( .A(n840), .B(n841), .Y(\r657/carry [12]) );
  XNOR2 U803 ( .A(\r657/A[11] ), .B(\r657/carry [11]), .Y(\u_score_disp/N373 )
         );
  INV U804 ( .A(\r657/A[11] ), .Y(n840) );
  INV U805 ( .A(\r657/carry [11]), .Y(n841) );
  NAND2 U806 ( .A(n842), .B(n843), .Y(\r657/carry [13]) );
  XNOR2 U807 ( .A(\r657/A[12] ), .B(\r657/carry [12]), .Y(\u_score_disp/N374 )
         );
  INV U808 ( .A(\r657/A[12] ), .Y(n842) );
  INV U809 ( .A(\r657/carry [12]), .Y(n843) );
  NAND2 U810 ( .A(n844), .B(n845), .Y(\r657/carry [14]) );
  XNOR2 U811 ( .A(\r657/A[13] ), .B(\r657/carry [13]), .Y(\u_score_disp/N375 )
         );
  INV U812 ( .A(\r657/A[13] ), .Y(n844) );
  INV U813 ( .A(\r657/carry [13]), .Y(n845) );
  NAND2 U814 ( .A(n846), .B(n847), .Y(\r657/carry [15]) );
  XNOR2 U815 ( .A(\r657/A[14] ), .B(\r657/carry [14]), .Y(\u_score_disp/N376 )
         );
  INV U816 ( .A(\r657/A[14] ), .Y(n846) );
  INV U817 ( .A(\r657/carry [14]), .Y(n847) );
  XNOR2 U818 ( .A(\r657/A[15] ), .B(\r657/carry [15]), .Y(\u_score_disp/N377 )
         );
  NAND2 U819 ( .A(n1247), .B(n848), .Y(\r670/carry [15]) );
  XNOR2 U820 ( .A(score_reg[14]), .B(\r670/carry [14]), .Y(\u_score_disp/N200 ) );
  INV U821 ( .A(\r670/carry [14]), .Y(n848) );
  XNOR2 U822 ( .A(score_reg[15]), .B(\r670/carry [15]), .Y(\u_score_disp/N201 ) );
  NAND2 U823 ( .A(n849), .B(n1236), .Y(\r670/carry [4]) );
  XNOR2 U824 ( .A(n404), .B(score_reg[3]), .Y(\u_score_disp/N189 ) );
  INV U825 ( .A(n404), .Y(n849) );
  NAND2 U826 ( .A(n850), .B(n851), .Y(\r657/carry [3]) );
  XNOR2 U827 ( .A(n1414), .B(\u_score_disp/rem1 [2]), .Y(\u_score_disp/N364 )
         );
  INV U828 ( .A(n1414), .Y(n850) );
  INV U829 ( .A(\u_score_disp/rem1 [2]), .Y(n851) );
  XOR2 U830 ( .A(multiplier[0]), .B(\u_score_disp/N186 ), .Y(N112) );
  XOR2 U831 ( .A(score_reg[4]), .B(\add_430/carry [4]), .Y(N116) );
  XOR2 U832 ( .A(score_reg[5]), .B(n773), .Y(N117) );
  XOR2 U833 ( .A(score_reg[6]), .B(n774), .Y(N118) );
  XOR2 U834 ( .A(score_reg[7]), .B(n775), .Y(N119) );
  XOR2 U835 ( .A(score_reg[8]), .B(n776), .Y(N120) );
  XOR2 U836 ( .A(score_reg[9]), .B(n777), .Y(N121) );
  XOR2 U837 ( .A(score_reg[10]), .B(n778), .Y(N122) );
  XOR2 U838 ( .A(score_reg[11]), .B(n779), .Y(N123) );
  XOR2 U839 ( .A(score_reg[12]), .B(n780), .Y(N124) );
  XOR2 U840 ( .A(score_reg[13]), .B(n781), .Y(N125) );
  XOR2 U841 ( .A(score_reg[14]), .B(n782), .Y(N126) );
  XOR2 U842 ( .A(score_reg[15]), .B(n811), .Y(N127) );
  XOR2 U843 ( .A(\u_score_disp/scan_cnt [1]), .B(\u_score_disp/scan_cnt [0]), 
        .Y(\u_score_disp/N633 ) );
  XOR2 U844 ( .A(\u_score_disp/scan_cnt [2]), .B(n783), .Y(\u_score_disp/N634 ) );
  XOR2 U845 ( .A(\u_score_disp/scan_cnt [3]), .B(n784), .Y(\u_score_disp/N635 ) );
  XOR2 U846 ( .A(\u_score_disp/scan_cnt [4]), .B(n785), .Y(\u_score_disp/N636 ) );
  XOR2 U847 ( .A(\u_score_disp/scan_cnt [5]), .B(n786), .Y(\u_score_disp/N637 ) );
  XOR2 U848 ( .A(\u_score_disp/scan_cnt [6]), .B(n787), .Y(\u_score_disp/N638 ) );
  XOR2 U849 ( .A(\u_score_disp/scan_cnt [7]), .B(n788), .Y(\u_score_disp/N639 ) );
  XOR2 U850 ( .A(\u_score_disp/scan_cnt [8]), .B(n789), .Y(\u_score_disp/N640 ) );
  XOR2 U851 ( .A(\u_score_disp/scan_cnt [9]), .B(n790), .Y(\u_score_disp/N641 ) );
  XOR2 U852 ( .A(\u_score_disp/scan_cnt [10]), .B(n791), .Y(
        \u_score_disp/N642 ) );
  XOR2 U853 ( .A(\u_score_disp/scan_cnt [11]), .B(n792), .Y(
        \u_score_disp/N643 ) );
  XOR2 U854 ( .A(\u_score_disp/scan_cnt [12]), .B(n793), .Y(
        \u_score_disp/N644 ) );
  XOR2 U855 ( .A(\u_score_disp/scan_cnt [13]), .B(n794), .Y(
        \u_score_disp/N645 ) );
  XOR2 U856 ( .A(\u_score_disp/scan_cnt [14]), .B(n795), .Y(
        \u_score_disp/N646 ) );
  XOR2 U857 ( .A(\u_score_disp/scan_cnt [15]), .B(n812), .Y(
        \u_score_disp/N647 ) );
  XOR2 U858 ( .A(score_reg[8]), .B(\r670/carry [8]), .Y(\u_score_disp/N194 )
         );
  XOR2 U859 ( .A(score_reg[9]), .B(n796), .Y(\u_score_disp/N195 ) );
  XOR2 U860 ( .A(\u_interval_cnt/div_cnt [1]), .B(\u_interval_cnt/div_cnt [0]), 
        .Y(\u_interval_cnt/N16 ) );
  XOR2 U861 ( .A(\u_interval_cnt/div_cnt [2]), .B(n797), .Y(
        \u_interval_cnt/N17 ) );
  XOR2 U862 ( .A(\u_interval_cnt/div_cnt [3]), .B(n798), .Y(
        \u_interval_cnt/N18 ) );
  XOR2 U863 ( .A(\u_interval_cnt/div_cnt [4]), .B(n799), .Y(
        \u_interval_cnt/N19 ) );
  XOR2 U864 ( .A(\u_interval_cnt/div_cnt [5]), .B(n800), .Y(
        \u_interval_cnt/N20 ) );
  XOR2 U865 ( .A(\u_interval_cnt/div_cnt [6]), .B(n801), .Y(
        \u_interval_cnt/N21 ) );
  XOR2 U866 ( .A(\u_interval_cnt/div_cnt [7]), .B(n802), .Y(
        \u_interval_cnt/N22 ) );
  XOR2 U867 ( .A(\u_interval_cnt/div_cnt [8]), .B(n803), .Y(
        \u_interval_cnt/N23 ) );
  XOR2 U868 ( .A(\u_interval_cnt/div_cnt [9]), .B(n804), .Y(
        \u_interval_cnt/N24 ) );
  XOR2 U869 ( .A(\u_interval_cnt/div_cnt [10]), .B(n805), .Y(
        \u_interval_cnt/N25 ) );
  XOR2 U870 ( .A(\u_interval_cnt/div_cnt [11]), .B(n806), .Y(
        \u_interval_cnt/N26 ) );
  XOR2 U871 ( .A(\u_interval_cnt/div_cnt [12]), .B(n807), .Y(
        \u_interval_cnt/N27 ) );
  XOR2 U872 ( .A(\u_interval_cnt/div_cnt [13]), .B(n808), .Y(
        \u_interval_cnt/N28 ) );
  XOR2 U873 ( .A(\u_interval_cnt/div_cnt [14]), .B(n813), .Y(
        \u_interval_cnt/N29 ) );
  NOR2B U874 ( .AN(\u_score_disp/N647 ), .B(n852), .Y(\u_score_disp/N663 ) );
  NOR2B U875 ( .AN(\u_score_disp/N646 ), .B(n852), .Y(\u_score_disp/N662 ) );
  NOR2B U876 ( .AN(\u_score_disp/N645 ), .B(n852), .Y(\u_score_disp/N661 ) );
  NOR2B U877 ( .AN(\u_score_disp/N644 ), .B(n852), .Y(\u_score_disp/N660 ) );
  NOR2B U878 ( .AN(\u_score_disp/N643 ), .B(n852), .Y(\u_score_disp/N659 ) );
  NOR2B U879 ( .AN(\u_score_disp/N642 ), .B(n852), .Y(\u_score_disp/N658 ) );
  NOR2B U880 ( .AN(\u_score_disp/N641 ), .B(n852), .Y(\u_score_disp/N657 ) );
  NOR2B U881 ( .AN(\u_score_disp/N640 ), .B(n852), .Y(\u_score_disp/N656 ) );
  NOR2B U882 ( .AN(\u_score_disp/N639 ), .B(n852), .Y(\u_score_disp/N655 ) );
  NOR2B U883 ( .AN(\u_score_disp/N638 ), .B(n852), .Y(\u_score_disp/N654 ) );
  NOR2B U884 ( .AN(\u_score_disp/N637 ), .B(n852), .Y(\u_score_disp/N653 ) );
  NOR2B U885 ( .AN(\u_score_disp/N636 ), .B(n852), .Y(\u_score_disp/N652 ) );
  NOR2B U886 ( .AN(\u_score_disp/N635 ), .B(n852), .Y(\u_score_disp/N651 ) );
  NOR2B U887 ( .AN(\u_score_disp/N634 ), .B(n852), .Y(\u_score_disp/N650 ) );
  NOR2B U888 ( .AN(\u_score_disp/N633 ), .B(n852), .Y(\u_score_disp/N649 ) );
  NOR2 U889 ( .A(n852), .B(\u_score_disp/scan_cnt [0]), .Y(\u_score_disp/N648 ) );
  ADDF U890 ( .A(rnd_out[4]), .B(rnd_out[3]), .CI(n853), .S(\u_prng/feedback )
         );
  XOR2 U891 ( .A(rnd_out[7]), .B(rnd_out[5]), .Y(n853) );
  NOR2B U892 ( .AN(n854), .B(\u_interval_cnt/done ), .Y(\u_interval_cnt/N89 )
         );
  NOR2B U893 ( .AN(\u_interval_cnt/N29 ), .B(n855), .Y(\u_interval_cnt/N83 )
         );
  NOR2B U894 ( .AN(\u_interval_cnt/N28 ), .B(n855), .Y(\u_interval_cnt/N82 )
         );
  NOR2B U895 ( .AN(\u_interval_cnt/N27 ), .B(n855), .Y(\u_interval_cnt/N81 )
         );
  NOR2B U896 ( .AN(\u_interval_cnt/N26 ), .B(n855), .Y(\u_interval_cnt/N80 )
         );
  NOR2B U897 ( .AN(\u_interval_cnt/N25 ), .B(n855), .Y(\u_interval_cnt/N79 )
         );
  NOR2B U898 ( .AN(\u_interval_cnt/N24 ), .B(n855), .Y(\u_interval_cnt/N78 )
         );
  NOR2B U899 ( .AN(\u_interval_cnt/N23 ), .B(n855), .Y(\u_interval_cnt/N77 )
         );
  NOR2B U900 ( .AN(\u_interval_cnt/N22 ), .B(n855), .Y(\u_interval_cnt/N76 )
         );
  NOR2B U901 ( .AN(\u_interval_cnt/N21 ), .B(n855), .Y(\u_interval_cnt/N75 )
         );
  NOR2B U902 ( .AN(\u_interval_cnt/N20 ), .B(n855), .Y(\u_interval_cnt/N74 )
         );
  NOR2B U903 ( .AN(\u_interval_cnt/N19 ), .B(n855), .Y(\u_interval_cnt/N73 )
         );
  NOR2B U904 ( .AN(\u_interval_cnt/N18 ), .B(n855), .Y(\u_interval_cnt/N72 )
         );
  NOR2B U905 ( .AN(\u_interval_cnt/N17 ), .B(n855), .Y(\u_interval_cnt/N71 )
         );
  NOR2B U906 ( .AN(\u_interval_cnt/N16 ), .B(n855), .Y(\u_interval_cnt/N70 )
         );
  NOR2 U907 ( .A(n855), .B(\u_interval_cnt/div_cnt [0]), .Y(
        \u_interval_cnt/N69 ) );
  OR2 U908 ( .A(n856), .B(n820), .Y(n855) );
  OR2 U909 ( .A(n857), .B(n858), .Y(timer_G) );
  OR2 U910 ( .A(n859), .B(n860), .Y(timer_E) );
  NAND2B U911 ( .AN(n861), .B(n862), .Y(timer_B) );
  OR2 U912 ( .A(ic_count[1]), .B(timer_D), .Y(timer_A) );
  OR2 U913 ( .A(n858), .B(n860), .Y(timer_D) );
  OAI2BB1 U914 ( .A0N(n861), .A1N(ic_count[1]), .B0(n863), .Y(n858) );
  INV U915 ( .A(n864), .Y(score_B) );
  NOR4BB U916 ( .AN(n865), .BN(n866), .C(n867), .D(n868), .Y(n864) );
  OAI21 U917 ( .A0(n869), .A1(n870), .B0(n871), .Y(next_state[2]) );
  AOI32 U918 ( .A0(n872), .A1(n873), .A2(n874), .B0(n875), .B1(n876), .Y(n871)
         );
  OAI21 U919 ( .A0(time_interval[2]), .A1(n877), .B0(n878), .Y(n875) );
  INV U920 ( .A(n879), .Y(n873) );
  OAI21 U921 ( .A0(n880), .A1(n881), .B0(n870), .Y(next_state[1]) );
  NOR2 U922 ( .A(n882), .B(n883), .Y(n881) );
  OAI221 U923 ( .A0(n870), .A1(n884), .B0(n872), .B1(n885), .C0(n886), .Y(
        next_state[0]) );
  MX2 U924 ( .A(n887), .B(n888), .S0(n880), .Y(n886) );
  AOI211 U925 ( .A0(us_done), .A1(n883), .B0(n826), .C0(n835), .Y(n887) );
  INV U926 ( .A(n874), .Y(n885) );
  AND2 U927 ( .A(n890), .B(n891), .Y(n872) );
  NOR4BB U928 ( .AN(\u_us/selected_mask [6]), .BN(\u_us/selected_mask [4]), 
        .C(n892), .D(n893), .Y(n891) );
  NOR4BB U929 ( .AN(\u_us/selected_mask [2]), .BN(\u_us/selected_mask [3]), 
        .C(n894), .D(n895), .Y(n890) );
  AOI32 U930 ( .A0(n896), .A1(n897), .A2(n898), .B0(n874), .B1(n879), .Y(n870)
         );
  NOR2B U931 ( .AN(n899), .B(n900), .Y(n879) );
  OR4 U932 ( .A(n901), .B(n902), .C(n903), .D(n904), .Y(n900) );
  NOR4BB U933 ( .AN(n905), .BN(n906), .C(n907), .D(n908), .Y(n899) );
  NOR2 U934 ( .A(n909), .B(ic_timeout), .Y(n905) );
  NOR2B U935 ( .AN(n876), .B(n897), .Y(n874) );
  NOR3B U936 ( .AN(n878), .B(n882), .C(n883), .Y(n896) );
  NOR3B U937 ( .AN(state[1]), .B(state[0]), .C(state[2]), .Y(n883) );
  INV U938 ( .A(n910), .Y(n1387) );
  AOI21 U939 ( .A0(n820), .A1(time_interval[1]), .B0(n911), .Y(n910) );
  MX2 U940 ( .A(n912), .B(ic_count[1]), .S0(n913), .Y(n911) );
  NOR3B U941 ( .AN(n821), .B(n915), .C(n859), .Y(n912) );
  INV U942 ( .A(n916), .Y(n1388) );
  INV U943 ( .A(n917), .Y(timer_C) );
  NOR3B U944 ( .AN(n862), .B(n915), .C(n918), .Y(n917) );
  AOI211 U945 ( .A0(ic_count[0]), .A1(ic_count[1]), .B0(n857), .C0(n860), .Y(
        n862) );
  NAND3B U946 ( .AN(n857), .B(n919), .C(n863), .Y(timer_F) );
  AOI21 U947 ( .A0(ic_count[2]), .A1(n915), .B0(n918), .Y(n863) );
  NOR2B U948 ( .AN(n859), .B(n861), .Y(n918) );
  NOR2B U949 ( .AN(ic_count[1]), .B(ic_count[0]), .Y(n859) );
  NOR3B U950 ( .AN(ic_count[2]), .B(ic_count[1]), .C(ic_count[0]), .Y(n857) );
  OAI2BB2 U951 ( .B0(n920), .B1(n921), .A0N(n922), .A1N(\sll_307/ML_int[2][1] ), .Y(n1391) );
  NOR2B U952 ( .AN(us_selected_number[0]), .B(us_selected_number[1]), .Y(
        \sll_307/ML_int[2][1] ) );
  INV U953 ( .A(mole2_led), .Y(n921) );
  OR2 U954 ( .A(n923), .B(n828), .Y(n1392) );
  MX2 U955 ( .A(n925), .B(n898), .S0(time_interval[1]), .Y(n923) );
  NOR2B U956 ( .AN(time_interval[2]), .B(n877), .Y(n925) );
  OAI2BB1 U957 ( .A0N(n926), .A1N(us_selected_number[2]), .B0(n927), .Y(n1393)
         );
  INV U958 ( .A(n928), .Y(n927) );
  OAI2BB1 U959 ( .A0N(n929), .A1N(n928), .B0(n892), .Y(n1394) );
  INV U960 ( .A(\u_us/selected_mask [7]), .Y(n892) );
  OAI2BB1 U961 ( .A0N(n930), .A1N(n928), .B0(n931), .Y(n1395) );
  INV U962 ( .A(\u_us/selected_mask [4]), .Y(n931) );
  INV U963 ( .A(n932), .Y(lvl_D) );
  NOR3B U964 ( .AN(n933), .B(n934), .C(n935), .Y(n932) );
  INV U965 ( .A(n936), .Y(lvl_A) );
  NOR4B U966 ( .AN(n933), .B(n937), .C(n938), .D(n939), .Y(n936) );
  NOR4 U967 ( .A(n940), .B(n941), .C(n942), .D(n943), .Y(n933) );
  OAI211 U968 ( .A0(n944), .A1(n945), .B0(n946), .C0(n947), .Y(n943) );
  NAND4B U969 ( .AN(n937), .B(n948), .C(n949), .D(n950), .Y(lvl_G) );
  NOR2B U970 ( .AN(n946), .B(n941), .Y(n948) );
  INV U971 ( .A(n951), .Y(lvl_E) );
  NOR3B U972 ( .AN(n952), .B(n934), .C(n941), .Y(n951) );
  INV U973 ( .A(n953), .Y(mul_D) );
  NOR3B U974 ( .AN(n954), .B(n955), .C(n956), .Y(n953) );
  INV U975 ( .A(n957), .Y(mul_A) );
  NOR4B U976 ( .AN(n954), .B(n958), .C(n959), .D(n960), .Y(n957) );
  NOR4 U977 ( .A(n961), .B(n962), .C(n963), .D(n964), .Y(n954) );
  OAI211 U978 ( .A0(n965), .A1(n966), .B0(n967), .C0(n968), .Y(n964) );
  NAND4B U979 ( .AN(n958), .B(n969), .C(n970), .D(n971), .Y(mul_G) );
  NOR2B U980 ( .AN(n967), .B(n962), .Y(n969) );
  INV U981 ( .A(n972), .Y(mul_E) );
  NOR3B U982 ( .AN(n973), .B(n955), .C(n962), .Y(n972) );
  OAI211 U983 ( .A0(n974), .A1(n975), .B0(n865), .C0(n976), .Y(score_C) );
  AOI211 U984 ( .A0(n977), .A1(n978), .B0(n979), .C0(n980), .Y(n865) );
  OR2 U985 ( .A(n981), .B(n982), .Y(n980) );
  NAND3B U986 ( .AN(n983), .B(n984), .C(n985), .Y(score_E) );
  INV U987 ( .A(n986), .Y(score_G) );
  NOR4BB U988 ( .AN(n984), .BN(n976), .C(n987), .D(n979), .Y(n986) );
  NOR3B U989 ( .AN(n988), .B(n989), .C(n990), .Y(n979) );
  INV U990 ( .A(n991), .Y(score_D) );
  NOR3B U991 ( .AN(n976), .B(n983), .C(n867), .Y(n991) );
  NOR3B U992 ( .AN(n985), .B(n992), .C(n993), .Y(n976) );
  AOI31 U993 ( .A0(n994), .A1(n832), .A2(n989), .B0(n868), .Y(n985) );
  NOR3B U994 ( .AN(n978), .B(n988), .C(n996), .Y(n868) );
  INV U995 ( .A(n997), .Y(score_F) );
  NOR4B U996 ( .AN(n998), .B(n994), .C(n983), .D(n999), .Y(n997) );
  NOR2B U997 ( .AN(n990), .B(n992), .Y(n998) );
  INV U998 ( .A(n1000), .Y(score_A) );
  NOR4BB U999 ( .AN(n984), .BN(n1001), .C(n983), .D(n993), .Y(n1000) );
  INV U1000 ( .A(n866), .Y(n993) );
  AOI22 U1001 ( .A0(n978), .A1(n994), .B0(n832), .B1(n1002), .Y(n866) );
  OAI221 U1002 ( .A0(n989), .A1(n1003), .B0(n988), .B1(n990), .C0(n975), .Y(
        n983) );
  INV U1003 ( .A(n987), .Y(n975) );
  NOR2B U1004 ( .AN(n989), .B(n990), .Y(n987) );
  OR2 U1005 ( .A(n832), .B(n977), .Y(n990) );
  OR2 U1006 ( .A(n832), .B(n1004), .Y(n1003) );
  NOR2 U1007 ( .A(n992), .B(n982), .Y(n1001) );
  NOR3B U1008 ( .AN(n988), .B(n978), .C(n996), .Y(n982) );
  INV U1009 ( .A(n974), .Y(n988) );
  NOR3B U1010 ( .AN(n978), .B(n974), .C(n996), .Y(n992) );
  NOR3 U1011 ( .A(n981), .B(n867), .C(n999), .Y(n984) );
  NOR3B U1012 ( .AN(n974), .B(n978), .C(n996), .Y(n999) );
  NAND2B U1013 ( .AN(n977), .B(n832), .Y(n996) );
  INV U1014 ( .A(n1004), .Y(n977) );
  INV U1015 ( .A(n989), .Y(n978) );
  NOR2B U1016 ( .AN(n1002), .B(n832), .Y(n867) );
  NOR3B U1017 ( .AN(n989), .B(n974), .C(n1004), .Y(n1002) );
  OAI221 U1018 ( .A0(n1005), .A1(n1006), .B0(n1007), .B1(n1008), .C0(n1009), 
        .Y(n989) );
  AOI22 U1019 ( .A0(n833), .A1(score_sel2), .B0(score_sel3), .B1(n830), .Y(
        n1009) );
  XOR2 U1020 ( .A(n1012), .B(n1013), .Y(n1006) );
  NOR2B U1021 ( .AN(n994), .B(n832), .Y(n981) );
  OAI221 U1022 ( .A0(n1014), .A1(n1008), .B0(n1414), .B1(n1015), .C0(n1016), 
        .Y(n995) );
  AOI22 U1023 ( .A0(score_sel3), .A1(n1017), .B0(score_sel0), .B1(
        \u_score_disp/N186 ), .Y(n1016) );
  NOR2B U1024 ( .AN(n974), .B(n1004), .Y(n994) );
  OAI221 U1025 ( .A0(n1018), .A1(n1005), .B0(n1019), .B1(n1008), .C0(n1020), 
        .Y(n1004) );
  AOI2BB2 U1026 ( .B0(score_sel3), .B1(n1021), .A0N(n1022), .A1N(n1015), .Y(
        n1020) );
  INV U1027 ( .A(score_sel2), .Y(n1015) );
  NOR2 U1028 ( .A(n1023), .B(n1024), .Y(n1018) );
  MX2 U1029 ( .A(n1025), .B(n1026), .S0(n1027), .Y(n1024) );
  NOR2 U1030 ( .A(n1014), .B(n1028), .Y(n1026) );
  MX2 U1031 ( .A(n1028), .B(n1029), .S0(n1014), .Y(n1025) );
  OAI221 U1032 ( .A0(n1030), .A1(n1005), .B0(n1031), .B1(n1008), .C0(n1032), 
        .Y(n974) );
  AOI22 U1033 ( .A0(n824), .A1(score_sel3), .B0(score_sel2), .B1(n829), .Y(
        n1032) );
  NOR2B U1034 ( .AN(\u_score_disp/digit_idx [0]), .B(n1034), .Y(score_sel3) );
  INV U1035 ( .A(score_sel0), .Y(n1005) );
  NOR2B U1036 ( .AN(n1034), .B(\u_score_disp/digit_idx [0]), .Y(score_sel0) );
  AOI2BB1 U1037 ( .A0N(n1035), .A1N(n1036), .B0(n1037), .Y(n1030) );
  MX2 U1038 ( .A(n1038), .B(n1039), .S0(n1014), .Y(n1037) );
  INV U1039 ( .A(n1012), .Y(n1014) );
  NOR2B U1040 ( .AN(n1036), .B(n1040), .Y(n1039) );
  ADDF U1041 ( .A(n1019), .B(n1041), .CI(n1035), .S(n1038) );
  AOI2BB1 U1042 ( .A0N(n1027), .A1N(n1028), .B0(n1042), .Y(n1041) );
  XOR2 U1043 ( .A(score_reg[1]), .B(n1043), .Y(n1028) );
  INV U1044 ( .A(n1007), .Y(n1027) );
  XNOR2 U1045 ( .A(n1044), .B(n1023), .Y(n1036) );
  NOR3B U1046 ( .AN(n1043), .B(n1007), .C(n1012), .Y(n1023) );
  OAI2BB1 U1047 ( .A0N(n1045), .A1N(n1046), .B0(n1031), .Y(n1007) );
  NAND2 U1048 ( .A(n1047), .B(n1048), .Y(n1045) );
  NOR2 U1049 ( .A(n1012), .B(n1019), .Y(n1044) );
  NAND2B U1050 ( .AN(n1048), .B(n1031), .Y(n1019) );
  INV U1051 ( .A(n1049), .Y(n1031) );
  OAI211 U1052 ( .A0(n1050), .A1(n1049), .B0(n1051), .C0(n1052), .Y(n1012) );
  AOI22 U1053 ( .A0(n1048), .A1(n1053), .B0(n1054), .B1(n1055), .Y(n1052) );
  OAI21 U1054 ( .A0(n1056), .A1(n1057), .B0(n1058), .Y(n1055) );
  OAI2BB1 U1055 ( .A0N(n1042), .A1N(n1059), .B0(n1058), .Y(n1053) );
  AOI2BB1 U1056 ( .A0N(n1060), .A1N(n1058), .B0(n1054), .Y(n1048) );
  NOR2B U1057 ( .AN(n1061), .B(n1035), .Y(n1060) );
  OAI2BB1 U1058 ( .A0N(n1062), .A1N(n1054), .B0(n1051), .Y(n1049) );
  OAI2BB1 U1059 ( .A0N(n1063), .A1N(n1064), .B0(n1065), .Y(n1051) );
  NOR4B U1060 ( .AN(n1066), .B(\u_score_disp/N374 ), .C(\u_score_disp/N373 ), 
        .D(\u_score_disp/N375 ), .Y(n1064) );
  NOR2 U1061 ( .A(\u_score_disp/N377 ), .B(\u_score_disp/N376 ), .Y(n1066) );
  NOR4 U1062 ( .A(\u_score_disp/N372 ), .B(\u_score_disp/N371 ), .C(
        \u_score_disp/N370 ), .D(\u_score_disp/N369 ), .Y(n1063) );
  AOI22 U1063 ( .A0(n1046), .A1(n1067), .B0(n1068), .B1(n1054), .Y(n1050) );
  NAND2B U1064 ( .AN(n1042), .B(n1040), .Y(n1068) );
  NOR2B U1065 ( .AN(score_reg[1]), .B(n1043), .Y(n1042) );
  OAI32 U1066 ( .A0(n1058), .A1(n1069), .A2(n1061), .B0(n1070), .B1(n1047), 
        .Y(n1067) );
  OAI211 U1067 ( .A0(n1061), .A1(n1043), .B0(n1057), .C0(n1058), .Y(n1047) );
  AOI2BB1 U1068 ( .A0N(n1040), .A1N(n1056), .B0(n1062), .Y(n1070) );
  NAND2B U1069 ( .AN(n1071), .B(n1058), .Y(n1062) );
  INV U1070 ( .A(n1071), .Y(n1061) );
  NOR2B U1071 ( .AN(n1056), .B(n1035), .Y(n1069) );
  NOR2B U1072 ( .AN(n1043), .B(score_reg[1]), .Y(n1056) );
  MX2 U1073 ( .A(n1072), .B(n1073), .S0(n1065), .Y(n1058) );
  INV U1074 ( .A(\u_score_disp/N367 ), .Y(n1073) );
  AOI2BB1 U1075 ( .A0N(n1043), .A1N(n1057), .B0(n1054), .Y(n1046) );
  MX2 U1076 ( .A(\r657/A[6] ), .B(\u_score_disp/N368 ), .S0(n1065), .Y(n1054)
         );
  INV U1077 ( .A(n1059), .Y(n1057) );
  NOR2B U1078 ( .AN(n1071), .B(n1040), .Y(n1059) );
  INV U1079 ( .A(n1035), .Y(n1040) );
  MX2 U1080 ( .A(\r657/A[4] ), .B(\u_score_disp/N366 ), .S0(n1065), .Y(n1071)
         );
  INV U1081 ( .A(n1029), .Y(n1043) );
  MX2 U1082 ( .A(\u_score_disp/rem1 [2]), .B(\u_score_disp/N364 ), .S0(n1065), 
        .Y(n1029) );
  MX2 U1083 ( .A(\u_score_disp/rem1 [3]), .B(\u_score_disp/N365 ), .S0(n1065), 
        .Y(n1035) );
  OR4 U1084 ( .A(n1074), .B(n829), .C(n1075), .D(n833), .Y(n1065) );
  NOR3B U1085 ( .AN(n1076), .B(n1077), .C(n1078), .Y(n1411) );
  AOI211 U1086 ( .A0(n1077), .A1(n1414), .B0(n1078), .C0(n1079), .Y(n1412) );
  NOR3B U1087 ( .AN(n1076), .B(n829), .C(n1078), .Y(n1413) );
  NOR4 U1088 ( .A(n1080), .B(n1079), .C(n1081), .D(n1082), .Y(n1415) );
  NOR2B U1089 ( .AN(n1033), .B(n1075), .Y(n1082) );
  NOR3B U1090 ( .AN(n1075), .B(n1033), .C(n833), .Y(n1079) );
  NOR3B U1091 ( .AN(n1083), .B(n1084), .C(n1081), .Y(n1416) );
  NOR2B U1092 ( .AN(n1077), .B(n1414), .Y(n1081) );
  NOR3B U1093 ( .AN(n1076), .B(n1085), .C(n1084), .Y(n1417) );
  MX2 U1094 ( .A(n1033), .B(n1077), .S0(n1414), .Y(n1085) );
  NOR2B U1095 ( .AN(n833), .B(n1074), .Y(n1077) );
  NOR3B U1096 ( .AN(n1086), .B(n1087), .C(n1088), .Y(n1418) );
  NOR3B U1097 ( .AN(n1089), .B(n1090), .C(n1091), .Y(n1419) );
  NOR3B U1098 ( .AN(n1092), .B(n1087), .C(n1090), .Y(n1420) );
  NOR3B U1099 ( .AN(n1086), .B(n1093), .C(n1090), .Y(n1421) );
  INV U1100 ( .A(n1094), .Y(n1422) );
  OAI2BB2 U1101 ( .B0(n1095), .B1(n1096), .A0N(n1097), .A1N(n1098), .Y(n771)
         );
  AND4 U1102 ( .A(n1099), .B(n1100), .C(\db_start/shift_reg [15]), .D(
        \db_start/shift_reg [1]), .Y(n1098) );
  AND4 U1103 ( .A(\db_start/shift_reg [0]), .B(\db_start/shift_reg [11]), .C(
        \db_start/shift_reg [12]), .D(\db_start/shift_reg [10]), .Y(n1100) );
  AND2 U1104 ( .A(\db_start/shift_reg [14]), .B(\db_start/shift_reg [13]), .Y(
        n1099) );
  AND4 U1105 ( .A(n1101), .B(n1102), .C(\db_start/shift_reg [8]), .D(
        \db_start/shift_reg [9]), .Y(n1097) );
  AND4 U1106 ( .A(\db_start/shift_reg [2]), .B(\db_start/shift_reg [4]), .C(
        \db_start/shift_reg [5]), .D(\db_start/shift_reg [3]), .Y(n1102) );
  AND2 U1107 ( .A(\db_start/shift_reg [7]), .B(\db_start/shift_reg [6]), .Y(
        n1101) );
  INV U1108 ( .A(start_btn_db), .Y(n1096) );
  AND4 U1109 ( .A(n1103), .B(n1104), .C(n1105), .D(n1106), .Y(n1095) );
  NOR4 U1110 ( .A(\db_start/shift_reg [9]), .B(\db_start/shift_reg [8]), .C(
        \db_start/shift_reg [7]), .D(\db_start/shift_reg [6]), .Y(n1106) );
  NOR4 U1111 ( .A(\db_start/shift_reg [3]), .B(\db_start/shift_reg [5]), .C(
        \db_start/shift_reg [2]), .D(\db_start/shift_reg [4]), .Y(n1105) );
  NOR4 U1112 ( .A(\db_start/shift_reg [1]), .B(\db_start/shift_reg [15]), .C(
        \db_start/shift_reg [14]), .D(\db_start/shift_reg [13]), .Y(n1104) );
  NOR4 U1113 ( .A(\db_start/shift_reg [10]), .B(\db_start/shift_reg [12]), .C(
        \db_start/shift_reg [0]), .D(\db_start/shift_reg [11]), .Y(n1103) );
  OAI2BB2 U1114 ( .B0(n1107), .B1(n1108), .A0N(n1109), .A1N(n1110), .Y(n770)
         );
  AND4 U1115 ( .A(n1111), .B(n1112), .C(\db_mole1/shift_reg [15]), .D(
        \db_mole1/shift_reg [1]), .Y(n1110) );
  AND4 U1116 ( .A(\db_mole1/shift_reg [0]), .B(\db_mole1/shift_reg [11]), .C(
        \db_mole1/shift_reg [12]), .D(\db_mole1/shift_reg [10]), .Y(n1112) );
  AND2 U1117 ( .A(\db_mole1/shift_reg [14]), .B(\db_mole1/shift_reg [13]), .Y(
        n1111) );
  AND4 U1118 ( .A(n1113), .B(n1114), .C(\db_mole1/shift_reg [8]), .D(
        \db_mole1/shift_reg [9]), .Y(n1109) );
  AND4 U1119 ( .A(\db_mole1/shift_reg [2]), .B(\db_mole1/shift_reg [4]), .C(
        \db_mole1/shift_reg [5]), .D(\db_mole1/shift_reg [3]), .Y(n1114) );
  AND2 U1120 ( .A(\db_mole1/shift_reg [7]), .B(\db_mole1/shift_reg [6]), .Y(
        n1113) );
  AND4 U1121 ( .A(n1115), .B(n1116), .C(n1117), .D(n1118), .Y(n1107) );
  NOR4 U1122 ( .A(\db_mole1/shift_reg [9]), .B(\db_mole1/shift_reg [8]), .C(
        \db_mole1/shift_reg [7]), .D(\db_mole1/shift_reg [6]), .Y(n1118) );
  NOR4 U1123 ( .A(\db_mole1/shift_reg [3]), .B(\db_mole1/shift_reg [5]), .C(
        \db_mole1/shift_reg [2]), .D(\db_mole1/shift_reg [4]), .Y(n1117) );
  NOR4 U1124 ( .A(\db_mole1/shift_reg [1]), .B(\db_mole1/shift_reg [15]), .C(
        \db_mole1/shift_reg [14]), .D(\db_mole1/shift_reg [13]), .Y(n1116) );
  NOR4 U1125 ( .A(\db_mole1/shift_reg [10]), .B(\db_mole1/shift_reg [12]), .C(
        \db_mole1/shift_reg [0]), .D(\db_mole1/shift_reg [11]), .Y(n1115) );
  OAI2BB2 U1126 ( .B0(n1119), .B1(n1120), .A0N(n1121), .A1N(n1122), .Y(n769)
         );
  AND4 U1127 ( .A(n1123), .B(n1124), .C(\db_mole2/shift_reg [15]), .D(
        \db_mole2/shift_reg [1]), .Y(n1122) );
  AND4 U1128 ( .A(\db_mole2/shift_reg [0]), .B(\db_mole2/shift_reg [11]), .C(
        \db_mole2/shift_reg [12]), .D(\db_mole2/shift_reg [10]), .Y(n1124) );
  AND2 U1129 ( .A(\db_mole2/shift_reg [14]), .B(\db_mole2/shift_reg [13]), .Y(
        n1123) );
  AND4 U1130 ( .A(n1125), .B(n1126), .C(\db_mole2/shift_reg [8]), .D(
        \db_mole2/shift_reg [9]), .Y(n1121) );
  AND4 U1131 ( .A(\db_mole2/shift_reg [2]), .B(\db_mole2/shift_reg [4]), .C(
        \db_mole2/shift_reg [5]), .D(\db_mole2/shift_reg [3]), .Y(n1126) );
  AND2 U1132 ( .A(\db_mole2/shift_reg [7]), .B(\db_mole2/shift_reg [6]), .Y(
        n1125) );
  INV U1133 ( .A(mole_btns_db[1]), .Y(n1120) );
  AND4 U1134 ( .A(n1127), .B(n1128), .C(n1129), .D(n1130), .Y(n1119) );
  NOR4 U1135 ( .A(\db_mole2/shift_reg [9]), .B(\db_mole2/shift_reg [8]), .C(
        \db_mole2/shift_reg [7]), .D(\db_mole2/shift_reg [6]), .Y(n1130) );
  NOR4 U1136 ( .A(\db_mole2/shift_reg [3]), .B(\db_mole2/shift_reg [5]), .C(
        \db_mole2/shift_reg [2]), .D(\db_mole2/shift_reg [4]), .Y(n1129) );
  NOR4 U1137 ( .A(\db_mole2/shift_reg [1]), .B(\db_mole2/shift_reg [15]), .C(
        \db_mole2/shift_reg [14]), .D(\db_mole2/shift_reg [13]), .Y(n1128) );
  NOR4 U1138 ( .A(\db_mole2/shift_reg [10]), .B(\db_mole2/shift_reg [12]), .C(
        \db_mole2/shift_reg [0]), .D(\db_mole2/shift_reg [11]), .Y(n1127) );
  OAI2BB2 U1139 ( .B0(n1131), .B1(n1132), .A0N(n1133), .A1N(n1134), .Y(n768)
         );
  AND4 U1140 ( .A(n1135), .B(n1136), .C(\db_mole3/shift_reg [15]), .D(
        \db_mole3/shift_reg [1]), .Y(n1134) );
  AND4 U1141 ( .A(\db_mole3/shift_reg [0]), .B(\db_mole3/shift_reg [11]), .C(
        \db_mole3/shift_reg [12]), .D(\db_mole3/shift_reg [10]), .Y(n1136) );
  AND2 U1142 ( .A(\db_mole3/shift_reg [14]), .B(\db_mole3/shift_reg [13]), .Y(
        n1135) );
  AND4 U1143 ( .A(n1137), .B(n1138), .C(\db_mole3/shift_reg [8]), .D(
        \db_mole3/shift_reg [9]), .Y(n1133) );
  AND4 U1144 ( .A(\db_mole3/shift_reg [2]), .B(\db_mole3/shift_reg [4]), .C(
        \db_mole3/shift_reg [5]), .D(\db_mole3/shift_reg [3]), .Y(n1138) );
  AND2 U1145 ( .A(\db_mole3/shift_reg [7]), .B(\db_mole3/shift_reg [6]), .Y(
        n1137) );
  AND4 U1146 ( .A(n1139), .B(n1140), .C(n1141), .D(n1142), .Y(n1131) );
  NOR4 U1147 ( .A(\db_mole3/shift_reg [9]), .B(\db_mole3/shift_reg [8]), .C(
        \db_mole3/shift_reg [7]), .D(\db_mole3/shift_reg [6]), .Y(n1142) );
  NOR4 U1148 ( .A(\db_mole3/shift_reg [3]), .B(\db_mole3/shift_reg [5]), .C(
        \db_mole3/shift_reg [2]), .D(\db_mole3/shift_reg [4]), .Y(n1141) );
  NOR4 U1149 ( .A(\db_mole3/shift_reg [1]), .B(\db_mole3/shift_reg [15]), .C(
        \db_mole3/shift_reg [14]), .D(\db_mole3/shift_reg [13]), .Y(n1140) );
  NOR4 U1150 ( .A(\db_mole3/shift_reg [10]), .B(\db_mole3/shift_reg [12]), .C(
        \db_mole3/shift_reg [0]), .D(\db_mole3/shift_reg [11]), .Y(n1139) );
  OAI2BB2 U1151 ( .B0(n1143), .B1(n1144), .A0N(n1145), .A1N(n1146), .Y(n767)
         );
  AND4 U1152 ( .A(n1147), .B(n1148), .C(\db_mole4/shift_reg [15]), .D(
        \db_mole4/shift_reg [1]), .Y(n1146) );
  AND4 U1153 ( .A(\db_mole4/shift_reg [0]), .B(\db_mole4/shift_reg [11]), .C(
        \db_mole4/shift_reg [12]), .D(\db_mole4/shift_reg [10]), .Y(n1148) );
  AND2 U1154 ( .A(\db_mole4/shift_reg [14]), .B(\db_mole4/shift_reg [13]), .Y(
        n1147) );
  AND4 U1155 ( .A(n1149), .B(n1150), .C(\db_mole4/shift_reg [8]), .D(
        \db_mole4/shift_reg [9]), .Y(n1145) );
  AND4 U1156 ( .A(\db_mole4/shift_reg [2]), .B(\db_mole4/shift_reg [4]), .C(
        \db_mole4/shift_reg [5]), .D(\db_mole4/shift_reg [3]), .Y(n1150) );
  AND2 U1157 ( .A(\db_mole4/shift_reg [7]), .B(\db_mole4/shift_reg [6]), .Y(
        n1149) );
  AND4 U1158 ( .A(n1151), .B(n1152), .C(n1153), .D(n1154), .Y(n1143) );
  NOR4 U1159 ( .A(\db_mole4/shift_reg [9]), .B(\db_mole4/shift_reg [8]), .C(
        \db_mole4/shift_reg [7]), .D(\db_mole4/shift_reg [6]), .Y(n1154) );
  NOR4 U1160 ( .A(\db_mole4/shift_reg [3]), .B(\db_mole4/shift_reg [5]), .C(
        \db_mole4/shift_reg [2]), .D(\db_mole4/shift_reg [4]), .Y(n1153) );
  NOR4 U1161 ( .A(\db_mole4/shift_reg [1]), .B(\db_mole4/shift_reg [15]), .C(
        \db_mole4/shift_reg [14]), .D(\db_mole4/shift_reg [13]), .Y(n1152) );
  NOR4 U1162 ( .A(\db_mole4/shift_reg [10]), .B(\db_mole4/shift_reg [12]), .C(
        \db_mole4/shift_reg [0]), .D(\db_mole4/shift_reg [11]), .Y(n1151) );
  OAI2BB2 U1163 ( .B0(n1155), .B1(n1156), .A0N(n1157), .A1N(n1158), .Y(n766)
         );
  AND4 U1164 ( .A(n1159), .B(n1160), .C(\db_mole5/shift_reg [15]), .D(
        \db_mole5/shift_reg [1]), .Y(n1158) );
  AND4 U1165 ( .A(\db_mole5/shift_reg [0]), .B(\db_mole5/shift_reg [11]), .C(
        \db_mole5/shift_reg [12]), .D(\db_mole5/shift_reg [10]), .Y(n1160) );
  AND2 U1166 ( .A(\db_mole5/shift_reg [14]), .B(\db_mole5/shift_reg [13]), .Y(
        n1159) );
  AND4 U1167 ( .A(n1161), .B(n1162), .C(\db_mole5/shift_reg [8]), .D(
        \db_mole5/shift_reg [9]), .Y(n1157) );
  AND4 U1168 ( .A(\db_mole5/shift_reg [2]), .B(\db_mole5/shift_reg [4]), .C(
        \db_mole5/shift_reg [5]), .D(\db_mole5/shift_reg [3]), .Y(n1162) );
  AND2 U1169 ( .A(\db_mole5/shift_reg [7]), .B(\db_mole5/shift_reg [6]), .Y(
        n1161) );
  INV U1170 ( .A(mole_btns_db[4]), .Y(n1156) );
  AND4 U1171 ( .A(n1163), .B(n1164), .C(n1165), .D(n1166), .Y(n1155) );
  NOR4 U1172 ( .A(\db_mole5/shift_reg [9]), .B(\db_mole5/shift_reg [8]), .C(
        \db_mole5/shift_reg [7]), .D(\db_mole5/shift_reg [6]), .Y(n1166) );
  NOR4 U1173 ( .A(\db_mole5/shift_reg [3]), .B(\db_mole5/shift_reg [5]), .C(
        \db_mole5/shift_reg [2]), .D(\db_mole5/shift_reg [4]), .Y(n1165) );
  NOR4 U1174 ( .A(\db_mole5/shift_reg [1]), .B(\db_mole5/shift_reg [15]), .C(
        \db_mole5/shift_reg [14]), .D(\db_mole5/shift_reg [13]), .Y(n1164) );
  NOR4 U1175 ( .A(\db_mole5/shift_reg [10]), .B(\db_mole5/shift_reg [12]), .C(
        \db_mole5/shift_reg [0]), .D(\db_mole5/shift_reg [11]), .Y(n1163) );
  OAI2BB2 U1176 ( .B0(n1167), .B1(n1168), .A0N(n1169), .A1N(n1170), .Y(n765)
         );
  AND4 U1177 ( .A(n1171), .B(n1172), .C(\db_mole6/shift_reg [15]), .D(
        \db_mole6/shift_reg [1]), .Y(n1170) );
  AND4 U1178 ( .A(\db_mole6/shift_reg [0]), .B(\db_mole6/shift_reg [11]), .C(
        \db_mole6/shift_reg [12]), .D(\db_mole6/shift_reg [10]), .Y(n1172) );
  AND2 U1179 ( .A(\db_mole6/shift_reg [14]), .B(\db_mole6/shift_reg [13]), .Y(
        n1171) );
  AND4 U1180 ( .A(n1173), .B(n1174), .C(\db_mole6/shift_reg [8]), .D(
        \db_mole6/shift_reg [9]), .Y(n1169) );
  AND4 U1181 ( .A(\db_mole6/shift_reg [2]), .B(\db_mole6/shift_reg [4]), .C(
        \db_mole6/shift_reg [5]), .D(\db_mole6/shift_reg [3]), .Y(n1174) );
  AND2 U1182 ( .A(\db_mole6/shift_reg [7]), .B(\db_mole6/shift_reg [6]), .Y(
        n1173) );
  AND4 U1183 ( .A(n1175), .B(n1176), .C(n1177), .D(n1178), .Y(n1167) );
  NOR4 U1184 ( .A(\db_mole6/shift_reg [9]), .B(\db_mole6/shift_reg [8]), .C(
        \db_mole6/shift_reg [7]), .D(\db_mole6/shift_reg [6]), .Y(n1178) );
  NOR4 U1185 ( .A(\db_mole6/shift_reg [3]), .B(\db_mole6/shift_reg [5]), .C(
        \db_mole6/shift_reg [2]), .D(\db_mole6/shift_reg [4]), .Y(n1177) );
  NOR4 U1186 ( .A(\db_mole6/shift_reg [1]), .B(\db_mole6/shift_reg [15]), .C(
        \db_mole6/shift_reg [14]), .D(\db_mole6/shift_reg [13]), .Y(n1176) );
  NOR4 U1187 ( .A(\db_mole6/shift_reg [10]), .B(\db_mole6/shift_reg [12]), .C(
        \db_mole6/shift_reg [0]), .D(\db_mole6/shift_reg [11]), .Y(n1175) );
  OAI2BB2 U1188 ( .B0(n1179), .B1(n1180), .A0N(n1181), .A1N(n1182), .Y(n764)
         );
  AND4 U1189 ( .A(n1183), .B(n1184), .C(\db_mole7/shift_reg [15]), .D(
        \db_mole7/shift_reg [1]), .Y(n1182) );
  AND4 U1190 ( .A(\db_mole7/shift_reg [0]), .B(\db_mole7/shift_reg [11]), .C(
        \db_mole7/shift_reg [12]), .D(\db_mole7/shift_reg [10]), .Y(n1184) );
  AND2 U1191 ( .A(\db_mole7/shift_reg [14]), .B(\db_mole7/shift_reg [13]), .Y(
        n1183) );
  AND4 U1192 ( .A(n1185), .B(n1186), .C(\db_mole7/shift_reg [8]), .D(
        \db_mole7/shift_reg [9]), .Y(n1181) );
  AND4 U1193 ( .A(\db_mole7/shift_reg [2]), .B(\db_mole7/shift_reg [4]), .C(
        \db_mole7/shift_reg [5]), .D(\db_mole7/shift_reg [3]), .Y(n1186) );
  AND2 U1194 ( .A(\db_mole7/shift_reg [7]), .B(\db_mole7/shift_reg [6]), .Y(
        n1185) );
  AND4 U1195 ( .A(n1187), .B(n1188), .C(n1189), .D(n1190), .Y(n1179) );
  NOR4 U1196 ( .A(\db_mole7/shift_reg [9]), .B(\db_mole7/shift_reg [8]), .C(
        \db_mole7/shift_reg [7]), .D(\db_mole7/shift_reg [6]), .Y(n1190) );
  NOR4 U1197 ( .A(\db_mole7/shift_reg [3]), .B(\db_mole7/shift_reg [5]), .C(
        \db_mole7/shift_reg [2]), .D(\db_mole7/shift_reg [4]), .Y(n1189) );
  NOR4 U1198 ( .A(\db_mole7/shift_reg [1]), .B(\db_mole7/shift_reg [15]), .C(
        \db_mole7/shift_reg [14]), .D(\db_mole7/shift_reg [13]), .Y(n1188) );
  NOR4 U1199 ( .A(\db_mole7/shift_reg [10]), .B(\db_mole7/shift_reg [12]), .C(
        \db_mole7/shift_reg [0]), .D(\db_mole7/shift_reg [11]), .Y(n1187) );
  OAI2BB2 U1200 ( .B0(n1191), .B1(n1192), .A0N(n1193), .A1N(n1194), .Y(n763)
         );
  AND4 U1201 ( .A(n1195), .B(n1196), .C(\db_mole8/shift_reg [15]), .D(
        \db_mole8/shift_reg [1]), .Y(n1194) );
  AND4 U1202 ( .A(\db_mole8/shift_reg [0]), .B(\db_mole8/shift_reg [11]), .C(
        \db_mole8/shift_reg [12]), .D(\db_mole8/shift_reg [10]), .Y(n1196) );
  AND2 U1203 ( .A(\db_mole8/shift_reg [14]), .B(\db_mole8/shift_reg [13]), .Y(
        n1195) );
  AND4 U1204 ( .A(n1197), .B(n1198), .C(\db_mole8/shift_reg [8]), .D(
        \db_mole8/shift_reg [9]), .Y(n1193) );
  AND4 U1205 ( .A(\db_mole8/shift_reg [2]), .B(\db_mole8/shift_reg [4]), .C(
        \db_mole8/shift_reg [5]), .D(\db_mole8/shift_reg [3]), .Y(n1198) );
  AND2 U1206 ( .A(\db_mole8/shift_reg [7]), .B(\db_mole8/shift_reg [6]), .Y(
        n1197) );
  AND4 U1207 ( .A(n1199), .B(n1200), .C(n1201), .D(n1202), .Y(n1191) );
  NOR4 U1208 ( .A(\db_mole8/shift_reg [9]), .B(\db_mole8/shift_reg [8]), .C(
        \db_mole8/shift_reg [7]), .D(\db_mole8/shift_reg [6]), .Y(n1202) );
  NOR4 U1209 ( .A(\db_mole8/shift_reg [3]), .B(\db_mole8/shift_reg [5]), .C(
        \db_mole8/shift_reg [2]), .D(\db_mole8/shift_reg [4]), .Y(n1201) );
  NOR4 U1210 ( .A(\db_mole8/shift_reg [1]), .B(\db_mole8/shift_reg [15]), .C(
        \db_mole8/shift_reg [14]), .D(\db_mole8/shift_reg [13]), .Y(n1200) );
  NOR4 U1211 ( .A(\db_mole8/shift_reg [10]), .B(\db_mole8/shift_reg [12]), .C(
        \db_mole8/shift_reg [0]), .D(\db_mole8/shift_reg [11]), .Y(n1199) );
  OAI21 U1212 ( .A0(n1203), .A1(n1204), .B0(n888), .Y(n761) );
  NOR2 U1213 ( .A(n898), .B(time_interval[1]), .Y(n1203) );
  OR2 U1214 ( .A(n1205), .B(n828), .Y(n760) );
  MX2 U1215 ( .A(n827), .B(n1207), .S0(level[0]), .Y(n1205) );
  OAI2BB2 U1216 ( .B0(n1208), .B1(n1209), .A0N(n1210), .A1N(n827), .Y(n759) );
  OAI2BB2 U1217 ( .B0(n1211), .B1(n1212), .A0N(n827), .A1N(n939), .Y(n758) );
  AOI2BB1 U1218 ( .A0N(level[2]), .A1N(n877), .B0(n1213), .Y(n1211) );
  OR2 U1219 ( .A(n1214), .B(n924), .Y(n757) );
  MX2 U1220 ( .A(n827), .B(n1207), .S0(multiplier[0]), .Y(n1214) );
  OAI2BB2 U1221 ( .B0(n1215), .B1(n1216), .A0N(n1217), .A1N(n827), .Y(n756) );
  OAI2BB2 U1222 ( .B0(n1218), .B1(n1219), .A0N(n827), .A1N(n960), .Y(n755) );
  AOI2BB1 U1223 ( .A0N(multiplier[2]), .A1N(n877), .B0(n1220), .Y(n1218) );
  MX2 U1224 ( .A(\u_us/potential_number [0]), .B(rnd_out[0]), .S0(n1221), .Y(
        n754) );
  MX2 U1225 ( .A(\u_us/potential_number [1]), .B(rnd_out[1]), .S0(n1221), .Y(
        n753) );
  MX2 U1226 ( .A(\u_us/potential_number [2]), .B(rnd_out[2]), .S0(n1221), .Y(
        n752) );
  NOR2B U1227 ( .AN(\u_us/searching ), .B(n916), .Y(n1221) );
  OAI21 U1228 ( .A0(state[0]), .A1(state[1]), .B0(rstn), .Y(n916) );
  NOR2B U1229 ( .AN(n1222), .B(n718), .Y(n751) );
  OAI2BB1 U1230 ( .A0N(n876), .A1N(n882), .B0(n1223), .Y(n1222) );
  NOR3B U1231 ( .AN(n869), .B(n884), .C(state[1]), .Y(n882) );
  INV U1232 ( .A(n880), .Y(n876) );
  NOR2B U1233 ( .AN(start_btn_db_d), .B(start_btn_db), .Y(n880) );
  MX2 U1234 ( .A(us_selected_number[0]), .B(\u_us/potential_number [0]), .S0(
        n834), .Y(n750) );
  MX2 U1235 ( .A(us_selected_number[1]), .B(\u_us/potential_number [1]), .S0(
        n718), .Y(n749) );
  OAI2BB2 U1236 ( .B0(n920), .B1(n1224), .A0N(n922), .A1N(
        \sll_307/ML_int[2][0] ), .Y(n747) );
  NOR2B U1237 ( .AN(n1404), .B(us_selected_number[1]), .Y(
        \sll_307/ML_int[2][0] ) );
  INV U1238 ( .A(us_selected_number[0]), .Y(n1404) );
  OAI2BB2 U1239 ( .B0(n920), .B1(n1225), .A0N(n814), .A1N(n1226), .Y(n746) );
  OAI2BB2 U1240 ( .B0(n920), .B1(n1227), .A0N(n815), .A1N(n1226), .Y(n745) );
  OAI2BB2 U1241 ( .B0(n920), .B1(n1228), .A0N(n816), .A1N(n1226), .Y(n744) );
  INV U1242 ( .A(mole5_led), .Y(n1228) );
  OAI2BB2 U1243 ( .B0(n920), .B1(n1229), .A0N(n809), .A1N(n922), .Y(n743) );
  OAI2BB2 U1244 ( .B0(n920), .B1(n1230), .A0N(n810), .A1N(n922), .Y(n742) );
  NOR2B U1245 ( .AN(n1226), .B(us_selected_number[2]), .Y(n922) );
  OAI2BB2 U1246 ( .B0(n836), .B1(n1232), .A0N(N127), .A1N(n831), .Y(n740) );
  INV U1247 ( .A(n1234), .Y(n739) );
  AOI22 U1248 ( .A0(\u_score_disp/N186 ), .A1(n1235), .B0(N112), .B1(n831), 
        .Y(n1234) );
  OAI2BB2 U1249 ( .B0(n1013), .B1(n836), .A0N(N113), .A1N(n831), .Y(n738) );
  INV U1250 ( .A(score_reg[1]), .Y(n1013) );
  OAI2BB2 U1251 ( .B0(n851), .B1(n836), .A0N(N114), .A1N(n831), .Y(n737) );
  OAI2BB2 U1252 ( .B0(n1236), .B1(n836), .A0N(N115), .A1N(n831), .Y(n736) );
  OAI2BB2 U1253 ( .B0(n1237), .B1(n836), .A0N(N116), .A1N(n831), .Y(n735) );
  OAI2BB2 U1254 ( .B0(n1238), .B1(n836), .A0N(N117), .A1N(n831), .Y(n734) );
  OAI2BB2 U1255 ( .B0(n1239), .B1(n836), .A0N(N118), .A1N(n831), .Y(n733) );
  OAI2BB2 U1256 ( .B0(n1240), .B1(n836), .A0N(N119), .A1N(n831), .Y(n732) );
  OAI2BB2 U1257 ( .B0(n1241), .B1(n836), .A0N(N120), .A1N(n831), .Y(n731) );
  OAI2BB2 U1258 ( .B0(n1242), .B1(n836), .A0N(N121), .A1N(n831), .Y(n730) );
  OAI2BB2 U1259 ( .B0(n1243), .B1(n1231), .A0N(N122), .A1N(n831), .Y(n729) );
  OAI2BB2 U1260 ( .B0(n1244), .B1(n1231), .A0N(N123), .A1N(n831), .Y(n728) );
  OAI2BB2 U1261 ( .B0(n1245), .B1(n1231), .A0N(N124), .A1N(n831), .Y(n727) );
  OAI2BB2 U1262 ( .B0(n1246), .B1(n1231), .A0N(N125), .A1N(n831), .Y(n726) );
  OAI2BB2 U1263 ( .B0(n1231), .B1(n1247), .A0N(N126), .A1N(n831), .Y(n725) );
  NOR2 U1264 ( .A(n1235), .B(n897), .Y(n1233) );
  INV U1265 ( .A(n1231), .Y(n1235) );
  OAI21 U1266 ( .A0(n1248), .A1(n897), .B0(n888), .Y(n1231) );
  NAND3B U1267 ( .AN(state[2]), .B(state[1]), .C(state[0]), .Y(n897) );
  AND2 U1268 ( .A(n1249), .B(n1250), .Y(n1248) );
  AOI221 U1269 ( .A0(mole2_led), .A1(n903), .B0(mole5_led), .B1(n902), .C0(
        n1251), .Y(n1250) );
  INV U1270 ( .A(n1252), .Y(n1251) );
  AOI22 U1271 ( .A0(n904), .A1(mole1_led), .B0(n901), .B1(mole8_led), .Y(n1252) );
  NOR2B U1272 ( .AN(mole_btns_db_d[7]), .B(mole_btns_db[7]), .Y(n901) );
  NOR2B U1273 ( .AN(mole_btns_db_d[0]), .B(mole_btns_db[0]), .Y(n904) );
  NOR2B U1274 ( .AN(mole_btns_db_d[4]), .B(mole_btns_db[4]), .Y(n902) );
  NOR2B U1275 ( .AN(mole_btns_db_d[1]), .B(mole_btns_db[1]), .Y(n903) );
  AOI221 U1276 ( .A0(n908), .A1(mole4_led), .B0(n909), .B1(mole7_led), .C0(
        n1253), .Y(n1249) );
  OAI2BB2 U1277 ( .B0(n1230), .B1(n906), .A0N(n907), .A1N(mole6_led), .Y(n1253) );
  NOR2B U1278 ( .AN(mole_btns_db_d[5]), .B(mole_btns_db[5]), .Y(n907) );
  NAND2 U1279 ( .A(n1132), .B(mole_btns_db_d[2]), .Y(n906) );
  NOR2B U1280 ( .AN(mole_btns_db_d[6]), .B(mole_btns_db[6]), .Y(n909) );
  NOR2B U1281 ( .AN(mole_btns_db_d[3]), .B(mole_btns_db[3]), .Y(n908) );
  OAI22 U1282 ( .A0(n1254), .A1(n861), .B0(n821), .B1(n1204), .Y(n724) );
  INV U1283 ( .A(time_interval[2]), .Y(n1204) );
  NOR2 U1284 ( .A(n1255), .B(n913), .Y(n1254) );
  AOI2BB1 U1285 ( .A0N(n915), .A1N(ic_count[1]), .B0(n820), .Y(n1255) );
  NOR2B U1286 ( .AN(ic_count[0]), .B(ic_count[1]), .Y(n915) );
  MX2 U1287 ( .A(n1256), .B(n913), .S0(ic_count[0]), .Y(n723) );
  NOR2 U1288 ( .A(n820), .B(n913), .Y(n1256) );
  AOI31 U1289 ( .A0(n856), .A1(n1257), .A2(n919), .B0(n820), .Y(n913) );
  INV U1290 ( .A(n1258), .Y(n721) );
  AOI2BB1 U1291 ( .A0N(n820), .A1N(n1257), .B0(n854), .Y(n1258) );
  NOR3B U1292 ( .AN(n856), .B(n919), .C(n820), .Y(n854) );
  INV U1293 ( .A(n860), .Y(n919) );
  NOR3B U1294 ( .AN(n861), .B(ic_count[0]), .C(ic_count[1]), .Y(n860) );
  INV U1295 ( .A(ic_count[2]), .Y(n861) );
  AND3 U1296 ( .A(n1259), .B(n1260), .C(n1261), .Y(n856) );
  AND4 U1297 ( .A(\u_interval_cnt/div_cnt [7]), .B(\u_interval_cnt/div_cnt [5]), .C(\u_interval_cnt/div_cnt [8]), .D(n1262), .Y(n1261) );
  AND4 U1298 ( .A(\u_interval_cnt/div_cnt [2]), .B(\u_interval_cnt/div_cnt [1]), .C(\u_interval_cnt/div_cnt [14]), .D(\u_interval_cnt/div_cnt [13]), .Y(n1262) );
  NOR4 U1299 ( .A(\u_interval_cnt/div_cnt [9]), .B(\u_interval_cnt/div_cnt [6]), .C(\u_interval_cnt/div_cnt [4]), .D(\u_interval_cnt/div_cnt [3]), .Y(n1260)
         );
  NOR4B U1300 ( .AN(\u_interval_cnt/div_cnt [0]), .B(
        \u_interval_cnt/div_cnt [12]), .C(\u_interval_cnt/div_cnt [11]), .D(
        \u_interval_cnt/div_cnt [10]), .Y(n1259) );
  INV U1301 ( .A(\u_interval_cnt/done ), .Y(n1257) );
  NOR4B U1302 ( .AN(rstn), .B(n924), .C(game_over_led), .D(us_done), .Y(n914)
         );
  INV U1303 ( .A(n1263), .Y(n679) );
  AOI22 U1304 ( .A0(multiplier[2]), .A1(n1220), .B0(n1264), .B1(n827), .Y(
        n1263) );
  OAI21 U1305 ( .A0(multiplier[1]), .A1(n877), .B0(n1215), .Y(n1220) );
  AOI21 U1306 ( .A0(n1265), .A1(n835), .B0(n1207), .Y(n1215) );
  INV U1307 ( .A(n1266), .Y(n678) );
  AOI22 U1308 ( .A0(level[2]), .A1(n1213), .B0(n1267), .B1(n827), .Y(n1266) );
  NOR2B U1309 ( .AN(n889), .B(n1207), .Y(n1206) );
  OAI21 U1310 ( .A0(level[1]), .A1(n877), .B0(n1208), .Y(n1213) );
  AOI21 U1311 ( .A0(n1268), .A1(n889), .B0(n1207), .Y(n1208) );
  INV U1312 ( .A(n1269), .Y(n1207) );
  AOI2BB1 U1313 ( .A0N(time_interval[2]), .A1N(n924), .B0(n898), .Y(n1269) );
  NOR2B U1314 ( .AN(n888), .B(n889), .Y(n898) );
  INV U1315 ( .A(n924), .Y(n888) );
  NOR3B U1316 ( .AN(n869), .B(state[0]), .C(state[1]), .Y(n924) );
  INV U1317 ( .A(n889), .Y(n877) );
  NOR3B U1318 ( .AN(n884), .B(n869), .C(state[1]), .Y(n889) );
  INV U1319 ( .A(state[0]), .Y(n884) );
  OAI2BB2 U1320 ( .B0(n920), .B1(n1270), .A0N(n817), .A1N(n1226), .Y(n677) );
  INV U1321 ( .A(n1271), .Y(n920) );
  NOR2B U1322 ( .AN(n878), .B(n1226), .Y(n1271) );
  NOR2B U1323 ( .AN(us_done), .B(game_over_led), .Y(n1226) );
  INV U1324 ( .A(game_over_led), .Y(n878) );
  INV U1325 ( .A(n1272), .Y(n675) );
  AOI21 U1326 ( .A0(n929), .A1(n1273), .B0(\u_us/selected_mask [3]), .Y(n1272)
         );
  OAI2BB1 U1327 ( .A0N(n1274), .A1N(n1273), .B0(n1275), .Y(n674) );
  OAI2BB1 U1328 ( .A0N(n1276), .A1N(n1273), .B0(n895), .Y(n673) );
  INV U1329 ( .A(\u_us/selected_mask [1]), .Y(n895) );
  OAI2BB1 U1330 ( .A0N(n930), .A1N(n1273), .B0(n894), .Y(n672) );
  INV U1331 ( .A(\u_us/selected_mask [0]), .Y(n894) );
  NOR2B U1332 ( .AN(n718), .B(\u_us/potential_number [2]), .Y(n1273) );
  OAI2BB1 U1333 ( .A0N(n1274), .A1N(n928), .B0(n1277), .Y(n670) );
  OAI2BB1 U1334 ( .A0N(n1276), .A1N(n928), .B0(n893), .Y(n669) );
  INV U1335 ( .A(\u_us/selected_mask [5]), .Y(n893) );
  NOR2B U1336 ( .AN(\u_us/potential_number [2]), .B(n926), .Y(n928) );
  INV U1337 ( .A(n718), .Y(n926) );
  NOR2B U1338 ( .AN(n1278), .B(n1223), .Y(n718) );
  INV U1339 ( .A(\u_us/searching ), .Y(n1223) );
  MX2 U1340 ( .A(n1279), .B(n1280), .S0(\u_us/potential_number [2]), .Y(n1278)
         );
  AOI221 U1341 ( .A0(n930), .A1(\u_us/selected_mask [4]), .B0(n929), .B1(
        \u_us/selected_mask [7]), .C0(n1281), .Y(n1280) );
  OAI2BB2 U1342 ( .B0(n1277), .B1(n1282), .A0N(\u_us/selected_mask [5]), .A1N(
        n1276), .Y(n1281) );
  INV U1343 ( .A(\u_us/selected_mask [6]), .Y(n1277) );
  AOI221 U1344 ( .A0(n1276), .A1(\u_us/selected_mask [1]), .B0(n930), .B1(
        \u_us/selected_mask [0]), .C0(n1283), .Y(n1279) );
  OAI2BB2 U1345 ( .B0(n1275), .B1(n1282), .A0N(\u_us/selected_mask [3]), .A1N(
        n929), .Y(n1283) );
  NOR2B U1346 ( .AN(\u_us/potential_number [1]), .B(n1284), .Y(n929) );
  INV U1347 ( .A(n1274), .Y(n1282) );
  NOR2B U1348 ( .AN(\u_us/potential_number [1]), .B(\u_us/potential_number [0]), .Y(n1274) );
  INV U1349 ( .A(\u_us/selected_mask [2]), .Y(n1275) );
  NOR2B U1350 ( .AN(n1284), .B(\u_us/potential_number [1]), .Y(n930) );
  INV U1351 ( .A(\u_us/potential_number [0]), .Y(n1284) );
  NOR2B U1352 ( .AN(\u_us/potential_number [0]), .B(\u_us/potential_number [1]), .Y(n1276) );
  XOR2 U1353 ( .A(\u_score_disp/digit_idx [0]), .B(n852), .Y(n667) );
  NAND2B U1354 ( .AN(score_sel2), .B(n1285), .Y(n666) );
  MX2 U1355 ( .A(n1034), .B(n1008), .S0(n852), .Y(n1285) );
  NAND2 U1356 ( .A(n1286), .B(n1287), .Y(n852) );
  NOR4B U1357 ( .AN(n1288), .B(\u_score_disp/scan_cnt [6]), .C(
        \u_score_disp/scan_cnt [14]), .D(\u_score_disp/scan_cnt [15]), .Y(
        n1287) );
  NOR3 U1358 ( .A(\u_score_disp/scan_cnt [7]), .B(\u_score_disp/scan_cnt [9]), 
        .C(\u_score_disp/scan_cnt [8]), .Y(n1288) );
  NOR4B U1359 ( .AN(n1289), .B(\u_score_disp/scan_cnt [13]), .C(
        \u_score_disp/scan_cnt [11]), .D(\u_score_disp/scan_cnt [12]), .Y(
        n1286) );
  AOI31 U1360 ( .A0(\u_score_disp/scan_cnt [5]), .A1(
        \u_score_disp/scan_cnt [4]), .A2(n1290), .B0(
        \u_score_disp/scan_cnt [10]), .Y(n1289) );
  NOR2B U1361 ( .AN(\u_score_disp/scan_cnt [3]), .B(n1291), .Y(n1290) );
  OAI21 U1362 ( .A0(\u_score_disp/scan_cnt [0]), .A1(
        \u_score_disp/scan_cnt [1]), .B0(\u_score_disp/scan_cnt [2]), .Y(n1291) );
  INV U1363 ( .A(score_sel1), .Y(n1008) );
  NOR2B U1364 ( .AN(\u_score_disp/digit_idx [0]), .B(
        \u_score_disp/digit_idx [1]), .Y(score_sel1) );
  INV U1365 ( .A(\u_score_disp/digit_idx [1]), .Y(n1034) );
  NOR2B U1366 ( .AN(\u_score_disp/digit_idx [1]), .B(
        \u_score_disp/digit_idx [0]), .Y(score_sel2) );
  NOR4B U1367 ( .AN(n1092), .B(n823), .C(n1293), .D(n1090), .Y(n636) );
  NOR3B U1368 ( .AN(n830), .B(n1017), .C(n1021), .Y(n1090) );
  NOR4B U1369 ( .AN(n1086), .B(n1094), .C(n1091), .D(n823), .Y(n404) );
  NOR2 U1370 ( .A(n1294), .B(n1293), .Y(n1086) );
  NOR3B U1371 ( .AN(n1089), .B(n1094), .C(n1093), .Y(n396) );
  NOR2B U1372 ( .AN(n824), .B(n1295), .Y(n1094) );
  NOR3 U1373 ( .A(n1294), .B(n823), .C(n1087), .Y(n1089) );
  NOR3B U1374 ( .AN(n1295), .B(n1296), .C(n830), .Y(n1087) );
  NOR4BB U1375 ( .AN(n1296), .BN(n825), .C(n1295), .D(n830), .Y(n1292) );
  NOR3B U1376 ( .AN(n830), .B(n1295), .C(n1021), .Y(n1294) );
  NOR3B U1377 ( .AN(n1092), .B(n1091), .C(n1293), .Y(n394) );
  NOR3B U1378 ( .AN(n830), .B(n1296), .C(n1295), .Y(n1293) );
  NOR3B U1379 ( .AN(n1017), .B(n1296), .C(n830), .Y(n1091) );
  NOR2 U1380 ( .A(n1088), .B(n1093), .Y(n1092) );
  NOR3B U1381 ( .AN(n830), .B(n1017), .C(n1296), .Y(n1093) );
  NOR2B U1382 ( .AN(n1295), .B(n825), .Y(n1088) );
  NOR3B U1383 ( .AN(n1076), .B(n1078), .C(n1084), .Y(n373) );
  NOR2 U1384 ( .A(n1022), .B(n833), .Y(n1084) );
  NOR3B U1385 ( .AN(n833), .B(n1075), .C(n1022), .Y(n1078) );
  INV U1386 ( .A(n1080), .Y(n1076) );
  NOR3B U1387 ( .AN(n833), .B(n1022), .C(n1414), .Y(n1080) );
  INV U1388 ( .A(n1075), .Y(n1414) );
  OAI211 U1389 ( .A0(n1298), .A1(n1033), .B0(n1299), .C0(n1300), .Y(n1075) );
  AOI2BB2 U1390 ( .B0(n1301), .B1(n1302), .A0N(n1303), .A1N(n1304), .Y(n1300)
         );
  OAI31 U1391 ( .A0(n1305), .A1(\u_score_disp/rem1 [2]), .A2(\r657/A[6] ), 
        .B0(\r657/A[9] ), .Y(n1304) );
  AOI31 U1392 ( .A0(n1306), .A1(n1307), .A2(n1308), .B0(n1309), .Y(n1301) );
  AOI31 U1393 ( .A0(\r657/A[5] ), .A1(\u_score_disp/rem1 [3]), .A2(
        \u_score_disp/rem1 [2]), .B0(n1310), .Y(n1308) );
  AOI2BB2 U1394 ( .B0(\r657/A[9] ), .B1(n1311), .A0N(n1312), .A1N(n1313), .Y(
        n1298) );
  AOI211 U1395 ( .A0(n1314), .A1(n1315), .B0(\r657/A[9] ), .C0(n1316), .Y(
        n1313) );
  NOR4BB U1396 ( .AN(n1310), .BN(\r657/A[6] ), .C(n1303), .D(n1317), .Y(n1316)
         );
  OAI31 U1397 ( .A0(n1307), .A1(n1318), .A2(n1072), .B0(n1306), .Y(n1315) );
  NOR2B U1398 ( .AN(n1317), .B(\r657/A[4] ), .Y(n1318) );
  NOR2 U1399 ( .A(\u_score_disp/rem1 [2]), .B(\u_score_disp/rem1 [3]), .Y(
        n1317) );
  OAI21 U1400 ( .A0(n1306), .A1(n1319), .B0(n1309), .Y(n1311) );
  AOI31 U1401 ( .A0(n1310), .A1(\u_score_disp/rem1 [3]), .A2(
        \u_score_disp/rem1 [2]), .B0(\r657/A[6] ), .Y(n1319) );
  NOR2B U1402 ( .AN(\r657/A[4] ), .B(n1072), .Y(n1310) );
  INV U1403 ( .A(\r657/A[5] ), .Y(n1072) );
  INV U1404 ( .A(n1074), .Y(n1022) );
  NOR2B U1405 ( .AN(n1083), .B(n1302), .Y(n1074) );
  INV U1406 ( .A(n1033), .Y(n1083) );
  AOI2BB1 U1407 ( .A0N(n1312), .A1N(n1320), .B0(n1033), .Y(n1010) );
  OAI31 U1408 ( .A0(n1321), .A1(n1322), .A2(n1309), .B0(n1299), .Y(n1033) );
  NOR4B U1409 ( .AN(n1323), .B(\r657/A[14] ), .C(\r657/A[15] ), .D(
        \r657/A[13] ), .Y(n1299) );
  NOR2B U1410 ( .AN(\u_score_disp/N199 ), .B(n837), .Y(\r657/A[13] ) );
  NOR2B U1411 ( .AN(\u_score_disp/N201 ), .B(n837), .Y(\r657/A[15] ) );
  NOR2B U1412 ( .AN(\u_score_disp/N200 ), .B(n837), .Y(\r657/A[14] ) );
  NOR3 U1413 ( .A(\r657/A[11] ), .B(\r657/A[12] ), .C(\r657/A[10] ), .Y(n1323)
         );
  NOR2B U1414 ( .AN(\u_score_disp/N196 ), .B(n837), .Y(\r657/A[10] ) );
  NOR2B U1415 ( .AN(\u_score_disp/N198 ), .B(n837), .Y(\r657/A[12] ) );
  NOR2B U1416 ( .AN(\u_score_disp/N197 ), .B(n837), .Y(\r657/A[11] ) );
  NOR2B U1417 ( .AN(n1325), .B(\r657/A[7] ), .Y(n1322) );
  NOR2B U1418 ( .AN(n1302), .B(n1314), .Y(n1320) );
  AOI31 U1419 ( .A0(\r657/A[6] ), .A1(n1305), .A2(\r657/A[7] ), .B0(
        \r657/A[8] ), .Y(n1314) );
  OR3 U1420 ( .A(\r657/A[5] ), .B(\u_score_disp/rem1 [3]), .C(\r657/A[4] ), 
        .Y(n1305) );
  AOI2BB1 U1421 ( .A0N(n1326), .A1N(n1303), .B0(\r657/A[9] ), .Y(n1302) );
  NAND2B U1422 ( .AN(n1309), .B(\r657/A[7] ), .Y(n1303) );
  NOR2B U1423 ( .AN(n1325), .B(\r657/A[4] ), .Y(n1326) );
  NOR2B U1424 ( .AN(n1307), .B(\r657/A[5] ), .Y(n1325) );
  INV U1425 ( .A(\r657/A[6] ), .Y(n1307) );
  AOI31 U1426 ( .A0(n1306), .A1(n1327), .A2(n1309), .B0(n1321), .Y(n1312) );
  INV U1427 ( .A(\r657/A[9] ), .Y(n1321) );
  MX2 U1428 ( .A(\u_score_disp/N195 ), .B(score_reg[9]), .S0(n837), .Y(
        \r657/A[9] ) );
  INV U1429 ( .A(\r657/A[8] ), .Y(n1309) );
  MX2 U1430 ( .A(\u_score_disp/N194 ), .B(score_reg[8]), .S0(n837), .Y(
        \r657/A[8] ) );
  NAND2B U1431 ( .AN(n1328), .B(\r657/A[6] ), .Y(n1327) );
  MX2 U1432 ( .A(\u_score_disp/N192 ), .B(score_reg[6]), .S0(n837), .Y(
        \r657/A[6] ) );
  AOI21 U1433 ( .A0(\u_score_disp/rem1 [3]), .A1(\r657/A[4] ), .B0(\r657/A[5] ), .Y(n1328) );
  MX2 U1434 ( .A(\u_score_disp/N191 ), .B(score_reg[5]), .S0(n837), .Y(
        \r657/A[5] ) );
  MX2 U1435 ( .A(\u_score_disp/N190 ), .B(score_reg[4]), .S0(n837), .Y(
        \r657/A[4] ) );
  MX2 U1436 ( .A(\u_score_disp/N189 ), .B(score_reg[3]), .S0(n837), .Y(
        \u_score_disp/rem1 [3]) );
  INV U1437 ( .A(\r657/A[7] ), .Y(n1306) );
  MX2 U1438 ( .A(\u_score_disp/N193 ), .B(score_reg[7]), .S0(n837), .Y(
        \r657/A[7] ) );
  NOR4BB U1439 ( .AN(n1296), .BN(n1295), .C(n824), .D(n830), .Y(n1324) );
  AOI21 U1440 ( .A0(n1329), .A1(n1330), .B0(n824), .Y(n1011) );
  OR2 U1441 ( .A(n1331), .B(n1332), .Y(n1330) );
  INV U1442 ( .A(n1017), .Y(n1295) );
  OAI221 U1443 ( .A0(n1331), .A1(n1333), .B0(n1334), .B1(n824), .C0(n1335), 
        .Y(n1017) );
  NOR3B U1444 ( .AN(n1247), .B(score_reg[15]), .C(n1336), .Y(n1335) );
  AOI2BB1 U1445 ( .A0N(n1337), .A1N(n1338), .B0(n1246), .Y(n1336) );
  INV U1446 ( .A(score_reg[13]), .Y(n1246) );
  OAI31 U1447 ( .A0(n1238), .A1(n1339), .A2(n1340), .B0(n1341), .Y(n1338) );
  INV U1448 ( .A(score_reg[14]), .Y(n1247) );
  AOI32 U1449 ( .A0(score_reg[11]), .A1(n1342), .A2(score_reg[12]), .B0(n1343), 
        .B1(n1329), .Y(n1334) );
  OAI2BB1 U1450 ( .A0N(n1244), .A1N(n1344), .B0(score_reg[12]), .Y(n1329) );
  OAI21 U1451 ( .A0(n1345), .A1(n1346), .B0(score_reg[10]), .Y(n1344) );
  NOR4BB U1452 ( .AN(score_reg[4]), .BN(score_reg[5]), .C(n1340), .D(n1239), 
        .Y(n1345) );
  OAI2BB2 U1453 ( .B0(n1347), .B1(n1245), .A0N(n1348), .A1N(n1332), .Y(n1343)
         );
  INV U1454 ( .A(n1349), .Y(n1332) );
  OAI31 U1455 ( .A0(n1350), .A1(n1351), .A2(n1243), .B0(n1352), .Y(n1349) );
  NOR2B U1456 ( .AN(n1244), .B(score_reg[12]), .Y(n1352) );
  OAI31 U1457 ( .A0(n1238), .A1(n1339), .A2(n1350), .B0(n1341), .Y(n1348) );
  NOR3B U1458 ( .AN(n1244), .B(score_reg[12]), .C(score_reg[10]), .Y(n1341) );
  INV U1459 ( .A(n1353), .Y(n1350) );
  NOR2B U1460 ( .AN(n1243), .B(n1354), .Y(n1347) );
  AOI21 U1461 ( .A0(n1339), .A1(n1355), .B0(n1356), .Y(n1354) );
  NOR2B U1462 ( .AN(n1236), .B(score_reg[4]), .Y(n1339) );
  OAI2BB1 U1463 ( .A0N(n1357), .A1N(n1358), .B0(n1243), .Y(n1342) );
  OAI31 U1464 ( .A0(n1239), .A1(n1351), .A2(n1359), .B0(n1240), .Y(n1358) );
  INV U1465 ( .A(score_reg[7]), .Y(n1240) );
  NOR2B U1466 ( .AN(n1236), .B(score_reg[5]), .Y(n1359) );
  INV U1467 ( .A(score_reg[3]), .Y(n1236) );
  NOR2B U1468 ( .AN(n1237), .B(score_reg[5]), .Y(n1351) );
  INV U1469 ( .A(score_reg[4]), .Y(n1237) );
  OAI31 U1470 ( .A0(n1360), .A1(score_reg[10]), .A2(n1353), .B0(score_reg[11]), 
        .Y(n1333) );
  NOR2B U1471 ( .AN(score_reg[6]), .B(n1356), .Y(n1353) );
  NOR4BB U1472 ( .AN(score_reg[4]), .BN(score_reg[3]), .C(n1356), .D(n1238), 
        .Y(n1360) );
  INV U1473 ( .A(score_reg[5]), .Y(n1238) );
  INV U1474 ( .A(n1021), .Y(n1296) );
  NOR2B U1475 ( .AN(n1331), .B(n824), .Y(n1021) );
  NOR4B U1476 ( .AN(n1232), .B(score_reg[13]), .C(score_reg[14]), .D(n1361), 
        .Y(n1297) );
  NOR4BB U1477 ( .AN(score_reg[10]), .BN(n1337), .C(n1244), .D(n1245), .Y(
        n1361) );
  INV U1478 ( .A(score_reg[11]), .Y(n1244) );
  OAI21 U1479 ( .A0(n1340), .A1(n1239), .B0(n1356), .Y(n1337) );
  INV U1480 ( .A(score_reg[15]), .Y(n1232) );
  OAI31 U1481 ( .A0(n1362), .A1(n1355), .A2(n1356), .B0(n1245), .Y(n1331) );
  INV U1482 ( .A(score_reg[12]), .Y(n1245) );
  INV U1483 ( .A(n1346), .Y(n1356) );
  NOR2B U1484 ( .AN(score_reg[7]), .B(n1340), .Y(n1346) );
  INV U1485 ( .A(n1357), .Y(n1340) );
  NOR2 U1486 ( .A(n1241), .B(n1242), .Y(n1357) );
  INV U1487 ( .A(score_reg[9]), .Y(n1242) );
  INV U1488 ( .A(score_reg[8]), .Y(n1241) );
  NOR2B U1489 ( .AN(n1239), .B(score_reg[5]), .Y(n1355) );
  INV U1490 ( .A(score_reg[6]), .Y(n1239) );
  NAND2B U1491 ( .AN(n1243), .B(score_reg[11]), .Y(n1362) );
  INV U1492 ( .A(score_reg[10]), .Y(n1243) );
  INV U1493 ( .A(n1363), .Y(mul_F) );
  NOR4BB U1494 ( .AN(n973), .BN(n967), .C(n1364), .D(n1365), .Y(n1363) );
  NOR4B U1495 ( .AN(n971), .B(n1366), .C(n958), .D(n961), .Y(n973) );
  NOR3B U1496 ( .AN(multiplier[3]), .B(n1367), .C(n1216), .Y(n958) );
  NAND3B U1497 ( .AN(n1368), .B(n971), .C(n967), .Y(mul_C) );
  NAND2 U1498 ( .A(n1217), .B(n1369), .Y(n967) );
  NOR3 U1499 ( .A(n963), .B(n959), .C(n956), .Y(n971) );
  NOR2B U1500 ( .AN(n1264), .B(n1219), .Y(n956) );
  NOR3B U1501 ( .AN(n1369), .B(multiplier[0]), .C(n1216), .Y(n963) );
  OR3 U1502 ( .A(n1368), .B(n959), .C(n962), .Y(mul_B) );
  NOR3B U1503 ( .AN(n965), .B(multiplier[3]), .C(multiplier[0]), .Y(n962) );
  NOR2B U1504 ( .AN(n965), .B(n966), .Y(n959) );
  INV U1505 ( .A(n1366), .Y(n966) );
  OAI211 U1506 ( .A0(multiplier[2]), .A1(n1370), .B0(n970), .C0(n1371), .Y(
        n1368) );
  NOR2 U1507 ( .A(n960), .B(n961), .Y(n1371) );
  NOR3B U1508 ( .AN(n1367), .B(multiplier[1]), .C(multiplier[0]), .Y(n961) );
  NOR3B U1509 ( .AN(n1369), .B(n1265), .C(n1216), .Y(n960) );
  NOR3B U1510 ( .AN(n968), .B(n955), .C(n1365), .Y(n970) );
  NOR3B U1511 ( .AN(n1369), .B(multiplier[1]), .C(multiplier[0]), .Y(n1365) );
  NOR2B U1512 ( .AN(multiplier[2]), .B(multiplier[3]), .Y(n1369) );
  NOR3B U1513 ( .AN(n1217), .B(n1367), .C(n1219), .Y(n955) );
  AOI221 U1514 ( .A0(n1366), .A1(n1372), .B0(n1219), .B1(n1264), .C0(n1364), 
        .Y(n968) );
  NOR3B U1515 ( .AN(n1217), .B(multiplier[2]), .C(n1219), .Y(n1364) );
  NOR2B U1516 ( .AN(n965), .B(n1265), .Y(n1264) );
  INV U1517 ( .A(multiplier[0]), .Y(n1265) );
  NOR2B U1518 ( .AN(n1367), .B(n1216), .Y(n965) );
  INV U1519 ( .A(multiplier[1]), .Y(n1216) );
  INV U1520 ( .A(multiplier[3]), .Y(n1219) );
  NOR2B U1521 ( .AN(n1367), .B(multiplier[1]), .Y(n1372) );
  INV U1522 ( .A(multiplier[2]), .Y(n1367) );
  NOR2B U1523 ( .AN(multiplier[3]), .B(multiplier[0]), .Y(n1366) );
  INV U1524 ( .A(n1217), .Y(n1370) );
  NOR2B U1525 ( .AN(multiplier[0]), .B(multiplier[1]), .Y(n1217) );
  INV U1526 ( .A(n1373), .Y(lvl_F) );
  NOR4BB U1527 ( .AN(n952), .BN(n946), .C(n1374), .D(n1375), .Y(n1373) );
  NOR4B U1528 ( .AN(n950), .B(n1376), .C(n937), .D(n940), .Y(n952) );
  NOR3B U1529 ( .AN(level[3]), .B(n1377), .C(n1209), .Y(n937) );
  NAND3B U1530 ( .AN(n1378), .B(n950), .C(n946), .Y(lvl_C) );
  NAND2 U1531 ( .A(n1210), .B(n1379), .Y(n946) );
  NOR3 U1532 ( .A(n942), .B(n938), .C(n935), .Y(n950) );
  NOR2B U1533 ( .AN(n1267), .B(n1212), .Y(n935) );
  NOR3B U1534 ( .AN(n1379), .B(level[0]), .C(n1209), .Y(n942) );
  OR3 U1535 ( .A(n1378), .B(n938), .C(n941), .Y(lvl_B) );
  NOR3B U1536 ( .AN(n944), .B(level[3]), .C(level[0]), .Y(n941) );
  NOR2B U1537 ( .AN(n944), .B(n945), .Y(n938) );
  INV U1538 ( .A(n1376), .Y(n945) );
  OAI211 U1539 ( .A0(level[2]), .A1(n1380), .B0(n949), .C0(n1381), .Y(n1378)
         );
  NOR2 U1540 ( .A(n939), .B(n940), .Y(n1381) );
  NOR3B U1541 ( .AN(n1377), .B(level[1]), .C(level[0]), .Y(n940) );
  NOR3B U1542 ( .AN(n1379), .B(n1268), .C(n1209), .Y(n939) );
  NOR3B U1543 ( .AN(n947), .B(n934), .C(n1375), .Y(n949) );
  NOR3B U1544 ( .AN(n1379), .B(level[1]), .C(level[0]), .Y(n1375) );
  NOR2B U1545 ( .AN(level[2]), .B(level[3]), .Y(n1379) );
  NOR3B U1546 ( .AN(n1210), .B(n1377), .C(n1212), .Y(n934) );
  AOI221 U1547 ( .A0(n1376), .A1(n1382), .B0(n1212), .B1(n1267), .C0(n1374), 
        .Y(n947) );
  NOR3B U1548 ( .AN(n1210), .B(level[2]), .C(n1212), .Y(n1374) );
  NOR2B U1549 ( .AN(n944), .B(n1268), .Y(n1267) );
  INV U1550 ( .A(level[0]), .Y(n1268) );
  NOR2B U1551 ( .AN(n1377), .B(n1209), .Y(n944) );
  INV U1552 ( .A(level[1]), .Y(n1209) );
  INV U1553 ( .A(level[3]), .Y(n1212) );
  NOR2B U1554 ( .AN(n1377), .B(level[1]), .Y(n1382) );
  INV U1555 ( .A(level[2]), .Y(n1377) );
  NOR2B U1556 ( .AN(level[3]), .B(level[0]), .Y(n1376) );
  INV U1557 ( .A(n1210), .Y(n1380) );
  NOR2B U1558 ( .AN(level[0]), .B(level[1]), .Y(n1210) );
  OR2 U1559 ( .A(n1383), .B(n1384), .Y(hit_led) );
  OAI221 U1560 ( .A0(n1180), .A1(n1227), .B0(n1192), .B1(n1225), .C0(n1385), 
        .Y(n1384) );
  AOI2BB2 U1561 ( .B0(mole5_led), .B1(mole_btns_db[4]), .A0N(n1270), .A1N(
        n1168), .Y(n1385) );
  INV U1562 ( .A(mole_btns_db[5]), .Y(n1168) );
  INV U1563 ( .A(mole6_led), .Y(n1270) );
  INV U1564 ( .A(mole8_led), .Y(n1225) );
  INV U1565 ( .A(mole_btns_db[7]), .Y(n1192) );
  INV U1566 ( .A(mole7_led), .Y(n1227) );
  INV U1567 ( .A(mole_btns_db[6]), .Y(n1180) );
  OAI221 U1568 ( .A0(n1132), .A1(n1230), .B0(n1144), .B1(n1229), .C0(n1386), 
        .Y(n1383) );
  AOI2BB2 U1569 ( .B0(mole_btns_db[1]), .B1(mole2_led), .A0N(n1224), .A1N(
        n1108), .Y(n1386) );
  INV U1570 ( .A(mole_btns_db[0]), .Y(n1108) );
  INV U1571 ( .A(mole1_led), .Y(n1224) );
  INV U1572 ( .A(mole4_led), .Y(n1229) );
  INV U1573 ( .A(mole_btns_db[3]), .Y(n1144) );
  INV U1574 ( .A(mole3_led), .Y(n1230) );
  INV U1575 ( .A(mole_btns_db[2]), .Y(n1132) );
  NOR3B U1576 ( .AN(state[0]), .B(n869), .C(state[1]), .Y(game_over_led) );
  INV U1577 ( .A(state[2]), .Y(n869) );
endmodule

