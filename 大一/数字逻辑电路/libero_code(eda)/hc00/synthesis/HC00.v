`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7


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

    wire GND, VCC, Y1_pad_RNO_net_1, Y2_pad_RNO_net_1, 
        Y3_pad_RNO_net_1, un1_Y4_net_1, A1_c, A2_c, A3_c, A4_c, B1_c, 
        B2_c, B3_c, B4_c;
    
    OR2B Y1_pad_RNO (.A(B1_c), .B(A1_c), .Y(Y1_pad_RNO_net_1));
    OR2B un1_Y4 (.A(B4_c), .B(A4_c), .Y(un1_Y4_net_1));
    INBUF B3_pad (.PAD(B3), .Y(B3_c));
    OR2B Y3_pad_RNO (.A(B3_c), .B(A3_c), .Y(Y3_pad_RNO_net_1));
    VCC VCC_i (.Y(VCC));
    OUTBUF Y3_pad (.D(Y3_pad_RNO_net_1), .PAD(Y3));
    INBUF A2_pad (.PAD(A2), .Y(A2_c));
    INBUF A1_pad (.PAD(A1), .Y(A1_c));
    INBUF B4_pad (.PAD(B4), .Y(B4_c));
    GND GND_i (.Y(GND));
    OUTBUF Y4_pad (.D(un1_Y4_net_1), .PAD(Y4));
    OR2B Y2_pad_RNO (.A(B2_c), .B(A2_c), .Y(Y2_pad_RNO_net_1));
    INBUF A3_pad (.PAD(A3), .Y(A3_c));
    INBUF B2_pad (.PAD(B2), .Y(B2_c));
    INBUF B1_pad (.PAD(B1), .Y(B1_c));
    OUTBUF Y2_pad (.D(Y2_pad_RNO_net_1), .PAD(Y2));
    OUTBUF Y1_pad (.D(Y1_pad_RNO_net_1), .PAD(Y1));
    INBUF A4_pad (.PAD(A4), .Y(A4_c));
    
endmodule
