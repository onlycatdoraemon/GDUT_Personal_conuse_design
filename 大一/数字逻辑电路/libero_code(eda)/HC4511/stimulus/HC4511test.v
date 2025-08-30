`timescale 1ns/100ps
module HC4511test;
    reg LE,BI_N,LT_N;
    reg[3:0] D;
    wire [6:0]L;

HC4511 newone(LE,BI_N,LT_N,D,L);
initial
    begin
        repeat(10)#15 D<=$random;
    end
initial
    begin
        repeat(15)#10{LE,BI_N,LT_N}<=$random;
    end
endmodule

