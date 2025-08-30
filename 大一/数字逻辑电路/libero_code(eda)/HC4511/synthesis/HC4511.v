`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7


module HC4511(
       LE,
       BI_N,
       LT_N,
       D,
       L
    );
input  LE;
input  BI_N;
input  LT_N;
input  [3:0] D;
output [6:0] L;

    wire L41, \L_2[0] , \L_2[1] , \L_2[2] , \L_2[3] , \L_2[5] , 
        \L_2[6] , \L_2_i[4]_net_1 , GND, VCC, N_31, N_30, N_38, N_39, 
        N_53, N_54, N_43, N_29, N_51, N_45, N_46, N_48, LE_c, BI_N_c, 
        LT_N_c, \D_c[0] , \D_c[1] , \D_c[2] , \D_c[3] , \L_c[0] , 
        \L_c[1] , \L_c[2] , \L_c[3] , \L_c[4] , \L_c[5] , \L_c[6] , 
        \L_2_0_0[0]_net_1 , \L_2_0_0[3]_net_1 , \L_2_0_0[1]_net_1 , 
        LT_N_c_i;
    
    OR2 \L_2_0[2]  (.A(N_38), .B(N_53), .Y(\L_2[2] ));
    OUTBUF \L_pad[5]  (.D(\L_c[5] ), .PAD(L[5]));
    INBUF LT_N_pad (.PAD(LT_N), .Y(LT_N_c));
    OUTBUF \L_pad[1]  (.D(\L_c[1] ), .PAD(L[1]));
    OR2 \L_2_0[1]  (.A(\L_2_0_0[1]_net_1 ), .B(N_53), .Y(\L_2[1] ));
    VCC VCC_i (.Y(VCC));
    OR3 \L_2_0[6]  (.A(N_48), .B(N_43), .C(N_51), .Y(\L_2[6] ));
    CLKBUF LE_pad (.PAD(LE), .Y(LE_c));
    DLN0P1C1 \L[4]  (.D(\L_2_i[4]_net_1 ), .G(LE_c), .PRE(LT_N_c_i), 
        .CLR(L41), .Q(\L_c[4] ));
    OUTBUF \L_pad[0]  (.D(\L_c[0] ), .PAD(L[0]));
    NOR3 \L_2_0_a4[6]  (.A(\D_c[2] ), .B(\D_c[3] ), .C(\D_c[0] ), .Y(
        N_48));
    INBUF \D_pad[1]  (.PAD(D[1]), .Y(\D_c[1] ));
    DLN0P1C1 \L[2]  (.D(\L_2[2] ), .G(LE_c), .PRE(LT_N_c_i), .CLR(L41), 
        .Q(\L_c[2] ));
    AO1A \L_2_0[3]  (.A(\D_c[1] ), .B(N_51), .C(\L_2_0_0[3]_net_1 ), 
        .Y(\L_2[3] ));
    NOR3B \L_2_i_a4[4]  (.A(\D_c[0] ), .B(\D_c[3] ), .C(\D_c[1] ), .Y(
        N_45));
    OUTBUF \L_pad[3]  (.D(\L_c[3] ), .PAD(L[3]));
    DLN0P1C1 \L[1]  (.D(\L_2[1] ), .G(LE_c), .PRE(LT_N_c_i), .CLR(L41), 
        .Q(\L_c[1] ));
    INBUF BI_N_pad (.PAD(BI_N), .Y(BI_N_c));
    NOR3A \L_2_0_a4_0[0]  (.A(\D_c[2] ), .B(\D_c[3] ), .C(\D_c[1] ), 
        .Y(N_39));
    AO16 \L_2_0_0[1]  (.A(N_30), .B(\D_c[2] ), .C(\D_c[3] ), .Y(
        \L_2_0_0[1]_net_1 ));
    AO18 \L_2_0[5]  (.A(\D_c[3] ), .B(N_29), .C(\D_c[2] ), .Y(\L_2[5] )
        );
    OUTBUF \L_pad[6]  (.D(\L_c[6] ), .PAD(L[6]));
    DLN0P1C1 \L[0]  (.D(\L_2[0] ), .G(LE_c), .PRE(LT_N_c_i), .CLR(L41), 
        .Q(\L_c[0] ));
    NOR3A \L_2_i_a4_0[4]  (.A(\D_c[1] ), .B(\D_c[0] ), .C(\D_c[2] ), 
        .Y(N_46));
    GND GND_i (.Y(GND));
    INBUF \D_pad[2]  (.PAD(D[2]), .Y(\D_c[2] ));
    DLN0P1C1 \L[5]  (.D(\L_2[5] ), .G(LE_c), .PRE(LT_N_c_i), .CLR(L41), 
        .Q(\L_c[5] ));
    OR2B \L_2_i_o2[4]  (.A(\D_c[3] ), .B(\D_c[2] ), .Y(N_31));
    DLN0P1C1 \L[6]  (.D(\L_2[6] ), .G(LE_c), .PRE(LT_N_c_i), .CLR(L41), 
        .Q(\L_c[6] ));
    AO1 \L_2_0_0[0]  (.A(N_53), .B(\D_c[3] ), .C(N_54), .Y(
        \L_2_0_0[0]_net_1 ));
    OR3 \L_2_0[0]  (.A(N_39), .B(N_38), .C(\L_2_0_0[0]_net_1 ), .Y(
        \L_2[0] ));
    NOR3 \L_2_0_a2[1]  (.A(\D_c[1] ), .B(\D_c[0] ), .C(\D_c[2] ), .Y(
        N_53));
    NOR3A \L_2_0_a4[0]  (.A(\D_c[1] ), .B(\D_c[0] ), .C(\D_c[3] ), .Y(
        N_38));
    INBUF \D_pad[0]  (.PAD(D[0]), .Y(\D_c[0] ));
    OR2 \L_2_0_0[3]  (.A(N_43), .B(N_38), .Y(\L_2_0_0[3]_net_1 ));
    NOR2A \L_2_0_a4[3]  (.A(N_29), .B(\D_c[2] ), .Y(N_43));
    OR2B \L_2_0_o2[1]  (.A(\D_c[1] ), .B(\D_c[0] ), .Y(N_30));
    INV LT_N_pad_RNI1KB5 (.A(LT_N_c), .Y(LT_N_c_i));
    NOR3B \L_2_0_a2[6]  (.A(\D_c[2] ), .B(\D_c[0] ), .C(\D_c[3] ), .Y(
        N_51));
    NOR2 \L_2_0_a2[0]  (.A(N_30), .B(\D_c[2] ), .Y(N_54));
    OUTBUF \L_pad[2]  (.D(\L_c[2] ), .PAD(L[2]));
    XNOR2 \L_2_0_o2[3]  (.A(\D_c[1] ), .B(\D_c[0] ), .Y(N_29));
    INBUF \D_pad[3]  (.PAD(D[3]), .Y(\D_c[3] ));
    DLN0P1C1 \L[3]  (.D(\L_2[3] ), .G(LE_c), .PRE(LT_N_c_i), .CLR(L41), 
        .Q(\L_c[3] ));
    NOR2A BI_N_pad_RNIDVRK (.A(LT_N_c), .B(BI_N_c), .Y(L41));
    OUTBUF \L_pad[4]  (.D(\L_c[4] ), .PAD(L[4]));
    NOR3A \L_2_i[4]  (.A(N_31), .B(N_45), .C(N_46), .Y(
        \L_2_i[4]_net_1 ));
    
endmodule
