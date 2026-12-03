
`timescale 1ns/1ps
// iverilog -g2005 -Wall -o tb_cla4.vvp cla4_gate.v dff.v cla4_system.v tb_cla4.v && vvp tb_cla4.vvp && gtkwave tb_cla4.vcd

module cla4_gate (
    input  [3:0] a, b,
    input        c0,
    output [3:0] s,
    output       cout
);
    wire [3:0] gb, tb, p, pb;
    wire c1b, c2, c3;
    genvar i;
    generate for (i = 0; i < 4; i = i + 1) begin : pg
        assign gb[i] = ~(a[i] & b[i]);                 // NAND2
        assign tb[i] = ~(a[i] | b[i]);                 // NOR2
        assign p[i]  = ~((a[i] & b[i]) | tb[i]);       // AOI21  -> a ^ b
        assign pb[i] = ~((a[i] | b[i]) & gb[i]);       // OAI21  -> ~(a ^ b)
    end endgenerate
    assign c1b  = ~((a[0] & b[0]) | (c0 & (a[0] | b[0])));          // mirror ~MAJ
    assign c2   = ~(gb[1] & (tb[1] | c1b));                          // OAI21
    assign c3   = ~(gb[2] & (tb[2] | (gb[1] & (tb[1] | c1b))));      // OAICC
    assign cout = ~(gb[3] & (tb[3] | (gb[2] & (tb[2] | (gb[1] & (tb[1] | c1b)))))); // OAIC4
    // sum mux:  s = p ? u : ~u   (u = c0, c1b, c2, c3 ; select p or pb)
    assign s[0] = pb[0] ?  c0  : ~c0;     // = p0 ^ c0
    assign s[1] = p[1]  ?  c1b : ~c1b;    // = p1 ^ c1
    assign s[2] = pb[2] ?  c2  : ~c2;     // = p2 ^ c2
    assign s[3] = pb[3] ?  c3  : ~c3;     // = p3 ^ c3
endmodule
