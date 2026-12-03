// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Wed Dec  2 21:56:13 2026
// Host        : Sreekar running 64-bit major release  (build 9200)
// Command     : write_verilog -force {c:/Users/rrare/Desktop/Sreekar Reddy/IIIT Hyd/Second Year/Semester-3/VLSI
//               Design/Project/PLOTS/FPGA/simd8_system_synth.v}
// Design      : simd8_system
// Purpose     : This is a Verilog netlist of the current design or from a specific cell of the design. The output is an
//               IEEE 1364-2001 compliant Verilog HDL file that contains netlist information obtained from the input
//               design files.
// Device      : xc7s50csga324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module dff
   (D,
    co_w,
    c4_w,
    Q,
    c0,
    \q_reg[7]_0 ,
    CLK,
    sm);
  output [7:0]D;
  output co_w;
  output c4_w;
  input [7:0]Q;
  input c0;
  input [7:0]\q_reg[7]_0 ;
  input CLK;
  input sm;

  wire \<const0> ;
  wire \<const1> ;
  wire CLK;
  wire [7:0]D;
  wire [7:0]Q;
  wire [7:0]a;
  wire c0;
  wire c4_w;
  wire co_w;
  wire [7:0]\q_reg[7]_0 ;
  wire sm;
  wire \u_simd8/c4_gated__0 ;
  wire \u_simd8/u_cla0/c32__1 ;
  wire \u_simd8/u_cla1/c32__1 ;

  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  LUT3 #(
    .INIT(8'h96)) 
    \q[0]_i_1 
       (.I0(a[0]),
        .I1(Q[0]),
        .I2(c0),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hE888EEE8)) 
    \q[0]_i_1__0 
       (.I0(a[7]),
        .I1(Q[7]),
        .I2(a[6]),
        .I3(Q[6]),
        .I4(\u_simd8/u_cla1/c32__1 ),
        .O(co_w));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hE888EEE8)) 
    \q[0]_i_1__1 
       (.I0(a[3]),
        .I1(Q[3]),
        .I2(a[2]),
        .I3(Q[2]),
        .I4(\u_simd8/u_cla0/c32__1 ),
        .O(c4_w));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h99969666)) 
    \q[1]_i_1 
       (.I0(a[1]),
        .I1(Q[1]),
        .I2(c0),
        .I3(Q[0]),
        .I4(a[0]),
        .O(D[1]));
  LUT3 #(
    .INIT(8'h69)) 
    \q[2]_i_1 
       (.I0(a[2]),
        .I1(Q[2]),
        .I2(\u_simd8/u_cla0/c32__1 ),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h99696966)) 
    \q[3]_i_1 
       (.I0(a[3]),
        .I1(Q[3]),
        .I2(\u_simd8/u_cla0/c32__1 ),
        .I3(Q[2]),
        .I4(a[2]),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h001717FF)) 
    \q[3]_i_2 
       (.I0(a[0]),
        .I1(Q[0]),
        .I2(c0),
        .I3(Q[1]),
        .I4(a[1]),
        .O(\u_simd8/u_cla0/c32__1 ));
  LUT3 #(
    .INIT(8'h96)) 
    \q[4]_i_1 
       (.I0(a[4]),
        .I1(Q[4]),
        .I2(\u_simd8/c4_gated__0 ),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h99969666)) 
    \q[5]_i_1 
       (.I0(a[5]),
        .I1(Q[5]),
        .I2(\u_simd8/c4_gated__0 ),
        .I3(Q[4]),
        .I4(a[4]),
        .O(D[5]));
  LUT6 #(
    .INIT(64'h00000000FFD4D400)) 
    \q[5]_i_2 
       (.I0(\u_simd8/u_cla0/c32__1 ),
        .I1(Q[2]),
        .I2(a[2]),
        .I3(Q[3]),
        .I4(a[3]),
        .I5(sm),
        .O(\u_simd8/c4_gated__0 ));
  LUT3 #(
    .INIT(8'h69)) 
    \q[6]_i_1 
       (.I0(a[6]),
        .I1(Q[6]),
        .I2(\u_simd8/u_cla1/c32__1 ),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h99696966)) 
    \q[7]_i_1 
       (.I0(a[7]),
        .I1(Q[7]),
        .I2(\u_simd8/u_cla1/c32__1 ),
        .I3(Q[6]),
        .I4(a[6]),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h001717FF)) 
    \q[7]_i_2 
       (.I0(a[4]),
        .I1(Q[4]),
        .I2(\u_simd8/c4_gated__0 ),
        .I3(Q[5]),
        .I4(a[5]),
        .O(\u_simd8/u_cla1/c32__1 ));
  FDRE \q_reg[0] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(\q_reg[7]_0 [0]),
        .Q(a[0]),
        .R(\<const0> ));
  FDRE \q_reg[1] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(\q_reg[7]_0 [1]),
        .Q(a[1]),
        .R(\<const0> ));
  FDRE \q_reg[2] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(\q_reg[7]_0 [2]),
        .Q(a[2]),
        .R(\<const0> ));
  FDRE \q_reg[3] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(\q_reg[7]_0 [3]),
        .Q(a[3]),
        .R(\<const0> ));
  FDRE \q_reg[4] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(\q_reg[7]_0 [4]),
        .Q(a[4]),
        .R(\<const0> ));
  FDRE \q_reg[5] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(\q_reg[7]_0 [5]),
        .Q(a[5]),
        .R(\<const0> ));
  FDRE \q_reg[6] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(\q_reg[7]_0 [6]),
        .Q(a[6]),
        .R(\<const0> ));
  FDRE \q_reg[7] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(\q_reg[7]_0 [7]),
        .Q(a[7]),
        .R(\<const0> ));
endmodule

(* ORIG_REF_NAME = "dff" *) 
module dff_0
   (Q,
    D,
    CLK);
  output [7:0]Q;
  input [7:0]D;
  input CLK;

  wire \<const0> ;
  wire \<const1> ;
  wire CLK;
  wire [7:0]D;
  wire [7:0]Q;

  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  FDRE \q_reg[0] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(D[0]),
        .Q(Q[0]),
        .R(\<const0> ));
  FDRE \q_reg[1] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(D[1]),
        .Q(Q[1]),
        .R(\<const0> ));
  FDRE \q_reg[2] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(D[2]),
        .Q(Q[2]),
        .R(\<const0> ));
  FDRE \q_reg[3] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(D[3]),
        .Q(Q[3]),
        .R(\<const0> ));
  FDRE \q_reg[4] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(D[4]),
        .Q(Q[4]),
        .R(\<const0> ));
  FDRE \q_reg[5] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(D[5]),
        .Q(Q[5]),
        .R(\<const0> ));
  FDRE \q_reg[6] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(D[6]),
        .Q(Q[6]),
        .R(\<const0> ));
  FDRE \q_reg[7] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(D[7]),
        .Q(Q[7]),
        .R(\<const0> ));
endmodule

(* ORIG_REF_NAME = "dff" *) 
module dff_3
   (Q,
    D,
    CLK);
  output [7:0]Q;
  input [7:0]D;
  input CLK;

  wire \<const0> ;
  wire \<const1> ;
  wire CLK;
  wire [7:0]D;
  wire [7:0]Q;

  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  FDRE \q_reg[0] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(D[0]),
        .Q(Q[0]),
        .R(\<const0> ));
  FDRE \q_reg[1] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(D[1]),
        .Q(Q[1]),
        .R(\<const0> ));
  FDRE \q_reg[2] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(D[2]),
        .Q(Q[2]),
        .R(\<const0> ));
  FDRE \q_reg[3] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(D[3]),
        .Q(Q[3]),
        .R(\<const0> ));
  FDRE \q_reg[4] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(D[4]),
        .Q(Q[4]),
        .R(\<const0> ));
  FDRE \q_reg[5] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(D[5]),
        .Q(Q[5]),
        .R(\<const0> ));
  FDRE \q_reg[6] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(D[6]),
        .Q(Q[6]),
        .R(\<const0> ));
  FDRE \q_reg[7] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(D[7]),
        .Q(Q[7]),
        .R(\<const0> ));
endmodule

(* ORIG_REF_NAME = "dff" *) 
module dff__parameterized0
   (c0,
    C0_IBUF,
    CLK);
  output c0;
  input C0_IBUF;
  input CLK;

  wire \<const0> ;
  wire \<const1> ;
  wire C0_IBUF;
  wire CLK;
  wire c0;

  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  FDRE \q_reg[0] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(C0_IBUF),
        .Q(c0),
        .R(\<const0> ));
endmodule

(* ORIG_REF_NAME = "dff" *) 
module dff__parameterized0_1
   (C4_OBUF,
    c4_w,
    CLK);
  output C4_OBUF;
  input c4_w;
  input CLK;

  wire \<const0> ;
  wire \<const1> ;
  wire C4_OBUF;
  wire CLK;
  wire c4_w;

  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  FDRE \q_reg[0] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(c4_w),
        .Q(C4_OBUF),
        .R(\<const0> ));
endmodule

(* ORIG_REF_NAME = "dff" *) 
module dff__parameterized0_2
   (COUT_OBUF,
    co_w,
    CLK);
  output COUT_OBUF;
  input co_w;
  input CLK;

  wire \<const0> ;
  wire \<const1> ;
  wire CLK;
  wire COUT_OBUF;
  wire co_w;

  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  FDRE \q_reg[0] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(co_w),
        .Q(COUT_OBUF),
        .R(\<const0> ));
endmodule

(* ORIG_REF_NAME = "dff" *) 
module dff__parameterized0_4
   (sm,
    SIMD_MODE_IBUF,
    CLK);
  output sm;
  input SIMD_MODE_IBUF;
  input CLK;

  wire \<const0> ;
  wire \<const1> ;
  wire CLK;
  wire SIMD_MODE_IBUF;
  wire sm;

  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  FDRE \q_reg[0] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(SIMD_MODE_IBUF),
        .Q(sm),
        .R(\<const0> ));
endmodule

(* STRUCTURAL_NETLIST = "yes" *)
module simd8_system
   (clk,
    A,
    B,
    C0,
    SIMD_MODE,
    S,
    C4,
    COUT);
  input clk;
  input [7:0]A;
  input [7:0]B;
  input C0;
  input SIMD_MODE;
  output [7:0]S;
  output C4;
  output COUT;

  wire [7:0]A;
  wire [7:0]A_IBUF;
  wire [7:0]B;
  wire [7:0]B_IBUF;
  wire C0;
  wire C0_IBUF;
  wire C4;
  wire C4_OBUF;
  wire COUT;
  wire COUT_OBUF;
  wire [7:0]S;
  wire SIMD_MODE;
  wire SIMD_MODE_IBUF;
  wire [7:0]S_OBUF;
  wire [7:0]b;
  wire c0;
  wire c4_w;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;
  wire co_w;
  wire ra_n_0;
  wire ra_n_1;
  wire ra_n_2;
  wire ra_n_4;
  wire ra_n_5;
  wire ra_n_6;
  wire [4:0]s;
  wire sm;

  IBUF \A_IBUF[0]_inst 
       (.I(A[0]),
        .O(A_IBUF[0]));
  IBUF \A_IBUF[1]_inst 
       (.I(A[1]),
        .O(A_IBUF[1]));
  IBUF \A_IBUF[2]_inst 
       (.I(A[2]),
        .O(A_IBUF[2]));
  IBUF \A_IBUF[3]_inst 
       (.I(A[3]),
        .O(A_IBUF[3]));
  IBUF \A_IBUF[4]_inst 
       (.I(A[4]),
        .O(A_IBUF[4]));
  IBUF \A_IBUF[5]_inst 
       (.I(A[5]),
        .O(A_IBUF[5]));
  IBUF \A_IBUF[6]_inst 
       (.I(A[6]),
        .O(A_IBUF[6]));
  IBUF \A_IBUF[7]_inst 
       (.I(A[7]),
        .O(A_IBUF[7]));
  IBUF \B_IBUF[0]_inst 
       (.I(B[0]),
        .O(B_IBUF[0]));
  IBUF \B_IBUF[1]_inst 
       (.I(B[1]),
        .O(B_IBUF[1]));
  IBUF \B_IBUF[2]_inst 
       (.I(B[2]),
        .O(B_IBUF[2]));
  IBUF \B_IBUF[3]_inst 
       (.I(B[3]),
        .O(B_IBUF[3]));
  IBUF \B_IBUF[4]_inst 
       (.I(B[4]),
        .O(B_IBUF[4]));
  IBUF \B_IBUF[5]_inst 
       (.I(B[5]),
        .O(B_IBUF[5]));
  IBUF \B_IBUF[6]_inst 
       (.I(B[6]),
        .O(B_IBUF[6]));
  IBUF \B_IBUF[7]_inst 
       (.I(B[7]),
        .O(B_IBUF[7]));
  IBUF C0_IBUF_inst
       (.I(C0),
        .O(C0_IBUF));
  OBUF C4_OBUF_inst
       (.I(C4_OBUF),
        .O(C4));
  OBUF COUT_OBUF_inst
       (.I(COUT_OBUF),
        .O(COUT));
  IBUF SIMD_MODE_IBUF_inst
       (.I(SIMD_MODE),
        .O(SIMD_MODE_IBUF));
  OBUF \S_OBUF[0]_inst 
       (.I(S_OBUF[0]),
        .O(S[0]));
  OBUF \S_OBUF[1]_inst 
       (.I(S_OBUF[1]),
        .O(S[1]));
  OBUF \S_OBUF[2]_inst 
       (.I(S_OBUF[2]),
        .O(S[2]));
  OBUF \S_OBUF[3]_inst 
       (.I(S_OBUF[3]),
        .O(S[3]));
  OBUF \S_OBUF[4]_inst 
       (.I(S_OBUF[4]),
        .O(S[4]));
  OBUF \S_OBUF[5]_inst 
       (.I(S_OBUF[5]),
        .O(S[5]));
  OBUF \S_OBUF[6]_inst 
       (.I(S_OBUF[6]),
        .O(S[6]));
  OBUF \S_OBUF[7]_inst 
       (.I(S_OBUF[7]),
        .O(S[7]));
  BUFG clk_IBUF_BUFG_inst
       (.I(clk_IBUF),
        .O(clk_IBUF_BUFG));
  IBUF clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
  dff ra
       (.CLK(clk_IBUF_BUFG),
        .D({ra_n_0,ra_n_1,ra_n_2,s[4],ra_n_4,ra_n_5,ra_n_6,s[0]}),
        .Q(b),
        .c0(c0),
        .c4_w(c4_w),
        .co_w(co_w),
        .\q_reg[7]_0 (A_IBUF),
        .sm(sm));
  dff_0 rb
       (.CLK(clk_IBUF_BUFG),
        .D(B_IBUF),
        .Q(b));
  dff__parameterized0 rc
       (.C0_IBUF(C0_IBUF),
        .CLK(clk_IBUF_BUFG),
        .c0(c0));
  dff__parameterized0_1 rc4
       (.C4_OBUF(C4_OBUF),
        .CLK(clk_IBUF_BUFG),
        .c4_w(c4_w));
  dff__parameterized0_2 ro
       (.CLK(clk_IBUF_BUFG),
        .COUT_OBUF(COUT_OBUF),
        .co_w(co_w));
  dff_3 rs
       (.CLK(clk_IBUF_BUFG),
        .D({ra_n_0,ra_n_1,ra_n_2,s[4],ra_n_4,ra_n_5,ra_n_6,s[0]}),
        .Q(S_OBUF));
  dff__parameterized0_4 rsm
       (.CLK(clk_IBUF_BUFG),
        .SIMD_MODE_IBUF(SIMD_MODE_IBUF),
        .sm(sm));
endmodule
