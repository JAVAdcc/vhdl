// Verilog netlist produced by program LSE :  version Diamond (64-bit) 3.14.0.75.2
// Netlist written on Sat Nov 22 19:40:57 2025
//
// Verilog Description of module top
//

module top (key, clk, col, row, seg_left, seg_right, sel_left, 
            sel_right);   // e:/code/vhdl/lab1/top.vhd(4[8:11])
    input [0:3]key;   // e:/code/vhdl/lab1/top.vhd(6[5:8])
    input clk;   // e:/code/vhdl/lab1/top.vhd(7[5:8])
    input [0:3]col;   // e:/code/vhdl/lab1/top.vhd(8[5:8])
    output [0:3]row;   // e:/code/vhdl/lab1/top.vhd(9[5:8])
    output [0:6]seg_left;   // e:/code/vhdl/lab1/top.vhd(10[5:13])
    output [0:6]seg_right;   // e:/code/vhdl/lab1/top.vhd(11[5:14])
    output sel_left;   // e:/code/vhdl/lab1/top.vhd(12[5:13])
    output sel_right;   // e:/code/vhdl/lab1/top.vhd(13[5:14])
    
    wire clk_c /* synthesis SET_AS_NETWORK=clk_c, is_clock=1 */ ;   // e:/code/vhdl/lab1/top.vhd(7[5:8])
    
    wire GND_net, VCC_net, key_c_0, key_c_1, key_c_2, key_c_3, col_c_0, 
        col_c_1, col_c_2, col_c_3, row_c_0, row_c_1, row_c_2, row_c_3, 
        clk_c_enable_6, clk40hz;
    wire [4:0]btn_num;   // e:/code/vhdl/lab1/top.vhd(19[12:19])
    wire [31:0]row_num;   // e:/code/vhdl/lab1/top.vhd(57[18:25])
    wire [3:0]row_0__N_1;
    wire [1:0]row_num_31__N_10;
    
    wire n91, n330, n2400, n2024, seg_left_c_6, seg_left_c_5, seg_left_c_4, 
        seg_left_c_3, seg_left_c_2, seg_left_c_1, seg_left_c_0, seg_right_c_6, 
        seg_right_c_5, seg_right_c_4, seg_right_c_3, seg_right_c_2, 
        seg_right_c_1, seg_right_c_0, n248, n249, n250, n251, n252, 
        n2364, n2363, n2384, n2362, n2361, n2383, n404, n405, 
        n406, n2399, n894, n2381, n982, n2359, n909, n913, n2014, 
        n444, n445, n2408, n912, n1064, n2358, n919, n2357, 
        n479, n480, n2312, n2398, n2035, n41, n2407, n1057, 
        n44, n2298, n29, n2395, n1004, n1038, n24, n889, n2266, 
        n2406, n873, n2405, n1054, n2336, n1036, n2382, n2242, 
        n2360, n2303, n2402, n2324, n2397, n2322, n2249, n2410, 
        n1596, n2396, n2320, n2302, n2301, n2409, n2299;
    
    VHI i2 (.Z(VCC_net));
    seq U2 (.n256({n248, n249, n250, n251, n252}), .seg_right_c_0(seg_right_c_0), 
        .seg_right_c_1(seg_right_c_1), .seg_right_c_2(seg_right_c_2), .seg_right_c_3(seg_right_c_3), 
        .seg_right_c_4(seg_right_c_4), .seg_right_c_5(seg_right_c_5), .seg_right_c_6(seg_right_c_6), 
        .clk_c(clk_c), .GND_net(GND_net), .VCC_net(VCC_net), .seg_left_c_0(seg_left_c_0), 
        .seg_left_c_1(seg_left_c_1), .seg_left_c_2(seg_left_c_2), .seg_left_c_3(seg_left_c_3), 
        .seg_left_c_4(seg_left_c_4), .seg_left_c_5(seg_left_c_5), .seg_left_c_6(seg_left_c_6));   // e:/code/vhdl/lab1/top.vhd(49[9:12])
    LUT4 mux_624_i3_4_lut_4_lut (.A(col_c_2), .B(row_c_1), .C(row_c_0), 
         .D(n2396), .Z(n913)) /* synthesis lut_function=(A (D)+!A (B (C (D))+!B (C+!(D)))) */ ;   // e:/code/vhdl/lab1/top.vhd(79[3] 120[10])
    defparam mux_624_i3_4_lut_4_lut.init = 16'hfa11;
    LUT4 i2_2_lut_3_lut_4_lut_then_3_lut (.A(btn_num[3]), .B(btn_num[4]), 
         .C(btn_num[2]), .Z(n2410)) /* synthesis lut_function=(!(A+((C)+!B))) */ ;
    defparam i2_2_lut_3_lut_4_lut_then_3_lut.init = 16'h0404;
    LUT4 i703_3_lut (.A(row_c_1), .B(row_c_0), .C(n2396), .Z(n1004)) /* synthesis lut_function=(A (B+!(C))+!A (B (C))) */ ;   // e:/code/vhdl/lab1/top.vhd(79[3] 120[10])
    defparam i703_3_lut.init = 16'hcaca;
    LUT4 i2_2_lut_3_lut_4_lut_else_3_lut (.A(btn_num[3]), .B(btn_num[4]), 
         .C(btn_num[1]), .D(btn_num[2]), .Z(n2409)) /* synthesis lut_function=(!(A+((C (D)+!C !(D))+!B))) */ ;
    defparam i2_2_lut_3_lut_4_lut_else_3_lut.init = 16'h0440;
    LUT4 n1054_bdd_4_lut_2055 (.A(n1054), .B(n1057), .C(row_c_1), .D(row_c_0), 
         .Z(n2301)) /* synthesis lut_function=(!(A (C (D)+!C !(D))+!A ((C+!(D))+!B))) */ ;
    defparam n1054_bdd_4_lut_2055.init = 16'h0ea0;
    LUT4 i39_4_lut (.A(row_c_1), .B(row_c_0), .C(n1054), .D(n1057), 
         .Z(n24)) /* synthesis lut_function=(!(A (B+!(C))+!A !(B (D)))) */ ;
    defparam i39_4_lut.init = 16'h6420;
    OB row_pad_0 (.I(row_c_0), .O(row[0]));   // e:/code/vhdl/lab1/top.vhd(9[5:8])
    FD1P3AX row_tmp_i3_i4 (.D(row_0__N_1[3]), .SP(clk_c_enable_6), .CK(clk_c), 
            .Q(row_c_0));   // e:/code/vhdl/lab1/top.vhd(59[9] 74[16])
    defparam row_tmp_i3_i4.GSR = "ENABLED";
    LUT4 i1_2_lut_rep_8_3_lut_3_lut_4_lut (.A(clk40hz), .B(n1064), .C(n2402), 
         .D(row_c_2), .Z(n2397)) /* synthesis lut_function=(!(A+((C+!(D))+!B))) */ ;   // e:/code/vhdl/lab1/top.vhd(59[9] 74[16])
    defparam i1_2_lut_rep_8_3_lut_3_lut_4_lut.init = 16'h0400;
    freqdivider U1 (.clk40hz(clk40hz), .clk_c(clk_c), .GND_net(GND_net), 
            .n1064(n1064));   // e:/code/vhdl/lab1/top.vhd(46[9:20])
    LUT4 n1054_bdd_3_lut_2056 (.A(n1057), .B(row_c_1), .C(row_c_0), .Z(n2302)) /* synthesis lut_function=(A (B (C))) */ ;
    defparam n1054_bdd_3_lut_2056.init = 16'h8080;
    PFUMX i60 (.BLUT(n41), .ALUT(n44), .C0(row_c_2), .Z(n29));
    LUT4 n4_bdd_4_lut_1996 (.A(n2407), .B(btn_num[4]), .C(btn_num[2]), 
         .D(btn_num[3]), .Z(n2320)) /* synthesis lut_function=(!(A (B (C+(D))+!B !(C (D)))+!A ((D)+!B))) */ ;
    defparam n4_bdd_4_lut_1996.init = 16'h204c;
    LUT4 i2_4_lut (.A(key_c_0), .B(key_c_3), .C(key_c_1), .D(key_c_2), 
         .Z(n1038)) /* synthesis lut_function=(!((B ((D)+!C)+!B !(C (D)))+!A)) */ ;   // e:/code/vhdl/lab1/top.vhd(80[4] 119[11])
    defparam i2_4_lut.init = 16'h2080;
    FD1P3AX row_tmp_i3_i3 (.D(row_0__N_1[2]), .SP(clk_c_enable_6), .CK(clk_c), 
            .Q(row_c_1));   // e:/code/vhdl/lab1/top.vhd(59[9] 74[16])
    defparam row_tmp_i3_i3.GSR = "ENABLED";
    FD1P3AX row_tmp_i3_i2 (.D(row_0__N_1[1]), .SP(clk_c_enable_6), .CK(clk_c), 
            .Q(row_c_2));   // e:/code/vhdl/lab1/top.vhd(59[9] 74[16])
    defparam row_tmp_i3_i2.GSR = "ENABLED";
    LUT4 n2320_bdd_4_lut (.A(n2320), .B(row_c_3), .C(n2322), .D(row_c_0), 
         .Z(n2395)) /* synthesis lut_function=(!(A (B ((D)+!C)+!B !(C+(D)))+!A ((D)+!C))) */ ;
    defparam n2320_bdd_4_lut.init = 16'h22f0;
    LUT4 n2299_bdd_2_lut_rep_9_3_lut_3_lut_4_lut (.A(clk40hz), .B(n1064), 
         .C(n2402), .D(n2299), .Z(n2398)) /* synthesis lut_function=(!(A+((C+!(D))+!B))) */ ;   // e:/code/vhdl/lab1/top.vhd(59[9] 74[16])
    defparam n2299_bdd_2_lut_rep_9_3_lut_3_lut_4_lut.init = 16'h0400;
    LUT4 i1350_2_lut (.A(col_c_2), .B(row_c_2), .Z(n894)) /* synthesis lut_function=(A+(B)) */ ;   // e:/code/vhdl/lab1/top.vhd(79[3] 120[10])
    defparam i1350_2_lut.init = 16'heeee;
    LUT4 i2_3_lut_rep_7_4_lut (.A(row_c_2), .B(n2399), .C(row_c_3), .D(n24), 
         .Z(n2396)) /* synthesis lut_function=(!((B+!(C (D)))+!A)) */ ;
    defparam i2_3_lut_rep_7_4_lut.init = 16'h2000;
    OB row_pad_1 (.I(row_c_1), .O(row[1]));   // e:/code/vhdl/lab1/top.vhd(9[5:8])
    LUT4 i2_4_lut_adj_2 (.A(key_c_2), .B(key_c_0), .C(key_c_3), .D(key_c_1), 
         .Z(n1036)) /* synthesis lut_function=(!((B ((D)+!C)+!B !(C (D)))+!A)) */ ;
    defparam i2_4_lut_adj_2.init = 16'h2080;
    LUT4 i1_3_lut_rep_11_4_lut (.A(clk40hz), .B(n1064), .C(n2402), .D(n2035), 
         .Z(n2400)) /* synthesis lut_function=(!(A+!(B (C+(D))))) */ ;   // e:/code/vhdl/lab1/top.vhd(59[9] 74[16])
    defparam i1_3_lut_rep_11_4_lut.init = 16'h4440;
    LUT4 n873_bdd_3_lut_4_lut (.A(clk40hz), .B(n1064), .C(col_c_2), .D(n2035), 
         .Z(n2357)) /* synthesis lut_function=(A (C)+!A !(B ((D)+!C)+!B !(C))) */ ;   // e:/code/vhdl/lab1/top.vhd(59[9] 74[16])
    defparam n873_bdd_3_lut_4_lut.init = 16'hb0f0;
    LUT4 n873_bdd_4_lut_2034 (.A(clk_c_enable_6), .B(n2035), .C(n1596), 
         .D(btn_num[4]), .Z(n2358)) /* synthesis lut_function=(!(A (B+!(C (D)))+!A !(C (D)))) */ ;
    defparam n873_bdd_4_lut_2034.init = 16'h7000;
    LUT4 i1_4_lut (.A(clk_c_enable_6), .B(n2242), .C(n2402), .D(n2359), 
         .Z(n248)) /* synthesis lut_function=(A (B (C)+!B (C+(D)))+!A !(B+!(D))) */ ;   // e:/code/vhdl/lab1/top.vhd(79[3] 120[10])
    defparam i1_4_lut.init = 16'hb3a0;
    LUT4 n406_bdd_3_lut_2014 (.A(n1004), .B(col_c_2), .C(col_c_0), .Z(n2361)) /* synthesis lut_function=(!(A (C)+!A (B))) */ ;
    defparam n406_bdd_3_lut_2014.init = 16'h1b1b;
    LUT4 n406_bdd_3_lut (.A(col_c_2), .B(col_c_0), .C(row_c_2), .Z(n2362)) /* synthesis lut_function=(!(A (B+!(C))+!A (B (C)))) */ ;
    defparam n406_bdd_3_lut.init = 16'h3535;
    LUT4 i1_2_lut_rep_13 (.A(n1036), .B(n1038), .Z(n2402)) /* synthesis lut_function=(A+(B)) */ ;   // e:/code/vhdl/lab1/top.vhd(80[4] 119[11])
    defparam i1_2_lut_rep_13.init = 16'heeee;
    LUT4 i3_4_lut (.A(row_c_3), .B(n1057), .C(row_c_0), .D(n2405), .Z(n2035)) /* synthesis lut_function=(!(((C+!(D))+!B)+!A)) */ ;
    defparam i3_4_lut.init = 16'h0800;
    PFUMX i2032 (.BLUT(n2384), .ALUT(n919), .C0(n2400), .Z(n251));
    GSR GSR_INST (.GSR(VCC_net));
    LUT4 i1_2_lut_rep_10_2_lut_3_lut_4_lut (.A(n1036), .B(n1038), .C(n1064), 
         .D(clk40hz), .Z(n2399)) /* synthesis lut_function=(A+(B+((D)+!C))) */ ;   // e:/code/vhdl/lab1/top.vhd(80[4] 119[11])
    defparam i1_2_lut_rep_10_2_lut_3_lut_4_lut.init = 16'hffef;
    LUT4 n2363_bdd_3_lut (.A(n2363), .B(n2361), .C(n889), .Z(n2364)) /* synthesis lut_function=(A (B+!(C))+!A (B (C))) */ ;
    defparam n2363_bdd_3_lut.init = 16'hcaca;
    OB seg_left_pad_5 (.I(seg_left_c_1), .O(seg_left[5]));   // e:/code/vhdl/lab1/top.vhd(10[5:13])
    IB key_pad_1 (.I(key[1]), .O(key_c_1));   // e:/code/vhdl/lab1/top.vhd(6[5:8])
    OB seg_left_pad_4 (.I(seg_left_c_2), .O(seg_left[4]));   // e:/code/vhdl/lab1/top.vhd(10[5:13])
    IB key_pad_0 (.I(key[0]), .O(key_c_0));   // e:/code/vhdl/lab1/top.vhd(6[5:8])
    OB seg_left_pad_3 (.I(seg_left_c_3), .O(seg_left[3]));   // e:/code/vhdl/lab1/top.vhd(10[5:13])
    OB sel_right_pad (.I(GND_net), .O(sel_right));   // e:/code/vhdl/lab1/top.vhd(13[5:14])
    LUT4 i2_3_lut_4_lut_4_lut (.A(clk_c_enable_6), .B(row_c_3), .C(n2303), 
         .D(n2402), .Z(n889)) /* synthesis lut_function=(!((((D)+!C)+!B)+!A)) */ ;   // e:/code/vhdl/lab1/top.vhd(59[9] 74[16])
    defparam i2_3_lut_4_lut_4_lut.init = 16'h0080;
    OB seg_left_pad_2 (.I(seg_left_c_4), .O(seg_left[2]));   // e:/code/vhdl/lab1/top.vhd(10[5:13])
    OB sel_left_pad (.I(GND_net), .O(sel_left));   // e:/code/vhdl/lab1/top.vhd(12[5:13])
    LUT4 i3_4_lut_adj_3 (.A(n2406), .B(n1054), .C(row_c_3), .D(n2397), 
         .Z(n873)) /* synthesis lut_function=(!(((C+!(D))+!B)+!A)) */ ;
    defparam i3_4_lut_adj_3.init = 16'h0800;
    LUT4 n1057_bdd_4_lut_2008 (.A(n1057), .B(n1054), .C(row_c_2), .D(row_c_3), 
         .Z(n2298)) /* synthesis lut_function=(!(A (B (C (D)+!C !(D))+!B ((D)+!C))+!A ((C+!(D))+!B))) */ ;
    defparam n1057_bdd_4_lut_2008.init = 16'h0ca0;
    LUT4 i1962_4_lut (.A(n2324), .B(n2266), .C(n2399), .D(n2024), .Z(n1596)) /* synthesis lut_function=(A (B+(C))+!A (B+(C+!(D)))) */ ;
    defparam i1962_4_lut.init = 16'hfcfd;
    PFUMX i2030 (.BLUT(n405), .ALUT(n2382), .C0(n2398), .Z(n2383));
    LUT4 i1925_2_lut_3_lut_4_lut_4_lut (.A(clk_c_enable_6), .B(n2299), .C(n889), 
         .D(n2402), .Z(n2242)) /* synthesis lut_function=(A (B (C+!(D))+!B (C))+!A (C)) */ ;   // e:/code/vhdl/lab1/top.vhd(59[9] 74[16])
    defparam i1925_2_lut_3_lut_4_lut_4_lut.init = 16'hf0f8;
    LUT4 n405_bdd_3_lut_2029_3_lut (.A(col_c_2), .B(col_c_0), .C(n1004), 
         .Z(n2381)) /* synthesis lut_function=(A (B (C))+!A (B+!(C))) */ ;   // e:/code/vhdl/lab1/top.vhd(8[5:8])
    defparam n405_bdd_3_lut_2029_3_lut.init = 16'hc5c5;
    LUT4 mux_623_i1_3_lut_4_lut (.A(clk_c_enable_6), .B(n1038), .C(key_c_2), 
         .D(col_c_0), .Z(n982)) /* synthesis lut_function=(A (B (C)+!B (D))+!A (D)) */ ;
    defparam mux_623_i1_3_lut_4_lut.init = 16'hf780;
    LUT4 n4_bdd_4_lut_1999 (.A(n2407), .B(row_c_3), .C(btn_num[2]), .D(btn_num[3]), 
         .Z(n2322)) /* synthesis lut_function=(!(A ((C+(D))+!B)+!A (((D)+!C)+!B))) */ ;
    defparam n4_bdd_4_lut_1999.init = 16'h0048;
    PFUMX mux_214_i3 (.BLUT(n913), .ALUT(n2014), .C0(n2400), .Z(n480));
    OB seg_left_pad_1 (.I(seg_left_c_5), .O(seg_left[1]));   // e:/code/vhdl/lab1/top.vhd(10[5:13])
    OB seg_right_pad_6 (.I(seg_right_c_0), .O(seg_right[6]));   // e:/code/vhdl/lab1/top.vhd(11[5:14])
    LUT4 mux_623_i2_3_lut_4_lut (.A(clk_c_enable_6), .B(n1038), .C(key_c_2), 
         .D(col_c_0), .Z(n909)) /* synthesis lut_function=(!(A (B (C)+!B !(D))+!A !(D))) */ ;
    defparam mux_623_i2_3_lut_4_lut.init = 16'h7f08;
    LUT4 n405_bdd_3_lut_3_lut (.A(col_c_2), .B(col_c_0), .C(row_c_2), 
         .Z(n2382)) /* synthesis lut_function=(A (B (C))+!A (B+!(C))) */ ;   // e:/code/vhdl/lab1/top.vhd(8[5:8])
    defparam n405_bdd_3_lut_3_lut.init = 16'hc5c5;
    OB seg_left_pad_0 (.I(seg_left_c_6), .O(seg_left[0]));   // e:/code/vhdl/lab1/top.vhd(10[5:13])
    OB row_pad_3 (.I(row_c_3), .O(row[3]));   // e:/code/vhdl/lab1/top.vhd(9[5:8])
    OB seg_right_pad_5 (.I(seg_right_c_1), .O(seg_right[5]));   // e:/code/vhdl/lab1/top.vhd(11[5:14])
    LUT4 i2_3_lut (.A(row_c_0), .B(row_c_3), .C(n29), .Z(n2024)) /* synthesis lut_function=(A (B (C))) */ ;
    defparam i2_3_lut.init = 16'h8080;
    OB seg_right_pad_4 (.I(seg_right_c_2), .O(seg_right[4]));   // e:/code/vhdl/lab1/top.vhd(11[5:14])
    IB col_pad_3 (.I(col[3]), .O(col_c_3));   // e:/code/vhdl/lab1/top.vhd(8[5:8])
    OB seg_right_pad_3 (.I(seg_right_c_3), .O(seg_right[3]));   // e:/code/vhdl/lab1/top.vhd(11[5:14])
    IB col_pad_2 (.I(col[2]), .O(col_c_2));   // e:/code/vhdl/lab1/top.vhd(8[5:8])
    IB col_pad_1 (.I(col[1]), .O(col_c_1));   // e:/code/vhdl/lab1/top.vhd(8[5:8])
    LUT4 mux_178_i3_4_lut_4_lut (.A(col_c_2), .B(n1596), .C(n873), .D(btn_num[2]), 
         .Z(n404)) /* synthesis lut_function=(!(A ((C+!(D))+!B)+!A !(B (C+(D))+!B (C)))) */ ;   // e:/code/vhdl/lab1/top.vhd(8[5:8])
    defparam mux_178_i3_4_lut_4_lut.init = 16'h5c50;
    LUT4 i1330_4_lut_4_lut (.A(col_c_2), .B(n873), .C(n2398), .D(n330), 
         .Z(n444)) /* synthesis lut_function=(A (B (C)+!B (C+(D)))+!A (B+(C+(D)))) */ ;   // e:/code/vhdl/lab1/top.vhd(8[5:8])
    defparam i1330_4_lut_4_lut.init = 16'hf7f4;
    LUT4 n2383_bdd_3_lut (.A(n2383), .B(n2381), .C(n889), .Z(n2384)) /* synthesis lut_function=(A (B+!(C))+!A (B (C))) */ ;
    defparam n2383_bdd_3_lut.init = 16'hcaca;
    IB col_pad_0 (.I(col[0]), .O(col_c_0));   // e:/code/vhdl/lab1/top.vhd(8[5:8])
    OB seg_right_pad_2 (.I(seg_right_c_4), .O(seg_right[2]));   // e:/code/vhdl/lab1/top.vhd(11[5:14])
    OB row_pad_2 (.I(row_c_2), .O(row[2]));   // e:/code/vhdl/lab1/top.vhd(9[5:8])
    LUT4 mux_178_i2_4_lut_4_lut (.A(col_c_2), .B(n1596), .C(n873), .D(btn_num[1]), 
         .Z(n405)) /* synthesis lut_function=(!(A ((C+!(D))+!B)+!A !(B (C+(D))+!B (C)))) */ ;   // e:/code/vhdl/lab1/top.vhd(8[5:8])
    defparam mux_178_i2_4_lut_4_lut.init = 16'h5c50;
    FD1P3AX row_tmp_i3_i1 (.D(row_0__N_1[0]), .SP(clk_c_enable_6), .CK(clk_c), 
            .Q(row_c_3));   // e:/code/vhdl/lab1/top.vhd(59[9] 74[16])
    defparam row_tmp_i3_i1.GSR = "ENABLED";
    LUT4 mux_178_i1_4_lut_4_lut (.A(col_c_2), .B(n1596), .C(n873), .D(btn_num[0]), 
         .Z(n406)) /* synthesis lut_function=(!(A ((C+!(D))+!B)+!A !(B (C+(D))+!B (C)))) */ ;   // e:/code/vhdl/lab1/top.vhd(8[5:8])
    defparam mux_178_i1_4_lut_4_lut.init = 16'h5c50;
    PFUMX i2017 (.BLUT(n2364), .ALUT(n2360), .C0(n2400), .Z(n252));
    LUT4 n406_bdd_3_lut_2013_4_lut (.A(clk_c_enable_6), .B(n1036), .C(key_c_0), 
         .D(n982), .Z(n2360)) /* synthesis lut_function=(!(A (B (C)+!B (D))+!A (D))) */ ;
    defparam n406_bdd_3_lut_2013_4_lut.init = 16'h087f;
    LUT4 i1979_2_lut (.A(row_num[1]), .B(row_num[0]), .Z(row_0__N_1[2])) /* synthesis lut_function=(A+!(B)) */ ;
    defparam i1979_2_lut.init = 16'hbbbb;
    LUT4 mux_625_i2_3_lut_4_lut (.A(clk_c_enable_6), .B(n1036), .C(key_c_0), 
         .D(n909), .Z(n919)) /* synthesis lut_function=(A (B (C)+!B (D))+!A (D)) */ ;
    defparam mux_625_i2_3_lut_4_lut.init = 16'hf780;
    OB seg_right_pad_1 (.I(seg_right_c_5), .O(seg_right[1]));   // e:/code/vhdl/lab1/top.vhd(11[5:14])
    IB clk_pad (.I(clk), .O(clk_c));   // e:/code/vhdl/lab1/top.vhd(7[5:8])
    PFUMX i1984 (.BLUT(n2302), .ALUT(n2301), .C0(row_c_2), .Z(n2303));
    IB key_pad_3 (.I(key[3]), .O(key_c_3));   // e:/code/vhdl/lab1/top.vhd(6[5:8])
    OB seg_right_pad_0 (.I(seg_right_c_6), .O(seg_right[0]));   // e:/code/vhdl/lab1/top.vhd(11[5:14])
    PFUMX i2015 (.BLUT(n406), .ALUT(n2362), .C0(n2398), .Z(n2363));
    LUT4 i1972_2_lut (.A(row_num[0]), .B(row_num[1]), .Z(row_0__N_1[1])) /* synthesis lut_function=(A+!(B)) */ ;
    defparam i1972_2_lut.init = 16'hbbbb;
    FD1S3AX btn_num_i0 (.D(n252), .CK(clk_c), .Q(btn_num[0]));   // e:/code/vhdl/lab1/top.vhd(79[3] 120[10])
    defparam btn_num_i0.GSR = "ENABLED";
    LUT4 i1336_2_lut_4_lut (.A(n2397), .B(n24), .C(row_c_3), .D(n2408), 
         .Z(n912)) /* synthesis lut_function=(!(A (B (C+!(D))+!B !(D))+!A !(D))) */ ;
    defparam i1336_2_lut_4_lut.init = 16'h7f00;
    LUT4 sel_right_c_bdd_2_lut_2019_3_lut (.A(row_c_2), .B(row_c_1), .C(n2395), 
         .Z(n2324)) /* synthesis lut_function=(A (B (C))) */ ;
    defparam sel_right_c_bdd_2_lut_2019_3_lut.init = 16'h8080;
    FD1S3AX btn_num_i4 (.D(n248), .CK(clk_c), .Q(btn_num[4]));   // e:/code/vhdl/lab1/top.vhd(79[3] 120[10])
    defparam btn_num_i4.GSR = "ENABLED";
    LUT4 i1314_2_lut_4_lut (.A(clk_c_enable_6), .B(n2035), .C(n2402), 
         .D(n479), .Z(n249)) /* synthesis lut_function=(!(A (B+(C+!(D)))+!A !(D))) */ ;
    defparam i1314_2_lut_4_lut.init = 16'h5700;
    FD1S3AX btn_num_i3 (.D(n249), .CK(clk_c), .Q(btn_num[3]));   // e:/code/vhdl/lab1/top.vhd(79[3] 120[10])
    defparam btn_num_i3.GSR = "ENABLED";
    FD1S3AX btn_num_i2 (.D(n250), .CK(clk_c), .Q(btn_num[2]));   // e:/code/vhdl/lab1/top.vhd(79[3] 120[10])
    defparam btn_num_i2.GSR = "ENABLED";
    FD1S3AX btn_num_i1 (.D(n251), .CK(clk_c), .Q(btn_num[1]));   // e:/code/vhdl/lab1/top.vhd(79[3] 120[10])
    defparam btn_num_i1.GSR = "ENABLED";
    FD1P3AX row_num__i2 (.D(row_num_31__N_10[1]), .SP(clk_c_enable_6), .CK(clk_c), 
            .Q(row_num[1])) /* synthesis lse_init_val=0 */ ;   // e:/code/vhdl/lab1/top.vhd(59[9] 74[16])
    defparam row_num__i2.GSR = "ENABLED";
    FD1P3AX row_num__i1 (.D(row_num_31__N_10[0]), .SP(clk_c_enable_6), .CK(clk_c), 
            .Q(row_num[0])) /* synthesis lse_init_val=0 */ ;   // e:/code/vhdl/lab1/top.vhd(59[9] 74[16])
    defparam row_num__i1.GSR = "ENABLED";
    LUT4 i1_4_lut_4_lut (.A(btn_num[4]), .B(n2336), .C(n91), .D(row_c_1), 
         .Z(n41)) /* synthesis lut_function=(A (C (D))+!A (B (D)+!B (C (D)))) */ ;   // e:/code/vhdl/lab1/top.vhd(79[3] 120[10])
    defparam i1_4_lut_4_lut.init = 16'hf400;
    OB seg_left_pad_6 (.I(seg_left_c_0), .O(seg_left[6]));   // e:/code/vhdl/lab1/top.vhd(10[5:13])
    IB key_pad_2 (.I(key[2]), .O(key_c_2));   // e:/code/vhdl/lab1/top.vhd(6[5:8])
    LUT4 i1_4_lut_4_lut_4_lut (.A(btn_num[4]), .B(n91), .C(n2312), .D(row_c_1), 
         .Z(n44)) /* synthesis lut_function=(!(A ((D)+!B)+!A (B (D)+!B ((D)+!C)))) */ ;   // e:/code/vhdl/lab1/top.vhd(79[3] 120[10])
    defparam i1_4_lut_4_lut_4_lut.init = 16'h00dc;
    LUT4 i1340_2_lut_rep_19 (.A(col_c_2), .B(row_c_1), .Z(n2408)) /* synthesis lut_function=(A+(B)) */ ;   // e:/code/vhdl/lab1/top.vhd(79[3] 120[10])
    defparam i1340_2_lut_rep_19.init = 16'heeee;
    LUT4 sel_right_c_bdd_2_lut_1994_3_lut (.A(row_c_0), .B(row_c_1), .C(n2298), 
         .Z(n2299)) /* synthesis lut_function=(A (B (C))) */ ;
    defparam sel_right_c_bdd_2_lut_1994_3_lut.init = 16'h8080;
    LUT4 i2_3_lut_4_lut (.A(col_c_2), .B(col_c_3), .C(col_c_0), .D(col_c_1), 
         .Z(n1057)) /* synthesis lut_function=(!(((C (D)+!C !(D))+!B)+!A)) */ ;
    defparam i2_3_lut_4_lut.init = 16'h0880;
    LUT4 i1_2_lut_rep_16 (.A(row_c_2), .B(row_c_1), .Z(n2405)) /* synthesis lut_function=(A (B)) */ ;
    defparam i1_2_lut_rep_16.init = 16'h8888;
    PFUMX mux_214_i4 (.BLUT(n444), .ALUT(n912), .C0(n889), .Z(n479));
    LUT4 n4_bdd_3_lut_2001_4_lut (.A(btn_num[0]), .B(btn_num[1]), .C(btn_num[2]), 
         .D(btn_num[3]), .Z(n2312)) /* synthesis lut_function=(!(A ((D)+!C)+!A (B ((D)+!C)+!B (C+!(D))))) */ ;
    defparam n4_bdd_3_lut_2001_4_lut.init = 16'h01e0;
    L6MUX21 mux_222_i3 (.D0(n445), .D1(n480), .SD(n2249), .Z(n250));
    LUT4 i2_3_lut_4_lut_4_lut_adj_4 (.A(clk_c_enable_6), .B(n1036), .C(key_c_2), 
         .D(n1038), .Z(n2014)) /* synthesis lut_function=(!((B+!(C (D)))+!A)) */ ;
    defparam i2_3_lut_4_lut_4_lut_adj_4.init = 16'h2000;
    LUT4 i2_2_lut_rep_17 (.A(row_c_0), .B(row_c_1), .Z(n2406)) /* synthesis lut_function=(A (B)) */ ;
    defparam i2_2_lut_rep_17.init = 16'h8888;
    PFUMX mux_194_i3 (.BLUT(n404), .ALUT(n894), .C0(n2398), .Z(n445));
    LUT4 i666_2_lut_rep_18 (.A(btn_num[0]), .B(btn_num[1]), .Z(n2407)) /* synthesis lut_function=(A+(B)) */ ;
    defparam i666_2_lut_rep_18.init = 16'heeee;
    LUT4 i1961_2_lut_3_lut_4_lut (.A(col_c_0), .B(col_c_1), .C(col_c_3), 
         .D(col_c_2), .Z(n2266)) /* synthesis lut_function=(!(A (B (C (D))))) */ ;
    defparam i1961_2_lut_3_lut_4_lut.init = 16'h7fff;
    LUT4 i1_3_lut_4_lut (.A(col_c_0), .B(col_c_1), .C(col_c_2), .D(col_c_3), 
         .Z(n1054)) /* synthesis lut_function=(!(((C (D)+!C !(D))+!B)+!A)) */ ;
    defparam i1_3_lut_4_lut.init = 16'h0880;
    LUT4 n4_bdd_3_lut_4_lut (.A(btn_num[0]), .B(btn_num[1]), .C(btn_num[2]), 
         .D(btn_num[3]), .Z(n2336)) /* synthesis lut_function=(!(A (C+!(D))+!A (B (C+!(D))+!B !(C (D))))) */ ;
    defparam n4_bdd_3_lut_4_lut.init = 16'h1e00;
    LUT4 i1959_2_lut_rep_12 (.A(clk40hz), .B(n1064), .Z(clk_c_enable_6)) /* synthesis lut_function=(!(A+!(B))) */ ;   // e:/code/vhdl/lab1/top.vhd(59[9] 74[16])
    defparam i1959_2_lut_rep_12.init = 16'h4444;
    LUT4 i1975_2_lut (.A(row_num[0]), .B(row_num[1]), .Z(row_0__N_1[0])) /* synthesis lut_function=(!(A (B))) */ ;
    defparam i1975_2_lut.init = 16'h7777;
    PFUMX i2011 (.BLUT(n2358), .ALUT(n2357), .C0(n873), .Z(n2359));
    LUT4 i1981_2_lut_4_lut (.A(clk_c_enable_6), .B(n2035), .C(n2402), 
         .D(n889), .Z(n2249)) /* synthesis lut_function=(A (B+(C+(D)))+!A (D)) */ ;
    defparam i1981_2_lut_4_lut.init = 16'hffa8;
    LUT4 i1953_2_lut (.A(row_num[1]), .B(row_num[0]), .Z(row_num_31__N_10[1])) /* synthesis lut_function=(!(A (B)+!A !(B))) */ ;
    defparam i1953_2_lut.init = 16'h6666;
    LUT4 i664_1_lut (.A(row_num[0]), .Z(row_num_31__N_10[0])) /* synthesis lut_function=(!(A)) */ ;   // e:/code/vhdl/lab1/top.vhd(70[22:23])
    defparam i664_1_lut.init = 16'h5555;
    LUT4 i1927_2_lut (.A(row_num[0]), .B(row_num[1]), .Z(row_0__N_1[3])) /* synthesis lut_function=(A+(B)) */ ;
    defparam i1927_2_lut.init = 16'heeee;
    LUT4 i1343_2_lut (.A(btn_num[3]), .B(n1596), .Z(n330)) /* synthesis lut_function=(A (B)) */ ;   // e:/code/vhdl/lab1/top.vhd(79[3] 120[10])
    defparam i1343_2_lut.init = 16'h8888;
    VLO i1 (.Z(GND_net));
    PUR PUR_INST (.PUR(VCC_net));
    defparam PUR_INST.RST_PULSE = 1;
    PFUMX i2038 (.BLUT(n2409), .ALUT(n2410), .C0(btn_num[0]), .Z(n91));
    TSALL TSALL_INST (.TSALL(GND_net));
    
endmodule
//
// Verilog Description of module seq
//

module seq (n256, seg_right_c_0, seg_right_c_1, seg_right_c_2, seg_right_c_3, 
            seg_right_c_4, seg_right_c_5, seg_right_c_6, clk_c, GND_net, 
            VCC_net, seg_left_c_0, seg_left_c_1, seg_left_c_2, seg_left_c_3, 
            seg_left_c_4, seg_left_c_5, seg_left_c_6);
    input [4:0]n256;
    output seg_right_c_0;
    output seg_right_c_1;
    output seg_right_c_2;
    output seg_right_c_3;
    output seg_right_c_4;
    output seg_right_c_5;
    output seg_right_c_6;
    input clk_c;
    input GND_net;
    input VCC_net;
    output seg_left_c_0;
    output seg_left_c_1;
    output seg_left_c_2;
    output seg_left_c_3;
    output seg_left_c_4;
    output seg_left_c_5;
    output seg_left_c_6;
    
    wire clk_c /* synthesis SET_AS_NETWORK=clk_c, is_clock=1 */ ;   // e:/code/vhdl/lab1/top.vhd(7[5:8])
    
    SP8KC btn_num_4__I_0 (.DI0(GND_net), .DI1(GND_net), .DI2(GND_net), 
          .DI3(GND_net), .DI4(GND_net), .DI5(GND_net), .DI6(GND_net), 
          .DI7(GND_net), .DI8(GND_net), .AD0(GND_net), .AD1(GND_net), 
          .AD2(GND_net), .AD3(n256[0]), .AD4(n256[1]), .AD5(n256[2]), 
          .AD6(n256[3]), .AD7(n256[4]), .AD8(GND_net), .AD9(GND_net), 
          .AD10(GND_net), .AD11(GND_net), .AD12(GND_net), .CE(VCC_net), 
          .OCE(VCC_net), .CLK(clk_c), .WE(GND_net), .CS0(GND_net), .CS1(GND_net), 
          .CS2(GND_net), .RST(GND_net), .DO0(seg_right_c_0), .DO1(seg_right_c_1), 
          .DO2(seg_right_c_2), .DO3(seg_right_c_3), .DO4(seg_right_c_4), 
          .DO5(seg_right_c_5), .DO6(seg_right_c_6));
    defparam btn_num_4__I_0.DATA_WIDTH = 9;
    defparam btn_num_4__I_0.REGMODE = "OUTREG";
    defparam btn_num_4__I_0.CSDECODE = "0b000";
    defparam btn_num_4__I_0.WRITEMODE = "NORMAL";
    defparam btn_num_4__I_0.GSR = "DISABLED";
    defparam btn_num_4__I_0.RESETMODE = "ASYNC";
    defparam btn_num_4__I_0.ASYNC_RESET_RELEASE = "SYNC";
    defparam btn_num_4__I_0.INIT_DATA = "STATIC";
    defparam btn_num_4__I_0.INITVAL_00 = "0x00000000000000000000000000003D09C1F0EE5F0B6330F26D0607E0F67F0E05F0B6330F26D0607E";
    defparam btn_num_4__I_0.INITVAL_01 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_02 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_03 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_04 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_05 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_06 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_07 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_08 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_09 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_0A = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_0B = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_0C = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_0D = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_0E = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_0F = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_10 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_11 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_12 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_13 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_14 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_15 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_16 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_17 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_18 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_19 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_1A = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_1B = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_1C = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_1D = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_1E = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0.INITVAL_1F = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    SP8KC btn_num_4__I_0_13 (.DI0(GND_net), .DI1(GND_net), .DI2(GND_net), 
          .DI3(GND_net), .DI4(GND_net), .DI5(GND_net), .DI6(GND_net), 
          .DI7(GND_net), .DI8(GND_net), .AD0(GND_net), .AD1(GND_net), 
          .AD2(GND_net), .AD3(n256[0]), .AD4(n256[1]), .AD5(n256[2]), 
          .AD6(n256[3]), .AD7(n256[4]), .AD8(GND_net), .AD9(GND_net), 
          .AD10(GND_net), .AD11(GND_net), .AD12(GND_net), .CE(VCC_net), 
          .OCE(VCC_net), .CLK(clk_c), .WE(GND_net), .CS0(GND_net), .CS1(GND_net), 
          .CS2(GND_net), .RST(GND_net), .DO0(seg_left_c_0), .DO1(seg_left_c_1), 
          .DO2(seg_left_c_2), .DO3(seg_left_c_3), .DO4(seg_left_c_4), 
          .DO5(seg_left_c_5), .DO6(seg_left_c_6));
    defparam btn_num_4__I_0_13.DATA_WIDTH = 9;
    defparam btn_num_4__I_0_13.REGMODE = "OUTREG";
    defparam btn_num_4__I_0_13.CSDECODE = "0b000";
    defparam btn_num_4__I_0_13.WRITEMODE = "NORMAL";
    defparam btn_num_4__I_0_13.GSR = "DISABLED";
    defparam btn_num_4__I_0_13.RESETMODE = "ASYNC";
    defparam btn_num_4__I_0_13.ASYNC_RESET_RELEASE = "SYNC";
    defparam btn_num_4__I_0_13.INIT_DATA = "STATIC";
    defparam btn_num_4__I_0_13.INITVAL_00 = "0x00000000000000000000000000007E0FC7E0FC300603006030060300FC7E0FC7E0FC7E0FC7E0FC7E";
    defparam btn_num_4__I_0_13.INITVAL_01 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_02 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_03 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_04 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_05 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_06 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_07 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_08 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_09 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_0A = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_0B = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_0C = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_0D = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_0E = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_0F = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_10 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_11 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_12 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_13 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_14 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_15 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_16 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_17 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_18 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_19 = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_1A = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_1B = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_1C = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_1D = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_1E = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    defparam btn_num_4__I_0_13.INITVAL_1F = "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000";
    
endmodule
//
// Verilog Description of module freqdivider
//

module freqdivider (clk40hz, clk_c, GND_net, n1064);
    output clk40hz;
    input clk_c;
    input GND_net;
    output n1064;
    
    wire clk_c /* synthesis SET_AS_NETWORK=clk_c, is_clock=1 */ ;   // e:/code/vhdl/lab1/top.vhd(7[5:8])
    
    wire clk40hz_N_87;
    wire [31:0]cnt1;   // e:/code/vhdl/lab1/utils.vhd(101[12:16])
    wire [31:0]n133;
    
    wire n1997, n2006, n2007, n2012, n2246, n2230, n10, n41, 
        n46, n42, n25, n44, n38, n26, n40, n30, n2001, n2002, 
        n2000, n2011, n2005, n2010, n2009, n1999, n2004, n2003, 
        n2008, n1998;
    
    FD1S3AX clk40hz_15 (.D(clk40hz_N_87), .CK(clk_c), .Q(clk40hz)) /* synthesis LSE_LINE_FILE_ID=20, LSE_LCOL=9, LSE_RCOL=20, LSE_LLINE=46, LSE_RLINE=46 */ ;   // e:/code/vhdl/lab1/utils.vhd(103[3] 110[10])
    defparam clk40hz_15.GSR = "ENABLED";
    CCU2D cnt1_645_add_4_1 (.A0(GND_net), .B0(GND_net), .C0(GND_net), 
          .D0(GND_net), .A1(cnt1[0]), .B1(GND_net), .C1(GND_net), .D1(GND_net), 
          .COUT(n1997), .S1(n133[0]));   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645_add_4_1.INIT0 = 16'hF000;
    defparam cnt1_645_add_4_1.INIT1 = 16'h0555;
    defparam cnt1_645_add_4_1.INJECT1_0 = "NO";
    defparam cnt1_645_add_4_1.INJECT1_1 = "NO";
    CCU2D cnt1_645_add_4_21 (.A0(cnt1[19]), .B0(GND_net), .C0(GND_net), 
          .D0(GND_net), .A1(cnt1[20]), .B1(GND_net), .C1(GND_net), .D1(GND_net), 
          .CIN(n2006), .COUT(n2007), .S0(n133[19]), .S1(n133[20]));   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645_add_4_21.INIT0 = 16'hfaaa;
    defparam cnt1_645_add_4_21.INIT1 = 16'hfaaa;
    defparam cnt1_645_add_4_21.INJECT1_0 = "NO";
    defparam cnt1_645_add_4_21.INJECT1_1 = "NO";
    CCU2D cnt1_645_add_4_33 (.A0(cnt1[31]), .B0(GND_net), .C0(GND_net), 
          .D0(GND_net), .A1(GND_net), .B1(GND_net), .C1(GND_net), .D1(GND_net), 
          .CIN(n2012), .S0(n133[31]));   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645_add_4_33.INIT0 = 16'hfaaa;
    defparam cnt1_645_add_4_33.INIT1 = 16'h0000;
    defparam cnt1_645_add_4_33.INJECT1_0 = "NO";
    defparam cnt1_645_add_4_33.INJECT1_1 = "NO";
    FD1S3IX cnt1_645__i31 (.D(n133[31]), .CK(clk_c), .CD(n1064), .Q(cnt1[31])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i31.GSR = "ENABLED";
    LUT4 i1966_4_lut (.A(n2246), .B(n2230), .C(cnt1[7]), .D(n10), .Z(n1064)) /* synthesis lut_function=(!((((D)+!C)+!B)+!A)) */ ;   // e:/code/vhdl/lab1/utils.vhd(104[7:20])
    defparam i1966_4_lut.init = 16'h0080;
    LUT4 i1_2_lut (.A(clk40hz), .B(n1064), .Z(clk40hz_N_87)) /* synthesis lut_function=(!(A (B)+!A !(B))) */ ;
    defparam i1_2_lut.init = 16'h6666;
    LUT4 i1929_4_lut (.A(cnt1[5]), .B(cnt1[4]), .C(cnt1[17]), .D(cnt1[11]), 
         .Z(n2246)) /* synthesis lut_function=(A (B (C (D)))) */ ;
    defparam i1929_4_lut.init = 16'h8000;
    FD1S3IX cnt1_645__i30 (.D(n133[30]), .CK(clk_c), .CD(n1064), .Q(cnt1[30])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i30.GSR = "ENABLED";
    FD1S3IX cnt1_645__i29 (.D(n133[29]), .CK(clk_c), .CD(n1064), .Q(cnt1[29])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i29.GSR = "ENABLED";
    FD1S3IX cnt1_645__i28 (.D(n133[28]), .CK(clk_c), .CD(n1064), .Q(cnt1[28])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i28.GSR = "ENABLED";
    FD1S3IX cnt1_645__i27 (.D(n133[27]), .CK(clk_c), .CD(n1064), .Q(cnt1[27])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i27.GSR = "ENABLED";
    FD1S3IX cnt1_645__i26 (.D(n133[26]), .CK(clk_c), .CD(n1064), .Q(cnt1[26])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i26.GSR = "ENABLED";
    LUT4 i1914_2_lut (.A(cnt1[14]), .B(cnt1[6]), .Z(n2230)) /* synthesis lut_function=(A (B)) */ ;
    defparam i1914_2_lut.init = 16'h8888;
    LUT4 i1_4_lut (.A(n41), .B(cnt1[8]), .C(n46), .D(n42), .Z(n10)) /* synthesis lut_function=(A+((C+(D))+!B)) */ ;
    defparam i1_4_lut.init = 16'hfffb;
    LUT4 i17_4_lut (.A(cnt1[20]), .B(cnt1[19]), .C(cnt1[0]), .D(cnt1[21]), 
         .Z(n41)) /* synthesis lut_function=(A+(B+(C+(D)))) */ ;   // e:/code/vhdl/lab1/utils.vhd(104[7:20])
    defparam i17_4_lut.init = 16'hfffe;
    FD1S3IX cnt1_645__i0 (.D(n133[0]), .CK(clk_c), .CD(n1064), .Q(cnt1[0])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i0.GSR = "ENABLED";
    FD1S3IX cnt1_645__i25 (.D(n133[25]), .CK(clk_c), .CD(n1064), .Q(cnt1[25])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i25.GSR = "ENABLED";
    FD1S3IX cnt1_645__i24 (.D(n133[24]), .CK(clk_c), .CD(n1064), .Q(cnt1[24])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i24.GSR = "ENABLED";
    FD1S3IX cnt1_645__i23 (.D(n133[23]), .CK(clk_c), .CD(n1064), .Q(cnt1[23])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i23.GSR = "ENABLED";
    FD1S3IX cnt1_645__i22 (.D(n133[22]), .CK(clk_c), .CD(n1064), .Q(cnt1[22])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i22.GSR = "ENABLED";
    FD1S3IX cnt1_645__i21 (.D(n133[21]), .CK(clk_c), .CD(n1064), .Q(cnt1[21])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i21.GSR = "ENABLED";
    FD1S3IX cnt1_645__i20 (.D(n133[20]), .CK(clk_c), .CD(n1064), .Q(cnt1[20])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i20.GSR = "ENABLED";
    FD1S3IX cnt1_645__i19 (.D(n133[19]), .CK(clk_c), .CD(n1064), .Q(cnt1[19])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i19.GSR = "ENABLED";
    FD1S3IX cnt1_645__i18 (.D(n133[18]), .CK(clk_c), .CD(n1064), .Q(cnt1[18])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i18.GSR = "ENABLED";
    FD1S3IX cnt1_645__i17 (.D(n133[17]), .CK(clk_c), .CD(n1064), .Q(cnt1[17])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i17.GSR = "ENABLED";
    FD1S3IX cnt1_645__i16 (.D(n133[16]), .CK(clk_c), .CD(n1064), .Q(cnt1[16])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i16.GSR = "ENABLED";
    LUT4 i22_4_lut (.A(n25), .B(n44), .C(n38), .D(n26), .Z(n46)) /* synthesis lut_function=(A+(B+(C+(D)))) */ ;   // e:/code/vhdl/lab1/utils.vhd(104[7:20])
    defparam i22_4_lut.init = 16'hfffe;
    FD1S3IX cnt1_645__i15 (.D(n133[15]), .CK(clk_c), .CD(n1064), .Q(cnt1[15])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i15.GSR = "ENABLED";
    LUT4 i18_4_lut (.A(cnt1[25]), .B(cnt1[16]), .C(cnt1[9]), .D(cnt1[13]), 
         .Z(n42)) /* synthesis lut_function=(A+(B+(C+(D)))) */ ;   // e:/code/vhdl/lab1/utils.vhd(104[7:20])
    defparam i18_4_lut.init = 16'hfffe;
    FD1S3IX cnt1_645__i14 (.D(n133[14]), .CK(clk_c), .CD(n1064), .Q(cnt1[14])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i14.GSR = "ENABLED";
    FD1S3IX cnt1_645__i13 (.D(n133[13]), .CK(clk_c), .CD(n1064), .Q(cnt1[13])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i13.GSR = "ENABLED";
    FD1S3IX cnt1_645__i12 (.D(n133[12]), .CK(clk_c), .CD(n1064), .Q(cnt1[12])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i12.GSR = "ENABLED";
    FD1S3IX cnt1_645__i11 (.D(n133[11]), .CK(clk_c), .CD(n1064), .Q(cnt1[11])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i11.GSR = "ENABLED";
    FD1S3IX cnt1_645__i10 (.D(n133[10]), .CK(clk_c), .CD(n1064), .Q(cnt1[10])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i10.GSR = "ENABLED";
    FD1S3IX cnt1_645__i9 (.D(n133[9]), .CK(clk_c), .CD(n1064), .Q(cnt1[9])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i9.GSR = "ENABLED";
    FD1S3IX cnt1_645__i8 (.D(n133[8]), .CK(clk_c), .CD(n1064), .Q(cnt1[8])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i8.GSR = "ENABLED";
    FD1S3IX cnt1_645__i7 (.D(n133[7]), .CK(clk_c), .CD(n1064), .Q(cnt1[7])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i7.GSR = "ENABLED";
    FD1S3IX cnt1_645__i6 (.D(n133[6]), .CK(clk_c), .CD(n1064), .Q(cnt1[6])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i6.GSR = "ENABLED";
    FD1S3IX cnt1_645__i5 (.D(n133[5]), .CK(clk_c), .CD(n1064), .Q(cnt1[5])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i5.GSR = "ENABLED";
    FD1S3IX cnt1_645__i4 (.D(n133[4]), .CK(clk_c), .CD(n1064), .Q(cnt1[4])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i4.GSR = "ENABLED";
    FD1S3IX cnt1_645__i3 (.D(n133[3]), .CK(clk_c), .CD(n1064), .Q(cnt1[3])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i3.GSR = "ENABLED";
    FD1S3IX cnt1_645__i2 (.D(n133[2]), .CK(clk_c), .CD(n1064), .Q(cnt1[2])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i2.GSR = "ENABLED";
    FD1S3IX cnt1_645__i1 (.D(n133[1]), .CK(clk_c), .CD(n1064), .Q(cnt1[1])) /* synthesis syn_use_carry_chain=1 */ ;   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645__i1.GSR = "ENABLED";
    LUT4 i1_2_lut_adj_1 (.A(cnt1[30]), .B(cnt1[2]), .Z(n25)) /* synthesis lut_function=(A+(B)) */ ;   // e:/code/vhdl/lab1/utils.vhd(104[7:20])
    defparam i1_2_lut_adj_1.init = 16'heeee;
    LUT4 i20_4_lut (.A(cnt1[1]), .B(n40), .C(n30), .D(cnt1[31]), .Z(n44)) /* synthesis lut_function=(A+(B+(C+(D)))) */ ;   // e:/code/vhdl/lab1/utils.vhd(104[7:20])
    defparam i20_4_lut.init = 16'hfffe;
    CCU2D cnt1_645_add_4_11 (.A0(cnt1[9]), .B0(GND_net), .C0(GND_net), 
          .D0(GND_net), .A1(cnt1[10]), .B1(GND_net), .C1(GND_net), .D1(GND_net), 
          .CIN(n2001), .COUT(n2002), .S0(n133[9]), .S1(n133[10]));   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645_add_4_11.INIT0 = 16'hfaaa;
    defparam cnt1_645_add_4_11.INIT1 = 16'hfaaa;
    defparam cnt1_645_add_4_11.INJECT1_0 = "NO";
    defparam cnt1_645_add_4_11.INJECT1_1 = "NO";
    CCU2D cnt1_645_add_4_9 (.A0(cnt1[7]), .B0(GND_net), .C0(GND_net), 
          .D0(GND_net), .A1(cnt1[8]), .B1(GND_net), .C1(GND_net), .D1(GND_net), 
          .CIN(n2000), .COUT(n2001), .S0(n133[7]), .S1(n133[8]));   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645_add_4_9.INIT0 = 16'hfaaa;
    defparam cnt1_645_add_4_9.INIT1 = 16'hfaaa;
    defparam cnt1_645_add_4_9.INJECT1_0 = "NO";
    defparam cnt1_645_add_4_9.INJECT1_1 = "NO";
    CCU2D cnt1_645_add_4_31 (.A0(cnt1[29]), .B0(GND_net), .C0(GND_net), 
          .D0(GND_net), .A1(cnt1[30]), .B1(GND_net), .C1(GND_net), .D1(GND_net), 
          .CIN(n2011), .COUT(n2012), .S0(n133[29]), .S1(n133[30]));   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645_add_4_31.INIT0 = 16'hfaaa;
    defparam cnt1_645_add_4_31.INIT1 = 16'hfaaa;
    defparam cnt1_645_add_4_31.INJECT1_0 = "NO";
    defparam cnt1_645_add_4_31.INJECT1_1 = "NO";
    CCU2D cnt1_645_add_4_19 (.A0(cnt1[17]), .B0(GND_net), .C0(GND_net), 
          .D0(GND_net), .A1(cnt1[18]), .B1(GND_net), .C1(GND_net), .D1(GND_net), 
          .CIN(n2005), .COUT(n2006), .S0(n133[17]), .S1(n133[18]));   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645_add_4_19.INIT0 = 16'hfaaa;
    defparam cnt1_645_add_4_19.INIT1 = 16'hfaaa;
    defparam cnt1_645_add_4_19.INJECT1_0 = "NO";
    defparam cnt1_645_add_4_19.INJECT1_1 = "NO";
    LUT4 i14_4_lut (.A(cnt1[29]), .B(cnt1[18]), .C(cnt1[3]), .D(cnt1[24]), 
         .Z(n38)) /* synthesis lut_function=(A+(B+(C+(D)))) */ ;   // e:/code/vhdl/lab1/utils.vhd(104[7:20])
    defparam i14_4_lut.init = 16'hfffe;
    CCU2D cnt1_645_add_4_29 (.A0(cnt1[27]), .B0(GND_net), .C0(GND_net), 
          .D0(GND_net), .A1(cnt1[28]), .B1(GND_net), .C1(GND_net), .D1(GND_net), 
          .CIN(n2010), .COUT(n2011), .S0(n133[27]), .S1(n133[28]));   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645_add_4_29.INIT0 = 16'hfaaa;
    defparam cnt1_645_add_4_29.INIT1 = 16'hfaaa;
    defparam cnt1_645_add_4_29.INJECT1_0 = "NO";
    defparam cnt1_645_add_4_29.INJECT1_1 = "NO";
    CCU2D cnt1_645_add_4_27 (.A0(cnt1[25]), .B0(GND_net), .C0(GND_net), 
          .D0(GND_net), .A1(cnt1[26]), .B1(GND_net), .C1(GND_net), .D1(GND_net), 
          .CIN(n2009), .COUT(n2010), .S0(n133[25]), .S1(n133[26]));   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645_add_4_27.INIT0 = 16'hfaaa;
    defparam cnt1_645_add_4_27.INIT1 = 16'hfaaa;
    defparam cnt1_645_add_4_27.INJECT1_0 = "NO";
    defparam cnt1_645_add_4_27.INJECT1_1 = "NO";
    CCU2D cnt1_645_add_4_7 (.A0(cnt1[5]), .B0(GND_net), .C0(GND_net), 
          .D0(GND_net), .A1(cnt1[6]), .B1(GND_net), .C1(GND_net), .D1(GND_net), 
          .CIN(n1999), .COUT(n2000), .S0(n133[5]), .S1(n133[6]));   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645_add_4_7.INIT0 = 16'hfaaa;
    defparam cnt1_645_add_4_7.INIT1 = 16'hfaaa;
    defparam cnt1_645_add_4_7.INJECT1_0 = "NO";
    defparam cnt1_645_add_4_7.INJECT1_1 = "NO";
    CCU2D cnt1_645_add_4_17 (.A0(cnt1[15]), .B0(GND_net), .C0(GND_net), 
          .D0(GND_net), .A1(cnt1[16]), .B1(GND_net), .C1(GND_net), .D1(GND_net), 
          .CIN(n2004), .COUT(n2005), .S0(n133[15]), .S1(n133[16]));   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645_add_4_17.INIT0 = 16'hfaaa;
    defparam cnt1_645_add_4_17.INIT1 = 16'hfaaa;
    defparam cnt1_645_add_4_17.INJECT1_0 = "NO";
    defparam cnt1_645_add_4_17.INJECT1_1 = "NO";
    CCU2D cnt1_645_add_4_15 (.A0(cnt1[13]), .B0(GND_net), .C0(GND_net), 
          .D0(GND_net), .A1(cnt1[14]), .B1(GND_net), .C1(GND_net), .D1(GND_net), 
          .CIN(n2003), .COUT(n2004), .S0(n133[13]), .S1(n133[14]));   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645_add_4_15.INIT0 = 16'hfaaa;
    defparam cnt1_645_add_4_15.INIT1 = 16'hfaaa;
    defparam cnt1_645_add_4_15.INJECT1_0 = "NO";
    defparam cnt1_645_add_4_15.INJECT1_1 = "NO";
    LUT4 i2_2_lut (.A(cnt1[15]), .B(cnt1[27]), .Z(n26)) /* synthesis lut_function=(A+(B)) */ ;   // e:/code/vhdl/lab1/utils.vhd(104[7:20])
    defparam i2_2_lut.init = 16'heeee;
    CCU2D cnt1_645_add_4_25 (.A0(cnt1[23]), .B0(GND_net), .C0(GND_net), 
          .D0(GND_net), .A1(cnt1[24]), .B1(GND_net), .C1(GND_net), .D1(GND_net), 
          .CIN(n2008), .COUT(n2009), .S0(n133[23]), .S1(n133[24]));   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645_add_4_25.INIT0 = 16'hfaaa;
    defparam cnt1_645_add_4_25.INIT1 = 16'hfaaa;
    defparam cnt1_645_add_4_25.INJECT1_0 = "NO";
    defparam cnt1_645_add_4_25.INJECT1_1 = "NO";
    LUT4 i16_4_lut (.A(cnt1[26]), .B(cnt1[10]), .C(cnt1[28]), .D(cnt1[12]), 
         .Z(n40)) /* synthesis lut_function=(A+(B+(C+(D)))) */ ;   // e:/code/vhdl/lab1/utils.vhd(104[7:20])
    defparam i16_4_lut.init = 16'hfffe;
    CCU2D cnt1_645_add_4_13 (.A0(cnt1[11]), .B0(GND_net), .C0(GND_net), 
          .D0(GND_net), .A1(cnt1[12]), .B1(GND_net), .C1(GND_net), .D1(GND_net), 
          .CIN(n2002), .COUT(n2003), .S0(n133[11]), .S1(n133[12]));   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645_add_4_13.INIT0 = 16'hfaaa;
    defparam cnt1_645_add_4_13.INIT1 = 16'hfaaa;
    defparam cnt1_645_add_4_13.INJECT1_0 = "NO";
    defparam cnt1_645_add_4_13.INJECT1_1 = "NO";
    CCU2D cnt1_645_add_4_5 (.A0(cnt1[3]), .B0(GND_net), .C0(GND_net), 
          .D0(GND_net), .A1(cnt1[4]), .B1(GND_net), .C1(GND_net), .D1(GND_net), 
          .CIN(n1998), .COUT(n1999), .S0(n133[3]), .S1(n133[4]));   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645_add_4_5.INIT0 = 16'hfaaa;
    defparam cnt1_645_add_4_5.INIT1 = 16'hfaaa;
    defparam cnt1_645_add_4_5.INJECT1_0 = "NO";
    defparam cnt1_645_add_4_5.INJECT1_1 = "NO";
    CCU2D cnt1_645_add_4_23 (.A0(cnt1[21]), .B0(GND_net), .C0(GND_net), 
          .D0(GND_net), .A1(cnt1[22]), .B1(GND_net), .C1(GND_net), .D1(GND_net), 
          .CIN(n2007), .COUT(n2008), .S0(n133[21]), .S1(n133[22]));   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645_add_4_23.INIT0 = 16'hfaaa;
    defparam cnt1_645_add_4_23.INIT1 = 16'hfaaa;
    defparam cnt1_645_add_4_23.INJECT1_0 = "NO";
    defparam cnt1_645_add_4_23.INJECT1_1 = "NO";
    LUT4 i6_2_lut (.A(cnt1[23]), .B(cnt1[22]), .Z(n30)) /* synthesis lut_function=(A+(B)) */ ;   // e:/code/vhdl/lab1/utils.vhd(104[7:20])
    defparam i6_2_lut.init = 16'heeee;
    CCU2D cnt1_645_add_4_3 (.A0(cnt1[1]), .B0(GND_net), .C0(GND_net), 
          .D0(GND_net), .A1(cnt1[2]), .B1(GND_net), .C1(GND_net), .D1(GND_net), 
          .CIN(n1997), .COUT(n1998), .S0(n133[1]), .S1(n133[2]));   // e:/code/vhdl/lab1/utils.vhd(108[13:17])
    defparam cnt1_645_add_4_3.INIT0 = 16'hfaaa;
    defparam cnt1_645_add_4_3.INIT1 = 16'hfaaa;
    defparam cnt1_645_add_4_3.INJECT1_0 = "NO";
    defparam cnt1_645_add_4_3.INJECT1_1 = "NO";
    
endmodule
//
// Verilog Description of module PUR
// module not written out since it is a black-box. 
//

//
// Verilog Description of module TSALL
// module not written out since it is a black-box. 
//

