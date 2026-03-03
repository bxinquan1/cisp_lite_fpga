-- ==============================================================
-- Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.1 (64-bit)
-- Tool Version Limit: 2022.04
-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- ==============================================================
library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;

entity cisp_lite_CTRL_s_axi is
generic (
    C_S_AXI_ADDR_WIDTH    : INTEGER := 14;
    C_S_AXI_DATA_WIDTH    : INTEGER := 32);
port (
    ACLK                  :in   STD_LOGIC;
    ARESET                :in   STD_LOGIC;
    ACLK_EN               :in   STD_LOGIC;
    AWADDR                :in   STD_LOGIC_VECTOR(C_S_AXI_ADDR_WIDTH-1 downto 0);
    AWVALID               :in   STD_LOGIC;
    AWREADY               :out  STD_LOGIC;
    WDATA                 :in   STD_LOGIC_VECTOR(C_S_AXI_DATA_WIDTH-1 downto 0);
    WSTRB                 :in   STD_LOGIC_VECTOR(C_S_AXI_DATA_WIDTH/8-1 downto 0);
    WVALID                :in   STD_LOGIC;
    WREADY                :out  STD_LOGIC;
    BRESP                 :out  STD_LOGIC_VECTOR(1 downto 0);
    BVALID                :out  STD_LOGIC;
    BREADY                :in   STD_LOGIC;
    ARADDR                :in   STD_LOGIC_VECTOR(C_S_AXI_ADDR_WIDTH-1 downto 0);
    ARVALID               :in   STD_LOGIC;
    ARREADY               :out  STD_LOGIC;
    RDATA                 :out  STD_LOGIC_VECTOR(C_S_AXI_DATA_WIDTH-1 downto 0);
    RRESP                 :out  STD_LOGIC_VECTOR(1 downto 0);
    RVALID                :out  STD_LOGIC;
    RREADY                :in   STD_LOGIC;
    interrupt             :out  STD_LOGIC;
    bayer                 :out  STD_LOGIC_VECTOR(1 downto 0);
    width                 :out  STD_LOGIC_VECTOR(13 downto 0);
    height                :out  STD_LOGIC_VECTOR(13 downto 0);
    enable                :out  STD_LOGIC_VECTOR(31 downto 0);
    dpc_threshold         :out  STD_LOGIC_VECTOR(11 downto 0);
    blc_black_val_address0 :in   STD_LOGIC_VECTOR(1 downto 0);
    blc_black_val_ce0     :in   STD_LOGIC;
    blc_black_val_q0      :out  STD_LOGIC_VECTOR(11 downto 0);
    blc_mul_coeff_address0 :in   STD_LOGIC_VECTOR(1 downto 0);
    blc_mul_coeff_ce0     :in   STD_LOGIC;
    blc_mul_coeff_q0      :out  STD_LOGIC_VECTOR(11 downto 0);
    bnr_space_kernel_2_address0 :in   STD_LOGIC_VECTOR(1 downto 0);
    bnr_space_kernel_2_ce0 :in   STD_LOGIC;
    bnr_space_kernel_2_q0 :out  STD_LOGIC_VECTOR(4 downto 0);
    bnr_space_kernel_1_address0 :in   STD_LOGIC_VECTOR(3 downto 0);
    bnr_space_kernel_1_ce0 :in   STD_LOGIC;
    bnr_space_kernel_1_q0 :out  STD_LOGIC_VECTOR(4 downto 0);
    bnr_color_curve_x_address0 :in   STD_LOGIC_VECTOR(3 downto 0);
    bnr_color_curve_x_ce0 :in   STD_LOGIC;
    bnr_color_curve_x_q0  :out  STD_LOGIC_VECTOR(11 downto 0);
    bnr_color_curve_y_address0 :in   STD_LOGIC_VECTOR(3 downto 0);
    bnr_color_curve_y_ce0 :in   STD_LOGIC;
    bnr_color_curve_y_q0  :out  STD_LOGIC_VECTOR(4 downto 0);
    dgain_gain            :out  STD_LOGIC_VECTOR(11 downto 0);
    lsc_grid_width        :out  STD_LOGIC_VECTOR(13 downto 0);
    lsc_grid_height       :out  STD_LOGIC_VECTOR(13 downto 0);
    lsc_grid_width_mul    :out  STD_LOGIC_VECTOR(15 downto 0);
    lsc_grid_width_rshift :out  STD_LOGIC_VECTOR(3 downto 0);
    lsc_grid_height_mul   :out  STD_LOGIC_VECTOR(15 downto 0);
    lsc_grid_height_rshift :out  STD_LOGIC_VECTOR(3 downto 0);
    stat_ae_rect_address0 :in   STD_LOGIC_VECTOR(1 downto 0);
    stat_ae_rect_ce0      :in   STD_LOGIC;
    stat_ae_rect_q0       :out  STD_LOGIC_VECTOR(13 downto 0);
    stat_awb_rect_address0 :in   STD_LOGIC_VECTOR(1 downto 0);
    stat_awb_rect_ce0     :in   STD_LOGIC;
    stat_awb_rect_q0      :out  STD_LOGIC_VECTOR(13 downto 0);
    stat_awb_min_val_address0 :in   STD_LOGIC_VECTOR(1 downto 0);
    stat_awb_min_val_ce0  :in   STD_LOGIC;
    stat_awb_min_val_q0   :out  STD_LOGIC_VECTOR(11 downto 0);
    stat_ae_out_cnt_address0 :in   STD_LOGIC_VECTOR(1 downto 0);
    stat_ae_out_cnt_ce0   :in   STD_LOGIC;
    stat_ae_out_cnt_we0   :in   STD_LOGIC;
    stat_ae_out_cnt_d0    :in   STD_LOGIC_VECTOR(35 downto 0);
    stat_ae_out_sum_address0 :in   STD_LOGIC_VECTOR(1 downto 0);
    stat_ae_out_sum_ce0   :in   STD_LOGIC;
    stat_ae_out_sum_we0   :in   STD_LOGIC;
    stat_ae_out_sum_d0    :in   STD_LOGIC_VECTOR(35 downto 0);
    stat_awb_max_val_address0 :in   STD_LOGIC_VECTOR(1 downto 0);
    stat_awb_max_val_ce0  :in   STD_LOGIC;
    stat_awb_max_val_q0   :out  STD_LOGIC_VECTOR(11 downto 0);
    wb_gain_address0      :in   STD_LOGIC_VECTOR(1 downto 0);
    wb_gain_ce0           :in   STD_LOGIC;
    wb_gain_q0            :out  STD_LOGIC_VECTOR(11 downto 0);
    ccm_offset_address0   :in   STD_LOGIC_VECTOR(1 downto 0);
    ccm_offset_ce0        :in   STD_LOGIC;
    ccm_offset_q0         :out  STD_LOGIC_VECTOR(11 downto 0);
    ynr_cnr_level         :out  STD_LOGIC_VECTOR(3 downto 0);
    stat_awb_out_cnt_address0 :in   STD_LOGIC_VECTOR(1 downto 0);
    stat_awb_out_cnt_ce0  :in   STD_LOGIC;
    stat_awb_out_cnt_we0  :in   STD_LOGIC;
    stat_awb_out_cnt_d0   :in   STD_LOGIC_VECTOR(35 downto 0);
    stat_awb_out_sum_address0 :in   STD_LOGIC_VECTOR(1 downto 0);
    stat_awb_out_sum_ce0  :in   STD_LOGIC;
    stat_awb_out_sum_we0  :in   STD_LOGIC;
    stat_awb_out_sum_d0   :in   STD_LOGIC_VECTOR(35 downto 0);
    ccm_matrix_address0   :in   STD_LOGIC_VECTOR(3 downto 0);
    ccm_matrix_ce0        :in   STD_LOGIC;
    ccm_matrix_q0         :out  STD_LOGIC_VECTOR(11 downto 0);
    ynr_color_curve_x_address0 :in   STD_LOGIC_VECTOR(3 downto 0);
    ynr_color_curve_x_ce0 :in   STD_LOGIC;
    ynr_color_curve_x_q0  :out  STD_LOGIC_VECTOR(7 downto 0);
    ynr_color_curve_y_address0 :in   STD_LOGIC_VECTOR(3 downto 0);
    ynr_color_curve_y_ce0 :in   STD_LOGIC;
    ynr_color_curve_y_q0  :out  STD_LOGIC_VECTOR(4 downto 0);
    ynr_space_kernel_address0 :in   STD_LOGIC_VECTOR(5 downto 0);
    ynr_space_kernel_ce0  :in   STD_LOGIC;
    ynr_space_kernel_q0   :out  STD_LOGIC_VECTOR(4 downto 0);
    ee_strength           :out  STD_LOGIC_VECTOR(7 downto 0);
    vip_enable            :out  STD_LOGIC_VECTOR(31 downto 0);
    crop_rect_address0    :in   STD_LOGIC_VECTOR(1 downto 0);
    crop_rect_ce0         :in   STD_LOGIC;
    crop_rect_q0          :out  STD_LOGIC_VECTOR(13 downto 0);
    dscale_h              :out  STD_LOGIC_VECTOR(1 downto 0);
    dscale_v              :out  STD_LOGIC_VECTOR(1 downto 0);
    osd_rect_address0     :in   STD_LOGIC_VECTOR(1 downto 0);
    osd_rect_ce0          :in   STD_LOGIC;
    osd_rect_q0           :out  STD_LOGIC_VECTOR(13 downto 0);
    osd_color_fg          :out  STD_LOGIC_VECTOR(23 downto 0);
    osd_color_bg          :out  STD_LOGIC_VECTOR(23 downto 0);
    osd_blend             :out  STD_LOGIC_VECTOR(7 downto 0);
    yuv444to422_mode      :out  STD_LOGIC_VECTOR(1 downto 0);
    vip_enable_1          :out  STD_LOGIC_VECTOR(31 downto 0);
    crop_rect_1_address0  :in   STD_LOGIC_VECTOR(1 downto 0);
    crop_rect_1_ce0       :in   STD_LOGIC;
    crop_rect_1_q0        :out  STD_LOGIC_VECTOR(13 downto 0);
    dscale_h_1            :out  STD_LOGIC_VECTOR(1 downto 0);
    dscale_v_1            :out  STD_LOGIC_VECTOR(1 downto 0);
    osd_rect_1_address0   :in   STD_LOGIC_VECTOR(1 downto 0);
    osd_rect_1_ce0        :in   STD_LOGIC;
    osd_rect_1_q0         :out  STD_LOGIC_VECTOR(13 downto 0);
    osd_color_fg_1        :out  STD_LOGIC_VECTOR(23 downto 0);
    osd_color_bg_1        :out  STD_LOGIC_VECTOR(23 downto 0);
    osd_blend_1           :out  STD_LOGIC_VECTOR(7 downto 0);
    yuv444to422_mode_1    :out  STD_LOGIC_VECTOR(1 downto 0);
    gamma_lut_table_address0 :in   STD_LOGIC_VECTOR(9 downto 0);
    gamma_lut_table_ce0   :in   STD_LOGIC;
    gamma_lut_table_q0    :out  STD_LOGIC_VECTOR(7 downto 0);
    lsc_grid_gain_table_address0 :in   STD_LOGIC_VECTOR(9 downto 0);
    lsc_grid_gain_table_ce0 :in   STD_LOGIC;
    lsc_grid_gain_table_q0 :out  STD_LOGIC_VECTOR(11 downto 0);
    osd_ram_address0      :in   STD_LOGIC_VECTOR(10 downto 0);
    osd_ram_ce0           :in   STD_LOGIC;
    osd_ram_q0            :out  STD_LOGIC_VECTOR(7 downto 0);
    osd_ram_1_address0    :in   STD_LOGIC_VECTOR(10 downto 0);
    osd_ram_1_ce0         :in   STD_LOGIC;
    osd_ram_1_q0          :out  STD_LOGIC_VECTOR(7 downto 0);
    stat_ae_out_hist_address0 :in   STD_LOGIC_VECTOR(9 downto 0);
    stat_ae_out_hist_ce0  :in   STD_LOGIC;
    stat_ae_out_hist_we0  :in   STD_LOGIC;
    stat_ae_out_hist_d0   :in   STD_LOGIC_VECTOR(35 downto 0);
    ap_start              :out  STD_LOGIC;
    ap_done               :in   STD_LOGIC;
    ap_ready              :in   STD_LOGIC;
    ap_idle               :in   STD_LOGIC
);
end entity cisp_lite_CTRL_s_axi;

-- ------------------------Address Info-------------------
-- 0x0000 : Control signals
--          bit 0  - ap_start (Read/Write/COH)
--          bit 1  - ap_done (Read/COR)
--          bit 2  - ap_idle (Read)
--          bit 3  - ap_ready (Read/COR)
--          bit 7  - auto_restart (Read/Write)
--          bit 9  - interrupt (Read)
--          others - reserved
-- 0x0004 : Global Interrupt Enable Register
--          bit 0  - Global Interrupt Enable (Read/Write)
--          others - reserved
-- 0x0008 : IP Interrupt Enable Register (Read/Write)
--          bit 0 - enable ap_done interrupt (Read/Write)
--          bit 1 - enable ap_ready interrupt (Read/Write)
--          others - reserved
-- 0x000c : IP Interrupt Status Register (Read/COR)
--          bit 0 - ap_done (Read/COR)
--          bit 1 - ap_ready (Read/COR)
--          others - reserved
-- 0x0010 : Data signal of bayer
--          bit 1~0 - bayer[1:0] (Read/Write)
--          others  - reserved
-- 0x0014 : reserved
-- 0x0018 : Data signal of width
--          bit 13~0 - width[13:0] (Read/Write)
--          others   - reserved
-- 0x001c : reserved
-- 0x0020 : Data signal of height
--          bit 13~0 - height[13:0] (Read/Write)
--          others   - reserved
-- 0x0024 : reserved
-- 0x0028 : Data signal of enable
--          bit 31~0 - enable[31:0] (Read/Write)
-- 0x002c : reserved
-- 0x0030 : Data signal of dpc_threshold
--          bit 11~0 - dpc_threshold[11:0] (Read/Write)
--          others   - reserved
-- 0x0034 : reserved
-- 0x0090 : Data signal of dgain_gain
--          bit 11~0 - dgain_gain[11:0] (Read/Write)
--          others   - reserved
-- 0x0094 : reserved
-- 0x0098 : Data signal of lsc_grid_width
--          bit 13~0 - lsc_grid_width[13:0] (Read/Write)
--          others   - reserved
-- 0x009c : reserved
-- 0x00a0 : Data signal of lsc_grid_height
--          bit 13~0 - lsc_grid_height[13:0] (Read/Write)
--          others   - reserved
-- 0x00a4 : reserved
-- 0x00a8 : Data signal of lsc_grid_width_mul
--          bit 15~0 - lsc_grid_width_mul[15:0] (Read/Write)
--          others   - reserved
-- 0x00ac : reserved
-- 0x00b0 : Data signal of lsc_grid_width_rshift
--          bit 3~0 - lsc_grid_width_rshift[3:0] (Read/Write)
--          others  - reserved
-- 0x00b4 : reserved
-- 0x00b8 : Data signal of lsc_grid_height_mul
--          bit 15~0 - lsc_grid_height_mul[15:0] (Read/Write)
--          others   - reserved
-- 0x00bc : reserved
-- 0x00c0 : Data signal of lsc_grid_height_rshift
--          bit 3~0 - lsc_grid_height_rshift[3:0] (Read/Write)
--          others  - reserved
-- 0x00c4 : reserved
-- 0x0138 : Data signal of ynr_cnr_level
--          bit 3~0 - ynr_cnr_level[3:0] (Read/Write)
--          others  - reserved
-- 0x013c : reserved
-- 0x0200 : Data signal of ee_strength
--          bit 7~0 - ee_strength[7:0] (Read/Write)
--          others  - reserved
-- 0x0204 : reserved
-- 0x0208 : Data signal of vip_enable
--          bit 31~0 - vip_enable[31:0] (Read/Write)
-- 0x020c : reserved
-- 0x0218 : Data signal of dscale_h
--          bit 1~0 - dscale_h[1:0] (Read/Write)
--          others  - reserved
-- 0x021c : reserved
-- 0x0220 : Data signal of dscale_v
--          bit 1~0 - dscale_v[1:0] (Read/Write)
--          others  - reserved
-- 0x0224 : reserved
-- 0x0230 : Data signal of osd_color_fg
--          bit 23~0 - osd_color_fg[23:0] (Read/Write)
--          others   - reserved
-- 0x0234 : reserved
-- 0x0238 : Data signal of osd_color_bg
--          bit 23~0 - osd_color_bg[23:0] (Read/Write)
--          others   - reserved
-- 0x023c : reserved
-- 0x0240 : Data signal of osd_blend
--          bit 7~0 - osd_blend[7:0] (Read/Write)
--          others  - reserved
-- 0x0244 : reserved
-- 0x0248 : Data signal of yuv444to422_mode
--          bit 1~0 - yuv444to422_mode[1:0] (Read/Write)
--          others  - reserved
-- 0x024c : reserved
-- 0x0250 : Data signal of vip_enable_1
--          bit 31~0 - vip_enable_1[31:0] (Read/Write)
-- 0x0254 : reserved
-- 0x0260 : Data signal of dscale_h_1
--          bit 1~0 - dscale_h_1[1:0] (Read/Write)
--          others  - reserved
-- 0x0264 : reserved
-- 0x0268 : Data signal of dscale_v_1
--          bit 1~0 - dscale_v_1[1:0] (Read/Write)
--          others  - reserved
-- 0x026c : reserved
-- 0x0278 : Data signal of osd_color_fg_1
--          bit 23~0 - osd_color_fg_1[23:0] (Read/Write)
--          others   - reserved
-- 0x027c : reserved
-- 0x0280 : Data signal of osd_color_bg_1
--          bit 23~0 - osd_color_bg_1[23:0] (Read/Write)
--          others   - reserved
-- 0x0284 : reserved
-- 0x0288 : Data signal of osd_blend_1
--          bit 7~0 - osd_blend_1[7:0] (Read/Write)
--          others  - reserved
-- 0x028c : reserved
-- 0x0290 : Data signal of yuv444to422_mode_1
--          bit 1~0 - yuv444to422_mode_1[1:0] (Read/Write)
--          others  - reserved
-- 0x0294 : reserved
-- 0x0038 ~
-- 0x003f : Memory 'blc_black_val' (4 * 12b)
--          Word n : bit [11: 0] - blc_black_val[2n]
--                   bit [27:16] - blc_black_val[2n+1]
--                   others      - reserved
-- 0x0040 ~
-- 0x0047 : Memory 'blc_mul_coeff' (4 * 12b)
--          Word n : bit [11: 0] - blc_mul_coeff[2n]
--                   bit [27:16] - blc_mul_coeff[2n+1]
--                   others      - reserved
-- 0x0048 ~
-- 0x004f : Memory 'bnr_space_kernel_2' (4 * 5b)
--          Word n : bit [ 4: 0] - bnr_space_kernel_2[4n]
--                   bit [12: 8] - bnr_space_kernel_2[4n+1]
--                   bit [20:16] - bnr_space_kernel_2[4n+2]
--                   bit [28:24] - bnr_space_kernel_2[4n+3]
--                   others      - reserved
-- 0x0050 ~
-- 0x005f : Memory 'bnr_space_kernel_1' (9 * 5b)
--          Word n : bit [ 4: 0] - bnr_space_kernel_1[4n]
--                   bit [12: 8] - bnr_space_kernel_1[4n+1]
--                   bit [20:16] - bnr_space_kernel_1[4n+2]
--                   bit [28:24] - bnr_space_kernel_1[4n+3]
--                   others      - reserved
-- 0x0060 ~
-- 0x007f : Memory 'bnr_color_curve_x' (9 * 12b)
--          Word n : bit [11: 0] - bnr_color_curve_x[2n]
--                   bit [27:16] - bnr_color_curve_x[2n+1]
--                   others      - reserved
-- 0x0080 ~
-- 0x008f : Memory 'bnr_color_curve_y' (9 * 5b)
--          Word n : bit [ 4: 0] - bnr_color_curve_y[4n]
--                   bit [12: 8] - bnr_color_curve_y[4n+1]
--                   bit [20:16] - bnr_color_curve_y[4n+2]
--                   bit [28:24] - bnr_color_curve_y[4n+3]
--                   others      - reserved
-- 0x00c8 ~
-- 0x00cf : Memory 'stat_ae_rect' (4 * 14b)
--          Word n : bit [13: 0] - stat_ae_rect[2n]
--                   bit [29:16] - stat_ae_rect[2n+1]
--                   others      - reserved
-- 0x00d0 ~
-- 0x00d7 : Memory 'stat_awb_rect' (4 * 14b)
--          Word n : bit [13: 0] - stat_awb_rect[2n]
--                   bit [29:16] - stat_awb_rect[2n+1]
--                   others      - reserved
-- 0x00d8 ~
-- 0x00df : Memory 'stat_awb_min_val' (3 * 12b)
--          Word n : bit [11: 0] - stat_awb_min_val[2n]
--                   bit [27:16] - stat_awb_min_val[2n+1]
--                   others      - reserved
-- 0x00e0 ~
-- 0x00ff : Memory 'stat_ae_out_cnt' (4 * 36b)
--          Word 2n   : bit [31:0] - stat_ae_out_cnt[n][31: 0]
--          Word 2n+1 : bit [ 3:0] - stat_ae_out_cnt[n][35:32]
--                      others     - reserved
-- 0x0100 ~
-- 0x011f : Memory 'stat_ae_out_sum' (4 * 36b)
--          Word 2n   : bit [31:0] - stat_ae_out_sum[n][31: 0]
--          Word 2n+1 : bit [ 3:0] - stat_ae_out_sum[n][35:32]
--                      others     - reserved
-- 0x0120 ~
-- 0x0127 : Memory 'stat_awb_max_val' (3 * 12b)
--          Word n : bit [11: 0] - stat_awb_max_val[2n]
--                   bit [27:16] - stat_awb_max_val[2n+1]
--                   others      - reserved
-- 0x0128 ~
-- 0x012f : Memory 'wb_gain' (3 * 12b)
--          Word n : bit [11: 0] - wb_gain[2n]
--                   bit [27:16] - wb_gain[2n+1]
--                   others      - reserved
-- 0x0130 ~
-- 0x0137 : Memory 'ccm_offset' (3 * 12b)
--          Word n : bit [11: 0] - ccm_offset[2n]
--                   bit [27:16] - ccm_offset[2n+1]
--                   others      - reserved
-- 0x0140 ~
-- 0x015f : Memory 'stat_awb_out_cnt' (3 * 36b)
--          Word 2n   : bit [31:0] - stat_awb_out_cnt[n][31: 0]
--          Word 2n+1 : bit [ 3:0] - stat_awb_out_cnt[n][35:32]
--                      others     - reserved
-- 0x0160 ~
-- 0x017f : Memory 'stat_awb_out_sum' (3 * 36b)
--          Word 2n   : bit [31:0] - stat_awb_out_sum[n][31: 0]
--          Word 2n+1 : bit [ 3:0] - stat_awb_out_sum[n][35:32]
--                      others     - reserved
-- 0x0180 ~
-- 0x019f : Memory 'ccm_matrix' (9 * 12b)
--          Word n : bit [11: 0] - ccm_matrix[2n]
--                   bit [27:16] - ccm_matrix[2n+1]
--                   others      - reserved
-- 0x01a0 ~
-- 0x01af : Memory 'ynr_color_curve_x' (9 * 8b)
--          Word n : bit [ 7: 0] - ynr_color_curve_x[4n]
--                   bit [15: 8] - ynr_color_curve_x[4n+1]
--                   bit [23:16] - ynr_color_curve_x[4n+2]
--                   bit [31:24] - ynr_color_curve_x[4n+3]
-- 0x01b0 ~
-- 0x01bf : Memory 'ynr_color_curve_y' (9 * 5b)
--          Word n : bit [ 4: 0] - ynr_color_curve_y[4n]
--                   bit [12: 8] - ynr_color_curve_y[4n+1]
--                   bit [20:16] - ynr_color_curve_y[4n+2]
--                   bit [28:24] - ynr_color_curve_y[4n+3]
--                   others      - reserved
-- 0x01c0 ~
-- 0x01ff : Memory 'ynr_space_kernel' (49 * 5b)
--          Word n : bit [ 4: 0] - ynr_space_kernel[4n]
--                   bit [12: 8] - ynr_space_kernel[4n+1]
--                   bit [20:16] - ynr_space_kernel[4n+2]
--                   bit [28:24] - ynr_space_kernel[4n+3]
--                   others      - reserved
-- 0x0210 ~
-- 0x0217 : Memory 'crop_rect' (4 * 14b)
--          Word n : bit [13: 0] - crop_rect[2n]
--                   bit [29:16] - crop_rect[2n+1]
--                   others      - reserved
-- 0x0228 ~
-- 0x022f : Memory 'osd_rect' (4 * 14b)
--          Word n : bit [13: 0] - osd_rect[2n]
--                   bit [29:16] - osd_rect[2n+1]
--                   others      - reserved
-- 0x0258 ~
-- 0x025f : Memory 'crop_rect_1' (4 * 14b)
--          Word n : bit [13: 0] - crop_rect_1[2n]
--                   bit [29:16] - crop_rect_1[2n+1]
--                   others      - reserved
-- 0x0270 ~
-- 0x0277 : Memory 'osd_rect_1' (4 * 14b)
--          Word n : bit [13: 0] - osd_rect_1[2n]
--                   bit [29:16] - osd_rect_1[2n+1]
--                   others      - reserved
-- 0x0400 ~
-- 0x07ff : Memory 'gamma_lut_table' (768 * 8b)
--          Word n : bit [ 7: 0] - gamma_lut_table[4n]
--                   bit [15: 8] - gamma_lut_table[4n+1]
--                   bit [23:16] - gamma_lut_table[4n+2]
--                   bit [31:24] - gamma_lut_table[4n+3]
-- 0x0800 ~
-- 0x0fff : Memory 'lsc_grid_gain_table' (768 * 12b)
--          Word n : bit [11: 0] - lsc_grid_gain_table[2n]
--                   bit [27:16] - lsc_grid_gain_table[2n+1]
--                   others      - reserved
-- 0x1000 ~
-- 0x17ff : Memory 'osd_ram' (2048 * 8b)
--          Word n : bit [ 7: 0] - osd_ram[4n]
--                   bit [15: 8] - osd_ram[4n+1]
--                   bit [23:16] - osd_ram[4n+2]
--                   bit [31:24] - osd_ram[4n+3]
-- 0x1800 ~
-- 0x1fff : Memory 'osd_ram_1' (2048 * 8b)
--          Word n : bit [ 7: 0] - osd_ram_1[4n]
--                   bit [15: 8] - osd_ram_1[4n+1]
--                   bit [23:16] - osd_ram_1[4n+2]
--                   bit [31:24] - osd_ram_1[4n+3]
-- 0x2000 ~
-- 0x3fff : Memory 'stat_ae_out_hist' (1024 * 36b)
--          Word 2n   : bit [31:0] - stat_ae_out_hist[n][31: 0]
--          Word 2n+1 : bit [ 3:0] - stat_ae_out_hist[n][35:32]
--                      others     - reserved
-- (SC = Self Clear, COR = Clear on Read, TOW = Toggle on Write, COH = Clear on Handshake)

architecture behave of cisp_lite_CTRL_s_axi is
    type states is (wridle, wrdata, wrresp, wrreset, rdidle, rddata, rdreset);  -- read and write fsm states
    signal wstate  : states := wrreset;
    signal rstate  : states := rdreset;
    signal wnext, rnext: states;
    constant ADDR_AP_CTRL                       : INTEGER := 16#0000#;
    constant ADDR_GIE                           : INTEGER := 16#0004#;
    constant ADDR_IER                           : INTEGER := 16#0008#;
    constant ADDR_ISR                           : INTEGER := 16#000c#;
    constant ADDR_BAYER_DATA_0                  : INTEGER := 16#0010#;
    constant ADDR_BAYER_CTRL                    : INTEGER := 16#0014#;
    constant ADDR_WIDTH_DATA_0                  : INTEGER := 16#0018#;
    constant ADDR_WIDTH_CTRL                    : INTEGER := 16#001c#;
    constant ADDR_HEIGHT_DATA_0                 : INTEGER := 16#0020#;
    constant ADDR_HEIGHT_CTRL                   : INTEGER := 16#0024#;
    constant ADDR_ENABLE_DATA_0                 : INTEGER := 16#0028#;
    constant ADDR_ENABLE_CTRL                   : INTEGER := 16#002c#;
    constant ADDR_DPC_THRESHOLD_DATA_0          : INTEGER := 16#0030#;
    constant ADDR_DPC_THRESHOLD_CTRL            : INTEGER := 16#0034#;
    constant ADDR_DGAIN_GAIN_DATA_0             : INTEGER := 16#0090#;
    constant ADDR_DGAIN_GAIN_CTRL               : INTEGER := 16#0094#;
    constant ADDR_LSC_GRID_WIDTH_DATA_0         : INTEGER := 16#0098#;
    constant ADDR_LSC_GRID_WIDTH_CTRL           : INTEGER := 16#009c#;
    constant ADDR_LSC_GRID_HEIGHT_DATA_0        : INTEGER := 16#00a0#;
    constant ADDR_LSC_GRID_HEIGHT_CTRL          : INTEGER := 16#00a4#;
    constant ADDR_LSC_GRID_WIDTH_MUL_DATA_0     : INTEGER := 16#00a8#;
    constant ADDR_LSC_GRID_WIDTH_MUL_CTRL       : INTEGER := 16#00ac#;
    constant ADDR_LSC_GRID_WIDTH_RSHIFT_DATA_0  : INTEGER := 16#00b0#;
    constant ADDR_LSC_GRID_WIDTH_RSHIFT_CTRL    : INTEGER := 16#00b4#;
    constant ADDR_LSC_GRID_HEIGHT_MUL_DATA_0    : INTEGER := 16#00b8#;
    constant ADDR_LSC_GRID_HEIGHT_MUL_CTRL      : INTEGER := 16#00bc#;
    constant ADDR_LSC_GRID_HEIGHT_RSHIFT_DATA_0 : INTEGER := 16#00c0#;
    constant ADDR_LSC_GRID_HEIGHT_RSHIFT_CTRL   : INTEGER := 16#00c4#;
    constant ADDR_YNR_CNR_LEVEL_DATA_0          : INTEGER := 16#0138#;
    constant ADDR_YNR_CNR_LEVEL_CTRL            : INTEGER := 16#013c#;
    constant ADDR_EE_STRENGTH_DATA_0            : INTEGER := 16#0200#;
    constant ADDR_EE_STRENGTH_CTRL              : INTEGER := 16#0204#;
    constant ADDR_VIP_ENABLE_DATA_0             : INTEGER := 16#0208#;
    constant ADDR_VIP_ENABLE_CTRL               : INTEGER := 16#020c#;
    constant ADDR_DSCALE_H_DATA_0               : INTEGER := 16#0218#;
    constant ADDR_DSCALE_H_CTRL                 : INTEGER := 16#021c#;
    constant ADDR_DSCALE_V_DATA_0               : INTEGER := 16#0220#;
    constant ADDR_DSCALE_V_CTRL                 : INTEGER := 16#0224#;
    constant ADDR_OSD_COLOR_FG_DATA_0           : INTEGER := 16#0230#;
    constant ADDR_OSD_COLOR_FG_CTRL             : INTEGER := 16#0234#;
    constant ADDR_OSD_COLOR_BG_DATA_0           : INTEGER := 16#0238#;
    constant ADDR_OSD_COLOR_BG_CTRL             : INTEGER := 16#023c#;
    constant ADDR_OSD_BLEND_DATA_0              : INTEGER := 16#0240#;
    constant ADDR_OSD_BLEND_CTRL                : INTEGER := 16#0244#;
    constant ADDR_YUV444TO422_MODE_DATA_0       : INTEGER := 16#0248#;
    constant ADDR_YUV444TO422_MODE_CTRL         : INTEGER := 16#024c#;
    constant ADDR_VIP_ENABLE_1_DATA_0           : INTEGER := 16#0250#;
    constant ADDR_VIP_ENABLE_1_CTRL             : INTEGER := 16#0254#;
    constant ADDR_DSCALE_H_1_DATA_0             : INTEGER := 16#0260#;
    constant ADDR_DSCALE_H_1_CTRL               : INTEGER := 16#0264#;
    constant ADDR_DSCALE_V_1_DATA_0             : INTEGER := 16#0268#;
    constant ADDR_DSCALE_V_1_CTRL               : INTEGER := 16#026c#;
    constant ADDR_OSD_COLOR_FG_1_DATA_0         : INTEGER := 16#0278#;
    constant ADDR_OSD_COLOR_FG_1_CTRL           : INTEGER := 16#027c#;
    constant ADDR_OSD_COLOR_BG_1_DATA_0         : INTEGER := 16#0280#;
    constant ADDR_OSD_COLOR_BG_1_CTRL           : INTEGER := 16#0284#;
    constant ADDR_OSD_BLEND_1_DATA_0            : INTEGER := 16#0288#;
    constant ADDR_OSD_BLEND_1_CTRL              : INTEGER := 16#028c#;
    constant ADDR_YUV444TO422_MODE_1_DATA_0     : INTEGER := 16#0290#;
    constant ADDR_YUV444TO422_MODE_1_CTRL       : INTEGER := 16#0294#;
    constant ADDR_BLC_BLACK_VAL_BASE            : INTEGER := 16#0038#;
    constant ADDR_BLC_BLACK_VAL_HIGH            : INTEGER := 16#003f#;
    constant ADDR_BLC_MUL_COEFF_BASE            : INTEGER := 16#0040#;
    constant ADDR_BLC_MUL_COEFF_HIGH            : INTEGER := 16#0047#;
    constant ADDR_BNR_SPACE_KERNEL_2_BASE       : INTEGER := 16#0048#;
    constant ADDR_BNR_SPACE_KERNEL_2_HIGH       : INTEGER := 16#004f#;
    constant ADDR_BNR_SPACE_KERNEL_1_BASE       : INTEGER := 16#0050#;
    constant ADDR_BNR_SPACE_KERNEL_1_HIGH       : INTEGER := 16#005f#;
    constant ADDR_BNR_COLOR_CURVE_X_BASE        : INTEGER := 16#0060#;
    constant ADDR_BNR_COLOR_CURVE_X_HIGH        : INTEGER := 16#007f#;
    constant ADDR_BNR_COLOR_CURVE_Y_BASE        : INTEGER := 16#0080#;
    constant ADDR_BNR_COLOR_CURVE_Y_HIGH        : INTEGER := 16#008f#;
    constant ADDR_STAT_AE_RECT_BASE             : INTEGER := 16#00c8#;
    constant ADDR_STAT_AE_RECT_HIGH             : INTEGER := 16#00cf#;
    constant ADDR_STAT_AWB_RECT_BASE            : INTEGER := 16#00d0#;
    constant ADDR_STAT_AWB_RECT_HIGH            : INTEGER := 16#00d7#;
    constant ADDR_STAT_AWB_MIN_VAL_BASE         : INTEGER := 16#00d8#;
    constant ADDR_STAT_AWB_MIN_VAL_HIGH         : INTEGER := 16#00df#;
    constant ADDR_STAT_AE_OUT_CNT_BASE          : INTEGER := 16#00e0#;
    constant ADDR_STAT_AE_OUT_CNT_HIGH          : INTEGER := 16#00ff#;
    constant ADDR_STAT_AE_OUT_SUM_BASE          : INTEGER := 16#0100#;
    constant ADDR_STAT_AE_OUT_SUM_HIGH          : INTEGER := 16#011f#;
    constant ADDR_STAT_AWB_MAX_VAL_BASE         : INTEGER := 16#0120#;
    constant ADDR_STAT_AWB_MAX_VAL_HIGH         : INTEGER := 16#0127#;
    constant ADDR_WB_GAIN_BASE                  : INTEGER := 16#0128#;
    constant ADDR_WB_GAIN_HIGH                  : INTEGER := 16#012f#;
    constant ADDR_CCM_OFFSET_BASE               : INTEGER := 16#0130#;
    constant ADDR_CCM_OFFSET_HIGH               : INTEGER := 16#0137#;
    constant ADDR_STAT_AWB_OUT_CNT_BASE         : INTEGER := 16#0140#;
    constant ADDR_STAT_AWB_OUT_CNT_HIGH         : INTEGER := 16#015f#;
    constant ADDR_STAT_AWB_OUT_SUM_BASE         : INTEGER := 16#0160#;
    constant ADDR_STAT_AWB_OUT_SUM_HIGH         : INTEGER := 16#017f#;
    constant ADDR_CCM_MATRIX_BASE               : INTEGER := 16#0180#;
    constant ADDR_CCM_MATRIX_HIGH               : INTEGER := 16#019f#;
    constant ADDR_YNR_COLOR_CURVE_X_BASE        : INTEGER := 16#01a0#;
    constant ADDR_YNR_COLOR_CURVE_X_HIGH        : INTEGER := 16#01af#;
    constant ADDR_YNR_COLOR_CURVE_Y_BASE        : INTEGER := 16#01b0#;
    constant ADDR_YNR_COLOR_CURVE_Y_HIGH        : INTEGER := 16#01bf#;
    constant ADDR_YNR_SPACE_KERNEL_BASE         : INTEGER := 16#01c0#;
    constant ADDR_YNR_SPACE_KERNEL_HIGH         : INTEGER := 16#01ff#;
    constant ADDR_CROP_RECT_BASE                : INTEGER := 16#0210#;
    constant ADDR_CROP_RECT_HIGH                : INTEGER := 16#0217#;
    constant ADDR_OSD_RECT_BASE                 : INTEGER := 16#0228#;
    constant ADDR_OSD_RECT_HIGH                 : INTEGER := 16#022f#;
    constant ADDR_CROP_RECT_1_BASE              : INTEGER := 16#0258#;
    constant ADDR_CROP_RECT_1_HIGH              : INTEGER := 16#025f#;
    constant ADDR_OSD_RECT_1_BASE               : INTEGER := 16#0270#;
    constant ADDR_OSD_RECT_1_HIGH               : INTEGER := 16#0277#;
    constant ADDR_GAMMA_LUT_TABLE_BASE          : INTEGER := 16#0400#;
    constant ADDR_GAMMA_LUT_TABLE_HIGH          : INTEGER := 16#07ff#;
    constant ADDR_LSC_GRID_GAIN_TABLE_BASE      : INTEGER := 16#0800#;
    constant ADDR_LSC_GRID_GAIN_TABLE_HIGH      : INTEGER := 16#0fff#;
    constant ADDR_OSD_RAM_BASE                  : INTEGER := 16#1000#;
    constant ADDR_OSD_RAM_HIGH                  : INTEGER := 16#17ff#;
    constant ADDR_OSD_RAM_1_BASE                : INTEGER := 16#1800#;
    constant ADDR_OSD_RAM_1_HIGH                : INTEGER := 16#1fff#;
    constant ADDR_STAT_AE_OUT_HIST_BASE         : INTEGER := 16#2000#;
    constant ADDR_STAT_AE_OUT_HIST_HIGH         : INTEGER := 16#3fff#;
    constant ADDR_BITS         : INTEGER := 14;

    signal waddr               : UNSIGNED(ADDR_BITS-1 downto 0);
    signal wmask               : UNSIGNED(C_S_AXI_DATA_WIDTH-1 downto 0);
    signal aw_hs               : STD_LOGIC;
    signal w_hs                : STD_LOGIC;
    signal rdata_data          : UNSIGNED(C_S_AXI_DATA_WIDTH-1 downto 0);
    signal ar_hs               : STD_LOGIC;
    signal raddr               : UNSIGNED(ADDR_BITS-1 downto 0);
    signal AWREADY_t           : STD_LOGIC;
    signal WREADY_t            : STD_LOGIC;
    signal ARREADY_t           : STD_LOGIC;
    signal RVALID_t            : STD_LOGIC;
    -- internal registers
    signal int_ap_idle         : STD_LOGIC := '0';
    signal int_ap_ready        : STD_LOGIC := '0';
    signal task_ap_ready       : STD_LOGIC;
    signal int_ap_done         : STD_LOGIC := '0';
    signal task_ap_done        : STD_LOGIC;
    signal int_task_ap_done    : STD_LOGIC := '0';
    signal int_ap_start        : STD_LOGIC := '0';
    signal int_interrupt       : STD_LOGIC := '0';
    signal int_auto_restart    : STD_LOGIC := '0';
    signal auto_restart_status : STD_LOGIC := '0';
    signal auto_restart_done   : STD_LOGIC;
    signal int_gie             : STD_LOGIC := '0';
    signal int_ier             : UNSIGNED(1 downto 0) := (others => '0');
    signal int_isr             : UNSIGNED(1 downto 0) := (others => '0');
    signal int_bayer           : UNSIGNED(1 downto 0) := (others => '0');
    signal int_width           : UNSIGNED(13 downto 0) := (others => '0');
    signal int_height          : UNSIGNED(13 downto 0) := (others => '0');
    signal int_enable          : UNSIGNED(31 downto 0) := (others => '0');
    signal int_dpc_threshold   : UNSIGNED(11 downto 0) := (others => '0');
    signal int_dgain_gain      : UNSIGNED(11 downto 0) := (others => '0');
    signal int_lsc_grid_width  : UNSIGNED(13 downto 0) := (others => '0');
    signal int_lsc_grid_height : UNSIGNED(13 downto 0) := (others => '0');
    signal int_lsc_grid_width_mul : UNSIGNED(15 downto 0) := (others => '0');
    signal int_lsc_grid_width_rshift : UNSIGNED(3 downto 0) := (others => '0');
    signal int_lsc_grid_height_mul : UNSIGNED(15 downto 0) := (others => '0');
    signal int_lsc_grid_height_rshift : UNSIGNED(3 downto 0) := (others => '0');
    signal int_ynr_cnr_level   : UNSIGNED(3 downto 0) := (others => '0');
    signal int_ee_strength     : UNSIGNED(7 downto 0) := (others => '0');
    signal int_vip_enable      : UNSIGNED(31 downto 0) := (others => '0');
    signal int_dscale_h        : UNSIGNED(1 downto 0) := (others => '0');
    signal int_dscale_v        : UNSIGNED(1 downto 0) := (others => '0');
    signal int_osd_color_fg    : UNSIGNED(23 downto 0) := (others => '0');
    signal int_osd_color_bg    : UNSIGNED(23 downto 0) := (others => '0');
    signal int_osd_blend       : UNSIGNED(7 downto 0) := (others => '0');
    signal int_yuv444to422_mode : UNSIGNED(1 downto 0) := (others => '0');
    signal int_vip_enable_1    : UNSIGNED(31 downto 0) := (others => '0');
    signal int_dscale_h_1      : UNSIGNED(1 downto 0) := (others => '0');
    signal int_dscale_v_1      : UNSIGNED(1 downto 0) := (others => '0');
    signal int_osd_color_fg_1  : UNSIGNED(23 downto 0) := (others => '0');
    signal int_osd_color_bg_1  : UNSIGNED(23 downto 0) := (others => '0');
    signal int_osd_blend_1     : UNSIGNED(7 downto 0) := (others => '0');
    signal int_yuv444to422_mode_1 : UNSIGNED(1 downto 0) := (others => '0');
    -- memory signals
    signal int_blc_black_val_address0 : UNSIGNED(0 downto 0);
    signal int_blc_black_val_ce0 : STD_LOGIC;
    signal int_blc_black_val_q0 : UNSIGNED(31 downto 0);
    signal int_blc_black_val_address1 : UNSIGNED(0 downto 0);
    signal int_blc_black_val_ce1 : STD_LOGIC;
    signal int_blc_black_val_we1 : STD_LOGIC;
    signal int_blc_black_val_be1 : UNSIGNED(3 downto 0);
    signal int_blc_black_val_d1 : UNSIGNED(31 downto 0);
    signal int_blc_black_val_q1 : UNSIGNED(31 downto 0);
    signal int_blc_black_val_read : STD_LOGIC;
    signal int_blc_black_val_write : STD_LOGIC;
    signal int_blc_black_val_shift0 : UNSIGNED(0 downto 0);
    signal int_blc_mul_coeff_address0 : UNSIGNED(0 downto 0);
    signal int_blc_mul_coeff_ce0 : STD_LOGIC;
    signal int_blc_mul_coeff_q0 : UNSIGNED(31 downto 0);
    signal int_blc_mul_coeff_address1 : UNSIGNED(0 downto 0);
    signal int_blc_mul_coeff_ce1 : STD_LOGIC;
    signal int_blc_mul_coeff_we1 : STD_LOGIC;
    signal int_blc_mul_coeff_be1 : UNSIGNED(3 downto 0);
    signal int_blc_mul_coeff_d1 : UNSIGNED(31 downto 0);
    signal int_blc_mul_coeff_q1 : UNSIGNED(31 downto 0);
    signal int_blc_mul_coeff_read : STD_LOGIC;
    signal int_blc_mul_coeff_write : STD_LOGIC;
    signal int_blc_mul_coeff_shift0 : UNSIGNED(0 downto 0);
    signal int_bnr_space_kernel_2_address0 : UNSIGNED(0 downto 0);
    signal int_bnr_space_kernel_2_ce0 : STD_LOGIC;
    signal int_bnr_space_kernel_2_q0 : UNSIGNED(31 downto 0);
    signal int_bnr_space_kernel_2_address1 : UNSIGNED(0 downto 0);
    signal int_bnr_space_kernel_2_ce1 : STD_LOGIC;
    signal int_bnr_space_kernel_2_we1 : STD_LOGIC;
    signal int_bnr_space_kernel_2_be1 : UNSIGNED(3 downto 0);
    signal int_bnr_space_kernel_2_d1 : UNSIGNED(31 downto 0);
    signal int_bnr_space_kernel_2_q1 : UNSIGNED(31 downto 0);
    signal int_bnr_space_kernel_2_read : STD_LOGIC;
    signal int_bnr_space_kernel_2_write : STD_LOGIC;
    signal int_bnr_space_kernel_2_shift0 : UNSIGNED(1 downto 0);
    signal int_bnr_space_kernel_1_address0 : UNSIGNED(1 downto 0);
    signal int_bnr_space_kernel_1_ce0 : STD_LOGIC;
    signal int_bnr_space_kernel_1_q0 : UNSIGNED(31 downto 0);
    signal int_bnr_space_kernel_1_address1 : UNSIGNED(1 downto 0);
    signal int_bnr_space_kernel_1_ce1 : STD_LOGIC;
    signal int_bnr_space_kernel_1_we1 : STD_LOGIC;
    signal int_bnr_space_kernel_1_be1 : UNSIGNED(3 downto 0);
    signal int_bnr_space_kernel_1_d1 : UNSIGNED(31 downto 0);
    signal int_bnr_space_kernel_1_q1 : UNSIGNED(31 downto 0);
    signal int_bnr_space_kernel_1_read : STD_LOGIC;
    signal int_bnr_space_kernel_1_write : STD_LOGIC;
    signal int_bnr_space_kernel_1_shift0 : UNSIGNED(1 downto 0);
    signal int_bnr_color_curve_x_address0 : UNSIGNED(2 downto 0);
    signal int_bnr_color_curve_x_ce0 : STD_LOGIC;
    signal int_bnr_color_curve_x_q0 : UNSIGNED(31 downto 0);
    signal int_bnr_color_curve_x_address1 : UNSIGNED(2 downto 0);
    signal int_bnr_color_curve_x_ce1 : STD_LOGIC;
    signal int_bnr_color_curve_x_we1 : STD_LOGIC;
    signal int_bnr_color_curve_x_be1 : UNSIGNED(3 downto 0);
    signal int_bnr_color_curve_x_d1 : UNSIGNED(31 downto 0);
    signal int_bnr_color_curve_x_q1 : UNSIGNED(31 downto 0);
    signal int_bnr_color_curve_x_read : STD_LOGIC;
    signal int_bnr_color_curve_x_write : STD_LOGIC;
    signal int_bnr_color_curve_x_shift0 : UNSIGNED(0 downto 0);
    signal int_bnr_color_curve_y_address0 : UNSIGNED(1 downto 0);
    signal int_bnr_color_curve_y_ce0 : STD_LOGIC;
    signal int_bnr_color_curve_y_q0 : UNSIGNED(31 downto 0);
    signal int_bnr_color_curve_y_address1 : UNSIGNED(1 downto 0);
    signal int_bnr_color_curve_y_ce1 : STD_LOGIC;
    signal int_bnr_color_curve_y_we1 : STD_LOGIC;
    signal int_bnr_color_curve_y_be1 : UNSIGNED(3 downto 0);
    signal int_bnr_color_curve_y_d1 : UNSIGNED(31 downto 0);
    signal int_bnr_color_curve_y_q1 : UNSIGNED(31 downto 0);
    signal int_bnr_color_curve_y_read : STD_LOGIC;
    signal int_bnr_color_curve_y_write : STD_LOGIC;
    signal int_bnr_color_curve_y_shift0 : UNSIGNED(1 downto 0);
    signal int_stat_ae_rect_address0 : UNSIGNED(0 downto 0);
    signal int_stat_ae_rect_ce0 : STD_LOGIC;
    signal int_stat_ae_rect_q0 : UNSIGNED(31 downto 0);
    signal int_stat_ae_rect_address1 : UNSIGNED(0 downto 0);
    signal int_stat_ae_rect_ce1 : STD_LOGIC;
    signal int_stat_ae_rect_we1 : STD_LOGIC;
    signal int_stat_ae_rect_be1 : UNSIGNED(3 downto 0);
    signal int_stat_ae_rect_d1 : UNSIGNED(31 downto 0);
    signal int_stat_ae_rect_q1 : UNSIGNED(31 downto 0);
    signal int_stat_ae_rect_read : STD_LOGIC;
    signal int_stat_ae_rect_write : STD_LOGIC;
    signal int_stat_ae_rect_shift0 : UNSIGNED(0 downto 0);
    signal int_stat_awb_rect_address0 : UNSIGNED(0 downto 0);
    signal int_stat_awb_rect_ce0 : STD_LOGIC;
    signal int_stat_awb_rect_q0 : UNSIGNED(31 downto 0);
    signal int_stat_awb_rect_address1 : UNSIGNED(0 downto 0);
    signal int_stat_awb_rect_ce1 : STD_LOGIC;
    signal int_stat_awb_rect_we1 : STD_LOGIC;
    signal int_stat_awb_rect_be1 : UNSIGNED(3 downto 0);
    signal int_stat_awb_rect_d1 : UNSIGNED(31 downto 0);
    signal int_stat_awb_rect_q1 : UNSIGNED(31 downto 0);
    signal int_stat_awb_rect_read : STD_LOGIC;
    signal int_stat_awb_rect_write : STD_LOGIC;
    signal int_stat_awb_rect_shift0 : UNSIGNED(0 downto 0);
    signal int_stat_awb_min_val_address0 : UNSIGNED(0 downto 0);
    signal int_stat_awb_min_val_ce0 : STD_LOGIC;
    signal int_stat_awb_min_val_q0 : UNSIGNED(31 downto 0);
    signal int_stat_awb_min_val_address1 : UNSIGNED(0 downto 0);
    signal int_stat_awb_min_val_ce1 : STD_LOGIC;
    signal int_stat_awb_min_val_we1 : STD_LOGIC;
    signal int_stat_awb_min_val_be1 : UNSIGNED(3 downto 0);
    signal int_stat_awb_min_val_d1 : UNSIGNED(31 downto 0);
    signal int_stat_awb_min_val_q1 : UNSIGNED(31 downto 0);
    signal int_stat_awb_min_val_read : STD_LOGIC;
    signal int_stat_awb_min_val_write : STD_LOGIC;
    signal int_stat_awb_min_val_shift0 : UNSIGNED(0 downto 0);
    signal int_stat_ae_out_cnt_address0 : UNSIGNED(1 downto 0);
    signal int_stat_ae_out_cnt_ce0 : STD_LOGIC;
    signal int_stat_ae_out_cnt_be0 : UNSIGNED(4 downto 0);
    signal int_stat_ae_out_cnt_d0 : UNSIGNED(39 downto 0);
    signal int_stat_ae_out_cnt_address1 : UNSIGNED(1 downto 0);
    signal int_stat_ae_out_cnt_ce1 : STD_LOGIC;
    signal int_stat_ae_out_cnt_q1 : UNSIGNED(39 downto 0);
    signal int_stat_ae_out_cnt_read : STD_LOGIC;
    signal int_stat_ae_out_cnt_write : STD_LOGIC;
    signal int_stat_ae_out_cnt_shift1 : UNSIGNED(0 downto 0);
    signal int_stat_ae_out_sum_address0 : UNSIGNED(1 downto 0);
    signal int_stat_ae_out_sum_ce0 : STD_LOGIC;
    signal int_stat_ae_out_sum_be0 : UNSIGNED(4 downto 0);
    signal int_stat_ae_out_sum_d0 : UNSIGNED(39 downto 0);
    signal int_stat_ae_out_sum_address1 : UNSIGNED(1 downto 0);
    signal int_stat_ae_out_sum_ce1 : STD_LOGIC;
    signal int_stat_ae_out_sum_q1 : UNSIGNED(39 downto 0);
    signal int_stat_ae_out_sum_read : STD_LOGIC;
    signal int_stat_ae_out_sum_write : STD_LOGIC;
    signal int_stat_ae_out_sum_shift1 : UNSIGNED(0 downto 0);
    signal int_stat_awb_max_val_address0 : UNSIGNED(0 downto 0);
    signal int_stat_awb_max_val_ce0 : STD_LOGIC;
    signal int_stat_awb_max_val_q0 : UNSIGNED(31 downto 0);
    signal int_stat_awb_max_val_address1 : UNSIGNED(0 downto 0);
    signal int_stat_awb_max_val_ce1 : STD_LOGIC;
    signal int_stat_awb_max_val_we1 : STD_LOGIC;
    signal int_stat_awb_max_val_be1 : UNSIGNED(3 downto 0);
    signal int_stat_awb_max_val_d1 : UNSIGNED(31 downto 0);
    signal int_stat_awb_max_val_q1 : UNSIGNED(31 downto 0);
    signal int_stat_awb_max_val_read : STD_LOGIC;
    signal int_stat_awb_max_val_write : STD_LOGIC;
    signal int_stat_awb_max_val_shift0 : UNSIGNED(0 downto 0);
    signal int_wb_gain_address0 : UNSIGNED(0 downto 0);
    signal int_wb_gain_ce0     : STD_LOGIC;
    signal int_wb_gain_q0      : UNSIGNED(31 downto 0);
    signal int_wb_gain_address1 : UNSIGNED(0 downto 0);
    signal int_wb_gain_ce1     : STD_LOGIC;
    signal int_wb_gain_we1     : STD_LOGIC;
    signal int_wb_gain_be1     : UNSIGNED(3 downto 0);
    signal int_wb_gain_d1      : UNSIGNED(31 downto 0);
    signal int_wb_gain_q1      : UNSIGNED(31 downto 0);
    signal int_wb_gain_read    : STD_LOGIC;
    signal int_wb_gain_write   : STD_LOGIC;
    signal int_wb_gain_shift0  : UNSIGNED(0 downto 0);
    signal int_ccm_offset_address0 : UNSIGNED(0 downto 0);
    signal int_ccm_offset_ce0  : STD_LOGIC;
    signal int_ccm_offset_q0   : UNSIGNED(31 downto 0);
    signal int_ccm_offset_address1 : UNSIGNED(0 downto 0);
    signal int_ccm_offset_ce1  : STD_LOGIC;
    signal int_ccm_offset_we1  : STD_LOGIC;
    signal int_ccm_offset_be1  : UNSIGNED(3 downto 0);
    signal int_ccm_offset_d1   : UNSIGNED(31 downto 0);
    signal int_ccm_offset_q1   : UNSIGNED(31 downto 0);
    signal int_ccm_offset_read : STD_LOGIC;
    signal int_ccm_offset_write : STD_LOGIC;
    signal int_ccm_offset_shift0 : UNSIGNED(0 downto 0);
    signal int_stat_awb_out_cnt_address0 : UNSIGNED(1 downto 0);
    signal int_stat_awb_out_cnt_ce0 : STD_LOGIC;
    signal int_stat_awb_out_cnt_be0 : UNSIGNED(4 downto 0);
    signal int_stat_awb_out_cnt_d0 : UNSIGNED(39 downto 0);
    signal int_stat_awb_out_cnt_address1 : UNSIGNED(1 downto 0);
    signal int_stat_awb_out_cnt_ce1 : STD_LOGIC;
    signal int_stat_awb_out_cnt_q1 : UNSIGNED(39 downto 0);
    signal int_stat_awb_out_cnt_read : STD_LOGIC;
    signal int_stat_awb_out_cnt_write : STD_LOGIC;
    signal int_stat_awb_out_cnt_shift1 : UNSIGNED(0 downto 0);
    signal int_stat_awb_out_sum_address0 : UNSIGNED(1 downto 0);
    signal int_stat_awb_out_sum_ce0 : STD_LOGIC;
    signal int_stat_awb_out_sum_be0 : UNSIGNED(4 downto 0);
    signal int_stat_awb_out_sum_d0 : UNSIGNED(39 downto 0);
    signal int_stat_awb_out_sum_address1 : UNSIGNED(1 downto 0);
    signal int_stat_awb_out_sum_ce1 : STD_LOGIC;
    signal int_stat_awb_out_sum_q1 : UNSIGNED(39 downto 0);
    signal int_stat_awb_out_sum_read : STD_LOGIC;
    signal int_stat_awb_out_sum_write : STD_LOGIC;
    signal int_stat_awb_out_sum_shift1 : UNSIGNED(0 downto 0);
    signal int_ccm_matrix_address0 : UNSIGNED(2 downto 0);
    signal int_ccm_matrix_ce0  : STD_LOGIC;
    signal int_ccm_matrix_q0   : UNSIGNED(31 downto 0);
    signal int_ccm_matrix_address1 : UNSIGNED(2 downto 0);
    signal int_ccm_matrix_ce1  : STD_LOGIC;
    signal int_ccm_matrix_we1  : STD_LOGIC;
    signal int_ccm_matrix_be1  : UNSIGNED(3 downto 0);
    signal int_ccm_matrix_d1   : UNSIGNED(31 downto 0);
    signal int_ccm_matrix_q1   : UNSIGNED(31 downto 0);
    signal int_ccm_matrix_read : STD_LOGIC;
    signal int_ccm_matrix_write : STD_LOGIC;
    signal int_ccm_matrix_shift0 : UNSIGNED(0 downto 0);
    signal int_ynr_color_curve_x_address0 : UNSIGNED(1 downto 0);
    signal int_ynr_color_curve_x_ce0 : STD_LOGIC;
    signal int_ynr_color_curve_x_q0 : UNSIGNED(31 downto 0);
    signal int_ynr_color_curve_x_address1 : UNSIGNED(1 downto 0);
    signal int_ynr_color_curve_x_ce1 : STD_LOGIC;
    signal int_ynr_color_curve_x_we1 : STD_LOGIC;
    signal int_ynr_color_curve_x_be1 : UNSIGNED(3 downto 0);
    signal int_ynr_color_curve_x_d1 : UNSIGNED(31 downto 0);
    signal int_ynr_color_curve_x_q1 : UNSIGNED(31 downto 0);
    signal int_ynr_color_curve_x_read : STD_LOGIC;
    signal int_ynr_color_curve_x_write : STD_LOGIC;
    signal int_ynr_color_curve_x_shift0 : UNSIGNED(1 downto 0);
    signal int_ynr_color_curve_y_address0 : UNSIGNED(1 downto 0);
    signal int_ynr_color_curve_y_ce0 : STD_LOGIC;
    signal int_ynr_color_curve_y_q0 : UNSIGNED(31 downto 0);
    signal int_ynr_color_curve_y_address1 : UNSIGNED(1 downto 0);
    signal int_ynr_color_curve_y_ce1 : STD_LOGIC;
    signal int_ynr_color_curve_y_we1 : STD_LOGIC;
    signal int_ynr_color_curve_y_be1 : UNSIGNED(3 downto 0);
    signal int_ynr_color_curve_y_d1 : UNSIGNED(31 downto 0);
    signal int_ynr_color_curve_y_q1 : UNSIGNED(31 downto 0);
    signal int_ynr_color_curve_y_read : STD_LOGIC;
    signal int_ynr_color_curve_y_write : STD_LOGIC;
    signal int_ynr_color_curve_y_shift0 : UNSIGNED(1 downto 0);
    signal int_ynr_space_kernel_address0 : UNSIGNED(3 downto 0);
    signal int_ynr_space_kernel_ce0 : STD_LOGIC;
    signal int_ynr_space_kernel_q0 : UNSIGNED(31 downto 0);
    signal int_ynr_space_kernel_address1 : UNSIGNED(3 downto 0);
    signal int_ynr_space_kernel_ce1 : STD_LOGIC;
    signal int_ynr_space_kernel_we1 : STD_LOGIC;
    signal int_ynr_space_kernel_be1 : UNSIGNED(3 downto 0);
    signal int_ynr_space_kernel_d1 : UNSIGNED(31 downto 0);
    signal int_ynr_space_kernel_q1 : UNSIGNED(31 downto 0);
    signal int_ynr_space_kernel_read : STD_LOGIC;
    signal int_ynr_space_kernel_write : STD_LOGIC;
    signal int_ynr_space_kernel_shift0 : UNSIGNED(1 downto 0);
    signal int_crop_rect_address0 : UNSIGNED(0 downto 0);
    signal int_crop_rect_ce0   : STD_LOGIC;
    signal int_crop_rect_q0    : UNSIGNED(31 downto 0);
    signal int_crop_rect_address1 : UNSIGNED(0 downto 0);
    signal int_crop_rect_ce1   : STD_LOGIC;
    signal int_crop_rect_we1   : STD_LOGIC;
    signal int_crop_rect_be1   : UNSIGNED(3 downto 0);
    signal int_crop_rect_d1    : UNSIGNED(31 downto 0);
    signal int_crop_rect_q1    : UNSIGNED(31 downto 0);
    signal int_crop_rect_read  : STD_LOGIC;
    signal int_crop_rect_write : STD_LOGIC;
    signal int_crop_rect_shift0 : UNSIGNED(0 downto 0);
    signal int_osd_rect_address0 : UNSIGNED(0 downto 0);
    signal int_osd_rect_ce0    : STD_LOGIC;
    signal int_osd_rect_q0     : UNSIGNED(31 downto 0);
    signal int_osd_rect_address1 : UNSIGNED(0 downto 0);
    signal int_osd_rect_ce1    : STD_LOGIC;
    signal int_osd_rect_we1    : STD_LOGIC;
    signal int_osd_rect_be1    : UNSIGNED(3 downto 0);
    signal int_osd_rect_d1     : UNSIGNED(31 downto 0);
    signal int_osd_rect_q1     : UNSIGNED(31 downto 0);
    signal int_osd_rect_read   : STD_LOGIC;
    signal int_osd_rect_write  : STD_LOGIC;
    signal int_osd_rect_shift0 : UNSIGNED(0 downto 0);
    signal int_crop_rect_1_address0 : UNSIGNED(0 downto 0);
    signal int_crop_rect_1_ce0 : STD_LOGIC;
    signal int_crop_rect_1_q0  : UNSIGNED(31 downto 0);
    signal int_crop_rect_1_address1 : UNSIGNED(0 downto 0);
    signal int_crop_rect_1_ce1 : STD_LOGIC;
    signal int_crop_rect_1_we1 : STD_LOGIC;
    signal int_crop_rect_1_be1 : UNSIGNED(3 downto 0);
    signal int_crop_rect_1_d1  : UNSIGNED(31 downto 0);
    signal int_crop_rect_1_q1  : UNSIGNED(31 downto 0);
    signal int_crop_rect_1_read : STD_LOGIC;
    signal int_crop_rect_1_write : STD_LOGIC;
    signal int_crop_rect_1_shift0 : UNSIGNED(0 downto 0);
    signal int_osd_rect_1_address0 : UNSIGNED(0 downto 0);
    signal int_osd_rect_1_ce0  : STD_LOGIC;
    signal int_osd_rect_1_q0   : UNSIGNED(31 downto 0);
    signal int_osd_rect_1_address1 : UNSIGNED(0 downto 0);
    signal int_osd_rect_1_ce1  : STD_LOGIC;
    signal int_osd_rect_1_we1  : STD_LOGIC;
    signal int_osd_rect_1_be1  : UNSIGNED(3 downto 0);
    signal int_osd_rect_1_d1   : UNSIGNED(31 downto 0);
    signal int_osd_rect_1_q1   : UNSIGNED(31 downto 0);
    signal int_osd_rect_1_read : STD_LOGIC;
    signal int_osd_rect_1_write : STD_LOGIC;
    signal int_osd_rect_1_shift0 : UNSIGNED(0 downto 0);
    signal int_gamma_lut_table_address0 : UNSIGNED(7 downto 0);
    signal int_gamma_lut_table_ce0 : STD_LOGIC;
    signal int_gamma_lut_table_q0 : UNSIGNED(31 downto 0);
    signal int_gamma_lut_table_address1 : UNSIGNED(7 downto 0);
    signal int_gamma_lut_table_ce1 : STD_LOGIC;
    signal int_gamma_lut_table_we1 : STD_LOGIC;
    signal int_gamma_lut_table_be1 : UNSIGNED(3 downto 0);
    signal int_gamma_lut_table_d1 : UNSIGNED(31 downto 0);
    signal int_gamma_lut_table_q1 : UNSIGNED(31 downto 0);
    signal int_gamma_lut_table_read : STD_LOGIC;
    signal int_gamma_lut_table_write : STD_LOGIC;
    signal int_gamma_lut_table_shift0 : UNSIGNED(1 downto 0);
    signal int_lsc_grid_gain_table_address0 : UNSIGNED(8 downto 0);
    signal int_lsc_grid_gain_table_ce0 : STD_LOGIC;
    signal int_lsc_grid_gain_table_q0 : UNSIGNED(31 downto 0);
    signal int_lsc_grid_gain_table_address1 : UNSIGNED(8 downto 0);
    signal int_lsc_grid_gain_table_ce1 : STD_LOGIC;
    signal int_lsc_grid_gain_table_we1 : STD_LOGIC;
    signal int_lsc_grid_gain_table_be1 : UNSIGNED(3 downto 0);
    signal int_lsc_grid_gain_table_d1 : UNSIGNED(31 downto 0);
    signal int_lsc_grid_gain_table_q1 : UNSIGNED(31 downto 0);
    signal int_lsc_grid_gain_table_read : STD_LOGIC;
    signal int_lsc_grid_gain_table_write : STD_LOGIC;
    signal int_lsc_grid_gain_table_shift0 : UNSIGNED(0 downto 0);
    signal int_osd_ram_address0 : UNSIGNED(8 downto 0);
    signal int_osd_ram_ce0     : STD_LOGIC;
    signal int_osd_ram_q0      : UNSIGNED(31 downto 0);
    signal int_osd_ram_address1 : UNSIGNED(8 downto 0);
    signal int_osd_ram_ce1     : STD_LOGIC;
    signal int_osd_ram_we1     : STD_LOGIC;
    signal int_osd_ram_be1     : UNSIGNED(3 downto 0);
    signal int_osd_ram_d1      : UNSIGNED(31 downto 0);
    signal int_osd_ram_q1      : UNSIGNED(31 downto 0);
    signal int_osd_ram_read    : STD_LOGIC;
    signal int_osd_ram_write   : STD_LOGIC;
    signal int_osd_ram_shift0  : UNSIGNED(1 downto 0);
    signal int_osd_ram_1_address0 : UNSIGNED(8 downto 0);
    signal int_osd_ram_1_ce0   : STD_LOGIC;
    signal int_osd_ram_1_q0    : UNSIGNED(31 downto 0);
    signal int_osd_ram_1_address1 : UNSIGNED(8 downto 0);
    signal int_osd_ram_1_ce1   : STD_LOGIC;
    signal int_osd_ram_1_we1   : STD_LOGIC;
    signal int_osd_ram_1_be1   : UNSIGNED(3 downto 0);
    signal int_osd_ram_1_d1    : UNSIGNED(31 downto 0);
    signal int_osd_ram_1_q1    : UNSIGNED(31 downto 0);
    signal int_osd_ram_1_read  : STD_LOGIC;
    signal int_osd_ram_1_write : STD_LOGIC;
    signal int_osd_ram_1_shift0 : UNSIGNED(1 downto 0);
    signal int_stat_ae_out_hist_address0 : UNSIGNED(9 downto 0);
    signal int_stat_ae_out_hist_ce0 : STD_LOGIC;
    signal int_stat_ae_out_hist_be0 : UNSIGNED(4 downto 0);
    signal int_stat_ae_out_hist_d0 : UNSIGNED(39 downto 0);
    signal int_stat_ae_out_hist_address1 : UNSIGNED(9 downto 0);
    signal int_stat_ae_out_hist_ce1 : STD_LOGIC;
    signal int_stat_ae_out_hist_q1 : UNSIGNED(39 downto 0);
    signal int_stat_ae_out_hist_read : STD_LOGIC;
    signal int_stat_ae_out_hist_write : STD_LOGIC;
    signal int_stat_ae_out_hist_shift1 : UNSIGNED(0 downto 0);

    component cisp_lite_CTRL_s_axi_ram is
        generic (
            MEM_STYLE : STRING :="auto";
            MEM_TYPE  : STRING :="S2P";
            BYTES   : INTEGER :=4;
            DEPTH   : INTEGER :=256;
            AWIDTH  : INTEGER :=8);
        port (
            clk0    : in  STD_LOGIC;
            address0: in  UNSIGNED(AWIDTH-1 downto 0);
            ce0     : in  STD_LOGIC;
            we0     : in  UNSIGNED(BYTES-1 downto 0);
            d0      : in  UNSIGNED(BYTES*8-1 downto 0);
            q0      : out UNSIGNED(BYTES*8-1 downto 0);
            clk1    : in  STD_LOGIC;
            address1: in  UNSIGNED(AWIDTH-1 downto 0);
            ce1     : in  STD_LOGIC;
            we1     : in  UNSIGNED(BYTES-1 downto 0);
            d1      : in  UNSIGNED(BYTES*8-1 downto 0);
            q1      : out UNSIGNED(BYTES*8-1 downto 0));
    end component cisp_lite_CTRL_s_axi_ram;

    function log2 (x : INTEGER) return INTEGER is
        variable n, m : INTEGER;
    begin
        n := 1;
        m := 2;
        while m < x loop
            n := n + 1;
            m := m * 2;
        end loop;
        return n;
    end function log2;

begin
-- ----------------------- Instantiation------------------
-- int_blc_black_val
int_blc_black_val : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 2,
     AWIDTH    => log2(2))
port map (
     clk0      => ACLK,
     address0  => int_blc_black_val_address0,
     ce0       => int_blc_black_val_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_blc_black_val_q0,
     clk1      => ACLK,
     address1  => int_blc_black_val_address1,
     ce1       => int_blc_black_val_ce1,
     we1       => int_blc_black_val_be1,
     d1        => int_blc_black_val_d1,
     q1        => int_blc_black_val_q1);
-- int_blc_mul_coeff
int_blc_mul_coeff : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 2,
     AWIDTH    => log2(2))
port map (
     clk0      => ACLK,
     address0  => int_blc_mul_coeff_address0,
     ce0       => int_blc_mul_coeff_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_blc_mul_coeff_q0,
     clk1      => ACLK,
     address1  => int_blc_mul_coeff_address1,
     ce1       => int_blc_mul_coeff_ce1,
     we1       => int_blc_mul_coeff_be1,
     d1        => int_blc_mul_coeff_d1,
     q1        => int_blc_mul_coeff_q1);
-- int_bnr_space_kernel_2
int_bnr_space_kernel_2 : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 2,
     AWIDTH    => log2(2))
port map (
     clk0      => ACLK,
     address0  => int_bnr_space_kernel_2_address0,
     ce0       => int_bnr_space_kernel_2_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_bnr_space_kernel_2_q0,
     clk1      => ACLK,
     address1  => int_bnr_space_kernel_2_address1,
     ce1       => int_bnr_space_kernel_2_ce1,
     we1       => int_bnr_space_kernel_2_be1,
     d1        => int_bnr_space_kernel_2_d1,
     q1        => int_bnr_space_kernel_2_q1);
-- int_bnr_space_kernel_1
int_bnr_space_kernel_1 : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 3,
     AWIDTH    => log2(3))
port map (
     clk0      => ACLK,
     address0  => int_bnr_space_kernel_1_address0,
     ce0       => int_bnr_space_kernel_1_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_bnr_space_kernel_1_q0,
     clk1      => ACLK,
     address1  => int_bnr_space_kernel_1_address1,
     ce1       => int_bnr_space_kernel_1_ce1,
     we1       => int_bnr_space_kernel_1_be1,
     d1        => int_bnr_space_kernel_1_d1,
     q1        => int_bnr_space_kernel_1_q1);
-- int_bnr_color_curve_x
int_bnr_color_curve_x : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 5,
     AWIDTH    => log2(5))
port map (
     clk0      => ACLK,
     address0  => int_bnr_color_curve_x_address0,
     ce0       => int_bnr_color_curve_x_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_bnr_color_curve_x_q0,
     clk1      => ACLK,
     address1  => int_bnr_color_curve_x_address1,
     ce1       => int_bnr_color_curve_x_ce1,
     we1       => int_bnr_color_curve_x_be1,
     d1        => int_bnr_color_curve_x_d1,
     q1        => int_bnr_color_curve_x_q1);
-- int_bnr_color_curve_y
int_bnr_color_curve_y : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 3,
     AWIDTH    => log2(3))
port map (
     clk0      => ACLK,
     address0  => int_bnr_color_curve_y_address0,
     ce0       => int_bnr_color_curve_y_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_bnr_color_curve_y_q0,
     clk1      => ACLK,
     address1  => int_bnr_color_curve_y_address1,
     ce1       => int_bnr_color_curve_y_ce1,
     we1       => int_bnr_color_curve_y_be1,
     d1        => int_bnr_color_curve_y_d1,
     q1        => int_bnr_color_curve_y_q1);
-- int_stat_ae_rect
int_stat_ae_rect : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 2,
     AWIDTH    => log2(2))
port map (
     clk0      => ACLK,
     address0  => int_stat_ae_rect_address0,
     ce0       => int_stat_ae_rect_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_stat_ae_rect_q0,
     clk1      => ACLK,
     address1  => int_stat_ae_rect_address1,
     ce1       => int_stat_ae_rect_ce1,
     we1       => int_stat_ae_rect_be1,
     d1        => int_stat_ae_rect_d1,
     q1        => int_stat_ae_rect_q1);
-- int_stat_awb_rect
int_stat_awb_rect : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 2,
     AWIDTH    => log2(2))
port map (
     clk0      => ACLK,
     address0  => int_stat_awb_rect_address0,
     ce0       => int_stat_awb_rect_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_stat_awb_rect_q0,
     clk1      => ACLK,
     address1  => int_stat_awb_rect_address1,
     ce1       => int_stat_awb_rect_ce1,
     we1       => int_stat_awb_rect_be1,
     d1        => int_stat_awb_rect_d1,
     q1        => int_stat_awb_rect_q1);
-- int_stat_awb_min_val
int_stat_awb_min_val : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 2,
     AWIDTH    => log2(2))
port map (
     clk0      => ACLK,
     address0  => int_stat_awb_min_val_address0,
     ce0       => int_stat_awb_min_val_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_stat_awb_min_val_q0,
     clk1      => ACLK,
     address1  => int_stat_awb_min_val_address1,
     ce1       => int_stat_awb_min_val_ce1,
     we1       => int_stat_awb_min_val_be1,
     d1        => int_stat_awb_min_val_d1,
     q1        => int_stat_awb_min_val_q1);
-- int_stat_ae_out_cnt
int_stat_ae_out_cnt : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "S2P",
     BYTES     => 5,
     DEPTH     => 4,
     AWIDTH    => log2(4))
port map (
     clk0      => ACLK,
     address0  => int_stat_ae_out_cnt_address0,
     ce0       => int_stat_ae_out_cnt_ce0,
     we0       => int_stat_ae_out_cnt_be0,
     d0        => int_stat_ae_out_cnt_d0,
     q0        => open,
     clk1      => ACLK,
     address1  => int_stat_ae_out_cnt_address1,
     ce1       => int_stat_ae_out_cnt_ce1,
     we1       => (others=>'0'),
     d1        => (others=>'0'),
     q1        => int_stat_ae_out_cnt_q1);
-- int_stat_ae_out_sum
int_stat_ae_out_sum : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "S2P",
     BYTES     => 5,
     DEPTH     => 4,
     AWIDTH    => log2(4))
port map (
     clk0      => ACLK,
     address0  => int_stat_ae_out_sum_address0,
     ce0       => int_stat_ae_out_sum_ce0,
     we0       => int_stat_ae_out_sum_be0,
     d0        => int_stat_ae_out_sum_d0,
     q0        => open,
     clk1      => ACLK,
     address1  => int_stat_ae_out_sum_address1,
     ce1       => int_stat_ae_out_sum_ce1,
     we1       => (others=>'0'),
     d1        => (others=>'0'),
     q1        => int_stat_ae_out_sum_q1);
-- int_stat_awb_max_val
int_stat_awb_max_val : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 2,
     AWIDTH    => log2(2))
port map (
     clk0      => ACLK,
     address0  => int_stat_awb_max_val_address0,
     ce0       => int_stat_awb_max_val_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_stat_awb_max_val_q0,
     clk1      => ACLK,
     address1  => int_stat_awb_max_val_address1,
     ce1       => int_stat_awb_max_val_ce1,
     we1       => int_stat_awb_max_val_be1,
     d1        => int_stat_awb_max_val_d1,
     q1        => int_stat_awb_max_val_q1);
-- int_wb_gain
int_wb_gain : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 2,
     AWIDTH    => log2(2))
port map (
     clk0      => ACLK,
     address0  => int_wb_gain_address0,
     ce0       => int_wb_gain_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_wb_gain_q0,
     clk1      => ACLK,
     address1  => int_wb_gain_address1,
     ce1       => int_wb_gain_ce1,
     we1       => int_wb_gain_be1,
     d1        => int_wb_gain_d1,
     q1        => int_wb_gain_q1);
-- int_ccm_offset
int_ccm_offset : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 2,
     AWIDTH    => log2(2))
port map (
     clk0      => ACLK,
     address0  => int_ccm_offset_address0,
     ce0       => int_ccm_offset_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_ccm_offset_q0,
     clk1      => ACLK,
     address1  => int_ccm_offset_address1,
     ce1       => int_ccm_offset_ce1,
     we1       => int_ccm_offset_be1,
     d1        => int_ccm_offset_d1,
     q1        => int_ccm_offset_q1);
-- int_stat_awb_out_cnt
int_stat_awb_out_cnt : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "S2P",
     BYTES     => 5,
     DEPTH     => 3,
     AWIDTH    => log2(3))
port map (
     clk0      => ACLK,
     address0  => int_stat_awb_out_cnt_address0,
     ce0       => int_stat_awb_out_cnt_ce0,
     we0       => int_stat_awb_out_cnt_be0,
     d0        => int_stat_awb_out_cnt_d0,
     q0        => open,
     clk1      => ACLK,
     address1  => int_stat_awb_out_cnt_address1,
     ce1       => int_stat_awb_out_cnt_ce1,
     we1       => (others=>'0'),
     d1        => (others=>'0'),
     q1        => int_stat_awb_out_cnt_q1);
-- int_stat_awb_out_sum
int_stat_awb_out_sum : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "S2P",
     BYTES     => 5,
     DEPTH     => 3,
     AWIDTH    => log2(3))
port map (
     clk0      => ACLK,
     address0  => int_stat_awb_out_sum_address0,
     ce0       => int_stat_awb_out_sum_ce0,
     we0       => int_stat_awb_out_sum_be0,
     d0        => int_stat_awb_out_sum_d0,
     q0        => open,
     clk1      => ACLK,
     address1  => int_stat_awb_out_sum_address1,
     ce1       => int_stat_awb_out_sum_ce1,
     we1       => (others=>'0'),
     d1        => (others=>'0'),
     q1        => int_stat_awb_out_sum_q1);
-- int_ccm_matrix
int_ccm_matrix : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 5,
     AWIDTH    => log2(5))
port map (
     clk0      => ACLK,
     address0  => int_ccm_matrix_address0,
     ce0       => int_ccm_matrix_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_ccm_matrix_q0,
     clk1      => ACLK,
     address1  => int_ccm_matrix_address1,
     ce1       => int_ccm_matrix_ce1,
     we1       => int_ccm_matrix_be1,
     d1        => int_ccm_matrix_d1,
     q1        => int_ccm_matrix_q1);
-- int_ynr_color_curve_x
int_ynr_color_curve_x : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 3,
     AWIDTH    => log2(3))
port map (
     clk0      => ACLK,
     address0  => int_ynr_color_curve_x_address0,
     ce0       => int_ynr_color_curve_x_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_ynr_color_curve_x_q0,
     clk1      => ACLK,
     address1  => int_ynr_color_curve_x_address1,
     ce1       => int_ynr_color_curve_x_ce1,
     we1       => int_ynr_color_curve_x_be1,
     d1        => int_ynr_color_curve_x_d1,
     q1        => int_ynr_color_curve_x_q1);
-- int_ynr_color_curve_y
int_ynr_color_curve_y : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 3,
     AWIDTH    => log2(3))
port map (
     clk0      => ACLK,
     address0  => int_ynr_color_curve_y_address0,
     ce0       => int_ynr_color_curve_y_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_ynr_color_curve_y_q0,
     clk1      => ACLK,
     address1  => int_ynr_color_curve_y_address1,
     ce1       => int_ynr_color_curve_y_ce1,
     we1       => int_ynr_color_curve_y_be1,
     d1        => int_ynr_color_curve_y_d1,
     q1        => int_ynr_color_curve_y_q1);
-- int_ynr_space_kernel
int_ynr_space_kernel : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 13,
     AWIDTH    => log2(13))
port map (
     clk0      => ACLK,
     address0  => int_ynr_space_kernel_address0,
     ce0       => int_ynr_space_kernel_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_ynr_space_kernel_q0,
     clk1      => ACLK,
     address1  => int_ynr_space_kernel_address1,
     ce1       => int_ynr_space_kernel_ce1,
     we1       => int_ynr_space_kernel_be1,
     d1        => int_ynr_space_kernel_d1,
     q1        => int_ynr_space_kernel_q1);
-- int_crop_rect
int_crop_rect : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 2,
     AWIDTH    => log2(2))
port map (
     clk0      => ACLK,
     address0  => int_crop_rect_address0,
     ce0       => int_crop_rect_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_crop_rect_q0,
     clk1      => ACLK,
     address1  => int_crop_rect_address1,
     ce1       => int_crop_rect_ce1,
     we1       => int_crop_rect_be1,
     d1        => int_crop_rect_d1,
     q1        => int_crop_rect_q1);
-- int_osd_rect
int_osd_rect : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 2,
     AWIDTH    => log2(2))
port map (
     clk0      => ACLK,
     address0  => int_osd_rect_address0,
     ce0       => int_osd_rect_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_osd_rect_q0,
     clk1      => ACLK,
     address1  => int_osd_rect_address1,
     ce1       => int_osd_rect_ce1,
     we1       => int_osd_rect_be1,
     d1        => int_osd_rect_d1,
     q1        => int_osd_rect_q1);
-- int_crop_rect_1
int_crop_rect_1 : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 2,
     AWIDTH    => log2(2))
port map (
     clk0      => ACLK,
     address0  => int_crop_rect_1_address0,
     ce0       => int_crop_rect_1_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_crop_rect_1_q0,
     clk1      => ACLK,
     address1  => int_crop_rect_1_address1,
     ce1       => int_crop_rect_1_ce1,
     we1       => int_crop_rect_1_be1,
     d1        => int_crop_rect_1_d1,
     q1        => int_crop_rect_1_q1);
-- int_osd_rect_1
int_osd_rect_1 : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 2,
     AWIDTH    => log2(2))
port map (
     clk0      => ACLK,
     address0  => int_osd_rect_1_address0,
     ce0       => int_osd_rect_1_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_osd_rect_1_q0,
     clk1      => ACLK,
     address1  => int_osd_rect_1_address1,
     ce1       => int_osd_rect_1_ce1,
     we1       => int_osd_rect_1_be1,
     d1        => int_osd_rect_1_d1,
     q1        => int_osd_rect_1_q1);
-- int_gamma_lut_table
int_gamma_lut_table : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 192,
     AWIDTH    => log2(192))
port map (
     clk0      => ACLK,
     address0  => int_gamma_lut_table_address0,
     ce0       => int_gamma_lut_table_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_gamma_lut_table_q0,
     clk1      => ACLK,
     address1  => int_gamma_lut_table_address1,
     ce1       => int_gamma_lut_table_ce1,
     we1       => int_gamma_lut_table_be1,
     d1        => int_gamma_lut_table_d1,
     q1        => int_gamma_lut_table_q1);
-- int_lsc_grid_gain_table
int_lsc_grid_gain_table : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 384,
     AWIDTH    => log2(384))
port map (
     clk0      => ACLK,
     address0  => int_lsc_grid_gain_table_address0,
     ce0       => int_lsc_grid_gain_table_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_lsc_grid_gain_table_q0,
     clk1      => ACLK,
     address1  => int_lsc_grid_gain_table_address1,
     ce1       => int_lsc_grid_gain_table_ce1,
     we1       => int_lsc_grid_gain_table_be1,
     d1        => int_lsc_grid_gain_table_d1,
     q1        => int_lsc_grid_gain_table_q1);
-- int_osd_ram
int_osd_ram : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 512,
     AWIDTH    => log2(512))
port map (
     clk0      => ACLK,
     address0  => int_osd_ram_address0,
     ce0       => int_osd_ram_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_osd_ram_q0,
     clk1      => ACLK,
     address1  => int_osd_ram_address1,
     ce1       => int_osd_ram_ce1,
     we1       => int_osd_ram_be1,
     d1        => int_osd_ram_d1,
     q1        => int_osd_ram_q1);
-- int_osd_ram_1
int_osd_ram_1 : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 512,
     AWIDTH    => log2(512))
port map (
     clk0      => ACLK,
     address0  => int_osd_ram_1_address0,
     ce0       => int_osd_ram_1_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_osd_ram_1_q0,
     clk1      => ACLK,
     address1  => int_osd_ram_1_address1,
     ce1       => int_osd_ram_1_ce1,
     we1       => int_osd_ram_1_be1,
     d1        => int_osd_ram_1_d1,
     q1        => int_osd_ram_1_q1);
-- int_stat_ae_out_hist
int_stat_ae_out_hist : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "S2P",
     BYTES     => 5,
     DEPTH     => 1024,
     AWIDTH    => log2(1024))
port map (
     clk0      => ACLK,
     address0  => int_stat_ae_out_hist_address0,
     ce0       => int_stat_ae_out_hist_ce0,
     we0       => int_stat_ae_out_hist_be0,
     d0        => int_stat_ae_out_hist_d0,
     q0        => open,
     clk1      => ACLK,
     address1  => int_stat_ae_out_hist_address1,
     ce1       => int_stat_ae_out_hist_ce1,
     we1       => (others=>'0'),
     d1        => (others=>'0'),
     q1        => int_stat_ae_out_hist_q1);


-- ----------------------- AXI WRITE ---------------------
    AWREADY_t <=  '1' when wstate = wridle else '0';
    AWREADY   <=  AWREADY_t;
    WREADY_t  <=  '1' when wstate = wrdata and ar_hs = '0' else '0';
    WREADY    <=  WREADY_t;
    BRESP     <=  "00";  -- OKAY
    BVALID    <=  '1' when wstate = wrresp else '0';
    wmask     <=  (31 downto 24 => WSTRB(3), 23 downto 16 => WSTRB(2), 15 downto 8 => WSTRB(1), 7 downto 0 => WSTRB(0));
    aw_hs     <=  AWVALID and AWREADY_t;
    w_hs      <=  WVALID and WREADY_t;

    -- write FSM
    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                wstate <= wrreset;
            elsif (ACLK_EN = '1') then
                wstate <= wnext;
            end if;
        end if;
    end process;

    process (wstate, AWVALID, w_hs, BREADY)
    begin
        case (wstate) is
        when wridle =>
            if (AWVALID = '1') then
                wnext <= wrdata;
            else
                wnext <= wridle;
            end if;
        when wrdata =>
            if (w_hs = '1') then
                wnext <= wrresp;
            else
                wnext <= wrdata;
            end if;
        when wrresp =>
            if (BREADY = '1') then
                wnext <= wridle;
            else
                wnext <= wrresp;
            end if;
        when others =>
            wnext <= wridle;
        end case;
    end process;

    waddr_proc : process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (aw_hs = '1') then
                    waddr <= UNSIGNED(AWADDR(ADDR_BITS-1 downto 0));
                end if;
            end if;
        end if;
    end process;

-- ----------------------- AXI READ ----------------------
    ARREADY_t <= '1' when (rstate = rdidle) else '0';
    ARREADY <= ARREADY_t;
    RDATA   <= STD_LOGIC_VECTOR(rdata_data);
    RRESP   <= "00";  -- OKAY
    RVALID_t  <= '1' when (rstate = rddata) and (int_blc_black_val_read = '0') and (int_blc_mul_coeff_read = '0') and (int_bnr_space_kernel_2_read = '0') and (int_bnr_space_kernel_1_read = '0') and (int_bnr_color_curve_x_read = '0') and (int_bnr_color_curve_y_read = '0') and (int_stat_ae_rect_read = '0') and (int_stat_awb_rect_read = '0') and (int_stat_awb_min_val_read = '0') and (int_stat_ae_out_cnt_read = '0') and (int_stat_ae_out_sum_read = '0') and (int_stat_awb_max_val_read = '0') and (int_wb_gain_read = '0') and (int_ccm_offset_read = '0') and (int_stat_awb_out_cnt_read = '0') and (int_stat_awb_out_sum_read = '0') and (int_ccm_matrix_read = '0') and (int_ynr_color_curve_x_read = '0') and (int_ynr_color_curve_y_read = '0') and (int_ynr_space_kernel_read = '0') and (int_crop_rect_read = '0') and (int_osd_rect_read = '0') and (int_crop_rect_1_read = '0') and (int_osd_rect_1_read = '0') and (int_gamma_lut_table_read = '0') and (int_lsc_grid_gain_table_read = '0') and (int_osd_ram_read = '0') and (int_osd_ram_1_read = '0') and (int_stat_ae_out_hist_read = '0') else '0';
    RVALID    <= RVALID_t;
    ar_hs   <= ARVALID and ARREADY_t;
    raddr   <= UNSIGNED(ARADDR(ADDR_BITS-1 downto 0));

    -- read FSM
    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                rstate <= rdreset;
            elsif (ACLK_EN = '1') then
                rstate <= rnext;
            end if;
        end if;
    end process;

    process (rstate, ARVALID, RREADY, RVALID_t)
    begin
        case (rstate) is
        when rdidle =>
            if (ARVALID = '1') then
                rnext <= rddata;
            else
                rnext <= rdidle;
            end if;
        when rddata =>
            if (RREADY = '1' and RVALID_t = '1') then
                rnext <= rdidle;
            else
                rnext <= rddata;
            end if;
        when others =>
            rnext <= rdidle;
        end case;
    end process;

    rdata_proc : process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (ar_hs = '1') then
                    rdata_data <= (others => '0');
                    case (TO_INTEGER(raddr)) is
                    when ADDR_AP_CTRL =>
                        rdata_data(9) <= int_interrupt;
                        rdata_data(7) <= int_auto_restart;
                        rdata_data(3) <= int_ap_ready;
                        rdata_data(2) <= int_ap_idle;
                        rdata_data(1) <= int_task_ap_done;
                        rdata_data(0) <= int_ap_start;
                    when ADDR_GIE =>
                        rdata_data(0) <= int_gie;
                    when ADDR_IER =>
                        rdata_data(1 downto 0) <= int_ier;
                    when ADDR_ISR =>
                        rdata_data(1 downto 0) <= int_isr;
                    when ADDR_BAYER_DATA_0 =>
                        rdata_data <= RESIZE(int_bayer(1 downto 0), 32);
                    when ADDR_WIDTH_DATA_0 =>
                        rdata_data <= RESIZE(int_width(13 downto 0), 32);
                    when ADDR_HEIGHT_DATA_0 =>
                        rdata_data <= RESIZE(int_height(13 downto 0), 32);
                    when ADDR_ENABLE_DATA_0 =>
                        rdata_data <= RESIZE(int_enable(31 downto 0), 32);
                    when ADDR_DPC_THRESHOLD_DATA_0 =>
                        rdata_data <= RESIZE(int_dpc_threshold(11 downto 0), 32);
                    when ADDR_DGAIN_GAIN_DATA_0 =>
                        rdata_data <= RESIZE(int_dgain_gain(11 downto 0), 32);
                    when ADDR_LSC_GRID_WIDTH_DATA_0 =>
                        rdata_data <= RESIZE(int_lsc_grid_width(13 downto 0), 32);
                    when ADDR_LSC_GRID_HEIGHT_DATA_0 =>
                        rdata_data <= RESIZE(int_lsc_grid_height(13 downto 0), 32);
                    when ADDR_LSC_GRID_WIDTH_MUL_DATA_0 =>
                        rdata_data <= RESIZE(int_lsc_grid_width_mul(15 downto 0), 32);
                    when ADDR_LSC_GRID_WIDTH_RSHIFT_DATA_0 =>
                        rdata_data <= RESIZE(int_lsc_grid_width_rshift(3 downto 0), 32);
                    when ADDR_LSC_GRID_HEIGHT_MUL_DATA_0 =>
                        rdata_data <= RESIZE(int_lsc_grid_height_mul(15 downto 0), 32);
                    when ADDR_LSC_GRID_HEIGHT_RSHIFT_DATA_0 =>
                        rdata_data <= RESIZE(int_lsc_grid_height_rshift(3 downto 0), 32);
                    when ADDR_YNR_CNR_LEVEL_DATA_0 =>
                        rdata_data <= RESIZE(int_ynr_cnr_level(3 downto 0), 32);
                    when ADDR_EE_STRENGTH_DATA_0 =>
                        rdata_data <= RESIZE(int_ee_strength(7 downto 0), 32);
                    when ADDR_VIP_ENABLE_DATA_0 =>
                        rdata_data <= RESIZE(int_vip_enable(31 downto 0), 32);
                    when ADDR_DSCALE_H_DATA_0 =>
                        rdata_data <= RESIZE(int_dscale_h(1 downto 0), 32);
                    when ADDR_DSCALE_V_DATA_0 =>
                        rdata_data <= RESIZE(int_dscale_v(1 downto 0), 32);
                    when ADDR_OSD_COLOR_FG_DATA_0 =>
                        rdata_data <= RESIZE(int_osd_color_fg(23 downto 0), 32);
                    when ADDR_OSD_COLOR_BG_DATA_0 =>
                        rdata_data <= RESIZE(int_osd_color_bg(23 downto 0), 32);
                    when ADDR_OSD_BLEND_DATA_0 =>
                        rdata_data <= RESIZE(int_osd_blend(7 downto 0), 32);
                    when ADDR_YUV444TO422_MODE_DATA_0 =>
                        rdata_data <= RESIZE(int_yuv444to422_mode(1 downto 0), 32);
                    when ADDR_VIP_ENABLE_1_DATA_0 =>
                        rdata_data <= RESIZE(int_vip_enable_1(31 downto 0), 32);
                    when ADDR_DSCALE_H_1_DATA_0 =>
                        rdata_data <= RESIZE(int_dscale_h_1(1 downto 0), 32);
                    when ADDR_DSCALE_V_1_DATA_0 =>
                        rdata_data <= RESIZE(int_dscale_v_1(1 downto 0), 32);
                    when ADDR_OSD_COLOR_FG_1_DATA_0 =>
                        rdata_data <= RESIZE(int_osd_color_fg_1(23 downto 0), 32);
                    when ADDR_OSD_COLOR_BG_1_DATA_0 =>
                        rdata_data <= RESIZE(int_osd_color_bg_1(23 downto 0), 32);
                    when ADDR_OSD_BLEND_1_DATA_0 =>
                        rdata_data <= RESIZE(int_osd_blend_1(7 downto 0), 32);
                    when ADDR_YUV444TO422_MODE_1_DATA_0 =>
                        rdata_data <= RESIZE(int_yuv444to422_mode_1(1 downto 0), 32);
                    when others =>
                        NULL;
                    end case;
                elsif (int_blc_black_val_read = '1') then
                    rdata_data <= int_blc_black_val_q1;
                elsif (int_blc_mul_coeff_read = '1') then
                    rdata_data <= int_blc_mul_coeff_q1;
                elsif (int_bnr_space_kernel_2_read = '1') then
                    rdata_data <= int_bnr_space_kernel_2_q1;
                elsif (int_bnr_space_kernel_1_read = '1') then
                    rdata_data <= int_bnr_space_kernel_1_q1;
                elsif (int_bnr_color_curve_x_read = '1') then
                    rdata_data <= int_bnr_color_curve_x_q1;
                elsif (int_bnr_color_curve_y_read = '1') then
                    rdata_data <= int_bnr_color_curve_y_q1;
                elsif (int_stat_ae_rect_read = '1') then
                    rdata_data <= int_stat_ae_rect_q1;
                elsif (int_stat_awb_rect_read = '1') then
                    rdata_data <= int_stat_awb_rect_q1;
                elsif (int_stat_awb_min_val_read = '1') then
                    rdata_data <= int_stat_awb_min_val_q1;
                elsif (int_stat_ae_out_cnt_read = '1') then
                    rdata_data <= RESIZE(SHIFT_RIGHT(int_stat_ae_out_cnt_q1, TO_INTEGER(int_stat_ae_out_cnt_shift1)*32), 32);
                elsif (int_stat_ae_out_sum_read = '1') then
                    rdata_data <= RESIZE(SHIFT_RIGHT(int_stat_ae_out_sum_q1, TO_INTEGER(int_stat_ae_out_sum_shift1)*32), 32);
                elsif (int_stat_awb_max_val_read = '1') then
                    rdata_data <= int_stat_awb_max_val_q1;
                elsif (int_wb_gain_read = '1') then
                    rdata_data <= int_wb_gain_q1;
                elsif (int_ccm_offset_read = '1') then
                    rdata_data <= int_ccm_offset_q1;
                elsif (int_stat_awb_out_cnt_read = '1') then
                    rdata_data <= RESIZE(SHIFT_RIGHT(int_stat_awb_out_cnt_q1, TO_INTEGER(int_stat_awb_out_cnt_shift1)*32), 32);
                elsif (int_stat_awb_out_sum_read = '1') then
                    rdata_data <= RESIZE(SHIFT_RIGHT(int_stat_awb_out_sum_q1, TO_INTEGER(int_stat_awb_out_sum_shift1)*32), 32);
                elsif (int_ccm_matrix_read = '1') then
                    rdata_data <= int_ccm_matrix_q1;
                elsif (int_ynr_color_curve_x_read = '1') then
                    rdata_data <= int_ynr_color_curve_x_q1;
                elsif (int_ynr_color_curve_y_read = '1') then
                    rdata_data <= int_ynr_color_curve_y_q1;
                elsif (int_ynr_space_kernel_read = '1') then
                    rdata_data <= int_ynr_space_kernel_q1;
                elsif (int_crop_rect_read = '1') then
                    rdata_data <= int_crop_rect_q1;
                elsif (int_osd_rect_read = '1') then
                    rdata_data <= int_osd_rect_q1;
                elsif (int_crop_rect_1_read = '1') then
                    rdata_data <= int_crop_rect_1_q1;
                elsif (int_osd_rect_1_read = '1') then
                    rdata_data <= int_osd_rect_1_q1;
                elsif (int_gamma_lut_table_read = '1') then
                    rdata_data <= int_gamma_lut_table_q1;
                elsif (int_lsc_grid_gain_table_read = '1') then
                    rdata_data <= int_lsc_grid_gain_table_q1;
                elsif (int_osd_ram_read = '1') then
                    rdata_data <= int_osd_ram_q1;
                elsif (int_osd_ram_1_read = '1') then
                    rdata_data <= int_osd_ram_1_q1;
                elsif (int_stat_ae_out_hist_read = '1') then
                    rdata_data <= RESIZE(SHIFT_RIGHT(int_stat_ae_out_hist_q1, TO_INTEGER(int_stat_ae_out_hist_shift1)*32), 32);
                end if;
            end if;
        end if;
    end process;

-- ----------------------- Register logic ----------------
    interrupt            <= int_interrupt;
    ap_start             <= int_ap_start;
    task_ap_done         <= (ap_done and not auto_restart_status) or auto_restart_done;
    task_ap_ready        <= ap_ready and not int_auto_restart;
    auto_restart_done    <= auto_restart_status and (ap_idle and not int_ap_idle);
    bayer                <= STD_LOGIC_VECTOR(int_bayer);
    width                <= STD_LOGIC_VECTOR(int_width);
    height               <= STD_LOGIC_VECTOR(int_height);
    enable               <= STD_LOGIC_VECTOR(int_enable);
    dpc_threshold        <= STD_LOGIC_VECTOR(int_dpc_threshold);
    dgain_gain           <= STD_LOGIC_VECTOR(int_dgain_gain);
    lsc_grid_width       <= STD_LOGIC_VECTOR(int_lsc_grid_width);
    lsc_grid_height      <= STD_LOGIC_VECTOR(int_lsc_grid_height);
    lsc_grid_width_mul   <= STD_LOGIC_VECTOR(int_lsc_grid_width_mul);
    lsc_grid_width_rshift <= STD_LOGIC_VECTOR(int_lsc_grid_width_rshift);
    lsc_grid_height_mul  <= STD_LOGIC_VECTOR(int_lsc_grid_height_mul);
    lsc_grid_height_rshift <= STD_LOGIC_VECTOR(int_lsc_grid_height_rshift);
    ynr_cnr_level        <= STD_LOGIC_VECTOR(int_ynr_cnr_level);
    ee_strength          <= STD_LOGIC_VECTOR(int_ee_strength);
    vip_enable           <= STD_LOGIC_VECTOR(int_vip_enable);
    dscale_h             <= STD_LOGIC_VECTOR(int_dscale_h);
    dscale_v             <= STD_LOGIC_VECTOR(int_dscale_v);
    osd_color_fg         <= STD_LOGIC_VECTOR(int_osd_color_fg);
    osd_color_bg         <= STD_LOGIC_VECTOR(int_osd_color_bg);
    osd_blend            <= STD_LOGIC_VECTOR(int_osd_blend);
    yuv444to422_mode     <= STD_LOGIC_VECTOR(int_yuv444to422_mode);
    vip_enable_1         <= STD_LOGIC_VECTOR(int_vip_enable_1);
    dscale_h_1           <= STD_LOGIC_VECTOR(int_dscale_h_1);
    dscale_v_1           <= STD_LOGIC_VECTOR(int_dscale_v_1);
    osd_color_fg_1       <= STD_LOGIC_VECTOR(int_osd_color_fg_1);
    osd_color_bg_1       <= STD_LOGIC_VECTOR(int_osd_color_bg_1);
    osd_blend_1          <= STD_LOGIC_VECTOR(int_osd_blend_1);
    yuv444to422_mode_1   <= STD_LOGIC_VECTOR(int_yuv444to422_mode_1);

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_interrupt <= '0';
            elsif (ACLK_EN = '1') then
                if (int_gie = '1' and (int_isr(0) or int_isr(1)) = '1') then
                    int_interrupt <= '1';
                else
                    int_interrupt <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ap_start <= '0';
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_AP_CTRL and WSTRB(0) = '1' and WDATA(0) = '1') then
                    int_ap_start <= '1';
                elsif (ap_ready = '1') then
                    int_ap_start <= int_auto_restart; -- clear on handshake/auto restart
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ap_done <= '0';
            elsif (ACLK_EN = '1') then
                if (true) then
                    int_ap_done <= ap_done;
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_task_ap_done <= '0';
            elsif (ACLK_EN = '1') then
                if (task_ap_done = '1') then
                    int_task_ap_done <= '1';
                elsif (ar_hs = '1' and raddr = ADDR_AP_CTRL) then
                    int_task_ap_done <= '0'; -- clear on read
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ap_idle <= '0';
            elsif (ACLK_EN = '1') then
                if (true) then
                    int_ap_idle <= ap_idle;
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ap_ready <= '0';
            elsif (ACLK_EN = '1') then
                if (task_ap_ready = '1') then
                    int_ap_ready <= '1';
                elsif (ar_hs = '1' and raddr = ADDR_AP_CTRL) then
                    int_ap_ready <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_auto_restart <= '0';
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_AP_CTRL and WSTRB(0) = '1') then
                    int_auto_restart <= WDATA(7);
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                auto_restart_status <= '0';
            elsif (ACLK_EN = '1') then
                if (int_auto_restart = '1') then
                    auto_restart_status <= '1';
                elsif (ap_idle = '1') then
                    auto_restart_status <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_gie <= '0';
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_GIE and WSTRB(0) = '1') then
                    int_gie <= WDATA(0);
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ier <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_IER and WSTRB(0) = '1') then
                    int_ier <= UNSIGNED(WDATA(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_isr(0) <= '0';
            elsif (ACLK_EN = '1') then
                if (int_ier(0) = '1' and ap_done = '1') then
                    int_isr(0) <= '1';
                elsif (ar_hs = '1' and raddr = ADDR_ISR) then
                    int_isr(0) <= '0'; -- clear on read
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_isr(1) <= '0';
            elsif (ACLK_EN = '1') then
                if (int_ier(1) = '1' and ap_ready = '1') then
                    int_isr(1) <= '1';
                elsif (ar_hs = '1' and raddr = ADDR_ISR) then
                    int_isr(1) <= '0'; -- clear on read
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_BAYER_DATA_0) then
                    int_bayer(1 downto 0) <= (UNSIGNED(WDATA(1 downto 0)) and wmask(1 downto 0)) or ((not wmask(1 downto 0)) and int_bayer(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_WIDTH_DATA_0) then
                    int_width(13 downto 0) <= (UNSIGNED(WDATA(13 downto 0)) and wmask(13 downto 0)) or ((not wmask(13 downto 0)) and int_width(13 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_HEIGHT_DATA_0) then
                    int_height(13 downto 0) <= (UNSIGNED(WDATA(13 downto 0)) and wmask(13 downto 0)) or ((not wmask(13 downto 0)) and int_height(13 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_ENABLE_DATA_0) then
                    int_enable(31 downto 0) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_enable(31 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_DPC_THRESHOLD_DATA_0) then
                    int_dpc_threshold(11 downto 0) <= (UNSIGNED(WDATA(11 downto 0)) and wmask(11 downto 0)) or ((not wmask(11 downto 0)) and int_dpc_threshold(11 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_DGAIN_GAIN_DATA_0) then
                    int_dgain_gain(11 downto 0) <= (UNSIGNED(WDATA(11 downto 0)) and wmask(11 downto 0)) or ((not wmask(11 downto 0)) and int_dgain_gain(11 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_LSC_GRID_WIDTH_DATA_0) then
                    int_lsc_grid_width(13 downto 0) <= (UNSIGNED(WDATA(13 downto 0)) and wmask(13 downto 0)) or ((not wmask(13 downto 0)) and int_lsc_grid_width(13 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_LSC_GRID_HEIGHT_DATA_0) then
                    int_lsc_grid_height(13 downto 0) <= (UNSIGNED(WDATA(13 downto 0)) and wmask(13 downto 0)) or ((not wmask(13 downto 0)) and int_lsc_grid_height(13 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_LSC_GRID_WIDTH_MUL_DATA_0) then
                    int_lsc_grid_width_mul(15 downto 0) <= (UNSIGNED(WDATA(15 downto 0)) and wmask(15 downto 0)) or ((not wmask(15 downto 0)) and int_lsc_grid_width_mul(15 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_LSC_GRID_WIDTH_RSHIFT_DATA_0) then
                    int_lsc_grid_width_rshift(3 downto 0) <= (UNSIGNED(WDATA(3 downto 0)) and wmask(3 downto 0)) or ((not wmask(3 downto 0)) and int_lsc_grid_width_rshift(3 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_LSC_GRID_HEIGHT_MUL_DATA_0) then
                    int_lsc_grid_height_mul(15 downto 0) <= (UNSIGNED(WDATA(15 downto 0)) and wmask(15 downto 0)) or ((not wmask(15 downto 0)) and int_lsc_grid_height_mul(15 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_LSC_GRID_HEIGHT_RSHIFT_DATA_0) then
                    int_lsc_grid_height_rshift(3 downto 0) <= (UNSIGNED(WDATA(3 downto 0)) and wmask(3 downto 0)) or ((not wmask(3 downto 0)) and int_lsc_grid_height_rshift(3 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_YNR_CNR_LEVEL_DATA_0) then
                    int_ynr_cnr_level(3 downto 0) <= (UNSIGNED(WDATA(3 downto 0)) and wmask(3 downto 0)) or ((not wmask(3 downto 0)) and int_ynr_cnr_level(3 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_EE_STRENGTH_DATA_0) then
                    int_ee_strength(7 downto 0) <= (UNSIGNED(WDATA(7 downto 0)) and wmask(7 downto 0)) or ((not wmask(7 downto 0)) and int_ee_strength(7 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_VIP_ENABLE_DATA_0) then
                    int_vip_enable(31 downto 0) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_vip_enable(31 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_DSCALE_H_DATA_0) then
                    int_dscale_h(1 downto 0) <= (UNSIGNED(WDATA(1 downto 0)) and wmask(1 downto 0)) or ((not wmask(1 downto 0)) and int_dscale_h(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_DSCALE_V_DATA_0) then
                    int_dscale_v(1 downto 0) <= (UNSIGNED(WDATA(1 downto 0)) and wmask(1 downto 0)) or ((not wmask(1 downto 0)) and int_dscale_v(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_OSD_COLOR_FG_DATA_0) then
                    int_osd_color_fg(23 downto 0) <= (UNSIGNED(WDATA(23 downto 0)) and wmask(23 downto 0)) or ((not wmask(23 downto 0)) and int_osd_color_fg(23 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_OSD_COLOR_BG_DATA_0) then
                    int_osd_color_bg(23 downto 0) <= (UNSIGNED(WDATA(23 downto 0)) and wmask(23 downto 0)) or ((not wmask(23 downto 0)) and int_osd_color_bg(23 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_OSD_BLEND_DATA_0) then
                    int_osd_blend(7 downto 0) <= (UNSIGNED(WDATA(7 downto 0)) and wmask(7 downto 0)) or ((not wmask(7 downto 0)) and int_osd_blend(7 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_YUV444TO422_MODE_DATA_0) then
                    int_yuv444to422_mode(1 downto 0) <= (UNSIGNED(WDATA(1 downto 0)) and wmask(1 downto 0)) or ((not wmask(1 downto 0)) and int_yuv444to422_mode(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_VIP_ENABLE_1_DATA_0) then
                    int_vip_enable_1(31 downto 0) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_vip_enable_1(31 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_DSCALE_H_1_DATA_0) then
                    int_dscale_h_1(1 downto 0) <= (UNSIGNED(WDATA(1 downto 0)) and wmask(1 downto 0)) or ((not wmask(1 downto 0)) and int_dscale_h_1(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_DSCALE_V_1_DATA_0) then
                    int_dscale_v_1(1 downto 0) <= (UNSIGNED(WDATA(1 downto 0)) and wmask(1 downto 0)) or ((not wmask(1 downto 0)) and int_dscale_v_1(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_OSD_COLOR_FG_1_DATA_0) then
                    int_osd_color_fg_1(23 downto 0) <= (UNSIGNED(WDATA(23 downto 0)) and wmask(23 downto 0)) or ((not wmask(23 downto 0)) and int_osd_color_fg_1(23 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_OSD_COLOR_BG_1_DATA_0) then
                    int_osd_color_bg_1(23 downto 0) <= (UNSIGNED(WDATA(23 downto 0)) and wmask(23 downto 0)) or ((not wmask(23 downto 0)) and int_osd_color_bg_1(23 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_OSD_BLEND_1_DATA_0) then
                    int_osd_blend_1(7 downto 0) <= (UNSIGNED(WDATA(7 downto 0)) and wmask(7 downto 0)) or ((not wmask(7 downto 0)) and int_osd_blend_1(7 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_YUV444TO422_MODE_1_DATA_0) then
                    int_yuv444to422_mode_1(1 downto 0) <= (UNSIGNED(WDATA(1 downto 0)) and wmask(1 downto 0)) or ((not wmask(1 downto 0)) and int_yuv444to422_mode_1(1 downto 0));
                end if;
            end if;
        end if;
    end process;


-- ----------------------- Memory logic ------------------
    -- blc_black_val
    int_blc_black_val_address0 <= SHIFT_RIGHT(UNSIGNED(blc_black_val_address0), 1)(0 downto 0);
    int_blc_black_val_ce0 <= blc_black_val_ce0;
    blc_black_val_q0     <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_blc_black_val_q0, TO_INTEGER(int_blc_black_val_shift0) * 16)(11 downto 0));
    int_blc_black_val_address1 <= raddr(2 downto 2) when ar_hs = '1' else waddr(2 downto 2);
    int_blc_black_val_ce1 <= '1' when ar_hs = '1' or (int_blc_black_val_write = '1' and WVALID  = '1') else '0';
    int_blc_black_val_we1 <= '1' when int_blc_black_val_write = '1' and w_hs = '1' else '0';
    int_blc_black_val_be1 <= UNSIGNED(WSTRB) when int_blc_black_val_we1 = '1' else (others=>'0');
    int_blc_black_val_d1 <= UNSIGNED(WDATA);
    -- blc_mul_coeff
    int_blc_mul_coeff_address0 <= SHIFT_RIGHT(UNSIGNED(blc_mul_coeff_address0), 1)(0 downto 0);
    int_blc_mul_coeff_ce0 <= blc_mul_coeff_ce0;
    blc_mul_coeff_q0     <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_blc_mul_coeff_q0, TO_INTEGER(int_blc_mul_coeff_shift0) * 16)(11 downto 0));
    int_blc_mul_coeff_address1 <= raddr(2 downto 2) when ar_hs = '1' else waddr(2 downto 2);
    int_blc_mul_coeff_ce1 <= '1' when ar_hs = '1' or (int_blc_mul_coeff_write = '1' and WVALID  = '1') else '0';
    int_blc_mul_coeff_we1 <= '1' when int_blc_mul_coeff_write = '1' and w_hs = '1' else '0';
    int_blc_mul_coeff_be1 <= UNSIGNED(WSTRB) when int_blc_mul_coeff_we1 = '1' else (others=>'0');
    int_blc_mul_coeff_d1 <= UNSIGNED(WDATA);
    -- bnr_space_kernel_2
    int_bnr_space_kernel_2_address0 <= SHIFT_RIGHT(UNSIGNED(bnr_space_kernel_2_address0), 2)(0 downto 0);
    int_bnr_space_kernel_2_ce0 <= bnr_space_kernel_2_ce0;
    bnr_space_kernel_2_q0 <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_bnr_space_kernel_2_q0, TO_INTEGER(int_bnr_space_kernel_2_shift0) * 8)(4 downto 0));
    int_bnr_space_kernel_2_address1 <= raddr(2 downto 2) when ar_hs = '1' else waddr(2 downto 2);
    int_bnr_space_kernel_2_ce1 <= '1' when ar_hs = '1' or (int_bnr_space_kernel_2_write = '1' and WVALID  = '1') else '0';
    int_bnr_space_kernel_2_we1 <= '1' when int_bnr_space_kernel_2_write = '1' and w_hs = '1' else '0';
    int_bnr_space_kernel_2_be1 <= UNSIGNED(WSTRB) when int_bnr_space_kernel_2_we1 = '1' else (others=>'0');
    int_bnr_space_kernel_2_d1 <= UNSIGNED(WDATA);
    -- bnr_space_kernel_1
    int_bnr_space_kernel_1_address0 <= SHIFT_RIGHT(UNSIGNED(bnr_space_kernel_1_address0), 2)(1 downto 0);
    int_bnr_space_kernel_1_ce0 <= bnr_space_kernel_1_ce0;
    bnr_space_kernel_1_q0 <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_bnr_space_kernel_1_q0, TO_INTEGER(int_bnr_space_kernel_1_shift0) * 8)(4 downto 0));
    int_bnr_space_kernel_1_address1 <= raddr(3 downto 2) when ar_hs = '1' else waddr(3 downto 2);
    int_bnr_space_kernel_1_ce1 <= '1' when ar_hs = '1' or (int_bnr_space_kernel_1_write = '1' and WVALID  = '1') else '0';
    int_bnr_space_kernel_1_we1 <= '1' when int_bnr_space_kernel_1_write = '1' and w_hs = '1' else '0';
    int_bnr_space_kernel_1_be1 <= UNSIGNED(WSTRB) when int_bnr_space_kernel_1_we1 = '1' else (others=>'0');
    int_bnr_space_kernel_1_d1 <= UNSIGNED(WDATA);
    -- bnr_color_curve_x
    int_bnr_color_curve_x_address0 <= SHIFT_RIGHT(UNSIGNED(bnr_color_curve_x_address0), 1)(2 downto 0);
    int_bnr_color_curve_x_ce0 <= bnr_color_curve_x_ce0;
    bnr_color_curve_x_q0 <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_bnr_color_curve_x_q0, TO_INTEGER(int_bnr_color_curve_x_shift0) * 16)(11 downto 0));
    int_bnr_color_curve_x_address1 <= raddr(4 downto 2) when ar_hs = '1' else waddr(4 downto 2);
    int_bnr_color_curve_x_ce1 <= '1' when ar_hs = '1' or (int_bnr_color_curve_x_write = '1' and WVALID  = '1') else '0';
    int_bnr_color_curve_x_we1 <= '1' when int_bnr_color_curve_x_write = '1' and w_hs = '1' else '0';
    int_bnr_color_curve_x_be1 <= UNSIGNED(WSTRB) when int_bnr_color_curve_x_we1 = '1' else (others=>'0');
    int_bnr_color_curve_x_d1 <= UNSIGNED(WDATA);
    -- bnr_color_curve_y
    int_bnr_color_curve_y_address0 <= SHIFT_RIGHT(UNSIGNED(bnr_color_curve_y_address0), 2)(1 downto 0);
    int_bnr_color_curve_y_ce0 <= bnr_color_curve_y_ce0;
    bnr_color_curve_y_q0 <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_bnr_color_curve_y_q0, TO_INTEGER(int_bnr_color_curve_y_shift0) * 8)(4 downto 0));
    int_bnr_color_curve_y_address1 <= raddr(3 downto 2) when ar_hs = '1' else waddr(3 downto 2);
    int_bnr_color_curve_y_ce1 <= '1' when ar_hs = '1' or (int_bnr_color_curve_y_write = '1' and WVALID  = '1') else '0';
    int_bnr_color_curve_y_we1 <= '1' when int_bnr_color_curve_y_write = '1' and w_hs = '1' else '0';
    int_bnr_color_curve_y_be1 <= UNSIGNED(WSTRB) when int_bnr_color_curve_y_we1 = '1' else (others=>'0');
    int_bnr_color_curve_y_d1 <= UNSIGNED(WDATA);
    -- stat_ae_rect
    int_stat_ae_rect_address0 <= SHIFT_RIGHT(UNSIGNED(stat_ae_rect_address0), 1)(0 downto 0);
    int_stat_ae_rect_ce0 <= stat_ae_rect_ce0;
    stat_ae_rect_q0      <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_stat_ae_rect_q0, TO_INTEGER(int_stat_ae_rect_shift0) * 16)(13 downto 0));
    int_stat_ae_rect_address1 <= raddr(2 downto 2) when ar_hs = '1' else waddr(2 downto 2);
    int_stat_ae_rect_ce1 <= '1' when ar_hs = '1' or (int_stat_ae_rect_write = '1' and WVALID  = '1') else '0';
    int_stat_ae_rect_we1 <= '1' when int_stat_ae_rect_write = '1' and w_hs = '1' else '0';
    int_stat_ae_rect_be1 <= UNSIGNED(WSTRB) when int_stat_ae_rect_we1 = '1' else (others=>'0');
    int_stat_ae_rect_d1  <= UNSIGNED(WDATA);
    -- stat_awb_rect
    int_stat_awb_rect_address0 <= SHIFT_RIGHT(UNSIGNED(stat_awb_rect_address0), 1)(0 downto 0);
    int_stat_awb_rect_ce0 <= stat_awb_rect_ce0;
    stat_awb_rect_q0     <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_stat_awb_rect_q0, TO_INTEGER(int_stat_awb_rect_shift0) * 16)(13 downto 0));
    int_stat_awb_rect_address1 <= raddr(2 downto 2) when ar_hs = '1' else waddr(2 downto 2);
    int_stat_awb_rect_ce1 <= '1' when ar_hs = '1' or (int_stat_awb_rect_write = '1' and WVALID  = '1') else '0';
    int_stat_awb_rect_we1 <= '1' when int_stat_awb_rect_write = '1' and w_hs = '1' else '0';
    int_stat_awb_rect_be1 <= UNSIGNED(WSTRB) when int_stat_awb_rect_we1 = '1' else (others=>'0');
    int_stat_awb_rect_d1 <= UNSIGNED(WDATA);
    -- stat_awb_min_val
    int_stat_awb_min_val_address0 <= SHIFT_RIGHT(UNSIGNED(stat_awb_min_val_address0), 1)(0 downto 0);
    int_stat_awb_min_val_ce0 <= stat_awb_min_val_ce0;
    stat_awb_min_val_q0  <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_stat_awb_min_val_q0, TO_INTEGER(int_stat_awb_min_val_shift0) * 16)(11 downto 0));
    int_stat_awb_min_val_address1 <= raddr(2 downto 2) when ar_hs = '1' else waddr(2 downto 2);
    int_stat_awb_min_val_ce1 <= '1' when ar_hs = '1' or (int_stat_awb_min_val_write = '1' and WVALID  = '1') else '0';
    int_stat_awb_min_val_we1 <= '1' when int_stat_awb_min_val_write = '1' and w_hs = '1' else '0';
    int_stat_awb_min_val_be1 <= UNSIGNED(WSTRB) when int_stat_awb_min_val_we1 = '1' else (others=>'0');
    int_stat_awb_min_val_d1 <= UNSIGNED(WDATA);
    -- stat_ae_out_cnt
    int_stat_ae_out_cnt_address0 <= UNSIGNED(stat_ae_out_cnt_address0);
    int_stat_ae_out_cnt_ce0 <= stat_ae_out_cnt_ce0;
    int_stat_ae_out_cnt_be0 <= (others => stat_ae_out_cnt_we0);
    int_stat_ae_out_cnt_d0 <= RESIZE(UNSIGNED(stat_ae_out_cnt_d0), 40);
    int_stat_ae_out_cnt_address1 <= raddr(4 downto 3) when ar_hs = '1' else waddr(4 downto 3);
    int_stat_ae_out_cnt_ce1 <= '1' when ar_hs = '1' or (int_stat_ae_out_cnt_write = '1' and WVALID  = '1') else '0';
    -- stat_ae_out_sum
    int_stat_ae_out_sum_address0 <= UNSIGNED(stat_ae_out_sum_address0);
    int_stat_ae_out_sum_ce0 <= stat_ae_out_sum_ce0;
    int_stat_ae_out_sum_be0 <= (others => stat_ae_out_sum_we0);
    int_stat_ae_out_sum_d0 <= RESIZE(UNSIGNED(stat_ae_out_sum_d0), 40);
    int_stat_ae_out_sum_address1 <= raddr(4 downto 3) when ar_hs = '1' else waddr(4 downto 3);
    int_stat_ae_out_sum_ce1 <= '1' when ar_hs = '1' or (int_stat_ae_out_sum_write = '1' and WVALID  = '1') else '0';
    -- stat_awb_max_val
    int_stat_awb_max_val_address0 <= SHIFT_RIGHT(UNSIGNED(stat_awb_max_val_address0), 1)(0 downto 0);
    int_stat_awb_max_val_ce0 <= stat_awb_max_val_ce0;
    stat_awb_max_val_q0  <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_stat_awb_max_val_q0, TO_INTEGER(int_stat_awb_max_val_shift0) * 16)(11 downto 0));
    int_stat_awb_max_val_address1 <= raddr(2 downto 2) when ar_hs = '1' else waddr(2 downto 2);
    int_stat_awb_max_val_ce1 <= '1' when ar_hs = '1' or (int_stat_awb_max_val_write = '1' and WVALID  = '1') else '0';
    int_stat_awb_max_val_we1 <= '1' when int_stat_awb_max_val_write = '1' and w_hs = '1' else '0';
    int_stat_awb_max_val_be1 <= UNSIGNED(WSTRB) when int_stat_awb_max_val_we1 = '1' else (others=>'0');
    int_stat_awb_max_val_d1 <= UNSIGNED(WDATA);
    -- wb_gain
    int_wb_gain_address0 <= SHIFT_RIGHT(UNSIGNED(wb_gain_address0), 1)(0 downto 0);
    int_wb_gain_ce0      <= wb_gain_ce0;
    wb_gain_q0           <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_wb_gain_q0, TO_INTEGER(int_wb_gain_shift0) * 16)(11 downto 0));
    int_wb_gain_address1 <= raddr(2 downto 2) when ar_hs = '1' else waddr(2 downto 2);
    int_wb_gain_ce1      <= '1' when ar_hs = '1' or (int_wb_gain_write = '1' and WVALID  = '1') else '0';
    int_wb_gain_we1      <= '1' when int_wb_gain_write = '1' and w_hs = '1' else '0';
    int_wb_gain_be1      <= UNSIGNED(WSTRB) when int_wb_gain_we1 = '1' else (others=>'0');
    int_wb_gain_d1       <= UNSIGNED(WDATA);
    -- ccm_offset
    int_ccm_offset_address0 <= SHIFT_RIGHT(UNSIGNED(ccm_offset_address0), 1)(0 downto 0);
    int_ccm_offset_ce0   <= ccm_offset_ce0;
    ccm_offset_q0        <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_ccm_offset_q0, TO_INTEGER(int_ccm_offset_shift0) * 16)(11 downto 0));
    int_ccm_offset_address1 <= raddr(2 downto 2) when ar_hs = '1' else waddr(2 downto 2);
    int_ccm_offset_ce1   <= '1' when ar_hs = '1' or (int_ccm_offset_write = '1' and WVALID  = '1') else '0';
    int_ccm_offset_we1   <= '1' when int_ccm_offset_write = '1' and w_hs = '1' else '0';
    int_ccm_offset_be1   <= UNSIGNED(WSTRB) when int_ccm_offset_we1 = '1' else (others=>'0');
    int_ccm_offset_d1    <= UNSIGNED(WDATA);
    -- stat_awb_out_cnt
    int_stat_awb_out_cnt_address0 <= UNSIGNED(stat_awb_out_cnt_address0);
    int_stat_awb_out_cnt_ce0 <= stat_awb_out_cnt_ce0;
    int_stat_awb_out_cnt_be0 <= (others => stat_awb_out_cnt_we0);
    int_stat_awb_out_cnt_d0 <= RESIZE(UNSIGNED(stat_awb_out_cnt_d0), 40);
    int_stat_awb_out_cnt_address1 <= raddr(4 downto 3) when ar_hs = '1' else waddr(4 downto 3);
    int_stat_awb_out_cnt_ce1 <= '1' when ar_hs = '1' or (int_stat_awb_out_cnt_write = '1' and WVALID  = '1') else '0';
    -- stat_awb_out_sum
    int_stat_awb_out_sum_address0 <= UNSIGNED(stat_awb_out_sum_address0);
    int_stat_awb_out_sum_ce0 <= stat_awb_out_sum_ce0;
    int_stat_awb_out_sum_be0 <= (others => stat_awb_out_sum_we0);
    int_stat_awb_out_sum_d0 <= RESIZE(UNSIGNED(stat_awb_out_sum_d0), 40);
    int_stat_awb_out_sum_address1 <= raddr(4 downto 3) when ar_hs = '1' else waddr(4 downto 3);
    int_stat_awb_out_sum_ce1 <= '1' when ar_hs = '1' or (int_stat_awb_out_sum_write = '1' and WVALID  = '1') else '0';
    -- ccm_matrix
    int_ccm_matrix_address0 <= SHIFT_RIGHT(UNSIGNED(ccm_matrix_address0), 1)(2 downto 0);
    int_ccm_matrix_ce0   <= ccm_matrix_ce0;
    ccm_matrix_q0        <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_ccm_matrix_q0, TO_INTEGER(int_ccm_matrix_shift0) * 16)(11 downto 0));
    int_ccm_matrix_address1 <= raddr(4 downto 2) when ar_hs = '1' else waddr(4 downto 2);
    int_ccm_matrix_ce1   <= '1' when ar_hs = '1' or (int_ccm_matrix_write = '1' and WVALID  = '1') else '0';
    int_ccm_matrix_we1   <= '1' when int_ccm_matrix_write = '1' and w_hs = '1' else '0';
    int_ccm_matrix_be1   <= UNSIGNED(WSTRB) when int_ccm_matrix_we1 = '1' else (others=>'0');
    int_ccm_matrix_d1    <= UNSIGNED(WDATA);
    -- ynr_color_curve_x
    int_ynr_color_curve_x_address0 <= SHIFT_RIGHT(UNSIGNED(ynr_color_curve_x_address0), 2)(1 downto 0);
    int_ynr_color_curve_x_ce0 <= ynr_color_curve_x_ce0;
    ynr_color_curve_x_q0 <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_ynr_color_curve_x_q0, TO_INTEGER(int_ynr_color_curve_x_shift0) * 8)(7 downto 0));
    int_ynr_color_curve_x_address1 <= raddr(3 downto 2) when ar_hs = '1' else waddr(3 downto 2);
    int_ynr_color_curve_x_ce1 <= '1' when ar_hs = '1' or (int_ynr_color_curve_x_write = '1' and WVALID  = '1') else '0';
    int_ynr_color_curve_x_we1 <= '1' when int_ynr_color_curve_x_write = '1' and w_hs = '1' else '0';
    int_ynr_color_curve_x_be1 <= UNSIGNED(WSTRB) when int_ynr_color_curve_x_we1 = '1' else (others=>'0');
    int_ynr_color_curve_x_d1 <= UNSIGNED(WDATA);
    -- ynr_color_curve_y
    int_ynr_color_curve_y_address0 <= SHIFT_RIGHT(UNSIGNED(ynr_color_curve_y_address0), 2)(1 downto 0);
    int_ynr_color_curve_y_ce0 <= ynr_color_curve_y_ce0;
    ynr_color_curve_y_q0 <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_ynr_color_curve_y_q0, TO_INTEGER(int_ynr_color_curve_y_shift0) * 8)(4 downto 0));
    int_ynr_color_curve_y_address1 <= raddr(3 downto 2) when ar_hs = '1' else waddr(3 downto 2);
    int_ynr_color_curve_y_ce1 <= '1' when ar_hs = '1' or (int_ynr_color_curve_y_write = '1' and WVALID  = '1') else '0';
    int_ynr_color_curve_y_we1 <= '1' when int_ynr_color_curve_y_write = '1' and w_hs = '1' else '0';
    int_ynr_color_curve_y_be1 <= UNSIGNED(WSTRB) when int_ynr_color_curve_y_we1 = '1' else (others=>'0');
    int_ynr_color_curve_y_d1 <= UNSIGNED(WDATA);
    -- ynr_space_kernel
    int_ynr_space_kernel_address0 <= SHIFT_RIGHT(UNSIGNED(ynr_space_kernel_address0), 2)(3 downto 0);
    int_ynr_space_kernel_ce0 <= ynr_space_kernel_ce0;
    ynr_space_kernel_q0  <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_ynr_space_kernel_q0, TO_INTEGER(int_ynr_space_kernel_shift0) * 8)(4 downto 0));
    int_ynr_space_kernel_address1 <= raddr(5 downto 2) when ar_hs = '1' else waddr(5 downto 2);
    int_ynr_space_kernel_ce1 <= '1' when ar_hs = '1' or (int_ynr_space_kernel_write = '1' and WVALID  = '1') else '0';
    int_ynr_space_kernel_we1 <= '1' when int_ynr_space_kernel_write = '1' and w_hs = '1' else '0';
    int_ynr_space_kernel_be1 <= UNSIGNED(WSTRB) when int_ynr_space_kernel_we1 = '1' else (others=>'0');
    int_ynr_space_kernel_d1 <= UNSIGNED(WDATA);
    -- crop_rect
    int_crop_rect_address0 <= SHIFT_RIGHT(UNSIGNED(crop_rect_address0), 1)(0 downto 0);
    int_crop_rect_ce0    <= crop_rect_ce0;
    crop_rect_q0         <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_crop_rect_q0, TO_INTEGER(int_crop_rect_shift0) * 16)(13 downto 0));
    int_crop_rect_address1 <= raddr(2 downto 2) when ar_hs = '1' else waddr(2 downto 2);
    int_crop_rect_ce1    <= '1' when ar_hs = '1' or (int_crop_rect_write = '1' and WVALID  = '1') else '0';
    int_crop_rect_we1    <= '1' when int_crop_rect_write = '1' and w_hs = '1' else '0';
    int_crop_rect_be1    <= UNSIGNED(WSTRB) when int_crop_rect_we1 = '1' else (others=>'0');
    int_crop_rect_d1     <= UNSIGNED(WDATA);
    -- osd_rect
    int_osd_rect_address0 <= SHIFT_RIGHT(UNSIGNED(osd_rect_address0), 1)(0 downto 0);
    int_osd_rect_ce0     <= osd_rect_ce0;
    osd_rect_q0          <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_osd_rect_q0, TO_INTEGER(int_osd_rect_shift0) * 16)(13 downto 0));
    int_osd_rect_address1 <= raddr(2 downto 2) when ar_hs = '1' else waddr(2 downto 2);
    int_osd_rect_ce1     <= '1' when ar_hs = '1' or (int_osd_rect_write = '1' and WVALID  = '1') else '0';
    int_osd_rect_we1     <= '1' when int_osd_rect_write = '1' and w_hs = '1' else '0';
    int_osd_rect_be1     <= UNSIGNED(WSTRB) when int_osd_rect_we1 = '1' else (others=>'0');
    int_osd_rect_d1      <= UNSIGNED(WDATA);
    -- crop_rect_1
    int_crop_rect_1_address0 <= SHIFT_RIGHT(UNSIGNED(crop_rect_1_address0), 1)(0 downto 0);
    int_crop_rect_1_ce0  <= crop_rect_1_ce0;
    crop_rect_1_q0       <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_crop_rect_1_q0, TO_INTEGER(int_crop_rect_1_shift0) * 16)(13 downto 0));
    int_crop_rect_1_address1 <= raddr(2 downto 2) when ar_hs = '1' else waddr(2 downto 2);
    int_crop_rect_1_ce1  <= '1' when ar_hs = '1' or (int_crop_rect_1_write = '1' and WVALID  = '1') else '0';
    int_crop_rect_1_we1  <= '1' when int_crop_rect_1_write = '1' and w_hs = '1' else '0';
    int_crop_rect_1_be1  <= UNSIGNED(WSTRB) when int_crop_rect_1_we1 = '1' else (others=>'0');
    int_crop_rect_1_d1   <= UNSIGNED(WDATA);
    -- osd_rect_1
    int_osd_rect_1_address0 <= SHIFT_RIGHT(UNSIGNED(osd_rect_1_address0), 1)(0 downto 0);
    int_osd_rect_1_ce0   <= osd_rect_1_ce0;
    osd_rect_1_q0        <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_osd_rect_1_q0, TO_INTEGER(int_osd_rect_1_shift0) * 16)(13 downto 0));
    int_osd_rect_1_address1 <= raddr(2 downto 2) when ar_hs = '1' else waddr(2 downto 2);
    int_osd_rect_1_ce1   <= '1' when ar_hs = '1' or (int_osd_rect_1_write = '1' and WVALID  = '1') else '0';
    int_osd_rect_1_we1   <= '1' when int_osd_rect_1_write = '1' and w_hs = '1' else '0';
    int_osd_rect_1_be1   <= UNSIGNED(WSTRB) when int_osd_rect_1_we1 = '1' else (others=>'0');
    int_osd_rect_1_d1    <= UNSIGNED(WDATA);
    -- gamma_lut_table
    int_gamma_lut_table_address0 <= SHIFT_RIGHT(UNSIGNED(gamma_lut_table_address0), 2)(7 downto 0);
    int_gamma_lut_table_ce0 <= gamma_lut_table_ce0;
    gamma_lut_table_q0   <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_gamma_lut_table_q0, TO_INTEGER(int_gamma_lut_table_shift0) * 8)(7 downto 0));
    int_gamma_lut_table_address1 <= raddr(9 downto 2) when ar_hs = '1' else waddr(9 downto 2);
    int_gamma_lut_table_ce1 <= '1' when ar_hs = '1' or (int_gamma_lut_table_write = '1' and WVALID  = '1') else '0';
    int_gamma_lut_table_we1 <= '1' when int_gamma_lut_table_write = '1' and w_hs = '1' else '0';
    int_gamma_lut_table_be1 <= UNSIGNED(WSTRB) when int_gamma_lut_table_we1 = '1' else (others=>'0');
    int_gamma_lut_table_d1 <= UNSIGNED(WDATA);
    -- lsc_grid_gain_table
    int_lsc_grid_gain_table_address0 <= SHIFT_RIGHT(UNSIGNED(lsc_grid_gain_table_address0), 1)(8 downto 0);
    int_lsc_grid_gain_table_ce0 <= lsc_grid_gain_table_ce0;
    lsc_grid_gain_table_q0 <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_lsc_grid_gain_table_q0, TO_INTEGER(int_lsc_grid_gain_table_shift0) * 16)(11 downto 0));
    int_lsc_grid_gain_table_address1 <= raddr(10 downto 2) when ar_hs = '1' else waddr(10 downto 2);
    int_lsc_grid_gain_table_ce1 <= '1' when ar_hs = '1' or (int_lsc_grid_gain_table_write = '1' and WVALID  = '1') else '0';
    int_lsc_grid_gain_table_we1 <= '1' when int_lsc_grid_gain_table_write = '1' and w_hs = '1' else '0';
    int_lsc_grid_gain_table_be1 <= UNSIGNED(WSTRB) when int_lsc_grid_gain_table_we1 = '1' else (others=>'0');
    int_lsc_grid_gain_table_d1 <= UNSIGNED(WDATA);
    -- osd_ram
    int_osd_ram_address0 <= SHIFT_RIGHT(UNSIGNED(osd_ram_address0), 2)(8 downto 0);
    int_osd_ram_ce0      <= osd_ram_ce0;
    osd_ram_q0           <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_osd_ram_q0, TO_INTEGER(int_osd_ram_shift0) * 8)(7 downto 0));
    int_osd_ram_address1 <= raddr(10 downto 2) when ar_hs = '1' else waddr(10 downto 2);
    int_osd_ram_ce1      <= '1' when ar_hs = '1' or (int_osd_ram_write = '1' and WVALID  = '1') else '0';
    int_osd_ram_we1      <= '1' when int_osd_ram_write = '1' and w_hs = '1' else '0';
    int_osd_ram_be1      <= UNSIGNED(WSTRB) when int_osd_ram_we1 = '1' else (others=>'0');
    int_osd_ram_d1       <= UNSIGNED(WDATA);
    -- osd_ram_1
    int_osd_ram_1_address0 <= SHIFT_RIGHT(UNSIGNED(osd_ram_1_address0), 2)(8 downto 0);
    int_osd_ram_1_ce0    <= osd_ram_1_ce0;
    osd_ram_1_q0         <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_osd_ram_1_q0, TO_INTEGER(int_osd_ram_1_shift0) * 8)(7 downto 0));
    int_osd_ram_1_address1 <= raddr(10 downto 2) when ar_hs = '1' else waddr(10 downto 2);
    int_osd_ram_1_ce1    <= '1' when ar_hs = '1' or (int_osd_ram_1_write = '1' and WVALID  = '1') else '0';
    int_osd_ram_1_we1    <= '1' when int_osd_ram_1_write = '1' and w_hs = '1' else '0';
    int_osd_ram_1_be1    <= UNSIGNED(WSTRB) when int_osd_ram_1_we1 = '1' else (others=>'0');
    int_osd_ram_1_d1     <= UNSIGNED(WDATA);
    -- stat_ae_out_hist
    int_stat_ae_out_hist_address0 <= UNSIGNED(stat_ae_out_hist_address0);
    int_stat_ae_out_hist_ce0 <= stat_ae_out_hist_ce0;
    int_stat_ae_out_hist_be0 <= (others => stat_ae_out_hist_we0);
    int_stat_ae_out_hist_d0 <= RESIZE(UNSIGNED(stat_ae_out_hist_d0), 40);
    int_stat_ae_out_hist_address1 <= raddr(12 downto 3) when ar_hs = '1' else waddr(12 downto 3);
    int_stat_ae_out_hist_ce1 <= '1' when ar_hs = '1' or (int_stat_ae_out_hist_write = '1' and WVALID  = '1') else '0';

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_blc_black_val_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_BLC_BLACK_VAL_BASE and raddr <= ADDR_BLC_BLACK_VAL_HIGH) then
                    int_blc_black_val_read <= '1';
                else
                    int_blc_black_val_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_blc_black_val_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_BLC_BLACK_VAL_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_BLC_BLACK_VAL_HIGH) then
                    int_blc_black_val_write <= '1';
                elsif (w_hs = '1') then
                    int_blc_black_val_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_blc_black_val_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (blc_black_val_ce0 = '1') then
                    int_blc_black_val_shift0 <= UNSIGNED(blc_black_val_address0(0 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_blc_mul_coeff_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_BLC_MUL_COEFF_BASE and raddr <= ADDR_BLC_MUL_COEFF_HIGH) then
                    int_blc_mul_coeff_read <= '1';
                else
                    int_blc_mul_coeff_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_blc_mul_coeff_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_BLC_MUL_COEFF_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_BLC_MUL_COEFF_HIGH) then
                    int_blc_mul_coeff_write <= '1';
                elsif (w_hs = '1') then
                    int_blc_mul_coeff_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_blc_mul_coeff_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (blc_mul_coeff_ce0 = '1') then
                    int_blc_mul_coeff_shift0 <= UNSIGNED(blc_mul_coeff_address0(0 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_bnr_space_kernel_2_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_BNR_SPACE_KERNEL_2_BASE and raddr <= ADDR_BNR_SPACE_KERNEL_2_HIGH) then
                    int_bnr_space_kernel_2_read <= '1';
                else
                    int_bnr_space_kernel_2_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_bnr_space_kernel_2_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_BNR_SPACE_KERNEL_2_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_BNR_SPACE_KERNEL_2_HIGH) then
                    int_bnr_space_kernel_2_write <= '1';
                elsif (w_hs = '1') then
                    int_bnr_space_kernel_2_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_bnr_space_kernel_2_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (bnr_space_kernel_2_ce0 = '1') then
                    int_bnr_space_kernel_2_shift0 <= UNSIGNED(bnr_space_kernel_2_address0(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_bnr_space_kernel_1_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_BNR_SPACE_KERNEL_1_BASE and raddr <= ADDR_BNR_SPACE_KERNEL_1_HIGH) then
                    int_bnr_space_kernel_1_read <= '1';
                else
                    int_bnr_space_kernel_1_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_bnr_space_kernel_1_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_BNR_SPACE_KERNEL_1_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_BNR_SPACE_KERNEL_1_HIGH) then
                    int_bnr_space_kernel_1_write <= '1';
                elsif (w_hs = '1') then
                    int_bnr_space_kernel_1_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_bnr_space_kernel_1_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (bnr_space_kernel_1_ce0 = '1') then
                    int_bnr_space_kernel_1_shift0 <= UNSIGNED(bnr_space_kernel_1_address0(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_bnr_color_curve_x_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_BNR_COLOR_CURVE_X_BASE and raddr <= ADDR_BNR_COLOR_CURVE_X_HIGH) then
                    int_bnr_color_curve_x_read <= '1';
                else
                    int_bnr_color_curve_x_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_bnr_color_curve_x_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_BNR_COLOR_CURVE_X_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_BNR_COLOR_CURVE_X_HIGH) then
                    int_bnr_color_curve_x_write <= '1';
                elsif (w_hs = '1') then
                    int_bnr_color_curve_x_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_bnr_color_curve_x_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (bnr_color_curve_x_ce0 = '1') then
                    int_bnr_color_curve_x_shift0 <= UNSIGNED(bnr_color_curve_x_address0(0 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_bnr_color_curve_y_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_BNR_COLOR_CURVE_Y_BASE and raddr <= ADDR_BNR_COLOR_CURVE_Y_HIGH) then
                    int_bnr_color_curve_y_read <= '1';
                else
                    int_bnr_color_curve_y_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_bnr_color_curve_y_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_BNR_COLOR_CURVE_Y_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_BNR_COLOR_CURVE_Y_HIGH) then
                    int_bnr_color_curve_y_write <= '1';
                elsif (w_hs = '1') then
                    int_bnr_color_curve_y_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_bnr_color_curve_y_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (bnr_color_curve_y_ce0 = '1') then
                    int_bnr_color_curve_y_shift0 <= UNSIGNED(bnr_color_curve_y_address0(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_ae_rect_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_STAT_AE_RECT_BASE and raddr <= ADDR_STAT_AE_RECT_HIGH) then
                    int_stat_ae_rect_read <= '1';
                else
                    int_stat_ae_rect_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_ae_rect_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_STAT_AE_RECT_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_STAT_AE_RECT_HIGH) then
                    int_stat_ae_rect_write <= '1';
                elsif (w_hs = '1') then
                    int_stat_ae_rect_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_ae_rect_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (stat_ae_rect_ce0 = '1') then
                    int_stat_ae_rect_shift0 <= UNSIGNED(stat_ae_rect_address0(0 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_awb_rect_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_STAT_AWB_RECT_BASE and raddr <= ADDR_STAT_AWB_RECT_HIGH) then
                    int_stat_awb_rect_read <= '1';
                else
                    int_stat_awb_rect_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_awb_rect_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_STAT_AWB_RECT_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_STAT_AWB_RECT_HIGH) then
                    int_stat_awb_rect_write <= '1';
                elsif (w_hs = '1') then
                    int_stat_awb_rect_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_awb_rect_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (stat_awb_rect_ce0 = '1') then
                    int_stat_awb_rect_shift0 <= UNSIGNED(stat_awb_rect_address0(0 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_awb_min_val_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_STAT_AWB_MIN_VAL_BASE and raddr <= ADDR_STAT_AWB_MIN_VAL_HIGH) then
                    int_stat_awb_min_val_read <= '1';
                else
                    int_stat_awb_min_val_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_awb_min_val_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_STAT_AWB_MIN_VAL_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_STAT_AWB_MIN_VAL_HIGH) then
                    int_stat_awb_min_val_write <= '1';
                elsif (w_hs = '1') then
                    int_stat_awb_min_val_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_awb_min_val_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (stat_awb_min_val_ce0 = '1') then
                    int_stat_awb_min_val_shift0 <= UNSIGNED(stat_awb_min_val_address0(0 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_ae_out_cnt_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_STAT_AE_OUT_CNT_BASE and raddr <= ADDR_STAT_AE_OUT_CNT_HIGH) then
                    int_stat_ae_out_cnt_read <= '1';
                else
                    int_stat_ae_out_cnt_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_ae_out_cnt_shift1 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1') then
                    int_stat_ae_out_cnt_shift1 <= raddr(2 downto 2);
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_ae_out_sum_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_STAT_AE_OUT_SUM_BASE and raddr <= ADDR_STAT_AE_OUT_SUM_HIGH) then
                    int_stat_ae_out_sum_read <= '1';
                else
                    int_stat_ae_out_sum_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_ae_out_sum_shift1 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1') then
                    int_stat_ae_out_sum_shift1 <= raddr(2 downto 2);
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_awb_max_val_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_STAT_AWB_MAX_VAL_BASE and raddr <= ADDR_STAT_AWB_MAX_VAL_HIGH) then
                    int_stat_awb_max_val_read <= '1';
                else
                    int_stat_awb_max_val_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_awb_max_val_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_STAT_AWB_MAX_VAL_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_STAT_AWB_MAX_VAL_HIGH) then
                    int_stat_awb_max_val_write <= '1';
                elsif (w_hs = '1') then
                    int_stat_awb_max_val_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_awb_max_val_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (stat_awb_max_val_ce0 = '1') then
                    int_stat_awb_max_val_shift0 <= UNSIGNED(stat_awb_max_val_address0(0 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_wb_gain_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_WB_GAIN_BASE and raddr <= ADDR_WB_GAIN_HIGH) then
                    int_wb_gain_read <= '1';
                else
                    int_wb_gain_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_wb_gain_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_WB_GAIN_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_WB_GAIN_HIGH) then
                    int_wb_gain_write <= '1';
                elsif (w_hs = '1') then
                    int_wb_gain_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_wb_gain_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (wb_gain_ce0 = '1') then
                    int_wb_gain_shift0 <= UNSIGNED(wb_gain_address0(0 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ccm_offset_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_CCM_OFFSET_BASE and raddr <= ADDR_CCM_OFFSET_HIGH) then
                    int_ccm_offset_read <= '1';
                else
                    int_ccm_offset_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ccm_offset_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_CCM_OFFSET_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_CCM_OFFSET_HIGH) then
                    int_ccm_offset_write <= '1';
                elsif (w_hs = '1') then
                    int_ccm_offset_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ccm_offset_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (ccm_offset_ce0 = '1') then
                    int_ccm_offset_shift0 <= UNSIGNED(ccm_offset_address0(0 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_awb_out_cnt_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_STAT_AWB_OUT_CNT_BASE and raddr <= ADDR_STAT_AWB_OUT_CNT_HIGH) then
                    int_stat_awb_out_cnt_read <= '1';
                else
                    int_stat_awb_out_cnt_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_awb_out_cnt_shift1 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1') then
                    int_stat_awb_out_cnt_shift1 <= raddr(2 downto 2);
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_awb_out_sum_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_STAT_AWB_OUT_SUM_BASE and raddr <= ADDR_STAT_AWB_OUT_SUM_HIGH) then
                    int_stat_awb_out_sum_read <= '1';
                else
                    int_stat_awb_out_sum_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_awb_out_sum_shift1 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1') then
                    int_stat_awb_out_sum_shift1 <= raddr(2 downto 2);
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ccm_matrix_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_CCM_MATRIX_BASE and raddr <= ADDR_CCM_MATRIX_HIGH) then
                    int_ccm_matrix_read <= '1';
                else
                    int_ccm_matrix_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ccm_matrix_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_CCM_MATRIX_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_CCM_MATRIX_HIGH) then
                    int_ccm_matrix_write <= '1';
                elsif (w_hs = '1') then
                    int_ccm_matrix_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ccm_matrix_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (ccm_matrix_ce0 = '1') then
                    int_ccm_matrix_shift0 <= UNSIGNED(ccm_matrix_address0(0 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ynr_color_curve_x_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_YNR_COLOR_CURVE_X_BASE and raddr <= ADDR_YNR_COLOR_CURVE_X_HIGH) then
                    int_ynr_color_curve_x_read <= '1';
                else
                    int_ynr_color_curve_x_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ynr_color_curve_x_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_YNR_COLOR_CURVE_X_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_YNR_COLOR_CURVE_X_HIGH) then
                    int_ynr_color_curve_x_write <= '1';
                elsif (w_hs = '1') then
                    int_ynr_color_curve_x_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ynr_color_curve_x_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (ynr_color_curve_x_ce0 = '1') then
                    int_ynr_color_curve_x_shift0 <= UNSIGNED(ynr_color_curve_x_address0(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ynr_color_curve_y_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_YNR_COLOR_CURVE_Y_BASE and raddr <= ADDR_YNR_COLOR_CURVE_Y_HIGH) then
                    int_ynr_color_curve_y_read <= '1';
                else
                    int_ynr_color_curve_y_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ynr_color_curve_y_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_YNR_COLOR_CURVE_Y_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_YNR_COLOR_CURVE_Y_HIGH) then
                    int_ynr_color_curve_y_write <= '1';
                elsif (w_hs = '1') then
                    int_ynr_color_curve_y_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ynr_color_curve_y_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (ynr_color_curve_y_ce0 = '1') then
                    int_ynr_color_curve_y_shift0 <= UNSIGNED(ynr_color_curve_y_address0(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ynr_space_kernel_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_YNR_SPACE_KERNEL_BASE and raddr <= ADDR_YNR_SPACE_KERNEL_HIGH) then
                    int_ynr_space_kernel_read <= '1';
                else
                    int_ynr_space_kernel_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ynr_space_kernel_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_YNR_SPACE_KERNEL_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_YNR_SPACE_KERNEL_HIGH) then
                    int_ynr_space_kernel_write <= '1';
                elsif (w_hs = '1') then
                    int_ynr_space_kernel_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ynr_space_kernel_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (ynr_space_kernel_ce0 = '1') then
                    int_ynr_space_kernel_shift0 <= UNSIGNED(ynr_space_kernel_address0(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_crop_rect_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_CROP_RECT_BASE and raddr <= ADDR_CROP_RECT_HIGH) then
                    int_crop_rect_read <= '1';
                else
                    int_crop_rect_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_crop_rect_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_CROP_RECT_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_CROP_RECT_HIGH) then
                    int_crop_rect_write <= '1';
                elsif (w_hs = '1') then
                    int_crop_rect_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_crop_rect_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (crop_rect_ce0 = '1') then
                    int_crop_rect_shift0 <= UNSIGNED(crop_rect_address0(0 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_osd_rect_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_OSD_RECT_BASE and raddr <= ADDR_OSD_RECT_HIGH) then
                    int_osd_rect_read <= '1';
                else
                    int_osd_rect_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_osd_rect_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_OSD_RECT_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_OSD_RECT_HIGH) then
                    int_osd_rect_write <= '1';
                elsif (w_hs = '1') then
                    int_osd_rect_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_osd_rect_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (osd_rect_ce0 = '1') then
                    int_osd_rect_shift0 <= UNSIGNED(osd_rect_address0(0 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_crop_rect_1_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_CROP_RECT_1_BASE and raddr <= ADDR_CROP_RECT_1_HIGH) then
                    int_crop_rect_1_read <= '1';
                else
                    int_crop_rect_1_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_crop_rect_1_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_CROP_RECT_1_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_CROP_RECT_1_HIGH) then
                    int_crop_rect_1_write <= '1';
                elsif (w_hs = '1') then
                    int_crop_rect_1_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_crop_rect_1_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (crop_rect_1_ce0 = '1') then
                    int_crop_rect_1_shift0 <= UNSIGNED(crop_rect_1_address0(0 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_osd_rect_1_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_OSD_RECT_1_BASE and raddr <= ADDR_OSD_RECT_1_HIGH) then
                    int_osd_rect_1_read <= '1';
                else
                    int_osd_rect_1_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_osd_rect_1_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_OSD_RECT_1_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_OSD_RECT_1_HIGH) then
                    int_osd_rect_1_write <= '1';
                elsif (w_hs = '1') then
                    int_osd_rect_1_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_osd_rect_1_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (osd_rect_1_ce0 = '1') then
                    int_osd_rect_1_shift0 <= UNSIGNED(osd_rect_1_address0(0 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_gamma_lut_table_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_GAMMA_LUT_TABLE_BASE and raddr <= ADDR_GAMMA_LUT_TABLE_HIGH) then
                    int_gamma_lut_table_read <= '1';
                else
                    int_gamma_lut_table_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_gamma_lut_table_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_GAMMA_LUT_TABLE_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_GAMMA_LUT_TABLE_HIGH) then
                    int_gamma_lut_table_write <= '1';
                elsif (w_hs = '1') then
                    int_gamma_lut_table_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_gamma_lut_table_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (gamma_lut_table_ce0 = '1') then
                    int_gamma_lut_table_shift0 <= UNSIGNED(gamma_lut_table_address0(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_lsc_grid_gain_table_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_LSC_GRID_GAIN_TABLE_BASE and raddr <= ADDR_LSC_GRID_GAIN_TABLE_HIGH) then
                    int_lsc_grid_gain_table_read <= '1';
                else
                    int_lsc_grid_gain_table_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_lsc_grid_gain_table_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_LSC_GRID_GAIN_TABLE_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_LSC_GRID_GAIN_TABLE_HIGH) then
                    int_lsc_grid_gain_table_write <= '1';
                elsif (w_hs = '1') then
                    int_lsc_grid_gain_table_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_lsc_grid_gain_table_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (lsc_grid_gain_table_ce0 = '1') then
                    int_lsc_grid_gain_table_shift0 <= UNSIGNED(lsc_grid_gain_table_address0(0 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_osd_ram_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_OSD_RAM_BASE and raddr <= ADDR_OSD_RAM_HIGH) then
                    int_osd_ram_read <= '1';
                else
                    int_osd_ram_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_osd_ram_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_OSD_RAM_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_OSD_RAM_HIGH) then
                    int_osd_ram_write <= '1';
                elsif (w_hs = '1') then
                    int_osd_ram_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_osd_ram_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (osd_ram_ce0 = '1') then
                    int_osd_ram_shift0 <= UNSIGNED(osd_ram_address0(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_osd_ram_1_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_OSD_RAM_1_BASE and raddr <= ADDR_OSD_RAM_1_HIGH) then
                    int_osd_ram_1_read <= '1';
                else
                    int_osd_ram_1_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_osd_ram_1_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_OSD_RAM_1_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_OSD_RAM_1_HIGH) then
                    int_osd_ram_1_write <= '1';
                elsif (w_hs = '1') then
                    int_osd_ram_1_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_osd_ram_1_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (osd_ram_1_ce0 = '1') then
                    int_osd_ram_1_shift0 <= UNSIGNED(osd_ram_1_address0(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_ae_out_hist_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_STAT_AE_OUT_HIST_BASE and raddr <= ADDR_STAT_AE_OUT_HIST_HIGH) then
                    int_stat_ae_out_hist_read <= '1';
                else
                    int_stat_ae_out_hist_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_ae_out_hist_shift1 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1') then
                    int_stat_ae_out_hist_shift1 <= raddr(2 downto 2);
                end if;
            end if;
        end if;
    end process;


end architecture behave;

library IEEE;
USE IEEE.std_logic_1164.all;
USE IEEE.numeric_std.all;

entity cisp_lite_CTRL_s_axi_ram is
    generic (
        MEM_STYLE : STRING :="auto";
        MEM_TYPE  : STRING :="S2P";
        BYTES   : INTEGER :=4;
        DEPTH   : INTEGER :=256;
        AWIDTH  : INTEGER :=8);
    port (
        clk0    : in  STD_LOGIC;
        address0: in  UNSIGNED(AWIDTH-1 downto 0);
        ce0     : in  STD_LOGIC;
        we0     : in  UNSIGNED(BYTES-1 downto 0);
        d0      : in  UNSIGNED(BYTES*8-1 downto 0);
        q0      : out UNSIGNED(BYTES*8-1 downto 0);
        clk1    : in  STD_LOGIC;
        address1: in  UNSIGNED(AWIDTH-1 downto 0);
        ce1     : in  STD_LOGIC;
        we1     : in  UNSIGNED(BYTES-1 downto 0);
        d1      : in  UNSIGNED(BYTES*8-1 downto 0);
        q1      : out UNSIGNED(BYTES*8-1 downto 0));

end entity cisp_lite_CTRL_s_axi_ram;

architecture behave of cisp_lite_CTRL_s_axi_ram is
    signal address0_tmp : UNSIGNED(AWIDTH-1 downto 0);
    signal address1_tmp : UNSIGNED(AWIDTH-1 downto 0);
    type RAM_T is array (0 to DEPTH - 1) of UNSIGNED(BYTES*8 - 1 downto 0);
    shared variable mem : RAM_T := (others => (others => '0'));
    attribute ram_style: string;
    attribute ram_style of mem: variable is MEM_STYLE;
    constant BYTE_WIDTH :INTEGER := 8;

    function port_type_gen( MEM_TYPE: STRING; MEM_STYLE: STRING; PORT_NAME: STRING) return STRING is
    begin
        if (MEM_TYPE = "S2P") and (PORT_NAME = "PORT0") then
            return "WO";
        elsif((MEM_TYPE = "S2P") and (PORT_NAME = "PORT1")) or ((MEM_TYPE = "2P") and (PORT_NAME = "PORT0")) then
            return "RO";
        elsif (MEM_STYLE = "hls_ultra") then
            return "RWNC";
        else
            return "RWRF";
        end if;
    end port_type_gen;
    constant PORT0 :STRING := port_type_gen(MEM_TYPE, MEM_STYLE, "PORT0");
    constant PORT1 :STRING := port_type_gen(MEM_TYPE, MEM_STYLE, "PORT1");

    function or_reduce( V: UNSIGNED) return std_logic is
    variable result: std_logic;
    begin
        for i in V'range loop
            if i = V'left then
                result := V(i);
            else
                result := result OR V(i);
            end if;
            exit when result = '1';
        end loop;
        return result;
    end or_reduce;

begin

    process (address0)
    begin
    address0_tmp <= address0;
    --synthesis translate_off
        if (address0 > DEPTH-1) then
            address0_tmp <= (others => '0');
        else
            address0_tmp <= address0;
        end if;
    --synthesis translate_on
    end process;

    process (address1)
    begin
    address1_tmp <= address1;
    --synthesis translate_off
        if (address1 > DEPTH-1) then
            address1_tmp <= (others => '0');
        else
            address1_tmp <= address1;
        end if;
    --synthesis translate_on
    end process;

    --read port 0
    read_p0_rf : if (PORT0 = "RO" or PORT0 = "RWRF") generate
        process (clk0) begin
            if (clk0'event and clk0 = '1') then
                if (ce0 = '1') then
                    q0 <= mem(to_integer(address0_tmp));
                end if;
            end if;
        end process;
    end generate read_p0_rf;

    read_p0_nc : if (PORT0 = "RWNC") generate
        process (clk0) begin
            if (clk0'event and clk0 = '1') then
                if (ce0 = '1') then
                    if (we0 = (we0'range => '0')) then
                        q0 <= mem(to_integer(address0_tmp));
                    end if;
                end if;
            end if;
        end process;
    end generate read_p0_nc;

    --read port 1
    read_p1_rf : if (PORT1 = "RO" or PORT1 = "RWRF") generate
        process (clk1) begin
            if (clk1'event and clk1 = '1') then
                if (ce1 = '1') then
                    q1 <= mem(to_integer(address1_tmp));
                end if;
            end if;
        end process;
    end generate read_p1_rf;

    read_p1_nc : if (PORT1 = "RWNC") generate
        process (clk1) begin
            if (clk1'event and clk1 = '1') then
                if (ce1 = '1') then
                    if (we1 = (we1'range => '0')) then
                        q1 <= mem(to_integer(address1_tmp));
                    end if;
                end if;
            end if;
        end process;
    end generate read_p1_nc;

    --write port 0
    write_p0 : if (PORT0 /= "RO") generate
        process (clk0)
        begin
            if (clk0'event and clk0 = '1') then
                if (ce0 = '1') then
                for i in 0 to BYTES - 1 loop
                    if (we0(i) = '1') then
                        mem(to_integer(address0_tmp))((i+1)*BYTE_WIDTH-1 downto i*BYTE_WIDTH) := d0((i+1)*BYTE_WIDTH-1 downto i*BYTE_WIDTH);
                    end if;
                end loop;
                end if;
            end if;
        end process;
    end generate write_p0;

    --write port 1
    write_p1 : if (PORT1 /= "RO") generate
        process (clk1)
        begin
            if (clk1'event and clk1 = '1') then
                if (ce1 = '1') then
                for i in 0 to BYTES - 1 loop
                    if (we1(i) = '1') then
                        mem(to_integer(address1_tmp))((i+1)*BYTE_WIDTH-1 downto i*BYTE_WIDTH) := d1((i+1)*BYTE_WIDTH-1 downto i*BYTE_WIDTH);
                    end if;
                end loop;
                end if;
            end if;
        end process;
    end generate write_p1;

end architecture behave;


