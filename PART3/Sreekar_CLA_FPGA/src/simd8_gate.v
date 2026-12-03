`timescale 1ns/1ps
// iverilog -g2005 -Wall -o tb_simd8_system.vvp cla4_gate.v dff.v simd8_gate.v simd8_system.v tb_simd8_system.v && vvp tb_simd8_system.vvp && gtkwave tb_simd8_system.vcd

module simd8_gate (
    input  [7:0] a, b,
    input        c0,
    input        simd_mode,
    output [7:0] s,
    output       c4,
    output       cout
);
    wire c4_b, c4_gated;

    // Gate-level carry-gating cell: c4_gated = c4 & ~simd_mode
    assign c4_b     = ~c4;                  // INV
    assign c4_gated = ~(c4_b | simd_mode);  // NOR2

    // Lower 4-bit slice (bits 3:0)
    cla4_gate u_cla0 (
        .a    (a[3:0]),
        .b    (b[3:0]),
        .c0   (c0),
        .s    (s[3:0]),
        .cout (c4)
    );

    // Upper 4-bit slice (bits 7:4)
    cla4_gate u_cla1 (
        .a    (a[7:4]),
        .b    (b[7:4]),
        .c0   (c4_gated),
        .s    (s[7:4]),
        .cout (cout)
    );
endmodule