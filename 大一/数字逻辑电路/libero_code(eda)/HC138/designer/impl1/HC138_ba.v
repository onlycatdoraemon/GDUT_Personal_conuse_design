`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7
// File used only for Simulation


module HC138(
       E1,
       E2,
       E3,
       A,
       Y
    );
input  E1;
input  E2;
input  E3;
input  [2:0] A;
output [7:0] Y;

    wire E1_c, E2_c, E3_c, \A_c[0] , \A_c[1] , \A_c[2] , \Y_c[0] , 
        \Y_c[1] , \Y_c[2] , \Y_c[3] , \Y_c[4] , \Y_c[5] , \Y_c[6] , 
        \Y_c[7] , Y32_net_1, Y23_1_net_1, Y26_0_net_1, Y25_0_net_1, 
        Y24_0_net_1, Y22_0_net_1, Y21_0_net_1, Y20_0_net_1, 
        \E2_pad/U0/NET1 , \E1_pad/U0/NET1 , \A_pad[0]/U0/NET1 , 
        \Y_pad[6]/U0/NET1 , \Y_pad[6]/U0/NET2 , \Y_pad[7]/U0/NET1 , 
        \Y_pad[7]/U0/NET2 , \A_pad[2]/U0/NET1 , \E3_pad/U0/NET1 , 
        \Y_pad[4]/U0/NET1 , \Y_pad[4]/U0/NET2 , \Y_pad[0]/U0/NET1 , 
        \Y_pad[0]/U0/NET2 , \Y_pad[5]/U0/NET1 , \Y_pad[5]/U0/NET2 , 
        \A_pad[1]/U0/NET1 , \Y_pad[1]/U0/NET1 , \Y_pad[1]/U0/NET2 , 
        \Y_pad[2]/U0/NET1 , \Y_pad[2]/U0/NET2 , \Y_pad[3]/U0/NET1 , 
        \Y_pad[3]/U0/NET2 , VCC, GND, AFLSDF_VCC, AFLSDF_GND;
    wire GND_power_net1;
    wire VCC_power_net1;
    assign GND = GND_power_net1;
    assign AFLSDF_GND = GND_power_net1;
    assign VCC = VCC_power_net1;
    assign AFLSDF_VCC = VCC_power_net1;
    
    NOR3A Y32 (.A(E3_c), .B(E2_c), .C(E1_c), .Y(Y32_net_1));
    IOPAD_IN \A_pad[2]/U0/U0  (.PAD(A[2]), .Y(\A_pad[2]/U0/NET1 ));
    IOPAD_IN \A_pad[1]/U0/U0  (.PAD(A[1]), .Y(\A_pad[1]/U0/NET1 ));
    IOTRI_OB_EB \Y_pad[0]/U0/U1  (.D(\Y_c[0] ), .E(VCC), .DOUT(
        \Y_pad[0]/U0/NET1 ), .EOUT(\Y_pad[0]/U0/NET2 ));
    AO1C \Y[6]  (.A(\A_c[0] ), .B(Y26_0_net_1), .C(Y32_net_1), .Y(
        \Y_c[6] ));
    IOPAD_TRI \Y_pad[7]/U0/U0  (.D(\Y_pad[7]/U0/NET1 ), .E(
        \Y_pad[7]/U0/NET2 ), .PAD(Y[7]));
    NOR2B Y23_1 (.A(\A_c[0] ), .B(\A_c[1] ), .Y(Y23_1_net_1));
    IOTRI_OB_EB \Y_pad[5]/U0/U1  (.D(\Y_c[5] ), .E(VCC), .DOUT(
        \Y_pad[5]/U0/NET1 ), .EOUT(\Y_pad[5]/U0/NET2 ));
    IOIN_IB \E3_pad/U0/U1  (.YIN(\E3_pad/U0/NET1 ), .Y(E3_c));
    IOTRI_OB_EB \Y_pad[4]/U0/U1  (.D(\Y_c[4] ), .E(VCC), .DOUT(
        \Y_pad[4]/U0/NET1 ), .EOUT(\Y_pad[4]/U0/NET2 ));
    IOPAD_TRI \Y_pad[2]/U0/U0  (.D(\Y_pad[2]/U0/NET1 ), .E(
        \Y_pad[2]/U0/NET2 ), .PAD(Y[2]));
    IOTRI_OB_EB \Y_pad[1]/U0/U1  (.D(\Y_c[1] ), .E(VCC), .DOUT(
        \Y_pad[1]/U0/NET1 ), .EOUT(\Y_pad[1]/U0/NET2 ));
    AO1B \Y[7]  (.A(Y23_1_net_1), .B(\A_c[2] ), .C(Y32_net_1), .Y(
        \Y_c[7] ));
    IOTRI_OB_EB \Y_pad[6]/U0/U1  (.D(\Y_c[6] ), .E(VCC), .DOUT(
        \Y_pad[6]/U0/NET1 ), .EOUT(\Y_pad[6]/U0/NET2 ));
    IOIN_IB \A_pad[0]/U0/U1  (.YIN(\A_pad[0]/U0/NET1 ), .Y(\A_c[0] ));
    IOTRI_OB_EB \Y_pad[3]/U0/U1  (.D(\Y_c[3] ), .E(VCC), .DOUT(
        \Y_pad[3]/U0/NET1 ), .EOUT(\Y_pad[3]/U0/NET2 ));
    NOR2A Y24_0 (.A(\A_c[2] ), .B(\A_c[0] ), .Y(Y24_0_net_1));
    AO1C \Y[0]  (.A(\A_c[2] ), .B(Y20_0_net_1), .C(Y32_net_1), .Y(
        \Y_c[0] ));
    NOR2A Y22_0 (.A(\A_c[1] ), .B(\A_c[0] ), .Y(Y22_0_net_1));
    IOPAD_IN \E1_pad/U0/U0  (.PAD(E1), .Y(\E1_pad/U0/NET1 ));
    IOPAD_TRI \Y_pad[0]/U0/U0  (.D(\Y_pad[0]/U0/NET1 ), .E(
        \Y_pad[0]/U0/NET2 ), .PAD(Y[0]));
    IOPAD_TRI \Y_pad[5]/U0/U0  (.D(\Y_pad[5]/U0/NET1 ), .E(
        \Y_pad[5]/U0/NET2 ), .PAD(Y[5]));
    IOPAD_TRI \Y_pad[4]/U0/U0  (.D(\Y_pad[4]/U0/NET1 ), .E(
        \Y_pad[4]/U0/NET2 ), .PAD(Y[4]));
    IOPAD_TRI \Y_pad[1]/U0/U0  (.D(\Y_pad[1]/U0/NET1 ), .E(
        \Y_pad[1]/U0/NET2 ), .PAD(Y[1]));
    IOPAD_TRI \Y_pad[6]/U0/U0  (.D(\Y_pad[6]/U0/NET1 ), .E(
        \Y_pad[6]/U0/NET2 ), .PAD(Y[6]));
    IOPAD_IN \E2_pad/U0/U0  (.PAD(E2), .Y(\E2_pad/U0/NET1 ));
    AO1C \Y[5]  (.A(\A_c[1] ), .B(Y25_0_net_1), .C(Y32_net_1), .Y(
        \Y_c[5] ));
    IOPAD_IN \A_pad[0]/U0/U0  (.PAD(A[0]), .Y(\A_pad[0]/U0/NET1 ));
    IOPAD_TRI \Y_pad[3]/U0/U0  (.D(\Y_pad[3]/U0/NET1 ), .E(
        \Y_pad[3]/U0/NET2 ), .PAD(Y[3]));
    AO1C \Y[1]  (.A(\A_c[2] ), .B(Y21_0_net_1), .C(Y32_net_1), .Y(
        \Y_c[1] ));
    NOR2B Y26_0 (.A(\A_c[2] ), .B(\A_c[1] ), .Y(Y26_0_net_1));
    IOIN_IB \A_pad[2]/U0/U1  (.YIN(\A_pad[2]/U0/NET1 ), .Y(\A_c[2] ));
    IOIN_IB \A_pad[1]/U0/U1  (.YIN(\A_pad[1]/U0/NET1 ), .Y(\A_c[1] ));
    IOTRI_OB_EB \Y_pad[7]/U0/U1  (.D(\Y_c[7] ), .E(VCC), .DOUT(
        \Y_pad[7]/U0/NET1 ), .EOUT(\Y_pad[7]/U0/NET2 ));
    NOR2B Y25_0 (.A(\A_c[2] ), .B(\A_c[0] ), .Y(Y25_0_net_1));
    IOTRI_OB_EB \Y_pad[2]/U0/U1  (.D(\Y_c[2] ), .E(VCC), .DOUT(
        \Y_pad[2]/U0/NET1 ), .EOUT(\Y_pad[2]/U0/NET2 ));
    IOPAD_IN \E3_pad/U0/U0  (.PAD(E3), .Y(\E3_pad/U0/NET1 ));
    AO1C \Y[4]  (.A(\A_c[1] ), .B(Y24_0_net_1), .C(Y32_net_1), .Y(
        \Y_c[4] ));
    NOR2 Y20_0 (.A(\A_c[0] ), .B(\A_c[1] ), .Y(Y20_0_net_1));
    AO1C \Y[3]  (.A(\A_c[2] ), .B(Y23_1_net_1), .C(Y32_net_1), .Y(
        \Y_c[3] ));
    NOR2A Y21_0 (.A(\A_c[0] ), .B(\A_c[1] ), .Y(Y21_0_net_1));
    IOIN_IB \E2_pad/U0/U1  (.YIN(\E2_pad/U0/NET1 ), .Y(E2_c));
    AO1C \Y[2]  (.A(\A_c[2] ), .B(Y22_0_net_1), .C(Y32_net_1), .Y(
        \Y_c[2] ));
    IOIN_IB \E1_pad/U0/U1  (.YIN(\E1_pad/U0/NET1 ), .Y(E1_c));
    GND GND_power_inst1 (.Y(GND_power_net1));
    VCC VCC_power_inst1 (.Y(VCC_power_net1));
    
endmodule
