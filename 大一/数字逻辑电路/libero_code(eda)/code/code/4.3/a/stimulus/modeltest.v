//////////////////////////////////////////////////////////////////////
// Created by Microsemi SmartDesign Fri Nov 24 20:35:38 2023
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

reg [7:0] d;
reg [2:0] s;
wire out;

model u1(d, s, out);
initial
 begin
  d[7:0] = 8'b0000_0001;
  s[2:0] = 3'b000;
  #5
  d[7:0] = 8'b0000_0010;
  s[2:0] = 3'b001;
  #10
  d[7:0] = 8'b0000_0100;
  s[2:0] = 3'b010;
  #15
  d[7:0] = 8'b0000_1000;
  s[2:0] = 3'b011;
  #20
  d[7:0] = 8'b0001_0000;
  s[2:0] = 3'b100;
  #25
  d[7:0] = 8'b0010_0000;
  s[2:0] = 3'b101;
  #30
  d[7:0] = 8'b0100_0000;
  s[2:0] = 3'b110;
  #35
  d[7:0] = 8'b1000_1000;
  s[2:0] = 3'b111;
 end

initial
    $monitor("time=%t, D=%b, S=%d(%b), Y=%b", $time, d[7:0], s[2:0], s[2:0], out);

endmodule

