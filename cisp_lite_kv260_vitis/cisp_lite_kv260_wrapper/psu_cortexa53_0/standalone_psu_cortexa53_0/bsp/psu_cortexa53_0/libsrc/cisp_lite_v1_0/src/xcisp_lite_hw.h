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

#define XCISP_LITE_CTRL_ADDR_AP_CTRL                     0x0000
#define XCISP_LITE_CTRL_ADDR_GIE                         0x0004
#define XCISP_LITE_CTRL_ADDR_IER                         0x0008
#define XCISP_LITE_CTRL_ADDR_ISR                         0x000c
#define XCISP_LITE_CTRL_ADDR_BAYER_DATA                  0x0010
#define XCISP_LITE_CTRL_BITS_BAYER_DATA                  2
#define XCISP_LITE_CTRL_ADDR_WIDTH_DATA                  0x0018
#define XCISP_LITE_CTRL_BITS_WIDTH_DATA                  14
#define XCISP_LITE_CTRL_ADDR_HEIGHT_DATA                 0x0020
#define XCISP_LITE_CTRL_BITS_HEIGHT_DATA                 14
#define XCISP_LITE_CTRL_ADDR_ENABLE_DATA                 0x0028
#define XCISP_LITE_CTRL_BITS_ENABLE_DATA                 32
#define XCISP_LITE_CTRL_ADDR_DPC_THRESHOLD_DATA          0x0030
#define XCISP_LITE_CTRL_BITS_DPC_THRESHOLD_DATA          12
#define XCISP_LITE_CTRL_ADDR_DGAIN_GAIN_DATA             0x0090
#define XCISP_LITE_CTRL_BITS_DGAIN_GAIN_DATA             12
#define XCISP_LITE_CTRL_ADDR_LSC_GRID_WIDTH_DATA         0x0098
#define XCISP_LITE_CTRL_BITS_LSC_GRID_WIDTH_DATA         14
#define XCISP_LITE_CTRL_ADDR_LSC_GRID_HEIGHT_DATA        0x00a0
#define XCISP_LITE_CTRL_BITS_LSC_GRID_HEIGHT_DATA        14
#define XCISP_LITE_CTRL_ADDR_LSC_GRID_WIDTH_MUL_DATA     0x00a8
#define XCISP_LITE_CTRL_BITS_LSC_GRID_WIDTH_MUL_DATA     16
#define XCISP_LITE_CTRL_ADDR_LSC_GRID_WIDTH_RSHIFT_DATA  0x00b0
#define XCISP_LITE_CTRL_BITS_LSC_GRID_WIDTH_RSHIFT_DATA  4
#define XCISP_LITE_CTRL_ADDR_LSC_GRID_HEIGHT_MUL_DATA    0x00b8
#define XCISP_LITE_CTRL_BITS_LSC_GRID_HEIGHT_MUL_DATA    16
#define XCISP_LITE_CTRL_ADDR_LSC_GRID_HEIGHT_RSHIFT_DATA 0x00c0
#define XCISP_LITE_CTRL_BITS_LSC_GRID_HEIGHT_RSHIFT_DATA 4
#define XCISP_LITE_CTRL_ADDR_YNR_CNR_LEVEL_DATA          0x0138
#define XCISP_LITE_CTRL_BITS_YNR_CNR_LEVEL_DATA          4
#define XCISP_LITE_CTRL_ADDR_EE_STRENGTH_DATA            0x0200
#define XCISP_LITE_CTRL_BITS_EE_STRENGTH_DATA            8
#define XCISP_LITE_CTRL_ADDR_VIP_ENABLE_DATA             0x0208
#define XCISP_LITE_CTRL_BITS_VIP_ENABLE_DATA             32
#define XCISP_LITE_CTRL_ADDR_DSCALE_H_DATA               0x0218
#define XCISP_LITE_CTRL_BITS_DSCALE_H_DATA               2
#define XCISP_LITE_CTRL_ADDR_DSCALE_V_DATA               0x0220
#define XCISP_LITE_CTRL_BITS_DSCALE_V_DATA               2
#define XCISP_LITE_CTRL_ADDR_OSD_COLOR_FG_DATA           0x0230
#define XCISP_LITE_CTRL_BITS_OSD_COLOR_FG_DATA           24
#define XCISP_LITE_CTRL_ADDR_OSD_COLOR_BG_DATA           0x0238
#define XCISP_LITE_CTRL_BITS_OSD_COLOR_BG_DATA           24
#define XCISP_LITE_CTRL_ADDR_OSD_BLEND_DATA              0x0240
#define XCISP_LITE_CTRL_BITS_OSD_BLEND_DATA              8
#define XCISP_LITE_CTRL_ADDR_YUV444TO422_MODE_DATA       0x0248
#define XCISP_LITE_CTRL_BITS_YUV444TO422_MODE_DATA       2
#define XCISP_LITE_CTRL_ADDR_VIP_ENABLE_1_DATA           0x0250
#define XCISP_LITE_CTRL_BITS_VIP_ENABLE_1_DATA           32
#define XCISP_LITE_CTRL_ADDR_DSCALE_H_1_DATA             0x0260
#define XCISP_LITE_CTRL_BITS_DSCALE_H_1_DATA             2
#define XCISP_LITE_CTRL_ADDR_DSCALE_V_1_DATA             0x0268
#define XCISP_LITE_CTRL_BITS_DSCALE_V_1_DATA             2
#define XCISP_LITE_CTRL_ADDR_OSD_COLOR_FG_1_DATA         0x0278
#define XCISP_LITE_CTRL_BITS_OSD_COLOR_FG_1_DATA         24
#define XCISP_LITE_CTRL_ADDR_OSD_COLOR_BG_1_DATA         0x0280
#define XCISP_LITE_CTRL_BITS_OSD_COLOR_BG_1_DATA         24
#define XCISP_LITE_CTRL_ADDR_OSD_BLEND_1_DATA            0x0288
#define XCISP_LITE_CTRL_BITS_OSD_BLEND_1_DATA            8
#define XCISP_LITE_CTRL_ADDR_YUV444TO422_MODE_1_DATA     0x0290
#define XCISP_LITE_CTRL_BITS_YUV444TO422_MODE_1_DATA     2
#define XCISP_LITE_CTRL_ADDR_BLC_BLACK_VAL_BASE          0x0038
#define XCISP_LITE_CTRL_ADDR_BLC_BLACK_VAL_HIGH          0x003f
#define XCISP_LITE_CTRL_WIDTH_BLC_BLACK_VAL              12
#define XCISP_LITE_CTRL_DEPTH_BLC_BLACK_VAL              4
#define XCISP_LITE_CTRL_ADDR_BLC_MUL_COEFF_BASE          0x0040
#define XCISP_LITE_CTRL_ADDR_BLC_MUL_COEFF_HIGH          0x0047
#define XCISP_LITE_CTRL_WIDTH_BLC_MUL_COEFF              12
#define XCISP_LITE_CTRL_DEPTH_BLC_MUL_COEFF              4
#define XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_2_BASE     0x0048
#define XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_2_HIGH     0x004f
#define XCISP_LITE_CTRL_WIDTH_BNR_SPACE_KERNEL_2         5
#define XCISP_LITE_CTRL_DEPTH_BNR_SPACE_KERNEL_2         4
#define XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_1_BASE     0x0050
#define XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_1_HIGH     0x005f
#define XCISP_LITE_CTRL_WIDTH_BNR_SPACE_KERNEL_1         5
#define XCISP_LITE_CTRL_DEPTH_BNR_SPACE_KERNEL_1         9
#define XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_X_BASE      0x0060
#define XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_X_HIGH      0x007f
#define XCISP_LITE_CTRL_WIDTH_BNR_COLOR_CURVE_X          12
#define XCISP_LITE_CTRL_DEPTH_BNR_COLOR_CURVE_X          9
#define XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_Y_BASE      0x0080
#define XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_Y_HIGH      0x008f
#define XCISP_LITE_CTRL_WIDTH_BNR_COLOR_CURVE_Y          5
#define XCISP_LITE_CTRL_DEPTH_BNR_COLOR_CURVE_Y          9
#define XCISP_LITE_CTRL_ADDR_STAT_AE_RECT_BASE           0x00c8
#define XCISP_LITE_CTRL_ADDR_STAT_AE_RECT_HIGH           0x00cf
#define XCISP_LITE_CTRL_WIDTH_STAT_AE_RECT               14
#define XCISP_LITE_CTRL_DEPTH_STAT_AE_RECT               4
#define XCISP_LITE_CTRL_ADDR_STAT_AWB_RECT_BASE          0x00d0
#define XCISP_LITE_CTRL_ADDR_STAT_AWB_RECT_HIGH          0x00d7
#define XCISP_LITE_CTRL_WIDTH_STAT_AWB_RECT              14
#define XCISP_LITE_CTRL_DEPTH_STAT_AWB_RECT              4
#define XCISP_LITE_CTRL_ADDR_STAT_AWB_MIN_VAL_BASE       0x00d8
#define XCISP_LITE_CTRL_ADDR_STAT_AWB_MIN_VAL_HIGH       0x00df
#define XCISP_LITE_CTRL_WIDTH_STAT_AWB_MIN_VAL           12
#define XCISP_LITE_CTRL_DEPTH_STAT_AWB_MIN_VAL           3
#define XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_CNT_BASE        0x00e0
#define XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_CNT_HIGH        0x00ff
#define XCISP_LITE_CTRL_WIDTH_STAT_AE_OUT_CNT            36
#define XCISP_LITE_CTRL_DEPTH_STAT_AE_OUT_CNT            4
#define XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_SUM_BASE        0x0100
#define XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_SUM_HIGH        0x011f
#define XCISP_LITE_CTRL_WIDTH_STAT_AE_OUT_SUM            36
#define XCISP_LITE_CTRL_DEPTH_STAT_AE_OUT_SUM            4
#define XCISP_LITE_CTRL_ADDR_STAT_AWB_MAX_VAL_BASE       0x0120
#define XCISP_LITE_CTRL_ADDR_STAT_AWB_MAX_VAL_HIGH       0x0127
#define XCISP_LITE_CTRL_WIDTH_STAT_AWB_MAX_VAL           12
#define XCISP_LITE_CTRL_DEPTH_STAT_AWB_MAX_VAL           3
#define XCISP_LITE_CTRL_ADDR_WB_GAIN_BASE                0x0128
#define XCISP_LITE_CTRL_ADDR_WB_GAIN_HIGH                0x012f
#define XCISP_LITE_CTRL_WIDTH_WB_GAIN                    12
#define XCISP_LITE_CTRL_DEPTH_WB_GAIN                    3
#define XCISP_LITE_CTRL_ADDR_CCM_OFFSET_BASE             0x0130
#define XCISP_LITE_CTRL_ADDR_CCM_OFFSET_HIGH             0x0137
#define XCISP_LITE_CTRL_WIDTH_CCM_OFFSET                 12
#define XCISP_LITE_CTRL_DEPTH_CCM_OFFSET                 3
#define XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_CNT_BASE       0x0140
#define XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_CNT_HIGH       0x015f
#define XCISP_LITE_CTRL_WIDTH_STAT_AWB_OUT_CNT           36
#define XCISP_LITE_CTRL_DEPTH_STAT_AWB_OUT_CNT           3
#define XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_SUM_BASE       0x0160
#define XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_SUM_HIGH       0x017f
#define XCISP_LITE_CTRL_WIDTH_STAT_AWB_OUT_SUM           36
#define XCISP_LITE_CTRL_DEPTH_STAT_AWB_OUT_SUM           3
#define XCISP_LITE_CTRL_ADDR_CCM_MATRIX_BASE             0x0180
#define XCISP_LITE_CTRL_ADDR_CCM_MATRIX_HIGH             0x019f
#define XCISP_LITE_CTRL_WIDTH_CCM_MATRIX                 12
#define XCISP_LITE_CTRL_DEPTH_CCM_MATRIX                 9
#define XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_X_BASE      0x01a0
#define XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_X_HIGH      0x01af
#define XCISP_LITE_CTRL_WIDTH_YNR_COLOR_CURVE_X          8
#define XCISP_LITE_CTRL_DEPTH_YNR_COLOR_CURVE_X          9
#define XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_Y_BASE      0x01b0
#define XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_Y_HIGH      0x01bf
#define XCISP_LITE_CTRL_WIDTH_YNR_COLOR_CURVE_Y          5
#define XCISP_LITE_CTRL_DEPTH_YNR_COLOR_CURVE_Y          9
#define XCISP_LITE_CTRL_ADDR_YNR_SPACE_KERNEL_BASE       0x01c0
#define XCISP_LITE_CTRL_ADDR_YNR_SPACE_KERNEL_HIGH       0x01ff
#define XCISP_LITE_CTRL_WIDTH_YNR_SPACE_KERNEL           5
#define XCISP_LITE_CTRL_DEPTH_YNR_SPACE_KERNEL           49
#define XCISP_LITE_CTRL_ADDR_CROP_RECT_BASE              0x0210
#define XCISP_LITE_CTRL_ADDR_CROP_RECT_HIGH              0x0217
#define XCISP_LITE_CTRL_WIDTH_CROP_RECT                  14
#define XCISP_LITE_CTRL_DEPTH_CROP_RECT                  4
#define XCISP_LITE_CTRL_ADDR_OSD_RECT_BASE               0x0228
#define XCISP_LITE_CTRL_ADDR_OSD_RECT_HIGH               0x022f
#define XCISP_LITE_CTRL_WIDTH_OSD_RECT                   14
#define XCISP_LITE_CTRL_DEPTH_OSD_RECT                   4
#define XCISP_LITE_CTRL_ADDR_CROP_RECT_1_BASE            0x0258
#define XCISP_LITE_CTRL_ADDR_CROP_RECT_1_HIGH            0x025f
#define XCISP_LITE_CTRL_WIDTH_CROP_RECT_1                14
#define XCISP_LITE_CTRL_DEPTH_CROP_RECT_1                4
#define XCISP_LITE_CTRL_ADDR_OSD_RECT_1_BASE             0x0270
#define XCISP_LITE_CTRL_ADDR_OSD_RECT_1_HIGH             0x0277
#define XCISP_LITE_CTRL_WIDTH_OSD_RECT_1                 14
#define XCISP_LITE_CTRL_DEPTH_OSD_RECT_1                 4
#define XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_BASE        0x0400
#define XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_HIGH        0x07ff
#define XCISP_LITE_CTRL_WIDTH_GAMMA_LUT_TABLE            8
#define XCISP_LITE_CTRL_DEPTH_GAMMA_LUT_TABLE            768
#define XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_BASE    0x0800
#define XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_HIGH    0x0fff
#define XCISP_LITE_CTRL_WIDTH_LSC_GRID_GAIN_TABLE        12
#define XCISP_LITE_CTRL_DEPTH_LSC_GRID_GAIN_TABLE        768
#define XCISP_LITE_CTRL_ADDR_OSD_RAM_BASE                0x1000
#define XCISP_LITE_CTRL_ADDR_OSD_RAM_HIGH                0x17ff
#define XCISP_LITE_CTRL_WIDTH_OSD_RAM                    8
#define XCISP_LITE_CTRL_DEPTH_OSD_RAM                    2048
#define XCISP_LITE_CTRL_ADDR_OSD_RAM_1_BASE              0x1800
#define XCISP_LITE_CTRL_ADDR_OSD_RAM_1_HIGH              0x1fff
#define XCISP_LITE_CTRL_WIDTH_OSD_RAM_1                  8
#define XCISP_LITE_CTRL_DEPTH_OSD_RAM_1                  2048
#define XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_BASE       0x2000
#define XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_HIGH       0x3fff
#define XCISP_LITE_CTRL_WIDTH_STAT_AE_OUT_HIST           36
#define XCISP_LITE_CTRL_DEPTH_STAT_AE_OUT_HIST           1024

