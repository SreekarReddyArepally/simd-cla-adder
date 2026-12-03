// fpga_simd8_hdmi_top.v - Top-level Boolean Board wrapper for Part II (SIMD 8-bit CLA)
// Student: Sreekar Reddy Arepally | Roll No: 2025102074
`timescale 1ns / 1ps

module fpga_simd8_hdmi_top #(
    parameter DIV_FAST = 50,
    parameter DIV_SLOW = 16000000,
    parameter DEB      = 1000000
) (
    input  wire        clk,
    input  wire [15:0] sw,
    input  wire [3:0]  btn,
    output wire [15:0] led,
    output wire [3:0]  d0_a,
    output wire [7:0]  d0_seg,
    output wire [3:0]  d1_a,
    output wire [7:0]  d1_seg,
    output wire [4:0]  pmod,
    output wire [2:0]  hdmi_tx_p,
    output wire [2:0]  hdmi_tx_n,
    output wire        hdmi_clk_p,
    output wire        hdmi_clk_n
);
    wire       clk_adder, slow, simd_btn_tog;
    wire [1:0] mode;
    board_ctrl #(.DIV_FAST(DIV_FAST), .DIV_SLOW(DIV_SLOW), .DEB(DEB)) u_ctrl (
        .clk(clk), .btn(btn[3:1]), .clk_adder(clk_adder),
        .mode(mode), .slow(slow), .toggle1(simd_btn_tog)
    );

    reg [1:0]  mode_s = 2'd0, mode_old = 2'd0;
    reg [17:0] idx = 18'd0;
    reg [1:0]  warm = 2'd0;
    reg [17:0] rom;

    // Directed test vectors: {simd_mode, cin, b[7:0], a[7:0]}
    always @* begin
        case (idx[3:0])
            4'd0:  rom = {1'b0, 1'b0, 8'h00, 8'hFF}; // 8-bit full propagate (cin=0)
            4'd1:  rom = {1'b0, 1'b1, 8'h00, 8'hFF}; // 8-bit carry ripple across nibble boundary
            4'd2:  rom = {1'b1, 1'b0, 8'h00, 8'hFF}; // SIMD=1: lower=0xFF, upper=0x00
            4'd3:  rom = {1'b1, 1'b1, 8'h00, 8'hFF}; // SIMD=1: c4=1 blocked from upper half
            4'd4:  rom = {1'b0, 1'b0, 8'h55, 8'hAA}; // alternating bits
            4'd5:  rom = {1'b0, 1'b1, 8'h55, 8'hAA}; // alternating bits + cin=1 -> 0x100
            4'd6:  rom = {1'b1, 1'b1, 8'h55, 8'hAA}; // SIMD=1: lower=0x10, upper=0x0F
            4'd7:  rom = {1'b0, 1'b1, 8'hFF, 8'hFF}; // 8-bit max: 255 + 255 + 1 = 511
            4'd8:  rom = {1'b1, 1'b1, 8'hFF, 8'hFF}; // SIMD=1 max: lower=0x1F, upper=0x1E
            4'd9:  rom = {1'b0, 1'b0, 8'h01, 8'hFE}; // worst-case carry chain
            4'd10: rom = {1'b1, 1'b0, 8'h01, 8'hFE}; // same inputs with carry gated
            4'd11: rom = {1'b0, 1'b0, 8'h3C, 8'hC3};
            4'd12: rom = {1'b1, 1'b1, 8'h3C, 8'hC3};
            4'd13: rom = {1'b0, 1'b0, 8'h00, 8'h00};
            default: rom = 18'd0;
        endcase
    end

    wire [17:0] auto_in = (mode_s == 2'd1) ? rom : idx;
    wire [17:0] man_in  = {simd_btn_tog, btn[0], sw[15:8], sw[7:0]};
    reg  [17:0] in      = 18'd0;
    reg         sync    = 1'b0;

    always @(posedge clk_adder) begin
        in   <= (mode_s == 2'd0) ? man_in : auto_in;
        sync <= (idx == 18'd0);
    end

    wire [7:0] a         = in[7:0];
    wire [7:0] b         = in[15:8];
    wire       cin       = in[16];
    wire       simd_mode = in[17];
    wire [7:0] sum;
    wire       c4, cout;

    // Instantiates your simd8_system without any changes
    simd8_system u_adder (
        .clk       (clk_adder),
        .A         (a),
        .B         (b),
        .C0        (cin),
        .SIMD_MODE (simd_mode),
        .S         (sum),
        .C4        (c4),
        .COUT      (cout)
    );

    // 2-cycle pipeline tracking for self-checking & display
    wire [4:0] exp_lo_0 = a[3:0] + b[3:0] + cin;
    wire       cin1_0   = exp_lo_0[4] & ~simd_mode;
    wire [4:0] exp_hi_0 = a[7:4] + b[7:4] + cin1_0;
    wire [9:0] exp_0    = {exp_hi_0[4], exp_lo_0[4], exp_hi_0[3:0], exp_lo_0[3:0]};

    reg [9:0] exp1 = 10'd0, exp2 = 10'd0;
    reg [7:0] a_d1 = 8'd0,  a_d2 = 8'd0;
    reg [7:0] b_d1 = 8'd0,  b_d2 = 8'd0;
    reg       cin_d1 = 1'b0,  cin_d2 = 1'b0;
    reg       simd_d1 = 1'b0, simd_d2 = 1'b0;
    reg       cin1_d1 = 1'b0;
    reg       err = 1'b0;

    always @(posedge clk_adder) begin
        mode_s   <= mode;
        mode_old <= mode_s;
        exp1     <= exp_0;
        exp2     <= exp1;
        a_d1     <= a;
        a_d2     <= a_d1;
        b_d1     <= b;
        b_d2     <= b_d1;
        cin_d1   <= cin;
        cin_d2   <= cin_d1;
        simd_d1  <= simd_mode;
        simd_d2  <= simd_d1;
        cin1_d1  <= cin1_0;

        if (mode_s != mode_old) begin
            idx  <= 18'd0;
            warm <= 2'd0;
            err  <= 1'b0;
        end else begin
            idx <= (mode_s == 2'd1) ? {14'd0, idx[3:0] + 4'd1} : idx + 18'd1;
            if (warm != 2'd3) warm <= warm + 2'd1;
            else if (mode_s != 2'd0 && {cout, c4, sum} != exp2) err <= 1'b1;
        end
    end

    hex_display2x4 u_disp (
        .clk       (clk),
        .rst       (1'b0),
        .left_val  ({a_d2, b_d2}),
        .right_val ({3'b000, cout, 3'b000, c4, sum}),
        .blank_l   (4'b0000),
        .blank_r   (4'b0000),
        .dp_l      (4'b0100),
        .dp_r      (4'b1100),
        .d0_a      (d0_a),
        .d0_seg    (d0_seg),
        .d1_a      (d1_a),
        .d1_seg    (d1_seg)
    );

    assign led  = {err, slow, mode == 2'd2, mode == 2'd1, simd_d2, cin_d2, cout, c4, sum};
    assign pmod = {cout, sum[7:4]};

    wire [23:0] v_rgb;
    wire        v_de, v_hs, v_vs, pix_clk;
    hdmi_roll_scope #(
        .PART     (2),
        .TITLE1   ("SREEKAR-2025102074-P3-II        "),
        .TITLE2S  ("SIMD 8-BIT ADDER   ROLLING VIEW "),
        .TITLE2F  ("SIMD 8-BIT ADDER   1 MHZ, STILL "),
        .ROLL_DIV (DIV_SLOW / 16)
    ) u_scope (
        .clk(clk), .clk_adder(clk_adder), .slow(slow),
        .sig({1'b0, err, sync, cout, c4, cin1_d1, simd_mode, cin, sum, b, a}),
        .pix(pix_clk), .rgb(v_rgb), .de(v_de), .hs(v_hs), .vs(v_vs)
    );

    hdmi_tx u_tx (
        .clk100(clk), .rgb(v_rgb), .de(v_de), .hs(v_hs), .vs(v_vs), .pix_clk(pix_clk),
        .tx_p(hdmi_tx_p), .tx_n(hdmi_tx_n), .clk_p(hdmi_clk_p), .clk_n(hdmi_clk_n)
    );
endmodule