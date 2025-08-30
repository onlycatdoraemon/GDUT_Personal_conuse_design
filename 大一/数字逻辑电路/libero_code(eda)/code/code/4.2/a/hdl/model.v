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

module model( inA, inB, inC, outY );
input inA, inB, inC;
output outY;
wire a, c, d, e;

assign a = inA & (~inB);
assign c = inA ^ inB;
assign d = inB & inC;
assign e = c & d;
assign outY = a | e;

endmodule

