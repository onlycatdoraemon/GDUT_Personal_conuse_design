`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7
// File used only for Simulation


module HC04(
       A1,
       A2,
       A3,
       A4,
       A5,
       A6,
       Y1,
       Y2,
       Y3,
       Y4,
       Y5,
       Y6
    );
input  A1;
input  A2;
input  A3;
input  A4;
input  A5;
input  A6;
output Y1;
output Y2;
output Y3;
output Y4;
output Y5;
output Y6;

    wire A1_c, A2_c, A3_c, A4_c, A5_c, A6_c, A6_c_i, A5_c_i, A4_c_i, 
        A3_c_i, A2_c_i, A1_c_i, \Y6_pad/U0/NET1 , \Y6_pad/U0/NET2 , 
        \Y5_pad/U0/NET1 , \Y5_pad/U0/NET2 , \Y3_pad/U0/NET1 , 
        \Y3_pad/U0/NET2 , \A2_pad/U0/NET1 , \A1_pad/U0/NET1 , 
        \Y4_pad/U0/NET1 , \Y4_pad/U0/NET2 , \A6_pad/U0/NET1 , 
        \A5_pad/U0/NET1 , \A3_pad/U0/NET1 , \Y2_pad/U0/NET1 , 
        \Y2_pad/U0/NET2 , \Y1_pad/U0/NET1 , \Y1_pad/U0/NET2 , VCC, 
        \A4_pad/U0/NET1 , GND, AFLSDF_VCC, AFLSDF_GND;
    wire GND_power_net1;
    wire VCC_power_net1;
    assign GND = GND_power_net1;
    assign AFLSDF_GND = GND_power_net1;
    assign VCC = VCC_power_net1;
    assign AFLSDF_VCC = VCC_power_net1;
    
    IOPAD_IN \A5_pad/U0/U0  (.PAD(A5), .Y(\A5_pad/U0/NET1 ));
    IOIN_IB \A2_pad/U0/U1  (.YIN(\A2_pad/U0/NET1 ), .Y(A2_c));
    IOPAD_IN \A4_pad/U0/U0  (.PAD(A4), .Y(\A4_pad/U0/NET1 ));
    IOPAD_TRI \Y6_pad/U0/U0  (.D(\Y6_pad/U0/NET1 ), .E(
        \Y6_pad/U0/NET2 ), .PAD(Y6));
    IOIN_IB \A1_pad/U0/U1  (.YIN(\A1_pad/U0/NET1 ), .Y(A1_c));
    IOTRI_OB_EB \Y6_pad/U0/U1  (.D(A6_c_i), .E(VCC), .DOUT(
        \Y6_pad/U0/NET1 ), .EOUT(\Y6_pad/U0/NET2 ));
    IOPAD_TRI \Y1_pad/U0/U0  (.D(\Y1_pad/U0/NET1 ), .E(
        \Y1_pad/U0/NET2 ), .PAD(Y1));
    IOIN_IB \A3_pad/U0/U1  (.YIN(\A3_pad/U0/NET1 ), .Y(A3_c));
    IOPAD_TRI \Y2_pad/U0/U0  (.D(\Y2_pad/U0/NET1 ), .E(
        \Y2_pad/U0/NET2 ), .PAD(Y2));
    IOTRI_OB_EB \Y4_pad/U0/U1  (.D(A4_c_i), .E(VCC), .DOUT(
        \Y4_pad/U0/NET1 ), .EOUT(\Y4_pad/U0/NET2 ));
    INV Y1_pad_RNO (.A(A1_c), .Y(A1_c_i));
    IOPAD_IN \A6_pad/U0/U0  (.PAD(A6), .Y(\A6_pad/U0/NET1 ));
    IOPAD_TRI \Y3_pad/U0/U0  (.D(\Y3_pad/U0/NET1 ), .E(
        \Y3_pad/U0/NET2 ), .PAD(Y3));
    INV Y6_pad_RNO (.A(A6_c), .Y(A6_c_i));
    IOTRI_OB_EB \Y5_pad/U0/U1  (.D(A5_c_i), .E(VCC), .DOUT(
        \Y5_pad/U0/NET1 ), .EOUT(\Y5_pad/U0/NET2 ));
    INV Y2_pad_RNO (.A(A2_c), .Y(A2_c_i));
    IOIN_IB \A6_pad/U0/U1  (.YIN(\A6_pad/U0/NET1 ), .Y(A6_c));
    INV Y3_pad_RNO (.A(A3_c), .Y(A3_c_i));
    IOPAD_IN \A1_pad/U0/U0  (.PAD(A1), .Y(\A1_pad/U0/NET1 ));
    INV Y5_pad_RNO (.A(A5_c), .Y(A5_c_i));
    INV Y4_pad_RNO (.A(A4_c), .Y(A4_c_i));
    IOPAD_TRI \Y5_pad/U0/U0  (.D(\Y5_pad/U0/NET1 ), .E(
        \Y5_pad/U0/NET2 ), .PAD(Y5));
    IOPAD_IN \A2_pad/U0/U0  (.PAD(A2), .Y(\A2_pad/U0/NET1 ));
    IOIN_IB \A4_pad/U0/U1  (.YIN(\A4_pad/U0/NET1 ), .Y(A4_c));
    IOTRI_OB_EB \Y2_pad/U0/U1  (.D(A2_c_i), .E(VCC), .DOUT(
        \Y2_pad/U0/NET1 ), .EOUT(\Y2_pad/U0/NET2 ));
    IOPAD_TRI \Y4_pad/U0/U0  (.D(\Y4_pad/U0/NET1 ), .E(
        \Y4_pad/U0/NET2 ), .PAD(Y4));
    IOTRI_OB_EB \Y1_pad/U0/U1  (.D(A1_c_i), .E(VCC), .DOUT(
        \Y1_pad/U0/NET1 ), .EOUT(\Y1_pad/U0/NET2 ));
    IOTRI_OB_EB \Y3_pad/U0/U1  (.D(A3_c_i), .E(VCC), .DOUT(
        \Y3_pad/U0/NET1 ), .EOUT(\Y3_pad/U0/NET2 ));
    IOPAD_IN \A3_pad/U0/U0  (.PAD(A3), .Y(\A3_pad/U0/NET1 ));
    IOIN_IB \A5_pad/U0/U1  (.YIN(\A5_pad/U0/NET1 ), .Y(A5_c));
    GND GND_power_inst1 (.Y(GND_power_net1));
    VCC VCC_power_inst1 (.Y(VCC_power_net1));
    
endmodule
