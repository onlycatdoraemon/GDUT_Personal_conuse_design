
`timescale 1ns/100ps
module HC04test;
    reg A1,A2,A3,A4,A5,A6;
    wire Y1,Y2,Y3,Y4,Y5,Y6;
HC04 newone( A1,A2,A3,A4,A5,A6,Y1,Y2,Y3,Y4,Y5,Y6 );
initial
    begin
       {A1,A2,A3,A4,A5,A6}=6'b000000;
        #10 A1=1;
        #10 A2=1;
        #10 A3=1;
        #10 A4=1;
        #10 A5=1;
        #10 A6=1;
    end
endmodule

