// iverilog -g2005 -Wall -o tb_dff.vvp dff.v tb_dff.v && vvp tb_dff.vvp && gtkwave tb_dff.vcd
`timescale 1ns/1ps

module dff #(parameter W = 1) (
    input              clk,
    input      [W-1:0] d,
    output reg [W-1:0] q
);
    always @(posedge clk) q <= d;
endmodule
