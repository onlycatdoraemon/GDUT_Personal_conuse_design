`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7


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

    wire GND, VCC, E1_c, E2_c, E3_c, \A_c[0] , \A_c[1] , \A_c[2] , 
        \Y_c[0] , \Y_c[1] , \Y_c[2] , \Y_c[3] , \Y_c[4] , \Y_c[5] , 
        \Y_c[6] , \Y_c[7] , Y32_net_1, Y23_1_net_1, Y26_0_net_1, 
        Y25_0_net_1, Y24_0_net_1, Y22_0_net_1, Y21_0_net_1, 
        Y20_0_net_1;
    
    NOR2B Y26_0 (.A(\A_c[2] ), .B(\A_c[1] ), .Y(Y26_0_net_1));
    AO1C \Y[5]  (.A(\A_c[1] ), .B(Y25_0_net_1), .C(Y32_net_1), .Y(
        \Y_c[5] ));
    AO1C \Y[6]  (.A(\A_c[0] ), .B(Y26_0_net_1), .C(Y32_net_1), .Y(
        \Y_c[6] ));
    NOR2B Y23_1 (.A(\A_c[0] ), .B(\A_c[1] ), .Y(Y23_1_net_1));
    NOR2 Y20_0 (.A(\A_c[0] ), .B(\A_c[1] ), .Y(Y20_0_net_1));
    INBUF E2_pad (.PAD(E2), .Y(E2_c));
    INBUF E1_pad (.PAD(E1), .Y(E1_c));
    AO1C \Y[4]  (.A(\A_c[1] ), .B(Y24_0_net_1), .C(Y32_net_1), .Y(
        \Y_c[4] ));
    NOR2A Y21_0 (.A(\A_c[0] ), .B(\A_c[1] ), .Y(Y21_0_net_1));
    NOR2A Y24_0 (.A(\A_c[2] ), .B(\A_c[0] ), .Y(Y24_0_net_1));
    INBUF \A_pad[0]  (.PAD(A[0]), .Y(\A_c[0] ));
    OUTBUF \Y_pad[6]  (.D(\Y_c[6] ), .PAD(Y[6]));
    VCC VCC_i (.Y(VCC));
    AO1C \Y[0]  (.A(\A_c[2] ), .B(Y20_0_net_1), .C(Y32_net_1), .Y(
        \Y_c[0] ));
    OUTBUF \Y_pad[7]  (.D(\Y_c[7] ), .PAD(Y[7]));
    INBUF \A_pad[2]  (.PAD(A[2]), .Y(\A_c[2] ));
    GND GND_i (.Y(GND));
    AO1B \Y[7]  (.A(Y23_1_net_1), .B(\A_c[2] ), .C(Y32_net_1), .Y(
        \Y_c[7] ));
    INBUF E3_pad (.PAD(E3), .Y(E3_c));
    OUTBUF \Y_pad[4]  (.D(\Y_c[4] ), .PAD(Y[4]));
    OUTBUF \Y_pad[0]  (.D(\Y_c[0] ), .PAD(Y[0]));
    AO1C \Y[1]  (.A(\A_c[2] ), .B(Y21_0_net_1), .C(Y32_net_1), .Y(
        \Y_c[1] ));
    NOR2A Y22_0 (.A(\A_c[1] ), .B(\A_c[0] ), .Y(Y22_0_net_1));
    OUTBUF \Y_pad[5]  (.D(\Y_c[5] ), .PAD(Y[5]));
    AO1C \Y[3]  (.A(\A_c[2] ), .B(Y23_1_net_1), .C(Y32_net_1), .Y(
        \Y_c[3] ));
    INBUF \A_pad[1]  (.PAD(A[1]), .Y(\A_c[1] ));
    OUTBUF \Y_pad[1]  (.D(\Y_c[1] ), .PAD(Y[1]));
    NOR3A Y32 (.A(E3_c), .B(E2_c), .C(E1_c), .Y(Y32_net_1));
    AO1C \Y[2]  (.A(\A_c[2] ), .B(Y22_0_net_1), .C(Y32_net_1), .Y(
        \Y_c[2] ));
    OUTBUF \Y_pad[2]  (.D(\Y_c[2] ), .PAD(Y[2]));
    OUTBUF \Y_pad[3]  (.D(\Y_c[3] ), .PAD(Y[3]));
    NOR2B Y25_0 (.A(\A_c[2] ), .B(\A_c[0] ), .Y(Y25_0_net_1));
    
endmodule
