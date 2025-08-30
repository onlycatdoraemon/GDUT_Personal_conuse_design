
`timescale 1ns/100ps
module HC194test;
reg MR_N,Clk,DSR,DSL;
reg [1:0]S;
reg [3:0]D;
wire [3:0]Q;

HC194 newone(MR_N,S,Clk,DSR,DSL,D,Q );

initial 
    Clk=0;
    always#10 Clk=~Clk;
initial
begin
    MR_N=1;S=2'b11;DSR=0;DSL=0;D=4'b1111;
    #20
    MR_N=0;S=2'b11;DSR=0;DSL=0;D=4'b1111;
    #20
    MR_N=1;S=2'b01;DSR=0;DSL=0;D=4'b1111;
    #20
    MR_N=1;S=2'b01;DSR=1;DSL=0;D=4'b1111;
    #20
    MR_N=1;S=2'b00;DSR=0;DSL=0;D=4'b1111;
    #20
    MR_N=1;S=2'b10;DSR=0;DSL=1;D=4'b1111;
    #20
    MR_N=1;S=2'b10;DSR=0;DSL=0;D=4'b1111;
    #20
    MR_N=1;S=2'b11;DSR=0;DSL=0;D=4'b1111;
end

initial
    $monitor($time,"\tS=%b,DSR=%b,DSL=%b,D=%b,Q=%b",S,DSR,DSL,D,Q);
endmodule

