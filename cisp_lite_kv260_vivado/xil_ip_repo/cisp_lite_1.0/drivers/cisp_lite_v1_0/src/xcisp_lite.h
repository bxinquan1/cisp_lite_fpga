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

u32 XCisp_lite_Get_bnr_color_weight_table_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_color_weight_table_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_color_weight_table_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_color_weight_table_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_bnr_color_weight_table_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_bnr_color_weight_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_bnr_color_weight_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_bnr_color_weight_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_bnr_color_weight_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_isp_cfg_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_isp_cfg_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_isp_cfg_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_isp_cfg_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_isp_cfg_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_isp_cfg_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_isp_cfg_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_isp_cfg_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_isp_cfg_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_drc_lut_table_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_drc_lut_table_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_drc_lut_table_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_drc_lut_table_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_drc_lut_table_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_drc_lut_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_drc_lut_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_drc_lut_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_drc_lut_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_ynr_color_weight_table_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ynr_color_weight_table_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ynr_color_weight_table_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ynr_color_weight_table_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_ynr_color_weight_table_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_ynr_color_weight_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_ynr_color_weight_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_ynr_color_weight_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_ynr_color_weight_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_tdn_alpha_lut_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_tdn_alpha_lut_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_tdn_alpha_lut_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_tdn_alpha_lut_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_tdn_alpha_lut_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_tdn_alpha_lut_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_tdn_alpha_lut_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_tdn_alpha_lut_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_tdn_alpha_lut_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_stat_out_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_out_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_out_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_out_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_out_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_stat_out_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_stat_out_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_stat_out_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_stat_out_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_lsc_grid_gain_table_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_lsc_grid_gain_table_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_lsc_grid_gain_table_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_lsc_grid_gain_table_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_lsc_grid_gain_table_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_lsc_grid_gain_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_lsc_grid_gain_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_lsc_grid_gain_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_lsc_grid_gain_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_gamma_lut_table_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_gamma_lut_table_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_gamma_lut_table_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_gamma_lut_table_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_gamma_lut_table_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_gamma_lut_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_gamma_lut_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_gamma_lut_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_gamma_lut_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_osd_ram_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_ram_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_ram_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_ram_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_ram_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_osd_ram_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_osd_ram_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_osd_ram_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_osd_ram_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_stat_ae_out_hist_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_out_hist_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_out_hist_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_out_hist_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_stat_ae_out_hist_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_stat_ae_out_hist_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_stat_ae_out_hist_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_stat_ae_out_hist_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_stat_ae_out_hist_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Get_osd_ram_1_BaseAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_ram_1_HighAddress(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_ram_1_TotalBytes(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_ram_1_BitWidth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Get_osd_ram_1_Depth(XCisp_lite *InstancePtr);
u32 XCisp_lite_Write_osd_ram_1_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Read_osd_ram_1_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length);
u32 XCisp_lite_Write_osd_ram_1_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);
u32 XCisp_lite_Read_osd_ram_1_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length);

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
