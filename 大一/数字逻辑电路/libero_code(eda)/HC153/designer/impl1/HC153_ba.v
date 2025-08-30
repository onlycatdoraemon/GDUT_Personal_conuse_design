`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7
// File used only for Simulation


module HC153(
       NE,
       S,
       NI,
       NY
    );
input  NE;
input  [1:0] S;
input  [3:0] NI;
output NY;

    wire NY_2_1_net_1, NY_2_2_net_1, NY_2, NE_c, \S_c[0] , \S_c[1] , 
        \NI_c[0] , \NI_c[1] , \NI_c[2] , \NI_c[3] , NY_c, 
        \NI_pad[3]/U0/NET1 , \S_pad[1]/U0/NET1 , \NE_pad/U0/NET1 , 
        \NI_pad[2]/U0/NET1 , \NI_pad[0]/U0/NET1 , \NY_pad/U0/NET1 , 
        \NY_pad/U0/NET2 , VCC, \NI_pad[1]/U0/NET1 , \S_pad[0]/U0/NET1 , 
        GND, AFLSDF_VCC, AFLSDF_GND;
    wire GND_power_net1;
    wire VCC_power_net1;
    assign GND = GND_power_net1;
    assign AFLSDF_GND = GND_power_net1;
    assign VCC = VCC_power_net1;
    assign AFLSDF_VCC = VCC_power_net1;
    
    IOPAD_IN \NI_pad[1]/U0/U0  (.PAD(NI[1]), .Y(\NI_pad[1]/U0/NET1 ));
    IOPAD_IN \NI_pad[0]/U0/U0  (.PAD(NI[0]), .Y(\NI_pad[0]/U0/NET1 ));
    IOPAD_TRI \NY_pad/U0/U0  (.D(\NY_pad/U0/NET1 ), .E(
        \NY_pad/U0/NET2 ), .PAD(NY));
    MX2 NY_2_3 (.A(NY_2_1_net_1), .B(NY_2_2_net_1), .S(\S_c[0] ), .Y(
        NY_2));
    MX2 NY_2_2 (.A(\NI_c[1] ), .B(\NI_c[3] ), .S(\S_c[1] ), .Y(
        NY_2_2_net_1));
    IOIN_IB \NI_pad[3]/U0/U1  (.YIN(\NI_pad[3]/U0/NET1 ), .Y(\NI_c[3] )
        );
    IOPAD_IN \NI_pad[2]/U0/U0  (.PAD(NI[2]), .Y(\NI_pad[2]/U0/NET1 ));
    NOR2A NY_pad_RNO (.A(NY_2), .B(NE_c), .Y(NY_c));
    IOPAD_IN \NI_pad[3]/U0/U0  (.PAD(NI[3]), .Y(\NI_pad[3]/U0/NET1 ));
    IOIN_IB \NI_pad[1]/U0/U1  (.YIN(\NI_pad[1]/U0/NET1 ), .Y(\NI_c[1] )
        );
    IOIN_IB \NI_pad[0]/U0/U1  (.YIN(\NI_pad[0]/U0/NET1 ), .Y(\NI_c[0] )
        );
    IOPAD_IN \S_pad[1]/U0/U0  (.PAD(S[1]), .Y(\S_pad[1]/U0/NET1 ));
    IOPAD_IN \S_pad[0]/U0/U0  (.PAD(S[0]), .Y(\S_pad[0]/U0/NET1 ));
    IOTRI_OB_EB \NY_pad/U0/U1  (.D(NY_c), .E(VCC), .DOUT(
        \NY_pad/U0/NET1 ), .EOUT(\NY_pad/U0/NET2 ));
    MX2 NY_2_1 (.A(\NI_c[0] ), .B(\NI_c[2] ), .S(\S_c[1] ), .Y(
        NY_2_1_net_1));
    IOIN_IB \S_pad[1]/U0/U1  (.YIN(\S_pad[1]/U0/NET1 ), .Y(\S_c[1] ));
    IOIN_IB \S_pad[0]/U0/U1  (.YIN(\S_pad[0]/U0/NET1 ), .Y(\S_c[0] ));
    IOPAD_IN \NE_pad/U0/U0  (.PAD(NE), .Y(\NE_pad/U0/NET1 ));
    IOIN_IB \NE_pad/U0/U1  (.YIN(\NE_pad/U0/NET1 ), .Y(NE_c));
    IOIN_IB \NI_pad[2]/U0/U1  (.YIN(\NI_pad[2]/U0/NET1 ), .Y(\NI_c[2] )
        );
    GND GND_power_inst1 (.Y(GND_power_net1));
    VCC VCC_power_inst1 (.Y(VCC_power_net1));
    
endmodule
