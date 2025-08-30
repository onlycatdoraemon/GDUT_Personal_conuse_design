//////////////////////////////////////////////////////////////////////
// Created by Microsemi SmartDesign Sat Nov 25 10:44:02 2023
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
reg reset, clk, ina;
wire [1:0] out;
parameter DELY = 20;
always #(DELY/2) clk = ~clk;
model u1( clk, reset, ina, out );

initial
begin
 clk = 0;reset = 1;ina = 1;
 #(DELY * 2) reset = 0;
 #DELY reset = 1;
 #(DELY * 20) $finish;
end

initial
begin
 ina = 1;
 #(DELY*5) ina = 0;
 #(DELY*5)
 repeat(10) #DELY ina = $random;
end

initial
 $monitor("time=%t, reset=%b, ina=%b, out=%b", $time, reset, ina, out);

endmodule

