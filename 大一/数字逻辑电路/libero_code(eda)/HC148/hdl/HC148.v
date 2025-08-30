// HC148.v
module HC148(DataIn,EO,Dataout,EI,GS);
input [7:0]DataIn;
input EI;
output reg EO,GS;
output reg [2:0] Dataout;
integer I;
always @ (DataIn or EI)
begin
    if(EI)
        begin
            Dataout=7;  EO=1;   GS=1;
        end
    else if(DataIn==8'b11111111)
        begin
            Dataout=7;  EO=0;   GS=1;
        end
    else
      for(I=0;I<8;I=I+1)
        begin
          if(~DataIn[I])
            begin
              Dataout=~I;   EO=1;   GS=0;
            end
        end
end
endmodule
