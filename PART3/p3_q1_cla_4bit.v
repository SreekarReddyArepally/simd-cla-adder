// ============================================================================
// File        : p3_q1_cla_4bit.v
// Part / Q    : Part-III, Question 1
// Description : Behavioral Verilog HDL for 4-bit Carry Lookahead Adder (CLA)
//               1) cla_4bit     : Combinational 4-bit CLA core (used standalone
//                                 and instantiated by Part-II 8-bit SIMD Adder)
//               2) cla_4bit_reg : Synchronous registered 4-bit CLA matching
//                                 Part-I Fig. 1(i) (Input DFFs -> CLA -> Output DFFs)
// Technology  : Behavioral RTL (Verilog-2001, synthesizable for FPGA)
// Course      : VLSI Design (Monsoon 2026), CVEST, IIIT Hyderabad
// Student     : Sreekar Reddy Arepally (Roll No: 2025102074)
// ============================================================================

`timescale 1ns / 1ps

// ----------------------------------------------------------------------------
// Module 1: Combinational 4-bit Carry Lookahead Adder Core
// ----------------------------------------------------------------------------
module cla_4bit (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output reg  [3:0] sum,
    output reg        cout
);
    reg [3:0] p;
    reg [3:0] g;
    reg [4:0] c;

    always @(*) begin
        // Bit-level Propagate (Pi = Ai XOR Bi) and Generate (Gi = Ai AND Bi)
        p = a ^ b;
        g = a & b;

        // Parallel Carry Lookahead Equations (O(1) evaluation from c[0])
        c[0] = cin;
        c[1] = g[0] | (p[0] & c[0]);
        c[2] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & c[0]);
        c[3] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & c[0]);
        c[4] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0])
                    | (p[3] & p[2] & p[1] & p[0] & c[0]);

        // Sum bits (Si = Pi XOR Ci) and Final Carry Out
        sum  = p ^ c[3:0];
        cout = c[4];
    end
endmodule

// ----------------------------------------------------------------------------
// Module 2: Synchronous Registered 4-bit CLA Adder (Matches Part-I Fig. 1(i))
//           Inputs registered on posedge clk -> CLA core -> Outputs registered
// ----------------------------------------------------------------------------
module cla_4bit_reg (
    input  wire       clk,
    input  wire       rst,
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output reg  [3:0] sum,
    output reg        cout
);
    // Input DFF stage registers
    reg [3:0] a_reg;
    reg [3:0] b_reg;
    reg       cin_reg;

    // Combinational CLA core outputs
    wire [3:0] sum_comb;
    wire       cout_comb;

    // Input Flip-Flops (9 bits total: a[3:0], b[3:0], cin)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            a_reg   <= 4'b0000;
            b_reg   <= 4'b0000;
            cin_reg <= 1'b0;
        end else begin
            a_reg   <= a;
            b_reg   <= b;
            cin_reg <= cin;
        end
    end

    // Combinational 4-bit CLA Core
    cla_4bit u_cla_core (
        .a    (a_reg),
        .b    (b_reg),
        .cin  (cin_reg),
        .sum  (sum_comb),
        .cout (cout_comb)
    );

    // Output Flip-Flops (5 bits total: sum[3:0], cout)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum  <= 4'b0000;
            cout <= 1'b0;
        end else begin
            sum  <= sum_comb;
            cout <= cout_comb;
        end
    end
endmodule
