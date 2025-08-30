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

module model( clk, reset, ina, out );
input clk, reset, ina;
output reg [1:0] out;
parameter
s0 = 2'b00, s1 = 2'b01,
s2 = 2'b10, s3 = 2'b11;
reg [1:0] cs, ns;

always @(cs or ina)
begin
case(cs)
 s0:
  if(ina == 0)
   ns <= s0;
  else
   ns <= s1;
 
 s1:
  if(ina == 0)
   ns <= s2;
  else
   ns <= s3;

 s2:
  if(ina == 0)
   ns <= s0;
  else
   ns <= s1;

 s3:
  if(ina == 0)
   ns <= s2;
  else
   ns <= s3;
 default:
  ns <= s0;
endcase
end

always @(posedge clk or negedge reset)
 if(!reset) cs <= s0;
 else cs <= ns;

always @(cs)
begin
case(cs)
 s0: out <= s3;
 s1: out <= s2;
 s2: out <= s1;
 s3: out <= s3;
 default:
  out <= s0;
endcase
end

endmodule

