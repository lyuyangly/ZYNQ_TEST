//Copyright 1986-2017 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2017.4 (lin64) Build 2086221 Fri Dec 15 20:54:30 MST 2017
//Date        : Sat Feb 19 21:01:26 2022
//Host        : LyuYang-PC running 64-bit LMDE 4 (debbie)
//Command     : generate_target ZYNQ_PS7.bd
//Design      : ZYNQ_PS7
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "ZYNQ_PS7,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=ZYNQ_PS7,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=1,numReposBlks=1,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=Global}" *) (* HW_HANDOFF = "ZYNQ_PS7.hwdef" *) 
module ZYNQ_PS7
   (DDR_addr,
    DDR_ba,
    DDR_cas_n,
    DDR_ck_n,
    DDR_ck_p,
    DDR_cke,
    DDR_cs_n,
    DDR_dm,
    DDR_dq,
    DDR_dqs_n,
    DDR_dqs_p,
    DDR_odt,
    DDR_ras_n,
    DDR_reset_n,
    DDR_we_n,
    FCLK_CLK0,
    FCLK_CLK1,
    FCLK_CLK2,
    FCLK_CLK3,
    FCLK_RESET0_N,
    FCLK_RESET1_N,
    FCLK_RESET2_N,
    FCLK_RESET3_N,
    FIXED_IO_ddr_vrn,
    FIXED_IO_ddr_vrp,
    FIXED_IO_mio,
    FIXED_IO_ps_clk,
    FIXED_IO_ps_porb,
    FIXED_IO_ps_srstb,
    IIC0_scl_i,
    IIC0_scl_o,
    IIC0_scl_t,
    IIC0_sda_i,
    IIC0_sda_o,
    IIC0_sda_t,
    S_AXI_HP0_ACLK,
    S_AXI_HP0_araddr,
    S_AXI_HP0_arburst,
    S_AXI_HP0_arcache,
    S_AXI_HP0_arid,
    S_AXI_HP0_arlen,
    S_AXI_HP0_arlock,
    S_AXI_HP0_arprot,
    S_AXI_HP0_arqos,
    S_AXI_HP0_arready,
    S_AXI_HP0_arsize,
    S_AXI_HP0_arvalid,
    S_AXI_HP0_awaddr,
    S_AXI_HP0_awburst,
    S_AXI_HP0_awcache,
    S_AXI_HP0_awid,
    S_AXI_HP0_awlen,
    S_AXI_HP0_awlock,
    S_AXI_HP0_awprot,
    S_AXI_HP0_awqos,
    S_AXI_HP0_awready,
    S_AXI_HP0_awsize,
    S_AXI_HP0_awvalid,
    S_AXI_HP0_bid,
    S_AXI_HP0_bready,
    S_AXI_HP0_bresp,
    S_AXI_HP0_bvalid,
    S_AXI_HP0_rdata,
    S_AXI_HP0_rid,
    S_AXI_HP0_rlast,
    S_AXI_HP0_rready,
    S_AXI_HP0_rresp,
    S_AXI_HP0_rvalid,
    S_AXI_HP0_wdata,
    S_AXI_HP0_wid,
    S_AXI_HP0_wlast,
    S_AXI_HP0_wready,
    S_AXI_HP0_wstrb,
    S_AXI_HP0_wvalid);
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR ADDR" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DDR, AXI_ARBITRATION_SCHEME TDM, BURST_LENGTH 8, CAN_DEBUG false, CAS_LATENCY 11, CAS_WRITE_LATENCY 11, CS_ENABLED true, DATA_MASK_ENABLED true, DATA_WIDTH 8, MEMORY_TYPE COMPONENTS, MEM_ADDR_MAP ROW_COLUMN_BANK, SLOT Single, TIMEPERIOD_PS 1250" *) inout [14:0]DDR_addr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR BA" *) inout [2:0]DDR_ba;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CAS_N" *) inout DDR_cas_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CK_N" *) inout DDR_ck_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CK_P" *) inout DDR_ck_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CKE" *) inout DDR_cke;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CS_N" *) inout DDR_cs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DM" *) inout [3:0]DDR_dm;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQ" *) inout [31:0]DDR_dq;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQS_N" *) inout [3:0]DDR_dqs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQS_P" *) inout [3:0]DDR_dqs_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR ODT" *) inout DDR_odt;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR RAS_N" *) inout DDR_ras_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR RESET_N" *) inout DDR_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR WE_N" *) inout DDR_we_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.FCLK_CLK0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.FCLK_CLK0, CLK_DOMAIN ZYNQ_PS7_PS7_0_FCLK_CLK0, FREQ_HZ 50000000, PHASE 0.000" *) output FCLK_CLK0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.FCLK_CLK1 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.FCLK_CLK1, CLK_DOMAIN ZYNQ_PS7_PS7_0_FCLK_CLK1, FREQ_HZ 50000000, PHASE 0.000" *) output FCLK_CLK1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.FCLK_CLK2 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.FCLK_CLK2, CLK_DOMAIN ZYNQ_PS7_PS7_0_FCLK_CLK2, FREQ_HZ 50000000, PHASE 0.000" *) output FCLK_CLK2;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.FCLK_CLK3 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.FCLK_CLK3, CLK_DOMAIN ZYNQ_PS7_PS7_0_FCLK_CLK3, FREQ_HZ 50000000, PHASE 0.000" *) output FCLK_CLK3;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.FCLK_RESET0_N RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.FCLK_RESET0_N, POLARITY ACTIVE_LOW" *) output FCLK_RESET0_N;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.FCLK_RESET1_N RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.FCLK_RESET1_N, POLARITY ACTIVE_LOW" *) output FCLK_RESET1_N;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.FCLK_RESET2_N RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.FCLK_RESET2_N, POLARITY ACTIVE_LOW" *) output FCLK_RESET2_N;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.FCLK_RESET3_N RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.FCLK_RESET3_N, POLARITY ACTIVE_LOW" *) output FCLK_RESET3_N;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO DDR_VRN" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FIXED_IO, CAN_DEBUG false" *) inout FIXED_IO_ddr_vrn;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO DDR_VRP" *) inout FIXED_IO_ddr_vrp;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO MIO" *) inout [53:0]FIXED_IO_mio;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_CLK" *) inout FIXED_IO_ps_clk;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_PORB" *) inout FIXED_IO_ps_porb;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_SRSTB" *) inout FIXED_IO_ps_srstb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:iic:1.0 IIC0 " *) input IIC0_scl_i;
  (* X_INTERFACE_INFO = "xilinx.com:interface:iic:1.0 IIC0 " *) output IIC0_scl_o;
  (* X_INTERFACE_INFO = "xilinx.com:interface:iic:1.0 IIC0 " *) output IIC0_scl_t;
  (* X_INTERFACE_INFO = "xilinx.com:interface:iic:1.0 IIC0 " *) input IIC0_sda_i;
  (* X_INTERFACE_INFO = "xilinx.com:interface:iic:1.0 IIC0 " *) output IIC0_sda_o;
  (* X_INTERFACE_INFO = "xilinx.com:interface:iic:1.0 IIC0 " *) output IIC0_sda_t;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.S_AXI_HP0_ACLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.S_AXI_HP0_ACLK, ASSOCIATED_BUSIF S_AXI_HP0, CLK_DOMAIN ZYNQ_PS7_S_AXI_HP0_ACLK, FREQ_HZ 100000000, PHASE 0.000" *) input S_AXI_HP0_ACLK;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 ARADDR" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI_HP0, ADDR_WIDTH 32, ARUSER_WIDTH 0, AWUSER_WIDTH 0, BUSER_WIDTH 0, CLK_DOMAIN ZYNQ_PS7_S_AXI_HP0_ACLK, DATA_WIDTH 32, FREQ_HZ 100000000, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 1, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 6, MAX_BURST_LENGTH 16, NUM_READ_OUTSTANDING 8, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 8, NUM_WRITE_THREADS 1, PHASE 0.000, PROTOCOL AXI3, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 1, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0" *) input [31:0]S_AXI_HP0_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 ARBURST" *) input [1:0]S_AXI_HP0_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 ARCACHE" *) input [3:0]S_AXI_HP0_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 ARID" *) input [5:0]S_AXI_HP0_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 ARLEN" *) input [3:0]S_AXI_HP0_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 ARLOCK" *) input [1:0]S_AXI_HP0_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 ARPROT" *) input [2:0]S_AXI_HP0_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 ARQOS" *) input [3:0]S_AXI_HP0_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 ARREADY" *) output S_AXI_HP0_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 ARSIZE" *) input [2:0]S_AXI_HP0_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 ARVALID" *) input S_AXI_HP0_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 AWADDR" *) input [31:0]S_AXI_HP0_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 AWBURST" *) input [1:0]S_AXI_HP0_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 AWCACHE" *) input [3:0]S_AXI_HP0_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 AWID" *) input [5:0]S_AXI_HP0_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 AWLEN" *) input [3:0]S_AXI_HP0_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 AWLOCK" *) input [1:0]S_AXI_HP0_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 AWPROT" *) input [2:0]S_AXI_HP0_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 AWQOS" *) input [3:0]S_AXI_HP0_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 AWREADY" *) output S_AXI_HP0_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 AWSIZE" *) input [2:0]S_AXI_HP0_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 AWVALID" *) input S_AXI_HP0_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 BID" *) output [5:0]S_AXI_HP0_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 BREADY" *) input S_AXI_HP0_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 BRESP" *) output [1:0]S_AXI_HP0_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 BVALID" *) output S_AXI_HP0_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 RDATA" *) output [31:0]S_AXI_HP0_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 RID" *) output [5:0]S_AXI_HP0_rid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 RLAST" *) output S_AXI_HP0_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 RREADY" *) input S_AXI_HP0_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 RRESP" *) output [1:0]S_AXI_HP0_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 RVALID" *) output S_AXI_HP0_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 WDATA" *) input [31:0]S_AXI_HP0_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 WID" *) input [5:0]S_AXI_HP0_wid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 WLAST" *) input S_AXI_HP0_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 WREADY" *) output S_AXI_HP0_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 WSTRB" *) input [3:0]S_AXI_HP0_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0 WVALID" *) input S_AXI_HP0_wvalid;

  wire [14:0]PS7_DDR_ADDR;
  wire [2:0]PS7_DDR_BA;
  wire PS7_DDR_CAS_N;
  wire PS7_DDR_CKE;
  wire PS7_DDR_CK_N;
  wire PS7_DDR_CK_P;
  wire PS7_DDR_CS_N;
  wire [3:0]PS7_DDR_DM;
  wire [31:0]PS7_DDR_DQ;
  wire [3:0]PS7_DDR_DQS_N;
  wire [3:0]PS7_DDR_DQS_P;
  wire PS7_DDR_ODT;
  wire PS7_DDR_RAS_N;
  wire PS7_DDR_RESET_N;
  wire PS7_DDR_WE_N;
  wire PS7_FCLK_CLK0;
  wire PS7_FCLK_CLK1;
  wire PS7_FCLK_CLK2;
  wire PS7_FCLK_CLK3;
  wire PS7_FCLK_RESET0_N;
  wire PS7_FCLK_RESET1_N;
  wire PS7_FCLK_RESET2_N;
  wire PS7_FCLK_RESET3_N;
  wire PS7_FIXED_IO_DDR_VRN;
  wire PS7_FIXED_IO_DDR_VRP;
  wire [53:0]PS7_FIXED_IO_MIO;
  wire PS7_FIXED_IO_PS_CLK;
  wire PS7_FIXED_IO_PS_PORB;
  wire PS7_FIXED_IO_PS_SRSTB;
  wire PS7_IIC_0_SCL_I;
  wire PS7_IIC_0_SCL_O;
  wire PS7_IIC_0_SCL_T;
  wire PS7_IIC_0_SDA_I;
  wire PS7_IIC_0_SDA_O;
  wire PS7_IIC_0_SDA_T;
  wire [31:0]S_AXI_HP0_1_ARADDR;
  wire [1:0]S_AXI_HP0_1_ARBURST;
  wire [3:0]S_AXI_HP0_1_ARCACHE;
  wire [5:0]S_AXI_HP0_1_ARID;
  wire [3:0]S_AXI_HP0_1_ARLEN;
  wire [1:0]S_AXI_HP0_1_ARLOCK;
  wire [2:0]S_AXI_HP0_1_ARPROT;
  wire [3:0]S_AXI_HP0_1_ARQOS;
  wire S_AXI_HP0_1_ARREADY;
  wire [2:0]S_AXI_HP0_1_ARSIZE;
  wire S_AXI_HP0_1_ARVALID;
  wire [31:0]S_AXI_HP0_1_AWADDR;
  wire [1:0]S_AXI_HP0_1_AWBURST;
  wire [3:0]S_AXI_HP0_1_AWCACHE;
  wire [5:0]S_AXI_HP0_1_AWID;
  wire [3:0]S_AXI_HP0_1_AWLEN;
  wire [1:0]S_AXI_HP0_1_AWLOCK;
  wire [2:0]S_AXI_HP0_1_AWPROT;
  wire [3:0]S_AXI_HP0_1_AWQOS;
  wire S_AXI_HP0_1_AWREADY;
  wire [2:0]S_AXI_HP0_1_AWSIZE;
  wire S_AXI_HP0_1_AWVALID;
  wire [5:0]S_AXI_HP0_1_BID;
  wire S_AXI_HP0_1_BREADY;
  wire [1:0]S_AXI_HP0_1_BRESP;
  wire S_AXI_HP0_1_BVALID;
  wire [31:0]S_AXI_HP0_1_RDATA;
  wire [5:0]S_AXI_HP0_1_RID;
  wire S_AXI_HP0_1_RLAST;
  wire S_AXI_HP0_1_RREADY;
  wire [1:0]S_AXI_HP0_1_RRESP;
  wire S_AXI_HP0_1_RVALID;
  wire [31:0]S_AXI_HP0_1_WDATA;
  wire [5:0]S_AXI_HP0_1_WID;
  wire S_AXI_HP0_1_WLAST;
  wire S_AXI_HP0_1_WREADY;
  wire [3:0]S_AXI_HP0_1_WSTRB;
  wire S_AXI_HP0_1_WVALID;
  wire S_AXI_HP0_ACLK_1;

  assign FCLK_CLK0 = PS7_FCLK_CLK0;
  assign FCLK_CLK1 = PS7_FCLK_CLK1;
  assign FCLK_CLK2 = PS7_FCLK_CLK2;
  assign FCLK_CLK3 = PS7_FCLK_CLK3;
  assign FCLK_RESET0_N = PS7_FCLK_RESET0_N;
  assign FCLK_RESET1_N = PS7_FCLK_RESET1_N;
  assign FCLK_RESET2_N = PS7_FCLK_RESET2_N;
  assign FCLK_RESET3_N = PS7_FCLK_RESET3_N;
  assign IIC0_scl_o = PS7_IIC_0_SCL_O;
  assign IIC0_scl_t = PS7_IIC_0_SCL_T;
  assign IIC0_sda_o = PS7_IIC_0_SDA_O;
  assign IIC0_sda_t = PS7_IIC_0_SDA_T;
  assign PS7_IIC_0_SCL_I = IIC0_scl_i;
  assign PS7_IIC_0_SDA_I = IIC0_sda_i;
  assign S_AXI_HP0_1_ARADDR = S_AXI_HP0_araddr[31:0];
  assign S_AXI_HP0_1_ARBURST = S_AXI_HP0_arburst[1:0];
  assign S_AXI_HP0_1_ARCACHE = S_AXI_HP0_arcache[3:0];
  assign S_AXI_HP0_1_ARID = S_AXI_HP0_arid[5:0];
  assign S_AXI_HP0_1_ARLEN = S_AXI_HP0_arlen[3:0];
  assign S_AXI_HP0_1_ARLOCK = S_AXI_HP0_arlock[1:0];
  assign S_AXI_HP0_1_ARPROT = S_AXI_HP0_arprot[2:0];
  assign S_AXI_HP0_1_ARQOS = S_AXI_HP0_arqos[3:0];
  assign S_AXI_HP0_1_ARSIZE = S_AXI_HP0_arsize[2:0];
  assign S_AXI_HP0_1_ARVALID = S_AXI_HP0_arvalid;
  assign S_AXI_HP0_1_AWADDR = S_AXI_HP0_awaddr[31:0];
  assign S_AXI_HP0_1_AWBURST = S_AXI_HP0_awburst[1:0];
  assign S_AXI_HP0_1_AWCACHE = S_AXI_HP0_awcache[3:0];
  assign S_AXI_HP0_1_AWID = S_AXI_HP0_awid[5:0];
  assign S_AXI_HP0_1_AWLEN = S_AXI_HP0_awlen[3:0];
  assign S_AXI_HP0_1_AWLOCK = S_AXI_HP0_awlock[1:0];
  assign S_AXI_HP0_1_AWPROT = S_AXI_HP0_awprot[2:0];
  assign S_AXI_HP0_1_AWQOS = S_AXI_HP0_awqos[3:0];
  assign S_AXI_HP0_1_AWSIZE = S_AXI_HP0_awsize[2:0];
  assign S_AXI_HP0_1_AWVALID = S_AXI_HP0_awvalid;
  assign S_AXI_HP0_1_BREADY = S_AXI_HP0_bready;
  assign S_AXI_HP0_1_RREADY = S_AXI_HP0_rready;
  assign S_AXI_HP0_1_WDATA = S_AXI_HP0_wdata[31:0];
  assign S_AXI_HP0_1_WID = S_AXI_HP0_wid[5:0];
  assign S_AXI_HP0_1_WLAST = S_AXI_HP0_wlast;
  assign S_AXI_HP0_1_WSTRB = S_AXI_HP0_wstrb[3:0];
  assign S_AXI_HP0_1_WVALID = S_AXI_HP0_wvalid;
  assign S_AXI_HP0_ACLK_1 = S_AXI_HP0_ACLK;
  assign S_AXI_HP0_arready = S_AXI_HP0_1_ARREADY;
  assign S_AXI_HP0_awready = S_AXI_HP0_1_AWREADY;
  assign S_AXI_HP0_bid[5:0] = S_AXI_HP0_1_BID;
  assign S_AXI_HP0_bresp[1:0] = S_AXI_HP0_1_BRESP;
  assign S_AXI_HP0_bvalid = S_AXI_HP0_1_BVALID;
  assign S_AXI_HP0_rdata[31:0] = S_AXI_HP0_1_RDATA;
  assign S_AXI_HP0_rid[5:0] = S_AXI_HP0_1_RID;
  assign S_AXI_HP0_rlast = S_AXI_HP0_1_RLAST;
  assign S_AXI_HP0_rresp[1:0] = S_AXI_HP0_1_RRESP;
  assign S_AXI_HP0_rvalid = S_AXI_HP0_1_RVALID;
  assign S_AXI_HP0_wready = S_AXI_HP0_1_WREADY;
  ZYNQ_PS7_PS7_0 PS7
       (.DDR_Addr(DDR_addr[14:0]),
        .DDR_BankAddr(DDR_ba[2:0]),
        .DDR_CAS_n(DDR_cas_n),
        .DDR_CKE(DDR_cke),
        .DDR_CS_n(DDR_cs_n),
        .DDR_Clk(DDR_ck_p),
        .DDR_Clk_n(DDR_ck_n),
        .DDR_DM(DDR_dm[3:0]),
        .DDR_DQ(DDR_dq[31:0]),
        .DDR_DQS(DDR_dqs_p[3:0]),
        .DDR_DQS_n(DDR_dqs_n[3:0]),
        .DDR_DRSTB(DDR_reset_n),
        .DDR_ODT(DDR_odt),
        .DDR_RAS_n(DDR_ras_n),
        .DDR_VRN(FIXED_IO_ddr_vrn),
        .DDR_VRP(FIXED_IO_ddr_vrp),
        .DDR_WEB(DDR_we_n),
        .FCLK_CLK0(PS7_FCLK_CLK0),
        .FCLK_CLK1(PS7_FCLK_CLK1),
        .FCLK_CLK2(PS7_FCLK_CLK2),
        .FCLK_CLK3(PS7_FCLK_CLK3),
        .FCLK_RESET0_N(PS7_FCLK_RESET0_N),
        .FCLK_RESET1_N(PS7_FCLK_RESET1_N),
        .FCLK_RESET2_N(PS7_FCLK_RESET2_N),
        .FCLK_RESET3_N(PS7_FCLK_RESET3_N),
        .I2C0_SCL_I(PS7_IIC_0_SCL_I),
        .I2C0_SCL_O(PS7_IIC_0_SCL_O),
        .I2C0_SCL_T(PS7_IIC_0_SCL_T),
        .I2C0_SDA_I(PS7_IIC_0_SDA_I),
        .I2C0_SDA_O(PS7_IIC_0_SDA_O),
        .I2C0_SDA_T(PS7_IIC_0_SDA_T),
        .MIO(FIXED_IO_mio[53:0]),
        .PS_CLK(FIXED_IO_ps_clk),
        .PS_PORB(FIXED_IO_ps_porb),
        .PS_SRSTB(FIXED_IO_ps_srstb),
        .SDIO0_CDN(1'b0),
        .SDIO0_WP(1'b0),
        .SDIO1_CDN(1'b0),
        .SDIO1_WP(1'b0),
        .S_AXI_HP0_ACLK(S_AXI_HP0_ACLK_1),
        .S_AXI_HP0_ARADDR(S_AXI_HP0_1_ARADDR),
        .S_AXI_HP0_ARBURST(S_AXI_HP0_1_ARBURST),
        .S_AXI_HP0_ARCACHE(S_AXI_HP0_1_ARCACHE),
        .S_AXI_HP0_ARID(S_AXI_HP0_1_ARID),
        .S_AXI_HP0_ARLEN(S_AXI_HP0_1_ARLEN),
        .S_AXI_HP0_ARLOCK(S_AXI_HP0_1_ARLOCK),
        .S_AXI_HP0_ARPROT(S_AXI_HP0_1_ARPROT),
        .S_AXI_HP0_ARQOS(S_AXI_HP0_1_ARQOS),
        .S_AXI_HP0_ARREADY(S_AXI_HP0_1_ARREADY),
        .S_AXI_HP0_ARSIZE(S_AXI_HP0_1_ARSIZE),
        .S_AXI_HP0_ARVALID(S_AXI_HP0_1_ARVALID),
        .S_AXI_HP0_AWADDR(S_AXI_HP0_1_AWADDR),
        .S_AXI_HP0_AWBURST(S_AXI_HP0_1_AWBURST),
        .S_AXI_HP0_AWCACHE(S_AXI_HP0_1_AWCACHE),
        .S_AXI_HP0_AWID(S_AXI_HP0_1_AWID),
        .S_AXI_HP0_AWLEN(S_AXI_HP0_1_AWLEN),
        .S_AXI_HP0_AWLOCK(S_AXI_HP0_1_AWLOCK),
        .S_AXI_HP0_AWPROT(S_AXI_HP0_1_AWPROT),
        .S_AXI_HP0_AWQOS(S_AXI_HP0_1_AWQOS),
        .S_AXI_HP0_AWREADY(S_AXI_HP0_1_AWREADY),
        .S_AXI_HP0_AWSIZE(S_AXI_HP0_1_AWSIZE),
        .S_AXI_HP0_AWVALID(S_AXI_HP0_1_AWVALID),
        .S_AXI_HP0_BID(S_AXI_HP0_1_BID),
        .S_AXI_HP0_BREADY(S_AXI_HP0_1_BREADY),
        .S_AXI_HP0_BRESP(S_AXI_HP0_1_BRESP),
        .S_AXI_HP0_BVALID(S_AXI_HP0_1_BVALID),
        .S_AXI_HP0_RDATA(S_AXI_HP0_1_RDATA),
        .S_AXI_HP0_RDISSUECAP1_EN(1'b0),
        .S_AXI_HP0_RID(S_AXI_HP0_1_RID),
        .S_AXI_HP0_RLAST(S_AXI_HP0_1_RLAST),
        .S_AXI_HP0_RREADY(S_AXI_HP0_1_RREADY),
        .S_AXI_HP0_RRESP(S_AXI_HP0_1_RRESP),
        .S_AXI_HP0_RVALID(S_AXI_HP0_1_RVALID),
        .S_AXI_HP0_WDATA(S_AXI_HP0_1_WDATA),
        .S_AXI_HP0_WID(S_AXI_HP0_1_WID),
        .S_AXI_HP0_WLAST(S_AXI_HP0_1_WLAST),
        .S_AXI_HP0_WREADY(S_AXI_HP0_1_WREADY),
        .S_AXI_HP0_WRISSUECAP1_EN(1'b0),
        .S_AXI_HP0_WSTRB(S_AXI_HP0_1_WSTRB),
        .S_AXI_HP0_WVALID(S_AXI_HP0_1_WVALID),
        .USB0_VBUS_PWRFAULT(1'b0));
endmodule
