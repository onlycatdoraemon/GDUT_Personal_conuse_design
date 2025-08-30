`timescale 1ns/100ps
module HC153test;
    reg NE;
    reg[1:0]S;
    reg[3:0]NI;
    wire NY;
HC153 newone(NE,S,NI,NY);
initial
    begin
        NE=1;
        #20 NE=0;
    end
initial
    begin
        S=2'b00;NI=4'b0000;
        #15
        NI=4'b1101;
        #15
        S=2'b01;
        #15
        S=2'b10;
        #15
        S=2'b11;
        #15
        NI=4'b1111;
    end
endmodule

