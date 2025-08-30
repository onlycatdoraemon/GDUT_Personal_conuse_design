`timescale 1ns/100ps
module HC112test();
reg S_N1,S_N2,R_N1,R_N2,Clk1,Clk2,J1,J2,K1,K2;
wire Q1,Q2,Q_N1,Q_N2;

HC112 newone(S_N1,S_N2,R_N1,R_N2,Clk1,Clk2,J1,J2,K1,K2,Q1,Q2,Q_N1,Q_N2);
parameter clock_period=20;
initial
    begin
        {Clk1,Clk2}=0;
        repeat(40)#(clock_period/2){Clk1,Clk2}={~Clk1,~Clk2};
    end

initial
    begin
        {S_N1,S_N2,R_N1,R_N2,Clk1,Clk2,J1,J2,K1,K2}=0;
        repeat(20)
        #20     {S_N1,S_N2,R_N1,R_N2,Clk1,Clk2,J1,J2,K1,K2}=$random;
    end
endmodule

