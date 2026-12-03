// ============================================================================
// File        : p3_q1_tb_cla_4bit.v
// Part / Q    : Part-III, Question 1
// Description : Exhaustive Self-Checking Testbench for 4-bit CLA Adder
//               1) Exhaustive verification of all 512 input combinations on
//                  combinational cla_4bit (A[3:0] x B[3:0] x Cin)
//               2) Synchronous pipeline verification on cla_4bit_reg including
//                  worst-case critical path transition (A=1111, B=0000, Cin: 0->1)
//               Generates VCD waveform file "p3_q1_cla_4bit.vcd".
// Course      : VLSI Design (Monsoon 2026), CVEST, IIIT Hyderabad
// Student     : Sreekar Reddy Arepally (Roll No: 2025102074)
// ============================================================================

`timescale 1ns / 1ps

module p3_q1_tb_cla_4bit;
    // Combinational DUT signals
    reg  [3:0] a;
    reg  [3:0] b;
    reg        cin;
    wire [3:0] sum_comb;
    wire       cout_comb;

    // Registered DUT signals
    reg        clk;
    reg        rst;
    wire [3:0] sum_reg;
    wire       cout_reg;

    // Verification counters
    integer i, j, k;
    integer errors;
    reg [4:0] expected;

    // Instantiate Combinational 4-bit CLA
    cla_4bit dut_comb (
        .a    (a),
        .b    (b),
        .cin  (cin),
        .sum  (sum_comb),
        .cout (cout_comb)
    );

    // Instantiate Synchronous Registered 4-bit CLA (Fig. 1(i))
    cla_4bit_reg dut_reg (
        .clk  (clk),
        .rst  (rst),
        .a    (a),
        .b    (b),
        .cin  (cin),
        .sum  (sum_reg),
        .cout (cout_reg)
    );

    // 100 MHz Clock (Period = 10ns)
    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("p3_q1_cla_4bit.vcd");
        $dumpvars(0, p3_q1_tb_cla_4bit);

        errors = 0;
        a      = 4'b0000;
        b      = 4'b0000;
        cin    = 1'b0;
        rst    = 1'b1;

        #12;
        rst = 1'b0;

        // --------------------------------------------------------------------
        // Test Phase 1: Exhaustive 512-Vector Verification (Combinational CLA)
        // --------------------------------------------------------------------
        $display("[Phase 1] Running exhaustive 512-vector test on cla_4bit...");
        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                for (k = 0; k < 2; k = k + 1) begin
                    a   = i[3:0];
                    b   = j[3:0];
                    cin = k[0];
                    #5;
                    expected = i + j + k;
                    if ({cout_comb, sum_comb} !== expected) begin
                        $display("  [FAIL] Comb mismatch: a=%b b=%b cin=%b -> got {%b,%b}, expected %b",
                                 a, b, cin, cout_comb, sum_comb, expected);
                        errors = errors + 1;
                    end
                end
            end
        end

        // --------------------------------------------------------------------
        // Test Phase 2: Directed Critical Path & Pipeline Verification (Registered)
        // --------------------------------------------------------------------
        $display("[Phase 2] Verifying registered pipeline (cla_4bit_reg)...");

        // Vector 1: A = 1111, B = 0000, Cin = 0 -> Sum = 1111, Cout = 0
        @(negedge clk);
        a = 4'b1111; b = 4'b0000; cin = 1'b0;
        @(posedge clk); // Input DFF captures inputs
        @(posedge clk); // Output DFF captures result
        #1;
        if ({cout_reg, sum_reg} !== 5'b01111) begin
            $display("  [FAIL] Reg Vector 1: got {%b,%b}, expected 01111", cout_reg, sum_reg);
            errors = errors + 1;
        end

        // Vector 2: Worst-case critical path transition (Cin: 0 -> 1 with A=1111, B=0000)
        // Output must transition from 0_1111 to 1_0000
        @(negedge clk);
        a = 4'b1111; b = 4'b0000; cin = 1'b1;
        @(posedge clk); // Input DFF captures Cin=1
        @(posedge clk); // Output DFF captures Cout=1, Sum=0000
        #1;
        if ({cout_reg, sum_reg} !== 5'b10000) begin
            $display("  [FAIL] Reg Vector 2 (Critical Path): got {%b,%b}, expected 10000", cout_reg, sum_reg);
            errors = errors + 1;
        end

        // Vector 3: Max overflow A = 1111, B = 1111, Cin = 1 -> 1_1111 (31)
        @(negedge clk);
        a = 4'b1111; b = 4'b1111; cin = 1'b1;
        @(posedge clk);
        @(posedge clk);
        #1;
        if ({cout_reg, sum_reg} !== 5'b11111) begin
            $display("  [FAIL] Reg Vector 3 (Max Overflow): got {%b,%b}, expected 11111", cout_reg, sum_reg);
            errors = errors + 1;
        end

        // Vector 4: Mixed carry generation A = 1010, B = 0111, Cin = 0 -> 1_0001 (17)
        @(negedge clk);
        a = 4'b1010; b = 4'b0111; cin = 1'b0;
        @(posedge clk);
        @(posedge clk);
        #1;
        if ({cout_reg, sum_reg} !== 5'b10001) begin
            $display("  [FAIL] Reg Vector 4: got {%b,%b}, expected 10001", cout_reg, sum_reg);
            errors = errors + 1;
        end

        #20;
        if (errors == 0)
            $display("[PASS] All 512 exhaustive + registered pipeline vectors passed with 0 errors!");
        else
            $display("[FAIL] Total errors detected: %0d", errors);

        $finish;
    end
endmodule
