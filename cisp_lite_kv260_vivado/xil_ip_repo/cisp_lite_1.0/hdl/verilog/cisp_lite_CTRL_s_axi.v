// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.1 (64-bit)
// Tool Version Limit: 2022.04
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
`timescale 1ns/1ps
module cisp_lite_CTRL_s_axi
#(parameter
    C_S_AXI_ADDR_WIDTH = 14,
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
    output wire [1:0]                    bayer,
    output wire [13:0]                   width,
    output wire [13:0]                   height,
    output wire [31:0]                   enable,
    output wire [11:0]                   dpc_threshold,
    input  wire [1:0]                    blc_black_val_address0,
    input  wire                          blc_black_val_ce0,
    output wire [11:0]                   blc_black_val_q0,
    input  wire [1:0]                    blc_mul_coeff_address0,
    input  wire                          blc_mul_coeff_ce0,
    output wire [11:0]                   blc_mul_coeff_q0,
    input  wire [1:0]                    bnr_space_kernel_2_address0,
    input  wire                          bnr_space_kernel_2_ce0,
    output wire [4:0]                    bnr_space_kernel_2_q0,
    input  wire [3:0]                    bnr_space_kernel_1_address0,
    input  wire                          bnr_space_kernel_1_ce0,
    output wire [4:0]                    bnr_space_kernel_1_q0,
    input  wire [3:0]                    bnr_color_curve_x_address0,
    input  wire                          bnr_color_curve_x_ce0,
    output wire [11:0]                   bnr_color_curve_x_q0,
    input  wire [3:0]                    bnr_color_curve_y_address0,
    input  wire                          bnr_color_curve_y_ce0,
    output wire [4:0]                    bnr_color_curve_y_q0,
    output wire [11:0]                   dgain_gain,
    output wire [13:0]                   lsc_grid_width,
    output wire [13:0]                   lsc_grid_height,
    output wire [15:0]                   lsc_grid_width_mul,
    output wire [3:0]                    lsc_grid_width_rshift,
    output wire [15:0]                   lsc_grid_height_mul,
    output wire [3:0]                    lsc_grid_height_rshift,
    input  wire [1:0]                    stat_ae_rect_address0,
    input  wire                          stat_ae_rect_ce0,
    output wire [13:0]                   stat_ae_rect_q0,
    input  wire [1:0]                    stat_awb_rect_address0,
    input  wire                          stat_awb_rect_ce0,
    output wire [13:0]                   stat_awb_rect_q0,
    input  wire [1:0]                    stat_awb_min_val_address0,
    input  wire                          stat_awb_min_val_ce0,
    output wire [11:0]                   stat_awb_min_val_q0,
    input  wire [1:0]                    stat_ae_out_cnt_address0,
    input  wire                          stat_ae_out_cnt_ce0,
    input  wire                          stat_ae_out_cnt_we0,
    input  wire [35:0]                   stat_ae_out_cnt_d0,
    input  wire [1:0]                    stat_ae_out_sum_address0,
    input  wire                          stat_ae_out_sum_ce0,
    input  wire                          stat_ae_out_sum_we0,
    input  wire [35:0]                   stat_ae_out_sum_d0,
    input  wire [1:0]                    stat_awb_max_val_address0,
    input  wire                          stat_awb_max_val_ce0,
    output wire [11:0]                   stat_awb_max_val_q0,
    input  wire [1:0]                    wb_gain_address0,
    input  wire                          wb_gain_ce0,
    output wire [11:0]                   wb_gain_q0,
    input  wire [1:0]                    ccm_offset_address0,
    input  wire                          ccm_offset_ce0,
    output wire [11:0]                   ccm_offset_q0,
    output wire [3:0]                    ynr_cnr_level,
    input  wire [1:0]                    stat_awb_out_cnt_address0,
    input  wire                          stat_awb_out_cnt_ce0,
    input  wire                          stat_awb_out_cnt_we0,
    input  wire [35:0]                   stat_awb_out_cnt_d0,
    input  wire [1:0]                    stat_awb_out_sum_address0,
    input  wire                          stat_awb_out_sum_ce0,
    input  wire                          stat_awb_out_sum_we0,
    input  wire [35:0]                   stat_awb_out_sum_d0,
    input  wire [3:0]                    ccm_matrix_address0,
    input  wire                          ccm_matrix_ce0,
    output wire [11:0]                   ccm_matrix_q0,
    input  wire [3:0]                    ynr_color_curve_x_address0,
    input  wire                          ynr_color_curve_x_ce0,
    output wire [7:0]                    ynr_color_curve_x_q0,
    input  wire [3:0]                    ynr_color_curve_y_address0,
    input  wire                          ynr_color_curve_y_ce0,
    output wire [4:0]                    ynr_color_curve_y_q0,
    input  wire [5:0]                    ynr_space_kernel_address0,
    input  wire                          ynr_space_kernel_ce0,
    output wire [4:0]                    ynr_space_kernel_q0,
    output wire [7:0]                    ee_strength,
    output wire [31:0]                   vip_enable,
    input  wire [1:0]                    crop_rect_address0,
    input  wire                          crop_rect_ce0,
    output wire [13:0]                   crop_rect_q0,
    output wire [1:0]                    dscale_h,
    output wire [1:0]                    dscale_v,
    input  wire [1:0]                    osd_rect_address0,
    input  wire                          osd_rect_ce0,
    output wire [13:0]                   osd_rect_q0,
    output wire [23:0]                   osd_color_fg,
    output wire [23:0]                   osd_color_bg,
    output wire [7:0]                    osd_blend,
    output wire [1:0]                    yuv444to422_mode,
    output wire [31:0]                   vip_enable_1,
    input  wire [1:0]                    crop_rect_1_address0,
    input  wire                          crop_rect_1_ce0,
    output wire [13:0]                   crop_rect_1_q0,
    output wire [1:0]                    dscale_h_1,
    output wire [1:0]                    dscale_v_1,
    input  wire [1:0]                    osd_rect_1_address0,
    input  wire                          osd_rect_1_ce0,
    output wire [13:0]                   osd_rect_1_q0,
    output wire [23:0]                   osd_color_fg_1,
    output wire [23:0]                   osd_color_bg_1,
    output wire [7:0]                    osd_blend_1,
    output wire [1:0]                    yuv444to422_mode_1,
    input  wire [9:0]                    gamma_lut_table_address0,
    input  wire                          gamma_lut_table_ce0,
    output wire [7:0]                    gamma_lut_table_q0,
    input  wire [9:0]                    lsc_grid_gain_table_address0,
    input  wire                          lsc_grid_gain_table_ce0,
    output wire [11:0]                   lsc_grid_gain_table_q0,
    input  wire [10:0]                   osd_ram_address0,
    input  wire                          osd_ram_ce0,
    output wire [7:0]                    osd_ram_q0,
    input  wire [10:0]                   osd_ram_1_address0,
    input  wire                          osd_ram_1_ce0,
    output wire [7:0]                    osd_ram_1_q0,
    input  wire [9:0]                    stat_ae_out_hist_address0,
    input  wire                          stat_ae_out_hist_ce0,
    input  wire                          stat_ae_out_hist_we0,
    input  wire [35:0]                   stat_ae_out_hist_d0,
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
// 0x0010 : Data signal of bayer
//          bit 1~0 - bayer[1:0] (Read/Write)
//          others  - reserved
// 0x0014 : reserved
// 0x0018 : Data signal of width
//          bit 13~0 - width[13:0] (Read/Write)
//          others   - reserved
// 0x001c : reserved
// 0x0020 : Data signal of height
//          bit 13~0 - height[13:0] (Read/Write)
//          others   - reserved
// 0x0024 : reserved
// 0x0028 : Data signal of enable
//          bit 31~0 - enable[31:0] (Read/Write)
// 0x002c : reserved
// 0x0030 : Data signal of dpc_threshold
//          bit 11~0 - dpc_threshold[11:0] (Read/Write)
//          others   - reserved
// 0x0034 : reserved
// 0x0090 : Data signal of dgain_gain
//          bit 11~0 - dgain_gain[11:0] (Read/Write)
//          others   - reserved
// 0x0094 : reserved
// 0x0098 : Data signal of lsc_grid_width
//          bit 13~0 - lsc_grid_width[13:0] (Read/Write)
//          others   - reserved
// 0x009c : reserved
// 0x00a0 : Data signal of lsc_grid_height
//          bit 13~0 - lsc_grid_height[13:0] (Read/Write)
//          others   - reserved
// 0x00a4 : reserved
// 0x00a8 : Data signal of lsc_grid_width_mul
//          bit 15~0 - lsc_grid_width_mul[15:0] (Read/Write)
//          others   - reserved
// 0x00ac : reserved
// 0x00b0 : Data signal of lsc_grid_width_rshift
//          bit 3~0 - lsc_grid_width_rshift[3:0] (Read/Write)
//          others  - reserved
// 0x00b4 : reserved
// 0x00b8 : Data signal of lsc_grid_height_mul
//          bit 15~0 - lsc_grid_height_mul[15:0] (Read/Write)
//          others   - reserved
// 0x00bc : reserved
// 0x00c0 : Data signal of lsc_grid_height_rshift
//          bit 3~0 - lsc_grid_height_rshift[3:0] (Read/Write)
//          others  - reserved
// 0x00c4 : reserved
// 0x0138 : Data signal of ynr_cnr_level
//          bit 3~0 - ynr_cnr_level[3:0] (Read/Write)
//          others  - reserved
// 0x013c : reserved
// 0x0200 : Data signal of ee_strength
//          bit 7~0 - ee_strength[7:0] (Read/Write)
//          others  - reserved
// 0x0204 : reserved
// 0x0208 : Data signal of vip_enable
//          bit 31~0 - vip_enable[31:0] (Read/Write)
// 0x020c : reserved
// 0x0218 : Data signal of dscale_h
//          bit 1~0 - dscale_h[1:0] (Read/Write)
//          others  - reserved
// 0x021c : reserved
// 0x0220 : Data signal of dscale_v
//          bit 1~0 - dscale_v[1:0] (Read/Write)
//          others  - reserved
// 0x0224 : reserved
// 0x0230 : Data signal of osd_color_fg
//          bit 23~0 - osd_color_fg[23:0] (Read/Write)
//          others   - reserved
// 0x0234 : reserved
// 0x0238 : Data signal of osd_color_bg
//          bit 23~0 - osd_color_bg[23:0] (Read/Write)
//          others   - reserved
// 0x023c : reserved
// 0x0240 : Data signal of osd_blend
//          bit 7~0 - osd_blend[7:0] (Read/Write)
//          others  - reserved
// 0x0244 : reserved
// 0x0248 : Data signal of yuv444to422_mode
//          bit 1~0 - yuv444to422_mode[1:0] (Read/Write)
//          others  - reserved
// 0x024c : reserved
// 0x0250 : Data signal of vip_enable_1
//          bit 31~0 - vip_enable_1[31:0] (Read/Write)
// 0x0254 : reserved
// 0x0260 : Data signal of dscale_h_1
//          bit 1~0 - dscale_h_1[1:0] (Read/Write)
//          others  - reserved
// 0x0264 : reserved
// 0x0268 : Data signal of dscale_v_1
//          bit 1~0 - dscale_v_1[1:0] (Read/Write)
//          others  - reserved
// 0x026c : reserved
// 0x0278 : Data signal of osd_color_fg_1
//          bit 23~0 - osd_color_fg_1[23:0] (Read/Write)
//          others   - reserved
// 0x027c : reserved
// 0x0280 : Data signal of osd_color_bg_1
//          bit 23~0 - osd_color_bg_1[23:0] (Read/Write)
//          others   - reserved
// 0x0284 : reserved
// 0x0288 : Data signal of osd_blend_1
//          bit 7~0 - osd_blend_1[7:0] (Read/Write)
//          others  - reserved
// 0x028c : reserved
// 0x0290 : Data signal of yuv444to422_mode_1
//          bit 1~0 - yuv444to422_mode_1[1:0] (Read/Write)
//          others  - reserved
// 0x0294 : reserved
// 0x0038 ~
// 0x003f : Memory 'blc_black_val' (4 * 12b)
//          Word n : bit [11: 0] - blc_black_val[2n]
//                   bit [27:16] - blc_black_val[2n+1]
//                   others      - reserved
// 0x0040 ~
// 0x0047 : Memory 'blc_mul_coeff' (4 * 12b)
//          Word n : bit [11: 0] - blc_mul_coeff[2n]
//                   bit [27:16] - blc_mul_coeff[2n+1]
//                   others      - reserved
// 0x0048 ~
// 0x004f : Memory 'bnr_space_kernel_2' (4 * 5b)
//          Word n : bit [ 4: 0] - bnr_space_kernel_2[4n]
//                   bit [12: 8] - bnr_space_kernel_2[4n+1]
//                   bit [20:16] - bnr_space_kernel_2[4n+2]
//                   bit [28:24] - bnr_space_kernel_2[4n+3]
//                   others      - reserved
// 0x0050 ~
// 0x005f : Memory 'bnr_space_kernel_1' (9 * 5b)
//          Word n : bit [ 4: 0] - bnr_space_kernel_1[4n]
//                   bit [12: 8] - bnr_space_kernel_1[4n+1]
//                   bit [20:16] - bnr_space_kernel_1[4n+2]
//                   bit [28:24] - bnr_space_kernel_1[4n+3]
//                   others      - reserved
// 0x0060 ~
// 0x007f : Memory 'bnr_color_curve_x' (9 * 12b)
//          Word n : bit [11: 0] - bnr_color_curve_x[2n]
//                   bit [27:16] - bnr_color_curve_x[2n+1]
//                   others      - reserved
// 0x0080 ~
// 0x008f : Memory 'bnr_color_curve_y' (9 * 5b)
//          Word n : bit [ 4: 0] - bnr_color_curve_y[4n]
//                   bit [12: 8] - bnr_color_curve_y[4n+1]
//                   bit [20:16] - bnr_color_curve_y[4n+2]
//                   bit [28:24] - bnr_color_curve_y[4n+3]
//                   others      - reserved
// 0x00c8 ~
// 0x00cf : Memory 'stat_ae_rect' (4 * 14b)
//          Word n : bit [13: 0] - stat_ae_rect[2n]
//                   bit [29:16] - stat_ae_rect[2n+1]
//                   others      - reserved
// 0x00d0 ~
// 0x00d7 : Memory 'stat_awb_rect' (4 * 14b)
//          Word n : bit [13: 0] - stat_awb_rect[2n]
//                   bit [29:16] - stat_awb_rect[2n+1]
//                   others      - reserved
// 0x00d8 ~
// 0x00df : Memory 'stat_awb_min_val' (3 * 12b)
//          Word n : bit [11: 0] - stat_awb_min_val[2n]
//                   bit [27:16] - stat_awb_min_val[2n+1]
//                   others      - reserved
// 0x00e0 ~
// 0x00ff : Memory 'stat_ae_out_cnt' (4 * 36b)
//          Word 2n   : bit [31:0] - stat_ae_out_cnt[n][31: 0]
//          Word 2n+1 : bit [ 3:0] - stat_ae_out_cnt[n][35:32]
//                      others     - reserved
// 0x0100 ~
// 0x011f : Memory 'stat_ae_out_sum' (4 * 36b)
//          Word 2n   : bit [31:0] - stat_ae_out_sum[n][31: 0]
//          Word 2n+1 : bit [ 3:0] - stat_ae_out_sum[n][35:32]
//                      others     - reserved
// 0x0120 ~
// 0x0127 : Memory 'stat_awb_max_val' (3 * 12b)
//          Word n : bit [11: 0] - stat_awb_max_val[2n]
//                   bit [27:16] - stat_awb_max_val[2n+1]
//                   others      - reserved
// 0x0128 ~
// 0x012f : Memory 'wb_gain' (3 * 12b)
//          Word n : bit [11: 0] - wb_gain[2n]
//                   bit [27:16] - wb_gain[2n+1]
//                   others      - reserved
// 0x0130 ~
// 0x0137 : Memory 'ccm_offset' (3 * 12b)
//          Word n : bit [11: 0] - ccm_offset[2n]
//                   bit [27:16] - ccm_offset[2n+1]
//                   others      - reserved
// 0x0140 ~
// 0x015f : Memory 'stat_awb_out_cnt' (3 * 36b)
//          Word 2n   : bit [31:0] - stat_awb_out_cnt[n][31: 0]
//          Word 2n+1 : bit [ 3:0] - stat_awb_out_cnt[n][35:32]
//                      others     - reserved
// 0x0160 ~
// 0x017f : Memory 'stat_awb_out_sum' (3 * 36b)
//          Word 2n   : bit [31:0] - stat_awb_out_sum[n][31: 0]
//          Word 2n+1 : bit [ 3:0] - stat_awb_out_sum[n][35:32]
//                      others     - reserved
// 0x0180 ~
// 0x019f : Memory 'ccm_matrix' (9 * 12b)
//          Word n : bit [11: 0] - ccm_matrix[2n]
//                   bit [27:16] - ccm_matrix[2n+1]
//                   others      - reserved
// 0x01a0 ~
// 0x01af : Memory 'ynr_color_curve_x' (9 * 8b)
//          Word n : bit [ 7: 0] - ynr_color_curve_x[4n]
//                   bit [15: 8] - ynr_color_curve_x[4n+1]
//                   bit [23:16] - ynr_color_curve_x[4n+2]
//                   bit [31:24] - ynr_color_curve_x[4n+3]
// 0x01b0 ~
// 0x01bf : Memory 'ynr_color_curve_y' (9 * 5b)
//          Word n : bit [ 4: 0] - ynr_color_curve_y[4n]
//                   bit [12: 8] - ynr_color_curve_y[4n+1]
//                   bit [20:16] - ynr_color_curve_y[4n+2]
//                   bit [28:24] - ynr_color_curve_y[4n+3]
//                   others      - reserved
// 0x01c0 ~
// 0x01ff : Memory 'ynr_space_kernel' (49 * 5b)
//          Word n : bit [ 4: 0] - ynr_space_kernel[4n]
//                   bit [12: 8] - ynr_space_kernel[4n+1]
//                   bit [20:16] - ynr_space_kernel[4n+2]
//                   bit [28:24] - ynr_space_kernel[4n+3]
//                   others      - reserved
// 0x0210 ~
// 0x0217 : Memory 'crop_rect' (4 * 14b)
//          Word n : bit [13: 0] - crop_rect[2n]
//                   bit [29:16] - crop_rect[2n+1]
//                   others      - reserved
// 0x0228 ~
// 0x022f : Memory 'osd_rect' (4 * 14b)
//          Word n : bit [13: 0] - osd_rect[2n]
//                   bit [29:16] - osd_rect[2n+1]
//                   others      - reserved
// 0x0258 ~
// 0x025f : Memory 'crop_rect_1' (4 * 14b)
//          Word n : bit [13: 0] - crop_rect_1[2n]
//                   bit [29:16] - crop_rect_1[2n+1]
//                   others      - reserved
// 0x0270 ~
// 0x0277 : Memory 'osd_rect_1' (4 * 14b)
//          Word n : bit [13: 0] - osd_rect_1[2n]
//                   bit [29:16] - osd_rect_1[2n+1]
//                   others      - reserved
// 0x0400 ~
// 0x07ff : Memory 'gamma_lut_table' (768 * 8b)
//          Word n : bit [ 7: 0] - gamma_lut_table[4n]
//                   bit [15: 8] - gamma_lut_table[4n+1]
//                   bit [23:16] - gamma_lut_table[4n+2]
//                   bit [31:24] - gamma_lut_table[4n+3]
// 0x0800 ~
// 0x0fff : Memory 'lsc_grid_gain_table' (768 * 12b)
//          Word n : bit [11: 0] - lsc_grid_gain_table[2n]
//                   bit [27:16] - lsc_grid_gain_table[2n+1]
//                   others      - reserved
// 0x1000 ~
// 0x17ff : Memory 'osd_ram' (2048 * 8b)
//          Word n : bit [ 7: 0] - osd_ram[4n]
//                   bit [15: 8] - osd_ram[4n+1]
//                   bit [23:16] - osd_ram[4n+2]
//                   bit [31:24] - osd_ram[4n+3]
// 0x1800 ~
// 0x1fff : Memory 'osd_ram_1' (2048 * 8b)
//          Word n : bit [ 7: 0] - osd_ram_1[4n]
//                   bit [15: 8] - osd_ram_1[4n+1]
//                   bit [23:16] - osd_ram_1[4n+2]
//                   bit [31:24] - osd_ram_1[4n+3]
// 0x2000 ~
// 0x3fff : Memory 'stat_ae_out_hist' (1024 * 36b)
//          Word 2n   : bit [31:0] - stat_ae_out_hist[n][31: 0]
//          Word 2n+1 : bit [ 3:0] - stat_ae_out_hist[n][35:32]
//                      others     - reserved
// (SC = Self Clear, COR = Clear on Read, TOW = Toggle on Write, COH = Clear on Handshake)

//------------------------Parameter----------------------
localparam
    ADDR_AP_CTRL                       = 14'h0000,
    ADDR_GIE                           = 14'h0004,
    ADDR_IER                           = 14'h0008,
    ADDR_ISR                           = 14'h000c,
    ADDR_BAYER_DATA_0                  = 14'h0010,
    ADDR_BAYER_CTRL                    = 14'h0014,
    ADDR_WIDTH_DATA_0                  = 14'h0018,
    ADDR_WIDTH_CTRL                    = 14'h001c,
    ADDR_HEIGHT_DATA_0                 = 14'h0020,
    ADDR_HEIGHT_CTRL                   = 14'h0024,
    ADDR_ENABLE_DATA_0                 = 14'h0028,
    ADDR_ENABLE_CTRL                   = 14'h002c,
    ADDR_DPC_THRESHOLD_DATA_0          = 14'h0030,
    ADDR_DPC_THRESHOLD_CTRL            = 14'h0034,
    ADDR_DGAIN_GAIN_DATA_0             = 14'h0090,
    ADDR_DGAIN_GAIN_CTRL               = 14'h0094,
    ADDR_LSC_GRID_WIDTH_DATA_0         = 14'h0098,
    ADDR_LSC_GRID_WIDTH_CTRL           = 14'h009c,
    ADDR_LSC_GRID_HEIGHT_DATA_0        = 14'h00a0,
    ADDR_LSC_GRID_HEIGHT_CTRL          = 14'h00a4,
    ADDR_LSC_GRID_WIDTH_MUL_DATA_0     = 14'h00a8,
    ADDR_LSC_GRID_WIDTH_MUL_CTRL       = 14'h00ac,
    ADDR_LSC_GRID_WIDTH_RSHIFT_DATA_0  = 14'h00b0,
    ADDR_LSC_GRID_WIDTH_RSHIFT_CTRL    = 14'h00b4,
    ADDR_LSC_GRID_HEIGHT_MUL_DATA_0    = 14'h00b8,
    ADDR_LSC_GRID_HEIGHT_MUL_CTRL      = 14'h00bc,
    ADDR_LSC_GRID_HEIGHT_RSHIFT_DATA_0 = 14'h00c0,
    ADDR_LSC_GRID_HEIGHT_RSHIFT_CTRL   = 14'h00c4,
    ADDR_YNR_CNR_LEVEL_DATA_0          = 14'h0138,
    ADDR_YNR_CNR_LEVEL_CTRL            = 14'h013c,
    ADDR_EE_STRENGTH_DATA_0            = 14'h0200,
    ADDR_EE_STRENGTH_CTRL              = 14'h0204,
    ADDR_VIP_ENABLE_DATA_0             = 14'h0208,
    ADDR_VIP_ENABLE_CTRL               = 14'h020c,
    ADDR_DSCALE_H_DATA_0               = 14'h0218,
    ADDR_DSCALE_H_CTRL                 = 14'h021c,
    ADDR_DSCALE_V_DATA_0               = 14'h0220,
    ADDR_DSCALE_V_CTRL                 = 14'h0224,
    ADDR_OSD_COLOR_FG_DATA_0           = 14'h0230,
    ADDR_OSD_COLOR_FG_CTRL             = 14'h0234,
    ADDR_OSD_COLOR_BG_DATA_0           = 14'h0238,
    ADDR_OSD_COLOR_BG_CTRL             = 14'h023c,
    ADDR_OSD_BLEND_DATA_0              = 14'h0240,
    ADDR_OSD_BLEND_CTRL                = 14'h0244,
    ADDR_YUV444TO422_MODE_DATA_0       = 14'h0248,
    ADDR_YUV444TO422_MODE_CTRL         = 14'h024c,
    ADDR_VIP_ENABLE_1_DATA_0           = 14'h0250,
    ADDR_VIP_ENABLE_1_CTRL             = 14'h0254,
    ADDR_DSCALE_H_1_DATA_0             = 14'h0260,
    ADDR_DSCALE_H_1_CTRL               = 14'h0264,
    ADDR_DSCALE_V_1_DATA_0             = 14'h0268,
    ADDR_DSCALE_V_1_CTRL               = 14'h026c,
    ADDR_OSD_COLOR_FG_1_DATA_0         = 14'h0278,
    ADDR_OSD_COLOR_FG_1_CTRL           = 14'h027c,
    ADDR_OSD_COLOR_BG_1_DATA_0         = 14'h0280,
    ADDR_OSD_COLOR_BG_1_CTRL           = 14'h0284,
    ADDR_OSD_BLEND_1_DATA_0            = 14'h0288,
    ADDR_OSD_BLEND_1_CTRL              = 14'h028c,
    ADDR_YUV444TO422_MODE_1_DATA_0     = 14'h0290,
    ADDR_YUV444TO422_MODE_1_CTRL       = 14'h0294,
    ADDR_BLC_BLACK_VAL_BASE            = 14'h0038,
    ADDR_BLC_BLACK_VAL_HIGH            = 14'h003f,
    ADDR_BLC_MUL_COEFF_BASE            = 14'h0040,
    ADDR_BLC_MUL_COEFF_HIGH            = 14'h0047,
    ADDR_BNR_SPACE_KERNEL_2_BASE       = 14'h0048,
    ADDR_BNR_SPACE_KERNEL_2_HIGH       = 14'h004f,
    ADDR_BNR_SPACE_KERNEL_1_BASE       = 14'h0050,
    ADDR_BNR_SPACE_KERNEL_1_HIGH       = 14'h005f,
    ADDR_BNR_COLOR_CURVE_X_BASE        = 14'h0060,
    ADDR_BNR_COLOR_CURVE_X_HIGH        = 14'h007f,
    ADDR_BNR_COLOR_CURVE_Y_BASE        = 14'h0080,
    ADDR_BNR_COLOR_CURVE_Y_HIGH        = 14'h008f,
    ADDR_STAT_AE_RECT_BASE             = 14'h00c8,
    ADDR_STAT_AE_RECT_HIGH             = 14'h00cf,
    ADDR_STAT_AWB_RECT_BASE            = 14'h00d0,
    ADDR_STAT_AWB_RECT_HIGH            = 14'h00d7,
    ADDR_STAT_AWB_MIN_VAL_BASE         = 14'h00d8,
    ADDR_STAT_AWB_MIN_VAL_HIGH         = 14'h00df,
    ADDR_STAT_AE_OUT_CNT_BASE          = 14'h00e0,
    ADDR_STAT_AE_OUT_CNT_HIGH          = 14'h00ff,
    ADDR_STAT_AE_OUT_SUM_BASE          = 14'h0100,
    ADDR_STAT_AE_OUT_SUM_HIGH          = 14'h011f,
    ADDR_STAT_AWB_MAX_VAL_BASE         = 14'h0120,
    ADDR_STAT_AWB_MAX_VAL_HIGH         = 14'h0127,
    ADDR_WB_GAIN_BASE                  = 14'h0128,
    ADDR_WB_GAIN_HIGH                  = 14'h012f,
    ADDR_CCM_OFFSET_BASE               = 14'h0130,
    ADDR_CCM_OFFSET_HIGH               = 14'h0137,
    ADDR_STAT_AWB_OUT_CNT_BASE         = 14'h0140,
    ADDR_STAT_AWB_OUT_CNT_HIGH         = 14'h015f,
    ADDR_STAT_AWB_OUT_SUM_BASE         = 14'h0160,
    ADDR_STAT_AWB_OUT_SUM_HIGH         = 14'h017f,
    ADDR_CCM_MATRIX_BASE               = 14'h0180,
    ADDR_CCM_MATRIX_HIGH               = 14'h019f,
    ADDR_YNR_COLOR_CURVE_X_BASE        = 14'h01a0,
    ADDR_YNR_COLOR_CURVE_X_HIGH        = 14'h01af,
    ADDR_YNR_COLOR_CURVE_Y_BASE        = 14'h01b0,
    ADDR_YNR_COLOR_CURVE_Y_HIGH        = 14'h01bf,
    ADDR_YNR_SPACE_KERNEL_BASE         = 14'h01c0,
    ADDR_YNR_SPACE_KERNEL_HIGH         = 14'h01ff,
    ADDR_CROP_RECT_BASE                = 14'h0210,
    ADDR_CROP_RECT_HIGH                = 14'h0217,
    ADDR_OSD_RECT_BASE                 = 14'h0228,
    ADDR_OSD_RECT_HIGH                 = 14'h022f,
    ADDR_CROP_RECT_1_BASE              = 14'h0258,
    ADDR_CROP_RECT_1_HIGH              = 14'h025f,
    ADDR_OSD_RECT_1_BASE               = 14'h0270,
    ADDR_OSD_RECT_1_HIGH               = 14'h0277,
    ADDR_GAMMA_LUT_TABLE_BASE          = 14'h0400,
    ADDR_GAMMA_LUT_TABLE_HIGH          = 14'h07ff,
    ADDR_LSC_GRID_GAIN_TABLE_BASE      = 14'h0800,
    ADDR_LSC_GRID_GAIN_TABLE_HIGH      = 14'h0fff,
    ADDR_OSD_RAM_BASE                  = 14'h1000,
    ADDR_OSD_RAM_HIGH                  = 14'h17ff,
    ADDR_OSD_RAM_1_BASE                = 14'h1800,
    ADDR_OSD_RAM_1_HIGH                = 14'h1fff,
    ADDR_STAT_AE_OUT_HIST_BASE         = 14'h2000,
    ADDR_STAT_AE_OUT_HIST_HIGH         = 14'h3fff,
    WRIDLE                             = 2'd0,
    WRDATA                             = 2'd1,
    WRRESP                             = 2'd2,
    WRRESET                            = 2'd3,
    RDIDLE                             = 2'd0,
    RDDATA                             = 2'd1,
    RDRESET                            = 2'd2,
    ADDR_BITS                = 14;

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
    reg  [1:0]                    int_bayer = 'b0;
    reg  [13:0]                   int_width = 'b0;
    reg  [13:0]                   int_height = 'b0;
    reg  [31:0]                   int_enable = 'b0;
    reg  [11:0]                   int_dpc_threshold = 'b0;
    reg  [11:0]                   int_dgain_gain = 'b0;
    reg  [13:0]                   int_lsc_grid_width = 'b0;
    reg  [13:0]                   int_lsc_grid_height = 'b0;
    reg  [15:0]                   int_lsc_grid_width_mul = 'b0;
    reg  [3:0]                    int_lsc_grid_width_rshift = 'b0;
    reg  [15:0]                   int_lsc_grid_height_mul = 'b0;
    reg  [3:0]                    int_lsc_grid_height_rshift = 'b0;
    reg  [3:0]                    int_ynr_cnr_level = 'b0;
    reg  [7:0]                    int_ee_strength = 'b0;
    reg  [31:0]                   int_vip_enable = 'b0;
    reg  [1:0]                    int_dscale_h = 'b0;
    reg  [1:0]                    int_dscale_v = 'b0;
    reg  [23:0]                   int_osd_color_fg = 'b0;
    reg  [23:0]                   int_osd_color_bg = 'b0;
    reg  [7:0]                    int_osd_blend = 'b0;
    reg  [1:0]                    int_yuv444to422_mode = 'b0;
    reg  [31:0]                   int_vip_enable_1 = 'b0;
    reg  [1:0]                    int_dscale_h_1 = 'b0;
    reg  [1:0]                    int_dscale_v_1 = 'b0;
    reg  [23:0]                   int_osd_color_fg_1 = 'b0;
    reg  [23:0]                   int_osd_color_bg_1 = 'b0;
    reg  [7:0]                    int_osd_blend_1 = 'b0;
    reg  [1:0]                    int_yuv444to422_mode_1 = 'b0;
    // memory signals
    wire [0:0]                    int_blc_black_val_address0;
    wire                          int_blc_black_val_ce0;
    wire [31:0]                   int_blc_black_val_q0;
    wire [0:0]                    int_blc_black_val_address1;
    wire                          int_blc_black_val_ce1;
    wire                          int_blc_black_val_we1;
    wire [3:0]                    int_blc_black_val_be1;
    wire [31:0]                   int_blc_black_val_d1;
    wire [31:0]                   int_blc_black_val_q1;
    reg                           int_blc_black_val_read;
    reg                           int_blc_black_val_write;
    reg  [0:0]                    int_blc_black_val_shift0;
    wire [0:0]                    int_blc_mul_coeff_address0;
    wire                          int_blc_mul_coeff_ce0;
    wire [31:0]                   int_blc_mul_coeff_q0;
    wire [0:0]                    int_blc_mul_coeff_address1;
    wire                          int_blc_mul_coeff_ce1;
    wire                          int_blc_mul_coeff_we1;
    wire [3:0]                    int_blc_mul_coeff_be1;
    wire [31:0]                   int_blc_mul_coeff_d1;
    wire [31:0]                   int_blc_mul_coeff_q1;
    reg                           int_blc_mul_coeff_read;
    reg                           int_blc_mul_coeff_write;
    reg  [0:0]                    int_blc_mul_coeff_shift0;
    wire [0:0]                    int_bnr_space_kernel_2_address0;
    wire                          int_bnr_space_kernel_2_ce0;
    wire [31:0]                   int_bnr_space_kernel_2_q0;
    wire [0:0]                    int_bnr_space_kernel_2_address1;
    wire                          int_bnr_space_kernel_2_ce1;
    wire                          int_bnr_space_kernel_2_we1;
    wire [3:0]                    int_bnr_space_kernel_2_be1;
    wire [31:0]                   int_bnr_space_kernel_2_d1;
    wire [31:0]                   int_bnr_space_kernel_2_q1;
    reg                           int_bnr_space_kernel_2_read;
    reg                           int_bnr_space_kernel_2_write;
    reg  [1:0]                    int_bnr_space_kernel_2_shift0;
    wire [1:0]                    int_bnr_space_kernel_1_address0;
    wire                          int_bnr_space_kernel_1_ce0;
    wire [31:0]                   int_bnr_space_kernel_1_q0;
    wire [1:0]                    int_bnr_space_kernel_1_address1;
    wire                          int_bnr_space_kernel_1_ce1;
    wire                          int_bnr_space_kernel_1_we1;
    wire [3:0]                    int_bnr_space_kernel_1_be1;
    wire [31:0]                   int_bnr_space_kernel_1_d1;
    wire [31:0]                   int_bnr_space_kernel_1_q1;
    reg                           int_bnr_space_kernel_1_read;
    reg                           int_bnr_space_kernel_1_write;
    reg  [1:0]                    int_bnr_space_kernel_1_shift0;
    wire [2:0]                    int_bnr_color_curve_x_address0;
    wire                          int_bnr_color_curve_x_ce0;
    wire [31:0]                   int_bnr_color_curve_x_q0;
    wire [2:0]                    int_bnr_color_curve_x_address1;
    wire                          int_bnr_color_curve_x_ce1;
    wire                          int_bnr_color_curve_x_we1;
    wire [3:0]                    int_bnr_color_curve_x_be1;
    wire [31:0]                   int_bnr_color_curve_x_d1;
    wire [31:0]                   int_bnr_color_curve_x_q1;
    reg                           int_bnr_color_curve_x_read;
    reg                           int_bnr_color_curve_x_write;
    reg  [0:0]                    int_bnr_color_curve_x_shift0;
    wire [1:0]                    int_bnr_color_curve_y_address0;
    wire                          int_bnr_color_curve_y_ce0;
    wire [31:0]                   int_bnr_color_curve_y_q0;
    wire [1:0]                    int_bnr_color_curve_y_address1;
    wire                          int_bnr_color_curve_y_ce1;
    wire                          int_bnr_color_curve_y_we1;
    wire [3:0]                    int_bnr_color_curve_y_be1;
    wire [31:0]                   int_bnr_color_curve_y_d1;
    wire [31:0]                   int_bnr_color_curve_y_q1;
    reg                           int_bnr_color_curve_y_read;
    reg                           int_bnr_color_curve_y_write;
    reg  [1:0]                    int_bnr_color_curve_y_shift0;
    wire [0:0]                    int_stat_ae_rect_address0;
    wire                          int_stat_ae_rect_ce0;
    wire [31:0]                   int_stat_ae_rect_q0;
    wire [0:0]                    int_stat_ae_rect_address1;
    wire                          int_stat_ae_rect_ce1;
    wire                          int_stat_ae_rect_we1;
    wire [3:0]                    int_stat_ae_rect_be1;
    wire [31:0]                   int_stat_ae_rect_d1;
    wire [31:0]                   int_stat_ae_rect_q1;
    reg                           int_stat_ae_rect_read;
    reg                           int_stat_ae_rect_write;
    reg  [0:0]                    int_stat_ae_rect_shift0;
    wire [0:0]                    int_stat_awb_rect_address0;
    wire                          int_stat_awb_rect_ce0;
    wire [31:0]                   int_stat_awb_rect_q0;
    wire [0:0]                    int_stat_awb_rect_address1;
    wire                          int_stat_awb_rect_ce1;
    wire                          int_stat_awb_rect_we1;
    wire [3:0]                    int_stat_awb_rect_be1;
    wire [31:0]                   int_stat_awb_rect_d1;
    wire [31:0]                   int_stat_awb_rect_q1;
    reg                           int_stat_awb_rect_read;
    reg                           int_stat_awb_rect_write;
    reg  [0:0]                    int_stat_awb_rect_shift0;
    wire [0:0]                    int_stat_awb_min_val_address0;
    wire                          int_stat_awb_min_val_ce0;
    wire [31:0]                   int_stat_awb_min_val_q0;
    wire [0:0]                    int_stat_awb_min_val_address1;
    wire                          int_stat_awb_min_val_ce1;
    wire                          int_stat_awb_min_val_we1;
    wire [3:0]                    int_stat_awb_min_val_be1;
    wire [31:0]                   int_stat_awb_min_val_d1;
    wire [31:0]                   int_stat_awb_min_val_q1;
    reg                           int_stat_awb_min_val_read;
    reg                           int_stat_awb_min_val_write;
    reg  [0:0]                    int_stat_awb_min_val_shift0;
    wire [1:0]                    int_stat_ae_out_cnt_address0;
    wire                          int_stat_ae_out_cnt_ce0;
    wire [4:0]                    int_stat_ae_out_cnt_be0;
    wire [39:0]                   int_stat_ae_out_cnt_d0;
    wire [1:0]                    int_stat_ae_out_cnt_address1;
    wire                          int_stat_ae_out_cnt_ce1;
    wire [39:0]                   int_stat_ae_out_cnt_q1;
    reg                           int_stat_ae_out_cnt_read;
    reg                           int_stat_ae_out_cnt_write;
    reg  [0:0]                    int_stat_ae_out_cnt_shift1;
    wire [1:0]                    int_stat_ae_out_sum_address0;
    wire                          int_stat_ae_out_sum_ce0;
    wire [4:0]                    int_stat_ae_out_sum_be0;
    wire [39:0]                   int_stat_ae_out_sum_d0;
    wire [1:0]                    int_stat_ae_out_sum_address1;
    wire                          int_stat_ae_out_sum_ce1;
    wire [39:0]                   int_stat_ae_out_sum_q1;
    reg                           int_stat_ae_out_sum_read;
    reg                           int_stat_ae_out_sum_write;
    reg  [0:0]                    int_stat_ae_out_sum_shift1;
    wire [0:0]                    int_stat_awb_max_val_address0;
    wire                          int_stat_awb_max_val_ce0;
    wire [31:0]                   int_stat_awb_max_val_q0;
    wire [0:0]                    int_stat_awb_max_val_address1;
    wire                          int_stat_awb_max_val_ce1;
    wire                          int_stat_awb_max_val_we1;
    wire [3:0]                    int_stat_awb_max_val_be1;
    wire [31:0]                   int_stat_awb_max_val_d1;
    wire [31:0]                   int_stat_awb_max_val_q1;
    reg                           int_stat_awb_max_val_read;
    reg                           int_stat_awb_max_val_write;
    reg  [0:0]                    int_stat_awb_max_val_shift0;
    wire [0:0]                    int_wb_gain_address0;
    wire                          int_wb_gain_ce0;
    wire [31:0]                   int_wb_gain_q0;
    wire [0:0]                    int_wb_gain_address1;
    wire                          int_wb_gain_ce1;
    wire                          int_wb_gain_we1;
    wire [3:0]                    int_wb_gain_be1;
    wire [31:0]                   int_wb_gain_d1;
    wire [31:0]                   int_wb_gain_q1;
    reg                           int_wb_gain_read;
    reg                           int_wb_gain_write;
    reg  [0:0]                    int_wb_gain_shift0;
    wire [0:0]                    int_ccm_offset_address0;
    wire                          int_ccm_offset_ce0;
    wire [31:0]                   int_ccm_offset_q0;
    wire [0:0]                    int_ccm_offset_address1;
    wire                          int_ccm_offset_ce1;
    wire                          int_ccm_offset_we1;
    wire [3:0]                    int_ccm_offset_be1;
    wire [31:0]                   int_ccm_offset_d1;
    wire [31:0]                   int_ccm_offset_q1;
    reg                           int_ccm_offset_read;
    reg                           int_ccm_offset_write;
    reg  [0:0]                    int_ccm_offset_shift0;
    wire [1:0]                    int_stat_awb_out_cnt_address0;
    wire                          int_stat_awb_out_cnt_ce0;
    wire [4:0]                    int_stat_awb_out_cnt_be0;
    wire [39:0]                   int_stat_awb_out_cnt_d0;
    wire [1:0]                    int_stat_awb_out_cnt_address1;
    wire                          int_stat_awb_out_cnt_ce1;
    wire [39:0]                   int_stat_awb_out_cnt_q1;
    reg                           int_stat_awb_out_cnt_read;
    reg                           int_stat_awb_out_cnt_write;
    reg  [0:0]                    int_stat_awb_out_cnt_shift1;
    wire [1:0]                    int_stat_awb_out_sum_address0;
    wire                          int_stat_awb_out_sum_ce0;
    wire [4:0]                    int_stat_awb_out_sum_be0;
    wire [39:0]                   int_stat_awb_out_sum_d0;
    wire [1:0]                    int_stat_awb_out_sum_address1;
    wire                          int_stat_awb_out_sum_ce1;
    wire [39:0]                   int_stat_awb_out_sum_q1;
    reg                           int_stat_awb_out_sum_read;
    reg                           int_stat_awb_out_sum_write;
    reg  [0:0]                    int_stat_awb_out_sum_shift1;
    wire [2:0]                    int_ccm_matrix_address0;
    wire                          int_ccm_matrix_ce0;
    wire [31:0]                   int_ccm_matrix_q0;
    wire [2:0]                    int_ccm_matrix_address1;
    wire                          int_ccm_matrix_ce1;
    wire                          int_ccm_matrix_we1;
    wire [3:0]                    int_ccm_matrix_be1;
    wire [31:0]                   int_ccm_matrix_d1;
    wire [31:0]                   int_ccm_matrix_q1;
    reg                           int_ccm_matrix_read;
    reg                           int_ccm_matrix_write;
    reg  [0:0]                    int_ccm_matrix_shift0;
    wire [1:0]                    int_ynr_color_curve_x_address0;
    wire                          int_ynr_color_curve_x_ce0;
    wire [31:0]                   int_ynr_color_curve_x_q0;
    wire [1:0]                    int_ynr_color_curve_x_address1;
    wire                          int_ynr_color_curve_x_ce1;
    wire                          int_ynr_color_curve_x_we1;
    wire [3:0]                    int_ynr_color_curve_x_be1;
    wire [31:0]                   int_ynr_color_curve_x_d1;
    wire [31:0]                   int_ynr_color_curve_x_q1;
    reg                           int_ynr_color_curve_x_read;
    reg                           int_ynr_color_curve_x_write;
    reg  [1:0]                    int_ynr_color_curve_x_shift0;
    wire [1:0]                    int_ynr_color_curve_y_address0;
    wire                          int_ynr_color_curve_y_ce0;
    wire [31:0]                   int_ynr_color_curve_y_q0;
    wire [1:0]                    int_ynr_color_curve_y_address1;
    wire                          int_ynr_color_curve_y_ce1;
    wire                          int_ynr_color_curve_y_we1;
    wire [3:0]                    int_ynr_color_curve_y_be1;
    wire [31:0]                   int_ynr_color_curve_y_d1;
    wire [31:0]                   int_ynr_color_curve_y_q1;
    reg                           int_ynr_color_curve_y_read;
    reg                           int_ynr_color_curve_y_write;
    reg  [1:0]                    int_ynr_color_curve_y_shift0;
    wire [3:0]                    int_ynr_space_kernel_address0;
    wire                          int_ynr_space_kernel_ce0;
    wire [31:0]                   int_ynr_space_kernel_q0;
    wire [3:0]                    int_ynr_space_kernel_address1;
    wire                          int_ynr_space_kernel_ce1;
    wire                          int_ynr_space_kernel_we1;
    wire [3:0]                    int_ynr_space_kernel_be1;
    wire [31:0]                   int_ynr_space_kernel_d1;
    wire [31:0]                   int_ynr_space_kernel_q1;
    reg                           int_ynr_space_kernel_read;
    reg                           int_ynr_space_kernel_write;
    reg  [1:0]                    int_ynr_space_kernel_shift0;
    wire [0:0]                    int_crop_rect_address0;
    wire                          int_crop_rect_ce0;
    wire [31:0]                   int_crop_rect_q0;
    wire [0:0]                    int_crop_rect_address1;
    wire                          int_crop_rect_ce1;
    wire                          int_crop_rect_we1;
    wire [3:0]                    int_crop_rect_be1;
    wire [31:0]                   int_crop_rect_d1;
    wire [31:0]                   int_crop_rect_q1;
    reg                           int_crop_rect_read;
    reg                           int_crop_rect_write;
    reg  [0:0]                    int_crop_rect_shift0;
    wire [0:0]                    int_osd_rect_address0;
    wire                          int_osd_rect_ce0;
    wire [31:0]                   int_osd_rect_q0;
    wire [0:0]                    int_osd_rect_address1;
    wire                          int_osd_rect_ce1;
    wire                          int_osd_rect_we1;
    wire [3:0]                    int_osd_rect_be1;
    wire [31:0]                   int_osd_rect_d1;
    wire [31:0]                   int_osd_rect_q1;
    reg                           int_osd_rect_read;
    reg                           int_osd_rect_write;
    reg  [0:0]                    int_osd_rect_shift0;
    wire [0:0]                    int_crop_rect_1_address0;
    wire                          int_crop_rect_1_ce0;
    wire [31:0]                   int_crop_rect_1_q0;
    wire [0:0]                    int_crop_rect_1_address1;
    wire                          int_crop_rect_1_ce1;
    wire                          int_crop_rect_1_we1;
    wire [3:0]                    int_crop_rect_1_be1;
    wire [31:0]                   int_crop_rect_1_d1;
    wire [31:0]                   int_crop_rect_1_q1;
    reg                           int_crop_rect_1_read;
    reg                           int_crop_rect_1_write;
    reg  [0:0]                    int_crop_rect_1_shift0;
    wire [0:0]                    int_osd_rect_1_address0;
    wire                          int_osd_rect_1_ce0;
    wire [31:0]                   int_osd_rect_1_q0;
    wire [0:0]                    int_osd_rect_1_address1;
    wire                          int_osd_rect_1_ce1;
    wire                          int_osd_rect_1_we1;
    wire [3:0]                    int_osd_rect_1_be1;
    wire [31:0]                   int_osd_rect_1_d1;
    wire [31:0]                   int_osd_rect_1_q1;
    reg                           int_osd_rect_1_read;
    reg                           int_osd_rect_1_write;
    reg  [0:0]                    int_osd_rect_1_shift0;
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
    wire [8:0]                    int_lsc_grid_gain_table_address0;
    wire                          int_lsc_grid_gain_table_ce0;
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

//------------------------Instantiation------------------
// int_blc_black_val
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 2 )
) int_blc_black_val (
    .clk0      ( ACLK ),
    .address0  ( int_blc_black_val_address0 ),
    .ce0       ( int_blc_black_val_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {12{1'b0}} ),
    .q0        ( int_blc_black_val_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_blc_black_val_address1 ),
    .ce1       ( int_blc_black_val_ce1 ),
    .we1       ( int_blc_black_val_be1 ),
    .d1        ( int_blc_black_val_d1 ),
    .q1        ( int_blc_black_val_q1 )
);
// int_blc_mul_coeff
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 2 )
) int_blc_mul_coeff (
    .clk0      ( ACLK ),
    .address0  ( int_blc_mul_coeff_address0 ),
    .ce0       ( int_blc_mul_coeff_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {12{1'b0}} ),
    .q0        ( int_blc_mul_coeff_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_blc_mul_coeff_address1 ),
    .ce1       ( int_blc_mul_coeff_ce1 ),
    .we1       ( int_blc_mul_coeff_be1 ),
    .d1        ( int_blc_mul_coeff_d1 ),
    .q1        ( int_blc_mul_coeff_q1 )
);
// int_bnr_space_kernel_2
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 2 )
) int_bnr_space_kernel_2 (
    .clk0      ( ACLK ),
    .address0  ( int_bnr_space_kernel_2_address0 ),
    .ce0       ( int_bnr_space_kernel_2_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {5{1'b0}} ),
    .q0        ( int_bnr_space_kernel_2_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_bnr_space_kernel_2_address1 ),
    .ce1       ( int_bnr_space_kernel_2_ce1 ),
    .we1       ( int_bnr_space_kernel_2_be1 ),
    .d1        ( int_bnr_space_kernel_2_d1 ),
    .q1        ( int_bnr_space_kernel_2_q1 )
);
// int_bnr_space_kernel_1
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 3 )
) int_bnr_space_kernel_1 (
    .clk0      ( ACLK ),
    .address0  ( int_bnr_space_kernel_1_address0 ),
    .ce0       ( int_bnr_space_kernel_1_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {5{1'b0}} ),
    .q0        ( int_bnr_space_kernel_1_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_bnr_space_kernel_1_address1 ),
    .ce1       ( int_bnr_space_kernel_1_ce1 ),
    .we1       ( int_bnr_space_kernel_1_be1 ),
    .d1        ( int_bnr_space_kernel_1_d1 ),
    .q1        ( int_bnr_space_kernel_1_q1 )
);
// int_bnr_color_curve_x
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 5 )
) int_bnr_color_curve_x (
    .clk0      ( ACLK ),
    .address0  ( int_bnr_color_curve_x_address0 ),
    .ce0       ( int_bnr_color_curve_x_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {12{1'b0}} ),
    .q0        ( int_bnr_color_curve_x_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_bnr_color_curve_x_address1 ),
    .ce1       ( int_bnr_color_curve_x_ce1 ),
    .we1       ( int_bnr_color_curve_x_be1 ),
    .d1        ( int_bnr_color_curve_x_d1 ),
    .q1        ( int_bnr_color_curve_x_q1 )
);
// int_bnr_color_curve_y
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 3 )
) int_bnr_color_curve_y (
    .clk0      ( ACLK ),
    .address0  ( int_bnr_color_curve_y_address0 ),
    .ce0       ( int_bnr_color_curve_y_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {5{1'b0}} ),
    .q0        ( int_bnr_color_curve_y_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_bnr_color_curve_y_address1 ),
    .ce1       ( int_bnr_color_curve_y_ce1 ),
    .we1       ( int_bnr_color_curve_y_be1 ),
    .d1        ( int_bnr_color_curve_y_d1 ),
    .q1        ( int_bnr_color_curve_y_q1 )
);
// int_stat_ae_rect
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 2 )
) int_stat_ae_rect (
    .clk0      ( ACLK ),
    .address0  ( int_stat_ae_rect_address0 ),
    .ce0       ( int_stat_ae_rect_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {14{1'b0}} ),
    .q0        ( int_stat_ae_rect_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_stat_ae_rect_address1 ),
    .ce1       ( int_stat_ae_rect_ce1 ),
    .we1       ( int_stat_ae_rect_be1 ),
    .d1        ( int_stat_ae_rect_d1 ),
    .q1        ( int_stat_ae_rect_q1 )
);
// int_stat_awb_rect
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 2 )
) int_stat_awb_rect (
    .clk0      ( ACLK ),
    .address0  ( int_stat_awb_rect_address0 ),
    .ce0       ( int_stat_awb_rect_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {14{1'b0}} ),
    .q0        ( int_stat_awb_rect_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_stat_awb_rect_address1 ),
    .ce1       ( int_stat_awb_rect_ce1 ),
    .we1       ( int_stat_awb_rect_be1 ),
    .d1        ( int_stat_awb_rect_d1 ),
    .q1        ( int_stat_awb_rect_q1 )
);
// int_stat_awb_min_val
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 2 )
) int_stat_awb_min_val (
    .clk0      ( ACLK ),
    .address0  ( int_stat_awb_min_val_address0 ),
    .ce0       ( int_stat_awb_min_val_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {12{1'b0}} ),
    .q0        ( int_stat_awb_min_val_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_stat_awb_min_val_address1 ),
    .ce1       ( int_stat_awb_min_val_ce1 ),
    .we1       ( int_stat_awb_min_val_be1 ),
    .d1        ( int_stat_awb_min_val_d1 ),
    .q1        ( int_stat_awb_min_val_q1 )
);
// int_stat_ae_out_cnt
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "S2P" ),
    .BYTES     ( 5 ),
    .DEPTH     ( 4 )
) int_stat_ae_out_cnt (
    .clk0      ( ACLK ),
    .address0  ( int_stat_ae_out_cnt_address0 ),
    .ce0       ( int_stat_ae_out_cnt_ce0 ),
    .we0       ( int_stat_ae_out_cnt_be0 ),
    .d0        ( int_stat_ae_out_cnt_d0 ),
    .q0        (  ),
    .clk1      ( ACLK ),
    .address1  ( int_stat_ae_out_cnt_address1 ),
    .ce1       ( int_stat_ae_out_cnt_ce1 ),
    .we1       ( {5{1'b0}} ),
    .d1        ( {36{1'b0}} ),
    .q1        ( int_stat_ae_out_cnt_q1 )
);
// int_stat_ae_out_sum
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "S2P" ),
    .BYTES     ( 5 ),
    .DEPTH     ( 4 )
) int_stat_ae_out_sum (
    .clk0      ( ACLK ),
    .address0  ( int_stat_ae_out_sum_address0 ),
    .ce0       ( int_stat_ae_out_sum_ce0 ),
    .we0       ( int_stat_ae_out_sum_be0 ),
    .d0        ( int_stat_ae_out_sum_d0 ),
    .q0        (  ),
    .clk1      ( ACLK ),
    .address1  ( int_stat_ae_out_sum_address1 ),
    .ce1       ( int_stat_ae_out_sum_ce1 ),
    .we1       ( {5{1'b0}} ),
    .d1        ( {36{1'b0}} ),
    .q1        ( int_stat_ae_out_sum_q1 )
);
// int_stat_awb_max_val
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 2 )
) int_stat_awb_max_val (
    .clk0      ( ACLK ),
    .address0  ( int_stat_awb_max_val_address0 ),
    .ce0       ( int_stat_awb_max_val_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {12{1'b0}} ),
    .q0        ( int_stat_awb_max_val_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_stat_awb_max_val_address1 ),
    .ce1       ( int_stat_awb_max_val_ce1 ),
    .we1       ( int_stat_awb_max_val_be1 ),
    .d1        ( int_stat_awb_max_val_d1 ),
    .q1        ( int_stat_awb_max_val_q1 )
);
// int_wb_gain
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 2 )
) int_wb_gain (
    .clk0      ( ACLK ),
    .address0  ( int_wb_gain_address0 ),
    .ce0       ( int_wb_gain_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {12{1'b0}} ),
    .q0        ( int_wb_gain_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_wb_gain_address1 ),
    .ce1       ( int_wb_gain_ce1 ),
    .we1       ( int_wb_gain_be1 ),
    .d1        ( int_wb_gain_d1 ),
    .q1        ( int_wb_gain_q1 )
);
// int_ccm_offset
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 2 )
) int_ccm_offset (
    .clk0      ( ACLK ),
    .address0  ( int_ccm_offset_address0 ),
    .ce0       ( int_ccm_offset_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {12{1'b0}} ),
    .q0        ( int_ccm_offset_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_ccm_offset_address1 ),
    .ce1       ( int_ccm_offset_ce1 ),
    .we1       ( int_ccm_offset_be1 ),
    .d1        ( int_ccm_offset_d1 ),
    .q1        ( int_ccm_offset_q1 )
);
// int_stat_awb_out_cnt
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "S2P" ),
    .BYTES     ( 5 ),
    .DEPTH     ( 3 )
) int_stat_awb_out_cnt (
    .clk0      ( ACLK ),
    .address0  ( int_stat_awb_out_cnt_address0 ),
    .ce0       ( int_stat_awb_out_cnt_ce0 ),
    .we0       ( int_stat_awb_out_cnt_be0 ),
    .d0        ( int_stat_awb_out_cnt_d0 ),
    .q0        (  ),
    .clk1      ( ACLK ),
    .address1  ( int_stat_awb_out_cnt_address1 ),
    .ce1       ( int_stat_awb_out_cnt_ce1 ),
    .we1       ( {5{1'b0}} ),
    .d1        ( {36{1'b0}} ),
    .q1        ( int_stat_awb_out_cnt_q1 )
);
// int_stat_awb_out_sum
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "S2P" ),
    .BYTES     ( 5 ),
    .DEPTH     ( 3 )
) int_stat_awb_out_sum (
    .clk0      ( ACLK ),
    .address0  ( int_stat_awb_out_sum_address0 ),
    .ce0       ( int_stat_awb_out_sum_ce0 ),
    .we0       ( int_stat_awb_out_sum_be0 ),
    .d0        ( int_stat_awb_out_sum_d0 ),
    .q0        (  ),
    .clk1      ( ACLK ),
    .address1  ( int_stat_awb_out_sum_address1 ),
    .ce1       ( int_stat_awb_out_sum_ce1 ),
    .we1       ( {5{1'b0}} ),
    .d1        ( {36{1'b0}} ),
    .q1        ( int_stat_awb_out_sum_q1 )
);
// int_ccm_matrix
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 5 )
) int_ccm_matrix (
    .clk0      ( ACLK ),
    .address0  ( int_ccm_matrix_address0 ),
    .ce0       ( int_ccm_matrix_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {12{1'b0}} ),
    .q0        ( int_ccm_matrix_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_ccm_matrix_address1 ),
    .ce1       ( int_ccm_matrix_ce1 ),
    .we1       ( int_ccm_matrix_be1 ),
    .d1        ( int_ccm_matrix_d1 ),
    .q1        ( int_ccm_matrix_q1 )
);
// int_ynr_color_curve_x
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 3 )
) int_ynr_color_curve_x (
    .clk0      ( ACLK ),
    .address0  ( int_ynr_color_curve_x_address0 ),
    .ce0       ( int_ynr_color_curve_x_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {8{1'b0}} ),
    .q0        ( int_ynr_color_curve_x_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_ynr_color_curve_x_address1 ),
    .ce1       ( int_ynr_color_curve_x_ce1 ),
    .we1       ( int_ynr_color_curve_x_be1 ),
    .d1        ( int_ynr_color_curve_x_d1 ),
    .q1        ( int_ynr_color_curve_x_q1 )
);
// int_ynr_color_curve_y
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 3 )
) int_ynr_color_curve_y (
    .clk0      ( ACLK ),
    .address0  ( int_ynr_color_curve_y_address0 ),
    .ce0       ( int_ynr_color_curve_y_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {5{1'b0}} ),
    .q0        ( int_ynr_color_curve_y_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_ynr_color_curve_y_address1 ),
    .ce1       ( int_ynr_color_curve_y_ce1 ),
    .we1       ( int_ynr_color_curve_y_be1 ),
    .d1        ( int_ynr_color_curve_y_d1 ),
    .q1        ( int_ynr_color_curve_y_q1 )
);
// int_ynr_space_kernel
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 13 )
) int_ynr_space_kernel (
    .clk0      ( ACLK ),
    .address0  ( int_ynr_space_kernel_address0 ),
    .ce0       ( int_ynr_space_kernel_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {5{1'b0}} ),
    .q0        ( int_ynr_space_kernel_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_ynr_space_kernel_address1 ),
    .ce1       ( int_ynr_space_kernel_ce1 ),
    .we1       ( int_ynr_space_kernel_be1 ),
    .d1        ( int_ynr_space_kernel_d1 ),
    .q1        ( int_ynr_space_kernel_q1 )
);
// int_crop_rect
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 2 )
) int_crop_rect (
    .clk0      ( ACLK ),
    .address0  ( int_crop_rect_address0 ),
    .ce0       ( int_crop_rect_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {14{1'b0}} ),
    .q0        ( int_crop_rect_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_crop_rect_address1 ),
    .ce1       ( int_crop_rect_ce1 ),
    .we1       ( int_crop_rect_be1 ),
    .d1        ( int_crop_rect_d1 ),
    .q1        ( int_crop_rect_q1 )
);
// int_osd_rect
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 2 )
) int_osd_rect (
    .clk0      ( ACLK ),
    .address0  ( int_osd_rect_address0 ),
    .ce0       ( int_osd_rect_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {14{1'b0}} ),
    .q0        ( int_osd_rect_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_osd_rect_address1 ),
    .ce1       ( int_osd_rect_ce1 ),
    .we1       ( int_osd_rect_be1 ),
    .d1        ( int_osd_rect_d1 ),
    .q1        ( int_osd_rect_q1 )
);
// int_crop_rect_1
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 2 )
) int_crop_rect_1 (
    .clk0      ( ACLK ),
    .address0  ( int_crop_rect_1_address0 ),
    .ce0       ( int_crop_rect_1_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {14{1'b0}} ),
    .q0        ( int_crop_rect_1_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_crop_rect_1_address1 ),
    .ce1       ( int_crop_rect_1_ce1 ),
    .we1       ( int_crop_rect_1_be1 ),
    .d1        ( int_crop_rect_1_d1 ),
    .q1        ( int_crop_rect_1_q1 )
);
// int_osd_rect_1
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 2 )
) int_osd_rect_1 (
    .clk0      ( ACLK ),
    .address0  ( int_osd_rect_1_address0 ),
    .ce0       ( int_osd_rect_1_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {14{1'b0}} ),
    .q0        ( int_osd_rect_1_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_osd_rect_1_address1 ),
    .ce1       ( int_osd_rect_1_ce1 ),
    .we1       ( int_osd_rect_1_be1 ),
    .d1        ( int_osd_rect_1_d1 ),
    .q1        ( int_osd_rect_1_q1 )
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
// int_lsc_grid_gain_table
cisp_lite_CTRL_s_axi_ram #(
    .MEM_STYLE ( "auto" ),
    .MEM_TYPE  ( "2P" ),
    .BYTES     ( 4 ),
    .DEPTH     ( 384 )
) int_lsc_grid_gain_table (
    .clk0      ( ACLK ),
    .address0  ( int_lsc_grid_gain_table_address0 ),
    .ce0       ( int_lsc_grid_gain_table_ce0 ),
    .we0       ( {4{1'b0}} ),
    .d0        ( {12{1'b0}} ),
    .q0        ( int_lsc_grid_gain_table_q0 ),
    .clk1      ( ACLK ),
    .address1  ( int_lsc_grid_gain_table_address1 ),
    .ce1       ( int_lsc_grid_gain_table_ce1 ),
    .we1       ( int_lsc_grid_gain_table_be1 ),
    .d1        ( int_lsc_grid_gain_table_d1 ),
    .q1        ( int_lsc_grid_gain_table_q1 )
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
assign RVALID  = (rstate == RDDATA) & !int_blc_black_val_read & !int_blc_mul_coeff_read & !int_bnr_space_kernel_2_read & !int_bnr_space_kernel_1_read & !int_bnr_color_curve_x_read & !int_bnr_color_curve_y_read & !int_stat_ae_rect_read & !int_stat_awb_rect_read & !int_stat_awb_min_val_read & !int_stat_ae_out_cnt_read & !int_stat_ae_out_sum_read & !int_stat_awb_max_val_read & !int_wb_gain_read & !int_ccm_offset_read & !int_stat_awb_out_cnt_read & !int_stat_awb_out_sum_read & !int_ccm_matrix_read & !int_ynr_color_curve_x_read & !int_ynr_color_curve_y_read & !int_ynr_space_kernel_read & !int_crop_rect_read & !int_osd_rect_read & !int_crop_rect_1_read & !int_osd_rect_1_read & !int_gamma_lut_table_read & !int_lsc_grid_gain_table_read & !int_osd_ram_read & !int_osd_ram_1_read & !int_stat_ae_out_hist_read;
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
                ADDR_BAYER_DATA_0: begin
                    rdata <= int_bayer[1:0];
                end
                ADDR_WIDTH_DATA_0: begin
                    rdata <= int_width[13:0];
                end
                ADDR_HEIGHT_DATA_0: begin
                    rdata <= int_height[13:0];
                end
                ADDR_ENABLE_DATA_0: begin
                    rdata <= int_enable[31:0];
                end
                ADDR_DPC_THRESHOLD_DATA_0: begin
                    rdata <= int_dpc_threshold[11:0];
                end
                ADDR_DGAIN_GAIN_DATA_0: begin
                    rdata <= int_dgain_gain[11:0];
                end
                ADDR_LSC_GRID_WIDTH_DATA_0: begin
                    rdata <= int_lsc_grid_width[13:0];
                end
                ADDR_LSC_GRID_HEIGHT_DATA_0: begin
                    rdata <= int_lsc_grid_height[13:0];
                end
                ADDR_LSC_GRID_WIDTH_MUL_DATA_0: begin
                    rdata <= int_lsc_grid_width_mul[15:0];
                end
                ADDR_LSC_GRID_WIDTH_RSHIFT_DATA_0: begin
                    rdata <= int_lsc_grid_width_rshift[3:0];
                end
                ADDR_LSC_GRID_HEIGHT_MUL_DATA_0: begin
                    rdata <= int_lsc_grid_height_mul[15:0];
                end
                ADDR_LSC_GRID_HEIGHT_RSHIFT_DATA_0: begin
                    rdata <= int_lsc_grid_height_rshift[3:0];
                end
                ADDR_YNR_CNR_LEVEL_DATA_0: begin
                    rdata <= int_ynr_cnr_level[3:0];
                end
                ADDR_EE_STRENGTH_DATA_0: begin
                    rdata <= int_ee_strength[7:0];
                end
                ADDR_VIP_ENABLE_DATA_0: begin
                    rdata <= int_vip_enable[31:0];
                end
                ADDR_DSCALE_H_DATA_0: begin
                    rdata <= int_dscale_h[1:0];
                end
                ADDR_DSCALE_V_DATA_0: begin
                    rdata <= int_dscale_v[1:0];
                end
                ADDR_OSD_COLOR_FG_DATA_0: begin
                    rdata <= int_osd_color_fg[23:0];
                end
                ADDR_OSD_COLOR_BG_DATA_0: begin
                    rdata <= int_osd_color_bg[23:0];
                end
                ADDR_OSD_BLEND_DATA_0: begin
                    rdata <= int_osd_blend[7:0];
                end
                ADDR_YUV444TO422_MODE_DATA_0: begin
                    rdata <= int_yuv444to422_mode[1:0];
                end
                ADDR_VIP_ENABLE_1_DATA_0: begin
                    rdata <= int_vip_enable_1[31:0];
                end
                ADDR_DSCALE_H_1_DATA_0: begin
                    rdata <= int_dscale_h_1[1:0];
                end
                ADDR_DSCALE_V_1_DATA_0: begin
                    rdata <= int_dscale_v_1[1:0];
                end
                ADDR_OSD_COLOR_FG_1_DATA_0: begin
                    rdata <= int_osd_color_fg_1[23:0];
                end
                ADDR_OSD_COLOR_BG_1_DATA_0: begin
                    rdata <= int_osd_color_bg_1[23:0];
                end
                ADDR_OSD_BLEND_1_DATA_0: begin
                    rdata <= int_osd_blend_1[7:0];
                end
                ADDR_YUV444TO422_MODE_1_DATA_0: begin
                    rdata <= int_yuv444to422_mode_1[1:0];
                end
            endcase
        end
        else if (int_blc_black_val_read) begin
            rdata <= int_blc_black_val_q1;
        end
        else if (int_blc_mul_coeff_read) begin
            rdata <= int_blc_mul_coeff_q1;
        end
        else if (int_bnr_space_kernel_2_read) begin
            rdata <= int_bnr_space_kernel_2_q1;
        end
        else if (int_bnr_space_kernel_1_read) begin
            rdata <= int_bnr_space_kernel_1_q1;
        end
        else if (int_bnr_color_curve_x_read) begin
            rdata <= int_bnr_color_curve_x_q1;
        end
        else if (int_bnr_color_curve_y_read) begin
            rdata <= int_bnr_color_curve_y_q1;
        end
        else if (int_stat_ae_rect_read) begin
            rdata <= int_stat_ae_rect_q1;
        end
        else if (int_stat_awb_rect_read) begin
            rdata <= int_stat_awb_rect_q1;
        end
        else if (int_stat_awb_min_val_read) begin
            rdata <= int_stat_awb_min_val_q1;
        end
        else if (int_stat_ae_out_cnt_read) begin
            rdata <= int_stat_ae_out_cnt_q1 >> (int_stat_ae_out_cnt_shift1 * 32);
        end
        else if (int_stat_ae_out_sum_read) begin
            rdata <= int_stat_ae_out_sum_q1 >> (int_stat_ae_out_sum_shift1 * 32);
        end
        else if (int_stat_awb_max_val_read) begin
            rdata <= int_stat_awb_max_val_q1;
        end
        else if (int_wb_gain_read) begin
            rdata <= int_wb_gain_q1;
        end
        else if (int_ccm_offset_read) begin
            rdata <= int_ccm_offset_q1;
        end
        else if (int_stat_awb_out_cnt_read) begin
            rdata <= int_stat_awb_out_cnt_q1 >> (int_stat_awb_out_cnt_shift1 * 32);
        end
        else if (int_stat_awb_out_sum_read) begin
            rdata <= int_stat_awb_out_sum_q1 >> (int_stat_awb_out_sum_shift1 * 32);
        end
        else if (int_ccm_matrix_read) begin
            rdata <= int_ccm_matrix_q1;
        end
        else if (int_ynr_color_curve_x_read) begin
            rdata <= int_ynr_color_curve_x_q1;
        end
        else if (int_ynr_color_curve_y_read) begin
            rdata <= int_ynr_color_curve_y_q1;
        end
        else if (int_ynr_space_kernel_read) begin
            rdata <= int_ynr_space_kernel_q1;
        end
        else if (int_crop_rect_read) begin
            rdata <= int_crop_rect_q1;
        end
        else if (int_osd_rect_read) begin
            rdata <= int_osd_rect_q1;
        end
        else if (int_crop_rect_1_read) begin
            rdata <= int_crop_rect_1_q1;
        end
        else if (int_osd_rect_1_read) begin
            rdata <= int_osd_rect_1_q1;
        end
        else if (int_gamma_lut_table_read) begin
            rdata <= int_gamma_lut_table_q1;
        end
        else if (int_lsc_grid_gain_table_read) begin
            rdata <= int_lsc_grid_gain_table_q1;
        end
        else if (int_osd_ram_read) begin
            rdata <= int_osd_ram_q1;
        end
        else if (int_osd_ram_1_read) begin
            rdata <= int_osd_ram_1_q1;
        end
        else if (int_stat_ae_out_hist_read) begin
            rdata <= int_stat_ae_out_hist_q1 >> (int_stat_ae_out_hist_shift1 * 32);
        end
    end
end


//------------------------Register logic-----------------
assign interrupt              = int_interrupt;
assign ap_start               = int_ap_start;
assign task_ap_done           = (ap_done && !auto_restart_status) || auto_restart_done;
assign task_ap_ready          = ap_ready && !int_auto_restart;
assign auto_restart_done      = auto_restart_status && (ap_idle && !int_ap_idle);
assign bayer                  = int_bayer;
assign width                  = int_width;
assign height                 = int_height;
assign enable                 = int_enable;
assign dpc_threshold          = int_dpc_threshold;
assign dgain_gain             = int_dgain_gain;
assign lsc_grid_width         = int_lsc_grid_width;
assign lsc_grid_height        = int_lsc_grid_height;
assign lsc_grid_width_mul     = int_lsc_grid_width_mul;
assign lsc_grid_width_rshift  = int_lsc_grid_width_rshift;
assign lsc_grid_height_mul    = int_lsc_grid_height_mul;
assign lsc_grid_height_rshift = int_lsc_grid_height_rshift;
assign ynr_cnr_level          = int_ynr_cnr_level;
assign ee_strength            = int_ee_strength;
assign vip_enable             = int_vip_enable;
assign dscale_h               = int_dscale_h;
assign dscale_v               = int_dscale_v;
assign osd_color_fg           = int_osd_color_fg;
assign osd_color_bg           = int_osd_color_bg;
assign osd_blend              = int_osd_blend;
assign yuv444to422_mode       = int_yuv444to422_mode;
assign vip_enable_1           = int_vip_enable_1;
assign dscale_h_1             = int_dscale_h_1;
assign dscale_v_1             = int_dscale_v_1;
assign osd_color_fg_1         = int_osd_color_fg_1;
assign osd_color_bg_1         = int_osd_color_bg_1;
assign osd_blend_1            = int_osd_blend_1;
assign yuv444to422_mode_1     = int_yuv444to422_mode_1;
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

// int_bayer[1:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_bayer[1:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_BAYER_DATA_0)
            int_bayer[1:0] <= (WDATA[31:0] & wmask) | (int_bayer[1:0] & ~wmask);
    end
end

// int_width[13:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_width[13:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_WIDTH_DATA_0)
            int_width[13:0] <= (WDATA[31:0] & wmask) | (int_width[13:0] & ~wmask);
    end
end

// int_height[13:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_height[13:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_HEIGHT_DATA_0)
            int_height[13:0] <= (WDATA[31:0] & wmask) | (int_height[13:0] & ~wmask);
    end
end

// int_enable[31:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_enable[31:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_ENABLE_DATA_0)
            int_enable[31:0] <= (WDATA[31:0] & wmask) | (int_enable[31:0] & ~wmask);
    end
end

// int_dpc_threshold[11:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_dpc_threshold[11:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_DPC_THRESHOLD_DATA_0)
            int_dpc_threshold[11:0] <= (WDATA[31:0] & wmask) | (int_dpc_threshold[11:0] & ~wmask);
    end
end

// int_dgain_gain[11:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_dgain_gain[11:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_DGAIN_GAIN_DATA_0)
            int_dgain_gain[11:0] <= (WDATA[31:0] & wmask) | (int_dgain_gain[11:0] & ~wmask);
    end
end

// int_lsc_grid_width[13:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_lsc_grid_width[13:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_LSC_GRID_WIDTH_DATA_0)
            int_lsc_grid_width[13:0] <= (WDATA[31:0] & wmask) | (int_lsc_grid_width[13:0] & ~wmask);
    end
end

// int_lsc_grid_height[13:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_lsc_grid_height[13:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_LSC_GRID_HEIGHT_DATA_0)
            int_lsc_grid_height[13:0] <= (WDATA[31:0] & wmask) | (int_lsc_grid_height[13:0] & ~wmask);
    end
end

// int_lsc_grid_width_mul[15:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_lsc_grid_width_mul[15:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_LSC_GRID_WIDTH_MUL_DATA_0)
            int_lsc_grid_width_mul[15:0] <= (WDATA[31:0] & wmask) | (int_lsc_grid_width_mul[15:0] & ~wmask);
    end
end

// int_lsc_grid_width_rshift[3:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_lsc_grid_width_rshift[3:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_LSC_GRID_WIDTH_RSHIFT_DATA_0)
            int_lsc_grid_width_rshift[3:0] <= (WDATA[31:0] & wmask) | (int_lsc_grid_width_rshift[3:0] & ~wmask);
    end
end

// int_lsc_grid_height_mul[15:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_lsc_grid_height_mul[15:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_LSC_GRID_HEIGHT_MUL_DATA_0)
            int_lsc_grid_height_mul[15:0] <= (WDATA[31:0] & wmask) | (int_lsc_grid_height_mul[15:0] & ~wmask);
    end
end

// int_lsc_grid_height_rshift[3:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_lsc_grid_height_rshift[3:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_LSC_GRID_HEIGHT_RSHIFT_DATA_0)
            int_lsc_grid_height_rshift[3:0] <= (WDATA[31:0] & wmask) | (int_lsc_grid_height_rshift[3:0] & ~wmask);
    end
end

// int_ynr_cnr_level[3:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_ynr_cnr_level[3:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_YNR_CNR_LEVEL_DATA_0)
            int_ynr_cnr_level[3:0] <= (WDATA[31:0] & wmask) | (int_ynr_cnr_level[3:0] & ~wmask);
    end
end

// int_ee_strength[7:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_ee_strength[7:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_EE_STRENGTH_DATA_0)
            int_ee_strength[7:0] <= (WDATA[31:0] & wmask) | (int_ee_strength[7:0] & ~wmask);
    end
end

// int_vip_enable[31:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_vip_enable[31:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_VIP_ENABLE_DATA_0)
            int_vip_enable[31:0] <= (WDATA[31:0] & wmask) | (int_vip_enable[31:0] & ~wmask);
    end
end

// int_dscale_h[1:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_dscale_h[1:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_DSCALE_H_DATA_0)
            int_dscale_h[1:0] <= (WDATA[31:0] & wmask) | (int_dscale_h[1:0] & ~wmask);
    end
end

// int_dscale_v[1:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_dscale_v[1:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_DSCALE_V_DATA_0)
            int_dscale_v[1:0] <= (WDATA[31:0] & wmask) | (int_dscale_v[1:0] & ~wmask);
    end
end

// int_osd_color_fg[23:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_osd_color_fg[23:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_OSD_COLOR_FG_DATA_0)
            int_osd_color_fg[23:0] <= (WDATA[31:0] & wmask) | (int_osd_color_fg[23:0] & ~wmask);
    end
end

// int_osd_color_bg[23:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_osd_color_bg[23:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_OSD_COLOR_BG_DATA_0)
            int_osd_color_bg[23:0] <= (WDATA[31:0] & wmask) | (int_osd_color_bg[23:0] & ~wmask);
    end
end

// int_osd_blend[7:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_osd_blend[7:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_OSD_BLEND_DATA_0)
            int_osd_blend[7:0] <= (WDATA[31:0] & wmask) | (int_osd_blend[7:0] & ~wmask);
    end
end

// int_yuv444to422_mode[1:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_yuv444to422_mode[1:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_YUV444TO422_MODE_DATA_0)
            int_yuv444to422_mode[1:0] <= (WDATA[31:0] & wmask) | (int_yuv444to422_mode[1:0] & ~wmask);
    end
end

// int_vip_enable_1[31:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_vip_enable_1[31:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_VIP_ENABLE_1_DATA_0)
            int_vip_enable_1[31:0] <= (WDATA[31:0] & wmask) | (int_vip_enable_1[31:0] & ~wmask);
    end
end

// int_dscale_h_1[1:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_dscale_h_1[1:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_DSCALE_H_1_DATA_0)
            int_dscale_h_1[1:0] <= (WDATA[31:0] & wmask) | (int_dscale_h_1[1:0] & ~wmask);
    end
end

// int_dscale_v_1[1:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_dscale_v_1[1:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_DSCALE_V_1_DATA_0)
            int_dscale_v_1[1:0] <= (WDATA[31:0] & wmask) | (int_dscale_v_1[1:0] & ~wmask);
    end
end

// int_osd_color_fg_1[23:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_osd_color_fg_1[23:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_OSD_COLOR_FG_1_DATA_0)
            int_osd_color_fg_1[23:0] <= (WDATA[31:0] & wmask) | (int_osd_color_fg_1[23:0] & ~wmask);
    end
end

// int_osd_color_bg_1[23:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_osd_color_bg_1[23:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_OSD_COLOR_BG_1_DATA_0)
            int_osd_color_bg_1[23:0] <= (WDATA[31:0] & wmask) | (int_osd_color_bg_1[23:0] & ~wmask);
    end
end

// int_osd_blend_1[7:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_osd_blend_1[7:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_OSD_BLEND_1_DATA_0)
            int_osd_blend_1[7:0] <= (WDATA[31:0] & wmask) | (int_osd_blend_1[7:0] & ~wmask);
    end
end

// int_yuv444to422_mode_1[1:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_yuv444to422_mode_1[1:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_YUV444TO422_MODE_1_DATA_0)
            int_yuv444to422_mode_1[1:0] <= (WDATA[31:0] & wmask) | (int_yuv444to422_mode_1[1:0] & ~wmask);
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
// blc_black_val
assign int_blc_black_val_address0       = blc_black_val_address0 >> 1;
assign int_blc_black_val_ce0            = blc_black_val_ce0;
assign blc_black_val_q0                 = int_blc_black_val_q0 >> (int_blc_black_val_shift0 * 16);
assign int_blc_black_val_address1       = ar_hs? raddr[2:2] : waddr[2:2];
assign int_blc_black_val_ce1            = ar_hs | (int_blc_black_val_write & WVALID);
assign int_blc_black_val_we1            = int_blc_black_val_write & w_hs;
assign int_blc_black_val_be1            = int_blc_black_val_we1 ? WSTRB : 'b0;
assign int_blc_black_val_d1             = WDATA;
// blc_mul_coeff
assign int_blc_mul_coeff_address0       = blc_mul_coeff_address0 >> 1;
assign int_blc_mul_coeff_ce0            = blc_mul_coeff_ce0;
assign blc_mul_coeff_q0                 = int_blc_mul_coeff_q0 >> (int_blc_mul_coeff_shift0 * 16);
assign int_blc_mul_coeff_address1       = ar_hs? raddr[2:2] : waddr[2:2];
assign int_blc_mul_coeff_ce1            = ar_hs | (int_blc_mul_coeff_write & WVALID);
assign int_blc_mul_coeff_we1            = int_blc_mul_coeff_write & w_hs;
assign int_blc_mul_coeff_be1            = int_blc_mul_coeff_we1 ? WSTRB : 'b0;
assign int_blc_mul_coeff_d1             = WDATA;
// bnr_space_kernel_2
assign int_bnr_space_kernel_2_address0  = bnr_space_kernel_2_address0 >> 2;
assign int_bnr_space_kernel_2_ce0       = bnr_space_kernel_2_ce0;
assign bnr_space_kernel_2_q0            = int_bnr_space_kernel_2_q0 >> (int_bnr_space_kernel_2_shift0 * 8);
assign int_bnr_space_kernel_2_address1  = ar_hs? raddr[2:2] : waddr[2:2];
assign int_bnr_space_kernel_2_ce1       = ar_hs | (int_bnr_space_kernel_2_write & WVALID);
assign int_bnr_space_kernel_2_we1       = int_bnr_space_kernel_2_write & w_hs;
assign int_bnr_space_kernel_2_be1       = int_bnr_space_kernel_2_we1 ? WSTRB : 'b0;
assign int_bnr_space_kernel_2_d1        = WDATA;
// bnr_space_kernel_1
assign int_bnr_space_kernel_1_address0  = bnr_space_kernel_1_address0 >> 2;
assign int_bnr_space_kernel_1_ce0       = bnr_space_kernel_1_ce0;
assign bnr_space_kernel_1_q0            = int_bnr_space_kernel_1_q0 >> (int_bnr_space_kernel_1_shift0 * 8);
assign int_bnr_space_kernel_1_address1  = ar_hs? raddr[3:2] : waddr[3:2];
assign int_bnr_space_kernel_1_ce1       = ar_hs | (int_bnr_space_kernel_1_write & WVALID);
assign int_bnr_space_kernel_1_we1       = int_bnr_space_kernel_1_write & w_hs;
assign int_bnr_space_kernel_1_be1       = int_bnr_space_kernel_1_we1 ? WSTRB : 'b0;
assign int_bnr_space_kernel_1_d1        = WDATA;
// bnr_color_curve_x
assign int_bnr_color_curve_x_address0   = bnr_color_curve_x_address0 >> 1;
assign int_bnr_color_curve_x_ce0        = bnr_color_curve_x_ce0;
assign bnr_color_curve_x_q0             = int_bnr_color_curve_x_q0 >> (int_bnr_color_curve_x_shift0 * 16);
assign int_bnr_color_curve_x_address1   = ar_hs? raddr[4:2] : waddr[4:2];
assign int_bnr_color_curve_x_ce1        = ar_hs | (int_bnr_color_curve_x_write & WVALID);
assign int_bnr_color_curve_x_we1        = int_bnr_color_curve_x_write & w_hs;
assign int_bnr_color_curve_x_be1        = int_bnr_color_curve_x_we1 ? WSTRB : 'b0;
assign int_bnr_color_curve_x_d1         = WDATA;
// bnr_color_curve_y
assign int_bnr_color_curve_y_address0   = bnr_color_curve_y_address0 >> 2;
assign int_bnr_color_curve_y_ce0        = bnr_color_curve_y_ce0;
assign bnr_color_curve_y_q0             = int_bnr_color_curve_y_q0 >> (int_bnr_color_curve_y_shift0 * 8);
assign int_bnr_color_curve_y_address1   = ar_hs? raddr[3:2] : waddr[3:2];
assign int_bnr_color_curve_y_ce1        = ar_hs | (int_bnr_color_curve_y_write & WVALID);
assign int_bnr_color_curve_y_we1        = int_bnr_color_curve_y_write & w_hs;
assign int_bnr_color_curve_y_be1        = int_bnr_color_curve_y_we1 ? WSTRB : 'b0;
assign int_bnr_color_curve_y_d1         = WDATA;
// stat_ae_rect
assign int_stat_ae_rect_address0        = stat_ae_rect_address0 >> 1;
assign int_stat_ae_rect_ce0             = stat_ae_rect_ce0;
assign stat_ae_rect_q0                  = int_stat_ae_rect_q0 >> (int_stat_ae_rect_shift0 * 16);
assign int_stat_ae_rect_address1        = ar_hs? raddr[2:2] : waddr[2:2];
assign int_stat_ae_rect_ce1             = ar_hs | (int_stat_ae_rect_write & WVALID);
assign int_stat_ae_rect_we1             = int_stat_ae_rect_write & w_hs;
assign int_stat_ae_rect_be1             = int_stat_ae_rect_we1 ? WSTRB : 'b0;
assign int_stat_ae_rect_d1              = WDATA;
// stat_awb_rect
assign int_stat_awb_rect_address0       = stat_awb_rect_address0 >> 1;
assign int_stat_awb_rect_ce0            = stat_awb_rect_ce0;
assign stat_awb_rect_q0                 = int_stat_awb_rect_q0 >> (int_stat_awb_rect_shift0 * 16);
assign int_stat_awb_rect_address1       = ar_hs? raddr[2:2] : waddr[2:2];
assign int_stat_awb_rect_ce1            = ar_hs | (int_stat_awb_rect_write & WVALID);
assign int_stat_awb_rect_we1            = int_stat_awb_rect_write & w_hs;
assign int_stat_awb_rect_be1            = int_stat_awb_rect_we1 ? WSTRB : 'b0;
assign int_stat_awb_rect_d1             = WDATA;
// stat_awb_min_val
assign int_stat_awb_min_val_address0    = stat_awb_min_val_address0 >> 1;
assign int_stat_awb_min_val_ce0         = stat_awb_min_val_ce0;
assign stat_awb_min_val_q0              = int_stat_awb_min_val_q0 >> (int_stat_awb_min_val_shift0 * 16);
assign int_stat_awb_min_val_address1    = ar_hs? raddr[2:2] : waddr[2:2];
assign int_stat_awb_min_val_ce1         = ar_hs | (int_stat_awb_min_val_write & WVALID);
assign int_stat_awb_min_val_we1         = int_stat_awb_min_val_write & w_hs;
assign int_stat_awb_min_val_be1         = int_stat_awb_min_val_we1 ? WSTRB : 'b0;
assign int_stat_awb_min_val_d1          = WDATA;
// stat_ae_out_cnt
assign int_stat_ae_out_cnt_address0     = stat_ae_out_cnt_address0;
assign int_stat_ae_out_cnt_ce0          = stat_ae_out_cnt_ce0;
assign int_stat_ae_out_cnt_be0          = {5{stat_ae_out_cnt_we0}};
assign int_stat_ae_out_cnt_d0           = stat_ae_out_cnt_d0;
assign int_stat_ae_out_cnt_address1     = ar_hs? raddr[4:3] : waddr[4:3];
assign int_stat_ae_out_cnt_ce1          = ar_hs | (int_stat_ae_out_cnt_write & WVALID);
// stat_ae_out_sum
assign int_stat_ae_out_sum_address0     = stat_ae_out_sum_address0;
assign int_stat_ae_out_sum_ce0          = stat_ae_out_sum_ce0;
assign int_stat_ae_out_sum_be0          = {5{stat_ae_out_sum_we0}};
assign int_stat_ae_out_sum_d0           = stat_ae_out_sum_d0;
assign int_stat_ae_out_sum_address1     = ar_hs? raddr[4:3] : waddr[4:3];
assign int_stat_ae_out_sum_ce1          = ar_hs | (int_stat_ae_out_sum_write & WVALID);
// stat_awb_max_val
assign int_stat_awb_max_val_address0    = stat_awb_max_val_address0 >> 1;
assign int_stat_awb_max_val_ce0         = stat_awb_max_val_ce0;
assign stat_awb_max_val_q0              = int_stat_awb_max_val_q0 >> (int_stat_awb_max_val_shift0 * 16);
assign int_stat_awb_max_val_address1    = ar_hs? raddr[2:2] : waddr[2:2];
assign int_stat_awb_max_val_ce1         = ar_hs | (int_stat_awb_max_val_write & WVALID);
assign int_stat_awb_max_val_we1         = int_stat_awb_max_val_write & w_hs;
assign int_stat_awb_max_val_be1         = int_stat_awb_max_val_we1 ? WSTRB : 'b0;
assign int_stat_awb_max_val_d1          = WDATA;
// wb_gain
assign int_wb_gain_address0             = wb_gain_address0 >> 1;
assign int_wb_gain_ce0                  = wb_gain_ce0;
assign wb_gain_q0                       = int_wb_gain_q0 >> (int_wb_gain_shift0 * 16);
assign int_wb_gain_address1             = ar_hs? raddr[2:2] : waddr[2:2];
assign int_wb_gain_ce1                  = ar_hs | (int_wb_gain_write & WVALID);
assign int_wb_gain_we1                  = int_wb_gain_write & w_hs;
assign int_wb_gain_be1                  = int_wb_gain_we1 ? WSTRB : 'b0;
assign int_wb_gain_d1                   = WDATA;
// ccm_offset
assign int_ccm_offset_address0          = ccm_offset_address0 >> 1;
assign int_ccm_offset_ce0               = ccm_offset_ce0;
assign ccm_offset_q0                    = int_ccm_offset_q0 >> (int_ccm_offset_shift0 * 16);
assign int_ccm_offset_address1          = ar_hs? raddr[2:2] : waddr[2:2];
assign int_ccm_offset_ce1               = ar_hs | (int_ccm_offset_write & WVALID);
assign int_ccm_offset_we1               = int_ccm_offset_write & w_hs;
assign int_ccm_offset_be1               = int_ccm_offset_we1 ? WSTRB : 'b0;
assign int_ccm_offset_d1                = WDATA;
// stat_awb_out_cnt
assign int_stat_awb_out_cnt_address0    = stat_awb_out_cnt_address0;
assign int_stat_awb_out_cnt_ce0         = stat_awb_out_cnt_ce0;
assign int_stat_awb_out_cnt_be0         = {5{stat_awb_out_cnt_we0}};
assign int_stat_awb_out_cnt_d0          = stat_awb_out_cnt_d0;
assign int_stat_awb_out_cnt_address1    = ar_hs? raddr[4:3] : waddr[4:3];
assign int_stat_awb_out_cnt_ce1         = ar_hs | (int_stat_awb_out_cnt_write & WVALID);
// stat_awb_out_sum
assign int_stat_awb_out_sum_address0    = stat_awb_out_sum_address0;
assign int_stat_awb_out_sum_ce0         = stat_awb_out_sum_ce0;
assign int_stat_awb_out_sum_be0         = {5{stat_awb_out_sum_we0}};
assign int_stat_awb_out_sum_d0          = stat_awb_out_sum_d0;
assign int_stat_awb_out_sum_address1    = ar_hs? raddr[4:3] : waddr[4:3];
assign int_stat_awb_out_sum_ce1         = ar_hs | (int_stat_awb_out_sum_write & WVALID);
// ccm_matrix
assign int_ccm_matrix_address0          = ccm_matrix_address0 >> 1;
assign int_ccm_matrix_ce0               = ccm_matrix_ce0;
assign ccm_matrix_q0                    = int_ccm_matrix_q0 >> (int_ccm_matrix_shift0 * 16);
assign int_ccm_matrix_address1          = ar_hs? raddr[4:2] : waddr[4:2];
assign int_ccm_matrix_ce1               = ar_hs | (int_ccm_matrix_write & WVALID);
assign int_ccm_matrix_we1               = int_ccm_matrix_write & w_hs;
assign int_ccm_matrix_be1               = int_ccm_matrix_we1 ? WSTRB : 'b0;
assign int_ccm_matrix_d1                = WDATA;
// ynr_color_curve_x
assign int_ynr_color_curve_x_address0   = ynr_color_curve_x_address0 >> 2;
assign int_ynr_color_curve_x_ce0        = ynr_color_curve_x_ce0;
assign ynr_color_curve_x_q0             = int_ynr_color_curve_x_q0 >> (int_ynr_color_curve_x_shift0 * 8);
assign int_ynr_color_curve_x_address1   = ar_hs? raddr[3:2] : waddr[3:2];
assign int_ynr_color_curve_x_ce1        = ar_hs | (int_ynr_color_curve_x_write & WVALID);
assign int_ynr_color_curve_x_we1        = int_ynr_color_curve_x_write & w_hs;
assign int_ynr_color_curve_x_be1        = int_ynr_color_curve_x_we1 ? WSTRB : 'b0;
assign int_ynr_color_curve_x_d1         = WDATA;
// ynr_color_curve_y
assign int_ynr_color_curve_y_address0   = ynr_color_curve_y_address0 >> 2;
assign int_ynr_color_curve_y_ce0        = ynr_color_curve_y_ce0;
assign ynr_color_curve_y_q0             = int_ynr_color_curve_y_q0 >> (int_ynr_color_curve_y_shift0 * 8);
assign int_ynr_color_curve_y_address1   = ar_hs? raddr[3:2] : waddr[3:2];
assign int_ynr_color_curve_y_ce1        = ar_hs | (int_ynr_color_curve_y_write & WVALID);
assign int_ynr_color_curve_y_we1        = int_ynr_color_curve_y_write & w_hs;
assign int_ynr_color_curve_y_be1        = int_ynr_color_curve_y_we1 ? WSTRB : 'b0;
assign int_ynr_color_curve_y_d1         = WDATA;
// ynr_space_kernel
assign int_ynr_space_kernel_address0    = ynr_space_kernel_address0 >> 2;
assign int_ynr_space_kernel_ce0         = ynr_space_kernel_ce0;
assign ynr_space_kernel_q0              = int_ynr_space_kernel_q0 >> (int_ynr_space_kernel_shift0 * 8);
assign int_ynr_space_kernel_address1    = ar_hs? raddr[5:2] : waddr[5:2];
assign int_ynr_space_kernel_ce1         = ar_hs | (int_ynr_space_kernel_write & WVALID);
assign int_ynr_space_kernel_we1         = int_ynr_space_kernel_write & w_hs;
assign int_ynr_space_kernel_be1         = int_ynr_space_kernel_we1 ? WSTRB : 'b0;
assign int_ynr_space_kernel_d1          = WDATA;
// crop_rect
assign int_crop_rect_address0           = crop_rect_address0 >> 1;
assign int_crop_rect_ce0                = crop_rect_ce0;
assign crop_rect_q0                     = int_crop_rect_q0 >> (int_crop_rect_shift0 * 16);
assign int_crop_rect_address1           = ar_hs? raddr[2:2] : waddr[2:2];
assign int_crop_rect_ce1                = ar_hs | (int_crop_rect_write & WVALID);
assign int_crop_rect_we1                = int_crop_rect_write & w_hs;
assign int_crop_rect_be1                = int_crop_rect_we1 ? WSTRB : 'b0;
assign int_crop_rect_d1                 = WDATA;
// osd_rect
assign int_osd_rect_address0            = osd_rect_address0 >> 1;
assign int_osd_rect_ce0                 = osd_rect_ce0;
assign osd_rect_q0                      = int_osd_rect_q0 >> (int_osd_rect_shift0 * 16);
assign int_osd_rect_address1            = ar_hs? raddr[2:2] : waddr[2:2];
assign int_osd_rect_ce1                 = ar_hs | (int_osd_rect_write & WVALID);
assign int_osd_rect_we1                 = int_osd_rect_write & w_hs;
assign int_osd_rect_be1                 = int_osd_rect_we1 ? WSTRB : 'b0;
assign int_osd_rect_d1                  = WDATA;
// crop_rect_1
assign int_crop_rect_1_address0         = crop_rect_1_address0 >> 1;
assign int_crop_rect_1_ce0              = crop_rect_1_ce0;
assign crop_rect_1_q0                   = int_crop_rect_1_q0 >> (int_crop_rect_1_shift0 * 16);
assign int_crop_rect_1_address1         = ar_hs? raddr[2:2] : waddr[2:2];
assign int_crop_rect_1_ce1              = ar_hs | (int_crop_rect_1_write & WVALID);
assign int_crop_rect_1_we1              = int_crop_rect_1_write & w_hs;
assign int_crop_rect_1_be1              = int_crop_rect_1_we1 ? WSTRB : 'b0;
assign int_crop_rect_1_d1               = WDATA;
// osd_rect_1
assign int_osd_rect_1_address0          = osd_rect_1_address0 >> 1;
assign int_osd_rect_1_ce0               = osd_rect_1_ce0;
assign osd_rect_1_q0                    = int_osd_rect_1_q0 >> (int_osd_rect_1_shift0 * 16);
assign int_osd_rect_1_address1          = ar_hs? raddr[2:2] : waddr[2:2];
assign int_osd_rect_1_ce1               = ar_hs | (int_osd_rect_1_write & WVALID);
assign int_osd_rect_1_we1               = int_osd_rect_1_write & w_hs;
assign int_osd_rect_1_be1               = int_osd_rect_1_we1 ? WSTRB : 'b0;
assign int_osd_rect_1_d1                = WDATA;
// gamma_lut_table
assign int_gamma_lut_table_address0     = gamma_lut_table_address0 >> 2;
assign int_gamma_lut_table_ce0          = gamma_lut_table_ce0;
assign gamma_lut_table_q0               = int_gamma_lut_table_q0 >> (int_gamma_lut_table_shift0 * 8);
assign int_gamma_lut_table_address1     = ar_hs? raddr[9:2] : waddr[9:2];
assign int_gamma_lut_table_ce1          = ar_hs | (int_gamma_lut_table_write & WVALID);
assign int_gamma_lut_table_we1          = int_gamma_lut_table_write & w_hs;
assign int_gamma_lut_table_be1          = int_gamma_lut_table_we1 ? WSTRB : 'b0;
assign int_gamma_lut_table_d1           = WDATA;
// lsc_grid_gain_table
assign int_lsc_grid_gain_table_address0 = lsc_grid_gain_table_address0 >> 1;
assign int_lsc_grid_gain_table_ce0      = lsc_grid_gain_table_ce0;
assign lsc_grid_gain_table_q0           = int_lsc_grid_gain_table_q0 >> (int_lsc_grid_gain_table_shift0 * 16);
assign int_lsc_grid_gain_table_address1 = ar_hs? raddr[10:2] : waddr[10:2];
assign int_lsc_grid_gain_table_ce1      = ar_hs | (int_lsc_grid_gain_table_write & WVALID);
assign int_lsc_grid_gain_table_we1      = int_lsc_grid_gain_table_write & w_hs;
assign int_lsc_grid_gain_table_be1      = int_lsc_grid_gain_table_we1 ? WSTRB : 'b0;
assign int_lsc_grid_gain_table_d1       = WDATA;
// osd_ram
assign int_osd_ram_address0             = osd_ram_address0 >> 2;
assign int_osd_ram_ce0                  = osd_ram_ce0;
assign osd_ram_q0                       = int_osd_ram_q0 >> (int_osd_ram_shift0 * 8);
assign int_osd_ram_address1             = ar_hs? raddr[10:2] : waddr[10:2];
assign int_osd_ram_ce1                  = ar_hs | (int_osd_ram_write & WVALID);
assign int_osd_ram_we1                  = int_osd_ram_write & w_hs;
assign int_osd_ram_be1                  = int_osd_ram_we1 ? WSTRB : 'b0;
assign int_osd_ram_d1                   = WDATA;
// osd_ram_1
assign int_osd_ram_1_address0           = osd_ram_1_address0 >> 2;
assign int_osd_ram_1_ce0                = osd_ram_1_ce0;
assign osd_ram_1_q0                     = int_osd_ram_1_q0 >> (int_osd_ram_1_shift0 * 8);
assign int_osd_ram_1_address1           = ar_hs? raddr[10:2] : waddr[10:2];
assign int_osd_ram_1_ce1                = ar_hs | (int_osd_ram_1_write & WVALID);
assign int_osd_ram_1_we1                = int_osd_ram_1_write & w_hs;
assign int_osd_ram_1_be1                = int_osd_ram_1_we1 ? WSTRB : 'b0;
assign int_osd_ram_1_d1                 = WDATA;
// stat_ae_out_hist
assign int_stat_ae_out_hist_address0    = stat_ae_out_hist_address0;
assign int_stat_ae_out_hist_ce0         = stat_ae_out_hist_ce0;
assign int_stat_ae_out_hist_be0         = {5{stat_ae_out_hist_we0}};
assign int_stat_ae_out_hist_d0          = stat_ae_out_hist_d0;
assign int_stat_ae_out_hist_address1    = ar_hs? raddr[12:3] : waddr[12:3];
assign int_stat_ae_out_hist_ce1         = ar_hs | (int_stat_ae_out_hist_write & WVALID);
// int_blc_black_val_read
always @(posedge ACLK) begin
    if (ARESET)
        int_blc_black_val_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_BLC_BLACK_VAL_BASE && raddr <= ADDR_BLC_BLACK_VAL_HIGH)
            int_blc_black_val_read <= 1'b1;
        else
            int_blc_black_val_read <= 1'b0;
    end
end

// int_blc_black_val_write
always @(posedge ACLK) begin
    if (ARESET)
        int_blc_black_val_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_BLC_BLACK_VAL_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_BLC_BLACK_VAL_HIGH)
            int_blc_black_val_write <= 1'b1;
        else if (w_hs)
            int_blc_black_val_write <= 1'b0;
    end
end

// int_blc_black_val_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_blc_black_val_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (blc_black_val_ce0)
            int_blc_black_val_shift0 <= blc_black_val_address0[0];
    end
end

// int_blc_mul_coeff_read
always @(posedge ACLK) begin
    if (ARESET)
        int_blc_mul_coeff_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_BLC_MUL_COEFF_BASE && raddr <= ADDR_BLC_MUL_COEFF_HIGH)
            int_blc_mul_coeff_read <= 1'b1;
        else
            int_blc_mul_coeff_read <= 1'b0;
    end
end

// int_blc_mul_coeff_write
always @(posedge ACLK) begin
    if (ARESET)
        int_blc_mul_coeff_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_BLC_MUL_COEFF_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_BLC_MUL_COEFF_HIGH)
            int_blc_mul_coeff_write <= 1'b1;
        else if (w_hs)
            int_blc_mul_coeff_write <= 1'b0;
    end
end

// int_blc_mul_coeff_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_blc_mul_coeff_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (blc_mul_coeff_ce0)
            int_blc_mul_coeff_shift0 <= blc_mul_coeff_address0[0];
    end
end

// int_bnr_space_kernel_2_read
always @(posedge ACLK) begin
    if (ARESET)
        int_bnr_space_kernel_2_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_BNR_SPACE_KERNEL_2_BASE && raddr <= ADDR_BNR_SPACE_KERNEL_2_HIGH)
            int_bnr_space_kernel_2_read <= 1'b1;
        else
            int_bnr_space_kernel_2_read <= 1'b0;
    end
end

// int_bnr_space_kernel_2_write
always @(posedge ACLK) begin
    if (ARESET)
        int_bnr_space_kernel_2_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_BNR_SPACE_KERNEL_2_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_BNR_SPACE_KERNEL_2_HIGH)
            int_bnr_space_kernel_2_write <= 1'b1;
        else if (w_hs)
            int_bnr_space_kernel_2_write <= 1'b0;
    end
end

// int_bnr_space_kernel_2_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_bnr_space_kernel_2_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (bnr_space_kernel_2_ce0)
            int_bnr_space_kernel_2_shift0 <= bnr_space_kernel_2_address0[1:0];
    end
end

// int_bnr_space_kernel_1_read
always @(posedge ACLK) begin
    if (ARESET)
        int_bnr_space_kernel_1_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_BNR_SPACE_KERNEL_1_BASE && raddr <= ADDR_BNR_SPACE_KERNEL_1_HIGH)
            int_bnr_space_kernel_1_read <= 1'b1;
        else
            int_bnr_space_kernel_1_read <= 1'b0;
    end
end

// int_bnr_space_kernel_1_write
always @(posedge ACLK) begin
    if (ARESET)
        int_bnr_space_kernel_1_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_BNR_SPACE_KERNEL_1_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_BNR_SPACE_KERNEL_1_HIGH)
            int_bnr_space_kernel_1_write <= 1'b1;
        else if (w_hs)
            int_bnr_space_kernel_1_write <= 1'b0;
    end
end

// int_bnr_space_kernel_1_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_bnr_space_kernel_1_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (bnr_space_kernel_1_ce0)
            int_bnr_space_kernel_1_shift0 <= bnr_space_kernel_1_address0[1:0];
    end
end

// int_bnr_color_curve_x_read
always @(posedge ACLK) begin
    if (ARESET)
        int_bnr_color_curve_x_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_BNR_COLOR_CURVE_X_BASE && raddr <= ADDR_BNR_COLOR_CURVE_X_HIGH)
            int_bnr_color_curve_x_read <= 1'b1;
        else
            int_bnr_color_curve_x_read <= 1'b0;
    end
end

// int_bnr_color_curve_x_write
always @(posedge ACLK) begin
    if (ARESET)
        int_bnr_color_curve_x_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_BNR_COLOR_CURVE_X_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_BNR_COLOR_CURVE_X_HIGH)
            int_bnr_color_curve_x_write <= 1'b1;
        else if (w_hs)
            int_bnr_color_curve_x_write <= 1'b0;
    end
end

// int_bnr_color_curve_x_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_bnr_color_curve_x_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (bnr_color_curve_x_ce0)
            int_bnr_color_curve_x_shift0 <= bnr_color_curve_x_address0[0];
    end
end

// int_bnr_color_curve_y_read
always @(posedge ACLK) begin
    if (ARESET)
        int_bnr_color_curve_y_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_BNR_COLOR_CURVE_Y_BASE && raddr <= ADDR_BNR_COLOR_CURVE_Y_HIGH)
            int_bnr_color_curve_y_read <= 1'b1;
        else
            int_bnr_color_curve_y_read <= 1'b0;
    end
end

// int_bnr_color_curve_y_write
always @(posedge ACLK) begin
    if (ARESET)
        int_bnr_color_curve_y_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_BNR_COLOR_CURVE_Y_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_BNR_COLOR_CURVE_Y_HIGH)
            int_bnr_color_curve_y_write <= 1'b1;
        else if (w_hs)
            int_bnr_color_curve_y_write <= 1'b0;
    end
end

// int_bnr_color_curve_y_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_bnr_color_curve_y_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (bnr_color_curve_y_ce0)
            int_bnr_color_curve_y_shift0 <= bnr_color_curve_y_address0[1:0];
    end
end

// int_stat_ae_rect_read
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_ae_rect_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_STAT_AE_RECT_BASE && raddr <= ADDR_STAT_AE_RECT_HIGH)
            int_stat_ae_rect_read <= 1'b1;
        else
            int_stat_ae_rect_read <= 1'b0;
    end
end

// int_stat_ae_rect_write
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_ae_rect_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_STAT_AE_RECT_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_STAT_AE_RECT_HIGH)
            int_stat_ae_rect_write <= 1'b1;
        else if (w_hs)
            int_stat_ae_rect_write <= 1'b0;
    end
end

// int_stat_ae_rect_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_ae_rect_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (stat_ae_rect_ce0)
            int_stat_ae_rect_shift0 <= stat_ae_rect_address0[0];
    end
end

// int_stat_awb_rect_read
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_awb_rect_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_STAT_AWB_RECT_BASE && raddr <= ADDR_STAT_AWB_RECT_HIGH)
            int_stat_awb_rect_read <= 1'b1;
        else
            int_stat_awb_rect_read <= 1'b0;
    end
end

// int_stat_awb_rect_write
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_awb_rect_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_STAT_AWB_RECT_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_STAT_AWB_RECT_HIGH)
            int_stat_awb_rect_write <= 1'b1;
        else if (w_hs)
            int_stat_awb_rect_write <= 1'b0;
    end
end

// int_stat_awb_rect_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_awb_rect_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (stat_awb_rect_ce0)
            int_stat_awb_rect_shift0 <= stat_awb_rect_address0[0];
    end
end

// int_stat_awb_min_val_read
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_awb_min_val_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_STAT_AWB_MIN_VAL_BASE && raddr <= ADDR_STAT_AWB_MIN_VAL_HIGH)
            int_stat_awb_min_val_read <= 1'b1;
        else
            int_stat_awb_min_val_read <= 1'b0;
    end
end

// int_stat_awb_min_val_write
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_awb_min_val_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_STAT_AWB_MIN_VAL_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_STAT_AWB_MIN_VAL_HIGH)
            int_stat_awb_min_val_write <= 1'b1;
        else if (w_hs)
            int_stat_awb_min_val_write <= 1'b0;
    end
end

// int_stat_awb_min_val_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_awb_min_val_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (stat_awb_min_val_ce0)
            int_stat_awb_min_val_shift0 <= stat_awb_min_val_address0[0];
    end
end

// int_stat_ae_out_cnt_read
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_ae_out_cnt_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_STAT_AE_OUT_CNT_BASE && raddr <= ADDR_STAT_AE_OUT_CNT_HIGH)
            int_stat_ae_out_cnt_read <= 1'b1;
        else
            int_stat_ae_out_cnt_read <= 1'b0;
    end
end

// int_stat_ae_out_cnt_shift1
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_ae_out_cnt_shift1 <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs)
            int_stat_ae_out_cnt_shift1 <= raddr[2:2];
    end
end

// int_stat_ae_out_sum_read
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_ae_out_sum_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_STAT_AE_OUT_SUM_BASE && raddr <= ADDR_STAT_AE_OUT_SUM_HIGH)
            int_stat_ae_out_sum_read <= 1'b1;
        else
            int_stat_ae_out_sum_read <= 1'b0;
    end
end

// int_stat_ae_out_sum_shift1
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_ae_out_sum_shift1 <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs)
            int_stat_ae_out_sum_shift1 <= raddr[2:2];
    end
end

// int_stat_awb_max_val_read
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_awb_max_val_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_STAT_AWB_MAX_VAL_BASE && raddr <= ADDR_STAT_AWB_MAX_VAL_HIGH)
            int_stat_awb_max_val_read <= 1'b1;
        else
            int_stat_awb_max_val_read <= 1'b0;
    end
end

// int_stat_awb_max_val_write
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_awb_max_val_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_STAT_AWB_MAX_VAL_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_STAT_AWB_MAX_VAL_HIGH)
            int_stat_awb_max_val_write <= 1'b1;
        else if (w_hs)
            int_stat_awb_max_val_write <= 1'b0;
    end
end

// int_stat_awb_max_val_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_awb_max_val_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (stat_awb_max_val_ce0)
            int_stat_awb_max_val_shift0 <= stat_awb_max_val_address0[0];
    end
end

// int_wb_gain_read
always @(posedge ACLK) begin
    if (ARESET)
        int_wb_gain_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_WB_GAIN_BASE && raddr <= ADDR_WB_GAIN_HIGH)
            int_wb_gain_read <= 1'b1;
        else
            int_wb_gain_read <= 1'b0;
    end
end

// int_wb_gain_write
always @(posedge ACLK) begin
    if (ARESET)
        int_wb_gain_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_WB_GAIN_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_WB_GAIN_HIGH)
            int_wb_gain_write <= 1'b1;
        else if (w_hs)
            int_wb_gain_write <= 1'b0;
    end
end

// int_wb_gain_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_wb_gain_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (wb_gain_ce0)
            int_wb_gain_shift0 <= wb_gain_address0[0];
    end
end

// int_ccm_offset_read
always @(posedge ACLK) begin
    if (ARESET)
        int_ccm_offset_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_CCM_OFFSET_BASE && raddr <= ADDR_CCM_OFFSET_HIGH)
            int_ccm_offset_read <= 1'b1;
        else
            int_ccm_offset_read <= 1'b0;
    end
end

// int_ccm_offset_write
always @(posedge ACLK) begin
    if (ARESET)
        int_ccm_offset_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_CCM_OFFSET_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_CCM_OFFSET_HIGH)
            int_ccm_offset_write <= 1'b1;
        else if (w_hs)
            int_ccm_offset_write <= 1'b0;
    end
end

// int_ccm_offset_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_ccm_offset_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (ccm_offset_ce0)
            int_ccm_offset_shift0 <= ccm_offset_address0[0];
    end
end

// int_stat_awb_out_cnt_read
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_awb_out_cnt_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_STAT_AWB_OUT_CNT_BASE && raddr <= ADDR_STAT_AWB_OUT_CNT_HIGH)
            int_stat_awb_out_cnt_read <= 1'b1;
        else
            int_stat_awb_out_cnt_read <= 1'b0;
    end
end

// int_stat_awb_out_cnt_shift1
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_awb_out_cnt_shift1 <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs)
            int_stat_awb_out_cnt_shift1 <= raddr[2:2];
    end
end

// int_stat_awb_out_sum_read
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_awb_out_sum_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_STAT_AWB_OUT_SUM_BASE && raddr <= ADDR_STAT_AWB_OUT_SUM_HIGH)
            int_stat_awb_out_sum_read <= 1'b1;
        else
            int_stat_awb_out_sum_read <= 1'b0;
    end
end

// int_stat_awb_out_sum_shift1
always @(posedge ACLK) begin
    if (ARESET)
        int_stat_awb_out_sum_shift1 <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs)
            int_stat_awb_out_sum_shift1 <= raddr[2:2];
    end
end

// int_ccm_matrix_read
always @(posedge ACLK) begin
    if (ARESET)
        int_ccm_matrix_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_CCM_MATRIX_BASE && raddr <= ADDR_CCM_MATRIX_HIGH)
            int_ccm_matrix_read <= 1'b1;
        else
            int_ccm_matrix_read <= 1'b0;
    end
end

// int_ccm_matrix_write
always @(posedge ACLK) begin
    if (ARESET)
        int_ccm_matrix_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_CCM_MATRIX_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_CCM_MATRIX_HIGH)
            int_ccm_matrix_write <= 1'b1;
        else if (w_hs)
            int_ccm_matrix_write <= 1'b0;
    end
end

// int_ccm_matrix_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_ccm_matrix_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (ccm_matrix_ce0)
            int_ccm_matrix_shift0 <= ccm_matrix_address0[0];
    end
end

// int_ynr_color_curve_x_read
always @(posedge ACLK) begin
    if (ARESET)
        int_ynr_color_curve_x_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_YNR_COLOR_CURVE_X_BASE && raddr <= ADDR_YNR_COLOR_CURVE_X_HIGH)
            int_ynr_color_curve_x_read <= 1'b1;
        else
            int_ynr_color_curve_x_read <= 1'b0;
    end
end

// int_ynr_color_curve_x_write
always @(posedge ACLK) begin
    if (ARESET)
        int_ynr_color_curve_x_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_YNR_COLOR_CURVE_X_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_YNR_COLOR_CURVE_X_HIGH)
            int_ynr_color_curve_x_write <= 1'b1;
        else if (w_hs)
            int_ynr_color_curve_x_write <= 1'b0;
    end
end

// int_ynr_color_curve_x_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_ynr_color_curve_x_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (ynr_color_curve_x_ce0)
            int_ynr_color_curve_x_shift0 <= ynr_color_curve_x_address0[1:0];
    end
end

// int_ynr_color_curve_y_read
always @(posedge ACLK) begin
    if (ARESET)
        int_ynr_color_curve_y_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_YNR_COLOR_CURVE_Y_BASE && raddr <= ADDR_YNR_COLOR_CURVE_Y_HIGH)
            int_ynr_color_curve_y_read <= 1'b1;
        else
            int_ynr_color_curve_y_read <= 1'b0;
    end
end

// int_ynr_color_curve_y_write
always @(posedge ACLK) begin
    if (ARESET)
        int_ynr_color_curve_y_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_YNR_COLOR_CURVE_Y_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_YNR_COLOR_CURVE_Y_HIGH)
            int_ynr_color_curve_y_write <= 1'b1;
        else if (w_hs)
            int_ynr_color_curve_y_write <= 1'b0;
    end
end

// int_ynr_color_curve_y_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_ynr_color_curve_y_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (ynr_color_curve_y_ce0)
            int_ynr_color_curve_y_shift0 <= ynr_color_curve_y_address0[1:0];
    end
end

// int_ynr_space_kernel_read
always @(posedge ACLK) begin
    if (ARESET)
        int_ynr_space_kernel_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_YNR_SPACE_KERNEL_BASE && raddr <= ADDR_YNR_SPACE_KERNEL_HIGH)
            int_ynr_space_kernel_read <= 1'b1;
        else
            int_ynr_space_kernel_read <= 1'b0;
    end
end

// int_ynr_space_kernel_write
always @(posedge ACLK) begin
    if (ARESET)
        int_ynr_space_kernel_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_YNR_SPACE_KERNEL_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_YNR_SPACE_KERNEL_HIGH)
            int_ynr_space_kernel_write <= 1'b1;
        else if (w_hs)
            int_ynr_space_kernel_write <= 1'b0;
    end
end

// int_ynr_space_kernel_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_ynr_space_kernel_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (ynr_space_kernel_ce0)
            int_ynr_space_kernel_shift0 <= ynr_space_kernel_address0[1:0];
    end
end

// int_crop_rect_read
always @(posedge ACLK) begin
    if (ARESET)
        int_crop_rect_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_CROP_RECT_BASE && raddr <= ADDR_CROP_RECT_HIGH)
            int_crop_rect_read <= 1'b1;
        else
            int_crop_rect_read <= 1'b0;
    end
end

// int_crop_rect_write
always @(posedge ACLK) begin
    if (ARESET)
        int_crop_rect_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_CROP_RECT_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_CROP_RECT_HIGH)
            int_crop_rect_write <= 1'b1;
        else if (w_hs)
            int_crop_rect_write <= 1'b0;
    end
end

// int_crop_rect_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_crop_rect_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (crop_rect_ce0)
            int_crop_rect_shift0 <= crop_rect_address0[0];
    end
end

// int_osd_rect_read
always @(posedge ACLK) begin
    if (ARESET)
        int_osd_rect_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_OSD_RECT_BASE && raddr <= ADDR_OSD_RECT_HIGH)
            int_osd_rect_read <= 1'b1;
        else
            int_osd_rect_read <= 1'b0;
    end
end

// int_osd_rect_write
always @(posedge ACLK) begin
    if (ARESET)
        int_osd_rect_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_OSD_RECT_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_OSD_RECT_HIGH)
            int_osd_rect_write <= 1'b1;
        else if (w_hs)
            int_osd_rect_write <= 1'b0;
    end
end

// int_osd_rect_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_osd_rect_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (osd_rect_ce0)
            int_osd_rect_shift0 <= osd_rect_address0[0];
    end
end

// int_crop_rect_1_read
always @(posedge ACLK) begin
    if (ARESET)
        int_crop_rect_1_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_CROP_RECT_1_BASE && raddr <= ADDR_CROP_RECT_1_HIGH)
            int_crop_rect_1_read <= 1'b1;
        else
            int_crop_rect_1_read <= 1'b0;
    end
end

// int_crop_rect_1_write
always @(posedge ACLK) begin
    if (ARESET)
        int_crop_rect_1_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_CROP_RECT_1_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_CROP_RECT_1_HIGH)
            int_crop_rect_1_write <= 1'b1;
        else if (w_hs)
            int_crop_rect_1_write <= 1'b0;
    end
end

// int_crop_rect_1_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_crop_rect_1_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (crop_rect_1_ce0)
            int_crop_rect_1_shift0 <= crop_rect_1_address0[0];
    end
end

// int_osd_rect_1_read
always @(posedge ACLK) begin
    if (ARESET)
        int_osd_rect_1_read <= 1'b0;
    else if (ACLK_EN) begin
        if (ar_hs && raddr >= ADDR_OSD_RECT_1_BASE && raddr <= ADDR_OSD_RECT_1_HIGH)
            int_osd_rect_1_read <= 1'b1;
        else
            int_osd_rect_1_read <= 1'b0;
    end
end

// int_osd_rect_1_write
always @(posedge ACLK) begin
    if (ARESET)
        int_osd_rect_1_write <= 1'b0;
    else if (ACLK_EN) begin
        if (aw_hs && AWADDR[ADDR_BITS-1:0] >= ADDR_OSD_RECT_1_BASE && AWADDR[ADDR_BITS-1:0] <= ADDR_OSD_RECT_1_HIGH)
            int_osd_rect_1_write <= 1'b1;
        else if (w_hs)
            int_osd_rect_1_write <= 1'b0;
    end
end

// int_osd_rect_1_shift0
always @(posedge ACLK) begin
    if (ARESET)
        int_osd_rect_1_shift0 <= 1'b0;
    else if (ACLK_EN) begin
        if (osd_rect_1_ce0)
            int_osd_rect_1_shift0 <= osd_rect_1_address0[0];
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

