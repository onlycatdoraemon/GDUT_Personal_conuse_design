
`timescale 1ns/100ps

module HC161test;
reg MR_N,Clk,CEP,CET,PE_N;
reg [3:0]D;
wire [3:0]Q,TC;

HC161 newone(MR_N,Clk,CEP,CET,PE_N,D,Q,TC);

initial
    $monitor($time,"\tMR_N=%b,Clk=%b,CEP=%b,CET=%b,PE_N=%b,D=%b,Q=%b,TC=%b",MR_N,Clk,CEP,CET,PE_N,D,Q,TC);
initial
    Clk=1;
    always#5 Clk=~Clk;
initial
    begin
        MR_N=0;PE_N=1;D=4'b1100;CET=0;CEP=0;
        #5
        MR_N=1;PE_N=0;D=4'b1100;CET=0;CEP=0;
        #10
        MR_N=1;PE_N=1;D=4'b0000;CET=1;CEP=1;
        #60
        MR_N=1;PE_N=1;D=4'b0000;CET=1;CEP=0;
    end
endmodule

