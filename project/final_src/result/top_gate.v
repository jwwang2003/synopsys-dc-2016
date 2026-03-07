/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : L-2016.03-SP1
// Date      : Sat Mar  7 11:53:34 2026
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
  wire   start_btn_db, start_btn_db_d, us_done, ic_timeout, \next_state[2] ,
         \db_start/sync_ff1 , \db_start/sync_ff2 , \db_mole1/sync_ff1 ,
         \db_mole1/sync_ff2 , \db_mole2/sync_ff1 , \db_mole2/sync_ff2 ,
         \db_mole3/sync_ff1 , \db_mole3/sync_ff2 , \db_mole4/sync_ff1 ,
         \db_mole4/sync_ff2 , \db_mole5/sync_ff1 , \db_mole5/sync_ff2 ,
         \db_mole6/sync_ff1 , \db_mole6/sync_ff2 , \db_mole7/sync_ff1 ,
         \db_mole7/sync_ff2 , \db_mole8/sync_ff1 , \db_mole8/sync_ff2 ,
         \u_prng/feedback , \u_us/N48 , \u_us/searching , \u_interval_cnt/N89 ,
         \u_interval_cnt/done , \u_score_disp/N653 , \u_score_disp/N652 ,
         \u_score_disp/N651 , \u_score_disp/N650 , \u_score_disp/N649 ,
         \u_score_disp/N648 , \u_score_disp/N188 , \u_score_disp/N187 ,
         \u_score_disp/N186 , n414, n415, n416, n417, n418, n419, n420, n421,
         n422, n423, n424, n430, n431, n432, n433, n434, n435, n436, n437,
         n438, n439, n440, n441, n442, n443, n444, n445, n446, n447, n448,
         n450, n451, n452, n453, n454, n455, n456, n457, n458, n459, n460,
         n461, n462, n463, n464, n466, n467, n468, n470, n471, n472, n474,
         n2576, n844, n902, n903, n905, n1033, n1034, n1153, n1154, n1158,
         n1242, n1243, n1244, n1245, n1246, n1247, n1248, n1249, n1250, n1251,
         n1252, n1253, n1254, n1255, n1256, n1257, n1313, n1331, n1348, n1888,
         n1889, n1890, n1891, n1892, n1893, n1894, n1895, n1896, n1897, n1898,
         n1899, n1900, n1902, n1903, n1904, n1905, n1906, n1907, n1908, n1909,
         n1910, n1911, n1912, n1913, n1914, n1915, n1916, n1917, n1918, n1919,
         n1920, n1921, n1922, n1923, n1924, n1925, n1926, n1927, n1928, n1929,
         n1930, n1931, n1932, n1933, n1934, n1935, n1936, n1937, n1938, n1939,
         n1940, n1941, n1942, n1943, n1944, n1946, n1947, n1948, n1949, n1950,
         n1951, n1952, n1953, n1954, n1955, n1956, n1957, n1958, n1959, n1960,
         n1961, n1962, n1963, n1964, n1965, n1966, n1967, n1968, n1969, n1970,
         n1971, n1972, n1973, n1974, n1975, n1976, n1977, n1978, n1979, n1980,
         n1981, n1982, n1983, n1984, n1985, n1986, n1987, n1988, n1989, n1990,
         n1991, n1992, n1993, n1994, n1995, n1996, n1997, n1998, n1999, n2000,
         n2001, n2002, n2003, n2004, n2005, n2006, n2007, n2008, n2009, n2010,
         n2011, n2013, n2014, n2015, n2016, n2017, n2018, n2019, n2020, n2021,
         n2022, n2023, n2024, n2025, n2026, n2027, n2028, n2029, n2030, n2031,
         n2032, n2033, n2034, n2036, n2037, n2038, n2039, n2040, n2041, n2042,
         n2043, n2044, n2045, n2046, n2047, n2048, n2049, n2050, n2051, n2052,
         n2053, n2054, n2055, n2056, n2057, n2058, n2059, n2060, n2061, n2062,
         n2063, n2064, n2065, n2066, n2067, n2068, n2069, n2070, n2071, n2072,
         n2073, n2074, n2075, n2076, n2077, n2078, n2079, n2080, n2081, n2082,
         n2084, n2085, n2086, n2087, n2089, n2090, n2091, n2092, n2093, n2094,
         n2095, n2096, n2097, n2098, n2099, n2100, n2101, n2102, n2103, n2104,
         n2105, n2106, n2107, n2108, n2109, n2110, n2111, n2112, n2113, n2114,
         n2115, n2116, n2117, n2118, n2119, n2120, n2121, n2122, n2123, n2124,
         n2125, n2126, n2127, n2128, n2129, n2130, n2131, n2132, n2133, n2134,
         n2135, n2136, n2137, n2138, n2139, n2140, n2141, n2142, n2143, n2144,
         n2145, n2146, n2147, n2148, n2149, n2150, n2151, n2152, n2153, n2154,
         n2155, n2156, n2158, n2159, n2160, n2161, n2162, n2163, n2165, n2166,
         n2167, n2168, n2169, n2170, n2171, n2172, n2173, n2174, n2175, n2176,
         n2177, n2178, n2179, n2180, n2181, n2182, n2183, n2184, n2185, n2186,
         n2187, n2188, n2190, n2191, n2192, n2193, n2194, n2195, n2196, n2197,
         n2198, n2200, n2201, n2202, n2203, n2204, n2205, n2206, n2207, n2208,
         n2209, n2210, n2211, n2212, n2213, n2214, n2215, n2216, n2218, n2219,
         n2220, n2221, n2222, n2223, n2224, n2225, n2226, n2227, n2228, n2229,
         n2230, n2231, n2232, n2233, n2234, n2235, n2236, n2237, n2238, n2239,
         n2240, n2241, n2242, n2243, n2244, n2245, n2246, n2247, n2248, n2249,
         n2250, n2251, n2252, n2253, n2254, n2255, n2256, n2257, n2258, n2259,
         n2260, n2261, n2262, n2263, n2264, n2265, n2266, n2267, n2268, n2269,
         n2270, n2271, n2272, n2273, n2274, n2275, n2276, n2277, n2278, n2279,
         n2280, n2281, n2282, n2283, n2284, n2285, n2286, n2287, n2288, n2289,
         n2290, n2291, n2292, n2293, n2294, n2295, n2296, n2297, n2298, n2299,
         n2300, n2301, n2302, n2303, n2304, n2305, n2306, n2307, n2308, n2309,
         n2310, n2311, n2312, n2313, n2314, n2315, n2316, n2317, n2318, n2319,
         n2320, n2321, n2322, n2323, n2324, n2325, n2326, n2327, n2328, n2329,
         n2330, n2331, n2332, n2333, n2334, n2335, n2336, n2337, n2338, n2339,
         n2340, n2341, n2342, n2343, n2344, n2345, n2346, n2347, n2348, n2349,
         n2350, n2351, n2352, n2353, n2354, n2355, n2356, n2357, n2358, n2359,
         n2360, n2361, n2362, n2363, n2364, n2365, n2366, n2367, n2368, n2369,
         n2370, n2371, n2372, n2373, n2374, n2375, n2376, n2377, n2378, n2379,
         n2380, n2381, n2382, n2383, n2384, n2385, n2386, n2387, n2388, n2389,
         n2390, n2391, n2392, n2393, n2394, n2395, n2396, n2397, n2398, n2399,
         n2400, n2401, n2402, n2403, n2404, n2405, n2406, n2407, n2408, n2409,
         n2410, n2411, n2412, n2413, n2414, n2415, n2416, n2417, n2418, n2419,
         n2420, n2421, n2422, n2423, n2424, n2425, n2426, n2427, n2428, n2429,
         n2430, n2431, n2432, n2433, n2434, n2435, n2436, n2437, n2438, n2439,
         n2440, n2441, n2442, n2443, n2444, n2445, n2446, n2447, n2448, n2449,
         n2450, n2451, n2452, n2454, n2455, n2456, n2457, n2458, n2459, n2460,
         n2461, n2462, n2463, n2464, n2465, n2466, n2467, n2468, n2469, n2470,
         n2471, n2472, n2473, n2474, n2475, n2476, n2477, n2478, n2479, n2480,
         n2481, n2482, n2483, n2484, n2485, n2486, n2487, n2488, n2489, n2490,
         n2491, n2492, n2493, n2494, n2495, n2496, n2497, n2498, n2499, n2500,
         n2501, n2502, n2503, n2504, n2505, n2506, n2507, n2508, n2509, n2511,
         n2512, n2513, n2514, n2515, n2516, n2517, n2518, n2519, n2520, n2521,
         n2522, n2523, n2524, n2525, n2526, n2527, n2528, n2529, n2530, n2531,
         n2532, n2533, n2534, n2535, n2536, n2537, n2538, n2540, n2541, n2542,
         n2543, n2545, n2546, n2547, n2548, n2549, n2550, n2551, n2552, n2553,
         n2554, n2555, n2556, n2557, n2558, n2559, n2560, n2561, n2562, n2563,
         n2564, n2565, n2566, n2567, n2569, n2570, n2571, n2572, n2573, n2574,
         n2575, n2577, n2578;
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
  DFFRHQ \db_start/button_out_reg  ( .D(n1888), .CK(clk), .RN(rstn), .Q(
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
  DFFRHQ \db_mole1/button_out_reg  ( .D(n1891), .CK(clk), .RN(rstn), .Q(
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
  DFFRHQ \db_mole2/button_out_reg  ( .D(n1892), .CK(clk), .RN(rstn), .Q(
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
  DFFRHQ \db_mole3/button_out_reg  ( .D(n1893), .CK(clk), .RN(rstn), .Q(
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
  DFFRHQ \db_mole4/button_out_reg  ( .D(n1894), .CK(clk), .RN(rstn), .Q(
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
  DFFRHQ \db_mole5/button_out_reg  ( .D(n1895), .CK(clk), .RN(rstn), .Q(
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
  DFFRHQ \db_mole6/button_out_reg  ( .D(n1896), .CK(clk), .RN(rstn), .Q(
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
  DFFRHQ \db_mole7/button_out_reg  ( .D(n1897), .CK(clk), .RN(rstn), .Q(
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
  DFFRHQ \db_mole8/button_out_reg  ( .D(n1898), .CK(clk), .RN(rstn), .Q(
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
  DFFHQ \u_interval_cnt/div_cnt_reg[14]  ( .D(n1242), .CK(clk), .Q(
        \u_interval_cnt/div_cnt [14]) );
  DFFHQ \u_interval_cnt/count_reg[1]  ( .D(n432), .CK(clk), .Q(ic_count[1]) );
  DFFHQ \u_interval_cnt/timeout_reg  ( .D(\u_interval_cnt/N89 ), .CK(clk), .Q(
        ic_timeout) );
  DFFRHQ \state_reg[2]  ( .D(\next_state[2] ), .CK(clk), .RN(rstn), .Q(
        state[2]) );
  DFFRHQ \state_reg[0]  ( .D(n1890), .CK(clk), .RN(rstn), .Q(state[0]) );
  DFFRHQ \state_reg[1]  ( .D(n1889), .CK(clk), .RN(rstn), .Q(state[1]) );
  DFFSHQ \time_interval_reg[1]  ( .D(n474), .CK(clk), .SN(rstn), .Q(
        time_interval[1]) );
  DFFSHQ \time_interval_reg[2]  ( .D(n1257), .CK(clk), .SN(rstn), .Q(
        time_interval[2]) );
  DFFSHQ \multiplier_reg[0]  ( .D(n468), .CK(clk), .SN(rstn), .Q(multiplier[0]) );
  DFFRHQ \multiplier_reg[1]  ( .D(n467), .CK(clk), .RN(rstn), .Q(multiplier[1]) );
  DFFRHQ \multiplier_reg[2]  ( .D(n466), .CK(clk), .RN(rstn), .Q(multiplier[2]) );
  DFFRHQ \multiplier_reg[3]  ( .D(n1899), .CK(clk), .RN(rstn), .Q(
        multiplier[3]) );
  DFFSHQ \level_reg[0]  ( .D(n472), .CK(clk), .SN(rstn), .Q(level[0]) );
  DFFRHQ \level_reg[1]  ( .D(n471), .CK(clk), .RN(rstn), .Q(level[1]) );
  DFFRHQ \level_reg[2]  ( .D(n470), .CK(clk), .RN(rstn), .Q(level[2]) );
  DFFRHQ \level_reg[3]  ( .D(n1900), .CK(clk), .RN(rstn), .Q(level[3]) );
  DFFRHQ \u_us/searching_reg  ( .D(n461), .CK(clk), .RN(n2575), .Q(
        \u_us/searching ) );
  DFFHQ \u_us/potential_number_reg[2]  ( .D(n462), .CK(clk), .Q(
        \u_us/potential_number [2]) );
  DFFHQ \u_us/potential_number_reg[1]  ( .D(n463), .CK(clk), .Q(
        \u_us/potential_number [1]) );
  DFFHQ \u_us/potential_number_reg[0]  ( .D(n464), .CK(clk), .Q(
        \u_us/potential_number [0]) );
  DFFRHQ \u_us/done_reg  ( .D(n2555), .CK(clk), .RN(n2575), .Q(us_done) );
  DFFHQ \u_interval_cnt/done_reg  ( .D(n431), .CK(clk), .Q(
        \u_interval_cnt/done ) );
  DFFHQ \u_interval_cnt/count_reg[0]  ( .D(n430), .CK(clk), .Q(ic_count[0]) );
  DFFHQ \u_interval_cnt/count_reg[2]  ( .D(n433), .CK(clk), .Q(ic_count[2]) );
  DFFRHQ \u_us/selected_number_reg[0]  ( .D(n460), .CK(clk), .RN(n2575), .Q(
        us_selected_number[0]) );
  DFFRHQ \u_us/selected_number_reg[1]  ( .D(n459), .CK(clk), .RN(n2575), .Q(
        us_selected_number[1]) );
  DFFRHQ \u_us/selected_number_reg[2]  ( .D(n458), .CK(clk), .RN(n2575), .Q(
        us_selected_number[2]) );
  DFFRHQ \mole_pattern_reg[0]  ( .D(n457), .CK(clk), .RN(rstn), .Q(mole1_led)
         );
  DFFRHQ \mole_pattern_reg[1]  ( .D(n450), .CK(clk), .RN(rstn), .Q(mole2_led)
         );
  DFFRHQ \mole_pattern_reg[2]  ( .D(n451), .CK(clk), .RN(rstn), .Q(mole3_led)
         );
  DFFRHQ \mole_pattern_reg[3]  ( .D(n452), .CK(clk), .RN(rstn), .Q(mole4_led)
         );
  DFFRHQ \mole_pattern_reg[4]  ( .D(n453), .CK(clk), .RN(rstn), .Q(mole5_led)
         );
  DFFRHQ \mole_pattern_reg[5]  ( .D(n454), .CK(clk), .RN(rstn), .Q(mole6_led)
         );
  DFFRHQ \mole_pattern_reg[6]  ( .D(n455), .CK(clk), .RN(rstn), .Q(mole7_led)
         );
  DFFRHQ \mole_pattern_reg[7]  ( .D(n456), .CK(clk), .RN(rstn), .Q(mole8_led)
         );
  DFFRHQ \score_reg_reg[15]  ( .D(n1313), .CK(clk), .RN(rstn), .Q(
        score_reg[15]) );
  DFFRHQ \score_reg_reg[0]  ( .D(n448), .CK(clk), .RN(rstn), .Q(
        \u_score_disp/N186 ) );
  DFFRHQ \score_reg_reg[1]  ( .D(n447), .CK(clk), .RN(rstn), .Q(
        \u_score_disp/N187 ) );
  DFFRHQ \score_reg_reg[2]  ( .D(n446), .CK(clk), .RN(rstn), .Q(
        \u_score_disp/N188 ) );
  DFFRHQ \score_reg_reg[3]  ( .D(n445), .CK(clk), .RN(rstn), .Q(score_reg[3])
         );
  DFFRHQ \score_reg_reg[4]  ( .D(n444), .CK(clk), .RN(rstn), .Q(score_reg[4])
         );
  DFFRHQ \score_reg_reg[5]  ( .D(n443), .CK(clk), .RN(rstn), .Q(score_reg[5])
         );
  DFFRHQ \score_reg_reg[6]  ( .D(n442), .CK(clk), .RN(rstn), .Q(score_reg[6])
         );
  DFFRHQ \score_reg_reg[7]  ( .D(n441), .CK(clk), .RN(rstn), .Q(score_reg[7])
         );
  DFFRHQ \score_reg_reg[8]  ( .D(n440), .CK(clk), .RN(rstn), .Q(score_reg[8])
         );
  DFFRHQ \score_reg_reg[9]  ( .D(n439), .CK(clk), .RN(rstn), .Q(score_reg[9])
         );
  DFFRHQ \score_reg_reg[10]  ( .D(n438), .CK(clk), .RN(rstn), .Q(score_reg[10]) );
  DFFRHQ \score_reg_reg[11]  ( .D(n437), .CK(clk), .RN(rstn), .Q(score_reg[11]) );
  DFFRHQ \score_reg_reg[12]  ( .D(n436), .CK(clk), .RN(rstn), .Q(score_reg[12]) );
  DFFRHQ \score_reg_reg[13]  ( .D(n435), .CK(clk), .RN(rstn), .Q(score_reg[13]) );
  DFFRHQ \score_reg_reg[14]  ( .D(n434), .CK(clk), .RN(rstn), .Q(score_reg[14]) );
  DFFRHQ \u_us/selected_mask_reg[7]  ( .D(n423), .CK(clk), .RN(n2575), .Q(
        \u_us/selected_mask [7]) );
  DFFRHQ \u_us/selected_mask_reg[6]  ( .D(n422), .CK(clk), .RN(n2575), .Q(
        \u_us/selected_mask [6]) );
  DFFRHQ \u_us/selected_mask_reg[5]  ( .D(n421), .CK(clk), .RN(n2575), .Q(
        \u_us/selected_mask [5]) );
  DFFRHQ \u_us/selected_mask_reg[4]  ( .D(n420), .CK(clk), .RN(n2575), .Q(
        \u_us/selected_mask [4]) );
  DFFRHQ \u_us/selected_mask_reg[3]  ( .D(n419), .CK(clk), .RN(n2575), .Q(
        \u_us/selected_mask [3]) );
  DFFRHQ \u_us/selected_mask_reg[2]  ( .D(n418), .CK(clk), .RN(n2575), .Q(
        \u_us/selected_mask [2]) );
  DFFRHQ \u_us/selected_mask_reg[1]  ( .D(n417), .CK(clk), .RN(n2575), .Q(
        \u_us/selected_mask [1]) );
  DFFRHQ \u_us/selected_mask_reg[0]  ( .D(n416), .CK(clk), .RN(n2575), .Q(
        \u_us/selected_mask [0]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[0]  ( .D(n1256), .CK(clk), .Q(
        \u_interval_cnt/div_cnt [0]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[1]  ( .D(n1255), .CK(clk), .Q(
        \u_interval_cnt/div_cnt [1]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[2]  ( .D(n1254), .CK(clk), .Q(
        \u_interval_cnt/div_cnt [2]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[3]  ( .D(n1253), .CK(clk), .Q(
        \u_interval_cnt/div_cnt [3]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[4]  ( .D(n1252), .CK(clk), .Q(
        \u_interval_cnt/div_cnt [4]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[5]  ( .D(n1251), .CK(clk), .Q(
        \u_interval_cnt/div_cnt [5]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[6]  ( .D(n1250), .CK(clk), .Q(
        \u_interval_cnt/div_cnt [6]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[7]  ( .D(n1249), .CK(clk), .Q(
        \u_interval_cnt/div_cnt [7]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[8]  ( .D(n1248), .CK(clk), .Q(
        \u_interval_cnt/div_cnt [8]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[9]  ( .D(n1247), .CK(clk), .Q(
        \u_interval_cnt/div_cnt [9]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[10]  ( .D(n1246), .CK(clk), .Q(
        \u_interval_cnt/div_cnt [10]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[11]  ( .D(n1245), .CK(clk), .Q(
        \u_interval_cnt/div_cnt [11]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[12]  ( .D(n1244), .CK(clk), .Q(
        \u_interval_cnt/div_cnt [12]) );
  DFFHQ \u_interval_cnt/div_cnt_reg[13]  ( .D(n1243), .CK(clk), .Q(
        \u_interval_cnt/div_cnt [13]) );
  DFFHQ \u_score_disp/digit_idx_reg[0]  ( .D(n415), .CK(clk), .Q(
        \u_score_disp/digit_idx [0]) );
  DFFHQ \u_score_disp/digit_idx_reg[1]  ( .D(n414), .CK(clk), .Q(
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
  NOR2B U956 ( .AN(state[2]), .B(time_interval[2]), .Y(n844) );
  NOR2B U1022 ( .AN(n905), .B(time_interval[1]), .Y(n902) );
  MX2 U1160 ( .A(n1034), .B(n1331), .S0(time_interval[1]), .Y(n1033) );
  INV U1187 ( .A(time_interval[2]), .Y(n903) );
  OAI2BB2 U1325 ( .B0(n1153), .B1(n1348), .A0N(time_interval[2]), .A1N(n2560), 
        .Y(n433) );
  NOR2B U1330 ( .AN(time_interval[1]), .B(n2561), .Y(n1158) );
  NOR2 U1425 ( .A(n2563), .B(n1903), .Y(\u_score_disp/N653 ) );
  AOI21 U1426 ( .A0(\u_score_disp/scan_cnt [4]), .A1(n1904), .B0(
        \u_score_disp/scan_cnt [5]), .Y(n1903) );
  MX2 U1427 ( .A(n1904), .B(n1905), .S0(\u_score_disp/scan_cnt [4]), .Y(
        \u_score_disp/N652 ) );
  NOR2 U1428 ( .A(n2563), .B(n1904), .Y(n1905) );
  NOR3 U1429 ( .A(n2563), .B(n1904), .C(n1906), .Y(\u_score_disp/N651 ) );
  AOI31 U1430 ( .A0(\u_score_disp/scan_cnt [2]), .A1(
        \u_score_disp/scan_cnt [0]), .A2(\u_score_disp/scan_cnt [1]), .B0(
        \u_score_disp/scan_cnt [3]), .Y(n1906) );
  NOR2B U1431 ( .AN(n1907), .B(n1908), .Y(n1904) );
  MX2 U1432 ( .A(n1907), .B(n1909), .S0(\u_score_disp/scan_cnt [2]), .Y(
        \u_score_disp/N650 ) );
  OAI21 U1433 ( .A0(\u_score_disp/scan_cnt [1]), .A1(n2563), .B0(n1910), .Y(
        n1909) );
  INV U1434 ( .A(\u_score_disp/N648 ), .Y(n1910) );
  NOR2B U1435 ( .AN(\u_score_disp/scan_cnt [1]), .B(n1911), .Y(n1907) );
  MX2 U1436 ( .A(n1912), .B(\u_score_disp/N648 ), .S0(
        \u_score_disp/scan_cnt [1]), .Y(\u_score_disp/N649 ) );
  NOR2 U1437 ( .A(n2563), .B(n1911), .Y(n1912) );
  INV U1438 ( .A(\u_score_disp/scan_cnt [0]), .Y(n1911) );
  NOR2 U1439 ( .A(\u_score_disp/scan_cnt [0]), .B(n2563), .Y(
        \u_score_disp/N648 ) );
  ADDF U1440 ( .A(rnd_out[7]), .B(rnd_out[5]), .CI(n1913), .S(
        \u_prng/feedback ) );
  XOR2 U1441 ( .A(rnd_out[4]), .B(rnd_out[3]), .Y(n1913) );
  NOR3B U1442 ( .AN(n1914), .B(\u_interval_cnt/done ), .C(n1915), .Y(
        \u_interval_cnt/N89 ) );
  MX2 U1443 ( .A(ic_count[1]), .B(n1916), .S0(ic_count[2]), .Y(timer_G) );
  OAI2BB1 U1444 ( .A0N(ic_count[2]), .A1N(n1916), .B0(n1917), .Y(timer_F) );
  INV U1445 ( .A(n1918), .Y(timer_C) );
  NOR3B U1446 ( .AN(ic_count[1]), .B(ic_count[2]), .C(ic_count[0]), .Y(n1918)
         );
  NAND3 U1447 ( .A(ic_count[2]), .B(n1917), .C(n1916), .Y(timer_B) );
  INV U1448 ( .A(n1919), .Y(n1917) );
  NAND2B U1449 ( .AN(timer_D), .B(n1916), .Y(timer_A) );
  OR2 U1450 ( .A(timer_E), .B(n1920), .Y(timer_D) );
  MX2 U1451 ( .A(n1921), .B(n1348), .S0(ic_count[1]), .Y(n1920) );
  NOR2B U1452 ( .AN(ic_count[0]), .B(n1348), .Y(n1921) );
  AOI2BB1 U1453 ( .A0N(ic_count[1]), .A1N(n1348), .B0(ic_count[0]), .Y(timer_E) );
  OAI211 U1454 ( .A0(n2571), .A1(n1923), .B0(n1924), .C0(n1925), .Y(score_G)
         );
  OAI222 U1455 ( .A0(n1926), .A1(n1927), .B0(n1928), .B1(n2571), .C0(n1929), 
        .C1(n2567), .Y(score_F) );
  NOR2B U1456 ( .AN(n2571), .B(n1931), .Y(n1929) );
  OAI22 U1457 ( .A0(n2571), .A1(n1927), .B0(n1932), .B1(n1926), .Y(score_E) );
  NAND2B U1458 ( .AN(n1933), .B(n1924), .Y(score_D) );
  AOI21 U1459 ( .A0(n1928), .A1(n1934), .B0(n1935), .Y(n1924) );
  MX2 U1460 ( .A(n1936), .B(n1927), .S0(n2571), .Y(n1935) );
  NOR2B U1461 ( .AN(n1937), .B(n2567), .Y(n1927) );
  OAI2BB1 U1462 ( .A0N(n2571), .A1N(n2567), .B0(n1938), .Y(n1934) );
  NOR2B U1463 ( .AN(n1925), .B(n1939), .Y(score_C) );
  NOR3B U1464 ( .AN(n1923), .B(n2571), .C(n1932), .Y(n1939) );
  NOR2 U1465 ( .A(n1937), .B(n2567), .Y(n1932) );
  NOR2 U1466 ( .A(n1940), .B(n1931), .Y(n1923) );
  NAND2 U1467 ( .A(n1941), .B(n1936), .Y(n1925) );
  OAI21 U1468 ( .A0(n1937), .A1(n1942), .B0(n1943), .Y(score_B) );
  MX2 U1469 ( .A(n1944), .B(n1938), .S0(n2571), .Y(n1943) );
  XNOR2 U1470 ( .A(n2567), .B(n1941), .Y(n1938) );
  NAND2B U1471 ( .AN(n2567), .B(n1926), .Y(n1944) );
  OAI211 U1472 ( .A0(n2570), .A1(n1946), .B0(n1947), .C0(n1948), .Y(score_A)
         );
  MX2 U1473 ( .A(n1949), .B(n1942), .S0(n2567), .Y(n1948) );
  NOR2B U1474 ( .AN(n2571), .B(n1926), .Y(n1942) );
  INV U1475 ( .A(n1940), .Y(n1949) );
  NOR2 U1476 ( .A(n1937), .B(n1926), .Y(n1940) );
  NOR2 U1477 ( .A(n1936), .B(n1933), .Y(n1947) );
  NOR3 U1478 ( .A(n2567), .B(n2571), .C(n1931), .Y(n1933) );
  NOR2B U1479 ( .AN(n2567), .B(n1928), .Y(n1936) );
  INV U1480 ( .A(n1937), .Y(n1928) );
  NOR2B U1481 ( .AN(n1950), .B(n1951), .Y(n1930) );
  NOR2B U1482 ( .AN(score_sel0), .B(n1952), .Y(n1951) );
  XOR2 U1483 ( .A(\u_score_disp/N187 ), .B(n1953), .Y(n1952) );
  AOI222 U1484 ( .A0(n1954), .A1(score_sel3), .B0(score_sel1), .B1(n1955), 
        .C0(score_sel2), .C1(n1956), .Y(n1950) );
  INV U1485 ( .A(n1957), .Y(n1955) );
  INV U1486 ( .A(n1931), .Y(n1946) );
  NOR2B U1487 ( .AN(n1937), .B(n1941), .Y(n1931) );
  INV U1488 ( .A(n1926), .Y(n1941) );
  OAI2BB1 U1489 ( .A0N(score_sel0), .A1N(n1958), .B0(n1959), .Y(n1926) );
  AOI222 U1490 ( .A0(n1960), .A1(score_sel1), .B0(score_sel2), .B1(n2559), 
        .C0(score_sel3), .C1(n2551), .Y(n1959) );
  INV U1491 ( .A(n1963), .Y(n1960) );
  ADDF U1492 ( .A(n1964), .B(n1965), .CI(n1966), .S(n1958) );
  MX2 U1493 ( .A(n1967), .B(n1968), .S0(n1953), .Y(n1966) );
  OAI21 U1494 ( .A0(n1969), .A1(n1957), .B0(n1970), .Y(n1968) );
  NOR2B U1495 ( .AN(n1957), .B(n1971), .Y(n1967) );
  AOI21 U1496 ( .A0(score_sel0), .A1(n1972), .B0(n1973), .Y(n1937) );
  OAI222 U1497 ( .A0(n1974), .A1(n1975), .B0(n1976), .B1(n1964), .C0(n1977), 
        .C1(n1978), .Y(n1973) );
  INV U1498 ( .A(score_sel3), .Y(n1977) );
  NOR2 U1499 ( .A(n1963), .B(n1979), .Y(n1964) );
  INV U1500 ( .A(score_sel1), .Y(n1976) );
  ADDF U1501 ( .A(n1980), .B(n1981), .CI(n1957), .S(n1972) );
  OAI22 U1502 ( .A0(n1963), .A1(n1982), .B0(n1983), .B1(n1984), .Y(n1957) );
  INV U1503 ( .A(n1979), .Y(n1984) );
  AOI211 U1504 ( .A0(n1985), .A1(n1971), .B0(n1986), .C0(n1987), .Y(n1983) );
  INV U1505 ( .A(n1988), .Y(n1986) );
  NOR2B U1506 ( .AN(n1953), .B(\u_score_disp/N187 ), .Y(n1981) );
  NOR2B U1508 ( .AN(n1989), .B(n1990), .Y(n1922) );
  NOR2B U1509 ( .AN(score_sel1), .B(n1953), .Y(n1990) );
  OAI211 U1510 ( .A0(n1991), .A1(n1988), .B0(n1992), .C0(n1993), .Y(n1953) );
  AOI222 U1511 ( .A0(n1994), .A1(n1995), .B0(n1979), .B1(n1996), .C0(n1997), 
        .C1(n1998), .Y(n1993) );
  INV U1512 ( .A(n1970), .Y(n1998) );
  NAND2 U1513 ( .A(\u_score_disp/N187 ), .B(n1971), .Y(n1970) );
  OAI2BB2 U1514 ( .B0(n1999), .B1(n1963), .A0N(n1987), .A1N(n1979), .Y(n1997)
         );
  MX2 U1515 ( .A(n2000), .B(n2001), .S0(n1985), .Y(n1996) );
  NOR2 U1516 ( .A(n2002), .B(n1971), .Y(n2001) );
  NOR2 U1517 ( .A(n1969), .B(n1965), .Y(n2000) );
  OAI22 U1518 ( .A0(n1963), .A1(n1965), .B0(n1969), .B1(n2003), .Y(n1994) );
  AOI31 U1519 ( .A0(n1992), .A1(n1988), .A2(n2004), .B0(n2005), .Y(n1963) );
  AOI211 U1520 ( .A0(n1982), .A1(n2006), .B0(n1979), .C0(n1995), .Y(n1991) );
  INV U1521 ( .A(n1999), .Y(n1995) );
  NOR2B U1522 ( .AN(n2005), .B(n2007), .Y(n1979) );
  AOI2BB1 U1523 ( .A0N(n1985), .A1N(n2002), .B0(n1988), .Y(n2007) );
  ADDF U1524 ( .A(n2008), .B(n2009), .CI(n2010), .S(n1988) );
  OAI21 U1525 ( .A0(n1969), .A1(n2004), .B0(n2003), .Y(n2006) );
  INV U1526 ( .A(n1987), .Y(n2003) );
  NOR2 U1527 ( .A(\u_score_disp/N187 ), .B(n1971), .Y(n1969) );
  INV U1528 ( .A(n1980), .Y(n1971) );
  NOR2B U1529 ( .AN(n2005), .B(n2011), .Y(n1982) );
  NOR2B U1530 ( .AN(n1987), .B(n1980), .Y(n2011) );
  XOR2 U1531 ( .A(\u_score_disp/N188 ), .B(n2569), .Y(n1980) );
  NOR2B U1532 ( .AN(n1985), .B(n1965), .Y(n1987) );
  INV U1533 ( .A(n2002), .Y(n1965) );
  ADDF U1534 ( .A(n2013), .B(n2014), .CI(n1956), .S(n2002) );
  INV U1535 ( .A(n2015), .Y(n1956) );
  INV U1536 ( .A(n2004), .Y(n1985) );
  ADDF U1537 ( .A(n1975), .B(n2016), .CI(n2017), .S(n2004) );
  NOR2B U1538 ( .AN(n1999), .B(n2018), .Y(n2005) );
  ADDF U1539 ( .A(n2019), .B(n2020), .CI(n2021), .S(n1999) );
  MX2 U1540 ( .A(n2022), .B(n2015), .S0(n2569), .Y(n2021) );
  NOR2B U1541 ( .AN(n2559), .B(n2015), .Y(n2022) );
  ADDF U1542 ( .A(n2008), .B(n2009), .CI(n2010), .CO(n2019) );
  ADDF U1543 ( .A(n1975), .B(n2016), .CI(n2017), .CO(n2010) );
  ADDF U1544 ( .A(n2014), .B(n2013), .CI(n2015), .CO(n2016) );
  OAI2BB2 U1545 ( .B0(n2023), .B1(n2024), .A0N(n2559), .A1N(n2025), .Y(n2015)
         );
  INV U1546 ( .A(n2026), .Y(n2025) );
  NOR2 U1547 ( .A(\u_score_disp/N188 ), .B(n2569), .Y(n2014) );
  NOR2B U1548 ( .AN(n2559), .B(n2027), .Y(n1975) );
  INV U1549 ( .A(n2024), .Y(n2027) );
  XOR2 U1550 ( .A(n2559), .B(n2569), .Y(n2009) );
  AOI222 U1551 ( .A0(n2028), .A1(score_sel0), .B0(score_sel2), .B1(n2569), 
        .C0(score_sel3), .C1(n2565), .Y(n1989) );
  NOR2B U1552 ( .AN(\u_score_disp/digit_idx [0]), .B(n2030), .Y(score_sel3) );
  INV U1553 ( .A(\u_score_disp/digit_idx [1]), .Y(n2030) );
  OAI222 U1555 ( .A0(n2034), .A1(n2558), .B0(n2017), .B1(n2036), .C0(n2024), 
        .C1(n2037), .Y(n2033) );
  AOI2BB2 U1556 ( .B0(n2038), .B1(n2023), .A0N(n2039), .A1N(n2040), .Y(n2037)
         );
  NOR4BB U1557 ( .AN(n2020), .BN(n2041), .C(n2042), .D(n2043), .Y(n2039) );
  INV U1558 ( .A(n2044), .Y(n2023) );
  INV U1559 ( .A(n2045), .Y(n2036) );
  INV U1560 ( .A(n2046), .Y(n2017) );
  AOI211 U1562 ( .A0(n2047), .A1(n2048), .B0(n2049), .C0(n2018), .Y(n1961) );
  INV U1563 ( .A(n1992), .Y(n2018) );
  NOR2 U1564 ( .A(n2050), .B(n2040), .Y(n2048) );
  OAI31 U1565 ( .A0(n2051), .A1(n2052), .A2(n2026), .B0(n2047), .Y(n2034) );
  OAI31 U1566 ( .A0(n2051), .A1(n2038), .A2(n2053), .B0(n2047), .Y(n2026) );
  NOR2 U1567 ( .A(n2054), .B(n2020), .Y(n2053) );
  AOI21 U1568 ( .A0(n2046), .A1(n2055), .B0(n2056), .Y(n2054) );
  INV U1569 ( .A(n2041), .Y(n2038) );
  NOR2B U1570 ( .AN(n2057), .B(n2041), .Y(n2052) );
  OAI2BB1 U1571 ( .A0N(n2046), .A1N(n2042), .B0(n2020), .Y(n2057) );
  NOR3B U1572 ( .AN(\u_score_disp/N188 ), .B(n2008), .C(n2013), .Y(n2042) );
  INV U1573 ( .A(n2055), .Y(n2013) );
  INV U1574 ( .A(n2040), .Y(n2051) );
  NOR2B U1575 ( .AN(n2049), .B(n2050), .Y(n2032) );
  AOI2BB1 U1576 ( .A0N(\u_score_disp/N188 ), .A1N(n2055), .B0(n2058), .Y(n2031) );
  AOI31 U1577 ( .A0(n2059), .A1(n2060), .A2(n2043), .B0(n2045), .Y(n2058) );
  OR2 U1578 ( .A(n2049), .B(n2061), .Y(n2045) );
  NOR4 U1579 ( .A(n2008), .B(n2020), .C(n2024), .D(n2044), .Y(n2061) );
  OAI31 U1580 ( .A0(n2062), .A1(n2020), .A2(n2041), .B0(n2040), .Y(n2044) );
  NOR3 U1581 ( .A(n2046), .B(n2056), .C(n2055), .Y(n2062) );
  OAI211 U1582 ( .A0(n2063), .A1(n2064), .B0(n1992), .C0(n2065), .Y(n2024) );
  NOR2B U1583 ( .AN(n2066), .B(n2067), .Y(n1992) );
  NOR2 U1584 ( .A(n2565), .B(n2068), .Y(n2067) );
  AOI222 U1585 ( .A0(n1954), .A1(score_reg[11]), .B0(n2069), .B1(n2070), .C0(
        n2071), .C1(score_reg[12]), .Y(n2068) );
  INV U1586 ( .A(n1978), .Y(n2071) );
  INV U1587 ( .A(n2060), .Y(n2064) );
  NOR2B U1588 ( .AN(n2050), .B(n2046), .Y(n2063) );
  NOR2B U1589 ( .AN(n2020), .B(n2056), .Y(n2050) );
  INV U1590 ( .A(n2008), .Y(n2056) );
  NOR2B U1591 ( .AN(n2060), .B(n2065), .Y(n2049) );
  INV U1592 ( .A(n2047), .Y(n2065) );
  XOR2 U1593 ( .A(score_reg[9]), .B(n2072), .Y(n2047) );
  NOR2B U1594 ( .AN(score_reg[8]), .B(n2073), .Y(n2072) );
  NOR2B U1595 ( .AN(n2046), .B(n2008), .Y(n2043) );
  ADDF U1596 ( .A(score_reg[5]), .B(n2074), .CI(n2075), .S(n2008) );
  ADDF U1597 ( .A(score_reg[4]), .B(n2076), .CI(n2077), .S(n2046) );
  NOR2 U1598 ( .A(n2040), .B(n2041), .Y(n2060) );
  ADDF U1599 ( .A(score_reg[7]), .B(n2078), .CI(n2079), .S(n2041) );
  INV U1600 ( .A(n2080), .Y(n2079) );
  XNOR2 U1601 ( .A(score_reg[8]), .B(n2081), .Y(n2040) );
  INV U1602 ( .A(n2073), .Y(n2081) );
  OAI31 U1603 ( .A0(n2082), .A1(n2564), .A2(n2084), .B0(n2070), .Y(n2073) );
  AOI2BB2 U1604 ( .B0(n2085), .B1(n2086), .A0N(n2080), .A1N(n2087), .Y(n2070)
         );
  NOR2B U1605 ( .AN(n2078), .B(n2085), .Y(n2087) );
  INV U1606 ( .A(n2086), .Y(n2078) );
  AOI2BB2 U1607 ( .B0(n2542), .B1(n2089), .A0N(n2090), .A1N(n2091), .Y(n2080)
         );
  NOR2B U1608 ( .AN(n2092), .B(n2542), .Y(n2091) );
  NAND2B U1609 ( .AN(n2093), .B(n2094), .Y(n2086) );
  XNOR2 U1610 ( .A(n2077), .B(n1978), .Y(n2094) );
  INV U1611 ( .A(n2095), .Y(n2084) );
  INV U1613 ( .A(n2020), .Y(n2059) );
  ADDF U1614 ( .A(n2543), .B(n2092), .CI(n2096), .S(n2020) );
  INV U1615 ( .A(n2090), .Y(n2096) );
  AOI2BB2 U1616 ( .B0(n2074), .B1(n2097), .A0N(n2075), .A1N(n2098), .Y(n2090)
         );
  NOR2B U1617 ( .AN(score_reg[5]), .B(n2074), .Y(n2098) );
  XOR2 U1618 ( .A(n1978), .B(n2565), .Y(n2075) );
  AOI2BB2 U1619 ( .B0(score_reg[4]), .B1(n1954), .A0N(n2076), .A1N(n2099), .Y(
        n2074) );
  NOR2B U1620 ( .AN(n2077), .B(score_reg[4]), .Y(n2099) );
  INV U1621 ( .A(n1954), .Y(n2077) );
  NOR2 U1622 ( .A(score_reg[3]), .B(n2565), .Y(n2076) );
  NAND2B U1623 ( .AN(n2095), .B(n2551), .Y(n1954) );
  INV U1624 ( .A(n2089), .Y(n2092) );
  NAND2B U1625 ( .AN(n2100), .B(n2101), .Y(n2089) );
  MX2 U1626 ( .A(n2565), .B(n2093), .S0(n2095), .Y(n2100) );
  AOI211 U1627 ( .A0(n2102), .A1(n2103), .B0(score_reg[13]), .C0(n2104), .Y(
        n2095) );
  INV U1628 ( .A(n2101), .Y(n2104) );
  NOR3B U1629 ( .AN(n2551), .B(n2565), .C(n1978), .Y(n2093) );
  NOR2B U1630 ( .AN(n2551), .B(n2102), .Y(n1978) );
  INV U1631 ( .A(n2082), .Y(n2102) );
  XNOR2 U1632 ( .A(score_reg[3]), .B(n2565), .Y(n2055) );
  AOI21 U1633 ( .A0(score_reg[11]), .A1(n2105), .B0(n2106), .Y(n2029) );
  OAI31 U1634 ( .A0(n2107), .A1(n2082), .A2(n2103), .B0(n2108), .Y(n2106) );
  NOR4BB U1635 ( .AN(n2066), .BN(n2109), .C(n2110), .D(n2111), .Y(n2108) );
  NOR4BB U1636 ( .AN(score_reg[12]), .BN(n2101), .C(n2112), .D(n2113), .Y(
        n2111) );
  NOR4B U1637 ( .AN(n2114), .B(score_reg[10]), .C(n2543), .D(score_reg[5]), 
        .Y(n2113) );
  OAI21 U1638 ( .A0(score_reg[11]), .A1(n2115), .B0(score_reg[12]), .Y(n2101)
         );
  NOR2B U1639 ( .AN(n2069), .B(n2116), .Y(n2115) );
  AOI21 U1640 ( .A0(n2543), .A1(n2117), .B0(score_reg[7]), .Y(n2116) );
  NOR4BB U1641 ( .AN(n2118), .BN(score_reg[5]), .C(n2114), .D(n2119), .Y(n2110) );
  AOI21 U1642 ( .A0(n2120), .A1(n2121), .B0(score_reg[13]), .Y(n2119) );
  INV U1643 ( .A(n2103), .Y(n2121) );
  NOR2 U1644 ( .A(score_reg[3]), .B(score_reg[4]), .Y(n2114) );
  INV U1645 ( .A(n2122), .Y(n2118) );
  OAI31 U1646 ( .A0(score_reg[12]), .A1(n2123), .A2(n2124), .B0(score_reg[13]), 
        .Y(n2109) );
  INV U1647 ( .A(n2112), .Y(n2124) );
  OAI21 U1648 ( .A0(n2125), .A1(n2126), .B0(n2127), .Y(n2103) );
  INV U1649 ( .A(score_reg[11]), .Y(n2127) );
  OAI211 U1650 ( .A0(score_reg[5]), .A1(score_reg[4]), .B0(score_reg[10]), 
        .C0(n2543), .Y(n2126) );
  INV U1651 ( .A(n2128), .Y(n2125) );
  INV U1652 ( .A(score_reg[10]), .Y(n2107) );
  OAI31 U1653 ( .A0(n2112), .A1(n2129), .A2(n2082), .B0(n2130), .Y(n2105) );
  AOI31 U1654 ( .A0(score_reg[12]), .A1(n2551), .A2(n2131), .B0(score_reg[13]), 
        .Y(n2130) );
  OAI2BB1 U1655 ( .A0N(n2123), .A1N(n2132), .B0(n2112), .Y(n2131) );
  OAI2BB1 U1656 ( .A0N(score_reg[4]), .A1N(score_reg[3]), .B0(n2097), .Y(n2132) );
  NOR2B U1657 ( .AN(n2543), .B(n2122), .Y(n2123) );
  NOR3B U1658 ( .AN(n2133), .B(score_reg[13]), .C(n2134), .Y(n1962) );
  INV U1659 ( .A(n2066), .Y(n2134) );
  NOR2 U1660 ( .A(score_reg[14]), .B(score_reg[15]), .Y(n2066) );
  OAI211 U1661 ( .A0(n2543), .A1(score_reg[7]), .B0(n2135), .C0(score_reg[12]), 
        .Y(n2133) );
  INV U1662 ( .A(n2136), .Y(n2135) );
  OAI31 U1663 ( .A0(n2137), .A1(n2136), .A2(n2085), .B0(n2138), .Y(n2082) );
  INV U1664 ( .A(score_reg[7]), .Y(n2085) );
  NOR2 U1665 ( .A(n2543), .B(score_reg[5]), .Y(n2137) );
  AOI211 U1666 ( .A0(score_reg[4]), .A1(n2139), .B0(score_reg[10]), .C0(n2543), 
        .Y(n2129) );
  NOR2B U1667 ( .AN(score_reg[3]), .B(n2097), .Y(n2139) );
  INV U1668 ( .A(score_reg[5]), .Y(n2097) );
  NOR2 U1669 ( .A(score_reg[10]), .B(n2128), .Y(n2112) );
  NOR2B U1670 ( .AN(score_reg[7]), .B(n2122), .Y(n2128) );
  NOR2 U1671 ( .A(\u_score_disp/digit_idx [0]), .B(\u_score_disp/digit_idx [1]), .Y(score_sel0) );
  OAI2BB1 U1672 ( .A0N(n2140), .A1N(n2141), .B0(n2142), .Y(\next_state[2] ) );
  OAI31 U1673 ( .A0(n2143), .A1(n2144), .A2(n2145), .B0(n2146), .Y(n2141) );
  NOR2 U1674 ( .A(game_over_led), .B(n844), .Y(n2146) );
  NAND2B U1675 ( .AN(n1033), .B(n2147), .Y(n474) );
  NAND2 U1676 ( .A(n2148), .B(n2147), .Y(n472) );
  MX2 U1677 ( .A(n2149), .B(n1034), .S0(level[0]), .Y(n2148) );
  MX2 U1678 ( .A(n2150), .B(n2151), .S0(level[1]), .Y(n471) );
  OAI21 U1679 ( .A0(level[0]), .A1(n1331), .B0(n2152), .Y(n2151) );
  NOR2B U1680 ( .AN(n2153), .B(n2154), .Y(n2150) );
  MX2 U1681 ( .A(n2155), .B(n2156), .S0(n2547), .Y(n470) );
  NOR2B U1682 ( .AN(n2153), .B(n2540), .Y(n2155) );
  NAND2 U1683 ( .A(n2158), .B(n2147), .Y(n468) );
  MX2 U1684 ( .A(n2149), .B(n1034), .S0(multiplier[0]), .Y(n2158) );
  MX2 U1685 ( .A(n2159), .B(n2160), .S0(n2535), .Y(n467) );
  OAI21 U1686 ( .A0(multiplier[0]), .A1(n1331), .B0(n2152), .Y(n2160) );
  NOR2B U1687 ( .AN(n2153), .B(n2161), .Y(n2159) );
  MX2 U1688 ( .A(n2162), .B(n2163), .S0(n2557), .Y(n466) );
  NOR2B U1689 ( .AN(n2153), .B(n2552), .Y(n2162) );
  MX2 U1691 ( .A(\u_us/potential_number [0]), .B(rnd_out[0]), .S0(n2166), .Y(
        n464) );
  MX2 U1692 ( .A(\u_us/potential_number [1]), .B(rnd_out[1]), .S0(n2166), .Y(
        n463) );
  MX2 U1693 ( .A(\u_us/potential_number [2]), .B(rnd_out[2]), .S0(n2166), .Y(
        n462) );
  NOR2B U1694 ( .AN(n2575), .B(n2167), .Y(n2166) );
  AOI2BB1 U1695 ( .A0N(\u_us/searching ), .A1N(n2168), .B0(n2555), .Y(n461) );
  MX2 U1696 ( .A(us_selected_number[0]), .B(\u_us/potential_number [0]), .S0(
        n2555), .Y(n460) );
  MX2 U1697 ( .A(us_selected_number[1]), .B(\u_us/potential_number [1]), .S0(
        n2555), .Y(n459) );
  MX2 U1698 ( .A(us_selected_number[2]), .B(\u_us/potential_number [2]), .S0(
        n2555), .Y(n458) );
  OAI2BB2 U1699 ( .B0(n2169), .B1(n2170), .A0N(n2171), .A1N(n2172), .Y(n457)
         );
  INV U1700 ( .A(mole1_led), .Y(n2170) );
  OAI2BB2 U1701 ( .B0(n2169), .B1(n2173), .A0N(n2174), .A1N(n2175), .Y(n456)
         );
  INV U1702 ( .A(mole8_led), .Y(n2173) );
  OAI2BB2 U1703 ( .B0(n2169), .B1(n2176), .A0N(n2174), .A1N(n2177), .Y(n455)
         );
  INV U1704 ( .A(mole7_led), .Y(n2176) );
  OAI2BB2 U1705 ( .B0(n2169), .B1(n2178), .A0N(n2174), .A1N(n2179), .Y(n454)
         );
  INV U1706 ( .A(mole6_led), .Y(n2178) );
  OAI2BB2 U1707 ( .B0(n2169), .B1(n2180), .A0N(n2172), .A1N(n2174), .Y(n453)
         );
  NOR3B U1708 ( .AN(us_selected_number[2]), .B(game_over_led), .C(n2181), .Y(
        n2174) );
  NOR2 U1709 ( .A(us_selected_number[0]), .B(us_selected_number[1]), .Y(n2172)
         );
  INV U1710 ( .A(mole5_led), .Y(n2180) );
  OAI2BB2 U1711 ( .B0(n2169), .B1(n2182), .A0N(n2171), .A1N(n2175), .Y(n452)
         );
  NOR2B U1712 ( .AN(us_selected_number[0]), .B(n2183), .Y(n2175) );
  INV U1713 ( .A(mole4_led), .Y(n2182) );
  OAI2BB2 U1714 ( .B0(n2169), .B1(n2184), .A0N(n2171), .A1N(n2177), .Y(n451)
         );
  NOR2 U1715 ( .A(us_selected_number[0]), .B(n2183), .Y(n2177) );
  INV U1716 ( .A(us_selected_number[1]), .Y(n2183) );
  OAI2BB2 U1717 ( .B0(n2169), .B1(n2185), .A0N(n2171), .A1N(n2179), .Y(n450)
         );
  NOR2B U1718 ( .AN(us_selected_number[0]), .B(us_selected_number[1]), .Y(
        n2179) );
  NOR3B U1719 ( .AN(us_done), .B(game_over_led), .C(us_selected_number[2]), 
        .Y(n2171) );
  INV U1720 ( .A(mole2_led), .Y(n2185) );
  MX2 U1721 ( .A(n2186), .B(n2187), .S0(\u_score_disp/N186 ), .Y(n448) );
  OAI21 U1722 ( .A0(multiplier[0]), .A1(n2144), .B0(n2188), .Y(n2187) );
  NOR2B U1723 ( .AN(n2545), .B(n2161), .Y(n2186) );
  MX2 U1724 ( .A(n2190), .B(n2191), .S0(\u_score_disp/N187 ), .Y(n447) );
  OAI21 U1725 ( .A0(n2192), .A1(n2144), .B0(n2188), .Y(n2191) );
  INV U1726 ( .A(n2193), .Y(n2192) );
  NOR2B U1727 ( .AN(n2545), .B(n2193), .Y(n2190) );
  XNOR2 U1728 ( .A(n2535), .B(n2194), .Y(n2193) );
  MX2 U1729 ( .A(n2195), .B(n2196), .S0(\u_score_disp/N188 ), .Y(n446) );
  OAI21 U1730 ( .A0(n2197), .A1(n2144), .B0(n2188), .Y(n2196) );
  INV U1731 ( .A(n2198), .Y(n2197) );
  NOR2B U1732 ( .AN(n2545), .B(n2198), .Y(n2195) );
  XNOR2 U1733 ( .A(n2556), .B(n2200), .Y(n2198) );
  MX2 U1734 ( .A(n2201), .B(n2202), .S0(score_reg[3]), .Y(n445) );
  OAI21 U1735 ( .A0(n2144), .A1(n2203), .B0(n2188), .Y(n2202) );
  INV U1736 ( .A(n2204), .Y(n2203) );
  NOR2B U1737 ( .AN(n2545), .B(n2204), .Y(n2201) );
  XNOR2 U1738 ( .A(multiplier[3]), .B(n2205), .Y(n2204) );
  MX2 U1739 ( .A(n2206), .B(n2207), .S0(score_reg[4]), .Y(n444) );
  NOR2B U1740 ( .AN(n2545), .B(n2208), .Y(n2206) );
  MX2 U1741 ( .A(n2209), .B(n2210), .S0(score_reg[5]), .Y(n443) );
  OAI21 U1742 ( .A0(score_reg[4]), .A1(n2144), .B0(n2211), .Y(n2210) );
  INV U1743 ( .A(n2207), .Y(n2211) );
  OAI2BB1 U1744 ( .A0N(n2212), .A1N(n2208), .B0(n2188), .Y(n2207) );
  INV U1745 ( .A(n2144), .Y(n2212) );
  NOR3B U1746 ( .AN(n2545), .B(n2213), .C(n2208), .Y(n2209) );
  MX2 U1747 ( .A(n2214), .B(n2215), .S0(n2543), .Y(n442) );
  NOR2B U1748 ( .AN(n2216), .B(n2578), .Y(n2214) );
  MX2 U1749 ( .A(n2218), .B(n2219), .S0(score_reg[7]), .Y(n441) );
  OAI21 U1750 ( .A0(n2543), .A1(n2144), .B0(n2220), .Y(n2219) );
  INV U1751 ( .A(n2215), .Y(n2220) );
  OAI21 U1752 ( .A0(n2216), .A1(n2144), .B0(n2188), .Y(n2215) );
  NOR3B U1753 ( .AN(n2216), .B(n2542), .C(n2578), .Y(n2218) );
  MX2 U1754 ( .A(n2221), .B(n2222), .S0(score_reg[8]), .Y(n440) );
  MX2 U1755 ( .A(n2223), .B(n2224), .S0(score_reg[9]), .Y(n439) );
  OAI21 U1756 ( .A0(score_reg[8]), .A1(n2144), .B0(n2225), .Y(n2224) );
  INV U1757 ( .A(n2222), .Y(n2225) );
  OAI21 U1758 ( .A0(n2226), .A1(n2144), .B0(n2188), .Y(n2222) );
  NOR2B U1759 ( .AN(score_reg[8]), .B(n2227), .Y(n2223) );
  MX2 U1760 ( .A(n2228), .B(n2229), .S0(score_reg[10]), .Y(n438) );
  NOR2 U1761 ( .A(n2122), .B(n2227), .Y(n2228) );
  MX2 U1762 ( .A(n2230), .B(n2231), .S0(score_reg[11]), .Y(n437) );
  OAI21 U1763 ( .A0(score_reg[10]), .A1(n2144), .B0(n2232), .Y(n2231) );
  INV U1764 ( .A(n2229), .Y(n2232) );
  OAI21 U1765 ( .A0(n2233), .A1(n2144), .B0(n2188), .Y(n2229) );
  NOR2B U1766 ( .AN(n2226), .B(n2122), .Y(n2233) );
  NOR2B U1767 ( .AN(n2069), .B(n2227), .Y(n2230) );
  INV U1768 ( .A(n2221), .Y(n2227) );
  NOR2B U1769 ( .AN(n2226), .B(n2578), .Y(n2221) );
  MX2 U1770 ( .A(n2234), .B(n2235), .S0(score_reg[12]), .Y(n436) );
  NOR2B U1771 ( .AN(n2236), .B(n2578), .Y(n2234) );
  MX2 U1772 ( .A(n2237), .B(n2238), .S0(score_reg[13]), .Y(n435) );
  MX2 U1773 ( .A(n2239), .B(n2240), .S0(score_reg[14]), .Y(n434) );
  NOR2B U1774 ( .AN(score_reg[13]), .B(n2241), .Y(n2239) );
  INV U1775 ( .A(n2242), .Y(n432) );
  AOI211 U1776 ( .A0(n2243), .A1(n2561), .B0(n1158), .C0(n2244), .Y(n2242) );
  MX2 U1777 ( .A(ic_count[1]), .B(n2245), .S0(n2537), .Y(n2244) );
  INV U1778 ( .A(n1916), .Y(n2243) );
  NAND2 U1779 ( .A(ic_count[0]), .B(ic_count[1]), .Y(n1916) );
  OAI21 U1780 ( .A0(n1915), .A1(n2247), .B0(n2248), .Y(n431) );
  INV U1781 ( .A(n1914), .Y(n2247) );
  MX2 U1782 ( .A(ic_count[0]), .B(n2249), .S0(n2537), .Y(n430) );
  NOR2 U1783 ( .A(ic_count[0]), .B(n2560), .Y(n2249) );
  NOR2B U1784 ( .AN(rstn), .B(n905), .Y(n424) );
  OAI2BB1 U1785 ( .A0N(n2250), .A1N(n2251), .B0(n2252), .Y(n423) );
  INV U1786 ( .A(\u_us/selected_mask [7]), .Y(n2252) );
  OAI21 U1787 ( .A0(n2253), .A1(n2254), .B0(n2255), .Y(n422) );
  OAI2BB1 U1788 ( .A0N(n2250), .A1N(n2256), .B0(n2257), .Y(n421) );
  INV U1789 ( .A(\u_us/selected_mask [5]), .Y(n2257) );
  INV U1790 ( .A(n2254), .Y(n2250) );
  INV U1791 ( .A(n2258), .Y(n420) );
  AOI31 U1792 ( .A0(n2259), .A1(\u_us/potential_number [2]), .A2(n2555), .B0(
        \u_us/selected_mask [4]), .Y(n2258) );
  OAI2BB2 U1793 ( .B0(n2254), .B1(n2260), .A0N(n2549), .A1N(n2262), .Y(
        \u_us/N48 ) );
  AOI222 U1794 ( .A0(n2259), .A1(\u_us/selected_mask [0]), .B0(n2263), .B1(
        \u_us/selected_mask [2]), .C0(n2256), .C1(\u_us/selected_mask [1]), 
        .Y(n2262) );
  OAI2BB2 U1795 ( .B0(n2253), .B1(n2255), .A0N(\u_us/potential_number [0]), 
        .A1N(n2264), .Y(n2260) );
  MX2 U1796 ( .A(\u_us/selected_mask [5]), .B(\u_us/selected_mask [7]), .S0(
        \u_us/potential_number [1]), .Y(n2264) );
  OAI211 U1797 ( .A0(n2265), .A1(n2266), .B0(\u_us/searching ), .C0(
        \u_us/potential_number [2]), .Y(n2254) );
  OAI2BB1 U1798 ( .A0N(n2251), .A1N(n2549), .B0(n2267), .Y(n419) );
  INV U1799 ( .A(\u_us/selected_mask [3]), .Y(n2267) );
  OAI2BB1 U1800 ( .A0N(n2549), .A1N(n2263), .B0(n2268), .Y(n418) );
  INV U1801 ( .A(\u_us/selected_mask [2]), .Y(n2268) );
  INV U1802 ( .A(n2253), .Y(n2263) );
  NAND2B U1803 ( .AN(\u_us/potential_number [0]), .B(
        \u_us/potential_number [1]), .Y(n2253) );
  OAI2BB1 U1804 ( .A0N(n2256), .A1N(n2549), .B0(n2269), .Y(n417) );
  INV U1805 ( .A(\u_us/selected_mask [1]), .Y(n2269) );
  NOR2B U1806 ( .AN(\u_us/potential_number [0]), .B(\u_us/potential_number [1]), .Y(n2256) );
  OAI2BB1 U1807 ( .A0N(n2549), .A1N(n2259), .B0(n2270), .Y(n416) );
  INV U1808 ( .A(\u_us/selected_mask [0]), .Y(n2270) );
  INV U1809 ( .A(n2265), .Y(n2259) );
  OR2 U1810 ( .A(\u_us/potential_number [1]), .B(\u_us/potential_number [0]), 
        .Y(n2265) );
  AOI211 U1811 ( .A0(n2251), .A1(\u_us/selected_mask [3]), .B0(
        \u_us/potential_number [2]), .C0(n2167), .Y(n2261) );
  INV U1812 ( .A(\u_us/searching ), .Y(n2167) );
  NOR2B U1813 ( .AN(\u_us/potential_number [1]), .B(n2271), .Y(n2251) );
  INV U1814 ( .A(\u_us/potential_number [0]), .Y(n2271) );
  XOR2 U1815 ( .A(n2563), .B(\u_score_disp/digit_idx [0]), .Y(n415) );
  NAND2B U1816 ( .AN(n2272), .B(n1974), .Y(n414) );
  INV U1817 ( .A(score_sel2), .Y(n1974) );
  NOR2B U1818 ( .AN(\u_score_disp/digit_idx [1]), .B(
        \u_score_disp/digit_idx [0]), .Y(score_sel2) );
  MX2 U1819 ( .A(\u_score_disp/digit_idx [1]), .B(score_sel1), .S0(n2563), .Y(
        n2272) );
  NOR2B U1820 ( .AN(n2273), .B(n2274), .Y(n1902) );
  OAI211 U1821 ( .A0(\u_score_disp/scan_cnt [1]), .A1(
        \u_score_disp/scan_cnt [0]), .B0(\u_score_disp/scan_cnt [4]), .C0(
        \u_score_disp/scan_cnt [5]), .Y(n2274) );
  INV U1822 ( .A(n1908), .Y(n2273) );
  NAND2 U1823 ( .A(\u_score_disp/scan_cnt [3]), .B(\u_score_disp/scan_cnt [2]), 
        .Y(n1908) );
  NOR2B U1824 ( .AN(\u_score_disp/digit_idx [0]), .B(
        \u_score_disp/digit_idx [1]), .Y(score_sel1) );
  INV U1825 ( .A(n2275), .Y(n1900) );
  AOI222 U1826 ( .A0(n2276), .A1(n2277), .B0(n2153), .B1(n2278), .C0(n2156), 
        .C1(level[3]), .Y(n2275) );
  AOI21 U1827 ( .A0(n2541), .A1(n2152), .B0(n2280), .Y(n2156) );
  INV U1828 ( .A(n1331), .Y(n2276) );
  OAI222 U1829 ( .A0(n2281), .A1(n2149), .B0(n2282), .B1(n2283), .C0(n1331), 
        .C1(n2284), .Y(n1899) );
  INV U1830 ( .A(n2163), .Y(n2283) );
  OAI21 U1831 ( .A0(n2553), .A1(n1331), .B0(n2152), .Y(n2163) );
  INV U1832 ( .A(n2285), .Y(n2152) );
  INV U1833 ( .A(n2153), .Y(n2149) );
  NOR2 U1834 ( .A(n2285), .B(n1331), .Y(n2153) );
  NOR2 U1835 ( .A(n2280), .B(n1034), .Y(n2285) );
  INV U1836 ( .A(n2286), .Y(n1898) );
  AOI31 U1837 ( .A0(n2287), .A1(n2288), .A2(n2289), .B0(n2290), .Y(n2286) );
  AOI31 U1838 ( .A0(n2291), .A1(n2292), .A2(n2293), .B0(n2294), .Y(n2290) );
  INV U1839 ( .A(mole_btns_db[7]), .Y(n2294) );
  NOR4BB U1840 ( .AN(n2295), .BN(n2296), .C(\db_mole8/shift_reg [0]), .D(
        \db_mole8/shift_reg [10]), .Y(n2293) );
  NOR2 U1841 ( .A(\db_mole8/shift_reg [11]), .B(\db_mole8/shift_reg [12]), .Y(
        n2296) );
  NOR4 U1842 ( .A(\db_mole8/shift_reg [13]), .B(\db_mole8/shift_reg [14]), .C(
        \db_mole8/shift_reg [15]), .D(\db_mole8/shift_reg [1]), .Y(n2295) );
  NOR4 U1843 ( .A(\db_mole8/shift_reg [2]), .B(\db_mole8/shift_reg [3]), .C(
        \db_mole8/shift_reg [4]), .D(\db_mole8/shift_reg [5]), .Y(n2292) );
  NOR4 U1844 ( .A(\db_mole8/shift_reg [6]), .B(\db_mole8/shift_reg [7]), .C(
        \db_mole8/shift_reg [8]), .D(\db_mole8/shift_reg [9]), .Y(n2291) );
  NOR4BB U1845 ( .AN(\db_mole8/shift_reg [2]), .BN(n2297), .C(n2298), .D(n2299), .Y(n2289) );
  NAND2 U1846 ( .A(\db_mole8/shift_reg [4]), .B(\db_mole8/shift_reg [5]), .Y(
        n2299) );
  INV U1847 ( .A(\db_mole8/shift_reg [3]), .Y(n2298) );
  AND4 U1848 ( .A(\db_mole8/shift_reg [6]), .B(\db_mole8/shift_reg [7]), .C(
        \db_mole8/shift_reg [8]), .D(\db_mole8/shift_reg [9]), .Y(n2297) );
  AND4 U1849 ( .A(\db_mole8/shift_reg [0]), .B(\db_mole8/shift_reg [10]), .C(
        \db_mole8/shift_reg [11]), .D(\db_mole8/shift_reg [12]), .Y(n2288) );
  AND4 U1850 ( .A(\db_mole8/shift_reg [13]), .B(\db_mole8/shift_reg [14]), .C(
        \db_mole8/shift_reg [15]), .D(\db_mole8/shift_reg [1]), .Y(n2287) );
  INV U1851 ( .A(n2300), .Y(n1897) );
  AOI31 U1852 ( .A0(n2301), .A1(n2302), .A2(n2303), .B0(n2304), .Y(n2300) );
  AOI31 U1853 ( .A0(n2305), .A1(n2306), .A2(n2307), .B0(n2308), .Y(n2304) );
  INV U1854 ( .A(mole_btns_db[6]), .Y(n2308) );
  NOR4BB U1855 ( .AN(n2309), .BN(n2310), .C(\db_mole7/shift_reg [0]), .D(
        \db_mole7/shift_reg [10]), .Y(n2307) );
  NOR2 U1856 ( .A(\db_mole7/shift_reg [11]), .B(\db_mole7/shift_reg [12]), .Y(
        n2310) );
  NOR4 U1857 ( .A(\db_mole7/shift_reg [13]), .B(\db_mole7/shift_reg [14]), .C(
        \db_mole7/shift_reg [15]), .D(\db_mole7/shift_reg [1]), .Y(n2309) );
  NOR4 U1858 ( .A(\db_mole7/shift_reg [2]), .B(\db_mole7/shift_reg [3]), .C(
        \db_mole7/shift_reg [4]), .D(\db_mole7/shift_reg [5]), .Y(n2306) );
  NOR4 U1859 ( .A(\db_mole7/shift_reg [6]), .B(\db_mole7/shift_reg [7]), .C(
        \db_mole7/shift_reg [8]), .D(\db_mole7/shift_reg [9]), .Y(n2305) );
  NOR4BB U1860 ( .AN(\db_mole7/shift_reg [2]), .BN(n2311), .C(n2312), .D(n2313), .Y(n2303) );
  NAND2 U1861 ( .A(\db_mole7/shift_reg [4]), .B(\db_mole7/shift_reg [5]), .Y(
        n2313) );
  INV U1862 ( .A(\db_mole7/shift_reg [3]), .Y(n2312) );
  AND4 U1863 ( .A(\db_mole7/shift_reg [6]), .B(\db_mole7/shift_reg [7]), .C(
        \db_mole7/shift_reg [8]), .D(\db_mole7/shift_reg [9]), .Y(n2311) );
  AND4 U1864 ( .A(\db_mole7/shift_reg [0]), .B(\db_mole7/shift_reg [10]), .C(
        \db_mole7/shift_reg [11]), .D(\db_mole7/shift_reg [12]), .Y(n2302) );
  AND4 U1865 ( .A(\db_mole7/shift_reg [13]), .B(\db_mole7/shift_reg [14]), .C(
        \db_mole7/shift_reg [15]), .D(\db_mole7/shift_reg [1]), .Y(n2301) );
  INV U1866 ( .A(n2314), .Y(n1896) );
  AOI31 U1867 ( .A0(n2315), .A1(n2316), .A2(n2317), .B0(n2318), .Y(n2314) );
  AOI31 U1868 ( .A0(n2319), .A1(n2320), .A2(n2321), .B0(n2322), .Y(n2318) );
  INV U1869 ( .A(mole_btns_db[5]), .Y(n2322) );
  NOR4BB U1870 ( .AN(n2323), .BN(n2324), .C(\db_mole6/shift_reg [0]), .D(
        \db_mole6/shift_reg [10]), .Y(n2321) );
  NOR2 U1871 ( .A(\db_mole6/shift_reg [11]), .B(\db_mole6/shift_reg [12]), .Y(
        n2324) );
  NOR4 U1872 ( .A(\db_mole6/shift_reg [13]), .B(\db_mole6/shift_reg [14]), .C(
        \db_mole6/shift_reg [15]), .D(\db_mole6/shift_reg [1]), .Y(n2323) );
  NOR4 U1873 ( .A(\db_mole6/shift_reg [2]), .B(\db_mole6/shift_reg [3]), .C(
        \db_mole6/shift_reg [4]), .D(\db_mole6/shift_reg [5]), .Y(n2320) );
  NOR4 U1874 ( .A(\db_mole6/shift_reg [6]), .B(\db_mole6/shift_reg [7]), .C(
        \db_mole6/shift_reg [8]), .D(\db_mole6/shift_reg [9]), .Y(n2319) );
  NOR4BB U1875 ( .AN(\db_mole6/shift_reg [2]), .BN(n2325), .C(n2326), .D(n2327), .Y(n2317) );
  NAND2 U1876 ( .A(\db_mole6/shift_reg [4]), .B(\db_mole6/shift_reg [5]), .Y(
        n2327) );
  INV U1877 ( .A(\db_mole6/shift_reg [3]), .Y(n2326) );
  AND4 U1878 ( .A(\db_mole6/shift_reg [6]), .B(\db_mole6/shift_reg [7]), .C(
        \db_mole6/shift_reg [8]), .D(\db_mole6/shift_reg [9]), .Y(n2325) );
  AND4 U1879 ( .A(\db_mole6/shift_reg [0]), .B(\db_mole6/shift_reg [10]), .C(
        \db_mole6/shift_reg [11]), .D(\db_mole6/shift_reg [12]), .Y(n2316) );
  AND4 U1880 ( .A(\db_mole6/shift_reg [13]), .B(\db_mole6/shift_reg [14]), .C(
        \db_mole6/shift_reg [15]), .D(\db_mole6/shift_reg [1]), .Y(n2315) );
  INV U1881 ( .A(n2328), .Y(n1895) );
  AOI31 U1882 ( .A0(n2329), .A1(n2330), .A2(n2331), .B0(n2332), .Y(n2328) );
  AOI31 U1883 ( .A0(n2333), .A1(n2334), .A2(n2335), .B0(n2336), .Y(n2332) );
  INV U1884 ( .A(mole_btns_db[4]), .Y(n2336) );
  NOR4BB U1885 ( .AN(n2337), .BN(n2338), .C(\db_mole5/shift_reg [0]), .D(
        \db_mole5/shift_reg [10]), .Y(n2335) );
  NOR2 U1886 ( .A(\db_mole5/shift_reg [11]), .B(\db_mole5/shift_reg [12]), .Y(
        n2338) );
  NOR4 U1887 ( .A(\db_mole5/shift_reg [13]), .B(\db_mole5/shift_reg [14]), .C(
        \db_mole5/shift_reg [15]), .D(\db_mole5/shift_reg [1]), .Y(n2337) );
  NOR4 U1888 ( .A(\db_mole5/shift_reg [2]), .B(\db_mole5/shift_reg [3]), .C(
        \db_mole5/shift_reg [4]), .D(\db_mole5/shift_reg [5]), .Y(n2334) );
  NOR4 U1889 ( .A(\db_mole5/shift_reg [6]), .B(\db_mole5/shift_reg [7]), .C(
        \db_mole5/shift_reg [8]), .D(\db_mole5/shift_reg [9]), .Y(n2333) );
  NOR4BB U1890 ( .AN(\db_mole5/shift_reg [2]), .BN(n2339), .C(n2340), .D(n2341), .Y(n2331) );
  NAND2 U1891 ( .A(\db_mole5/shift_reg [4]), .B(\db_mole5/shift_reg [5]), .Y(
        n2341) );
  INV U1892 ( .A(\db_mole5/shift_reg [3]), .Y(n2340) );
  AND4 U1893 ( .A(\db_mole5/shift_reg [6]), .B(\db_mole5/shift_reg [7]), .C(
        \db_mole5/shift_reg [8]), .D(\db_mole5/shift_reg [9]), .Y(n2339) );
  AND4 U1894 ( .A(\db_mole5/shift_reg [0]), .B(\db_mole5/shift_reg [10]), .C(
        \db_mole5/shift_reg [11]), .D(\db_mole5/shift_reg [12]), .Y(n2330) );
  AND4 U1895 ( .A(\db_mole5/shift_reg [13]), .B(\db_mole5/shift_reg [14]), .C(
        \db_mole5/shift_reg [15]), .D(\db_mole5/shift_reg [1]), .Y(n2329) );
  INV U1896 ( .A(n2342), .Y(n1894) );
  AOI31 U1897 ( .A0(n2343), .A1(n2344), .A2(n2345), .B0(n2346), .Y(n2342) );
  AOI31 U1898 ( .A0(n2347), .A1(n2348), .A2(n2349), .B0(n2350), .Y(n2346) );
  INV U1899 ( .A(mole_btns_db[3]), .Y(n2350) );
  NOR4BB U1900 ( .AN(n2351), .BN(n2352), .C(\db_mole4/shift_reg [0]), .D(
        \db_mole4/shift_reg [10]), .Y(n2349) );
  NOR2 U1901 ( .A(\db_mole4/shift_reg [11]), .B(\db_mole4/shift_reg [12]), .Y(
        n2352) );
  NOR4 U1902 ( .A(\db_mole4/shift_reg [13]), .B(\db_mole4/shift_reg [14]), .C(
        \db_mole4/shift_reg [15]), .D(\db_mole4/shift_reg [1]), .Y(n2351) );
  NOR4 U1903 ( .A(\db_mole4/shift_reg [2]), .B(\db_mole4/shift_reg [3]), .C(
        \db_mole4/shift_reg [4]), .D(\db_mole4/shift_reg [5]), .Y(n2348) );
  NOR4 U1904 ( .A(\db_mole4/shift_reg [6]), .B(\db_mole4/shift_reg [7]), .C(
        \db_mole4/shift_reg [8]), .D(\db_mole4/shift_reg [9]), .Y(n2347) );
  NOR4BB U1905 ( .AN(\db_mole4/shift_reg [2]), .BN(n2353), .C(n2354), .D(n2355), .Y(n2345) );
  NAND2 U1906 ( .A(\db_mole4/shift_reg [4]), .B(\db_mole4/shift_reg [5]), .Y(
        n2355) );
  INV U1907 ( .A(\db_mole4/shift_reg [3]), .Y(n2354) );
  AND4 U1908 ( .A(\db_mole4/shift_reg [6]), .B(\db_mole4/shift_reg [7]), .C(
        \db_mole4/shift_reg [8]), .D(\db_mole4/shift_reg [9]), .Y(n2353) );
  AND4 U1909 ( .A(\db_mole4/shift_reg [0]), .B(\db_mole4/shift_reg [10]), .C(
        \db_mole4/shift_reg [11]), .D(\db_mole4/shift_reg [12]), .Y(n2344) );
  AND4 U1910 ( .A(\db_mole4/shift_reg [13]), .B(\db_mole4/shift_reg [14]), .C(
        \db_mole4/shift_reg [15]), .D(\db_mole4/shift_reg [1]), .Y(n2343) );
  INV U1911 ( .A(n2356), .Y(n1893) );
  AOI31 U1912 ( .A0(n2357), .A1(n2358), .A2(n2359), .B0(n2360), .Y(n2356) );
  AOI31 U1913 ( .A0(n2361), .A1(n2362), .A2(n2363), .B0(n2364), .Y(n2360) );
  INV U1914 ( .A(mole_btns_db[2]), .Y(n2364) );
  NOR4BB U1915 ( .AN(n2365), .BN(n2366), .C(\db_mole3/shift_reg [0]), .D(
        \db_mole3/shift_reg [10]), .Y(n2363) );
  NOR2 U1916 ( .A(\db_mole3/shift_reg [11]), .B(\db_mole3/shift_reg [12]), .Y(
        n2366) );
  NOR4 U1917 ( .A(\db_mole3/shift_reg [13]), .B(\db_mole3/shift_reg [14]), .C(
        \db_mole3/shift_reg [15]), .D(\db_mole3/shift_reg [1]), .Y(n2365) );
  NOR4 U1918 ( .A(\db_mole3/shift_reg [2]), .B(\db_mole3/shift_reg [3]), .C(
        \db_mole3/shift_reg [4]), .D(\db_mole3/shift_reg [5]), .Y(n2362) );
  NOR4 U1919 ( .A(\db_mole3/shift_reg [6]), .B(\db_mole3/shift_reg [7]), .C(
        \db_mole3/shift_reg [8]), .D(\db_mole3/shift_reg [9]), .Y(n2361) );
  NOR4BB U1920 ( .AN(\db_mole3/shift_reg [2]), .BN(n2367), .C(n2368), .D(n2369), .Y(n2359) );
  NAND2 U1921 ( .A(\db_mole3/shift_reg [4]), .B(\db_mole3/shift_reg [5]), .Y(
        n2369) );
  INV U1922 ( .A(\db_mole3/shift_reg [3]), .Y(n2368) );
  AND4 U1923 ( .A(\db_mole3/shift_reg [6]), .B(\db_mole3/shift_reg [7]), .C(
        \db_mole3/shift_reg [8]), .D(\db_mole3/shift_reg [9]), .Y(n2367) );
  AND4 U1924 ( .A(\db_mole3/shift_reg [0]), .B(\db_mole3/shift_reg [10]), .C(
        \db_mole3/shift_reg [11]), .D(\db_mole3/shift_reg [12]), .Y(n2358) );
  AND4 U1925 ( .A(\db_mole3/shift_reg [13]), .B(\db_mole3/shift_reg [14]), .C(
        \db_mole3/shift_reg [15]), .D(\db_mole3/shift_reg [1]), .Y(n2357) );
  INV U1926 ( .A(n2370), .Y(n1892) );
  AOI31 U1927 ( .A0(n2371), .A1(n2372), .A2(n2373), .B0(n2374), .Y(n2370) );
  AOI31 U1928 ( .A0(n2375), .A1(n2376), .A2(n2377), .B0(n2378), .Y(n2374) );
  INV U1929 ( .A(mole_btns_db[1]), .Y(n2378) );
  NOR4BB U1930 ( .AN(n2379), .BN(n2380), .C(\db_mole2/shift_reg [0]), .D(
        \db_mole2/shift_reg [10]), .Y(n2377) );
  NOR2 U1931 ( .A(\db_mole2/shift_reg [11]), .B(\db_mole2/shift_reg [12]), .Y(
        n2380) );
  NOR4 U1932 ( .A(\db_mole2/shift_reg [13]), .B(\db_mole2/shift_reg [14]), .C(
        \db_mole2/shift_reg [15]), .D(\db_mole2/shift_reg [1]), .Y(n2379) );
  NOR4 U1933 ( .A(\db_mole2/shift_reg [2]), .B(\db_mole2/shift_reg [3]), .C(
        \db_mole2/shift_reg [4]), .D(\db_mole2/shift_reg [5]), .Y(n2376) );
  NOR4 U1934 ( .A(\db_mole2/shift_reg [6]), .B(\db_mole2/shift_reg [7]), .C(
        \db_mole2/shift_reg [8]), .D(\db_mole2/shift_reg [9]), .Y(n2375) );
  NOR4BB U1935 ( .AN(\db_mole2/shift_reg [2]), .BN(n2381), .C(n2382), .D(n2383), .Y(n2373) );
  NAND2 U1936 ( .A(\db_mole2/shift_reg [4]), .B(\db_mole2/shift_reg [5]), .Y(
        n2383) );
  INV U1937 ( .A(\db_mole2/shift_reg [3]), .Y(n2382) );
  AND4 U1938 ( .A(\db_mole2/shift_reg [6]), .B(\db_mole2/shift_reg [7]), .C(
        \db_mole2/shift_reg [8]), .D(\db_mole2/shift_reg [9]), .Y(n2381) );
  AND4 U1939 ( .A(\db_mole2/shift_reg [0]), .B(\db_mole2/shift_reg [10]), .C(
        \db_mole2/shift_reg [11]), .D(\db_mole2/shift_reg [12]), .Y(n2372) );
  AND4 U1940 ( .A(\db_mole2/shift_reg [13]), .B(\db_mole2/shift_reg [14]), .C(
        \db_mole2/shift_reg [15]), .D(\db_mole2/shift_reg [1]), .Y(n2371) );
  INV U1941 ( .A(n2384), .Y(n1891) );
  AOI31 U1942 ( .A0(n2385), .A1(n2386), .A2(n2387), .B0(n2388), .Y(n2384) );
  AOI31 U1943 ( .A0(n2389), .A1(n2390), .A2(n2391), .B0(n2392), .Y(n2388) );
  INV U1944 ( .A(mole_btns_db[0]), .Y(n2392) );
  NOR4BB U1945 ( .AN(n2393), .BN(n2394), .C(\db_mole1/shift_reg [0]), .D(
        \db_mole1/shift_reg [10]), .Y(n2391) );
  NOR2 U1946 ( .A(\db_mole1/shift_reg [11]), .B(\db_mole1/shift_reg [12]), .Y(
        n2394) );
  NOR4 U1947 ( .A(\db_mole1/shift_reg [13]), .B(\db_mole1/shift_reg [14]), .C(
        \db_mole1/shift_reg [15]), .D(\db_mole1/shift_reg [1]), .Y(n2393) );
  NOR4 U1948 ( .A(\db_mole1/shift_reg [2]), .B(\db_mole1/shift_reg [3]), .C(
        \db_mole1/shift_reg [4]), .D(\db_mole1/shift_reg [5]), .Y(n2390) );
  NOR4 U1949 ( .A(\db_mole1/shift_reg [6]), .B(\db_mole1/shift_reg [7]), .C(
        \db_mole1/shift_reg [8]), .D(\db_mole1/shift_reg [9]), .Y(n2389) );
  NOR4BB U1950 ( .AN(\db_mole1/shift_reg [2]), .BN(n2395), .C(n2396), .D(n2397), .Y(n2387) );
  NAND2 U1951 ( .A(\db_mole1/shift_reg [4]), .B(\db_mole1/shift_reg [5]), .Y(
        n2397) );
  INV U1952 ( .A(\db_mole1/shift_reg [3]), .Y(n2396) );
  AND4 U1953 ( .A(\db_mole1/shift_reg [6]), .B(\db_mole1/shift_reg [7]), .C(
        \db_mole1/shift_reg [8]), .D(\db_mole1/shift_reg [9]), .Y(n2395) );
  AND4 U1954 ( .A(\db_mole1/shift_reg [0]), .B(\db_mole1/shift_reg [10]), .C(
        \db_mole1/shift_reg [11]), .D(\db_mole1/shift_reg [12]), .Y(n2386) );
  AND4 U1955 ( .A(\db_mole1/shift_reg [13]), .B(\db_mole1/shift_reg [14]), .C(
        \db_mole1/shift_reg [15]), .D(\db_mole1/shift_reg [1]), .Y(n2385) );
  INV U1956 ( .A(n2398), .Y(n1890) );
  AOI21 U1957 ( .A0(state[0]), .A1(n2399), .B0(n2400), .Y(n2398) );
  MX2 U1958 ( .A(n2401), .B(n2280), .S0(n2402), .Y(n2400) );
  MX2 U1959 ( .A(state[2]), .B(n2403), .S0(state[1]), .Y(n2401) );
  MX2 U1960 ( .A(n2404), .B(n2145), .S0(state[0]), .Y(n2403) );
  NAND2 U1961 ( .A(n2405), .B(n2406), .Y(n2145) );
  AND4 U1962 ( .A(\u_us/selected_mask [7]), .B(\u_us/selected_mask [5]), .C(
        \u_us/selected_mask [2]), .D(\u_us/selected_mask [0]), .Y(n2406) );
  NOR4BB U1963 ( .AN(\u_us/selected_mask [3]), .BN(\u_us/selected_mask [1]), 
        .C(n2266), .D(n2255), .Y(n2405) );
  INV U1964 ( .A(\u_us/selected_mask [6]), .Y(n2255) );
  INV U1965 ( .A(\u_us/selected_mask [4]), .Y(n2266) );
  NOR2 U1966 ( .A(state[2]), .B(n2181), .Y(n2404) );
  INV U1967 ( .A(us_done), .Y(n2181) );
  INV U1968 ( .A(n2407), .Y(n1889) );
  AOI211 U1969 ( .A0(n2408), .A1(n2140), .B0(n2168), .C0(n2399), .Y(n2407) );
  OAI31 U1970 ( .A0(n2402), .A1(n2409), .A2(n2144), .B0(n2142), .Y(n2399) );
  NAND2 U1971 ( .A(state[2]), .B(state[1]), .Y(n2142) );
  INV U1972 ( .A(n2143), .Y(n2409) );
  NOR4BB U1973 ( .AN(n2410), .BN(n2411), .C(n2412), .D(n2413), .Y(n2143) );
  NOR4 U1974 ( .A(n2414), .B(n2415), .C(n2416), .D(n2417), .Y(n2411) );
  NOR3 U1975 ( .A(n2418), .B(ic_timeout), .C(n2419), .Y(n2410) );
  INV U1976 ( .A(n2140), .Y(n2402) );
  NOR4B U1977 ( .AN(n2140), .B(state[2]), .C(state[1]), .D(n2420), .Y(n2168)
         );
  NAND2B U1978 ( .AN(start_btn_db), .B(start_btn_db_d), .Y(n2140) );
  NOR2B U1979 ( .AN(state[1]), .B(state[0]), .Y(n2408) );
  INV U1980 ( .A(n2421), .Y(n1888) );
  AOI31 U1981 ( .A0(n2422), .A1(n2423), .A2(n2424), .B0(n2425), .Y(n2421) );
  AOI31 U1982 ( .A0(n2426), .A1(n2427), .A2(n2428), .B0(n2429), .Y(n2425) );
  INV U1983 ( .A(start_btn_db), .Y(n2429) );
  NOR4BB U1984 ( .AN(n2430), .BN(n2431), .C(\db_start/shift_reg [0]), .D(
        \db_start/shift_reg [10]), .Y(n2428) );
  NOR2 U1985 ( .A(\db_start/shift_reg [11]), .B(\db_start/shift_reg [12]), .Y(
        n2431) );
  NOR4 U1986 ( .A(\db_start/shift_reg [13]), .B(\db_start/shift_reg [14]), .C(
        \db_start/shift_reg [15]), .D(\db_start/shift_reg [1]), .Y(n2430) );
  NOR4 U1987 ( .A(\db_start/shift_reg [6]), .B(\db_start/shift_reg [7]), .C(
        \db_start/shift_reg [8]), .D(\db_start/shift_reg [9]), .Y(n2427) );
  NOR4 U1988 ( .A(\db_start/shift_reg [2]), .B(\db_start/shift_reg [3]), .C(
        \db_start/shift_reg [4]), .D(\db_start/shift_reg [5]), .Y(n2426) );
  NOR4BB U1989 ( .AN(\db_start/shift_reg [2]), .BN(n2432), .C(n2433), .D(n2434), .Y(n2424) );
  NAND2 U1990 ( .A(\db_start/shift_reg [4]), .B(\db_start/shift_reg [5]), .Y(
        n2434) );
  INV U1991 ( .A(\db_start/shift_reg [3]), .Y(n2433) );
  AND4 U1992 ( .A(\db_start/shift_reg [6]), .B(\db_start/shift_reg [7]), .C(
        \db_start/shift_reg [8]), .D(\db_start/shift_reg [9]), .Y(n2432) );
  AND4 U1993 ( .A(\db_start/shift_reg [0]), .B(\db_start/shift_reg [10]), .C(
        \db_start/shift_reg [11]), .D(\db_start/shift_reg [12]), .Y(n2423) );
  AND4 U1994 ( .A(\db_start/shift_reg [13]), .B(\db_start/shift_reg [14]), .C(
        \db_start/shift_reg [15]), .D(\db_start/shift_reg [1]), .Y(n2422) );
  INV U1995 ( .A(ic_count[2]), .Y(n1348) );
  MX2 U1996 ( .A(n2435), .B(n2436), .S0(score_reg[15]), .Y(n1313) );
  OAI21 U1997 ( .A0(score_reg[14]), .A1(n2144), .B0(n2437), .Y(n2436) );
  INV U1998 ( .A(n2240), .Y(n2437) );
  OAI21 U1999 ( .A0(score_reg[13]), .A1(n2144), .B0(n2438), .Y(n2240) );
  INV U2000 ( .A(n2238), .Y(n2438) );
  OAI21 U2001 ( .A0(score_reg[12]), .A1(n2144), .B0(n2439), .Y(n2238) );
  INV U2002 ( .A(n2235), .Y(n2439) );
  OAI21 U2003 ( .A0(n2236), .A1(n2144), .B0(n2188), .Y(n2235) );
  INV U2004 ( .A(n2440), .Y(n2188) );
  NOR3B U2005 ( .AN(score_reg[13]), .B(n2441), .C(n2241), .Y(n2435) );
  INV U2006 ( .A(n2237), .Y(n2241) );
  NOR3B U2007 ( .AN(n2236), .B(n2138), .C(n2578), .Y(n2237) );
  NOR2 U2010 ( .A(n2280), .B(n2442), .Y(n2440) );
  AOI31 U2011 ( .A0(n2443), .A1(n2444), .A2(n2445), .B0(n2144), .Y(n2442) );
  NAND3B U2012 ( .AN(state[2]), .B(state[0]), .C(state[1]), .Y(n2144) );
  NOR2B U2013 ( .AN(n2446), .B(n2447), .Y(n2445) );
  OAI2BB2 U2014 ( .B0(n2448), .B1(n2184), .A0N(n2419), .A1N(mole6_led), .Y(
        n2447) );
  NOR2B U2015 ( .AN(mole_btns_db_d[5]), .B(mole_btns_db[5]), .Y(n2419) );
  INV U2016 ( .A(mole3_led), .Y(n2184) );
  INV U2017 ( .A(n2418), .Y(n2448) );
  NOR2B U2018 ( .AN(mole_btns_db_d[2]), .B(mole_btns_db[2]), .Y(n2418) );
  AOI22 U2019 ( .A0(n2413), .A1(mole2_led), .B0(n2412), .B1(mole4_led), .Y(
        n2446) );
  NOR2B U2020 ( .AN(mole_btns_db_d[3]), .B(mole_btns_db[3]), .Y(n2412) );
  NOR2B U2021 ( .AN(mole_btns_db_d[1]), .B(mole_btns_db[1]), .Y(n2413) );
  AOI22 U2022 ( .A0(n2416), .A1(mole5_led), .B0(n2417), .B1(mole8_led), .Y(
        n2444) );
  NOR2B U2023 ( .AN(mole_btns_db_d[7]), .B(mole_btns_db[7]), .Y(n2417) );
  NOR2B U2024 ( .AN(mole_btns_db_d[4]), .B(mole_btns_db[4]), .Y(n2416) );
  AOI22 U2025 ( .A0(n2414), .A1(mole7_led), .B0(n2415), .B1(mole1_led), .Y(
        n2443) );
  NOR2B U2026 ( .AN(mole_btns_db_d[0]), .B(mole_btns_db[0]), .Y(n2415) );
  NOR2B U2027 ( .AN(mole_btns_db_d[6]), .B(mole_btns_db[6]), .Y(n2414) );
  INV U2028 ( .A(score_reg[12]), .Y(n2138) );
  NOR2B U2029 ( .AN(n2226), .B(n2136), .Y(n2236) );
  NAND2 U2030 ( .A(n2069), .B(score_reg[11]), .Y(n2136) );
  NOR2B U2031 ( .AN(score_reg[10]), .B(n2122), .Y(n2069) );
  NAND2 U2032 ( .A(score_reg[8]), .B(score_reg[9]), .Y(n2122) );
  NOR2B U2033 ( .AN(n2120), .B(n2449), .Y(n2226) );
  INV U2034 ( .A(n2216), .Y(n2449) );
  NOR2B U2035 ( .AN(n2117), .B(n2208), .Y(n2216) );
  OAI22 U2036 ( .A0(score_reg[3]), .A1(multiplier[3]), .B0(n2450), .B1(n2205), 
        .Y(n2208) );
  OAI2BB2 U2037 ( .B0(n2451), .B1(n2200), .A0N(\u_score_disp/N188 ), .A1N(
        n2557), .Y(n2205) );
  OAI22 U2038 ( .A0(\u_score_disp/N187 ), .A1(n2535), .B0(n2194), .B1(n2452), 
        .Y(n2200) );
  NOR2B U2039 ( .AN(\u_score_disp/N187 ), .B(n2534), .Y(n2452) );
  NOR2 U2040 ( .A(n2028), .B(n2161), .Y(n2194) );
  INV U2041 ( .A(\u_score_disp/N186 ), .Y(n2028) );
  NOR2 U2042 ( .A(\u_score_disp/N188 ), .B(n2557), .Y(n2451) );
  NOR2B U2043 ( .AN(score_reg[3]), .B(n2282), .Y(n2450) );
  NOR2B U2044 ( .AN(score_reg[5]), .B(n2213), .Y(n2117) );
  INV U2045 ( .A(score_reg[4]), .Y(n2213) );
  NOR2B U2046 ( .AN(score_reg[7]), .B(n2542), .Y(n2120) );
  INV U2048 ( .A(score_reg[14]), .Y(n2441) );
  OAI21 U2049 ( .A0(n903), .A1(n902), .B0(n2147), .Y(n1257) );
  INV U2050 ( .A(n2280), .Y(n2147) );
  MX2 U2051 ( .A(n2454), .B(n1256), .S0(\u_interval_cnt/div_cnt [1]), .Y(n1255) );
  NOR2B U2052 ( .AN(n2573), .B(n2456), .Y(n2454) );
  NOR2 U2053 ( .A(n2457), .B(n2458), .Y(n1254) );
  AOI21 U2054 ( .A0(n2561), .A1(n2459), .B0(n1256), .Y(n2458) );
  NOR2 U2055 ( .A(\u_interval_cnt/div_cnt [0]), .B(n2560), .Y(n1256) );
  AOI21 U2056 ( .A0(\u_interval_cnt/div_cnt [1]), .A1(
        \u_interval_cnt/div_cnt [0]), .B0(\u_interval_cnt/div_cnt [2]), .Y(
        n2457) );
  NOR3B U2057 ( .AN(n2573), .B(n2460), .C(n2461), .Y(n1253) );
  AOI2BB1 U2058 ( .A0N(n2459), .A1N(n2456), .B0(\u_interval_cnt/div_cnt [3]), 
        .Y(n2461) );
  NOR2B U2059 ( .AN(n2573), .B(n2462), .Y(n1252) );
  XNOR2 U2060 ( .A(n2460), .B(\u_interval_cnt/div_cnt [4]), .Y(n2462) );
  NOR3B U2061 ( .AN(n2573), .B(n2463), .C(n2464), .Y(n1251) );
  AOI21 U2062 ( .A0(n2460), .A1(\u_interval_cnt/div_cnt [4]), .B0(
        \u_interval_cnt/div_cnt [5]), .Y(n2464) );
  NOR2B U2063 ( .AN(n2573), .B(n2465), .Y(n1250) );
  XNOR2 U2064 ( .A(n2463), .B(\u_interval_cnt/div_cnt [6]), .Y(n2465) );
  NOR3B U2065 ( .AN(n2573), .B(n2466), .C(n2467), .Y(n1249) );
  AOI21 U2066 ( .A0(n2463), .A1(\u_interval_cnt/div_cnt [6]), .B0(
        \u_interval_cnt/div_cnt [7]), .Y(n2467) );
  NOR2B U2067 ( .AN(n2573), .B(n2468), .Y(n1248) );
  XNOR2 U2068 ( .A(n2466), .B(\u_interval_cnt/div_cnt [8]), .Y(n2468) );
  NOR3B U2069 ( .AN(n2573), .B(n2469), .C(n2470), .Y(n1247) );
  AOI21 U2070 ( .A0(\u_interval_cnt/div_cnt [8]), .A1(n2466), .B0(
        \u_interval_cnt/div_cnt [9]), .Y(n2470) );
  NOR2B U2071 ( .AN(n2573), .B(n2471), .Y(n1246) );
  XNOR2 U2072 ( .A(n2469), .B(\u_interval_cnt/div_cnt [10]), .Y(n2471) );
  NOR3B U2073 ( .AN(n2573), .B(n2472), .C(n2473), .Y(n1245) );
  AOI21 U2074 ( .A0(n2469), .A1(\u_interval_cnt/div_cnt [10]), .B0(
        \u_interval_cnt/div_cnt [11]), .Y(n2472) );
  NOR2B U2075 ( .AN(n2573), .B(n2474), .Y(n1244) );
  XNOR2 U2076 ( .A(n2473), .B(\u_interval_cnt/div_cnt [12]), .Y(n2474) );
  NOR3B U2077 ( .AN(n2573), .B(n2475), .C(n2476), .Y(n1243) );
  AOI21 U2078 ( .A0(n2473), .A1(\u_interval_cnt/div_cnt [12]), .B0(
        \u_interval_cnt/div_cnt [13]), .Y(n2475) );
  NOR2B U2079 ( .AN(n2573), .B(n2477), .Y(n1242) );
  XNOR2 U2080 ( .A(\u_interval_cnt/div_cnt [14]), .B(n2476), .Y(n2477) );
  NOR3B U2081 ( .AN(\u_interval_cnt/div_cnt [13]), .B(n2478), .C(n2479), .Y(
        n2476) );
  INV U2082 ( .A(\u_interval_cnt/div_cnt [12]), .Y(n2479) );
  INV U2083 ( .A(n2473), .Y(n2478) );
  NOR3B U2084 ( .AN(\u_interval_cnt/div_cnt [10]), .B(n2480), .C(n2481), .Y(
        n2473) );
  INV U2085 ( .A(n2469), .Y(n2481) );
  NOR3B U2086 ( .AN(\u_interval_cnt/div_cnt [9]), .B(n2482), .C(n2483), .Y(
        n2469) );
  INV U2087 ( .A(n2466), .Y(n2483) );
  NOR3B U2088 ( .AN(\u_interval_cnt/div_cnt [6]), .B(n2484), .C(n2485), .Y(
        n2466) );
  INV U2089 ( .A(n2463), .Y(n2485) );
  NOR3B U2090 ( .AN(\u_interval_cnt/div_cnt [5]), .B(n2486), .C(n2487), .Y(
        n2463) );
  INV U2091 ( .A(\u_interval_cnt/div_cnt [4]), .Y(n2487) );
  INV U2092 ( .A(n2460), .Y(n2486) );
  NOR3B U2093 ( .AN(\u_interval_cnt/div_cnt [3]), .B(n2456), .C(n2459), .Y(
        n2460) );
  INV U2094 ( .A(\u_interval_cnt/div_cnt [11]), .Y(n2480) );
  OAI2BB1 U2095 ( .A0N(n1919), .A1N(n2537), .B0(n2561), .Y(n1153) );
  NOR3B U2096 ( .AN(n2248), .B(n1914), .C(n2573), .Y(n2246) );
  NOR2B U2097 ( .AN(n1915), .B(n2560), .Y(n2455) );
  NAND2 U2098 ( .A(n2488), .B(n2489), .Y(n1915) );
  NOR4BB U2099 ( .AN(n2490), .BN(\u_interval_cnt/div_cnt [5]), .C(n2482), .D(
        n2484), .Y(n2489) );
  INV U2100 ( .A(\u_interval_cnt/div_cnt [7]), .Y(n2484) );
  INV U2101 ( .A(\u_interval_cnt/div_cnt [8]), .Y(n2482) );
  NOR4B U2102 ( .AN(n2491), .B(\u_interval_cnt/div_cnt [12]), .C(
        \u_interval_cnt/div_cnt [10]), .D(\u_interval_cnt/div_cnt [11]), .Y(
        n2490) );
  NOR4 U2103 ( .A(\u_interval_cnt/div_cnt [9]), .B(\u_interval_cnt/div_cnt [6]), .C(\u_interval_cnt/div_cnt [4]), .D(\u_interval_cnt/div_cnt [3]), .Y(n2491)
         );
  NOR4BB U2104 ( .AN(\u_interval_cnt/div_cnt [13]), .BN(
        \u_interval_cnt/div_cnt [14]), .C(n2456), .D(n2459), .Y(n2488) );
  NAND2 U2105 ( .A(\u_interval_cnt/div_cnt [1]), .B(
        \u_interval_cnt/div_cnt [2]), .Y(n2459) );
  INV U2106 ( .A(\u_interval_cnt/div_cnt [0]), .Y(n2456) );
  NOR2B U2107 ( .AN(n2245), .B(ic_count[2]), .Y(n1914) );
  NOR2B U2108 ( .AN(n1919), .B(n2560), .Y(n2245) );
  NAND2 U2110 ( .A(n2561), .B(\u_interval_cnt/done ), .Y(n2248) );
  NOR3B U2111 ( .AN(rstn), .B(n2280), .C(n2169), .Y(n1154) );
  OR2 U2112 ( .A(us_done), .B(game_over_led), .Y(n2169) );
  NOR2B U2113 ( .AN(n905), .B(state[2]), .Y(n2280) );
  NOR2 U2114 ( .A(ic_count[1]), .B(ic_count[0]), .Y(n1919) );
  NOR2 U2115 ( .A(n903), .B(n1331), .Y(n1034) );
  NAND2 U2116 ( .A(state[2]), .B(n905), .Y(n1331) );
  NOR2 U2117 ( .A(state[1]), .B(state[0]), .Y(n905) );
  OAI211 U2118 ( .A0(n2492), .A1(n2556), .B0(n2493), .C0(n2494), .Y(mul_G) );
  OAI211 U2119 ( .A0(n2553), .A1(n2495), .B0(n2496), .C0(n2284), .Y(mul_F) );
  INV U2120 ( .A(n2497), .Y(n2284) );
  OAI21 U2121 ( .A0(n2498), .A1(n2534), .B0(n2499), .Y(mul_E) );
  OAI21 U2122 ( .A0(n2535), .A1(n2499), .B0(n2493), .Y(mul_D) );
  NOR2 U2123 ( .A(n2500), .B(n2501), .Y(n2493) );
  NOR2B U2124 ( .AN(n2553), .B(n2557), .Y(n2500) );
  MX2 U2125 ( .A(multiplier[0]), .B(n2282), .S0(n2557), .Y(n2499) );
  AOI31 U2126 ( .A0(n2502), .A1(n2161), .A2(n2495), .B0(n2503), .Y(mul_C) );
  NOR2B U2127 ( .AN(n2504), .B(n2556), .Y(n2503) );
  MX2 U2128 ( .A(n2535), .B(n2557), .S0(multiplier[3]), .Y(n2502) );
  OAI21 U2129 ( .A0(n2535), .A1(n2492), .B0(n2505), .Y(mul_B) );
  MX2 U2130 ( .A(n2557), .B(multiplier[3]), .S0(n2553), .Y(n2505) );
  XOR2 U2131 ( .A(multiplier[0]), .B(multiplier[3]), .Y(n2492) );
  NAND3B U2132 ( .AN(n2501), .B(n2496), .C(n2281), .Y(mul_A) );
  NAND2B U2133 ( .AN(n2495), .B(n2553), .Y(n2281) );
  AOI31 U2134 ( .A0(n2161), .A1(n2534), .A2(n2495), .B0(n2506), .Y(n2496) );
  INV U2135 ( .A(n2494), .Y(n2506) );
  OAI2BB1 U2136 ( .A0N(multiplier[0]), .A1N(n2556), .B0(n2504), .Y(n2494) );
  NOR2B U2137 ( .AN(n2535), .B(n2282), .Y(n2504) );
  INV U2138 ( .A(multiplier[3]), .Y(n2282) );
  NAND2B U2140 ( .AN(multiplier[3]), .B(n2557), .Y(n2495) );
  AOI21 U2142 ( .A0(n2553), .A1(n2557), .B0(n2507), .Y(n2501) );
  MX2 U2143 ( .A(n2508), .B(n2497), .S0(n2535), .Y(n2507) );
  AOI21 U2144 ( .A0(n2557), .A1(n2498), .B0(n2497), .Y(n2508) );
  NOR2B U2145 ( .AN(multiplier[3]), .B(n2557), .Y(n2497) );
  NOR2B U2146 ( .AN(multiplier[0]), .B(multiplier[3]), .Y(n2498) );
  NOR2B U2147 ( .AN(n2535), .B(n2161), .Y(n2165) );
  INV U2148 ( .A(multiplier[0]), .Y(n2161) );
  OAI211 U2149 ( .A0(n2509), .A1(n2546), .B0(n2511), .C0(n2512), .Y(lvl_G) );
  OAI211 U2150 ( .A0(n2541), .A1(n2513), .B0(n2514), .C0(n2515), .Y(lvl_F) );
  INV U2151 ( .A(n2277), .Y(n2515) );
  INV U2152 ( .A(n2516), .Y(n2514) );
  OAI21 U2153 ( .A0(n2517), .A1(n2518), .B0(n2519), .Y(lvl_E) );
  INV U2154 ( .A(level[1]), .Y(n2518) );
  OAI21 U2155 ( .A0(level[1]), .A1(n2519), .B0(n2511), .Y(lvl_D) );
  NOR2 U2156 ( .A(n2520), .B(n2521), .Y(n2511) );
  NOR2B U2157 ( .AN(n2541), .B(n2547), .Y(n2520) );
  MX2 U2158 ( .A(level[0]), .B(n2522), .S0(n2547), .Y(n2519) );
  AOI22 U2159 ( .A0(n2547), .A1(n2523), .B0(n2524), .B1(n2513), .Y(lvl_C) );
  NOR2B U2160 ( .AN(n2525), .B(level[0]), .Y(n2524) );
  MX2 U2161 ( .A(level[1]), .B(n2547), .S0(level[3]), .Y(n2525) );
  OAI21 U2162 ( .A0(level[1]), .A1(n2509), .B0(n2526), .Y(lvl_B) );
  MX2 U2163 ( .A(n2547), .B(level[3]), .S0(n2541), .Y(n2526) );
  XOR2 U2164 ( .A(level[0]), .B(level[3]), .Y(n2509) );
  OR3 U2165 ( .A(n2278), .B(n2521), .C(n2516), .Y(lvl_A) );
  OAI31 U2166 ( .A0(level[0]), .A1(level[1]), .A2(n2527), .B0(n2512), .Y(n2516) );
  OAI2BB1 U2167 ( .A0N(level[0]), .A1N(n2546), .B0(n2523), .Y(n2512) );
  NOR2B U2168 ( .AN(level[1]), .B(n2522), .Y(n2523) );
  INV U2169 ( .A(level[3]), .Y(n2522) );
  INV U2171 ( .A(n2513), .Y(n2527) );
  AOI21 U2172 ( .A0(n2541), .A1(n2547), .B0(n2528), .Y(n2521) );
  MX2 U2173 ( .A(n2529), .B(n2277), .S0(level[1]), .Y(n2528) );
  AOI21 U2174 ( .A0(n2547), .A1(n2517), .B0(n2277), .Y(n2529) );
  NOR2B U2175 ( .AN(level[3]), .B(n2547), .Y(n2277) );
  NOR2B U2176 ( .AN(level[0]), .B(level[3]), .Y(n2517) );
  NOR2 U2177 ( .A(n2540), .B(n2513), .Y(n2278) );
  NAND2B U2178 ( .AN(level[3]), .B(n2547), .Y(n2513) );
  NOR2B U2180 ( .AN(level[1]), .B(n2154), .Y(n2279) );
  INV U2181 ( .A(level[0]), .Y(n2154) );
  NAND4 U2182 ( .A(n2530), .B(n2531), .C(n2532), .D(n2533), .Y(hit_led) );
  AOI22 U2183 ( .A0(mole8_led), .A1(mole_btns_db[7]), .B0(mole7_led), .B1(
        mole_btns_db[6]), .Y(n2533) );
  AOI22 U2184 ( .A0(mole6_led), .A1(mole_btns_db[5]), .B0(mole5_led), .B1(
        mole_btns_db[4]), .Y(n2532) );
  AOI22 U2185 ( .A0(mole4_led), .A1(mole_btns_db[3]), .B0(mole3_led), .B1(
        mole_btns_db[2]), .Y(n2531) );
  AOI22 U2186 ( .A0(mole1_led), .A1(mole_btns_db[0]), .B0(mole2_led), .B1(
        mole_btns_db[1]), .Y(n2530) );
  NOR3B U2187 ( .AN(state[2]), .B(state[1]), .C(n2420), .Y(n2576) );
  INV U2188 ( .A(state[0]), .Y(n2420) );
  INV U2189 ( .A(multiplier[1]), .Y(n2534) );
  INV U2190 ( .A(n2534), .Y(n2535) );
  INV U2191 ( .A(n2246), .Y(n2536) );
  INV U2192 ( .A(n2536), .Y(n2537) );
  INV U2193 ( .A(n2576), .Y(n2538) );
  INV U2194 ( .A(n2538), .Y(game_over_led) );
  INV U2195 ( .A(n2279), .Y(n2540) );
  INV U2196 ( .A(n2540), .Y(n2541) );
  INV U2197 ( .A(score_reg[6]), .Y(n2542) );
  INV U2198 ( .A(n2542), .Y(n2543) );
  INV U2200 ( .A(n2578), .Y(n2545) );
  INV U2201 ( .A(level[2]), .Y(n2546) );
  INV U2202 ( .A(n2546), .Y(n2547) );
  INV U2203 ( .A(n2261), .Y(n2548) );
  INV U2204 ( .A(n2548), .Y(n2549) );
  INV U2205 ( .A(n1962), .Y(n2550) );
  INV U2206 ( .A(n2550), .Y(n2551) );
  INV U2207 ( .A(n2165), .Y(n2552) );
  INV U2208 ( .A(n2552), .Y(n2553) );
  INV U2209 ( .A(\u_us/N48 ), .Y(n2554) );
  INV U2210 ( .A(n2554), .Y(n2555) );
  INV U2211 ( .A(multiplier[2]), .Y(n2556) );
  INV U2212 ( .A(n2556), .Y(n2557) );
  INV U2213 ( .A(n1961), .Y(n2558) );
  INV U2214 ( .A(n2558), .Y(n2559) );
  INV U2215 ( .A(n1154), .Y(n2560) );
  INV U2216 ( .A(n2560), .Y(n2561) );
  INV U2217 ( .A(n1902), .Y(n2562) );
  INV U2218 ( .A(n2562), .Y(n2563) );
  INV U2219 ( .A(n2029), .Y(n2564) );
  INV U2220 ( .A(n2564), .Y(n2565) );
  INV U2221 ( .A(n1930), .Y(n2566) );
  INV U2222 ( .A(n2566), .Y(n2567) );
  INV U2224 ( .A(n2577), .Y(n2569) );
  INV U2225 ( .A(n1922), .Y(n2570) );
  INV U2226 ( .A(n2570), .Y(n2571) );
  INV U2227 ( .A(n2455), .Y(n2572) );
  INV U2228 ( .A(n2572), .Y(n2573) );
  INV U2229 ( .A(n424), .Y(n2574) );
  INV U2230 ( .A(n2574), .Y(n2575) );
  OR4 U1507 ( .A(n2031), .B(n2032), .C(n2033), .D(n2018), .Y(n2577) );
  OR2 U1554 ( .A(n2440), .B(n2144), .Y(n2578) );
endmodule

