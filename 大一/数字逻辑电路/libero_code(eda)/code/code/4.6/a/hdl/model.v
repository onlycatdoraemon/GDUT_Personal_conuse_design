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

input clk;
input reset;
wire [2:0] fk;
output reg [2:0] out;

always @(posedge clk)
 begin
  if(reset) out <= 'b000;
  else out = out - 1;
 end

endmodule

