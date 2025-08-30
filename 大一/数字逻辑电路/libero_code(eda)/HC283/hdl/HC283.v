// HC283.v
module HC283(Cin,A,B,Cout,S);
input Cin;
input [3:0]A,B;
output reg Cout;
output reg [3:0]S;

always@(Cin,A,B)
    begin
        {Cout,S}=Cin+A+B;
    end
endmodule