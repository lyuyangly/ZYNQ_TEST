module ZYNQ_TEST (
    inout       [14:0]      DDR_addr,
    inout       [2:0]       DDR_ba,
    inout                   DDR_cas_n,
    inout                   DDR_ck_n,
    inout                   DDR_ck_p,
    inout                   DDR_cke,
    inout                   DDR_cs_n,
    inout       [3:0]       DDR_dm,
    inout       [31:0]      DDR_dq,
    inout       [3:0]       DDR_dqs_n,
    inout       [3:0]       DDR_dqs_p,
    inout                   DDR_odt,
    inout                   DDR_ras_n,
    inout                   DDR_we_n,
    inout                   DDR_reset_n,
    inout                   FIXED_IO_ddr_vrn,
    inout                   FIXED_IO_ddr_vrp,
    inout                   FIXED_IO_ps_clk,
    inout                   FIXED_IO_ps_porb,
    inout                   FIXED_IO_ps_srstb,
    inout       [53:0]      FIXED_IO_mio,
    inout                   IIC_SCL,
    inout                   IIC_SDA,
    input                   ClkIn,
    input                   RstB,
    output                  TMDSClk_P,
    output                  TMDSClk_N,
    output      [2:0]       TMDSData_P,
    output      [2:0]       TMDSData_N,
    input       [3:0]       KEY,
    output      [3:0]       LED,
    output                  HDMIOutEN
);

wire            VRstSync;
wire            FRstSync;
wire            PixelClk;
wire            SerialClk;
wire            VideoHSync;
wire            VideoVSync;
wire            VideoDE;
wire    [23:0]  VideoData;
wire            VideoReq;
wire    [11:0]  VideoXPos;
wire    [11:0]  VideoYPos;
wire    [23:0]  VideoDin;
wire            FifoEmpty;

wire            ACLK;
wire            ARESETn;
wire    [31:0]  ARADDR;
wire    [7:0]   ARLEN;
wire    [2:0]   ARSIZE;
wire    [1:0]   ARBURST;
wire            ARVALID;
wire            ARREADY;
wire    [31:0]  RDATA;
wire    [1:0]   RRESP;
wire            RLAST;
wire            RVALID;
wire            RREADY;

wire            AxiRdRstB;
wire            FCLK_RESET0_N;

wire            IIC0_scl_i;
wire            IIC0_scl_o;
wire            IIC0_scl_t;
wire            IIC0_sda_i;
wire            IIC0_sda_o;
wire            IIC0_sda_t;

assign AxiRdRstB = RstB & FCLK_RESET0_N;

TMDSClkGen U_TMDSClkGen (
    .clk_in1        (ClkIn              ),
    .clk_out1       (PixelClk           ),
    .clk_out2       (SerialClk          ),
    .clk_out3       (ACLK               )
);

RstSync U_RstSync_A (
    .Clk            (ACLK               ),
    .RstB           (AxiRdRstB          ),
    .RstSync        (ARESETn            )
);

RstSync U_RstSync_F (
    .Clk            (PixelClk           ),
    .RstB           (AxiRdRstB          ),
    .RstSync        (FRstSync           )
);

RstSync U_RstSync_V (
    .Clk            (PixelClk           ),
    .RstB           (AxiRdRstB & ~FifoEmpty),
    .RstSync        (VRstSync           )
);

AxiMemRdCtrl U_AxiMemRdCtrl (
    .ACLK           (ACLK               ),
    .ARESETn        (ARESETn            ),
    .ARADDR         (ARADDR             ),
    .ARLEN          (ARLEN              ),
    .ARSIZE         (ARSIZE             ),
    .ARBURST        (ARBURST            ),
    .ARVALID        (ARVALID            ),
    .ARREADY        (ARREADY            ),
    .RDATA          (RDATA              ),
    .RRESP          (RRESP              ),
    .RLAST          (RLAST              ),
    .RVALID         (RVALID             ),
    .RREADY         (RREADY             ),
    .VideoClk       (PixelClk           ),
    .VideoRstB      (FRstSync           ),
    .FifoEmpty      (FifoEmpty          ),
    .VideoReq       (VideoReq           ),
    .VideoData      (VideoDin           )
);

VGACtrlTop U_VGACtrl (
    .PixelClk       (PixelClk           ),
    .RstB           (VRstSync           ),
    .VideoDin       (VideoDin           ),
    .VideoDE        (VideoDE            ),
    .VideoHS        (VideoHSync         ),
    .VideoVS        (VideoVSync         ),
    .VideoReq       (VideoReq           ),
    .VideoXPos      (VideoXPos          ),
    .VideoYPos      (VideoYPos          ),
    .VideoDout      (VideoData          )
);

TMDSCtrlTop U_TMDSCtrl (
    .PixelClk       (PixelClk           ),
    .SerialClk      (SerialClk          ),
    .RstB           (VRstSync           ),
    .VideoDin       (VideoData          ),
    .VideoDE        (VideoDE            ),
    .VideoHSync     (VideoHSync         ),
    .VideoVSync     (VideoVSync         ),
    .TMDSClk_P      (TMDSClk_P          ),
    .TMDSClk_N      (TMDSClk_N          ),
    .TMDSData_P     (TMDSData_P         ),
    .TMDSData_N     (TMDSData_N         )
);

assign LED = {2'h3, RRESP};
assign HDMIOutEN = 1'b1;

ZYNQ_PS7 U_PS7 (
    .FCLK_CLK0                  (),
    .FCLK_CLK1                  (),
    .FCLK_CLK2                  (),
    .FCLK_CLK3                  (),
    .FCLK_RESET0_N              (FCLK_RESET0_N      ),
    .FCLK_RESET1_N              (),
    .FCLK_RESET2_N              (),
    .FCLK_RESET3_N              (),
    .DDR_addr                   (DDR_addr           ),
    .DDR_ba                     (DDR_ba             ),
    .DDR_cas_n                  (DDR_cas_n          ),
    .DDR_ck_n                   (DDR_ck_n           ),
    .DDR_ck_p                   (DDR_ck_p           ),
    .DDR_cke                    (DDR_cke            ),
    .DDR_cs_n                   (DDR_cs_n           ),
    .DDR_dm                     (DDR_dm             ),
    .DDR_dq                     (DDR_dq             ),
    .DDR_dqs_n                  (DDR_dqs_n          ),
    .DDR_dqs_p                  (DDR_dqs_p          ),
    .DDR_odt                    (DDR_odt            ),
    .DDR_ras_n                  (DDR_ras_n          ),
    .DDR_reset_n                (DDR_reset_n        ),
    .DDR_we_n                   (DDR_we_n           ),
    .FIXED_IO_ddr_vrn           (FIXED_IO_ddr_vrn   ),
    .FIXED_IO_ddr_vrp           (FIXED_IO_ddr_vrp   ),
    .FIXED_IO_mio               (FIXED_IO_mio       ),
    .FIXED_IO_ps_clk            (FIXED_IO_ps_clk    ),
    .FIXED_IO_ps_porb           (FIXED_IO_ps_porb   ),
    .FIXED_IO_ps_srstb          (FIXED_IO_ps_srstb  ),
    .S_AXI_HP0_ACLK             (ACLK               ),
    .S_AXI_HP0_araddr           (ARADDR             ),
    .S_AXI_HP0_arburst          (ARBURST            ),
    .S_AXI_HP0_arcache          (4'h0               ),
    .S_AXI_HP0_arid             (6'h0               ),
    .S_AXI_HP0_arlen            (ARLEN[3:0]         ),
    .S_AXI_HP0_arlock           (4'h0               ),
    .S_AXI_HP0_arprot           (3'h1               ),
    .S_AXI_HP0_arqos            (4'h0               ),
    .S_AXI_HP0_arready          (ARREADY            ),
    .S_AXI_HP0_arsize           (ARSIZE             ),
    .S_AXI_HP0_arvalid          (ARVALID            ),
    .S_AXI_HP0_awaddr           (32'h0              ),
    .S_AXI_HP0_awburst          (2'h0               ),
    .S_AXI_HP0_awcache          (4'h0               ),
    .S_AXI_HP0_awid             (6'h0               ),
    .S_AXI_HP0_awlen            (4'h0               ),
    .S_AXI_HP0_awlock           (2'h0               ),
    .S_AXI_HP0_awprot           (3'h1               ),
    .S_AXI_HP0_awqos            (4'h0               ),
    .S_AXI_HP0_awready          (),
    .S_AXI_HP0_awsize           (3'h0               ),
    .S_AXI_HP0_awvalid          (1'b0               ),
    .S_AXI_HP0_bid              (),
    .S_AXI_HP0_bready           (1'b0               ),
    .S_AXI_HP0_bresp            (),
    .S_AXI_HP0_bvalid           (),
    .S_AXI_HP0_rdata            (RDATA              ),
    .S_AXI_HP0_rid              (                   ),
    .S_AXI_HP0_rlast            (RLAST              ),
    .S_AXI_HP0_rready           (RREADY             ),
    .S_AXI_HP0_rresp            (RRESP              ),
    .S_AXI_HP0_rvalid           (RVALID             ),
    .S_AXI_HP0_wdata            (32'h0              ),
    .S_AXI_HP0_wid              (6'h0               ),
    .S_AXI_HP0_wlast            (1'b0               ),
    .S_AXI_HP0_wready           (),
    .S_AXI_HP0_wstrb            (4'h0               ),
    .S_AXI_HP0_wvalid           (1'b0               ),
    // EMIO
    .IIC0_scl_i                 (IIC0_scl_i         ),
    .IIC0_scl_o                 (IIC0_scl_o         ),
    .IIC0_scl_t                 (IIC0_scl_t         ),
    .IIC0_sda_i                 (IIC0_sda_i         ),
    .IIC0_sda_o                 (IIC0_sda_o         ),
    .IIC0_sda_t                 (IIC0_sda_t         )
);

IOBUF U_IIC0_SCL_BUF (
    .I                          (IIC0_scl_o         ),
    .IO                         (IIC_SCL            ),
    .O                          (IIC0_scl_i         ),
    .T                          (IIC0_scl_t         )
);

IOBUF U_IIC0_SDA_BUF (
    .I                          (IIC0_sda_o         ),
    .IO                         (IIC_SDA            ),
    .O                          (IIC0_sda_i         ),
    .T                          (IIC0_sda_t         )
);

endmodule

