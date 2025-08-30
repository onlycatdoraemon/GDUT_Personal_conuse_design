`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7


module HC85(
       A,
       B,
       I,
       Q
    );
input  [3:0] A;
input  [3:0] B;
input  [2:0] I;
output [2:0] Q;

    wire Q13, Q14, un1_A_0, un1_A_2, GND, VCC, N_6, N_9, N_10, 
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[0] , 
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[1] , 
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[2] , 
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[3] , 
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[4] , 
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[5] , 
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[6] , 
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[7] , 
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[8] , 
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[10] , 
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[0] , 
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[1] , 
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[2] , 
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[3] , 
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[4] , 
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[5] , 
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[6] , 
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[7] , 
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[8] , 
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[10] , \A_c[0] , 
        \A_c[1] , \A_c[2] , \A_c[3] , \B_c[0] , \B_c[1] , \B_c[2] , 
        \B_c[3] , \I_c[0] , \I_c[1] , \I_c[2] , \Q_c[0] , \Q_c[1] , 
        \Q_c[2] , un1_A_NE_0, un1_A_NE_1;
    
    NOR2A Q14_0_I_6 (.A(\B_c[3] ), .B(\A_c[3] ), .Y(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[5] ));
    AND2A Q13_0_I_3 (.A(\A_c[1] ), .B(\B_c[1] ), .Y(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[2] ));
    INBUF \B_pad[3]  (.PAD(B[3]), .Y(\B_c[3] ));
    OA1 \Q_pad_RNO_0[2]  (.A(\I_c[2] ), .B(N_6), .C(Q13), .Y(N_10));
    AOI1A Q13_0_I_11 (.A(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[3] ), .B(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[6] ), .C(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[10] ), .Y(Q13));
    NOR2A Q14_0_I_8 (.A(\A_c[2] ), .B(\B_c[2] ), .Y(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[7] ));
    OR2A Q13_0_I_2 (.A(\A_c[1] ), .B(\B_c[1] ), .Y(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[1] ));
    AOI1A Q13_0_I_10 (.A(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[7] ), .B(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[8] ), .C(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[5] ), .Y(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[10] ));
    NOR2A Q13_0_I_7 (.A(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[4] ), .B(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[5] ), .Y(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[6] ));
    VCC VCC_i (.Y(VCC));
    NOR2A Q13_0_I_1 (.A(\A_c[0] ), .B(\B_c[0] ), .Y(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[0] ));
    XOR2 \A_pad_RNIV4P7[2]  (.A(\A_c[2] ), .B(\B_c[2] ), .Y(un1_A_2));
    INBUF \B_pad[2]  (.PAD(B[2]), .Y(\B_c[2] ));
    OUTBUF \Q_pad[2]  (.D(\Q_c[2] ), .PAD(Q[2]));
    INBUF \A_pad[3]  (.PAD(A[3]), .Y(\A_c[3] ));
    NOR3A \Q_pad_RNO[1]  (.A(\I_c[1] ), .B(un1_A_NE_0), .C(un1_A_NE_1), 
        .Y(\Q_c[1] ));
    OR2A Q14_0_I_9 (.A(\A_c[3] ), .B(\B_c[3] ), .Y(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[8] ));
    INBUF \I_pad[2]  (.PAD(I[2]), .Y(\I_c[2] ));
    OR3 \I_pad_RNIU5GE1[1]  (.A(un1_A_NE_0), .B(un1_A_NE_1), .C(
        \I_c[1] ), .Y(N_6));
    AO1D \Q_pad_RNO[2]  (.A(N_6), .B(\I_c[0] ), .C(N_10), .Y(\Q_c[2] ));
    XOR2 \A_pad_RNIR0P7[0]  (.A(\A_c[0] ), .B(\B_c[0] ), .Y(un1_A_0));
    INBUF \I_pad[0]  (.PAD(I[0]), .Y(\I_c[0] ));
    INBUF \B_pad[1]  (.PAD(B[1]), .Y(\B_c[1] ));
    AOI1A Q13_0_I_4 (.A(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[0] ), .B(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[1] ), .C(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[2] ), .Y(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[3] ));
    INBUF \A_pad[0]  (.PAD(A[0]), .Y(\A_c[0] ));
    GND GND_i (.Y(GND));
    XO1 \A_pad_RNI0CIF[3]  (.A(\B_c[3] ), .B(\A_c[3] ), .C(un1_A_2), 
        .Y(un1_A_NE_1));
    OR2A Q14_0_I_5 (.A(\B_c[2] ), .B(\A_c[2] ), .Y(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[4] ));
    OA1 \Q_pad_RNO_0[0]  (.A(\I_c[0] ), .B(N_6), .C(Q14), .Y(N_9));
    AO1D \Q_pad_RNO[0]  (.A(N_6), .B(\I_c[2] ), .C(N_9), .Y(\Q_c[0] ));
    INBUF \I_pad[1]  (.PAD(I[1]), .Y(\I_c[1] ));
    AOI1A Q14_0_I_4 (.A(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[0] ), .B(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[1] ), .C(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[2] ), .Y(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[3] ));
    NOR2A Q13_0_I_8 (.A(\B_c[2] ), .B(\A_c[2] ), .Y(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[7] ));
    INBUF \B_pad[0]  (.PAD(B[0]), .Y(\B_c[0] ));
    XO1 \A_pad_RNIO3IF[1]  (.A(\B_c[1] ), .B(\A_c[1] ), .C(un1_A_0), 
        .Y(un1_A_NE_0));
    OUTBUF \Q_pad[1]  (.D(\Q_c[1] ), .PAD(Q[1]));
    OR2A Q13_0_I_9 (.A(\B_c[3] ), .B(\A_c[3] ), .Y(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[8] ));
    INBUF \A_pad[2]  (.PAD(A[2]), .Y(\A_c[2] ));
    OUTBUF \Q_pad[0]  (.D(\Q_c[0] ), .PAD(Q[0]));
    AOI1A Q14_0_I_11 (.A(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[3] ), .B(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[6] ), .C(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[10] ), .Y(Q14));
    AOI1A Q14_0_I_10 (.A(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[7] ), .B(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[8] ), .C(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[5] ), .Y(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[10] ));
    OR2A Q14_0_I_2 (.A(\B_c[1] ), .B(\A_c[1] ), .Y(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[1] ));
    NOR2A Q14_0_I_1 (.A(\B_c[0] ), .B(\A_c[0] ), .Y(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[0] ));
    NOR2A Q13_0_I_6 (.A(\A_c[3] ), .B(\B_c[3] ), .Y(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[5] ));
    INBUF \A_pad[1]  (.PAD(A[1]), .Y(\A_c[1] ));
    AND2A Q14_0_I_3 (.A(\B_c[1] ), .B(\A_c[1] ), .Y(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[2] ));
    OR2A Q13_0_I_5 (.A(\A_c[2] ), .B(\B_c[2] ), .Y(
        \Q13_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[4] ));
    NOR2A Q14_0_I_7 (.A(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[4] ), .B(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[5] ), .Y(
        \Q14_0.DWACT_COMP0_IF1_4.IF_equal_40.ACT_LT4_E[6] ));
    
endmodule
