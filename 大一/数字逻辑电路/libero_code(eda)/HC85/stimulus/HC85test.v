`timescale 1ns/100ps
module HC85test;
    reg [3:0]A,B;
    reg [2:0]I;
    wire[2:0]Q;
HC85 newone( A,B,I,Q );
    initial
        begin
            I=0;
            repeat(15)#10 I=$random;
        end
    initial
        begin
            A=3;B=5;
            #10
            A=1;B=2;
            #10
            A=5;B=3;
            #10
            A=3;B=3;
            #10
            A=6;B=9;
            #10
            A=7;B=1;
        end
endmodule

