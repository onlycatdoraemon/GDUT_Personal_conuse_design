`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7
// File used only for Simulation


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

    wire Q_0_sqmuxa, \Q_6[0] , \Q_6[1] , \Q_6[2] , \Q_6[3] , N_18, 
        N_17, N_16, N_15, Q_6_sn_N_5_mux, N_13, N_12, N_11, N_10, 
        MR_N_c, \S_c[0] , \S_c[1] , Clk_c, DSR_c, DSL_c, \D_c[0] , 
        \D_c[1] , \D_c[2] , \D_c[3] , \Q_c[0] , \Q_c[1] , \Q_c[2] , 
        \Q_c[3] , \S_pad[1]/U0/NET1 , \MR_N_pad/U0/NET1 , 
        \DSR_pad/U0/NET1 , \Q_pad[2]/U0/NET1 , \Q_pad[2]/U0/NET2 , 
        \D_pad[1]/U0/NET1 , \D_pad[2]/U0/NET1 , \Q_pad[3]/U0/NET1 , 
        \Q_pad[3]/U0/NET2 , \DSL_pad/U0/NET1 , \Q_pad[1]/U0/NET1 , 
        \Q_pad[1]/U0/NET2 , \Q_pad[0]/U0/NET1 , \Q_pad[0]/U0/NET2 , 
        VCC, \D_pad[0]/U0/NET1 , \S_pad[0]/U0/NET1 , 
        \D_pad[3]/U0/NET1 , \Clk_pad/U0/NET1 , AFLSDF_VCC, AFLSDF_GND;
    wire GND_power_net1;
    wire VCC_power_net1;
    assign AFLSDF_GND = GND_power_net1;
    assign VCC = VCC_power_net1;
    assign AFLSDF_VCC = VCC_power_net1;
    
    MX2 \Q_RNO_1[3]  (.A(DSL_c), .B(\Q_c[2] ), .S(\S_c[0] ), .Y(N_13));
    NOR2B \Q_RNO_0[0]  (.A(MR_N_c), .B(\D_c[0] ), .Y(N_15));
    IOTRI_OB_EB \Q_pad[0]/U0/U1  (.D(\Q_c[0] ), .E(VCC), .DOUT(
        \Q_pad[0]/U0/NET1 ), .EOUT(\Q_pad[0]/U0/NET2 ));
    MX2 \Q_RNO[3]  (.A(N_18), .B(N_13), .S(Q_6_sn_N_5_mux), .Y(
        \Q_6[3] ));
    DFN1E0 \Q[1]  (.D(\Q_6[1] ), .CLK(Clk_c), .E(Q_0_sqmuxa), .Q(
        \Q_c[1] ));
    MX2 \Q_RNO[1]  (.A(N_16), .B(N_11), .S(Q_6_sn_N_5_mux), .Y(
        \Q_6[1] ));
    MX2 \Q_RNO_1[2]  (.A(\Q_c[3] ), .B(\Q_c[1] ), .S(\S_c[0] ), .Y(
        N_12));
    IOTRI_OB_EB \Q_pad[1]/U0/U1  (.D(\Q_c[1] ), .E(VCC), .DOUT(
        \Q_pad[1]/U0/NET1 ), .EOUT(\Q_pad[1]/U0/NET2 ));
    IOPAD_IN \MR_N_pad/U0/U0  (.PAD(MR_N), .Y(\MR_N_pad/U0/NET1 ));
    NOR2B \Q_RNO_0[3]  (.A(MR_N_c), .B(\D_c[3] ), .Y(N_18));
    IOPAD_TRI \Q_pad[3]/U0/U0  (.D(\Q_pad[3]/U0/NET1 ), .E(
        \Q_pad[3]/U0/NET2 ), .PAD(Q[3]));
    IOTRI_OB_EB \Q_pad[2]/U0/U1  (.D(\Q_c[2] ), .E(VCC), .DOUT(
        \Q_pad[2]/U0/NET1 ), .EOUT(\Q_pad[2]/U0/NET2 ));
    IOPAD_IN \DSL_pad/U0/U0  (.PAD(DSL), .Y(\DSL_pad/U0/NET1 ));
    NOR2B \Q_RNO_0[1]  (.A(MR_N_c), .B(\D_c[1] ), .Y(N_16));
    IOPAD_IN \D_pad[3]/U0/U0  (.PAD(D[3]), .Y(\D_pad[3]/U0/NET1 ));
    DFN1E0 \Q[0]  (.D(\Q_6[0] ), .CLK(Clk_c), .E(Q_0_sqmuxa), .Q(
        \Q_c[0] ));
    MX2 \Q_RNO_1[0]  (.A(\Q_c[1] ), .B(DSR_c), .S(\S_c[0] ), .Y(N_10));
    IOIN_IB \D_pad[1]/U0/U1  (.YIN(\D_pad[1]/U0/NET1 ), .Y(\D_c[1] ));
    AOI1B \S_pad_RNIV628_0[1]  (.A(\S_c[0] ), .B(\S_c[1] ), .C(MR_N_c), 
        .Y(Q_6_sn_N_5_mux));
    IOPAD_TRI \Q_pad[0]/U0/U0  (.D(\Q_pad[0]/U0/NET1 ), .E(
        \Q_pad[0]/U0/NET2 ), .PAD(Q[0]));
    DFN1E0 \Q[3]  (.D(\Q_6[3] ), .CLK(Clk_c), .E(Q_0_sqmuxa), .Q(
        \Q_c[3] ));
    IOIN_IB \D_pad[2]/U0/U1  (.YIN(\D_pad[2]/U0/NET1 ), .Y(\D_c[2] ));
    CLKIO \Clk_pad/U0/U1  (.A(\Clk_pad/U0/NET1 ), .Y(Clk_c));
    MX2 \Q_RNO[2]  (.A(N_17), .B(N_12), .S(Q_6_sn_N_5_mux), .Y(
        \Q_6[2] ));
    IOIN_IB \D_pad[0]/U0/U1  (.YIN(\D_pad[0]/U0/NET1 ), .Y(\D_c[0] ));
    IOIN_IB \S_pad[1]/U0/U1  (.YIN(\S_pad[1]/U0/NET1 ), .Y(\S_c[1] ));
    NOR3A \S_pad_RNIV628[1]  (.A(MR_N_c), .B(\S_c[0] ), .C(\S_c[1] ), 
        .Y(Q_0_sqmuxa));
    MX2 \Q_RNO_1[1]  (.A(\Q_c[2] ), .B(\Q_c[0] ), .S(\S_c[0] ), .Y(
        N_11));
    IOPAD_TRI \Q_pad[1]/U0/U0  (.D(\Q_pad[1]/U0/NET1 ), .E(
        \Q_pad[1]/U0/NET2 ), .PAD(Q[1]));
    IOPAD_TRI \Q_pad[2]/U0/U0  (.D(\Q_pad[2]/U0/NET1 ), .E(
        \Q_pad[2]/U0/NET2 ), .PAD(Q[2]));
    NOR2B \Q_RNO_0[2]  (.A(MR_N_c), .B(\D_c[2] ), .Y(N_17));
    IOIN_IB \S_pad[0]/U0/U1  (.YIN(\S_pad[0]/U0/NET1 ), .Y(\S_c[0] ));
    IOPAD_IN \DSR_pad/U0/U0  (.PAD(DSR), .Y(\DSR_pad/U0/NET1 ));
    DFN1E0 \Q[2]  (.D(\Q_6[2] ), .CLK(Clk_c), .E(Q_0_sqmuxa), .Q(
        \Q_c[2] ));
    IOPAD_IN \Clk_pad/U0/U0  (.PAD(Clk), .Y(\Clk_pad/U0/NET1 ));
    IOPAD_IN \D_pad[1]/U0/U0  (.PAD(D[1]), .Y(\D_pad[1]/U0/NET1 ));
    IOTRI_OB_EB \Q_pad[3]/U0/U1  (.D(\Q_c[3] ), .E(VCC), .DOUT(
        \Q_pad[3]/U0/NET1 ), .EOUT(\Q_pad[3]/U0/NET2 ));
    IOIN_IB \DSR_pad/U0/U1  (.YIN(\DSR_pad/U0/NET1 ), .Y(DSR_c));
    MX2 \Q_RNO[0]  (.A(N_15), .B(N_10), .S(Q_6_sn_N_5_mux), .Y(
        \Q_6[0] ));
    IOPAD_IN \D_pad[2]/U0/U0  (.PAD(D[2]), .Y(\D_pad[2]/U0/NET1 ));
    IOIN_IB \D_pad[3]/U0/U1  (.YIN(\D_pad[3]/U0/NET1 ), .Y(\D_c[3] ));
    IOIN_IB \MR_N_pad/U0/U1  (.YIN(\MR_N_pad/U0/NET1 ), .Y(MR_N_c));
    IOPAD_IN \D_pad[0]/U0/U0  (.PAD(D[0]), .Y(\D_pad[0]/U0/NET1 ));
    IOPAD_IN \S_pad[1]/U0/U0  (.PAD(S[1]), .Y(\S_pad[1]/U0/NET1 ));
    IOIN_IB \DSL_pad/U0/U1  (.YIN(\DSL_pad/U0/NET1 ), .Y(DSL_c));
    IOPAD_IN \S_pad[0]/U0/U0  (.PAD(S[0]), .Y(\S_pad[0]/U0/NET1 ));
    GND GND_power_inst1 (.Y(GND_power_net1));
    VCC VCC_power_inst1 (.Y(VCC_power_net1));
    
endmodule
