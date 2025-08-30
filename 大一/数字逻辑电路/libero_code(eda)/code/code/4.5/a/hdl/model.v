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

module model( a, b );

input signed [3:0] a;
output [3:0] b;

assign b[3] = a[3];
assign b[2:0] = (~a[2:0])+1;

endmodule

