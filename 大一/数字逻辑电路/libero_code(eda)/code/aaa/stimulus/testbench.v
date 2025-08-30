//////////////////////////////////////////////////////////////////////
// Created by Microsemi SmartDesign Sat Nov 25 23:01:50 2023
// Testbench Template
// This is a basic testbench that instantiates your design with basic 
// clock and reset pins connected.  If your design has special
// clock/reset or testbench driver requirements then you should 
// copy this file and modify it. 
//////////////////////////////////////////////////////////////////////

///////////////////////////////////////////////////////////////////////////////////////////////////
// Company: <Name>
//
// File: testbench.v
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
module testdecoder2x4;
    reg pa,pb,pen;
    wire [3:0] py;

decoder2x4 ul(pa,pb,pen,py);
    initial
        begin
            pa=0;pb=0;pen=0;
            #5 pen=1;
            #10 pa=1;
            #5 pb=1;
            #5 pa=0;
            #10 pb=0;
        end
initial
    $monitor("time=%t,a=%b,b=%b,en=%b,y=%b",$time,pa,pb,pen,py);
endmodule

