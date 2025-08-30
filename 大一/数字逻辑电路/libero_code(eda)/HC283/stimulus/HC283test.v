`timescale 1ns/100ps
module HC283test;
    reg Cin;
    reg [3:0]A,B;
    wire Cout;
    wire [3:0]S;
HC283 newone(Cin,A,B,Cout,S);
initial
    begin
        Cin=0;
        repeat(15)#10 Cin=$random;
    end
initial
    begin
        {A,B}=4'b000;
        repeat(10)#15 {A,B}=$random;
    end
endmodule

