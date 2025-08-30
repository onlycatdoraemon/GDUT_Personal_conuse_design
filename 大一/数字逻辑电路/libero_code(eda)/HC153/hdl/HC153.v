module HC153(NE,S,NI,NY);
input NE;
input [1:0]S;
input [3:0]NI;
output reg NY;

always@(NE,S,NI)
    begin
        if(NE==0)
            NY=NI[S];
        else
            NY=0;
    end
endmodule
