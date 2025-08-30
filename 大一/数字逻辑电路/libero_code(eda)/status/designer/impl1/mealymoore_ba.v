`timescale 1 ns/100 ps
// Version: v11.9 SP6 11.9.6.7
// File used only for Simulation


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

    wire reset_c, clk_c, \d_in_c[0] , \d_in_c[1] , \d_out_mealy_c[0] , 
        \d_out_mealy_c[1] , \d_out_mealy_c[2] , \d_out_moore_c[1] , 
        \d_out_moore_c_c[0] , \tbmi1/D_out_mealy_10_i_0[0] , 
        \tbmi1/current_state[1]_net_1 , 
        \tbmi1/D_out_mealy_1_RNO[0]_net_1 , \tbmi1/N_79 , \tbmi1/N_77 , 
        \tbmi1/current_state_ns_i[0]_net_1 , 
        \tbmi1/current_state[0]_net_1 , 
        \tbmi1/current_state_ns_i[1]_net_1 , 
        \tbmo2/current_state_ns_1[3]_net_1 , \tbmo2/N_92 , 
        \tbmo2/N_93 , \tbmo2/N_91 , 
        \tbmo2/current_state_ns_a2_2_1[3]_net_1 , \tbmo2/N_98 , 
        \tbmo2/current_state_ns_i_0[1]_net_1 , 
        \tbmo2/current_state[0]_net_1 , \tbmo2/current_state_ns[0] , 
        \tbmo2/N_85 , \tbmo2/current_state[1]_net_1 , \tbmo2/N_79 , 
        \tbmo2/current_state[2]_net_1 , 
        \tbmo2/current_state_ns_i_0_0[1] , 
        \tbmo2/current_state_ns_i[2]_net_1 , \tbmo2/N_90 , 
        \tbmo2/N_89 , \tbmo2/current_state_ns[3]_net_1 , 
        \tbmo2/next_state[4] , \tbmo2/N_80 , \tbmo2/N_95 , 
        \tbmo2/current_state[3]_net_1 , \d_in_pad[0]/U0/NET1 , 
        \d_out_moore_pad[2]/U0/NET1 , \d_out_moore_pad[2]/U0/NET2 , 
        \d_in_pad[1]/U0/NET1 , \d_out_mealy_pad[0]/U0/NET1 , 
        \d_out_mealy_pad[0]/U0/NET2 , \reset_pad/U0/NET1 , 
        \d_out_moore_pad[0]/U0/NET1 , \d_out_moore_pad[0]/U0/NET2 , 
        \d_out_mealy_pad[2]/U0/NET1 , \d_out_mealy_pad[2]/U0/NET2 , 
        \d_out_moore_pad[1]/U0/NET1 , \d_out_moore_pad[1]/U0/NET2 , 
        \d_out_mealy_pad[1]/U0/NET1 , \d_out_mealy_pad[1]/U0/NET2 , 
        VCC, \clk_pad/U0/NET1 , AFLSDF_VCC, AFLSDF_GND;
    wire GND_power_net1;
    wire VCC_power_net1;
    assign AFLSDF_GND = GND_power_net1;
    assign VCC = VCC_power_net1;
    assign AFLSDF_VCC = VCC_power_net1;
    
    XA1B \tbmi1/current_state_ns_i[0]  (.A(\d_in_c[0] ), .B(
        \tbmi1/current_state[0]_net_1 ), .C(\tbmi1/N_77 ), .Y(
        \tbmi1/current_state_ns_i[0]_net_1 ));
    AO1 \tbmo2/current_state_RNO_0[4]  (.A(\d_in_c[1] ), .B(
        \tbmo2/current_state[1]_net_1 ), .C(
        \tbmo2/current_state[3]_net_1 ), .Y(\tbmo2/N_80 ));
    NOR3B \tbmo2/current_state_ns_a2_0[3]  (.A(\d_in_c[0] ), .B(
        \tbmo2/current_state[2]_net_1 ), .C(\d_in_c[1] ), .Y(
        \tbmo2/N_92 ));
    IOPAD_IN \d_in_pad[0]/U0/U0  (.PAD(d_in[0]), .Y(
        \d_in_pad[0]/U0/NET1 ));
    DFN1C1 \tbmi1/current_state[1]  (.D(
        \tbmi1/current_state_ns_i[1]_net_1 ), .CLK(clk_c), .CLR(
        reset_c), .Q(\tbmi1/current_state[1]_net_1 ));
    OA1B \tbmo2/current_state_ns_i[1]  (.A(
        \tbmo2/current_state[1]_net_1 ), .B(\d_in_c[0] ), .C(
        \tbmo2/current_state_ns_i_0[1]_net_1 ), .Y(
        \tbmo2/current_state_ns_i_0_0[1] ));
    NOR2B \tbmo2/current_state_RNO_1[4]  (.A(\tbmo2/N_79 ), .B(
        \d_in_c[1] ), .Y(\tbmo2/N_95 ));
    NOR3B \tbmo2/current_state_ns_a2[3]  (.A(
        \tbmo2/current_state[1]_net_1 ), .B(\d_in_c[1] ), .C(
        \d_in_c[0] ), .Y(\tbmo2/N_91 ));
    DFN1C1 \tbmo2/current_state[1]  (.D(
        \tbmo2/current_state_ns_i_0_0[1] ), .CLK(clk_c), .CLR(reset_c), 
        .Q(\tbmo2/current_state[1]_net_1 ));
    NOR2B \tbmi1/current_state_RNICUCD[0]  (.A(
        \tbmi1/current_state[0]_net_1 ), .B(\d_in_c[0] ), .Y(
        \tbmi1/N_79 ));
    IOTRI_OB_EB \d_out_mealy_pad[2]/U0/U1  (.D(\d_out_mealy_c[2] ), .E(
        VCC), .DOUT(\d_out_mealy_pad[2]/U0/NET1 ), .EOUT(
        \d_out_mealy_pad[2]/U0/NET2 ));
    DFN1C1 \tbmo2/D_out_moore_1[1]  (.D(\d_out_moore_c_c[0] ), .CLK(
        clk_c), .CLR(reset_c), .Q(\d_out_moore_c[1] ));
    NOR2A \tbmo2/current_state_ns_i_a2_1[2]  (.A(\d_in_c[0] ), .B(
        \tbmo2/current_state[1]_net_1 ), .Y(\tbmo2/N_98 ));
    AO1A \tbmo2/current_state_ns[3]  (.A(\tbmo2/N_79 ), .B(
        \tbmo2/current_state_ns_a2_2_1[3]_net_1 ), .C(
        \tbmo2/current_state_ns_1[3]_net_1 ), .Y(
        \tbmo2/current_state_ns[3]_net_1 ));
    IOIN_IB \d_in_pad[1]/U0/U1  (.YIN(\d_in_pad[1]/U0/NET1 ), .Y(
        \d_in_c[1] ));
    IOPAD_TRI \d_out_mealy_pad[1]/U0/U0  (.D(
        \d_out_mealy_pad[1]/U0/NET1 ), .E(\d_out_mealy_pad[1]/U0/NET2 )
        , .PAD(d_out_mealy[1]));
    NOR3B \tbmo2/current_state_ns_a2_2_1[3]  (.A(\d_in_c[1] ), .B(
        \tbmo2/N_98 ), .C(\d_out_moore_c_c[0] ), .Y(
        \tbmo2/current_state_ns_a2_2_1[3]_net_1 ));
    NOR3A \tbmo2/current_state_ns_a2[0]  (.A(\tbmo2/N_85 ), .B(
        \tbmo2/current_state[1]_net_1 ), .C(\tbmo2/N_79 ), .Y(
        \tbmo2/current_state_ns[0] ));
    AOI1 \tbmi1/D_out_mealy_1_RNO_0[0]  (.A(
        \tbmi1/current_state[1]_net_1 ), .B(\d_in_c[0] ), .C(
        \d_in_c[1] ), .Y(\tbmi1/D_out_mealy_10_i_0[0] ));
    AO1A \tbmo2/current_state_ns_i_0[1]  (.A(
        \tbmo2/current_state[0]_net_1 ), .B(\d_in_c[0] ), .C(
        \d_in_c[1] ), .Y(\tbmo2/current_state_ns_i_0[1]_net_1 ));
    NOR3 \tbmo2/current_state_ns_i[2]  (.A(\tbmo2/N_90 ), .B(
        \tbmo2/N_89 ), .C(\tbmo2/N_98 ), .Y(
        \tbmo2/current_state_ns_i[2]_net_1 ));
    IOPAD_TRI \d_out_mealy_pad[0]/U0/U0  (.D(
        \d_out_mealy_pad[0]/U0/NET1 ), .E(\d_out_mealy_pad[0]/U0/NET2 )
        , .PAD(d_out_mealy[0]));
    CLKIO \clk_pad/U0/U1  (.A(\clk_pad/U0/NET1 ), .Y(clk_c));
    IOIN_IB \reset_pad/U0/U1  (.YIN(\reset_pad/U0/NET1 ), .Y(reset_c));
    DFN1C1 \tbmi1/D_out_mealy_1[1]  (.D(\d_out_mealy_c[2] ), .CLK(
        clk_c), .CLR(reset_c), .Q(\d_out_mealy_c[1] ));
    DFN1C1 \tbmi1/current_state[0]  (.D(
        \tbmi1/current_state_ns_i[0]_net_1 ), .CLK(clk_c), .CLR(
        reset_c), .Q(\tbmi1/current_state[0]_net_1 ));
    OR3 \tbmo2/current_state_ns_1[3]  (.A(\tbmo2/N_92 ), .B(
        \tbmo2/N_93 ), .C(\tbmo2/N_91 ), .Y(
        \tbmo2/current_state_ns_1[3]_net_1 ));
    IOPAD_TRI \d_out_moore_pad[0]/U0/U0  (.D(
        \d_out_moore_pad[0]/U0/NET1 ), .E(\d_out_moore_pad[0]/U0/NET2 )
        , .PAD(d_out_moore[0]));
    MIN3X \tbmi1/current_state_ns_i[1]  (.A(
        \tbmi1/current_state[1]_net_1 ), .B(\d_in_c[1] ), .C(
        \tbmi1/N_79 ), .Y(\tbmi1/current_state_ns_i[1]_net_1 ));
    IOPAD_IN \reset_pad/U0/U0  (.PAD(reset), .Y(\reset_pad/U0/NET1 ));
    NOR3A \tbmo2/current_state_ns_a2_1[3]  (.A(
        \tbmo2/current_state[3]_net_1 ), .B(\d_in_c[0] ), .C(
        \d_in_c[1] ), .Y(\tbmo2/N_93 ));
    NOR2B \tbmi1/current_state_RNIE0DD[1]  (.A(\d_in_c[1] ), .B(
        \tbmi1/current_state[1]_net_1 ), .Y(\tbmi1/N_77 ));
    IOPAD_IN \clk_pad/U0/U0  (.PAD(clk), .Y(\clk_pad/U0/NET1 ));
    DFN1P1 \tbmo2/current_state[0]  (.D(\tbmo2/current_state_ns[0] ), 
        .CLK(clk_c), .PRE(reset_c), .Q(\tbmo2/current_state[0]_net_1 ));
    NOR3 \tbmi1/D_out_mealy_1_RNO[0]  (.A(\tbmi1/N_79 ), .B(
        \tbmi1/N_77 ), .C(\tbmi1/D_out_mealy_10_i_0[0] ), .Y(
        \tbmi1/D_out_mealy_1_RNO[0]_net_1 ));
    IOPAD_TRI \d_out_moore_pad[1]/U0/U0  (.D(
        \d_out_moore_pad[1]/U0/NET1 ), .E(\d_out_moore_pad[1]/U0/NET2 )
        , .PAD(d_out_moore[1]));
    IOPAD_TRI \d_out_moore_pad[2]/U0/U0  (.D(
        \d_out_moore_pad[2]/U0/NET1 ), .E(\d_out_moore_pad[2]/U0/NET2 )
        , .PAD(d_out_moore[2]));
    IOPAD_IN \d_in_pad[1]/U0/U0  (.PAD(d_in[1]), .Y(
        \d_in_pad[1]/U0/NET1 ));
    NOR2A \tbmo2/current_state_ns_i_a2[2]  (.A(\d_in_c[1] ), .B(
        \tbmo2/current_state[0]_net_1 ), .Y(\tbmo2/N_89 ));
    AO1 \tbmo2/current_state_RNO[4]  (.A(\tbmo2/N_80 ), .B(\d_in_c[0] )
        , .C(\tbmo2/N_95 ), .Y(\tbmo2/next_state[4] ));
    DFN1C1 \tbmo2/current_state[3]  (.D(
        \tbmo2/current_state_ns[3]_net_1 ), .CLK(clk_c), .CLR(reset_c), 
        .Q(\tbmo2/current_state[3]_net_1 ));
    IOIN_IB \d_in_pad[0]/U0/U1  (.YIN(\d_in_pad[0]/U0/NET1 ), .Y(
        \d_in_c[0] ));
    IOTRI_OB_EB \d_out_moore_pad[0]/U0/U1  (.D(\d_out_moore_c_c[0] ), 
        .E(VCC), .DOUT(\d_out_moore_pad[0]/U0/NET1 ), .EOUT(
        \d_out_moore_pad[0]/U0/NET2 ));
    IOPAD_TRI \d_out_mealy_pad[2]/U0/U0  (.D(
        \d_out_mealy_pad[2]/U0/NET1 ), .E(\d_out_mealy_pad[2]/U0/NET2 )
        , .PAD(d_out_mealy[2]));
    NOR3 \tbmo2/current_state_ns_i_a2_0[2]  (.A(\d_in_c[0] ), .B(
        \d_in_c[1] ), .C(\tbmo2/current_state[2]_net_1 ), .Y(
        \tbmo2/N_90 ));
    DFN1C1 \tbmo2/current_state[4]  (.D(\tbmo2/next_state[4] ), .CLK(
        clk_c), .CLR(reset_c), .Q(\d_out_moore_c_c[0] ));
    IOTRI_OB_EB \d_out_mealy_pad[1]/U0/U1  (.D(\d_out_mealy_c[1] ), .E(
        VCC), .DOUT(\d_out_mealy_pad[1]/U0/NET1 ), .EOUT(
        \d_out_mealy_pad[1]/U0/NET2 ));
    MAJ3 \tbmi1/current_state_RNIQUPQ[1]  (.A(
        \tbmi1/current_state[1]_net_1 ), .B(\d_in_c[1] ), .C(
        \tbmi1/N_79 ), .Y(\d_out_mealy_c[2] ));
    OR2 \tbmo2/current_state_ns_o3[0]  (.A(
        \tbmo2/current_state[2]_net_1 ), .B(
        \tbmo2/current_state[3]_net_1 ), .Y(\tbmo2/N_79 ));
    AO1D \tbmo2/current_state_ns_o2[0]  (.A(\d_in_c[1] ), .B(
        \d_in_c[0] ), .C(\d_out_moore_c_c[0] ), .Y(\tbmo2/N_85 ));
    IOTRI_OB_EB \d_out_moore_pad[1]/U0/U1  (.D(\d_out_moore_c[1] ), .E(
        VCC), .DOUT(\d_out_moore_pad[1]/U0/NET1 ), .EOUT(
        \d_out_moore_pad[1]/U0/NET2 ));
    IOTRI_OB_EB \d_out_moore_pad[2]/U0/U1  (.D(\d_out_moore_c_c[0] ), 
        .E(VCC), .DOUT(\d_out_moore_pad[2]/U0/NET1 ), .EOUT(
        \d_out_moore_pad[2]/U0/NET2 ));
    IOTRI_OB_EB \d_out_mealy_pad[0]/U0/U1  (.D(\d_out_mealy_c[0] ), .E(
        VCC), .DOUT(\d_out_mealy_pad[0]/U0/NET1 ), .EOUT(
        \d_out_mealy_pad[0]/U0/NET2 ));
    DFN1C1 \tbmo2/current_state[2]  (.D(
        \tbmo2/current_state_ns_i[2]_net_1 ), .CLK(clk_c), .CLR(
        reset_c), .Q(\tbmo2/current_state[2]_net_1 ));
    DFN1C1 \tbmi1/D_out_mealy_1[0]  (.D(
        \tbmi1/D_out_mealy_1_RNO[0]_net_1 ), .CLK(clk_c), .CLR(reset_c)
        , .Q(\d_out_mealy_c[0] ));
    GND GND_power_inst1 (.Y(GND_power_net1));
    VCC VCC_power_inst1 (.Y(VCC_power_net1));
    
endmodule
