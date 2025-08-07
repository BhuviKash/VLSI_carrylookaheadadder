`timescale 1ns / 1ps

`include "carry_adder.v"

module carry_addertb;

  reg clk;
  reg [4:1] x, y;
  reg cin;

  wire [4:1] z;
  wire cout;

  // Internal wires for bitwise signals
  wire [3:0] x_bits, y_bits, z_bits;

  carry_adder carry_adder_instance(
    .x1(x_bits[0]),
    .x2(x_bits[1]),
    .x3(x_bits[2]),
    .x4(x_bits[3]),
    .y1(y_bits[0]),
    .y2(y_bits[1]),
    .y3(y_bits[2]),
    .y4(y_bits[3]),
    .cin(cin),
    .z1(z_bits[0]),
    .z2(z_bits[1]),
    .z3(z_bits[2]),
    .z4(z_bits[3]),
    .cout(cout)
  );

  initial begin
    $dumpfile("test.vcd");
    $dumpvars(0, carry_addertb);

    // Clock-driven test cases
    #5 clk = 0; #5 clk = 1; x = 4'b0000; y = 4'b0000; cin = 0;
    #5 clk = 0; #5 clk = 1; x = 4'b0000; y = 4'b0000; cin = 1;
    #5 clk = 0; #5 clk = 1; x = 4'b0000; y = 4'b0001; cin = 0;
    #5 clk = 0; #5 clk = 1; x = 4'b0000; y = 4'b0001; cin = 1;
    #5 clk = 0; #5 clk = 1; x = 4'b0000; y = 4'b0010; cin = 0;
    #5 clk = 0; #5 clk = 1; x = 4'b0000; y = 4'b0010; cin = 1;
    #5 clk = 0; #5 clk = 1; x = 4'b0000; y = 4'b0011; cin = 0;
    #5 clk = 0; #5 clk = 1; x = 4'b0000; y = 4'b0011; cin = 1;
    #5 clk = 0; #5 clk = 1; x = 4'b0000; y = 4'b0100; cin = 0;
    #5 clk = 0; #5 clk = 1; x = 4'b0000; y = 4'b0100; cin = 1;
    #5 clk = 0; #5 clk = 1; x = 4'b0000; y = 4'b0101; cin = 0;
    #5 clk = 0; #5 clk = 1; x = 4'b0000; y = 4'b0101; cin = 1;
    #5 clk = 0; #5 clk = 1; x = 4'b0000; y = 4'b0110; cin = 0;
    #5 clk = 0; #5 clk = 1; x = 4'b0000; y = 4'b0110; cin = 1;
    #5 clk = 0; #5 clk = 1; x = 4'b0000; y = 4'b0111; cin = 0;
    #5 clk = 0; #5 clk = 1; x = 4'b0000; y = 4'b0111; cin = 1;
  end

  assign x_bits = x[4:1];
  assign y_bits = y[4:1];
  assign z = z_bits;

  initial 
    $monitor("clk=%d x=%b y=%b cin=%b z=%b cout=%b", clk, x, y, cin, z, cout);

endmodule
