`timescale 1ns / 1ps

`include "carry_adder.v"
`include "flipflop.v"

module toplevel(clk, x, y, cin, cout, z);

  input clk;
  input [4:1] x;
  input [4:1] y;
  input cin;

  output cout;
  output [4:1] z;

  wire [3:0] x_reg, y_reg, sum_reg;
  wire carry_in_reg, carry_out_reg;

  flipflopi flipflop_cin(
    .d(cin),
    .clk(clk),
    .Q(carry_in_reg)
  );

  genvar i;
  generate
    for (i = 1; i <= 4; i = i + 1) begin : input_flipflops
      flipflopi flipflop_x(
        .d(x[i]),
        .clk(clk),
        .Q(x_reg[i - 1])
      );

      flipflopi flipflop_y(
        .d(y[i]),
        .clk(clk),
        .Q(y_reg[i - 1])
      );
    end
  endgenerate

  carry_adder carry_adder_instance(
    .x1(x_reg[0]),
    .x2(x_reg[1]),
    .x3(x_reg[2]),
    .x4(x_reg[3]),
    .y1(y_reg[0]),
    .y2(y_reg[1]),
    .y3(y_reg[2]),
    .y4(y_reg[3]),
    .cin(carry_in_reg),
    .z1(sum_reg[0]),
    .z2(sum_reg[1]),
    .z3(sum_reg[2]),
    .z4(sum_reg[3]),
    .cout(carry_out_reg)
  );

  generate
    for (i = 1; i <= 4; i = i + 1) begin : output_flipflops
      flipflopo flipflop_z(
        .d(sum_reg[i - 1]),
        .clk(clk),
        .Q(z[i])
      );
    end
  endgenerate

  flipflopo flipflop_cout(
    .d(carry_out_reg),
    .clk(clk),
    .Q(cout)
  );

endmodule
