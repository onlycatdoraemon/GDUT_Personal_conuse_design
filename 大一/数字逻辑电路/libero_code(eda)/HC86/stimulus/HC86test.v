`timescale 1ns/100ps
module HC86test();
    reg A1,A2,A3,A4,B1,B2,B3,B4;
    wire Y1,Y2,Y3,Y4;
    
HC86 newone(A1,A2,A3,A4,B1,B2,B3,B4,Y1,Y2,Y3,Y4);
    initial
        begin
            {A1,A2,A3,A4}=2'b0000;{B1,B2,B3,B4}=2'b0000;
            #10 A4=1;
            #10 B3=1;
            #10 A4=0;
            #10 A2=1;
            #10 B3=0;
            #10 B1=1;
        end
endmodule
