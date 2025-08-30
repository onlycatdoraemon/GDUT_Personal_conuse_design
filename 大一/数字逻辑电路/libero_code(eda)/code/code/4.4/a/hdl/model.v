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

module model( a, b, g, e, s );

input signed [3:0] a;
input signed [3:0] b;
output reg g, e, s;

always @(*)
begin
 if(a == b)
  begin
   e=1;g=0;s=0;
  end

 else
  begin
   g = a > b? 1 : 0;
   e = 0;
   s = ~g;
  end

end

endmodule

