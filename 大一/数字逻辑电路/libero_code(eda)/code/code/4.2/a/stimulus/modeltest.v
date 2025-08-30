//////////////////////////////////////////////////////////////////////
// Created by Microsemi SmartDesign Fri Nov 24 20:14:14 2023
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

reg tA, tB, tC;
wire tY;

model u1(tA, tB, tC, tY);
initial
  begin
    tA=0;tB=0;tC=0;
    #5 tC=1;
    #10 tB=1;
    #15 tC=0;
    #20 tA=1;
    #25 tC=1;
    #30 tB=0;
    #35 tC=0;
end

initial
    $monitor("time=%t, A=%b, B=%b, C=%b, Y=%b", $time, tA, tB, tC, tY);

endmodule

