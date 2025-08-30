///////////////////////////////////////////////////////////////////////////////////////////////////
// Company: <Name>
//
// File: model41.v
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

module model41( inA, inB, inC, outY );
input inA,inB,inC;
output outY;
wire a,b,c;
assign a=~(inA|inB);
assign b=inB^inC;
assign c=inA&inC;
assign outY=a|b|c;

endmodule

