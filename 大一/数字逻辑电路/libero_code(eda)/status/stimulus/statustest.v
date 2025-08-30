`timescale 1ns/100ps                                                                                            
module statustest;
reg clk,reset; 
reg[1:0]d_in; 
wire [2:0]d_out_mealy;
wire [2:0]d_out_moore;

mealymoore newone(reset,clk,d_in,d_out_mealy,d_out_moore);

parameter DELY=32;
always#(DELY/2) clk=~clk;

initial 
begin
    clk=0; 
    reset=0;
    #5 reset=1;
    #20 reset=0;
end

initial
    begin
     d_in=0;
     #25 d_in=2'b01;
     #25 d_in=2'b00;
     #25 d_in=2'b11;
     #25 d_in=2'b00;
     #25 d_in=2'b00;
     #25 d_in=2'b00;
     #25 d_in=2'b10;
     #25 d_in=2'b00;
     #25 d_in=2'b00;
     #25 d_in=2'b00;
     #25 d_in=2'b00;
     #25 d_in=2'b00;
     #25 d_in=2'b10;
     #25 d_in=2'b00;
     #25 d_in=2'b00;
     #25 d_in=2'b00;
     #25 d_in=2'b00;
     #25 d_in=2'b01;
     #25 d_in=2'b00;
     #25 d_in=2'b00;
     #25 d_in=2'b01;
     #25 d_in=2'b00;
     #25 d_in=2'b10;
    end

endmodule
