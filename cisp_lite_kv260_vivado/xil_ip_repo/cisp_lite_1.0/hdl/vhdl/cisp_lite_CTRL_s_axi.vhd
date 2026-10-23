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
    C_S_AXI_ADDR_WIDTH    : INTEGER := 15;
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
    bnr_range_weight_table_address0 :in   STD_LOGIC_VECTOR(7 downto 0);
    bnr_range_weight_table_ce0 :in   STD_LOGIC;
    bnr_range_weight_table_q0 :out  STD_LOGIC_VECTOR(4 downto 0);
    isp_cfg_address0      :in   STD_LOGIC_VECTOR(6 downto 0);
    isp_cfg_ce0           :in   STD_LOGIC;
    isp_cfg_q0            :out  STD_LOGIC_VECTOR(31 downto 0);
    drc_lut_table_address0 :in   STD_LOGIC_VECTOR(7 downto 0);
    drc_lut_table_ce0     :in   STD_LOGIC;
    drc_lut_table_q0      :out  STD_LOGIC_VECTOR(7 downto 0);
    tdn_alpha_lut_address0 :in   STD_LOGIC_VECTOR(7 downto 0);
    tdn_alpha_lut_ce0     :in   STD_LOGIC;
    tdn_alpha_lut_q0      :out  STD_LOGIC_VECTOR(7 downto 0);
    ynr_range_weight_table_address0 :in   STD_LOGIC_VECTOR(7 downto 0);
    ynr_range_weight_table_ce0 :in   STD_LOGIC;
    ynr_range_weight_table_q0 :out  STD_LOGIC_VECTOR(4 downto 0);
    stat_out_address0     :in   STD_LOGIC_VECTOR(5 downto 0);
    stat_out_ce0          :in   STD_LOGIC;
    stat_out_we0          :in   STD_LOGIC;
    stat_out_d0           :in   STD_LOGIC_VECTOR(31 downto 0);
    lsc_grid_gain_table_address0 :in   STD_LOGIC_VECTOR(9 downto 0);
    lsc_grid_gain_table_ce0 :in   STD_LOGIC;
    lsc_grid_gain_table_we0 :in   STD_LOGIC;
    lsc_grid_gain_table_d0 :in   STD_LOGIC_VECTOR(11 downto 0);
    gamma_lut_table_address0 :in   STD_LOGIC_VECTOR(9 downto 0);
    gamma_lut_table_ce0   :in   STD_LOGIC;
    gamma_lut_table_q0    :out  STD_LOGIC_VECTOR(7 downto 0);
    osd_ram_address0      :in   STD_LOGIC_VECTOR(10 downto 0);
    osd_ram_ce0           :in   STD_LOGIC;
    osd_ram_q0            :out  STD_LOGIC_VECTOR(7 downto 0);
    stat_ae_out_hist_address0 :in   STD_LOGIC_VECTOR(9 downto 0);
    stat_ae_out_hist_ce0  :in   STD_LOGIC;
    stat_ae_out_hist_we0  :in   STD_LOGIC;
    stat_ae_out_hist_d0   :in   STD_LOGIC_VECTOR(35 downto 0);
    osd_ram_1_address0    :in   STD_LOGIC_VECTOR(10 downto 0);
    osd_ram_1_ce0         :in   STD_LOGIC;
    osd_ram_1_q0          :out  STD_LOGIC_VECTOR(7 downto 0);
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
-- 0x0100 ~
-- 0x01ff : Memory 'bnr_range_weight_table' (256 * 5b)
--          Word n : bit [ 4: 0] - bnr_range_weight_table[4n]
--                   bit [12: 8] - bnr_range_weight_table[4n+1]
--                   bit [20:16] - bnr_range_weight_table[4n+2]
--                   bit [28:24] - bnr_range_weight_table[4n+3]
--                   others      - reserved
-- 0x0200 ~
-- 0x03ff : Memory 'isp_cfg' (91 * 32b)
--          Word n : bit [31:0] - isp_cfg[n]
-- 0x0400 ~
-- 0x04ff : Memory 'drc_lut_table' (256 * 8b)
--          Word n : bit [ 7: 0] - drc_lut_table[4n]
--                   bit [15: 8] - drc_lut_table[4n+1]
--                   bit [23:16] - drc_lut_table[4n+2]
--                   bit [31:24] - drc_lut_table[4n+3]
-- 0x0500 ~
-- 0x05ff : Memory 'tdn_alpha_lut' (256 * 8b)
--          Word n : bit [ 7: 0] - tdn_alpha_lut[4n]
--                   bit [15: 8] - tdn_alpha_lut[4n+1]
--                   bit [23:16] - tdn_alpha_lut[4n+2]
--                   bit [31:24] - tdn_alpha_lut[4n+3]
-- 0x0600 ~
-- 0x06ff : Memory 'ynr_range_weight_table' (256 * 5b)
--          Word n : bit [ 4: 0] - ynr_range_weight_table[4n]
--                   bit [12: 8] - ynr_range_weight_table[4n+1]
--                   bit [20:16] - ynr_range_weight_table[4n+2]
--                   bit [28:24] - ynr_range_weight_table[4n+3]
--                   others      - reserved
-- 0x0700 ~
-- 0x07ff : Memory 'stat_out' (36 * 32b)
--          Word n : bit [31:0] - stat_out[n]
-- 0x0800 ~
-- 0x0fff : Memory 'lsc_grid_gain_table' (768 * 12b)
--          Word n : bit [11: 0] - lsc_grid_gain_table[2n]
--                   bit [27:16] - lsc_grid_gain_table[2n+1]
--                   others      - reserved
-- 0x1000 ~
-- 0x13ff : Memory 'gamma_lut_table' (768 * 8b)
--          Word n : bit [ 7: 0] - gamma_lut_table[4n]
--                   bit [15: 8] - gamma_lut_table[4n+1]
--                   bit [23:16] - gamma_lut_table[4n+2]
--                   bit [31:24] - gamma_lut_table[4n+3]
-- 0x1800 ~
-- 0x1fff : Memory 'osd_ram' (2048 * 8b)
--          Word n : bit [ 7: 0] - osd_ram[4n]
--                   bit [15: 8] - osd_ram[4n+1]
--                   bit [23:16] - osd_ram[4n+2]
--                   bit [31:24] - osd_ram[4n+3]
-- 0x2000 ~
-- 0x3fff : Memory 'stat_ae_out_hist' (1024 * 36b)
--          Word 2n   : bit [31:0] - stat_ae_out_hist[n][31: 0]
--          Word 2n+1 : bit [ 3:0] - stat_ae_out_hist[n][35:32]
--                      others     - reserved
-- 0x4000 ~
-- 0x47ff : Memory 'osd_ram_1' (2048 * 8b)
--          Word n : bit [ 7: 0] - osd_ram_1[4n]
--                   bit [15: 8] - osd_ram_1[4n+1]
--                   bit [23:16] - osd_ram_1[4n+2]
--                   bit [31:24] - osd_ram_1[4n+3]
-- (SC = Self Clear, COR = Clear on Read, TOW = Toggle on Write, COH = Clear on Handshake)

architecture behave of cisp_lite_CTRL_s_axi is
    type states is (wridle, wrdata, wrresp, wrreset, rdidle, rddata, rdreset);  -- read and write fsm states
    signal wstate  : states := wrreset;
    signal rstate  : states := rdreset;
    signal wnext, rnext: states;
    constant ADDR_AP_CTRL                     : INTEGER := 16#0000#;
    constant ADDR_GIE                         : INTEGER := 16#0004#;
    constant ADDR_IER                         : INTEGER := 16#0008#;
    constant ADDR_ISR                         : INTEGER := 16#000c#;
    constant ADDR_BNR_RANGE_WEIGHT_TABLE_BASE : INTEGER := 16#0100#;
    constant ADDR_BNR_RANGE_WEIGHT_TABLE_HIGH : INTEGER := 16#01ff#;
    constant ADDR_ISP_CFG_BASE                : INTEGER := 16#0200#;
    constant ADDR_ISP_CFG_HIGH                : INTEGER := 16#03ff#;
    constant ADDR_DRC_LUT_TABLE_BASE          : INTEGER := 16#0400#;
    constant ADDR_DRC_LUT_TABLE_HIGH          : INTEGER := 16#04ff#;
    constant ADDR_TDN_ALPHA_LUT_BASE          : INTEGER := 16#0500#;
    constant ADDR_TDN_ALPHA_LUT_HIGH          : INTEGER := 16#05ff#;
    constant ADDR_YNR_RANGE_WEIGHT_TABLE_BASE : INTEGER := 16#0600#;
    constant ADDR_YNR_RANGE_WEIGHT_TABLE_HIGH : INTEGER := 16#06ff#;
    constant ADDR_STAT_OUT_BASE               : INTEGER := 16#0700#;
    constant ADDR_STAT_OUT_HIGH               : INTEGER := 16#07ff#;
    constant ADDR_LSC_GRID_GAIN_TABLE_BASE    : INTEGER := 16#0800#;
    constant ADDR_LSC_GRID_GAIN_TABLE_HIGH    : INTEGER := 16#0fff#;
    constant ADDR_GAMMA_LUT_TABLE_BASE        : INTEGER := 16#1000#;
    constant ADDR_GAMMA_LUT_TABLE_HIGH        : INTEGER := 16#13ff#;
    constant ADDR_OSD_RAM_BASE                : INTEGER := 16#1800#;
    constant ADDR_OSD_RAM_HIGH                : INTEGER := 16#1fff#;
    constant ADDR_STAT_AE_OUT_HIST_BASE       : INTEGER := 16#2000#;
    constant ADDR_STAT_AE_OUT_HIST_HIGH       : INTEGER := 16#3fff#;
    constant ADDR_OSD_RAM_1_BASE              : INTEGER := 16#4000#;
    constant ADDR_OSD_RAM_1_HIGH              : INTEGER := 16#47ff#;
    constant ADDR_BITS         : INTEGER := 15;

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
    -- memory signals
    signal int_bnr_range_weight_table_address0 : UNSIGNED(5 downto 0);
    signal int_bnr_range_weight_table_ce0 : STD_LOGIC;
    signal int_bnr_range_weight_table_q0 : UNSIGNED(31 downto 0);
    signal int_bnr_range_weight_table_address1 : UNSIGNED(5 downto 0);
    signal int_bnr_range_weight_table_ce1 : STD_LOGIC;
    signal int_bnr_range_weight_table_we1 : STD_LOGIC;
    signal int_bnr_range_weight_table_be1 : UNSIGNED(3 downto 0);
    signal int_bnr_range_weight_table_d1 : UNSIGNED(31 downto 0);
    signal int_bnr_range_weight_table_q1 : UNSIGNED(31 downto 0);
    signal int_bnr_range_weight_table_read : STD_LOGIC;
    signal int_bnr_range_weight_table_write : STD_LOGIC;
    signal int_bnr_range_weight_table_shift0 : UNSIGNED(1 downto 0);
    signal int_isp_cfg_address0 : UNSIGNED(6 downto 0);
    signal int_isp_cfg_ce0     : STD_LOGIC;
    signal int_isp_cfg_q0      : UNSIGNED(31 downto 0);
    signal int_isp_cfg_address1 : UNSIGNED(6 downto 0);
    signal int_isp_cfg_ce1     : STD_LOGIC;
    signal int_isp_cfg_we1     : STD_LOGIC;
    signal int_isp_cfg_be1     : UNSIGNED(3 downto 0);
    signal int_isp_cfg_d1      : UNSIGNED(31 downto 0);
    signal int_isp_cfg_q1      : UNSIGNED(31 downto 0);
    signal int_isp_cfg_read    : STD_LOGIC;
    signal int_isp_cfg_write   : STD_LOGIC;
    signal int_drc_lut_table_address0 : UNSIGNED(5 downto 0);
    signal int_drc_lut_table_ce0 : STD_LOGIC;
    signal int_drc_lut_table_q0 : UNSIGNED(31 downto 0);
    signal int_drc_lut_table_address1 : UNSIGNED(5 downto 0);
    signal int_drc_lut_table_ce1 : STD_LOGIC;
    signal int_drc_lut_table_we1 : STD_LOGIC;
    signal int_drc_lut_table_be1 : UNSIGNED(3 downto 0);
    signal int_drc_lut_table_d1 : UNSIGNED(31 downto 0);
    signal int_drc_lut_table_q1 : UNSIGNED(31 downto 0);
    signal int_drc_lut_table_read : STD_LOGIC;
    signal int_drc_lut_table_write : STD_LOGIC;
    signal int_drc_lut_table_shift0 : UNSIGNED(1 downto 0);
    signal int_tdn_alpha_lut_address0 : UNSIGNED(5 downto 0);
    signal int_tdn_alpha_lut_ce0 : STD_LOGIC;
    signal int_tdn_alpha_lut_q0 : UNSIGNED(31 downto 0);
    signal int_tdn_alpha_lut_address1 : UNSIGNED(5 downto 0);
    signal int_tdn_alpha_lut_ce1 : STD_LOGIC;
    signal int_tdn_alpha_lut_we1 : STD_LOGIC;
    signal int_tdn_alpha_lut_be1 : UNSIGNED(3 downto 0);
    signal int_tdn_alpha_lut_d1 : UNSIGNED(31 downto 0);
    signal int_tdn_alpha_lut_q1 : UNSIGNED(31 downto 0);
    signal int_tdn_alpha_lut_read : STD_LOGIC;
    signal int_tdn_alpha_lut_write : STD_LOGIC;
    signal int_tdn_alpha_lut_shift0 : UNSIGNED(1 downto 0);
    signal int_ynr_range_weight_table_address0 : UNSIGNED(5 downto 0);
    signal int_ynr_range_weight_table_ce0 : STD_LOGIC;
    signal int_ynr_range_weight_table_q0 : UNSIGNED(31 downto 0);
    signal int_ynr_range_weight_table_address1 : UNSIGNED(5 downto 0);
    signal int_ynr_range_weight_table_ce1 : STD_LOGIC;
    signal int_ynr_range_weight_table_we1 : STD_LOGIC;
    signal int_ynr_range_weight_table_be1 : UNSIGNED(3 downto 0);
    signal int_ynr_range_weight_table_d1 : UNSIGNED(31 downto 0);
    signal int_ynr_range_weight_table_q1 : UNSIGNED(31 downto 0);
    signal int_ynr_range_weight_table_read : STD_LOGIC;
    signal int_ynr_range_weight_table_write : STD_LOGIC;
    signal int_ynr_range_weight_table_shift0 : UNSIGNED(1 downto 0);
    signal int_stat_out_address0 : UNSIGNED(5 downto 0);
    signal int_stat_out_ce0    : STD_LOGIC;
    signal int_stat_out_be0    : UNSIGNED(3 downto 0);
    signal int_stat_out_d0     : UNSIGNED(31 downto 0);
    signal int_stat_out_address1 : UNSIGNED(5 downto 0);
    signal int_stat_out_ce1    : STD_LOGIC;
    signal int_stat_out_q1     : UNSIGNED(31 downto 0);
    signal int_stat_out_read   : STD_LOGIC;
    signal int_stat_out_write  : STD_LOGIC;
    signal int_lsc_grid_gain_table_address0 : UNSIGNED(8 downto 0);
    signal int_lsc_grid_gain_table_ce0 : STD_LOGIC;
    signal int_lsc_grid_gain_table_be0 : UNSIGNED(3 downto 0);
    signal int_lsc_grid_gain_table_d0 : UNSIGNED(31 downto 0);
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
-- int_bnr_range_weight_table
int_bnr_range_weight_table : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 64,
     AWIDTH    => log2(64))
port map (
     clk0      => ACLK,
     address0  => int_bnr_range_weight_table_address0,
     ce0       => int_bnr_range_weight_table_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_bnr_range_weight_table_q0,
     clk1      => ACLK,
     address1  => int_bnr_range_weight_table_address1,
     ce1       => int_bnr_range_weight_table_ce1,
     we1       => int_bnr_range_weight_table_be1,
     d1        => int_bnr_range_weight_table_d1,
     q1        => int_bnr_range_weight_table_q1);
-- int_isp_cfg
int_isp_cfg : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 91,
     AWIDTH    => log2(91))
port map (
     clk0      => ACLK,
     address0  => int_isp_cfg_address0,
     ce0       => int_isp_cfg_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_isp_cfg_q0,
     clk1      => ACLK,
     address1  => int_isp_cfg_address1,
     ce1       => int_isp_cfg_ce1,
     we1       => int_isp_cfg_be1,
     d1        => int_isp_cfg_d1,
     q1        => int_isp_cfg_q1);
-- int_drc_lut_table
int_drc_lut_table : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 64,
     AWIDTH    => log2(64))
port map (
     clk0      => ACLK,
     address0  => int_drc_lut_table_address0,
     ce0       => int_drc_lut_table_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_drc_lut_table_q0,
     clk1      => ACLK,
     address1  => int_drc_lut_table_address1,
     ce1       => int_drc_lut_table_ce1,
     we1       => int_drc_lut_table_be1,
     d1        => int_drc_lut_table_d1,
     q1        => int_drc_lut_table_q1);
-- int_tdn_alpha_lut
int_tdn_alpha_lut : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 64,
     AWIDTH    => log2(64))
port map (
     clk0      => ACLK,
     address0  => int_tdn_alpha_lut_address0,
     ce0       => int_tdn_alpha_lut_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_tdn_alpha_lut_q0,
     clk1      => ACLK,
     address1  => int_tdn_alpha_lut_address1,
     ce1       => int_tdn_alpha_lut_ce1,
     we1       => int_tdn_alpha_lut_be1,
     d1        => int_tdn_alpha_lut_d1,
     q1        => int_tdn_alpha_lut_q1);
-- int_ynr_range_weight_table
int_ynr_range_weight_table : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "2P",
     BYTES     => 4,
     DEPTH     => 64,
     AWIDTH    => log2(64))
port map (
     clk0      => ACLK,
     address0  => int_ynr_range_weight_table_address0,
     ce0       => int_ynr_range_weight_table_ce0,
     we0       => (others=>'0'),
     d0        => (others=>'0'),
     q0        => int_ynr_range_weight_table_q0,
     clk1      => ACLK,
     address1  => int_ynr_range_weight_table_address1,
     ce1       => int_ynr_range_weight_table_ce1,
     we1       => int_ynr_range_weight_table_be1,
     d1        => int_ynr_range_weight_table_d1,
     q1        => int_ynr_range_weight_table_q1);
-- int_stat_out
int_stat_out : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "S2P",
     BYTES     => 4,
     DEPTH     => 36,
     AWIDTH    => log2(36))
port map (
     clk0      => ACLK,
     address0  => int_stat_out_address0,
     ce0       => int_stat_out_ce0,
     we0       => int_stat_out_be0,
     d0        => int_stat_out_d0,
     q0        => open,
     clk1      => ACLK,
     address1  => int_stat_out_address1,
     ce1       => int_stat_out_ce1,
     we1       => (others=>'0'),
     d1        => (others=>'0'),
     q1        => int_stat_out_q1);
-- int_lsc_grid_gain_table
int_lsc_grid_gain_table : cisp_lite_CTRL_s_axi_ram
generic map (
     MEM_STYLE => "auto",
     MEM_TYPE  => "T2P",
     BYTES     => 4,
     DEPTH     => 384,
     AWIDTH    => log2(384))
port map (
     clk0      => ACLK,
     address0  => int_lsc_grid_gain_table_address0,
     ce0       => int_lsc_grid_gain_table_ce0,
     we0       => int_lsc_grid_gain_table_be0,
     d0        => int_lsc_grid_gain_table_d0,
     q0        => int_lsc_grid_gain_table_q0,
     clk1      => ACLK,
     address1  => int_lsc_grid_gain_table_address1,
     ce1       => int_lsc_grid_gain_table_ce1,
     we1       => int_lsc_grid_gain_table_be1,
     d1        => int_lsc_grid_gain_table_d1,
     q1        => int_lsc_grid_gain_table_q1);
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
    RVALID_t  <= '1' when (rstate = rddata) and (int_bnr_range_weight_table_read = '0') and (int_isp_cfg_read = '0') and (int_drc_lut_table_read = '0') and (int_tdn_alpha_lut_read = '0') and (int_ynr_range_weight_table_read = '0') and (int_stat_out_read = '0') and (int_lsc_grid_gain_table_read = '0') and (int_gamma_lut_table_read = '0') and (int_osd_ram_read = '0') and (int_stat_ae_out_hist_read = '0') and (int_osd_ram_1_read = '0') else '0';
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
                    when others =>
                        NULL;
                    end case;
                elsif (int_bnr_range_weight_table_read = '1') then
                    rdata_data <= int_bnr_range_weight_table_q1;
                elsif (int_isp_cfg_read = '1') then
                    rdata_data <= int_isp_cfg_q1;
                elsif (int_drc_lut_table_read = '1') then
                    rdata_data <= int_drc_lut_table_q1;
                elsif (int_tdn_alpha_lut_read = '1') then
                    rdata_data <= int_tdn_alpha_lut_q1;
                elsif (int_ynr_range_weight_table_read = '1') then
                    rdata_data <= int_ynr_range_weight_table_q1;
                elsif (int_stat_out_read = '1') then
                    rdata_data <= int_stat_out_q1;
                elsif (int_lsc_grid_gain_table_read = '1') then
                    rdata_data <= int_lsc_grid_gain_table_q1;
                elsif (int_gamma_lut_table_read = '1') then
                    rdata_data <= int_gamma_lut_table_q1;
                elsif (int_osd_ram_read = '1') then
                    rdata_data <= int_osd_ram_q1;
                elsif (int_stat_ae_out_hist_read = '1') then
                    rdata_data <= RESIZE(SHIFT_RIGHT(int_stat_ae_out_hist_q1, TO_INTEGER(int_stat_ae_out_hist_shift1)*32), 32);
                elsif (int_osd_ram_1_read = '1') then
                    rdata_data <= int_osd_ram_1_q1;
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


-- ----------------------- Memory logic ------------------
    -- bnr_range_weight_table
    int_bnr_range_weight_table_address0 <= SHIFT_RIGHT(UNSIGNED(bnr_range_weight_table_address0), 2)(5 downto 0);
    int_bnr_range_weight_table_ce0 <= bnr_range_weight_table_ce0;
    bnr_range_weight_table_q0 <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_bnr_range_weight_table_q0, TO_INTEGER(int_bnr_range_weight_table_shift0) * 8)(4 downto 0));
    int_bnr_range_weight_table_address1 <= raddr(7 downto 2) when ar_hs = '1' else waddr(7 downto 2);
    int_bnr_range_weight_table_ce1 <= '1' when ar_hs = '1' or (int_bnr_range_weight_table_write = '1' and WVALID  = '1') else '0';
    int_bnr_range_weight_table_we1 <= '1' when int_bnr_range_weight_table_write = '1' and w_hs = '1' else '0';
    int_bnr_range_weight_table_be1 <= UNSIGNED(WSTRB) when int_bnr_range_weight_table_we1 = '1' else (others=>'0');
    int_bnr_range_weight_table_d1 <= UNSIGNED(WDATA);
    -- isp_cfg
    int_isp_cfg_address0 <= UNSIGNED(isp_cfg_address0);
    int_isp_cfg_ce0      <= isp_cfg_ce0;
    isp_cfg_q0           <= STD_LOGIC_VECTOR(RESIZE(int_isp_cfg_q0, 32));
    int_isp_cfg_address1 <= raddr(8 downto 2) when ar_hs = '1' else waddr(8 downto 2);
    int_isp_cfg_ce1      <= '1' when ar_hs = '1' or (int_isp_cfg_write = '1' and WVALID  = '1') else '0';
    int_isp_cfg_we1      <= '1' when int_isp_cfg_write = '1' and w_hs = '1' else '0';
    int_isp_cfg_be1      <= UNSIGNED(WSTRB) when int_isp_cfg_we1 = '1' else (others=>'0');
    int_isp_cfg_d1       <= UNSIGNED(WDATA);
    -- drc_lut_table
    int_drc_lut_table_address0 <= SHIFT_RIGHT(UNSIGNED(drc_lut_table_address0), 2)(5 downto 0);
    int_drc_lut_table_ce0 <= drc_lut_table_ce0;
    drc_lut_table_q0     <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_drc_lut_table_q0, TO_INTEGER(int_drc_lut_table_shift0) * 8)(7 downto 0));
    int_drc_lut_table_address1 <= raddr(7 downto 2) when ar_hs = '1' else waddr(7 downto 2);
    int_drc_lut_table_ce1 <= '1' when ar_hs = '1' or (int_drc_lut_table_write = '1' and WVALID  = '1') else '0';
    int_drc_lut_table_we1 <= '1' when int_drc_lut_table_write = '1' and w_hs = '1' else '0';
    int_drc_lut_table_be1 <= UNSIGNED(WSTRB) when int_drc_lut_table_we1 = '1' else (others=>'0');
    int_drc_lut_table_d1 <= UNSIGNED(WDATA);
    -- tdn_alpha_lut
    int_tdn_alpha_lut_address0 <= SHIFT_RIGHT(UNSIGNED(tdn_alpha_lut_address0), 2)(5 downto 0);
    int_tdn_alpha_lut_ce0 <= tdn_alpha_lut_ce0;
    tdn_alpha_lut_q0     <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_tdn_alpha_lut_q0, TO_INTEGER(int_tdn_alpha_lut_shift0) * 8)(7 downto 0));
    int_tdn_alpha_lut_address1 <= raddr(7 downto 2) when ar_hs = '1' else waddr(7 downto 2);
    int_tdn_alpha_lut_ce1 <= '1' when ar_hs = '1' or (int_tdn_alpha_lut_write = '1' and WVALID  = '1') else '0';
    int_tdn_alpha_lut_we1 <= '1' when int_tdn_alpha_lut_write = '1' and w_hs = '1' else '0';
    int_tdn_alpha_lut_be1 <= UNSIGNED(WSTRB) when int_tdn_alpha_lut_we1 = '1' else (others=>'0');
    int_tdn_alpha_lut_d1 <= UNSIGNED(WDATA);
    -- ynr_range_weight_table
    int_ynr_range_weight_table_address0 <= SHIFT_RIGHT(UNSIGNED(ynr_range_weight_table_address0), 2)(5 downto 0);
    int_ynr_range_weight_table_ce0 <= ynr_range_weight_table_ce0;
    ynr_range_weight_table_q0 <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_ynr_range_weight_table_q0, TO_INTEGER(int_ynr_range_weight_table_shift0) * 8)(4 downto 0));
    int_ynr_range_weight_table_address1 <= raddr(7 downto 2) when ar_hs = '1' else waddr(7 downto 2);
    int_ynr_range_weight_table_ce1 <= '1' when ar_hs = '1' or (int_ynr_range_weight_table_write = '1' and WVALID  = '1') else '0';
    int_ynr_range_weight_table_we1 <= '1' when int_ynr_range_weight_table_write = '1' and w_hs = '1' else '0';
    int_ynr_range_weight_table_be1 <= UNSIGNED(WSTRB) when int_ynr_range_weight_table_we1 = '1' else (others=>'0');
    int_ynr_range_weight_table_d1 <= UNSIGNED(WDATA);
    -- stat_out
    int_stat_out_address0 <= UNSIGNED(stat_out_address0);
    int_stat_out_ce0     <= stat_out_ce0;
    int_stat_out_be0     <= (others => stat_out_we0);
    int_stat_out_d0      <= RESIZE(UNSIGNED(stat_out_d0), 32);
    int_stat_out_address1 <= raddr(7 downto 2) when ar_hs = '1' else waddr(7 downto 2);
    int_stat_out_ce1     <= '1' when ar_hs = '1' or (int_stat_out_write = '1' and WVALID  = '1') else '0';
    -- lsc_grid_gain_table
    int_lsc_grid_gain_table_address0 <= SHIFT_RIGHT(UNSIGNED(lsc_grid_gain_table_address0), 1)(8 downto 0);
    int_lsc_grid_gain_table_ce0 <= lsc_grid_gain_table_ce0;
    int_lsc_grid_gain_table_address1 <= raddr(10 downto 2) when ar_hs = '1' else waddr(10 downto 2);
    int_lsc_grid_gain_table_ce1 <= '1' when ar_hs = '1' or (int_lsc_grid_gain_table_write = '1' and WVALID  = '1') else '0';
    int_lsc_grid_gain_table_we1 <= '1' when int_lsc_grid_gain_table_write = '1' and w_hs = '1' else '0';
    int_lsc_grid_gain_table_be1 <= UNSIGNED(WSTRB) when int_lsc_grid_gain_table_we1 = '1' else (others=>'0');
    int_lsc_grid_gain_table_d1 <= UNSIGNED(WDATA);
    -- gamma_lut_table
    int_gamma_lut_table_address0 <= SHIFT_RIGHT(UNSIGNED(gamma_lut_table_address0), 2)(7 downto 0);
    int_gamma_lut_table_ce0 <= gamma_lut_table_ce0;
    gamma_lut_table_q0   <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_gamma_lut_table_q0, TO_INTEGER(int_gamma_lut_table_shift0) * 8)(7 downto 0));
    int_gamma_lut_table_address1 <= raddr(9 downto 2) when ar_hs = '1' else waddr(9 downto 2);
    int_gamma_lut_table_ce1 <= '1' when ar_hs = '1' or (int_gamma_lut_table_write = '1' and WVALID  = '1') else '0';
    int_gamma_lut_table_we1 <= '1' when int_gamma_lut_table_write = '1' and w_hs = '1' else '0';
    int_gamma_lut_table_be1 <= UNSIGNED(WSTRB) when int_gamma_lut_table_we1 = '1' else (others=>'0');
    int_gamma_lut_table_d1 <= UNSIGNED(WDATA);
    -- osd_ram
    int_osd_ram_address0 <= SHIFT_RIGHT(UNSIGNED(osd_ram_address0), 2)(8 downto 0);
    int_osd_ram_ce0      <= osd_ram_ce0;
    osd_ram_q0           <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_osd_ram_q0, TO_INTEGER(int_osd_ram_shift0) * 8)(7 downto 0));
    int_osd_ram_address1 <= raddr(10 downto 2) when ar_hs = '1' else waddr(10 downto 2);
    int_osd_ram_ce1      <= '1' when ar_hs = '1' or (int_osd_ram_write = '1' and WVALID  = '1') else '0';
    int_osd_ram_we1      <= '1' when int_osd_ram_write = '1' and w_hs = '1' else '0';
    int_osd_ram_be1      <= UNSIGNED(WSTRB) when int_osd_ram_we1 = '1' else (others=>'0');
    int_osd_ram_d1       <= UNSIGNED(WDATA);
    -- stat_ae_out_hist
    int_stat_ae_out_hist_address0 <= UNSIGNED(stat_ae_out_hist_address0);
    int_stat_ae_out_hist_ce0 <= stat_ae_out_hist_ce0;
    int_stat_ae_out_hist_be0 <= (others => stat_ae_out_hist_we0);
    int_stat_ae_out_hist_d0 <= RESIZE(UNSIGNED(stat_ae_out_hist_d0), 40);
    int_stat_ae_out_hist_address1 <= raddr(12 downto 3) when ar_hs = '1' else waddr(12 downto 3);
    int_stat_ae_out_hist_ce1 <= '1' when ar_hs = '1' or (int_stat_ae_out_hist_write = '1' and WVALID  = '1') else '0';
    -- osd_ram_1
    int_osd_ram_1_address0 <= SHIFT_RIGHT(UNSIGNED(osd_ram_1_address0), 2)(8 downto 0);
    int_osd_ram_1_ce0    <= osd_ram_1_ce0;
    osd_ram_1_q0         <= STD_LOGIC_VECTOR(SHIFT_RIGHT(int_osd_ram_1_q0, TO_INTEGER(int_osd_ram_1_shift0) * 8)(7 downto 0));
    int_osd_ram_1_address1 <= raddr(10 downto 2) when ar_hs = '1' else waddr(10 downto 2);
    int_osd_ram_1_ce1    <= '1' when ar_hs = '1' or (int_osd_ram_1_write = '1' and WVALID  = '1') else '0';
    int_osd_ram_1_we1    <= '1' when int_osd_ram_1_write = '1' and w_hs = '1' else '0';
    int_osd_ram_1_be1    <= UNSIGNED(WSTRB) when int_osd_ram_1_we1 = '1' else (others=>'0');
    int_osd_ram_1_d1     <= UNSIGNED(WDATA);

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_bnr_range_weight_table_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_BNR_RANGE_WEIGHT_TABLE_BASE and raddr <= ADDR_BNR_RANGE_WEIGHT_TABLE_HIGH) then
                    int_bnr_range_weight_table_read <= '1';
                else
                    int_bnr_range_weight_table_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_bnr_range_weight_table_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_BNR_RANGE_WEIGHT_TABLE_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_BNR_RANGE_WEIGHT_TABLE_HIGH) then
                    int_bnr_range_weight_table_write <= '1';
                elsif (w_hs = '1') then
                    int_bnr_range_weight_table_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_bnr_range_weight_table_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (bnr_range_weight_table_ce0 = '1') then
                    int_bnr_range_weight_table_shift0 <= UNSIGNED(bnr_range_weight_table_address0(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_isp_cfg_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_ISP_CFG_BASE and raddr <= ADDR_ISP_CFG_HIGH) then
                    int_isp_cfg_read <= '1';
                else
                    int_isp_cfg_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_isp_cfg_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_ISP_CFG_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_ISP_CFG_HIGH) then
                    int_isp_cfg_write <= '1';
                elsif (w_hs = '1') then
                    int_isp_cfg_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_drc_lut_table_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_DRC_LUT_TABLE_BASE and raddr <= ADDR_DRC_LUT_TABLE_HIGH) then
                    int_drc_lut_table_read <= '1';
                else
                    int_drc_lut_table_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_drc_lut_table_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_DRC_LUT_TABLE_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_DRC_LUT_TABLE_HIGH) then
                    int_drc_lut_table_write <= '1';
                elsif (w_hs = '1') then
                    int_drc_lut_table_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_drc_lut_table_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (drc_lut_table_ce0 = '1') then
                    int_drc_lut_table_shift0 <= UNSIGNED(drc_lut_table_address0(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_tdn_alpha_lut_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_TDN_ALPHA_LUT_BASE and raddr <= ADDR_TDN_ALPHA_LUT_HIGH) then
                    int_tdn_alpha_lut_read <= '1';
                else
                    int_tdn_alpha_lut_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_tdn_alpha_lut_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_TDN_ALPHA_LUT_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_TDN_ALPHA_LUT_HIGH) then
                    int_tdn_alpha_lut_write <= '1';
                elsif (w_hs = '1') then
                    int_tdn_alpha_lut_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_tdn_alpha_lut_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (tdn_alpha_lut_ce0 = '1') then
                    int_tdn_alpha_lut_shift0 <= UNSIGNED(tdn_alpha_lut_address0(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ynr_range_weight_table_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_YNR_RANGE_WEIGHT_TABLE_BASE and raddr <= ADDR_YNR_RANGE_WEIGHT_TABLE_HIGH) then
                    int_ynr_range_weight_table_read <= '1';
                else
                    int_ynr_range_weight_table_read <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ynr_range_weight_table_write <= '0';
            elsif (ACLK_EN = '1') then
                if (aw_hs = '1' and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) >= ADDR_YNR_RANGE_WEIGHT_TABLE_BASE and UNSIGNED(AWADDR(ADDR_BITS-1 downto 0)) <= ADDR_YNR_RANGE_WEIGHT_TABLE_HIGH) then
                    int_ynr_range_weight_table_write <= '1';
                elsif (w_hs = '1') then
                    int_ynr_range_weight_table_write <= '0';
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_ynr_range_weight_table_shift0 <= (others=>'0');
            elsif (ACLK_EN = '1') then
                if (ynr_range_weight_table_ce0 = '1') then
                    int_ynr_range_weight_table_shift0 <= UNSIGNED(ynr_range_weight_table_address0(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_stat_out_read <= '0';
            elsif (ACLK_EN = '1') then
                if (ar_hs = '1' and raddr >= ADDR_STAT_OUT_BASE and raddr <= ADDR_STAT_OUT_HIGH) then
                    int_stat_out_read <= '1';
                else
                    int_stat_out_read <= '0';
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


