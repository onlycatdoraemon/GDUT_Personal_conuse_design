//////////////////////////////////////////////////////////////////////
// Created by Microsemi SmartDesign Fri Nov 24 20:03:11 2023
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

module modeltestt;

reg testA, testB, testC;
wire testY;

model41 u1(testA, testB, testC, testY);

initial
begin
    testA=0;testB=0;testC=0;
    #5 testC=1;
    #10 testB=1;
    #15 testC=0;
    #20 testA=1;
    #25 testC=1;
    #30 testB=0;
    #35 testC=0;
end

initial
    $monitor("time=%t, A=%b, B=%b, C=%b, Y=%b", $time, testA, testB, testC, testY);

endmodule