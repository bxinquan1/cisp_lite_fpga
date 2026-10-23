// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.1 (64-bit)
// Tool Version Limit: 2022.04
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
`timescale 1ns/1ps
module cisp_lite_CTRL_s_axi
#(parameter
    C_S_AXI_ADDR_WIDTH = 15,
    C_S_AXI_DATA_WIDTH = 32
)(
    input  wire                          ACLK,
    input  wire                          ARESET,
    input  wire                          ACLK_EN,
    input  wire [C_S_AXI_ADDR_WIDTH-1:0] AWADDR,
    input  wire                          AWVALID,
    output wire                          AWREADY,
    input  wire [C_S_AXI_DATA_WIDTH-1:0] WDATA,
    input  wire [C_S_AXI_DATA_WIDTH/8-1:0] WSTRB,
    input  wire                          WVALID,
    output wire                          WREADY,
    output wire [1:0]                    BRESP,
    output wire                          BVALID,
    input  wire                          BREADY,
    input  wire [C_S_AXI_ADDR_WIDTH-1:0] ARADDR,
    input  wire                          ARVALID,
    output wire                          ARREADY,
    output wire [C_S_AXI_DATA_WIDTH-1:0] RDATA,
    output wire [1:0]                    RRESP,
    output wire                          RVALID,
    input  wire                          RREADY,
    output wire                          interrupt,
    input  wire [7:0]                    bnr_range_weight_table_address0,
    input  wire                          bnr_range_weight_table_ce0,
    output wire [4:0]                    bnr_range_weight_table_q0,
    input  wire [6:0]                    isp_cfg_address0,
    input  wire                          isp_cfg_ce0,
    output wire [31:0]                   isp_cfg_q0,
    input  wire [7:0]                    drc_lut_table_address0,
    input  wire                          drc_lut_table_ce0,
    output wire [7:0]                    drc_lut_table_q0,
    input  wire [7:0]                    tdn_alpha_lut_address0,
    input  wire                          tdn_alpha_lut_ce0,
    output wire [7:0]                    tdn_alpha_lut_q0,
    input  wire [7:0]                    ynr_range_weight_table_address0,
    input  wire                          ynr_range_weight_table_ce0,
    output wire [4:0]                    ynr_range_weight_table_q0,
    input  wire [5:0]                    stat_out_address0,
    input  wire                          stat_out_ce0,
    input  wire                          stat_out_we0,
    input  wire [31:0]                   stat_out_d0,
    input  wire [9:0]                    lsc_grid_gain_table_address0,
    input  wire                          lsc_grid_gain_table_ce0,
    input  wire                          lsc_grid_gain_table_we0,
    input  wire [11:0]                   lsc_grid_gain_table_d0,
    input  wire [9:0]                    gamma_lut_table_address0,
    input  wire                          gamma_lut_table_ce0,
    output wire [7:0]                    gamma_lut_table_q0,
    input  wire [10:0]                   osd_ram_address0,
    input  wire                          osd_ram_ce0,
    output wire [7:0]                    osd_ram_q0,
    input  wire [9:0]                    stat_ae_out_hist_address0,
    input  wire                          stat_ae_out_hist_ce0,
    input  wire                          stat_ae_out_hist_we0,
    input  wire [35:0]                   stat_ae_out_hist_d0,
    input  wire [10:0]                   osd_ram_1_address0,
    input  wire                          osd_ram_1_ce0,
    output wire [7:0]                    osd_ram_1_q0,
    output wire                          ap_start,
    input  wire                          ap_done,
    input  wire                          ap_ready,
    input  wire                          ap_idle
);
//------------------------Address Info-------------------
// 0x0000 : Control signals
//          bit 0  - ap_start (Read/Write/COH)
//          bit 1  - ap_done (Read/COR)
//          bit 2  - ap_idle (Read)
//          bit 3  - ap_ready (Read/COR)
//          bit 7  - auto_restart (Read/Write)
//          bit 9  - interrupt (Read)
//          others - reserved
// 0x0004 : Global Interrupt Enable Register
//          bit 0  - Global Interrupt Enable (Read/Write)
//          others - reserved
// 0x0008 : IP Interrupt Enable Register (Read/Write)
//          bit 0 - enable ap_done interrupt (Read/Write)
//          bit 1 - enable ap_ready interrupt (Read/Write)
//          others - reserved
// 0x000c : IP Interrupt Status Register (Read/COR)
//          bit 0 - ap_done (Read/COR)
//          bit 1 - ap_ready (Read/COR)
//          others - reserved
// 0x0100 ~
// 0x01ff : Memory 'bnr_range_weight_table' (256 * 5b)
//          Word n : bit [ 4: 0] - bnr_range_weight_table[4n]
//                   bit [12: 8] - bnr_range_weight_table[4n+1]
//                   bit [20:16] - bnr_range_weight_table[4n+2]
//                   bit [28:24] - bnr_range_weight_table[4n+3]
//                   others      - reserved
// 0x0200 ~
// 0x03ff : Memory 'isp_cfg' (91 * 32b)
//          Word n : bit [31:0] - isp_cfg[n]
// 0x0400 ~
// 0x04ff : Memory 'drc_lut_table' (256 * 8b)
//          Word n : bit [ 7: 0] - drc_lut_table[4n]
//                   bit [15: 8] - drc_lut_table[4n+1]
//                   bit [23:16] - drc_lut_table[4n+2]
//                   bit [31:24] - drc_lut_table[4n+3]
// 0x0500 ~
// 0x05ff : Memory 'tdn_alpha_lut' (256 * 8b)
//          Word n : bit [ 7: 0] - tdn_alpha_lut[4n]
//                   bit [15: 8] - tdn_alpha_lut[4n+1]
//                   bit [23:16] - tdn_alpha_lut[4n+2]
//                   bit [31:24] - tdn_alpha_lut[4n+3]
// 0x0600 ~
// 0x06ff : Memory 'ynr_range_weight_table' (256 * 5b)
//          Word n : bit [ 4: 0] - ynr_range_weight_table[4n]
//                   bit [12: 8] - ynr_range_weight_table[4n+1]
//                   bit [20:16] - ynr_range_weight_table[4n+2]
//                   bit [28:24] - ynr_range_weight_table[4n+3]
//                   others      - reserved
// 0x0700 ~
// 0x07ff : Memory 'stat_out' (36 * 32b)
//          Word n : bit [31:0] - stat_out[n]
// 0x0800 ~
// 0x0fff : Memory 'lsc_grid_gain_table' (768 * 12b)
//          Word n : bit [11: 0] - lsc_grid_gain_table[2n]
//                   bit [27:16] - lsc_grid_gain_table[2n+1]
//                   others      - reserved
// 0x1000 ~
// 0x13ff : Memory 'gamma_lut_table' (768 * 8b)
//          Word n : bit [ 7: 0] - gamma_lut_table[4n]
//                   bit [15: 8] - gamma_lut_table[4n+1]
//                   bit [23:16] - gamma_lut_table[4n+2]
//                   bit [31:24] - gamma_lut_table[4n+3]
// 0x1800 ~
// 0x1fff : Memory 'osd_ram' (2048 * 8b)
//          Word n : bit [ 7: 0] - osd_ram[4n]
//                   bit [15: 8] - osd_ram[4n+1]
//                   bit [23:16] - osd_ram[4n+2]
//                   bit [31:24] - osd_ram[4n+3]
// 0x2000 ~
// 0x3fff : Memory 'stat_ae_out_hist' (1024 * 36b)
//          Word 2n   : bit [31:0] - stat_ae_out_hist[n][31: 0]
//          Word 2n+1 : bit [ 3:0] - stat_ae_out_hist[n][35:32]
//                      others     - reserved
// 0x4000 ~
// 0x47ff : Memory 'osd_ram_1' (2048 * 8b)
//          Word n : bit [ 7: 0] - osd_ram_1[4n]
//                   bit [15: 8] - osd_ram_1[4n+1]
//                   bit [23:16] - osd_ram_1[4n+2]
//                   bit [31:24] - osd_ram_1[4n+3]
// (SC = Self Clear, COR = Clear on Read, TOW = Toggle on Write, COH = Clear on Handshake)

//------------------------Parameter----------------------
localparam
    ADDR_AP_CTRL                     = 15'h0000,
    ADDR_GIE                         = 15'h0004,
    ADDR_IER                         = 15'h0008,
    ADDR_ISR                         = 15'h000c,
    ADDR_BNR_RANGE_WEIGHT_TABLE_BASE = 15'h0100,
    ADDR_BNR_RANGE_WEIGHT_TABLE_HIGH = 15'h01ff,
    ADDR_ISP_CFG_BASE                = 15'h0200,
    ADDR_ISP_CFG_HIGH                = 15'h03ff,
    ADDR_DRC_LUT_TABLE_BASE          = 15'h0400,
    ADDR_DRC_LUT_TABLE_HIGH          = 15'h04ff,
    ADDR_TDN_ALPHA_LUT_BASE          = 15'h0500,
    ADDR_TDN_ALPHA_LUT_HIGH          = 15'h05ff,
    ADDR_YNR_RANGE_WEIGHT_TABLE_BASE = 15'h0600,
    ADDR_YNR_RANGE_WEIGHT_TABLE_HIGH = 15'h06ff,
    ADDR_STAT_OUT_BASE               = 15'h0700,
    ADDR_STAT_OUT_HIGH               = 15'h07ff,
    ADDR_LSC_GRID_GAIN_TABLE_BASE    = 15'h0800,
    ADDR_LSC_GRID_GAIN_TABLE_HIGH    = 15'h0fff,
    ADDR_GAMMA_LUT_TABLE_BASE        = 15'h1000,
    ADDR_GAMMA_LUT_TABLE_HIGH        = 15'h13ff,
    ADDR_OSD_RAM_BASE                = 15'h1800,
    ADDR_OSD_RAM_HIGH                = 15'h1fff,
    ADDR_STAT_AE_OUT_HIST_BASE       = 15'h2000,
    ADDR_STAT_AE_OUT_HIST_HIGH       = 15'h3fff,
    ADDR_OSD_RAM_1_BASE              = 15'h4000,
    ADDR_OSD_RAM_1_HIGH              = 15'h47ff,
    WRIDLE                           = 2'd0,
    WRDATA                           = 2'd1,
    WRRESP                           = 2'd2,
    WRRESET                          = 2'd3,
    RDIDLE                           = 2'd0,
    RDDATA                           = 2'd1,
    RDRESET                          = 2'd2,
    ADDR_BITS                = 15;

//------------------------Local signal-------------------
    reg  [1:0]                    wstate = WRRESET;
    reg  [1:0]                    wnext;
    reg  [ADDR_BITS-1:0]          waddr;
    wire [C_S_AXI_DATA_WIDTH-1:0] wmask;
    wire                          aw_hs;
    wire                          w_hs;
    reg  [1:0]                    rstate = RDRESET;
    reg  [1:0]                    rnext;
    reg  [C_S_AXI_DATA_WIDTH-1:0] rdata;
    wire                          ar_hs;
    wire [ADDR_BITS-1:0]          raddr;
    // internal registers
    reg                           int_ap_idle;
    reg                           int_ap_ready = 1'b0;
    wire                          task_ap_ready;
    reg                           int_ap_done = 1'b0;
    wire                          task_ap_done;
    reg                           int_task_ap_done = 1'b0;
    reg                           int_ap_start = 1'b0;
    reg                           int_interrupt = 1'b0;
    reg                           int_auto_restart = 1'b0;
    reg                           auto_restart_status = 1'b0;
    wire                          auto_restart_done;
    reg                           int_gie = 1'b0;
    reg  [1:0]                    int_ier = 2'b0;
    reg  [1:0]                    int_isr = 2'b0;
    // memory signals
    wire [5:0]                    int_bnr_range_weight_table_address0;
    wire                          int_bnr_range_weight_table_ce0;
    wire [31:0]                   int_bnr_range_weight_table_q0;
    wire [5:0]                    int_bnr_range_weight_table_address1;
    wire                          int_bnr_range_weight_table_ce1;
    wire                          int_bnr_range_weight_table_we1;
    wire [3:0]                    int_bnr_range_weight_table_be1;
    wire [31:0]                   int_bnr_range_weight_table_d1;
    wire [31:0]                   int_bnr_range_weight_table_q1;
    reg                           int_bnr_range_weight_table_read;
    reg                           int_bnr_range_weight_table_write;
    reg  [1:0]                    int_bnr_range_weight_table_shift0;
    wire [6:0]                    int_isp_cfg_address0;
    wire                          int_isp_cfg_ce0;
    wire [31:0]                   int_isp_cfg_q0;
    wire [6:0]                    int_isp_cfg_address1;
    wire                          int_isp_cfg_ce1;
    wire                          int_isp_cfg_we1;
    wire [3:0]                    int_isp_cfg_be1;
    wire [31:0]                   int_isp_cfg_d1;
    wire [31:0]                   int_isp_cfg_q1;
    reg                           int_isp_cfg_read;
    reg                           int_isp_cfg_write;
    wire [5:0]                    int_drc_lut_table_address0;
    wire                          int_drc_lut_table_ce0;
    wire [31:0]                   int_drc_lut_table_q0;
    wire [5:0]                    int_drc_lut_table_address1;
    wire                          int_drc_lut_table_ce1;
    wire                          int_drc_lut_table_we1;
    wire [3:0]                    int_drc_lut_table_be1;
    wire [31:0]                   int_drc_lut_table_d1;
    wire [31:0]                   int_drc_lut_table_q1;
    reg                           int_drc_lut_table_read;
    reg                           int_drc_lut_table_write;
    reg  [1:0]                    int_drc_lut_table_shift0;
    wire [5:0]                    int_tdn_alpha_lut_address0;
    wire                          int_tdn_alpha_lut_ce0;
    wire [31:0]                   int_tdn_alpha_lut_q0;
    wire [5:0]                    int_tdn_alpha_lut_address1;
    wire                          int_tdn_alpha_lut_ce1;
    wire                          int_tdn_alpha_lut_we1;
    wire [3:0]                    int_tdn_alpha_lut_be1;
    wire [31:0]                   int_tdn_alpha_lut_d1;
    wire [31:0]                   int_tdn_alpha_lut_q1;
    reg                           int_tdn_alpha_lut_read;
    reg                           int_tdn_alpha_lut_write;
    reg  [1:0]                    int_tdn_alpha_lut_shift0;
    wire [5:0]                    int_ynr_range_weight_table_address0;
    wire                          int_ynr_range_weight_table_ce0;
    wire [31:0]                   int_ynr_range_weight_table_q0;
    wire [5:0]                    int_ynr_range_weight_table_address1;
    wire                          int_ynr_range_weight_table_ce1;
    wire                          int_ynr_range_weight_table_we1;
    wire [3:0]                    int_ynr_range_weight_table_be1;
    wire [31:0]                   int_ynr_range_weight_table_d1;
    wire [31:0]                   int_ynr_range_weight_table_q1;
    reg                           int_ynr_range_weight_table_read;
    reg                           int_ynr_range_weight_table_write;
    reg  [1:0]                    int_ynr_range_weight_table_shift0;
    wire [5:0]                    int_stat_out_address0;
    wire                          int_stat_out_ce0;
    wire [3:0]                    int_stat_out_be0;
    wire [31:0]                   int_stat_out_d0;
    wire [5:0]                    int_stat_out_address1;
    wire                          int_stat_out_ce1;
    wire [31:0]                   int_stat_out_q1;
    reg                           int_stat_out_read;
    reg                           int_stat_out_write;
    wire [8:0]                    int_lsc_grid_gain_table_address0;
    wire                          int_lsc_grid_gain_table_ce0;
    wire [3:0]                    int_lsc_grid_gain_table_be0;
    wire [31:0]                   int_lsc_grid_gain_table_d0;
    wire [31:0]                   int_lsc_grid_gain_table_q0;
    wire [8:0]                    int_lsc_grid_gain_table_address1;
    wire                          int_lsc_grid_gain_table_ce1;
    wire                          int_lsc_grid_gain_table_we1;
    wire [3:0]                    int_lsc_grid_gain_table_be1;
    wire [31:0]                   int_lsc_grid_gain_table_d1;
    wire [31:0]                   int_lsc_grid_gain_table_q1;
    reg                           int_lsc_grid_gain_table_read;
    reg                           int_lsc_grid_gain_table_write;
    reg  [0:0]                    int_lsc_grid_gain_table_shift0;
    wire [7:0]                    int_gamma_lut_table_address0;
    wire                          int_gamma_lut_table_ce0;
    wire [31:0]                   int_gamma_lut_table_q0;
    wire [7:0]                    int_gamma_lut_table_address1;
    wire                          int_gamma_lut_table_ce1;
    wire                          int_gamma_lut_table_we1;
    wire [3:0]                    int_gamma_lut_table_be1;
    wire [31:0]                   int_gamma_lut_table_d1;
    wire [31:0]                   int_gamma_lut_table_q1;
    reg                           int_gamma_lut_table_read;
    reg                           int_gamma_lut_table_write;
    reg  [1:0]                    int_gamma_lut_table_shift0;
    wire [8:0]                    int_osd_ram_address0;
    wire                          int_osd_ram_ce0;
    wire [31:0]                   int_osd_ram_q0;
    wire [8:0]                    int_osd_ram_address1;
    wire                          int_osd_ram_ce1;
    wire                          int_osd_ram_we1;
    wire [3:0]                    int_osd_ram_be1;
    wire [31:0]                   int_osd_ram_d1;
    wire [31:0]                   int_osd_ram_q1;
    reg                           int_osd_ram_read;
    reg                           int_osd_ram_write;
    reg  [1:0]                    int_osd_ram_shift0;
    wire [9:0]                    int_stat_ae_out_hist_address0;
    wire                          int_stat_ae_out_hist_ce0;
    wire [4:0]                    int_stat_ae_out_hist_be0;
    wire [39:0]                   int_stat_ae_out_hist_d0;
    wire [9:0]                    int_stat_ae_out_hist_address1;
    wire                          int_stat_ae_out_hist_ce1;
    wire [39:0]                   int_stat_ae_out_hist_q1;
    reg                           int_stat_ae_out_hist_read;
    reg                           int_stat_ae_out_hist_write;
    reg  [0:0]                    int_stat_ae_out_hist_shift1;
    wire [8:0]                    int_osd_ram_1_address0;
    wire                          int_osd_ram_1_ce0;
    wire [31:0]                   int_osd_ram_1_q0;
    wire [8:0]                    int_osd_ram_1_address1;
    wire                          int_osd_ram_1_ce1;
    wire                          int_osd_ram_1_we1;
    wire [3:0]                    int_osd_ram_1_be1;
    wire [31:0]                   int_osd_ram_1_d1;
    wire [31:0]                   int_osd_ram_1_q1;
    reg                           int_osd_ram_1_read;
    reg                           int_osd_ram_1_write;
    reg  [1:0]                    int_osd_ram_1_shift0;

//------------------------Instantiation------------------
// int_bnr_range_weight_table
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 64 )
) int_bnr_range_weight_table (
    .clk0      ( ACLK ),
    .address0  ( int_bnr_range_weight_table_address0 ),
    .ce0       ( int_bnr_range_weight_table_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {5{1'b0}} ),
    .q0        ( int_bnr_range_weight_table_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_bnr_range_weight_table_address1 ),
    .ce1       ( int_bnr_range_weight_table_ce1 ),
    .we1       ( int_bnr_range_weight_table_be1 ),
    .d1        ( int_bnr_range_weight_table_d1 ),
    .q1        ( int_bnr_range_weight_table_q1 )
);
// int_isp_cfg
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 91 )
) int_isp_cfg (
    .clk0      ( ACLK ),
    .address0  ( int_isp_cfg_address0 ),
    .ce0       ( int_isp_cfg_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {32{1'b0}} ),
    .q0        ( int_isp_cfg_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_isp_cfg_address1 ),
    .ce1       ( int_isp_cfg_ce1 ),
    .we1       ( int_isp_cfg_be1 ),
    .d1        ( int_isp_cfg_d1 ),
    .q1        ( int_isp_cfg_q1 )
);
// int_drc_lut_table
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 64 )
) int_drc_lut_table (
    .clk0      ( ACLK ),
    .address0  ( int_drc_lut_table_address0 ),
    .ce0       ( int_drc_lut_table_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {8{1'b0}} ),
    .q0        ( int_drc_lut_table_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_drc_lut_table_address1 ),
    .ce1       ( int_drc_lut_table_ce1 ),
    .we1       ( int_drc_lut_table_be1 ),
    .d1        ( int_drc_lut_table_d1 ),
    .q1        ( int_drc_lut_table_q1 )
);
// int_tdn_alpha_lut
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 64 )
) int_tdn_alpha_lut (
    .clk0      ( ACLK ),
    .address0  ( int_tdn_alpha_lut_address0 ),
    .ce0       ( int_tdn_alpha_lut_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {8{1'b0}} ),
    .q0        ( int_tdn_alpha_lut_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_tdn_alpha_lut_address1 ),
    .ce1       ( int_tdn_alpha_lut_ce1 ),
    .we1       ( int_tdn_alpha_lut_be1 ),
    .d1        ( int_tdn_alpha_lut_d1 ),
    .q1        ( int_tdn_alpha_lut_q1 )
);
// int_ynr_range_weight_table
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 64 )
) int_ynr_range_weight_table (
    .clk0      ( ACLK ),
    .address0  ( int_ynr_range_weight_table_address0 ),
    .ce0       ( int_ynr_range_weight_table_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {5{1'b0}} ),
    .q0        ( int_ynr_range_weight_table_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_ynr_range_weight_table_address1 ),
    .ce1       ( int_ynr_range_weight_table_ce1 ),
    .we1       ( int_ynr_range_weight_table_be1 ),
    .d1        ( int_ynr_range_weight_table_d1 ),
    .q1        ( int_ynr_range_weight_table_q1 )
);
// int_stat_out
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "S2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 36 )
) int_stat_out (
    .clk0      ( ACLK ),
    .address0  ( int_stat_out_address0 ),
    .ce0       ( int_stat_out_ce0 ),
    .we0       ( int_stat_out_be0 ),
    .d0        ( int_stat_out_d0 ),
    .q0        (  ),
    .clk1      ( ACLK ),
    .address1  ( int_stat_out_address1 ),
    .ce1       ( int_stat_out_ce1 ),
    .we1       ( {4{1'b0}} ),
    .d1        ( {32{1'b0}} ),
    .q1        ( int_stat_out_q1 )
);
// int_lsc_grid_gain_table
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "T2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 384 )
) int_lsc_grid_gain_table (
    .clk0      ( ACLK ),
    .address0  ( int_lsc_grid_gain_table_address0 ),
    .ce0       ( int_lsc_grid_gain_table_ce0 ),
    .we0       ( int_lsc_grid_gain_table_be0 ),
    .d0        ( int_lsc_grid_gain_table_d0 ),
    .q0        ( int_lsc_grid_gain_table_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_lsc_grid_gain_table_address1 ),
    .ce1       ( int_lsc_grid_gain_table_ce1 ),
    .we1       ( int_lsc_grid_gain_table_be1 ),
    .d1        ( int_lsc_grid_gain_table_d1 ),
    .q1        ( int_lsc_grid_gain_table_q1 )
);
// int_gamma_lut_table
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 192 )
) int_gamma_lut_table (
    .clk0      ( ACLK ),
    .address0  ( int_gamma_lut_table_address0 ),
    .ce0       ( int_gamma_lut_table_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {8{1'b0}} ),
    .q0        ( int_gamma_lut_table_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_gamma_lut_table_address1 ),
    .ce1       ( int_gamma_lut_table_ce1 ),
    .we1       ( int_gamma_lut_table_be1 ),
    .d1        ( int_gamma_lut_table_d1 ),
    .q1        ( int_gamma_lut_table_q1 )
);
// int_osd_ram
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 512 )
) int_osd_ram (
    .clk0      ( ACLK ),
    .address0  ( int_osd_ram_address0 ),
    .ce0       ( int_osd_ram_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {8{1'b0}} ),
    .q0        ( int_osd_ram_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_osd_ram_address1 ),
    .ce1       ( int_osd_ram_ce1 ),
    .we1       ( int_osd_ram_be1 ),
    .d1        ( int_osd_ram_d1 ),
    .q1        ( int_osd_ram_q1 )
);
// int_stat_ae_out_hist
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "S2P" ),
    .BYTES     ( 5 ),
    .DEPTH     ( 1024 )
) int_stat_ae_out_hist (
    .clk0      ( ACLK ),
    .address0  ( int_stat_ae_out_hist_address0 ),
    .ce0       ( int_stat_ae_out_hist_ce0 ),
    .we0       ( int_stat_ae_out_hist_be0 ),
    .d0        ( int_stat_ae_out_hist_d0 ),
    .q0        (  ),
    .clk1      ( ACLK ),
    .address1  ( int_stat_ae_out_hist_address1 ),
    .ce1       ( int_stat_ae_out_hist_ce1 ),
    .we1       ( {5{1'b0}} ),
    .d1        ( {36{1'b0}} ),
    .q1        ( int_stat_ae_out_hist_q1 )
);
// int_osd_ram_1
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 512 )
) int_osd_ram_1 (
    .clk0      ( ACLK ),
    .address0  ( int_osd_ram_1_address0 ),
    .ce0       ( int_osd_ram_1_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {8{1'b0}} ),
    .q0        ( int_osd_ram_1_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_osd_ram_1_address1 ),
    .ce1       ( int_osd_ram_1_ce1 ),
    .we1       ( int_osd_ram_1_be1 ),
    .d1        ( int_osd_ram_1_d1 ),
    .q1        ( int_osd_ram_1_q1 )
);


//------------------------AXI write fsm------------------
assign AWREADY = (wstate == WRIDLE);
assign WREADY  = (wstate == WRDATA) && (!ar_hs);
assign BRESP   = 2'b00;  // OKAY
assign BVALID  = (wstate == WRRESP);
assign wmask   = { {8{WSTRB[3]}}, {8{WSTRB[2]}}, {8{WSTRB[1]}}, {8{WSTRB[0]}} };
assign aw_hs   = AWVALID & AWREADY;
assign w_hs    = WVALID & WREADY;

// wstate
always @(posedge ACLK) begin
    if (ARESET)
        wstate <= WRRESET;
    else if (ACLK_EN)
        wstate <= wnext;
end

// wnext
always @(*) begin
    case (wstate)
        WRIDLE:
            if (AWVALID)
                wnext = WRDATA;
            else
                wnext = WRIDLE;
        WRDATA:
            if (w_hs)
                wnext = WRRESP;
            else
                wnext = WRDATA;
        WRRESP:
            if (BREADY)
                wnext = WRIDLE;
            else
                wnext = WRRESP;
        default:
            wnext = WRIDLE;
    endcase
end

// waddr
always @(posedge ACLK) begin
    if (ACLK_EN) begin
        if (aw_hs)
            waddr <= AWADDR[ADDR_BITS-1:0];
    end
end

//------------------------AXI read fsm-------------------
assign ARREADY = (rstate == RDIDLE);
assign RDATA   = rdata;
assign RRESP   = 2'b00;  // OKAY
assign RVALID  = (rstate == RDDATA) & !int_bnr_range_weight_table_read & !int_isp_cfg_read & !int_drc_lut_table_read & !int_tdn_alpha_lut_read & !int_ynr_range_weight_table_read & !int_stat_out_read & !int_lsc_grid_gain_table_read & !int_gamma_lut_table_read & !int_osd_ram_read & !int_stat_ae_out_hist_read & !int_osd_ram_1_read;
assign ar_hs   = ARVALID & ARREADY;
assign raddr   = ARADDR[ADDR_BITS-1:0];

// rstate
always @(posedge ACLK) begin
    if (ARESET)
        rstate <= RDRESET;
    else if (ACLK_EN)
        rstate <= rnext;
end

// rnext
always @(*) begin
    case (rstate)
        RDIDLE:
            if (ARVALID)
                rnext = RDDATA;
            else
                rnext = RDIDLE;
        RDDATA:
            if (RREADY & RVALID)
                rnext = RDIDLE;
            else
                rnext = RDDATA;
        default:
            rnext = RDIDLE;
    endcase
end

// rdata
always @(posedge ACLK) begin
    if (ACLK_EN) begin
        if (ar_hs) begin
            rdata <= 'b0;
            case (raddr)
                ADDR_AP_CTRL: begin
                    rdata[0] <= int_ap_start;
                    rdata[1] <= int_task_ap_done;
                    rdata[2] <= int_ap_idle;
                    rdata[3] <= int_ap_ready;
                    rdata[7] <= int_auto_restart;
                    rdata[9] <= int_interrupt;
                end
                ADDR_GIE: begin
                    rdata <= int_gie;
                end
                ADDR_IER: begin
                    rdata <= int_ier;
                end
                ADDR_ISR: begin
                    rdata <= int_isr;
                end
            endcase
        end
        else if (int_bnr_range_weight_table_read) begin
            rdata <= int_bnr_range_weight_table_q1;
        end
        else if (int_isp_cfg_read) begin
            rdata <= int_isp_cfg_q1;
        end
        else if (int_drc_lut_table_read) begin
            rdata <= int_drc_lut_table_q1;
        end
        else if (int_tdn_alpha_lut_read) begin
            rdata <= int_tdn_alpha_lut_q1;
        end
        else if (int_ynr_range_weight_table_read) begin
            rdata <= int_ynr_range_weight_table_q1;
        end
        else if (int_stat_out_read) begin
            rdata <= int_stat_out_q1;
        end
        else if (int_lsc_grid_gain_table_read) begin
            rdata <= int_lsc_grid_gain_table_q1;
        end
        else if (int_gamma_lut_table_read) begin
            rdata <= int_gamma_lut_table_q1;
        end
        else if (int_osd_ram_read) begin
            rdata <= int_osd_ram_q1;
        end
        else if (int_stat_ae_out_hist_read) begin
            rdata <= int_stat_ae_out_hist_q1 >> (int_stat_ae_out_hist_shift1 * 32);
        end
        else if (int_osd_ram_1_read) begin
            rdata <= int_osd_ram_1_q1;
        end
    end
end


//------------------------Register logic-----------------
assign interrupt         = int_interrupt;
assign ap_start          = int_ap_start;
assign task_ap_done      = (ap_done && !auto_restart_status) || auto_restart_done;
assign task_ap_ready     = ap_ready && !int_auto_restart;
assign auto_restart_done = auto_restart_status && (ap_idle && !int_ap_idle);
// int_interrupt
always @(posedge ACLK) begin
    if (ARESET)
        int_interrupt <= 1'b0;
    else if (ACLK_EN) begin
        if (int_gie && (|int_isr))
            int_interrupt <= 1'b1;
        else
            int_interrupt <= 1'b0;
    end
end

// int_ap_start
always @(posedge ACLK) begin
    if (ARESET)
        int_ap_start <= 1'b0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_AP_CTRL && WSTRB[0] && WDATA[0])
            int_ap_start <= 1'b1;
        else if (ap_ready)
            int_ap_start <= int_auto_restart; // clear on handshake/auto restart
    end
end

// int_ap_done
always @(posedge ACLK) begin
    if (ARESET)
        int_ap_done <= 1'b0;
    else if (ACLK_EN) begin
            int_ap_done <= ap_done;
    end
end

// int_task_ap_done
always @(posedge ACLK) begin
    if (ARESET)
        int_task_ap_done <= 1'b0;
    else if (ACLK_EN) begin
        if (task_ap_done)
            int_task_ap_done <= 1'b1;
        else if (ar_hs && raddr == ADDR_AP_CTRL)
            int_task_ap_done <= 1'b0; // clear on read
    end
end

// int_ap_idle
always @(posedge ACLK) begin
    if (ARESET)
        int_ap_idle <= 1'b0;
    else if (ACLK_EN) begin
            int_ap_idle <= ap_idle;
    end
end

// int_ap_ready
always @(posedge ACLK) begin
    if (ARESET)
        int_ap_ready <= 1'b0;
    else if (ACLK_EN) begin
        if (task_ap_ready)
            int_ap_ready <= 1'b1;
        else if (ar_hs && raddr == ADDR_AP_CTRL)
            int_ap_ready <= 1'b0;
    end
end

// int_auto_restart
always @(posedge ACLK) begin
    if (ARESET)
        int_auto_restart <= 1'b0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_AP_CTRL && WSTRB[0])
            int_auto_restart <=  WDATA[7];
    end
end

// auto_restart_status
always @(posedge ACLK) begin
    if (ARESET)
        auto_restart_status <= 1'b0;
    else if (ACLK_EN) begin
        if (int_auto_restart)
            auto_restart_status <= 1'b1;
        else if (ap_idle)
            auto_restart_status <= 1'b0;
    end
end

// int_gie
always @(posedge ACLK) begin
    if (ARESET)
        int_gie <= 1'b0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_GIE && WSTRB[0])
            int_gie <= WDATA[0];
    end
end

// int_ier
always @(posedge ACLK) begin
    if (ARESET)
        int_ier <= 1'b0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_IER && WSTRB[0])
            int_ier <= WDATA[1:0];
    end
end

// int_isr[0]
always @(posedge ACLK) begin
    if (ARESET)
        int_isr[0] <= 1'b0;
    else if (ACLK_EN) begin
        if (int_ier[0] & ap_done)
            int_isr[0] <= 1'b1;
        else if (ar_hs && raddr == ADDR_ISR)
            int_isr[0] <= 1'b0; // clear on read
    end
end

// int_isr[1]
always @(posedge ACLK) begin
    if (ARESET)
        int_isr[1] <= 1'b0;
    else if (ACLK_EN) begin
        if (int_ier[1] & ap_ready)
            int_isr[1] <= 1'b1;
        else if (ar_hs && raddr == ADDR_ISR)
            int_isr[1] <= 1'b0; // clear on read
    end
end

//synthesis translate_off
always @(posedge ACLK) begin
    if (ACLK_EN) begin
        if (int_gie & ~int_isr[0] & int_ier[0] & ap_done)
            $display ("// Interrupt Monitor : interrupt for ap_done detected @ \"%0t\"", $time);
        if (int_gie & ~int_isr[1] & int_ier[1] & ap_ready)
            $display ("// Interrupt Monitor : interrupt for ap_ready detected @ \"%0t\"", $time);
    end
end
//synthesis translate_on

//------------------------Memory logic-------------------
// bnr_range_weight_table
assign int_bnr_range_weight_table_address0 = bnr_range_weight_table_address0 >> 2;
assign int_bnr_range_weight_table_ce0      = bnr_range_weight_table_ce0;
assign bnr_range_weight_table_q0           = int_bnr_range_weight_table_q0 >> (int_bnr_range_weight_table_shift0 * 8);
assign int_bnr_range_weight_table_address1 = ar_hs? raddr[7:2] : waddr[7:2];
assign int_bnr_range_weight_table_ce1      = ar_hs | (int_bnr_range_weight_table_write & WVALID);
assign int_bnr_range_weight_table_we1      = int_bnr_range_weight_table_write & w_hs;
assign int_bnr_range_weight_table_be1      = int_bnr_range_weight_table_we1 ? WSTRB : 'b0;
assign int_bnr_range_weight_table_d1       = WDATA;
// isp_cfg
assign int_isp_cfg_address0                = isp_cfg_address0;
assign int_isp_cfg_ce0                     = isp_cfg_ce0;
assign isp_cfg_q0                          = int_isp_cfg_q0;
assign int_isp_cfg_address1                = ar_hs? raddr[8:2] : waddr[8:2];
assign int_isp_cfg_ce1                     = ar_hs | (int_isp_cfg_write & WVALID);
assign int_isp_cfg_we1                     = int_isp_cfg_write & w_hs;
assign int_isp_cfg_be1                     = int_isp_cfg_we1 ? WSTRB : 'b0;
assign int_isp_cfg_d1                      = WDATA;
// drc_lut_table
assign int_drc_lut_table_address0          = drc_lut_table_address0 >> 2;
assign int_drc_lut_table_ce0               = drc_lut_table_ce0;
assign drc_lut_table_q0                    = int_drc_lut_table_q0 >> (int_drc_lut_table_shift0 * 8);
assign int_drc_lut_table_address1          = ar_hs? raddr[7:2] : waddr[7:2];
assign int_drc_lut_table_ce1               = ar_hs | (int_drc_lut_table_write & WVALID);
assign int_drc_lut_table_we1               = int_drc_lut_table_write & w_hs;
assign int_drc_lut_table_be1               = int_drc_lut_table_we1 ? WSTRB : 'b0;
assign int_drc_lut_table_d1                = WDATA;
// tdn_alpha_lut
assign int_tdn_alpha_lut_address0          = tdn_alpha_lut_address0 >> 2;
assign int_tdn_alpha_lut_ce0               = tdn_alpha_lut_ce0;
assign tdn_alpha_lut_q0                    = int_tdn_alpha_lut_q0 >> (int_tdn_alpha_lut_shift0 * 8);
assign int_tdn_alpha_lut_address1          = ar_hs? raddr[7:2] : waddr[7:2];
assign int_tdn_alpha_lut_ce1               = ar_hs | (int_tdn_alpha_lut_write & WVALID);
assign int_tdn_alpha_lut_we1               = int_tdn_alpha_lut_write & w_hs;
assign int_tdn_alpha_lut_be1               = int_tdn_alpha_lut_we1 ? WSTRB : 'b0;
assign int_tdn_alpha_lut_d1                = WDATA;
// ynr_range_weight_table
assign int_ynr_range_weight_table_address0 = ynr_range_weight_table_address0 >> 2;
assign int_ynr_range_weight_table_ce0      = ynr_range_weight_table_ce0;
assign ynr_range_weight_table_q0           = int_ynr_range_weight_table_q0 >> (int_ynr_range_weight_table_shift0 * 8);
assign int_ynr_range_weight_table_address1 = ar_hs? raddr[7:2] : waddr[7:2];
assign int_ynr_range_weight_table_ce1      = ar_hs | (int_ynr_range_weight_table_write & WVALID);
assign int_ynr_range_weight_table_we1      = int_ynr_range_weight_table_write & w_hs;
assign int_ynr_range_weight_table_be1      = int_ynr_range_weight_table_we1 ? WSTRB : 'b0;
assign int_ynr_range_weight_table_d1       = WDATA;
// stat_out
assign int_stat_out_address0               = stat_out_address0;
assign int_stat_out_ce0                    = stat_out_ce0;
assign int_stat_out_be0                    = {4{stat_out_we0}};
assign int_stat_out_d0                     = stat_out_d0;
assign int_stat_out_address1               = ar_hs? raddr[7:2] : waddr[7:2];
assign int_stat_out_ce1                    = ar_hs | (int_stat_out_write & WVALID);
// lsc_grid_gain_table
assign int_lsc_grid_gain_table_address0    = lsc_grid_gain_table_address0 >> 1;
assign int_lsc_grid_gain_table_ce0         = lsc_grid_gain_table_ce0;
assign int_lsc_grid_gain_table_address1    = ar_hs? raddr[10:2] : waddr[10:2];
assign int_lsc_grid_gain_table_ce1         = ar_hs | (int_lsc_grid_gain_table_write & WVALID);
assign int_lsc_grid_gain_table_we1         = int_lsc_grid_gain_table_write & w_hs;
assign int_lsc_grid_gain_table_be1         = int_lsc_grid_gain_table_we1 ? WSTRB : 'b0;
assign int_lsc_grid_gain_table_d1          = WDATA;
// gamma_lut_table
assign int_gamma_lut_table_address0        = gamma_lut_table_address0 >> 2;
assign int_gamma_lut_table_ce0             = gamma_lut_table_ce0;
assign gamma_lut_table_q0                  = int_gamma_lut_table_q0 >> (int_gamma_lut_table_shift0 * 8);
assign int_gamma_lut_table_address1        = ar_hs? raddr[9:2] : waddr[9:2];
assign int_gamma_lut_table_ce1             = ar_hs | (int_gamma_lut_table_write & WVALID);
assign int_gamma_lut_table_we1             = int_gamma_lut_table_write & w_hs;
assign int_gamma_lut_table_be1             = int_gamma_lut_table_we1 ? WSTRB : 'b0;
assign int_gamma_lut_table_d1              = WDATA;
// osd_ram
assign int_osd_ram_address0                = osd_ram_address0 >> 2;
assign int_osd_ram_ce0                     = osd_ram_ce0;
assign osd_ram_q0                          = int_osd_ram_q0 >> (int_osd_ram_shift0 * 8);
assign int_osd_ram_address1                = ar_hs? raddr[10:2] : waddr[10:2];
assign int_osd_ram_ce1                     = ar_hs | (int_osd_ram_write & WVALID);
assign int_osd_ram_we1                     = int_osd_ram_write & w_hs;
assign int_osd_ram_be1                     = int_osd_ram_we1 ? WSTRB : 'b0;
assign int_osd_ram_d1                      = WDATA;
// stat_ae_out_hist
assign int_stat_ae_out_hist_address0       = stat_ae_out_hist_address0;
assign int_stat_ae_out_hist_ce0            = stat_ae_out_hist_ce0;
assign int_stat_ae_out_hist_be0            = {5{stat_ae_out_hist_we0}};
assign int_stat_ae_out_hist_d0             = stat_ae_out_hist_d0;
assign int_stat_ae_out_hist_address1       = ar_hs? raddr[12:3] : waddr[12:3];
assign int_stat_ae_out_hist_ce1            = ar_hs | (int_stat_ae_out_hist_write & WVALID);
// osd_ram_1
assign int_osd_ram_1_address0              = osd_ram_1_address0 >> 2;
assign int_osd_ram_1_ce0                   = osd_ram_1_ce0;
assign osd_ram_1_q0                        = int_osd_ram_1_q0 >> (int_osd_ram_1_shift0 * 8);
assign int_osd_ram_1_address1              = ar_hs? raddr[10:2] : waddr[10:2];
assign int_osd_ram_1_ce1                   = ar_hs | (int_osd_ram_1_write & WVALID);
assign int_osd_ram_1_we1                   = int_osd_ram_1_write & w_hs;
assign int_osd_ram_1_be1                   = int_osd_ram_1_we1 ? WSTRB : 'b0;
assign int_osd_ram_1_d1                    = WDATA;
// int_bnr_range_weight_table_read
always @(posedge ACLK) begin
    if (ARESET)
        int_bnr_range_weight_table_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_BNR_RANGE_WEIGHT_TABLE_BASE && raddr <= ADDR_BNR_RANGE_WEIGHT_TABLE_HIGH)
            int_bnr_range_weight_table_read <= 1'b1;
        else
            int_bnr_range_weight_table_read <= 1'b0;
    end
end

// int_bnr_range_weight_table_write
always @(posedge ACLK) begin
    if (ARESET)
        int_bnr_range_weight_table_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_BNR_RANGE_WEIGHT_TABLE_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_BNR_RANGE_WEIGHT_TABLE_HIGH)
            int_bnr_range_weight_table_write <= 1'b1;
        else if (w_hs)
            int_bnr_range_weight_table_write <= 1'b0;
    end
end

// int_bnr_range_weight_table_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_bnr_range_weight_table_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (bnr_range_weight_table_ce0)
            int_bnr_range_weight_table_shift0 <= bnr_range_weight_table_address0[1:0];
    end
end

// int_isp_cfg_read
always @(posedge ACLK) begin
    if (ARESET)
        int_isp_cfg_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_ISP_CFG_BASE && raddr <= ADDR_ISP_CFG_HIGH)
            int_isp_cfg_read <= 1'b1;
        else
            int_isp_cfg_read <= 1'b0;
    end
end

// int_isp_cfg_write
always @(posedge ACLK) begin
    if (ARESET)
        int_isp_cfg_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_ISP_CFG_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_ISP_CFG_HIGH)
            int_isp_cfg_write <= 1'b1;
        else if (w_hs)
            int_isp_cfg_write <= 1'b0;
    end
end

// int_drc_lut_table_read
always @(posedge ACLK) begin
    if (ARESET)
        int_drc_lut_table_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_DRC_LUT_TABLE_BASE && raddr <= ADDR_DRC_LUT_TABLE_HIGH)
            int_drc_lut_table_read <= 1'b1;
        else
            int_drc_lut_table_read <= 1'b0;
    end
end

// int_drc_lut_table_write
always @(posedge ACLK) begin
    if (ARESET)
        int_drc_lut_table_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_DRC_LUT_TABLE_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_DRC_LUT_TABLE_HIGH)
            int_drc_lut_table_write <= 1'b1;
        else if (w_hs)
            int_drc_lut_table_write <= 1'b0;
    end
end

// int_drc_lut_table_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_drc_lut_table_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (drc_lut_table_ce0)
            int_drc_lut_table_shift0 <= drc_lut_table_address0[1:0];
    end
end

// int_tdn_alpha_lut_read
always @(posedge ACLK) begin
    if (ARESET)
        int_tdn_alpha_lut_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_TDN_ALPHA_LUT_BASE && raddr <= ADDR_TDN_ALPHA_LUT_HIGH)
            int_tdn_alpha_lut_read <= 1'b1;
        else
            int_tdn_alpha_lut_read <= 1'b0;
    end
end

// int_tdn_alpha_lut_write
always @(posedge ACLK) begin
    if (ARESET)
        int_tdn_alpha_lut_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_TDN_ALPHA_LUT_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_TDN_ALPHA_LUT_HIGH)
            int_tdn_alpha_lut_write <= 1'b1;
        else if (w_hs)
            int_tdn_alpha_lut_write <= 1'b0;
    end
end

// int_tdn_alpha_lut_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_tdn_alpha_lut_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (tdn_alpha_lut_ce0)
            int_tdn_alpha_lut_shift0 <= tdn_alpha_lut_address0[1:0];
    end
end

// int_ynr_range_weight_table_read
always @(posedge ACLK) begin
    if (ARESET)
        int_ynr_range_weight_table_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_YNR_RANGE_WEIGHT_TABLE_BASE && raddr <= ADDR_YNR_RANGE_WEIGHT_TABLE_HIGH)
            int_ynr_range_weight_table_read <= 1'b1;
        else
            int_ynr_range_weight_table_read <= 1'b0;
    end
end

// int_ynr_range_weight_table_write
always @(posedge ACLK) begin
    if (ARESET)
        int_ynr_range_weight_table_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_YNR_RANGE_WEIGHT_TABLE_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_YNR_RANGE_WEIGHT_TABLE_HIGH)
            int_ynr_range_weight_table_write <= 1'b1;
        else if (w_hs)
            int_ynr_range_weight_table_write <= 1'b0;
    end
end

// int_ynr_range_weight_table_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_ynr_range_weight_table_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (ynr_range_weight_table_ce0)
            int_ynr_range_weight_table_shift0 <= ynr_range_weight_table_address0[1:0];
    end
end

// int_stat_out_read
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_out_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_STAT_OUT_BASE && raddr <= ADDR_STAT_OUT_HIGH)
            int_stat_out_read <= 1'b1;
        else
            int_stat_out_read <= 1'b0;
    end
end

// int_lsc_grid_gain_table_read
always @(posedge ACLK) begin
    if (ARESET)
        int_lsc_grid_gain_table_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_LSC_GRID_GAIN_TABLE_BASE && raddr <= ADDR_LSC_GRID_GAIN_TABLE_HIGH)
            int_lsc_grid_gain_table_read <= 1'b1;
        else
            int_lsc_grid_gain_table_read <= 1'b0;
    end
end

// int_lsc_grid_gain_table_write
always @(posedge ACLK) begin
    if (ARESET)
        int_lsc_grid_gain_table_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_LSC_GRID_GAIN_TABLE_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_LSC_GRID_GAIN_TABLE_HIGH)
            int_lsc_grid_gain_table_write <= 1'b1;
        else if (w_hs)
            int_lsc_grid_gain_table_write <= 1'b0;
    end
end

// int_lsc_grid_gain_table_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_lsc_grid_gain_table_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (lsc_grid_gain_table_ce0)
            int_lsc_grid_gain_table_shift0 <= lsc_grid_gain_table_address0[0];
    end
end

// int_gamma_lut_table_read
always @(posedge ACLK) begin
    if (ARESET)
        int_gamma_lut_table_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_GAMMA_LUT_TABLE_BASE && raddr <= ADDR_GAMMA_LUT_TABLE_HIGH)
            int_gamma_lut_table_read <= 1'b1;
        else
            int_gamma_lut_table_read <= 1'b0;
    end
end

// int_gamma_lut_table_write
always @(posedge ACLK) begin
    if (ARESET)
        int_gamma_lut_table_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_GAMMA_LUT_TABLE_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_GAMMA_LUT_TABLE_HIGH)
            int_gamma_lut_table_write <= 1'b1;
        else if (w_hs)
            int_gamma_lut_table_write <= 1'b0;
    end
end

// int_gamma_lut_table_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_gamma_lut_table_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (gamma_lut_table_ce0)
            int_gamma_lut_table_shift0 <= gamma_lut_table_address0[1:0];
    end
end

// int_osd_ram_read
always @(posedge ACLK) begin
    if (ARESET)
        int_osd_ram_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_OSD_RAM_BASE && raddr <= ADDR_OSD_RAM_HIGH)
            int_osd_ram_read <= 1'b1;
        else
            int_osd_ram_read <= 1'b0;
    end
end

// int_osd_ram_write
always @(posedge ACLK) begin
    if (ARESET)
        int_osd_ram_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_OSD_RAM_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_OSD_RAM_HIGH)
            int_osd_ram_write <= 1'b1;
        else if (w_hs)
            int_osd_ram_write <= 1'b0;
    end
end

// int_osd_ram_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_osd_ram_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (osd_ram_ce0)
            int_osd_ram_shift0 <= osd_ram_address0[1:0];
    end
end

// int_stat_ae_out_hist_read
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_ae_out_hist_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_STAT_AE_OUT_HIST_BASE && raddr <= ADDR_STAT_AE_OUT_HIST_HIGH)
            int_stat_ae_out_hist_read <= 1'b1;
        else
            int_stat_ae_out_hist_read <= 1'b0;
    end
end

// int_stat_ae_out_hist_shift1
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_ae_out_hist_shift1 <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs)
            int_stat_ae_out_hist_shift1 <= raddr[2:2];
    end
end

// int_osd_ram_1_read
always @(posedge ACLK) begin
    if (ARESET)
        int_osd_ram_1_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_OSD_RAM_1_BASE && raddr <= ADDR_OSD_RAM_1_HIGH)
            int_osd_ram_1_read <= 1'b1;
        else
            int_osd_ram_1_read <= 1'b0;
    end
end

// int_osd_ram_1_write
always @(posedge ACLK) begin
    if (ARESET)
        int_osd_ram_1_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_OSD_RAM_1_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_OSD_RAM_1_HIGH)
            int_osd_ram_1_write <= 1'b1;
        else if (w_hs)
            int_osd_ram_1_write <= 1'b0;
    end
end

// int_osd_ram_1_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_osd_ram_1_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (osd_ram_1_ce0)
            int_osd_ram_1_shift0 <= osd_ram_1_address0[1:0];
    end
end


endmodule


`timescale 1ns/1ps

module cisp_lite_CTRL_s_axi_ram
#(parameter
    MEM_STYLE = "auto",
    MEM_TYPE  = "S2P",
    BYTES  = 4,
    DEPTH  = 256,
    AWIDTH = log2(DEPTH)
) (
    input  wire               clk0,
    input  wire [AWIDTH-1:0]  address0,
    input  wire               ce0,
    input  wire [BYTES-1:0]   we0,
    input  wire [BYTES*8-1:0] d0,
    output reg  [BYTES*8-1:0] q0,
    input  wire               clk1,
    input  wire [AWIDTH-1:0]  address1,
    input  wire               ce1,
    input  wire [BYTES-1:0]   we1,
    input  wire [BYTES*8-1:0] d1,
    output reg  [BYTES*8-1:0] q1
);
//------------------------ Parameters -------------------
localparam
    BYTE_WIDTH = 8,
    PORT0 = (MEM_TYPE == "S2P") ? "WO" : ((MEM_TYPE == "2P") ? "RO" : "RW"),
    PORT1 = (MEM_TYPE == "S2P") ? "RO" : "RW";
//------------------------Local signal-------------------
(* ram_style = MEM_STYLE*)
reg  [BYTES*8-1:0] mem[0:DEPTH-1];
wire re0, re1;
//------------------------Task and function--------------
function integer log2;
    input integer x;
    integer n, m;
begin
    n = 1;
    m = 2;
    while (m < x) begin
        n = n + 1;
        m = m * 2;
    end
    log2 = n;
end
endfunction
//------------------------Body---------------------------
generate
    if (MEM_STYLE == "hls_ultra" && PORT0 == "RW") begin
        assign re0 = ce0 & ~|we0;
    end else begin
        assign re0 = ce0;
    end
endgenerate

generate
    if (MEM_STYLE == "hls_ultra" && PORT1 == "RW") begin
        assign re1 = ce1 & ~|we1;
    end else begin
        assign re1 = ce1;
    end
endgenerate

// read port 0
generate if (PORT0 != "WO") begin
    always @(posedge clk0) begin
        if (re0) q0 <= mem[address0];
    end
end
endgenerate

// read port 1
generate if (PORT1 != "WO") begin
    always @(posedge clk1) begin
        if (re1) q1 <= mem[address1];
    end
end
endgenerate

integer i;
// write port 0
generate if (PORT0 != "RO") begin
    always @(posedge clk0) begin
        if (ce0)
        for (i = 0; i < BYTES; i = i + 1)
            if (we0[i])
                mem[address0][i*BYTE_WIDTH +: BYTE_WIDTH] <= d0[i*BYTE_WIDTH +: BYTE_WIDTH];
    end
end
endgenerate

// write port 1
generate if (PORT1 != "RO") begin
    always @(posedge clk1) begin
        if (ce1)
        for (i = 0; i < BYTES; i = i + 1)
            if (we1[i])
                mem[address1][i*BYTE_WIDTH +: BYTE_WIDTH] <= d1[i*BYTE_WIDTH +: BYTE_WIDTH];
    end
end
endgenerate

endmodule

