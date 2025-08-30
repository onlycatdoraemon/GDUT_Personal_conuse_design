`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7


module HC74(
       S_N1,
       R_N1,
       Clk1,
       D1,
       Q1,
       Q_N1,
       S_N2,
       R_N2,
       Clk2,
       D2,
       Q2,
       Q_N2
    );
input  S_N1;
input  R_N1;
input  Clk1;
input  D1;
output Q1;
output Q_N1;
input  S_N2;
input  R_N2;
input  Clk2;
input  D2;
output Q2;
output Q_N2;

    wire Q2_RNO_net_1, Q1_0_net_1, GND, VCC, S_N1_c, R_N1_c, Clk1_c, 
        D1_c, Q1_c, S_N2_c, R_N2_c, Clk2_c, D2_c, Q2_c, Q2_c_i, 
        Q1_c_i_net_1;
    
    INBUF R_N1_pad (.PAD(R_N1), .Y(R_N1_c));
    INV Q_N2_pad_RNO (.A(Q2_c), .Y(Q2_c_i));
    INBUF S_N1_pad (.PAD(S_N1), .Y(S_N1_c));
    INBUF R_N2_pad (.PAD(R_N2), .Y(R_N2_c));
    OUTBUF Q2_pad (.D(Q2_c), .PAD(Q2));
    OUTBUF Q1_pad (.D(Q1_c), .PAD(Q1));
    DFN1 Q1_inst_1 (.D(Q1_0_net_1), .CLK(Clk1_c), .Q(Q1_c));
    INBUF S_N2_pad (.PAD(S_N2), .Y(S_N2_c));
    INBUF Clk2_pad (.PAD(Clk2), .Y(Clk2_c));
    VCC VCC_i (.Y(VCC));
    GND GND_i (.Y(GND));
    AO1B Q2_RNO (.A(R_N2_c), .B(D2_c), .C(S_N2_c), .Y(Q2_RNO_net_1));
    INBUF D2_pad (.PAD(D2), .Y(D2_c));
    INBUF D1_pad (.PAD(D1), .Y(D1_c));
    OUTBUF Q_N1_pad (.D(Q1_c_i_net_1), .PAD(Q_N1));
    OUTBUF Q_N2_pad (.D(Q2_c_i), .PAD(Q_N2));
    DFN1 Q2_inst_1 (.D(Q2_RNO_net_1), .CLK(Clk2_c), .Q(Q2_c));
    AO1B Q1_0 (.A(R_N1_c), .B(D1_c), .C(S_N1_c), .Y(Q1_0_net_1));
    INV Q1_c_i (.A(Q1_c), .Y(Q1_c_i_net_1));
    INBUF Clk1_pad (.PAD(Clk1), .Y(Clk1_c));
    
endmodule
