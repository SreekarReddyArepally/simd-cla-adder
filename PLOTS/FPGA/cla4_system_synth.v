// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Wed Dec  2 21:54:35 2026
// Host        : Sreekar running 64-bit major release  (build 9200)
// Command     : write_verilog -force {c:/Users/rrare/Desktop/Sreekar Reddy/IIIT Hyd/Second Year/Semester-3/VLSI
//               Design/Project/PLOTS/FPGA/cla4_system_synth.v}
// Design      : cla4_system
// Purpose     : This is a Verilog netlist of the current design or from a specific cell of the design. The output is an
//               IEEE 1364-2001 compliant Verilog HDL file that contains netlist information obtained from the input
//               design files.
// Device      : xc7s50csga324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* STRUCTURAL_NETLIST = "yes" *)
module cla4_system
   (clk,
    A,
    B,
    C0,
    S,
    COUT);
  input clk;
  input [3:0]A;
  input [3:0]B;
  input C0;
  output [3:0]S;
  output COUT;

  wire [3:0]A;
  wire [3:0]A_IBUF;
  wire [3:0]B;
  wire [3:0]B_IBUF;
  wire C0;
  wire C0_IBUF;
  wire COUT;
  wire COUT_OBUF;
  wire [3:0]S;
  wire [3:0]S_OBUF;
  wire [3:0]b;
  wire c0;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;
  wire co;
  wire ra_n_0;
  wire ra_n_1;
  wire ra_n_2;
  wire [0:0]s;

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
  IBUF C0_IBUF_inst
       (.I(C0),
        .O(C0_IBUF));
  OBUF COUT_OBUF_inst
       (.I(COUT_OBUF),
        .O(COUT));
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
  BUFG clk_IBUF_BUFG_inst
       (.I(clk_IBUF),
        .O(clk_IBUF_BUFG));
  IBUF clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
  dff ra
       (.CLK(clk_IBUF_BUFG),
        .D({ra_n_0,ra_n_1,ra_n_2,s}),
        .Q(b),
        .c0(c0),
        .co(co),
        .\q_reg[3]_0 (A_IBUF));
  dff_0 rb
       (.CLK(clk_IBUF_BUFG),
        .D(B_IBUF),
        .Q(b));
  dff__parameterized0 rc
       (.C0_IBUF(C0_IBUF),
        .CLK(clk_IBUF_BUFG),
        .c0(c0));
  dff__parameterized0_1 ro
       (.CLK(clk_IBUF_BUFG),
        .COUT_OBUF(COUT_OBUF),
        .co(co));
  dff_2 rs
       (.CLK(clk_IBUF_BUFG),
        .D({ra_n_0,ra_n_1,ra_n_2,s}),
        .Q(S_OBUF));
endmodule

module dff
   (D,
    co,
    Q,
    c0,
    \q_reg[3]_0 ,
    CLK);
  output [3:0]D;
  output co;
  input [3:0]Q;
  input c0;
  input [3:0]\q_reg[3]_0 ;
  input CLK;

  wire \<const0> ;
  wire \<const1> ;
  wire CLK;
  wire [3:0]D;
  wire [3:0]Q;
  wire [3:0]a;
  wire c0;
  wire co;
  wire [3:0]\q_reg[3]_0 ;
  wire \u_cla/c32__1 ;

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
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hE888EEE8)) 
    \q[0]_i_1__0 
       (.I0(a[3]),
        .I1(Q[3]),
        .I2(a[2]),
        .I3(Q[2]),
        .I4(\u_cla/c32__1 ),
        .O(co));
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
        .I2(\u_cla/c32__1 ),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h99696966)) 
    \q[3]_i_1 
       (.I0(a[3]),
        .I1(Q[3]),
        .I2(\u_cla/c32__1 ),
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
        .O(\u_cla/c32__1 ));
  FDRE \q_reg[0] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(\q_reg[3]_0 [0]),
        .Q(a[0]),
        .R(\<const0> ));
  FDRE \q_reg[1] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(\q_reg[3]_0 [1]),
        .Q(a[1]),
        .R(\<const0> ));
  FDRE \q_reg[2] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(\q_reg[3]_0 [2]),
        .Q(a[2]),
        .R(\<const0> ));
  FDRE \q_reg[3] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(\q_reg[3]_0 [3]),
        .Q(a[3]),
        .R(\<const0> ));
endmodule

(* ORIG_REF_NAME = "dff" *) 
module dff_0
   (Q,
    D,
    CLK);
  output [3:0]Q;
  input [3:0]D;
  input CLK;

  wire \<const0> ;
  wire \<const1> ;
  wire CLK;
  wire [3:0]D;
  wire [3:0]Q;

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
endmodule

(* ORIG_REF_NAME = "dff" *) 
module dff_2
   (Q,
    D,
    CLK);
  output [3:0]Q;
  input [3:0]D;
  input CLK;

  wire \<const0> ;
  wire \<const1> ;
  wire CLK;
  wire [3:0]D;
  wire [3:0]Q;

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
   (COUT_OBUF,
    co,
    CLK);
  output COUT_OBUF;
  input co;
  input CLK;

  wire \<const0> ;
  wire \<const1> ;
  wire CLK;
  wire COUT_OBUF;
  wire co;

  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  FDRE \q_reg[0] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(co),
        .Q(COUT_OBUF),
        .R(\<const0> ));
endmodule
