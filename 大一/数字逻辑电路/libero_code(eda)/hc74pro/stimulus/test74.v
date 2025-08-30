`timescale 1ns/100ps
module HC74test;
reg S_N1,R_N1,Clk1,D1,S_N2,R_N2,Clk2,D2;
wire Q1,Q_N1,Q2,Q_N2;

HC74 newone(S_N1,R_N1,Clk1,D1,Q1,Q_N1,S_N2,R_N2,Clk2,D2,Q2,Q_N2 );
initial
    begin
        {Clk1,Clk2}=0;
        repeat(50)#10     {Clk1,Clk2}={~Clk1,~Clk2};
    end

initial
    begin
        {S_N1,S_N2}=0;
        repeat(20)#20     {S_N1,S_N2}=$random;
    end

initial
    begin
        {R_N1,R_N2}=0;
        repeat(20)#20     {R_N1,R_N2}=$random;
    end

initial
    begin
        {D1,D2}=0;
        repeat(20)#20     {D1,D2}=$random;
    end

endmodule







