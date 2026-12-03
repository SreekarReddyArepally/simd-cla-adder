// ============================================================================
// File        : p3_q1_tb_simd_8bit.v
// Part / Q    : Part-III, Question 1
// Description : Comprehensive Self-Checking Testbench for 8-bit SIMD Adder
//               Verifies both operating modes:
//               - SIMD_MODE = 0 : Unified 8-bit CLA (carry propagates CLA0 -> CLA1)
//               - SIMD_MODE = 1 : Dual independent 4-bit adders (inter-block carry
//                                 is gated to 0 so lower overflow does not affect upper)
//               Includes directed corner cases + 1000 pseudo-random vectors for
//               both combinational (simd_8bit) and registered (simd_8bit_reg) DUTs.
//               Generates VCD waveform file "p3_q1_simd_8bit.vcd".
// Course      : VLSI Design (Monsoon 2026), CVEST, IIIT Hyderabad
// Student     : Sreekar Reddy Arepally (Roll No: 2025102074)
// ============================================================================

`timescale 1ns / 1ps

module p3_q1_tb_simd_8bit;
    reg  [7:0] a;
    reg  [7:0] b;
    reg        cin;
    reg        simd_mode;

    // Combinational outputs
    wire [7:0] sum_comb;
    wire       cout_low_comb;
    wire       cout_comb;

    // Registered outputs
    reg        clk;
    reg        rst;
    wire [7:0] sum_reg;
    wire       cout_low_reg;
    wire       cout_reg;

    integer idx;
    integer errors;
    reg [8:0] exp_8bit;
    reg [4:0] exp_low4, exp_high4;

    // Combinational DUT
    simd_8bit dut_comb (
        .a         (a),
        .b         (b),
        .cin       (cin),
        .simd_mode (simd_mode),
        .sum       (sum_comb),
        .cout_low  (cout_low_comb),
        .cout      (cout_comb)
    );

    // Registered DUT
    simd_8bit_reg dut_reg (
        .clk       (clk),
        .rst       (rst),
        .a         (a),
        .b         (b),
        .cin       (cin),
        .simd_mode (simd_mode),
        .sum       (sum_reg),
        .cout_low  (cout_low_reg),
        .cout      (cout_reg)
    );

    // 100 MHz Clock
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // Task to test a vector on combinational DUT
    task check_comb;
        input [7:0] t_a;
        input [7:0] t_b;
        input       t_cin;
        input       t_mode;
        begin
            a         = t_a;
            b         = t_b;
            cin       = t_cin;
            simd_mode = t_mode;
            #5;
            if (t_mode == 1'b0) begin
                // 8-bit Mode: single 8-bit addition with Cin
                exp_8bit = t_a + t_b + t_cin;
                if ({cout_comb, sum_comb} !== exp_8bit) begin
                    $display("  [FAIL][Mode 0] a=%h b=%h cin=%b -> got {%b,%h}, expected %h",
                             t_a, t_b, t_cin, cout_comb, sum_comb, exp_8bit);
                    errors = errors + 1;
                end
            end else begin
                // Dual 4-bit Mode: lower nibble uses cin, upper nibble gets cin=0
                exp_low4  = t_a[3:0] + t_b[3:0] + t_cin;
                exp_high4 = t_a[7:4] + t_b[7:4];
                if ({cout_low_comb, sum_comb[3:0]} !== exp_low4 ||
                    {cout_comb,     sum_comb[7:4]} !== exp_high4) begin
                    $display("  [FAIL][Mode 1] a=%h b=%h cin=%b -> low={%b,%h}(exp %h) high={%b,%h}(exp %h)",
                             t_a, t_b, t_cin,
                             cout_low_comb, sum_comb[3:0], exp_low4,
                             cout_comb,     sum_comb[7:4], exp_high4);
                    errors = errors + 1;
                end
            end
        end
    endtask

    initial begin
        $dumpfile("p3_q1_simd_8bit.vcd");
        $dumpvars(0, p3_q1_tb_simd_8bit);

        errors    = 0;
        a         = 8'h00;
        b         = 8'h00;
        cin       = 1'b0;
        simd_mode = 1'b0;
        rst       = 1'b1;
        #12;
        rst       = 1'b0;

        // --------------------------------------------------------------------
        // Phase 1: Directed Test Scenarios (Both Modes)
        // --------------------------------------------------------------------
        $display("[Phase 1] Running directed corner cases for Mode 0 & Mode 1...");

        // Scenario 1 (Mode 0): Worst-case full 8-bit carry chain (0xFF + 0x00 + Cin=0/1)
        check_comb(8'hFF, 8'h00, 1'b0, 1'b0); // 0_FF
        check_comb(8'hFF, 8'h00, 1'b1, 1'b0); // 1_00 (carry ripples/lookahead across nibble!)

        // Scenario 2 (Mode 1): Carry-gating isolation proof (same nibbles, lower overflows)
        // Lower: F + 1 + 0 = 1_0 (cout_low = 1)
        // Upper: 2 + 1     = 0_3 (MUST NOT receive cout_low!)
        check_comb(8'h2F, 8'h11, 1'b0, 1'b1);
        check_comb(8'h2F, 8'h11, 1'b0, 1'b0); // Same vector in Mode 0 -> upper becomes 4!

        // Scenario 3: Both nibbles saturate simultaneously
        check_comb(8'hFF, 8'hFF, 1'b1, 1'b0); // Mode 0 -> 1_FF
        check_comb(8'hFF, 8'hFF, 1'b1, 1'b1); // Mode 1 -> low=1_F, high=1_E

        // --------------------------------------------------------------------
        // Phase 2: 1000 Pseudo-Random Vectors Across Mode 0 and Mode 1
        // --------------------------------------------------------------------
        $display("[Phase 2] Running 1000 randomized vectors (500 Mode 0 + 500 Mode 1)...");
        for (idx = 0; idx < 1000; idx = idx + 1) begin
            check_comb($random, $random, idx[0], (idx >= 500));
        end

        // --------------------------------------------------------------------
        // Phase 3: Registered Pipeline Check (simd_8bit_reg)
        // --------------------------------------------------------------------
        $display("[Phase 3] Verifying registered pipeline (simd_8bit_reg)...");

        // Mode 0 critical vector: 0xFF + 0x00 + 1 -> Cout=1, Sum=0x00
        @(negedge clk);
        a = 8'hFF; b = 8'h00; cin = 1'b1; simd_mode = 1'b0;
        @(posedge clk);
        @(posedge clk);
        #1;
        if ({cout_reg, sum_reg} !== 9'h100) begin
            $display("  [FAIL] Reg Mode 0: got {%b,%h}, expected 1_00", cout_reg, sum_reg);
            errors = errors + 1;
        end

        // Mode 1 carry-gating vector: 0x2F + 0x11 + 0 -> low=0 (cout_low=1), high=3 (cout=0)
        @(negedge clk);
        a = 8'h2F; b = 8'h11; cin = 1'b0; simd_mode = 1'b1;
        @(posedge clk);
        @(posedge clk);
        #1;
        if (sum_reg !== 8'h30 || cout_low_reg !== 1'b1 || cout_reg !== 1'b0) begin
            $display("  [FAIL] Reg Mode 1: got sum=%h cout_low=%b cout=%b, expected 30,1,0",
                     sum_reg, cout_low_reg, cout_reg);
            errors = errors + 1;
        end

        #20;
        if (errors == 0)
            $display("[PASS] All directed, 1000 random, and registered SIMD vectors passed with 0 errors!");
        else
            $display("[FAIL] Total errors detected: %0d", errors);

        $finish;
    end
endmodule
