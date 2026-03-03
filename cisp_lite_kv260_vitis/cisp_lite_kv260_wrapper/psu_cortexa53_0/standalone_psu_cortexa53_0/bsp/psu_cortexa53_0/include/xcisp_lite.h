// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.1 (64-bit)
// Tool Version Limit: 2022.04
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
#ifndef XCISP_LITE_H
#define XCISP_LITE_H

#ifdef __cplusplus
extern "C" {
#endif

/***************************** Include Files *********************************/
#ifndef __linux__
#include "xil_types.h"
#include "xil_assert.h"
#include "xstatus.h"
#include "xil_io.h"
#else
#include <stdint.h>
#include <assert.h>
#include <dirent.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
#include <stddef.h>
#endif
#include "xcisp_lite_hw.h"

/**************************** Type Definitions ******************************/
#ifdef __linux__
typedef uint8_t u8;
typedef uint16_t u16;
typedef uint32_t u32;
typedef uint64_t u64;
#else
typedef struct {
    u16 DeviceId;
    u64 Ctrl_BaseAddress;
} XCisp_lite_Config;
#endif

typedef struct {
    u64 Ctrl_BaseAddress;
    u32 IsReady;
} XCisp_lite;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XCisp_lite_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XCisp_lite_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XCisp_lite_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XCisp_lite_ReadReg(BaseAddress, RegOffset) \
    *(volatile u32*)((BaseAddress) + (RegOffset))

#define Xil_AssertVoid(expr)    assert(expr)
#define Xil_AssertNonvoid(expr) assert(expr)

#define XST_SUCCESS             0
#define XST_DEVICE_NOT_FOUND    2
#define XST_OPEN_DEVICE_FAILED  3
#define XIL_COMPONENT_IS_READY  1
#endif

/************************** Function Prototypes *****************************/
#ifndef __linux__
int XCisp_lite_Initialize(XCisp_lite *InstancePtr, u16 DeviceId);
XCisp_lite_Config* XCisp_lite_LookupConfig(u16 DeviceId);
int XCisp_lite_CfgInitialize(XCisp_lite *InstancePtr, XCisp_lite_Config *ConfigPtr);
#else
int XCisp_lite_Initialize(XCisp_lite *InstancePtr, const char* InstanceName);
int XCisp_lite_Release(XCisp_lite *InstancePtr);
#endif

void XCisp_lite_Start(XCisp_lite *InstancePtr);
u32 XCisp_lite_IsDone(XCisp_lite *InstancePtr);
u32 XCisp_lite_IsIdle(XCisp_lite *InstancePtr);
u32 XCisp_lite_IsReady(XCisp_lite *InstancePtr);
void XCisp_lite_EnableAutoRestart(XCisp_lite *InstancePtr);
void XCisp_lite_DisableAutoRestart(XCisp_lite *InstancePtr);

void XCisp_lite_Set_bayer(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_bayer(XCisp_lite *InstancePtr);
void XCisp_lite_Set_width(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_width(XCisp_lite *InstancePtr);
void XCisp_lite_Set_height(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_height(XCisp_lite *InstancePtr);
void XCisp_lite_Set_enable(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_enable(XCisp_lite *InstancePtr);
void XCisp_lite_Set_dpc_threshold(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_dpc_threshold(XCisp_lite *InstancePtr);
void XCisp_lite_Set_dgain_gain(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_dgain_gain(XCisp_lite *InstancePtr);
void XCisp_lite_Set_lsc_grid_width(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_lsc_grid_width(XCisp_lite *InstancePtr);
void XCisp_lite_Set_lsc_grid_height(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_lsc_grid_height(XCisp_lite *InstancePtr);
void XCisp_lite_Set_lsc_grid_width_mul(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_lsc_grid_width_mul(XCisp_lite *InstancePtr);
void XCisp_lite_Set_lsc_grid_width_rshift(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_lsc_grid_width_rshift(XCisp_lite *InstancePtr);
void XCisp_lite_Set_lsc_grid_height_mul(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_lsc_grid_height_mul(XCisp_lite *InstancePtr);
void XCisp_lite_Set_lsc_grid_height_rshift(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_lsc_grid_height_rshift(XCisp_lite *InstancePtr);
void XCisp_lite_Set_ynr_cnr_level(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_ynr_cnr_level(XCisp_lite *InstancePtr);
void XCisp_lite_Set_ee_strength(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_ee_strength(XCisp_lite *InstancePtr);
void XCisp_lite_Set_vip_enable(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_vip_enable(XCisp_lite *InstancePtr);
void XCisp_lite_Set_dscale_h(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_dscale_h(XCisp_lite *InstancePtr);
void XCisp_lite_Set_dscale_v(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_dscale_v(XCisp_lite *InstancePtr);
void XCisp_lite_Set_osd_color_fg(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_osd_color_fg(XCisp_lite *InstancePtr);
void XCisp_lite_Set_osd_color_bg(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_osd_color_bg(XCisp_lite *InstancePtr);
void XCisp_lite_Set_osd_blend(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_osd_blend(XCisp_lite *InstancePtr);
void XCisp_lite_Set_yuv444to422_mode(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_yuv444to422_mode(XCisp_lite *InstancePtr);
void XCisp_lite_Set_vip_enable_1(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_vip_enable_1(XCisp_lite *InstancePtr);
void XCisp_lite_Set_dscale_h_1(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_dscale_h_1(XCisp_lite *InstancePtr);
void XCisp_lite_Set_dscale_v_1(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_dscale_v_1(XCisp_lite *InstancePtr);
void XCisp_lite_Set_osd_color_fg_1(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_osd_color_fg_1(XCisp_lite *InstancePtr);
void XCisp_lite_Set_osd_color_bg_1(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_osd_color_bg_1(XCisp_lite *InstancePtr);
void XCisp_lite_Set_osd_blend_1(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_osd_blend_1(XCisp_lite *InstancePtr);
void XCisp_lite_Set_yuv444to422_mode_1(XCisp_lite *InstancePtr, u32 Data);
u32 XCisp_lite_Get_yuv444to422_mode_1(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_blc_black_val_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_blc_black_val_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_blc_black_val_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_blc_black_val_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_blc_black_val_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_blc_black_val_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_blc_black_val_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_blc_black_val_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_blc_black_val_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_blc_mul_coeff_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_blc_mul_coeff_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_blc_mul_coeff_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_blc_mul_coeff_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_blc_mul_coeff_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_blc_mul_coeff_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_blc_mul_coeff_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_blc_mul_coeff_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_blc_mul_coeff_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_bnr_space_kernel_2_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_space_kernel_2_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_space_kernel_2_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_space_kernel_2_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_space_kernel_2_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_bnr_space_kernel_2_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_bnr_space_kernel_2_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_bnr_space_kernel_2_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_bnr_space_kernel_2_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_bnr_space_kernel_1_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_space_kernel_1_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_space_kernel_1_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_space_kernel_1_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_space_kernel_1_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_bnr_space_kernel_1_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_bnr_space_kernel_1_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_bnr_space_kernel_1_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_bnr_space_kernel_1_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_bnr_color_curve_x_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_color_curve_x_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_color_curve_x_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_color_curve_x_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_color_curve_x_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_bnr_color_curve_x_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_bnr_color_curve_x_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_bnr_color_curve_x_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_bnr_color_curve_x_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_bnr_color_curve_y_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_color_curve_y_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_color_curve_y_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_color_curve_y_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_color_curve_y_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_bnr_color_curve_y_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_bnr_color_curve_y_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_bnr_color_curve_y_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_bnr_color_curve_y_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_stat_ae_rect_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_rect_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_rect_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_rect_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_rect_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_stat_ae_rect_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_stat_ae_rect_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_stat_ae_rect_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_stat_ae_rect_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_stat_awb_rect_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_rect_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_rect_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_rect_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_rect_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_stat_awb_rect_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_stat_awb_rect_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_stat_awb_rect_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_stat_awb_rect_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_stat_awb_min_val_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_min_val_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_min_val_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_min_val_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_min_val_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_stat_awb_min_val_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_stat_awb_min_val_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_stat_awb_min_val_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_stat_awb_min_val_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_stat_ae_out_cnt_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_out_cnt_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_out_cnt_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_out_cnt_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_out_cnt_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_stat_ae_out_cnt_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_stat_ae_out_cnt_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_stat_ae_out_cnt_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_stat_ae_out_cnt_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_stat_ae_out_sum_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_out_sum_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_out_sum_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_out_sum_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_out_sum_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_stat_ae_out_sum_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_stat_ae_out_sum_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_stat_ae_out_sum_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_stat_ae_out_sum_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_stat_awb_max_val_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_max_val_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_max_val_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_max_val_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_max_val_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_stat_awb_max_val_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_stat_awb_max_val_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_stat_awb_max_val_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_stat_awb_max_val_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_wb_gain_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_wb_gain_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_wb_gain_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_wb_gain_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_wb_gain_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_wb_gain_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_wb_gain_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_wb_gain_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_wb_gain_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_ccm_offset_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ccm_offset_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ccm_offset_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ccm_offset_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ccm_offset_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_ccm_offset_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_ccm_offset_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_ccm_offset_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_ccm_offset_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_stat_awb_out_cnt_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_out_cnt_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_out_cnt_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_out_cnt_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_out_cnt_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_stat_awb_out_cnt_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_stat_awb_out_cnt_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_stat_awb_out_cnt_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_stat_awb_out_cnt_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_stat_awb_out_sum_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_out_sum_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_out_sum_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_out_sum_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_awb_out_sum_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_stat_awb_out_sum_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_stat_awb_out_sum_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_stat_awb_out_sum_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_stat_awb_out_sum_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_ccm_matrix_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ccm_matrix_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ccm_matrix_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ccm_matrix_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ccm_matrix_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_ccm_matrix_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_ccm_matrix_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_ccm_matrix_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_ccm_matrix_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_ynr_color_curve_x_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ynr_color_curve_x_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ynr_color_curve_x_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ynr_color_curve_x_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ynr_color_curve_x_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_ynr_color_curve_x_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_ynr_color_curve_x_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_ynr_color_curve_x_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_ynr_color_curve_x_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_ynr_color_curve_y_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ynr_color_curve_y_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ynr_color_curve_y_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ynr_color_curve_y_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ynr_color_curve_y_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_ynr_color_curve_y_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_ynr_color_curve_y_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_ynr_color_curve_y_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_ynr_color_curve_y_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_ynr_space_kernel_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ynr_space_kernel_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ynr_space_kernel_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ynr_space_kernel_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ynr_space_kernel_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_ynr_space_kernel_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_ynr_space_kernel_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_ynr_space_kernel_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_ynr_space_kernel_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_crop_rect_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_crop_rect_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_crop_rect_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_crop_rect_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_crop_rect_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_crop_rect_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_crop_rect_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_crop_rect_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_crop_rect_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_osd_rect_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_rect_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_rect_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_rect_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_rect_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_osd_rect_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_osd_rect_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_osd_rect_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_osd_rect_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_crop_rect_1_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_crop_rect_1_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_crop_rect_1_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_crop_rect_1_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_crop_rect_1_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_crop_rect_1_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_crop_rect_1_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_crop_rect_1_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_crop_rect_1_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_osd_rect_1_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_rect_1_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_rect_1_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_rect_1_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_rect_1_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_osd_rect_1_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_osd_rect_1_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_osd_rect_1_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_osd_rect_1_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_gamma_lut_table_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_gamma_lut_table_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_gamma_lut_table_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_gamma_lut_table_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_gamma_lut_table_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_gamma_lut_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_gamma_lut_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_gamma_lut_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_gamma_lut_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_lsc_grid_gain_table_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_lsc_grid_gain_table_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_lsc_grid_gain_table_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_lsc_grid_gain_table_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_lsc_grid_gain_table_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_lsc_grid_gain_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_lsc_grid_gain_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_lsc_grid_gain_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_lsc_grid_gain_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_osd_ram_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_ram_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_ram_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_ram_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_ram_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_osd_ram_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_osd_ram_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_osd_ram_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_osd_ram_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_osd_ram_1_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_ram_1_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_ram_1_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_ram_1_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_ram_1_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_osd_ram_1_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_osd_ram_1_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_osd_ram_1_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_osd_ram_1_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_stat_ae_out_hist_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_out_hist_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_out_hist_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_out_hist_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_out_hist_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_stat_ae_out_hist_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_stat_ae_out_hist_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_stat_ae_out_hist_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_stat_ae_out_hist_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);

void XCisp_lite_InterruptGlobalEnable(XCisp_lite *InstancePtr);
void XCisp_lite_InterruptGlobalDisable(XCisp_lite *InstancePtr);
void XCisp_lite_InterruptEnable(XCisp_lite *InstancePtr, u32 Mask);
void XCisp_lite_InterruptDisable(XCisp_lite *InstancePtr, u32 Mask);
void XCisp_lite_InterruptClear(XCisp_lite *InstancePtr, u32 Mask);
u32 XCisp_lite_InterruptGetEnabled(XCisp_lite *InstancePtr);
u32 XCisp_lite_InterruptGetStatus(XCisp_lite *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
