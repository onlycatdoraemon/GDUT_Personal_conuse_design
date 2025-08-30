`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7
// File used only for Simulation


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
        \L_2[6] , \L_2_i[4]_net_1 , N_31, N_30, N_38, N_39, N_53, N_54, 
        N_43, N_29, N_51, N_45, N_46, N_48, LE_c, BI_N_c, LT_N_c, 
        \D_c[0] , \D_c[1] , \D_c[2] , \D_c[3] , \L_c[0] , \L_c[1] , 
        \L_c[2] , \L_c[3] , \L_c[4] , \L_c[5] , \L_c[6] , 
        \L_2_0_0[0]_net_1 , \L_2_0_0[3]_net_1 , \L_2_0_0[1]_net_1 , 
        LT_N_c_i, \L_pad[5]/U0/NET1 , \L_pad[5]/U0/NET2 , 
        \LT_N_pad/U0/NET1 , \L_pad[1]/U0/NET1 , \L_pad[1]/U0/NET2 , 
        \LE_pad/U0/NET1 , \L_pad[0]/U0/NET1 , \L_pad[0]/U0/NET2 , 
        \D_pad[1]/U0/NET1 , \L_pad[3]/U0/NET1 , \L_pad[3]/U0/NET2 , 
        \BI_N_pad/U0/NET1 , \L_pad[6]/U0/NET1 , \L_pad[6]/U0/NET2 , 
        \D_pad[2]/U0/NET1 , \D_pad[0]/U0/NET1 , \L_pad[2]/U0/NET1 , 
        \L_pad[2]/U0/NET2 , \D_pad[3]/U0/NET1 , \L_pad[4]/U0/NET1 , 
        \L_pad[4]/U0/NET2 , VCC, AFLSDF_VCC, AFLSDF_GND;
    wire GND_power_net1;
    wire VCC_power_net1;
    assign AFLSDF_GND = GND_power_net1;
    assign VCC = VCC_power_net1;
    assign AFLSDF_VCC = VCC_power_net1;
    
    OR2 \L_2_0[2]  (.A(N_38), .B(N_53), .Y(\L_2[2] ));
    IOPAD_TRI \L_pad[6]/U0/U0  (.D(\L_pad[6]/U0/NET1 ), .E(
        \L_pad[6]/U0/NET2 ), .PAD(L[6]));
    IOPAD_TRI \L_pad[0]/U0/U0  (.D(\L_pad[0]/U0/NET1 ), .E(
        \L_pad[0]/U0/NET2 ), .PAD(L[0]));
    IOPAD_TRI \L_pad[4]/U0/U0  (.D(\L_pad[4]/U0/NET1 ), .E(
        \L_pad[4]/U0/NET2 ), .PAD(L[4]));
    IOPAD_IN \BI_N_pad/U0/U0  (.PAD(BI_N), .Y(\BI_N_pad/U0/NET1 ));
    IOTRI_OB_EB \L_pad[1]/U0/U1  (.D(\L_c[1] ), .E(VCC), .DOUT(
        \L_pad[1]/U0/NET1 ), .EOUT(\L_pad[1]/U0/NET2 ));
    IOTRI_OB_EB \L_pad[5]/U0/U1  (.D(\L_c[5] ), .E(VCC), .DOUT(
        \L_pad[5]/U0/NET1 ), .EOUT(\L_pad[5]/U0/NET2 ));
    OR2 \L_2_0[1]  (.A(\L_2_0_0[1]_net_1 ), .B(N_53), .Y(\L_2[1] ));
    OR3 \L_2_0[6]  (.A(N_48), .B(N_43), .C(N_51), .Y(\L_2[6] ));
    IOIN_IB \BI_N_pad/U0/U1  (.YIN(\BI_N_pad/U0/NET1 ), .Y(BI_N_c));
    IOPAD_TRI \L_pad[2]/U0/U0  (.D(\L_pad[2]/U0/NET1 ), .E(
        \L_pad[2]/U0/NET2 ), .PAD(L[2]));
    DLN0P1C1 \L[4]  (.D(\L_2_i[4]_net_1 ), .G(LE_c), .PRE(LT_N_c_i), 
        .CLR(L41), .Q(\L_c[4] ));
    IOPAD_IN \D_pad[3]/U0/U0  (.PAD(D[3]), .Y(\D_pad[3]/U0/NET1 ));
    NOR3 \L_2_0_a4[6]  (.A(\D_c[2] ), .B(\D_c[3] ), .C(\D_c[0] ), .Y(
        N_48));
    IOIN_IB \D_pad[1]/U0/U1  (.YIN(\D_pad[1]/U0/NET1 ), .Y(\D_c[1] ));
    DLN0P1C1 \L[2]  (.D(\L_2[2] ), .G(LE_c), .PRE(LT_N_c_i), .CLR(L41), 
        .Q(\L_c[2] ));
    AO1A \L_2_0[3]  (.A(\D_c[1] ), .B(N_51), .C(\L_2_0_0[3]_net_1 ), 
        .Y(\L_2[3] ));
    NOR3B \L_2_i_a4[4]  (.A(\D_c[0] ), .B(\D_c[3] ), .C(\D_c[1] ), .Y(
        N_45));
    IOTRI_OB_EB \L_pad[3]/U0/U1  (.D(\L_c[3] ), .E(VCC), .DOUT(
        \L_pad[3]/U0/NET1 ), .EOUT(\L_pad[3]/U0/NET2 ));
    DLN0P1C1 \L[1]  (.D(\L_2[1] ), .G(LE_c), .PRE(LT_N_c_i), .CLR(L41), 
        .Q(\L_c[1] ));
    NOR3A \L_2_0_a4_0[0]  (.A(\D_c[2] ), .B(\D_c[3] ), .C(\D_c[1] ), 
        .Y(N_39));
    AO16 \L_2_0_0[1]  (.A(N_30), .B(\D_c[2] ), .C(\D_c[3] ), .Y(
        \L_2_0_0[1]_net_1 ));
    AO18 \L_2_0[5]  (.A(\D_c[3] ), .B(N_29), .C(\D_c[2] ), .Y(\L_2[5] )
        );
    IOIN_IB \D_pad[2]/U0/U1  (.YIN(\D_pad[2]/U0/NET1 ), .Y(\D_c[2] ));
    DLN0P1C1 \L[0]  (.D(\L_2[0] ), .G(LE_c), .PRE(LT_N_c_i), .CLR(L41), 
        .Q(\L_c[0] ));
    NOR3A \L_2_i_a4_0[4]  (.A(\D_c[1] ), .B(\D_c[0] ), .C(\D_c[2] ), 
        .Y(N_46));
    IOIN_IB \D_pad[0]/U0/U1  (.YIN(\D_pad[0]/U0/NET1 ), .Y(\D_c[0] ));
    IOPAD_TRI \L_pad[1]/U0/U0  (.D(\L_pad[1]/U0/NET1 ), .E(
        \L_pad[1]/U0/NET2 ), .PAD(L[1]));
    IOPAD_TRI \L_pad[5]/U0/U0  (.D(\L_pad[5]/U0/NET1 ), .E(
        \L_pad[5]/U0/NET2 ), .PAD(L[5]));
    DLN0P1C1 \L[5]  (.D(\L_2[5] ), .G(LE_c), .PRE(LT_N_c_i), .CLR(L41), 
        .Q(\L_c[5] ));
    OR2B \L_2_i_o2[4]  (.A(\D_c[3] ), .B(\D_c[2] ), .Y(N_31));
    DLN0P1C1 \L[6]  (.D(\L_2[6] ), .G(LE_c), .PRE(LT_N_c_i), .CLR(L41), 
        .Q(\L_c[6] ));
    AO1 \L_2_0_0[0]  (.A(N_53), .B(\D_c[3] ), .C(N_54), .Y(
        \L_2_0_0[0]_net_1 ));
    IOIN_IB \LT_N_pad/U0/U1  (.YIN(\LT_N_pad/U0/NET1 ), .Y(LT_N_c));
    IOPAD_IN \LT_N_pad/U0/U0  (.PAD(LT_N), .Y(\LT_N_pad/U0/NET1 ));
    CLKIO \LE_pad/U0/U1  (.A(\LE_pad/U0/NET1 ), .Y(LE_c));
    IOPAD_IN \D_pad[1]/U0/U0  (.PAD(D[1]), .Y(\D_pad[1]/U0/NET1 ));
    OR3 \L_2_0[0]  (.A(N_39), .B(N_38), .C(\L_2_0_0[0]_net_1 ), .Y(
        \L_2[0] ));
    IOTRI_OB_EB \L_pad[6]/U0/U1  (.D(\L_c[6] ), .E(VCC), .DOUT(
        \L_pad[6]/U0/NET1 ), .EOUT(\L_pad[6]/U0/NET2 ));
    NOR3 \L_2_0_a2[1]  (.A(\D_c[1] ), .B(\D_c[0] ), .C(\D_c[2] ), .Y(
        N_53));
    NOR3A \L_2_0_a4[0]  (.A(\D_c[1] ), .B(\D_c[0] ), .C(\D_c[3] ), .Y(
        N_38));
    IOTRI_OB_EB \L_pad[0]/U0/U1  (.D(\L_c[0] ), .E(VCC), .DOUT(
        \L_pad[0]/U0/NET1 ), .EOUT(\L_pad[0]/U0/NET2 ));
    OR2 \L_2_0_0[3]  (.A(N_43), .B(N_38), .Y(\L_2_0_0[3]_net_1 ));
    IOTRI_OB_EB \L_pad[4]/U0/U1  (.D(\L_c[4] ), .E(VCC), .DOUT(
        \L_pad[4]/U0/NET1 ), .EOUT(\L_pad[4]/U0/NET2 ));
    NOR2A \L_2_0_a4[3]  (.A(N_29), .B(\D_c[2] ), .Y(N_43));
    OR2B \L_2_0_o2[1]  (.A(\D_c[1] ), .B(\D_c[0] ), .Y(N_30));
    IOPAD_TRI \L_pad[3]/U0/U0  (.D(\L_pad[3]/U0/NET1 ), .E(
        \L_pad[3]/U0/NET2 ), .PAD(L[3]));
    INV LT_N_pad_RNI1KB5 (.A(LT_N_c), .Y(LT_N_c_i));
    NOR3B \L_2_0_a2[6]  (.A(\D_c[2] ), .B(\D_c[0] ), .C(\D_c[3] ), .Y(
        N_51));
    IOPAD_IN \D_pad[2]/U0/U0  (.PAD(D[2]), .Y(\D_pad[2]/U0/NET1 ));
    IOTRI_OB_EB \L_pad[2]/U0/U1  (.D(\L_c[2] ), .E(VCC), .DOUT(
        \L_pad[2]/U0/NET1 ), .EOUT(\L_pad[2]/U0/NET2 ));
    IOIN_IB \D_pad[3]/U0/U1  (.YIN(\D_pad[3]/U0/NET1 ), .Y(\D_c[3] ));
    NOR2 \L_2_0_a2[0]  (.A(N_30), .B(\D_c[2] ), .Y(N_54));
    IOPAD_IN \LE_pad/U0/U0  (.PAD(LE), .Y(\LE_pad/U0/NET1 ));
    XNOR2 \L_2_0_o2[3]  (.A(\D_c[1] ), .B(\D_c[0] ), .Y(N_29));
    IOPAD_IN \D_pad[0]/U0/U0  (.PAD(D[0]), .Y(\D_pad[0]/U0/NET1 ));
    DLN0P1C1 \L[3]  (.D(\L_2[3] ), .G(LE_c), .PRE(LT_N_c_i), .CLR(L41), 
        .Q(\L_c[3] ));
    NOR2A BI_N_pad_RNIDVRK (.A(LT_N_c), .B(BI_N_c), .Y(L41));
    NOR3A \L_2_i[4]  (.A(N_31), .B(N_45), .C(N_46), .Y(
        \L_2_i[4]_net_1 ));
    GND GND_power_inst1 (.Y(GND_power_net1));
    VCC VCC_power_inst1 (.Y(VCC_power_net1));
    
endmodule
