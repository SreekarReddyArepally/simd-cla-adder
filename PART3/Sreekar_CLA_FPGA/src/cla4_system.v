
`timescale 1ns/1ps
// iverilog -g2005 -Wall -o tb_cla4_system.vvp cla4_gate.v dff.v cla4_system.v tb_cla4_system.v && vvp tb_cla4_system.vvp && gtkwave tb_cla4_system.vcd
module cla4_system (
    input        clk,
    input  [3:0] A, B,
    input        C0,
    output [3:0] S,
    output       COUT
);
    wire [3:0] a, b, s;
    wire       c0, co;
    dff #(4) ra (.clk(clk), .d(A),  .q(a));
    dff #(4) rb (.clk(clk), .d(B),  .q(b));
    dff #(1) rc (.clk(clk), .d(C0), .q(c0));
    cla4_gate u_cla (.a(a), .b(b), .c0(c0), .s(s), .cout(co));
    dff #(4) rs (.clk(clk), .d(s),  .q(S));
    dff #(1) ro (.clk(clk), .d(co), .q(COUT));
endmodule
