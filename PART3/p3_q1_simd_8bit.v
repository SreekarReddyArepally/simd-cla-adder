// ============================================================================
// File        : p3_q1_simd_8bit.v
// Part / Q    : Part-III, Question 1
// Description : Behavioral Verilog HDL for 8-bit SIMD-Reconfigurable Adder
//               Uses two instances of cla_4bit (CLA0, CLA1) from p3_q1_cla_4bit.v
//               - SIMD_MODE = 0 : Single 8-bit CLA (cout_0 -> cin_1)
//               - SIMD_MODE = 1 : Dual independent 4-bit adders (cin_1 forced 0)
//               Includes both combinational (simd_8bit) and registered
//               synchronous pipeline (simd_8bit_reg) modules.
// Technology  : Behavioral RTL (Verilog-2001, synthesizable for FPGA)
// Course      : VLSI Design (Monsoon 2026), CVEST, IIIT Hyderabad
// Student     : Sreekar Reddy Arepally (Roll No: 2025102074)
// ============================================================================

`timescale 1ns / 1ps

// ----------------------------------------------------------------------------
// Module 1: Combinational 8-bit SIMD-Reconfigurable Adder
// ----------------------------------------------------------------------------
module simd_8bit (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin,        // Cin_0 for lower 4-bit block (CLA0)
    input  wire       simd_mode,  // 0 = 8-bit mode, 1 = Dual 4-bit SIMD mode
    output wire [7:0] sum,
    output wire       cout_low,   // Raw carry-out from CLA0 (useful in Dual 4-bit mode)
    output wire       cout        // Final carry-out from CLA1
);
    wire cin_upper;

    // Lower 4-bit CLA Instance (CLA0: bits [3:0])
    cla_4bit CLA0 (
        .a    (a[3:0]),
        .b    (b[3:0]),
        .cin  (cin),
        .sum  (sum[3:0]),
        .cout (cout_low)
    );

    // Carry-Gating Cell:
    // Mode 0 (8-bit)     : cin_upper = cout_low (carry propagates)
    // Mode 1 (Dual 4-bit): cin_upper = 1'b0     (inter-block carry clamped to 0)
    assign cin_upper = simd_mode ? 1'b0 : cout_low;

    // Upper 4-bit CLA Instance (CLA1: bits [7:4])
    cla_4bit CLA1 (
        .a    (a[7:4]),
        .b    (b[7:4]),
        .cin  (cin_upper),
        .sum  (sum[7:4]),
        .cout (cout)
    );
endmodule

// ----------------------------------------------------------------------------
// Module 2: Synchronous Registered 8-bit SIMD-Reconfigurable Adder
// ----------------------------------------------------------------------------
module simd_8bit_reg (
    input  wire       clk,
    input  wire       rst,
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin,
    input  wire       simd_mode,
    output reg  [7:0] sum,
    output reg        cout_low,
    output reg        cout
);
    reg [7:0] a_reg;
    reg [7:0] b_reg;
    reg       cin_reg;
    reg       simd_mode_reg;

    wire [7:0] sum_comb;
    wire       cout_low_comb;
    wire       cout_comb;

    // Input Register Stage
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            a_reg         <= 8'h00;
            b_reg         <= 8'h00;
            cin_reg       <= 1'b0;
            simd_mode_reg <= 1'b0;
        end else begin
            a_reg         <= a;
            b_reg         <= b;
            cin_reg       <= cin;
            simd_mode_reg <= simd_mode;
        end
    end

    // Combinational SIMD 8-bit Adder Core
    simd_8bit u_simd_core (
        .a         (a_reg),
        .b         (b_reg),
        .cin       (cin_reg),
        .simd_mode (simd_mode_reg),
        .sum       (sum_comb),
        .cout_low  (cout_low_comb),
        .cout      (cout_comb)
    );

    // Output Register Stage
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum      <= 8'h00;
            cout_low <= 1'b0;
            cout     <= 1'b0;
        end else begin
            sum      <= sum_comb;
            cout_low <= cout_low_comb;
            cout     <= cout_comb;
        end
    end
endmodule
