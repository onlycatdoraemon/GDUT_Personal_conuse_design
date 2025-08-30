//////////////////////////////////////////////////////////////////////
// Created by Microsemi SmartDesign Fri Nov 24 21:06:09 2023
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
reg signed [3:0] b;
wire g, e, s;

model u1(a, b, g, e, s);

initial
 begin
  a = 4'sb0000;
  b = 4'sb0000;
  #5
  a = 4'sb1001;
  b = 4'sb0001;
  #10
  a = 4'sb0101;
  b = 4'sb0001;
  #15
  a = 4'sb0011;
  b = 4'sb0001;
  #20
  a = 4'sb0001;
  b = 4'sb0000;
  #25
  b = 4'sb1001;
  a = 4'sb0001;
  #30
  b = 4'sb0101;
  a = 4'sb0001;
  #45
  b = 4'sb0011;
  a = 4'sb0001;
  #50
  b = 4'sb0001;
  a = 4'sb0000;
 end

initial
 $monitor("time=%t, a=%d(%b), b=%d(%b), g=%b, e=%b, s=%b", $time, $signed(a), a, $signed(b), b, g, e, s);

endmodule

