//////////////////////////////////////////////////////////////////////
// Created by Microsemi SmartDesign Wed Dec 27 10:06:29 2023
// Testbench Template
// This is a basic testbench that instantiates your design with basic 
// clock and reset pins connected.  If your design has special
// clock/reset or testbench driver requirements then you should 
// copy this file and modify it. 
//////////////////////////////////////////////////////////////////////

///////////////////////////////////////////////////////////////////////////////////////////////////
// Company: <Name>
//
// File: HC00.v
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

`timescale 1ns/100ps

module HC00;

parameter SYSCLK_PERIOD = 100;// 10MHZ

reg SYSCLK;
reg NSYSRESET;

initial
begin
    SYSCLK = 1'b0;
    NSYSRESET = 1'b0;
end

//////////////////////////////////////////////////////////////////////
// Reset Pulse
//////////////////////////////////////////////////////////////////////
initial
begin
    #(SYSCLK_PERIOD * 10 )
        NSYSRESET = 1'b1;
end


//////////////////////////////////////////////////////////////////////
// Clock Driver
//////////////////////////////////////////////////////////////////////
always @(SYSCLK)
    #(SYSCLK_PERIOD / 2.0) SYSCLK <= !SYSCLK;


//////////////////////////////////////////////////////////////////////
// Instantiate Unit Under Test:  HC00
//////////////////////////////////////////////////////////////////////
HC00 HC00_0 (
    // Inputs
    .A1({1{1'b0}}),
    .A2({1{1'b0}}),
    .A3({1{1'b0}}),
    .A4({1{1'b0}}),
    .B1({1{1'b0}}),
    .B2({1{1'b0}}),
    .B3({1{1'b0}}),
    .B4({1{1'b0}}),

    // Outputs
    .Y1( ),
    .Y2( ),
    .Y3( ),
    .Y4( )

    // Inouts

);

endmodule

