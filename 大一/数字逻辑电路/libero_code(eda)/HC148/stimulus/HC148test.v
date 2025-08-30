
`timescale 1ns/100ps
module HC148test;
reg [7:0]DataIn;
reg EI;
wire EO,GS;
wire [2:0] Dataout;

    HC148 newone(DataIn,EO,Dataout,EI,GS);
    initial
        begin
            DataIn=0;
            repeat(20)
              #20 DataIn=$random;
        end
    initial
        begin
            EI=1;
            #40 EI=0;
        end

endmodule

