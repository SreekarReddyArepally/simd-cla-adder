`timescale 1ns/1ps
// iverilog -g2005 -Wall -o tb_simd8_system.vvp cla4_gate.v dff.v simd8_gate.v simd8_system.v tb_simd8_system.v && vvp tb_simd8_system.vvp && gtkwave tb_simd8_system.vcd

module simd8_system (
    input        clk,
    input  [7:0] A, B,
    input        C0,
    input        SIMD_MODE,
    output [7:0] S,
    output       C4,
    output       COUT
);
    wire [7:0] a, b, s;
    wire       c0, sm, c4_w, co_w;

    // Input registers
    dff #(8) ra   (.clk(clk), .d(A),         .q(a));
    dff #(8) rb   (.clk(clk), .d(B),         .q(b));
    dff #(1) rc   (.clk(clk), .d(C0),        .q(c0));
    dff #(1) rsm  (.clk(clk), .d(SIMD_MODE), .q(sm));

    // Combinational SIMD 8-bit CLA core
    simd8_gate u_simd8 (
        .a         (a),
        .b         (b),
        .c0        (c0),
        .simd_mode (sm),
        .s         (s),
        .c4        (c4_w),
        .cout      (co_w)
    );

    // Output registers
    dff #(8) rs   (.clk(clk), .d(s),    .q(S));
    dff #(1) rc4  (.clk(clk), .d(c4_w), .q(C4));
    dff #(1) ro   (.clk(clk), .d(co_w), .q(COUT));
endmodule