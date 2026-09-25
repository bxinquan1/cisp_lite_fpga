// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.1 (64-bit)
// Tool Version Limit: 2022.04
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
// CTRL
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
// 0x01ff : Memory 'bnr_color_weight_table' (256 * 5b)
//          Word n : bit [ 4: 0] - bnr_color_weight_table[4n]
//                   bit [12: 8] - bnr_color_weight_table[4n+1]
//                   bit [20:16] - bnr_color_weight_table[4n+2]
//                   bit [28:24] - bnr_color_weight_table[4n+3]
//                   others      - reserved
// 0x0200 ~
// 0x03ff : Memory 'isp_cfg' (92 * 32b)
//          Word n : bit [31:0] - isp_cfg[n]
// 0x0400 ~
// 0x04ff : Memory 'drc_lut_table' (256 * 8b)
//          Word n : bit [ 7: 0] - drc_lut_table[4n]
//                   bit [15: 8] - drc_lut_table[4n+1]
//                   bit [23:16] - drc_lut_table[4n+2]
//                   bit [31:24] - drc_lut_table[4n+3]
// 0x0500 ~
// 0x05ff : Memory 'ynr_color_weight_table' (256 * 5b)
//          Word n : bit [ 4: 0] - ynr_color_weight_table[4n]
//                   bit [12: 8] - ynr_color_weight_table[4n+1]
//                   bit [20:16] - ynr_color_weight_table[4n+2]
//                   bit [28:24] - ynr_color_weight_table[4n+3]
//                   others      - reserved
// 0x0600 ~
// 0x06ff : Memory 'tdn_alpha_lut' (256 * 8b)
//          Word n : bit [ 7: 0] - tdn_alpha_lut[4n]
//                   bit [15: 8] - tdn_alpha_lut[4n+1]
//                   bit [23:16] - tdn_alpha_lut[4n+2]
//                   bit [31:24] - tdn_alpha_lut[4n+3]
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

#define XCISP_LITE_CTRL_ADDR_AP_CTRL                     0x0000
#define XCISP_LITE_CTRL_ADDR_GIE                         0x0004
#define XCISP_LITE_CTRL_ADDR_IER                         0x0008
#define XCISP_LITE_CTRL_ADDR_ISR                         0x000c
#define XCISP_LITE_CTRL_ADDR_BNR_COLOR_WEIGHT_TABLE_BASE 0x0100
#define XCISP_LITE_CTRL_ADDR_BNR_COLOR_WEIGHT_TABLE_HIGH 0x01ff
#define XCISP_LITE_CTRL_WIDTH_BNR_COLOR_WEIGHT_TABLE     5
#define XCISP_LITE_CTRL_DEPTH_BNR_COLOR_WEIGHT_TABLE     256
#define XCISP_LITE_CTRL_ADDR_ISP_CFG_BASE                0x0200
#define XCISP_LITE_CTRL_ADDR_ISP_CFG_HIGH                0x03ff
#define XCISP_LITE_CTRL_WIDTH_ISP_CFG                    32
#define XCISP_LITE_CTRL_DEPTH_ISP_CFG                    92
#define XCISP_LITE_CTRL_ADDR_DRC_LUT_TABLE_BASE          0x0400
#define XCISP_LITE_CTRL_ADDR_DRC_LUT_TABLE_HIGH          0x04ff
#define XCISP_LITE_CTRL_WIDTH_DRC_LUT_TABLE              8
#define XCISP_LITE_CTRL_DEPTH_DRC_LUT_TABLE              256
#define XCISP_LITE_CTRL_ADDR_YNR_COLOR_WEIGHT_TABLE_BASE 0x0500
#define XCISP_LITE_CTRL_ADDR_YNR_COLOR_WEIGHT_TABLE_HIGH 0x05ff
#define XCISP_LITE_CTRL_WIDTH_YNR_COLOR_WEIGHT_TABLE     5
#define XCISP_LITE_CTRL_DEPTH_YNR_COLOR_WEIGHT_TABLE     256
#define XCISP_LITE_CTRL_ADDR_TDN_ALPHA_LUT_BASE          0x0600
#define XCISP_LITE_CTRL_ADDR_TDN_ALPHA_LUT_HIGH          0x06ff
#define XCISP_LITE_CTRL_WIDTH_TDN_ALPHA_LUT              8
#define XCISP_LITE_CTRL_DEPTH_TDN_ALPHA_LUT              256
#define XCISP_LITE_CTRL_ADDR_STAT_OUT_BASE               0x0700
#define XCISP_LITE_CTRL_ADDR_STAT_OUT_HIGH               0x07ff
#define XCISP_LITE_CTRL_WIDTH_STAT_OUT                   32
#define XCISP_LITE_CTRL_DEPTH_STAT_OUT                   36
#define XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_BASE    0x0800
#define XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_HIGH    0x0fff
#define XCISP_LITE_CTRL_WIDTH_LSC_GRID_GAIN_TABLE        12
#define XCISP_LITE_CTRL_DEPTH_LSC_GRID_GAIN_TABLE        768
#define XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_BASE        0x1000
#define XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_HIGH        0x13ff
#define XCISP_LITE_CTRL_WIDTH_GAMMA_LUT_TABLE            8
#define XCISP_LITE_CTRL_DEPTH_GAMMA_LUT_TABLE            768
#define XCISP_LITE_CTRL_ADDR_OSD_RAM_BASE                0x1800
#define XCISP_LITE_CTRL_ADDR_OSD_RAM_HIGH                0x1fff
#define XCISP_LITE_CTRL_WIDTH_OSD_RAM                    8
#define XCISP_LITE_CTRL_DEPTH_OSD_RAM                    2048
#define XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_BASE       0x2000
#define XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_HIGH       0x3fff
#define XCISP_LITE_CTRL_WIDTH_STAT_AE_OUT_HIST           36
#define XCISP_LITE_CTRL_DEPTH_STAT_AE_OUT_HIST           1024
#define XCISP_LITE_CTRL_ADDR_OSD_RAM_1_BASE              0x4000
#define XCISP_LITE_CTRL_ADDR_OSD_RAM_1_HIGH              0x47ff
#define XCISP_LITE_CTRL_WIDTH_OSD_RAM_1                  8
#define XCISP_LITE_CTRL_DEPTH_OSD_RAM_1                  2048

