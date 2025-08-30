`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7


module model41(
       inA,
       inB,
       inC,
       outY
    );
input  inA;
input  inB;
input  inC;
output outY;

    wire GND, VCC, inA_c, inB_c, inC_c, outY_c;
    
    OUTBUF outY_pad (.D(outY_c), .PAD(outY));
    INBUF inB_pad (.PAD(inB), .Y(inB_c));
    AOI5 outY_inst_1 (.A(inA_c), .B(inC_c), .C(inB_c), .Y(outY_c));
    INBUF inA_pad (.PAD(inA), .Y(inA_c));
    VCC VCC_i (.Y(VCC));
    INBUF inC_pad (.PAD(inC), .Y(inC_c));
    GND GND_i (.Y(GND));
    
endmodule
