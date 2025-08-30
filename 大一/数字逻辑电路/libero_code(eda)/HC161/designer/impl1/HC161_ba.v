`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7
// File used only for Simulation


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
        \TC_1_RNO[0]_net_1 , \un1_Q.DWACT_ADD_CI_0_TMP[0] , 
        \un1_Q.DWACT_ADD_CI_0_partial_sum[0] , 
        \un1_Q.DWACT_ADD_CI_0_g_array_1[0] , MR_N_c, Clk_c, CEP_c, 
        CET_c, PE_N_c, \D_c[0] , \D_c[1] , \D_c[2] , \D_c[3] , 
        \Q_c[0] , \Q_c[1] , \Q_c[2] , \Q_c[3] , \TC_c[0] , TC_2_sqmuxa, 
        N_38, N_37, N_36, N_35, un1_Q18_net_1, \TC_2[0] , N_29, 
        \TC_2_0[0] , \MR_N_pad/U0/NET1 , \Q_pad[2]/U0/NET1 , 
        \Q_pad[2]/U0/NET2 , \TC_pad[3]/U0/NET1 , \TC_pad[3]/U0/NET2 , 
        \D_pad[1]/U0/NET1 , \D_pad[2]/U0/NET1 , \PE_N_pad/U0/NET1 , 
        \Q_pad[3]/U0/NET1 , \Q_pad[3]/U0/NET2 , \TC_pad[0]/U0/NET1 , 
        \TC_pad[0]/U0/NET2 , \Q_pad[1]/U0/NET1 , \Q_pad[1]/U0/NET2 , 
        \Q_pad[0]/U0/NET1 , \Q_pad[0]/U0/NET2 , \TC_pad[1]/U0/NET1 , 
        \TC_pad[1]/U0/NET2 , \D_pad[0]/U0/NET1 , \TC_pad[2]/U0/NET1 , 
        \TC_pad[2]/U0/NET2 , VCC, \CEP_pad/U0/NET1 , \CET_pad/U0/NET1 , 
        \D_pad[3]/U0/NET1 , \Clk_pad/U0/NET1 , GND, AFLSDF_VCC, 
        AFLSDF_GND;
    wire GND_power_net1;
    wire VCC_power_net1;
    assign GND = GND_power_net1;
    assign AFLSDF_GND = GND_power_net1;
    assign VCC = VCC_power_net1;
    assign AFLSDF_VCC = VCC_power_net1;
    
    XOR2 un1_Q_I_13 (.A(\Q_c[0] ), .B(Q12), .Y(
        \un1_Q.DWACT_ADD_CI_0_partial_sum[0] ));
    MX2 \Q_RNO_0[0]  (.A(\D_c[0] ), .B(
        \un1_Q.DWACT_ADD_CI_0_partial_sum[0] ), .S(PE_N_c), .Y(N_35));
    IOIN_IB \CEP_pad/U0/U1  (.YIN(\CEP_pad/U0/NET1 ), .Y(CEP_c));
    XOR2 un1_Q_I_18 (.A(\Q_c[2] ), .B(
        \un1_Q.DWACT_ADD_CI_0_g_array_1[0] ), .Y(I_18));
    IOTRI_OB_EB \Q_pad[0]/U0/U1  (.D(\Q_c[0] ), .E(VCC), .DOUT(
        \Q_pad[0]/U0/NET1 ), .EOUT(\Q_pad[0]/U0/NET2 ));
    NOR2B \Q_RNO[3]  (.A(N_38), .B(MR_N_c), .Y(\Q_5[3] ));
    DFN1 \Q[1]  (.D(\Q_5[1] ), .CLK(Clk_c), .Q(\Q_c[1] ));
    NOR2B \Q_RNO[1]  (.A(N_36), .B(MR_N_c), .Y(\Q_5[1] ));
    IOTRI_OB_EB \Q_pad[1]/U0/U1  (.D(\Q_c[1] ), .E(VCC), .DOUT(
        \Q_pad[1]/U0/NET1 ), .EOUT(\Q_pad[1]/U0/NET2 ));
    IOPAD_IN \MR_N_pad/U0/U0  (.PAD(MR_N), .Y(\MR_N_pad/U0/NET1 ));
    MX2 \Q_RNO_0[3]  (.A(\D_c[3] ), .B(I_16), .S(PE_N_c), .Y(N_38));
    IOPAD_TRI \Q_pad[3]/U0/U0  (.D(\Q_pad[3]/U0/NET1 ), .E(
        \Q_pad[3]/U0/NET2 ), .PAD(Q[3]));
    DFN1 \TC_1[0]  (.D(\TC_1_RNO[0]_net_1 ), .CLK(Clk_c), .Q(\TC_c[0] )
        );
    IOTRI_OB_EB \Q_pad[2]/U0/U1  (.D(\Q_c[2] ), .E(VCC), .DOUT(
        \Q_pad[2]/U0/NET1 ), .EOUT(\Q_pad[2]/U0/NET2 ));
    MX2 \Q_RNO_0[1]  (.A(\D_c[1] ), .B(I_15), .S(PE_N_c), .Y(N_36));
    IOPAD_IN \D_pad[3]/U0/U0  (.PAD(D[3]), .Y(\D_pad[3]/U0/NET1 ));
    XOR2 un1_Q_I_15 (.A(\Q_c[1] ), .B(\un1_Q.DWACT_ADD_CI_0_TMP[0] ), 
        .Y(I_15));
    DFN1 \Q[0]  (.D(\Q_5[0] ), .CLK(Clk_c), .Q(\Q_c[0] ));
    NOR2B un1_Q_I_20 (.A(\un1_Q.DWACT_ADD_CI_0_TMP[0] ), .B(\Q_c[1] ), 
        .Y(\un1_Q.DWACT_ADD_CI_0_g_array_1[0] ));
    IOPAD_TRI \TC_pad[1]/U0/U0  (.D(\TC_pad[1]/U0/NET1 ), .E(
        \TC_pad[1]/U0/NET2 ), .PAD(TC[1]));
    IOIN_IB \D_pad[1]/U0/U1  (.YIN(\D_pad[1]/U0/NET1 ), .Y(\D_c[1] ));
    NOR3B \TC_1_RNO_1[0]  (.A(PE_N_c), .B(CEP_c), .C(CET_c), .Y(
        TC_2_sqmuxa));
    IOPAD_TRI \TC_pad[2]/U0/U0  (.D(\TC_pad[2]/U0/NET1 ), .E(
        \TC_pad[2]/U0/NET2 ), .PAD(TC[2]));
    IOPAD_TRI \TC_pad[0]/U0/U0  (.D(\TC_pad[0]/U0/NET1 ), .E(
        \TC_pad[0]/U0/NET2 ), .PAD(TC[0]));
    MX2 \TC_1_RNO_0[0]  (.A(\TC_2[0] ), .B(\TC_c[0] ), .S(
        un1_Q18_net_1), .Y(N_29));
    IOTRI_OB_EB \TC_pad[3]/U0/U1  (.D(GND), .E(VCC), .DOUT(
        \TC_pad[3]/U0/NET1 ), .EOUT(\TC_pad[3]/U0/NET2 ));
    NOR2B CET_pad_RNIS8QU (.A(CET_c), .B(CEP_c), .Y(Q12));
    OR2B un1_Q18 (.A(PE_N_c), .B(CEP_c), .Y(un1_Q18_net_1));
    IOPAD_TRI \Q_pad[0]/U0/U0  (.D(\Q_pad[0]/U0/NET1 ), .E(
        \Q_pad[0]/U0/NET2 ), .PAD(Q[0]));
    DFN1 \Q[3]  (.D(\Q_5[3] ), .CLK(Clk_c), .Q(\Q_c[3] ));
    IOIN_IB \D_pad[2]/U0/U1  (.YIN(\D_pad[2]/U0/NET1 ), .Y(\D_c[2] ));
    CLKIO \Clk_pad/U0/U1  (.A(\Clk_pad/U0/NET1 ), .Y(Clk_c));
    NOR2B \Q_RNO[2]  (.A(N_37), .B(MR_N_c), .Y(\Q_5[2] ));
    IOIN_IB \D_pad[0]/U0/U1  (.YIN(\D_pad[0]/U0/NET1 ), .Y(\D_c[0] ));
    NOR3C \TC_1_RNO_2[0]  (.A(\Q_c[1] ), .B(\Q_c[0] ), .C(\TC_2_0[0] ), 
        .Y(\TC_2[0] ));
    IOPAD_TRI \Q_pad[1]/U0/U0  (.D(\Q_pad[1]/U0/NET1 ), .E(
        \Q_pad[1]/U0/NET2 ), .PAD(Q[1]));
    IOPAD_IN \CEP_pad/U0/U0  (.PAD(CEP), .Y(\CEP_pad/U0/NET1 ));
    IOPAD_TRI \Q_pad[2]/U0/U0  (.D(\Q_pad[2]/U0/NET1 ), .E(
        \Q_pad[2]/U0/NET2 ), .PAD(Q[2]));
    MX2 \Q_RNO_0[2]  (.A(\D_c[2] ), .B(I_18), .S(PE_N_c), .Y(N_37));
    IOIN_IB \PE_N_pad/U0/U1  (.YIN(\PE_N_pad/U0/NET1 ), .Y(PE_N_c));
    AX1C un1_Q_I_16 (.A(\un1_Q.DWACT_ADD_CI_0_g_array_1[0] ), .B(
        \Q_c[2] ), .C(\Q_c[3] ), .Y(I_16));
    DFN1 \Q[2]  (.D(\Q_5[2] ), .CLK(Clk_c), .Q(\Q_c[2] ));
    IOPAD_IN \Clk_pad/U0/U0  (.PAD(Clk), .Y(\Clk_pad/U0/NET1 ));
    AND2 un1_Q_I_1 (.A(\Q_c[0] ), .B(Q12), .Y(
        \un1_Q.DWACT_ADD_CI_0_TMP[0] ));
    IOPAD_IN \D_pad[1]/U0/U0  (.PAD(D[1]), .Y(\D_pad[1]/U0/NET1 ));
    NOR3B \TC_1_RNO[0]  (.A(MR_N_c), .B(N_29), .C(TC_2_sqmuxa), .Y(
        \TC_1_RNO[0]_net_1 ));
    IOPAD_IN \PE_N_pad/U0/U0  (.PAD(PE_N), .Y(\PE_N_pad/U0/NET1 ));
    IOIN_IB \CET_pad/U0/U1  (.YIN(\CET_pad/U0/NET1 ), .Y(CET_c));
    IOPAD_IN \CET_pad/U0/U0  (.PAD(CET), .Y(\CET_pad/U0/NET1 ));
    IOTRI_OB_EB \TC_pad[1]/U0/U1  (.D(GND), .E(VCC), .DOUT(
        \TC_pad[1]/U0/NET1 ), .EOUT(\TC_pad[1]/U0/NET2 ));
    IOTRI_OB_EB \Q_pad[3]/U0/U1  (.D(\Q_c[3] ), .E(VCC), .DOUT(
        \Q_pad[3]/U0/NET1 ), .EOUT(\Q_pad[3]/U0/NET2 ));
    NOR2B \Q_RNO[0]  (.A(N_35), .B(MR_N_c), .Y(\Q_5[0] ));
    IOPAD_IN \D_pad[2]/U0/U0  (.PAD(D[2]), .Y(\D_pad[2]/U0/NET1 ));
    IOIN_IB \D_pad[3]/U0/U1  (.YIN(\D_pad[3]/U0/NET1 ), .Y(\D_c[3] ));
    IOPAD_TRI \TC_pad[3]/U0/U0  (.D(\TC_pad[3]/U0/NET1 ), .E(
        \TC_pad[3]/U0/NET2 ), .PAD(TC[3]));
    NOR2B \TC_1_RNO_3[0]  (.A(\Q_c[3] ), .B(\Q_c[2] ), .Y(\TC_2_0[0] ));
    IOIN_IB \MR_N_pad/U0/U1  (.YIN(\MR_N_pad/U0/NET1 ), .Y(MR_N_c));
    IOPAD_IN \D_pad[0]/U0/U0  (.PAD(D[0]), .Y(\D_pad[0]/U0/NET1 ));
    IOTRI_OB_EB \TC_pad[2]/U0/U1  (.D(GND), .E(VCC), .DOUT(
        \TC_pad[2]/U0/NET1 ), .EOUT(\TC_pad[2]/U0/NET2 ));
    IOTRI_OB_EB \TC_pad[0]/U0/U1  (.D(\TC_c[0] ), .E(VCC), .DOUT(
        \TC_pad[0]/U0/NET1 ), .EOUT(\TC_pad[0]/U0/NET2 ));
    GND GND_power_inst1 (.Y(GND_power_net1));
    VCC VCC_power_inst1 (.Y(VCC_power_net1));
    
endmodule
