`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7


module HC112(
       S_N1,
       S_N2,
       R_N1,
       R_N2,
       Clk1,
       Clk2,
       J1,
       J2,
       K1,
       K2,
       Q1,
       Q2,
       Q_N1,
       Q_N2
    );
input  S_N1;
input  S_N2;
input  R_N1;
input  R_N2;
input  Clk1;
input  Clk2;
input  J1;
input  J2;
input  K1;
input  K2;
output Q1;
output Q2;
output Q_N1;
output Q_N2;

    wire GND, VCC, S_N1_c, S_N2_c, R_N1_c, R_N2_c, Clk1_c, Clk2_c, 
        J1_c, J2_c, K1_c, K2_c, Q1_c, Q2_c, N_7, Q1_0_sqmuxa, N_10, 
        Q1_4, N_67, Q2_0_sqmuxa, N_68, Q2_4, Q2_c_i, Q1_c_i;
    
    INBUF R_N1_pad (.PAD(R_N1), .Y(R_N1_c));
    INV Q_N2_pad_RNO (.A(Q2_c), .Y(Q2_c_i));
    INBUF S_N1_pad (.PAD(S_N1), .Y(S_N1_c));
    NOR3B Q2_RNO_0 (.A(S_N2_c), .B(N_68), .C(K2_c), .Y(Q2_0_sqmuxa));
    NOR3B Q2_RNO_1 (.A(R_N2_c), .B(K2_c), .C(Q2_c), .Y(N_67));
    NOR2A J1_pad_RNIJQF8 (.A(R_N1_c), .B(J1_c), .Y(N_10));
    NOR3B Q1_RNO_0 (.A(S_N1_c), .B(N_10), .C(K1_c), .Y(Q1_0_sqmuxa));
    INBUF R_N2_pad (.PAD(R_N2), .Y(R_N2_c));
    OUTBUF Q2_pad (.D(Q2_c), .PAD(Q2));
    OUTBUF Q1_pad (.D(Q1_c), .PAD(Q1));
    DFN0E0 Q1_inst_1 (.D(Q1_4), .CLK(Clk1_c), .E(Q1_0_sqmuxa), .Q(Q1_c)
        );
    INBUF S_N2_pad (.PAD(S_N2), .Y(S_N2_c));
    OR3A Q1_RNO (.A(S_N1_c), .B(N_10), .C(N_7), .Y(Q1_4));
    INBUF Clk2_pad (.PAD(Clk2), .Y(Clk2_c));
    VCC VCC_i (.Y(VCC));
    INV Q_N1_pad_RNO (.A(Q1_c), .Y(Q1_c_i));
    INBUF J2_pad (.PAD(J2), .Y(J2_c));
    INBUF J1_pad (.PAD(J1), .Y(J1_c));
    GND GND_i (.Y(GND));
    OR3A Q2_RNO (.A(S_N2_c), .B(N_68), .C(N_67), .Y(Q2_4));
    INBUF K2_pad (.PAD(K2), .Y(K2_c));
    INBUF K1_pad (.PAD(K1), .Y(K1_c));
    OUTBUF Q_N1_pad (.D(Q1_c_i), .PAD(Q_N1));
    NOR3B Q1_RNO_1 (.A(R_N1_c), .B(K1_c), .C(Q1_c), .Y(N_7));
    OUTBUF Q_N2_pad (.D(Q2_c_i), .PAD(Q_N2));
    DFN0E0 Q2_inst_1 (.D(Q2_4), .CLK(Clk2_c), .E(Q2_0_sqmuxa), .Q(Q2_c)
        );
    NOR2A J2_pad_RNIL2SG (.A(R_N2_c), .B(J2_c), .Y(N_68));
    INBUF Clk1_pad (.PAD(Clk1), .Y(Clk1_c));
    
endmodule
