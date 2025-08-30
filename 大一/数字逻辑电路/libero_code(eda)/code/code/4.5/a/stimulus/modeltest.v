//////////////////////////////////////////////////////////////////////
// Created by Microsemi SmartDesign Fri Nov 24 22:14:27 2023
// Testbench Template
// This is a basic testbench that instantiates your design with basic 
// clock and reset pins connected.  If your design has special
// clock/reset or testbench driver requirements then you should 
// copy this file and modify it. 
//////////////////////////////////////////////////////////////////////

///////////////////////////////////////////////////////////////////////////////////////////////////
// Company: <Name>
//
// File: modeltest.v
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

`timescale 1ns/1ns

module modeltest;

reg signed [3:0] a;
wire [3:0] b;

model u1(a, b);

initial
 begin
      a = 'd0;
  #5  a = 'd1;
  #5  a = 'd2;
  #5  a = 'd3;
  #5  a = 'd4;
  #5  a = 'd5;
  #5  a = 'd6;
  #5  a = 'd7;
  #5  a = 'd8;
  #5  a = -'d1;
  #5  a = -'d2;
  #5  a = -'d3;
  #5  a = -'d4;
  #5  a = -'d5;
  #5  a = -'d6;
  #5  a = -'d7;
 end

initial
 $monitor("time=%t, a=%d(%b), b=%b", $time, a, a, b);

endmodule

