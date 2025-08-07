`timescale 1ns / 1ps

module pg( a,b,p,g,l);
  
  input a;
  input b;
  output p;
  output g;
  output l;

  nor nor1(p,a,b);
  nand nand1(g,a,b);
  xor xor1(l,a,b);

endmodule
