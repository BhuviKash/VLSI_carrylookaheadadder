`timescale 1ns / 1ps

`include "flipflop.v"

module flipfloptb;

  reg d;
  reg clk;
	
  wire Q1;
  wire Qbar1;
  wire Q2;
  wire Qbar2;

  flipflopi d0 (
    .d(d),
    .clk(clk),
    .Q(Q1),
    .Qbar(Qbar1)
  );

  flipflopo d1 (
    .d(d),
    .clk(clk),
    .Q(Q2),
    .Qbar(Qbar2)
  );
  
  initial begin 
    $dumpfile("flipflop.vcd");
    $dumpvars(0,flipfloptb);
    clk=0;
    d=0;

    #10 clk  =~clk;
        d=1;
    #10 clk  =~clk;
    #10 clk  =~clk;
        d=0;
    #10 clk  =~clk;
    #10 clk  =~clk;
        d=1;
    #10 clk  =~clk;
    #10 clk  =~clk;
        d=1;
    #10 clk  =~clk;
        d=0;
    #10 clk  =~clk;
        d=1;
    #10 clk  =~clk;
    #10 clk  =~clk;
    #10 clk  =~clk;
    #10 clk  =~clk;

  end 
  
  initial 
		$monitor("d=%d clk=%d Q1=%d Qbar1=%d Q2=%d Qbar2=%d",d,clk,Q1,Qbar1,Q2,Qbar2);
endmodule
