`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7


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

    wire GND, VCC, A1_c, A2_c, A3_c, A4_c, A5_c, A6_c, A6_c_i, A5_c_i, 
        A4_c_i, A3_c_i, A2_c_i, A1_c_i;
    
    INV Y6_pad_RNO (.A(A6_c), .Y(A6_c_i));
    INV Y5_pad_RNO (.A(A5_c), .Y(A5_c_i));
    INV Y1_pad_RNO (.A(A1_c), .Y(A1_c_i));
    OUTBUF Y6_pad (.D(A6_c_i), .PAD(Y6));
    OUTBUF Y5_pad (.D(A5_c_i), .PAD(Y5));
    INV Y3_pad_RNO (.A(A3_c), .Y(A3_c_i));
    VCC VCC_i (.Y(VCC));
    OUTBUF Y3_pad (.D(A3_c_i), .PAD(Y3));
    INBUF A2_pad (.PAD(A2), .Y(A2_c));
    INBUF A1_pad (.PAD(A1), .Y(A1_c));
    GND GND_i (.Y(GND));
    OUTBUF Y4_pad (.D(A4_c_i), .PAD(Y4));
    INBUF A6_pad (.PAD(A6), .Y(A6_c));
    INV Y2_pad_RNO (.A(A2_c), .Y(A2_c_i));
    INBUF A5_pad (.PAD(A5), .Y(A5_c));
    INBUF A3_pad (.PAD(A3), .Y(A3_c));
    INV Y4_pad_RNO (.A(A4_c), .Y(A4_c_i));
    OUTBUF Y2_pad (.D(A2_c_i), .PAD(Y2));
    OUTBUF Y1_pad (.D(A1_c_i), .PAD(Y1));
    INBUF A4_pad (.PAD(A4), .Y(A4_c));
    
endmodule
