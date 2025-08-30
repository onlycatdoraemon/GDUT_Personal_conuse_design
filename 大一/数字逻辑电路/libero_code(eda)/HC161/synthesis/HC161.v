`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7


module HC161(
       MR_N,
       Clk,
       CEP,
       CET,
       PE_N,
       D,
       Q,
       TC
    );
input  MR_N;
input  Clk;
input  CEP;
input  CET;
input  PE_N;
input  [3:0] D;
output [3:0] Q;
output [3:0] TC;

    wire I_15, I_18, I_16, Q12, \Q_5[0] , \Q_5[1] , \Q_5[2] , \Q_5[3] , 
        \TC_1_RNO[0]_net_1 , VCC, \un1_Q.DWACT_ADD_CI_0_TMP[0] , 
        \un1_Q.DWACT_ADD_CI_0_partial_sum[0] , 
        \un1_Q.DWACT_ADD_CI_0_g_array_12[0] , 
        \un1_Q.DWACT_ADD_CI_0_g_array_1[0] , MR_N_c, Clk_c, CEP_c, 
        CET_c, PE_N_c, \D_c[0] , \D_c[1] , \D_c[2] , \D_c[3] , 
        \Q_c[0] , \Q_c[1] , \Q_c[2] , \Q_c[3] , \TC_c[0] , GND, 
        TC_2_sqmuxa, N_38, N_37, N_36, N_35, un1_Q18_net_1, \TC_2[0] , 
        N_29, \TC_2_0[0] ;
    
    XOR2 un1_Q_I_13 (.A(\Q_c[0] ), .B(Q12), .Y(
        \un1_Q.DWACT_ADD_CI_0_partial_sum[0] ));
    MX2 \Q_RNO_0[0]  (.A(\D_c[0] ), .B(
        \un1_Q.DWACT_ADD_CI_0_partial_sum[0] ), .S(PE_N_c), .Y(N_35));
    XOR2 un1_Q_I_18 (.A(\Q_c[2] ), .B(
        \un1_Q.DWACT_ADD_CI_0_g_array_1[0] ), .Y(I_18));
    NOR2B \Q_RNO[3]  (.A(N_38), .B(MR_N_c), .Y(\Q_5[3] ));
    DFN1 \Q[1]  (.D(\Q_5[1] ), .CLK(Clk_c), .Q(\Q_c[1] ));
    NOR2B \Q_RNO[1]  (.A(N_36), .B(MR_N_c), .Y(\Q_5[1] ));
    MX2 \Q_RNO_0[3]  (.A(\D_c[3] ), .B(I_16), .S(PE_N_c), .Y(N_38));
    VCC VCC_i (.Y(VCC));
    INBUF MR_N_pad (.PAD(MR_N), .Y(MR_N_c));
    DFN1 \TC_1[0]  (.D(\TC_1_RNO[0]_net_1 ), .CLK(Clk_c), .Q(\TC_c[0] )
        );
    MX2 \Q_RNO_0[1]  (.A(\D_c[1] ), .B(I_15), .S(PE_N_c), .Y(N_36));
    XOR2 un1_Q_I_15 (.A(\Q_c[1] ), .B(\un1_Q.DWACT_ADD_CI_0_TMP[0] ), 
        .Y(I_15));
    DFN1 \Q[0]  (.D(\Q_5[0] ), .CLK(Clk_c), .Q(\Q_c[0] ));
    NOR2B un1_Q_I_20 (.A(\un1_Q.DWACT_ADD_CI_0_TMP[0] ), .B(\Q_c[1] ), 
        .Y(\un1_Q.DWACT_ADD_CI_0_g_array_1[0] ));
    OUTBUF \Q_pad[2]  (.D(\Q_c[2] ), .PAD(Q[2]));
    OUTBUF \TC_pad[3]  (.D(GND), .PAD(TC[3]));
    NOR3B \TC_1_RNO_1[0]  (.A(PE_N_c), .B(CEP_c), .C(CET_c), .Y(
        TC_2_sqmuxa));
    INBUF \D_pad[1]  (.PAD(D[1]), .Y(\D_c[1] ));
    MX2 \TC_1_RNO_0[0]  (.A(\TC_2[0] ), .B(\TC_c[0] ), .S(
        un1_Q18_net_1), .Y(N_29));
    NOR2B CET_pad_RNIS8QU (.A(CET_c), .B(CEP_c), .Y(Q12));
    OR2B un1_Q18 (.A(PE_N_c), .B(CEP_c), .Y(un1_Q18_net_1));
    DFN1 \Q[3]  (.D(\Q_5[3] ), .CLK(Clk_c), .Q(\Q_c[3] ));
    NOR2B \Q_RNO[2]  (.A(N_37), .B(MR_N_c), .Y(\Q_5[2] ));
    GND GND_i (.Y(GND));
    NOR3C \TC_1_RNO_2[0]  (.A(\Q_c[1] ), .B(\Q_c[0] ), .C(\TC_2_0[0] ), 
        .Y(\TC_2[0] ));
    INBUF \D_pad[2]  (.PAD(D[2]), .Y(\D_c[2] ));
    MX2 \Q_RNO_0[2]  (.A(\D_c[2] ), .B(I_18), .S(PE_N_c), .Y(N_37));
    INBUF PE_N_pad (.PAD(PE_N), .Y(PE_N_c));
    XOR2 un1_Q_I_16 (.A(\Q_c[3] ), .B(
        \un1_Q.DWACT_ADD_CI_0_g_array_12[0] ), .Y(I_16));
    OUTBUF \Q_pad[3]  (.D(\Q_c[3] ), .PAD(Q[3]));
    OUTBUF \TC_pad[0]  (.D(\TC_c[0] ), .PAD(TC[0]));
    DFN1 \Q[2]  (.D(\Q_5[2] ), .CLK(Clk_c), .Q(\Q_c[2] ));
    AND2 un1_Q_I_1 (.A(\Q_c[0] ), .B(Q12), .Y(
        \un1_Q.DWACT_ADD_CI_0_TMP[0] ));
    OUTBUF \Q_pad[1]  (.D(\Q_c[1] ), .PAD(Q[1]));
    NOR3B \TC_1_RNO[0]  (.A(MR_N_c), .B(N_29), .C(TC_2_sqmuxa), .Y(
        \TC_1_RNO[0]_net_1 ));
    OUTBUF \Q_pad[0]  (.D(\Q_c[0] ), .PAD(Q[0]));
    OUTBUF \TC_pad[1]  (.D(GND), .PAD(TC[1]));
    INBUF \D_pad[0]  (.PAD(D[0]), .Y(\D_c[0] ));
    OUTBUF \TC_pad[2]  (.D(GND), .PAD(TC[2]));
    INBUF CEP_pad (.PAD(CEP), .Y(CEP_c));
    NOR2B \Q_RNO[0]  (.A(N_35), .B(MR_N_c), .Y(\Q_5[0] ));
    NOR2B \TC_1_RNO_3[0]  (.A(\Q_c[3] ), .B(\Q_c[2] ), .Y(\TC_2_0[0] ));
    INBUF CET_pad (.PAD(CET), .Y(CET_c));
    INBUF \D_pad[3]  (.PAD(D[3]), .Y(\D_c[3] ));
    NOR2B un1_Q_I_22 (.A(\un1_Q.DWACT_ADD_CI_0_g_array_1[0] ), .B(
        \Q_c[2] ), .Y(\un1_Q.DWACT_ADD_CI_0_g_array_12[0] ));
    CLKBUF Clk_pad (.PAD(Clk), .Y(Clk_c));
    
endmodule
