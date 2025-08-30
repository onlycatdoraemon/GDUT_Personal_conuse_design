`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7
// File used only for Simulation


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

    wire S_N1_c, S_N2_c, R_N1_c, R_N2_c, Clk1_c, Clk2_c, J1_c, J2_c, 
        K1_c, K2_c, Q1_c, Q2_c, N_7, Q1_0_sqmuxa, N_10, Q1_4, N_67, 
        Q2_0_sqmuxa, N_68, Q2_4, Q2_c_i, Q1_c_i, \R_N1_pad/U0/NET1 , 
        \S_N1_pad/U0/NET1 , \R_N2_pad/U0/NET1 , \Q2_pad/U0/NET1 , 
        \Q2_pad/U0/NET2 , \Q1_pad/U0/NET1 , \Q1_pad/U0/NET2 , 
        \S_N2_pad/U0/NET1 , \Clk2_pad/U0/NET1 , \J2_pad/U0/NET1 , 
        \J1_pad/U0/NET1 , \K2_pad/U0/NET1 , \K1_pad/U0/NET1 , 
        \Q_N1_pad/U0/NET1 , \Q_N1_pad/U0/NET2 , \Q_N2_pad/U0/NET1 , 
        \Q_N2_pad/U0/NET2 , VCC, \Clk1_pad/U0/NET1 , GND, AFLSDF_VCC, 
        AFLSDF_GND;
    wire GND_power_net1;
    wire VCC_power_net1;
    assign GND = GND_power_net1;
    assign AFLSDF_GND = GND_power_net1;
    assign VCC = VCC_power_net1;
    assign AFLSDF_VCC = VCC_power_net1;
    
    IOPAD_IN \K1_pad/U0/U0  (.PAD(K1), .Y(\K1_pad/U0/NET1 ));
    IOPAD_IN \K2_pad/U0/U0  (.PAD(K2), .Y(\K2_pad/U0/NET1 ));
    IOTRI_OB_EB \Q2_pad/U0/U1  (.D(Q2_c), .E(VCC), .DOUT(
        \Q2_pad/U0/NET1 ), .EOUT(\Q2_pad/U0/NET2 ));
    NOR2A J2_pad_RNIL2SG (.A(R_N2_c), .B(J2_c), .Y(N_68));
    IOIN_IB \S_N2_pad/U0/U1  (.YIN(\S_N2_pad/U0/NET1 ), .Y(S_N2_c));
    IOIN_IB \J2_pad/U0/U1  (.YIN(\J2_pad/U0/NET1 ), .Y(J2_c));
    IOTRI_OB_EB \Q1_pad/U0/U1  (.D(Q1_c), .E(VCC), .DOUT(
        \Q1_pad/U0/NET1 ), .EOUT(\Q1_pad/U0/NET2 ));
    IOIN_IB \J1_pad/U0/U1  (.YIN(\J1_pad/U0/NET1 ), .Y(J1_c));
    DFN0E0 Q2_inst_1 (.D(Q2_4), .CLK(Clk2_c), .E(Q2_0_sqmuxa), .Q(Q2_c)
        );
    IOPAD_IN \S_N1_pad/U0/U0  (.PAD(S_N1), .Y(\S_N1_pad/U0/NET1 ));
    IOPAD_IN \Clk2_pad/U0/U0  (.PAD(Clk2), .Y(\Clk2_pad/U0/NET1 ));
    NOR3B Q2_RNO_1 (.A(R_N2_c), .B(K2_c), .C(Q2_c), .Y(N_67));
    IOTRI_OB_EB \Q_N2_pad/U0/U1  (.D(Q2_c_i), .E(VCC), .DOUT(
        \Q_N2_pad/U0/NET1 ), .EOUT(\Q_N2_pad/U0/NET2 ));
    IOPAD_IN \S_N2_pad/U0/U0  (.PAD(S_N2), .Y(\S_N2_pad/U0/NET1 ));
    NOR3B Q1_RNO_0 (.A(S_N1_c), .B(N_10), .C(K1_c), .Y(Q1_0_sqmuxa));
    IOIN_IB \R_N2_pad/U0/U1  (.YIN(\R_N2_pad/U0/NET1 ), .Y(R_N2_c));
    INV Q_N1_pad_RNO (.A(Q1_c), .Y(Q1_c_i));
    IOPAD_TRI \Q_N1_pad/U0/U0  (.D(\Q_N1_pad/U0/NET1 ), .E(
        \Q_N1_pad/U0/NET2 ), .PAD(Q_N1));
    IOPAD_IN \R_N1_pad/U0/U0  (.PAD(R_N1), .Y(\R_N1_pad/U0/NET1 ));
    NOR3B Q2_RNO_0 (.A(S_N2_c), .B(N_68), .C(K2_c), .Y(Q2_0_sqmuxa));
    IOIN_IB \K2_pad/U0/U1  (.YIN(\K2_pad/U0/NET1 ), .Y(K2_c));
    IOPAD_IN \Clk1_pad/U0/U0  (.PAD(Clk1), .Y(\Clk1_pad/U0/NET1 ));
    IOPAD_TRI \Q_N2_pad/U0/U0  (.D(\Q_N2_pad/U0/NET1 ), .E(
        \Q_N2_pad/U0/NET2 ), .PAD(Q_N2));
    IOPAD_IN \R_N2_pad/U0/U0  (.PAD(R_N2), .Y(\R_N2_pad/U0/NET1 ));
    IOIN_IB \K1_pad/U0/U1  (.YIN(\K1_pad/U0/NET1 ), .Y(K1_c));
    IOPAD_TRI \Q1_pad/U0/U0  (.D(\Q1_pad/U0/NET1 ), .E(
        \Q1_pad/U0/NET2 ), .PAD(Q1));
    OR3A Q2_RNO (.A(S_N2_c), .B(N_68), .C(N_67), .Y(Q2_4));
    IOPAD_IN \J1_pad/U0/U0  (.PAD(J1), .Y(\J1_pad/U0/NET1 ));
    IOIN_IB \S_N1_pad/U0/U1  (.YIN(\S_N1_pad/U0/NET1 ), .Y(S_N1_c));
    IOPAD_TRI \Q2_pad/U0/U0  (.D(\Q2_pad/U0/NET1 ), .E(
        \Q2_pad/U0/NET2 ), .PAD(Q2));
    NOR3B Q1_RNO_1 (.A(R_N1_c), .B(K1_c), .C(Q1_c), .Y(N_7));
    IOPAD_IN \J2_pad/U0/U0  (.PAD(J2), .Y(\J2_pad/U0/NET1 ));
    OR3A Q1_RNO (.A(S_N1_c), .B(N_10), .C(N_7), .Y(Q1_4));
    IOIN_IB \Clk2_pad/U0/U1  (.YIN(\Clk2_pad/U0/NET1 ), .Y(Clk2_c));
    DFN0E0 Q1_inst_1 (.D(Q1_4), .CLK(Clk1_c), .E(Q1_0_sqmuxa), .Q(Q1_c)
        );
    IOTRI_OB_EB \Q_N1_pad/U0/U1  (.D(Q1_c_i), .E(VCC), .DOUT(
        \Q_N1_pad/U0/NET1 ), .EOUT(\Q_N1_pad/U0/NET2 ));
    IOIN_IB \R_N1_pad/U0/U1  (.YIN(\R_N1_pad/U0/NET1 ), .Y(R_N1_c));
    INV Q_N2_pad_RNO (.A(Q2_c), .Y(Q2_c_i));
    IOIN_IB \Clk1_pad/U0/U1  (.YIN(\Clk1_pad/U0/NET1 ), .Y(Clk1_c));
    NOR2A J1_pad_RNIJQF8 (.A(R_N1_c), .B(J1_c), .Y(N_10));
    GND GND_power_inst1 (.Y(GND_power_net1));
    VCC VCC_power_inst1 (.Y(VCC_power_net1));
    
endmodule
