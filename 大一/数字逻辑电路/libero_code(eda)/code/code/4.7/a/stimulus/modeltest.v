//////////////////////////////////////////////////////////////////////
// Created by Microsemi SmartDesign Fri Nov 24 23:32:01 2023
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

reg reset, clk;
wire out;
parameter DELY = 20;
always #(DELY /2) clk = ~clk;

model u1(clk, reset, out);

initial
begin
 clk = 0;
 reset = 1;
 #(DELY * 2) reset = 0;
 #DELY reset = 1;
 #(DELY * 18) $finish;
end
initial
 $monitor("time=%t, reset=%b, out=%b", $time, reset, out);
endmodule

