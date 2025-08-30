`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7


module HC194(
       MR_N,
       S,
       Clk,
       DSR,
       DSL,
       D,
       Q
    );
input  MR_N;
input  [1:0] S;
input  Clk;
input  DSR;
input  DSL;
input  [3:0] D;
output [3:0] Q;

    wire Q_0_sqmuxa, \Q_6[0] , \Q_6[1] , \Q_6[2] , \Q_6[3] , GND, VCC, 
        N_18, N_17, N_16, N_15, Q_6_sn_N_5_mux, N_13, N_12, N_11, N_10, 
        MR_N_c, \S_c[0] , \S_c[1] , Clk_c, DSR_c, DSL_c, \D_c[0] , 
        \D_c[1] , \D_c[2] , \D_c[3] , \Q_c[0] , \Q_c[1] , \Q_c[2] , 
        \Q_c[3] ;
    
    MX2 \Q_RNO_1[3]  (.A(DSL_c), .B(\Q_c[2] ), .S(\S_c[0] ), .Y(N_13));
    NOR2B \Q_RNO_0[0]  (.A(MR_N_c), .B(\D_c[0] ), .Y(N_15));
    MX2 \Q_RNO[3]  (.A(N_18), .B(N_13), .S(Q_6_sn_N_5_mux), .Y(
        \Q_6[3] ));
    DFN1E0 \Q[1]  (.D(\Q_6[1] ), .CLK(Clk_c), .E(Q_0_sqmuxa), .Q(
        \Q_c[1] ));
    MX2 \Q_RNO[1]  (.A(N_16), .B(N_11), .S(Q_6_sn_N_5_mux), .Y(
        \Q_6[1] ));
    MX2 \Q_RNO_1[2]  (.A(\Q_c[3] ), .B(\Q_c[1] ), .S(\S_c[0] ), .Y(
        N_12));
    INBUF \S_pad[1]  (.PAD(S[1]), .Y(\S_c[1] ));
    NOR2B \Q_RNO_0[3]  (.A(MR_N_c), .B(\D_c[3] ), .Y(N_18));
    VCC VCC_i (.Y(VCC));
    INBUF MR_N_pad (.PAD(MR_N), .Y(MR_N_c));
    NOR2B \Q_RNO_0[1]  (.A(MR_N_c), .B(\D_c[1] ), .Y(N_16));
    DFN1E0 \Q[0]  (.D(\Q_6[0] ), .CLK(Clk_c), .E(Q_0_sqmuxa), .Q(
        \Q_c[0] ));
    MX2 \Q_RNO_1[0]  (.A(\Q_c[1] ), .B(DSR_c), .S(\S_c[0] ), .Y(N_10));
    INBUF DSR_pad (.PAD(DSR), .Y(DSR_c));
    OUTBUF \Q_pad[2]  (.D(\Q_c[2] ), .PAD(Q[2]));
    INBUF \D_pad[1]  (.PAD(D[1]), .Y(\D_c[1] ));
    AOI1B \S_pad_RNIV628_0[1]  (.A(\S_c[0] ), .B(\S_c[1] ), .C(MR_N_c), 
        .Y(Q_6_sn_N_5_mux));
    DFN1E0 \Q[3]  (.D(\Q_6[3] ), .CLK(Clk_c), .E(Q_0_sqmuxa), .Q(
        \Q_c[3] ));
    MX2 \Q_RNO[2]  (.A(N_17), .B(N_12), .S(Q_6_sn_N_5_mux), .Y(
        \Q_6[2] ));
    GND GND_i (.Y(GND));
    NOR3A \S_pad_RNIV628[1]  (.A(MR_N_c), .B(\S_c[0] ), .C(\S_c[1] ), 
        .Y(Q_0_sqmuxa));
    MX2 \Q_RNO_1[1]  (.A(\Q_c[2] ), .B(\Q_c[0] ), .S(\S_c[0] ), .Y(
        N_11));
    INBUF \D_pad[2]  (.PAD(D[2]), .Y(\D_c[2] ));
    NOR2B \Q_RNO_0[2]  (.A(MR_N_c), .B(\D_c[2] ), .Y(N_17));
    OUTBUF \Q_pad[3]  (.D(\Q_c[3] ), .PAD(Q[3]));
    INBUF DSL_pad (.PAD(DSL), .Y(DSL_c));
    DFN1E0 \Q[2]  (.D(\Q_6[2] ), .CLK(Clk_c), .E(Q_0_sqmuxa), .Q(
        \Q_c[2] ));
    OUTBUF \Q_pad[1]  (.D(\Q_c[1] ), .PAD(Q[1]));
    OUTBUF \Q_pad[0]  (.D(\Q_c[0] ), .PAD(Q[0]));
    INBUF \D_pad[0]  (.PAD(D[0]), .Y(\D_c[0] ));
    INBUF \S_pad[0]  (.PAD(S[0]), .Y(\S_c[0] ));
    MX2 \Q_RNO[0]  (.A(N_15), .B(N_10), .S(Q_6_sn_N_5_mux), .Y(
        \Q_6[0] ));
    INBUF \D_pad[3]  (.PAD(D[3]), .Y(\D_c[3] ));
    CLKBUF Clk_pad (.PAD(Clk), .Y(Clk_c));
    
endmodule
