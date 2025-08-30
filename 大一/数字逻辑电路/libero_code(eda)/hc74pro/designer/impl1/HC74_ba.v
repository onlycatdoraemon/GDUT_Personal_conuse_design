`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7
// File used only for Simulation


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

    wire Q2_RNO_net_1, Q1_0_net_1, S_N1_c, R_N1_c, Clk1_c, D1_c, Q1_c, 
        S_N2_c, R_N2_c, Clk2_c, D2_c, Q2_c, Q2_c_i, Q1_c_i_net_1, 
        \R_N1_pad/U0/NET1 , \S_N1_pad/U0/NET1 , \R_N2_pad/U0/NET1 , 
        \Q2_pad/U0/NET1 , \Q2_pad/U0/NET2 , \Q1_pad/U0/NET1 , 
        \Q1_pad/U0/NET2 , \S_N2_pad/U0/NET1 , \Clk2_pad/U0/NET1 , 
        \D2_pad/U0/NET1 , \D1_pad/U0/NET1 , \Q_N1_pad/U0/NET1 , 
        \Q_N1_pad/U0/NET2 , \Q_N2_pad/U0/NET1 , \Q_N2_pad/U0/NET2 , 
        VCC, \Clk1_pad/U0/NET1 , GND, AFLSDF_VCC, AFLSDF_GND;
    wire GND_power_net1;
    wire VCC_power_net1;
    assign GND = GND_power_net1;
    assign AFLSDF_GND = GND_power_net1;
    assign VCC = VCC_power_net1;
    assign AFLSDF_VCC = VCC_power_net1;
    
    IOTRI_OB_EB \Q2_pad/U0/U1  (.D(Q2_c), .E(VCC), .DOUT(
        \Q2_pad/U0/NET1 ), .EOUT(\Q2_pad/U0/NET2 ));
    IOIN_IB \S_N2_pad/U0/U1  (.YIN(\S_N2_pad/U0/NET1 ), .Y(S_N2_c));
    IOTRI_OB_EB \Q1_pad/U0/U1  (.D(Q1_c), .E(VCC), .DOUT(
        \Q1_pad/U0/NET1 ), .EOUT(\Q1_pad/U0/NET2 ));
    DFN1 Q2_inst_1 (.D(Q2_RNO_net_1), .CLK(Clk2_c), .Q(Q2_c));
    IOPAD_IN \S_N1_pad/U0/U0  (.PAD(S_N1), .Y(\S_N1_pad/U0/NET1 ));
    IOPAD_IN \Clk2_pad/U0/U0  (.PAD(Clk2), .Y(\Clk2_pad/U0/NET1 ));
    IOTRI_OB_EB \Q_N2_pad/U0/U1  (.D(Q2_c_i), .E(VCC), .DOUT(
        \Q_N2_pad/U0/NET1 ), .EOUT(\Q_N2_pad/U0/NET2 ));
    IOPAD_IN \S_N2_pad/U0/U0  (.PAD(S_N2), .Y(\S_N2_pad/U0/NET1 ));
    IOPAD_IN \D1_pad/U0/U0  (.PAD(D1), .Y(\D1_pad/U0/NET1 ));
    IOIN_IB \R_N2_pad/U0/U1  (.YIN(\R_N2_pad/U0/NET1 ), .Y(R_N2_c));
    IOPAD_IN \D2_pad/U0/U0  (.PAD(D2), .Y(\D2_pad/U0/NET1 ));
    AO1B Q1_0 (.A(R_N1_c), .B(D1_c), .C(S_N1_c), .Y(Q1_0_net_1));
    IOPAD_TRI \Q_N1_pad/U0/U0  (.D(\Q_N1_pad/U0/NET1 ), .E(
        \Q_N1_pad/U0/NET2 ), .PAD(Q_N1));
    IOPAD_IN \R_N1_pad/U0/U0  (.PAD(R_N1), .Y(\R_N1_pad/U0/NET1 ));
    IOPAD_IN \Clk1_pad/U0/U0  (.PAD(Clk1), .Y(\Clk1_pad/U0/NET1 ));
    IOPAD_TRI \Q_N2_pad/U0/U0  (.D(\Q_N2_pad/U0/NET1 ), .E(
        \Q_N2_pad/U0/NET2 ), .PAD(Q_N2));
    IOPAD_IN \R_N2_pad/U0/U0  (.PAD(R_N2), .Y(\R_N2_pad/U0/NET1 ));
    INV Q1_c_i (.A(Q1_c), .Y(Q1_c_i_net_1));
    IOPAD_TRI \Q1_pad/U0/U0  (.D(\Q1_pad/U0/NET1 ), .E(
        \Q1_pad/U0/NET2 ), .PAD(Q1));
    AO1B Q2_RNO (.A(R_N2_c), .B(D2_c), .C(S_N2_c), .Y(Q2_RNO_net_1));
    IOIN_IB \S_N1_pad/U0/U1  (.YIN(\S_N1_pad/U0/NET1 ), .Y(S_N1_c));
    IOPAD_TRI \Q2_pad/U0/U0  (.D(\Q2_pad/U0/NET1 ), .E(
        \Q2_pad/U0/NET2 ), .PAD(Q2));
    IOIN_IB \Clk2_pad/U0/U1  (.YIN(\Clk2_pad/U0/NET1 ), .Y(Clk2_c));
    IOIN_IB \D2_pad/U0/U1  (.YIN(\D2_pad/U0/NET1 ), .Y(D2_c));
    DFN1 Q1_inst_1 (.D(Q1_0_net_1), .CLK(Clk1_c), .Q(Q1_c));
    IOTRI_OB_EB \Q_N1_pad/U0/U1  (.D(Q1_c_i_net_1), .E(VCC), .DOUT(
        \Q_N1_pad/U0/NET1 ), .EOUT(\Q_N1_pad/U0/NET2 ));
    IOIN_IB \R_N1_pad/U0/U1  (.YIN(\R_N1_pad/U0/NET1 ), .Y(R_N1_c));
    INV Q_N2_pad_RNO (.A(Q2_c), .Y(Q2_c_i));
    IOIN_IB \D1_pad/U0/U1  (.YIN(\D1_pad/U0/NET1 ), .Y(D1_c));
    IOIN_IB \Clk1_pad/U0/U1  (.YIN(\Clk1_pad/U0/NET1 ), .Y(Clk1_c));
    GND GND_power_inst1 (.Y(GND_power_net1));
    VCC VCC_power_inst1 (.Y(VCC_power_net1));
    
endmodule
