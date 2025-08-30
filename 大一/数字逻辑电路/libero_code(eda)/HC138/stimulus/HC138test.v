`timescale 1ns/100ps
module HC138test;
    reg E1,E2,E3;
    reg [2:0]A;
    wire [7:0]Y;
HC138 newone( E1,E2,E3,A,Y);
    initial
    begin
        E1=0;E2=0;E3=1;A[2:0]=3'b000;
        #5
        E1=0;E2=0;E3=1;A[2:0]=3'b011;
        #5
        E1=0;E2=0;E3=1;A[2:0]=3'b101;
        #5
        E1=0;E2=0;E3=1;A[2:0]=3'b111;
        #5
        E1=1;E2=0;E3=1;A[2:0]=3'b000;
        #5
        E1=0;E2=1;E3=1;A[2:0]=3'b000;
        #5
        E1=0;E2=0;E3=0;A[2:0]=3'b000;
        #10
        $stop;
    end
endmodule

