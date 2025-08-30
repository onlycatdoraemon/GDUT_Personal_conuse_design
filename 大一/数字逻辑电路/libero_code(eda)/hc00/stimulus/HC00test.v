`timescale 1ns/100ps

module HC00test;
    reg A1,A2,A3,A4,B1,B2,B3,B4;
    wire Y1,Y2,Y3,Y4;
HC00 newone(A1,A2,A3,A4,B1,B2,B3,B4,Y1,Y2,Y3,Y4);

initial
    begin
        {A1,A2,A3,A4}=4'b0000;{B1,B2,B3,B4}=4'b0000;
            #10
            {A1,A3}=1;
            #10
            {B1,B3}=1;
            #10
            {A1,A3}=0;
            #10
            {B2,A4}=1;
    end

endmodule