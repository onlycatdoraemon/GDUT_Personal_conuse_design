`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7


module vend_mealy_reg(
       d_out_mealy_c,
       d_in_c,
       reset_c,
       clk_c
    );
output [2:0] d_out_mealy_c;
input  [1:0] d_in_c;
input  reset_c;
input  clk_c;

    wire \D_out_mealy_10_i_0[2] , \current_state[1]_net_1 , 
        \D_out_mealy_1_RNO[2]_net_1 , N_79, N_77, 
        \current_state_ns_i[0]_net_1 , \current_state[0]_net_1 , 
        \current_state_ns_i[1]_net_1 , GND, VCC;
    
    DFN1C1 \D_out_mealy_1[1]  (.D(d_out_mealy_c[0]), .CLK(clk_c), .CLR(
        reset_c), .Q(d_out_mealy_c[1]));
    NOR2B \current_state_RNICUCD[0]  (.A(\current_state[0]_net_1 ), .B(
        d_in_c[0]), .Y(N_79));
    MIN3X \current_state_ns_i[1]  (.A(\current_state[1]_net_1 ), .B(
        d_in_c[1]), .C(N_79), .Y(\current_state_ns_i[1]_net_1 ));
    VCC VCC_i (.Y(VCC));
    AOI1 \D_out_mealy_1_RNO_0[2]  (.A(\current_state[1]_net_1 ), .B(
        d_in_c[0]), .C(d_in_c[1]), .Y(\D_out_mealy_10_i_0[2] ));
    MAJ3 \current_state_RNIQUPQ[1]  (.A(\current_state[1]_net_1 ), .B(
        d_in_c[1]), .C(N_79), .Y(d_out_mealy_c[0]));
    XA1B \current_state_ns_i[0]  (.A(d_in_c[0]), .B(
        \current_state[0]_net_1 ), .C(N_77), .Y(
        \current_state_ns_i[0]_net_1 ));
    DFN1C1 \current_state[0]  (.D(\current_state_ns_i[0]_net_1 ), .CLK(
        clk_c), .CLR(reset_c), .Q(\current_state[0]_net_1 ));
    GND GND_i (.Y(GND));
    DFN1C1 \current_state[1]  (.D(\current_state_ns_i[1]_net_1 ), .CLK(
        clk_c), .CLR(reset_c), .Q(\current_state[1]_net_1 ));
    NOR3 \D_out_mealy_1_RNO[2]  (.A(N_79), .B(N_77), .C(
        \D_out_mealy_10_i_0[2] ), .Y(\D_out_mealy_1_RNO[2]_net_1 ));
    DFN1C1 \D_out_mealy_1[2]  (.D(\D_out_mealy_1_RNO[2]_net_1 ), .CLK(
        clk_c), .CLR(reset_c), .Q(d_out_mealy_c[2]));
    NOR2B \current_state_RNIE0DD[1]  (.A(d_in_c[1]), .B(
        \current_state[1]_net_1 ), .Y(N_77));
    
endmodule


module vend_moore_reg(
       d_out_moore_c_0,
       d_in_c,
       d_out_moore_c_c_0,
       reset_c,
       clk_c
    );
output d_out_moore_c_0;
input  [1:0] d_in_c;
output d_out_moore_c_c_0;
input  reset_c;
input  clk_c;

    wire \current_state_ns_1[3]_net_1 , N_92, N_93, N_91, 
        \current_state_ns_a2_2_1[3]_net_1 , N_98, 
        \current_state_ns_i_0[1]_net_1 , \current_state[0]_net_1 , 
        \current_state_ns[0] , N_85, \current_state[1]_net_1 , N_79, 
        \current_state[2]_net_1 , \current_state_ns_i_0_0[1] , 
        \current_state_ns_i[2]_net_1 , N_90, N_89, 
        \current_state_ns[3]_net_1 , \next_state[4] , N_80, N_95, 
        \current_state[3]_net_1 , GND, VCC;
    
    NOR2B \current_state_RNO_1[4]  (.A(N_79), .B(d_in_c[1]), .Y(N_95));
    NOR3 \current_state_ns_i[2]  (.A(N_90), .B(N_89), .C(N_98), .Y(
        \current_state_ns_i[2]_net_1 ));
    AO1D \current_state_ns_o2[0]  (.A(d_in_c[1]), .B(d_in_c[0]), .C(
        d_out_moore_c_c_0), .Y(N_85));
    NOR3 \current_state_ns_i_a2_0[2]  (.A(d_in_c[0]), .B(d_in_c[1]), 
        .C(\current_state[2]_net_1 ), .Y(N_90));
    NOR2A \current_state_ns_i_a2[2]  (.A(d_in_c[1]), .B(
        \current_state[0]_net_1 ), .Y(N_89));
    OA1B \current_state_ns_i[1]  (.A(\current_state[1]_net_1 ), .B(
        d_in_c[0]), .C(\current_state_ns_i_0[1]_net_1 ), .Y(
        \current_state_ns_i_0_0[1] ));
    DFN1C1 \current_state[3]  (.D(\current_state_ns[3]_net_1 ), .CLK(
        clk_c), .CLR(reset_c), .Q(\current_state[3]_net_1 ));
    DFN1C1 \D_out_moore_1[1]  (.D(d_out_moore_c_c_0), .CLK(clk_c), 
        .CLR(reset_c), .Q(d_out_moore_c_0));
    AO1 \current_state_RNO_0[4]  (.A(d_in_c[1]), .B(
        \current_state[1]_net_1 ), .C(\current_state[3]_net_1 ), .Y(
        N_80));
    OR2 \current_state_ns_o3[0]  (.A(\current_state[2]_net_1 ), .B(
        \current_state[3]_net_1 ), .Y(N_79));
    AO1 \current_state_RNO[4]  (.A(N_80), .B(d_in_c[0]), .C(N_95), .Y(
        \next_state[4] ));
    NOR3A \current_state_ns_a2_1[3]  (.A(\current_state[3]_net_1 ), .B(
        d_in_c[0]), .C(d_in_c[1]), .Y(N_93));
    NOR3B \current_state_ns_a2_0[3]  (.A(d_in_c[0]), .B(
        \current_state[2]_net_1 ), .C(d_in_c[1]), .Y(N_92));
    DFN1C1 \current_state[1]  (.D(\current_state_ns_i_0_0[1] ), .CLK(
        clk_c), .CLR(reset_c), .Q(\current_state[1]_net_1 ));
    VCC VCC_i (.Y(VCC));
    AO1A \current_state_ns_i_0[1]  (.A(\current_state[0]_net_1 ), .B(
        d_in_c[0]), .C(d_in_c[1]), .Y(\current_state_ns_i_0[1]_net_1 ));
    DFN1C1 \current_state[4]  (.D(\next_state[4] ), .CLK(clk_c), .CLR(
        reset_c), .Q(d_out_moore_c_c_0));
    OR3 \current_state_ns_1[3]  (.A(N_92), .B(N_93), .C(N_91), .Y(
        \current_state_ns_1[3]_net_1 ));
    GND GND_i (.Y(GND));
    NOR2A \current_state_ns_i_a2_1[2]  (.A(d_in_c[0]), .B(
        \current_state[1]_net_1 ), .Y(N_98));
    NOR3B \current_state_ns_a2_2_1[3]  (.A(d_in_c[1]), .B(N_98), .C(
        d_out_moore_c_c_0), .Y(\current_state_ns_a2_2_1[3]_net_1 ));
    DFN1C1 \current_state[2]  (.D(\current_state_ns_i[2]_net_1 ), .CLK(
        clk_c), .CLR(reset_c), .Q(\current_state[2]_net_1 ));
    NOR3A \current_state_ns_a2[0]  (.A(N_85), .B(
        \current_state[1]_net_1 ), .C(N_79), .Y(\current_state_ns[0] ));
    DFN1P1 \current_state[0]  (.D(\current_state_ns[0] ), .CLK(clk_c), 
        .PRE(reset_c), .Q(\current_state[0]_net_1 ));
    NOR3B \current_state_ns_a2[3]  (.A(\current_state[1]_net_1 ), .B(
        d_in_c[1]), .C(d_in_c[0]), .Y(N_91));
    AO1A \current_state_ns[3]  (.A(N_79), .B(
        \current_state_ns_a2_2_1[3]_net_1 ), .C(
        \current_state_ns_1[3]_net_1 ), .Y(\current_state_ns[3]_net_1 )
        );
    
endmodule


module mealymoore(
       reset,
       clk,
       d_in,
       d_out_mealy,
       d_out_moore
    );
input  reset;
input  clk;
input  [1:0] d_in;
output [2:0] d_out_mealy;
output [2:0] d_out_moore;

    wire GND, VCC, reset_c, clk_c, \d_in_c[0] , \d_in_c[1] , 
        \d_out_mealy_c[0] , \d_out_mealy_c[1] , \d_out_mealy_c[2] , 
        \d_out_moore_c[1] , \d_out_moore_c_c[0] ;
    
    OUTBUF \d_out_mealy_pad[0]  (.D(\d_out_mealy_c[0] ), .PAD(
        d_out_mealy[0]));
    OUTBUF \d_out_moore_pad[1]  (.D(\d_out_moore_c[1] ), .PAD(
        d_out_moore[1]));
    INBUF \d_in_pad[1]  (.PAD(d_in[1]), .Y(\d_in_c[1] ));
    INBUF \d_in_pad[0]  (.PAD(d_in[0]), .Y(\d_in_c[0] ));
    vend_mealy_reg tbmi1 (.d_out_mealy_c({\d_out_mealy_c[2] , 
        \d_out_mealy_c[1] , \d_out_mealy_c[0] }), .d_in_c({\d_in_c[1] , 
        \d_in_c[0] }), .reset_c(reset_c), .clk_c(clk_c));
    INBUF reset_pad (.PAD(reset), .Y(reset_c));
    OUTBUF \d_out_moore_pad[2]  (.D(\d_out_moore_c_c[0] ), .PAD(
        d_out_moore[2]));
    OUTBUF \d_out_mealy_pad[1]  (.D(\d_out_mealy_c[1] ), .PAD(
        d_out_mealy[1]));
    VCC VCC_i (.Y(VCC));
    GND GND_i (.Y(GND));
    OUTBUF \d_out_moore_pad[0]  (.D(\d_out_moore_c_c[0] ), .PAD(
        d_out_moore[0]));
    OUTBUF \d_out_mealy_pad[2]  (.D(\d_out_mealy_c[2] ), .PAD(
        d_out_mealy[2]));
    vend_moore_reg tbmo2 (.d_out_moore_c_0(\d_out_moore_c[1] ), 
        .d_in_c({\d_in_c[1] , \d_in_c[0] }), .d_out_moore_c_c_0(
        \d_out_moore_c_c[0] ), .reset_c(reset_c), .clk_c(clk_c));
    CLKBUF clk_pad (.PAD(clk), .Y(clk_c));
    
endmodule
