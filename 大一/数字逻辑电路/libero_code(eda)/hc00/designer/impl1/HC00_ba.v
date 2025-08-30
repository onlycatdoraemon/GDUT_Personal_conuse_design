`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7
// File used only for Simulation


module HC00(
       A1,
       A2,
       A3,
       A4,
       B1,
       B2,
       B3,
       B4,
       Y1,
       Y2,
       Y3,
       Y4
    );
input  A1;
input  A2;
input  A3;
input  A4;
input  B1;
input  B2;
input  B3;
input  B4;
output Y1;
output Y2;
output Y3;
output Y4;

    wire Y1_pad_RNO_net_1, Y2_pad_RNO_net_1, Y3_pad_RNO_net_1, 
        un1_Y4_net_1, A1_c, A2_c, A3_c, A4_c, B1_c, B2_c, B3_c, B4_c, 
        \B3_pad/U0/NET1 , \Y3_pad/U0/NET1 , \Y3_pad/U0/NET2 , 
        \A2_pad/U0/NET1 , \A1_pad/U0/NET1 , \B4_pad/U0/NET1 , 
        \Y4_pad/U0/NET1 , \Y4_pad/U0/NET2 , \A3_pad/U0/NET1 , 
        \B2_pad/U0/NET1 , \B1_pad/U0/NET1 , \Y2_pad/U0/NET1 , 
        \Y2_pad/U0/NET2 , \Y1_pad/U0/NET1 , \Y1_pad/U0/NET2 , VCC, 
        \A4_pad/U0/NET1 , GND, AFLSDF_VCC, AFLSDF_GND;
    wire GND_power_net1;
    wire VCC_power_net1;
    assign GND = GND_power_net1;
    assign AFLSDF_GND = GND_power_net1;
    assign VCC = VCC_power_net1;
    assign AFLSDF_VCC = VCC_power_net1;
    
    IOIN_IB \B2_pad/U0/U1  (.YIN(\B2_pad/U0/NET1 ), .Y(B2_c));
    IOPAD_IN \B4_pad/U0/U0  (.PAD(B4), .Y(\B4_pad/U0/NET1 ));
    IOIN_IB \A2_pad/U0/U1  (.YIN(\A2_pad/U0/NET1 ), .Y(A2_c));
    IOIN_IB \B1_pad/U0/U1  (.YIN(\B1_pad/U0/NET1 ), .Y(B1_c));
    IOPAD_IN \A4_pad/U0/U0  (.PAD(A4), .Y(\A4_pad/U0/NET1 ));
    IOIN_IB \B3_pad/U0/U1  (.YIN(\B3_pad/U0/NET1 ), .Y(B3_c));
    IOIN_IB \A1_pad/U0/U1  (.YIN(\A1_pad/U0/NET1 ), .Y(A1_c));
    OR2B un1_Y4 (.A(B4_c), .B(A4_c), .Y(un1_Y4_net_1));
    IOPAD_TRI \Y1_pad/U0/U0  (.D(\Y1_pad/U0/NET1 ), .E(
        \Y1_pad/U0/NET2 ), .PAD(Y1));
    IOIN_IB \A3_pad/U0/U1  (.YIN(\A3_pad/U0/NET1 ), .Y(A3_c));
    IOPAD_TRI \Y2_pad/U0/U0  (.D(\Y2_pad/U0/NET1 ), .E(
        \Y2_pad/U0/NET2 ), .PAD(Y2));
    IOTRI_OB_EB \Y4_pad/U0/U1  (.D(un1_Y4_net_1), .E(VCC), .DOUT(
        \Y4_pad/U0/NET1 ), .EOUT(\Y4_pad/U0/NET2 ));
    OR2B Y1_pad_RNO (.A(B1_c), .B(A1_c), .Y(Y1_pad_RNO_net_1));
    IOPAD_IN \B1_pad/U0/U0  (.PAD(B1), .Y(\B1_pad/U0/NET1 ));
    IOPAD_TRI \Y3_pad/U0/U0  (.D(\Y3_pad/U0/NET1 ), .E(
        \Y3_pad/U0/NET2 ), .PAD(Y3));
    OR2B Y2_pad_RNO (.A(B2_c), .B(A2_c), .Y(Y2_pad_RNO_net_1));
    OR2B Y3_pad_RNO (.A(B3_c), .B(A3_c), .Y(Y3_pad_RNO_net_1));
    IOPAD_IN \A1_pad/U0/U0  (.PAD(A1), .Y(\A1_pad/U0/NET1 ));
    IOPAD_IN \B2_pad/U0/U0  (.PAD(B2), .Y(\B2_pad/U0/NET1 ));
    IOIN_IB \B4_pad/U0/U1  (.YIN(\B4_pad/U0/NET1 ), .Y(B4_c));
    IOPAD_IN \A2_pad/U0/U0  (.PAD(A2), .Y(\A2_pad/U0/NET1 ));
    IOIN_IB \A4_pad/U0/U1  (.YIN(\A4_pad/U0/NET1 ), .Y(A4_c));
    IOTRI_OB_EB \Y2_pad/U0/U1  (.D(Y2_pad_RNO_net_1), .E(VCC), .DOUT(
        \Y2_pad/U0/NET1 ), .EOUT(\Y2_pad/U0/NET2 ));
    IOPAD_TRI \Y4_pad/U0/U0  (.D(\Y4_pad/U0/NET1 ), .E(
        \Y4_pad/U0/NET2 ), .PAD(Y4));
    IOTRI_OB_EB \Y1_pad/U0/U1  (.D(Y1_pad_RNO_net_1), .E(VCC), .DOUT(
        \Y1_pad/U0/NET1 ), .EOUT(\Y1_pad/U0/NET2 ));
    IOPAD_IN \B3_pad/U0/U0  (.PAD(B3), .Y(\B3_pad/U0/NET1 ));
    IOTRI_OB_EB \Y3_pad/U0/U1  (.D(Y3_pad_RNO_net_1), .E(VCC), .DOUT(
        \Y3_pad/U0/NET1 ), .EOUT(\Y3_pad/U0/NET2 ));
    IOPAD_IN \A3_pad/U0/U0  (.PAD(A3), .Y(\A3_pad/U0/NET1 ));
    GND GND_power_inst1 (.Y(GND_power_net1));
    VCC VCC_power_inst1 (.Y(VCC_power_net1));
    
endmodule
