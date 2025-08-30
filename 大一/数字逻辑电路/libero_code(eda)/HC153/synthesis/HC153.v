`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7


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

    wire GND, VCC, NY_2_1_net_1, NY_2_2_net_1, NY_2, NE_c, \S_c[0] , 
        \S_c[1] , \NI_c[0] , \NI_c[1] , \NI_c[2] , \NI_c[3] , NY_c;
    
    INBUF \NI_pad[3]  (.PAD(NI[3]), .Y(\NI_c[3] ));
    INBUF \S_pad[1]  (.PAD(S[1]), .Y(\S_c[1] ));
    NOR2A NY_pad_RNO (.A(NY_2), .B(NE_c), .Y(NY_c));
    MX2 NY_2_1 (.A(\NI_c[0] ), .B(\NI_c[2] ), .S(\S_c[1] ), .Y(
        NY_2_1_net_1));
    INBUF NE_pad (.PAD(NE), .Y(NE_c));
    MX2 NY_2_3 (.A(NY_2_1_net_1), .B(NY_2_2_net_1), .S(\S_c[0] ), .Y(
        NY_2));
    INBUF \NI_pad[2]  (.PAD(NI[2]), .Y(\NI_c[2] ));
    INBUF \NI_pad[0]  (.PAD(NI[0]), .Y(\NI_c[0] ));
    VCC VCC_i (.Y(VCC));
    OUTBUF NY_pad (.D(NY_c), .PAD(NY));
    INBUF \NI_pad[1]  (.PAD(NI[1]), .Y(\NI_c[1] ));
    MX2 NY_2_2 (.A(\NI_c[1] ), .B(\NI_c[3] ), .S(\S_c[1] ), .Y(
        NY_2_2_net_1));
    GND GND_i (.Y(GND));
    INBUF \S_pad[0]  (.PAD(S[0]), .Y(\S_c[0] ));
    
endmodule
