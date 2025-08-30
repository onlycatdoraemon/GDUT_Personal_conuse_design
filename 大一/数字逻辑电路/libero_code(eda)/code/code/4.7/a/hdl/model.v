///////////////////////////////////////////////////////////////////////////////////////////////////
// Company: <Name>
//
// File: model.v
// File history:
//      <Revision number>: <Date>: <Comments>
//      <Revision number>: <Date>: <Comments>
//      <Revision number>: <Date>: <Comments>
//
// Description: 
//
// <Description here>
//
// Targeted device: <Family::ProASIC3> <Die::A3P060> <Package::100 VQFP>
// Author: <Name>
//
/////////////////////////////////////////////////////////////////////////////////////////////////// 

//`timescale <time_units> / <precision>

module model( clk, reset, out );

input clk, reset;
output reg out;
parameter 
s0 = 3'b000, s1 = 3'b001,
s2 = 3'b011, s3 = 3'b111,
s4 = 3'b110, s5 = 3'b100,
s6 = 3'b010, s7 = 3'b101;
reg [2:0] cs, ns;

always @(cs)
begin
case(cs)
 s0:
  ns <= s1;
 s1:
  ns <= s2;
 s2:
  ns <= s3;
 s3:
  ns <= s4;
 s4:
  ns <= s5;
 s5:
  ns <= s0;
 s6:
  ns <= s7;
 s7:
  ns <= s6;
 default:
  ns <= s0;
endcase
end

always @(posedge clk or negedge reset)
 if(!reset) cs <= s0;
 else cs <= ns;

always @(cs)
 out = (cs == s5);

endmodule

