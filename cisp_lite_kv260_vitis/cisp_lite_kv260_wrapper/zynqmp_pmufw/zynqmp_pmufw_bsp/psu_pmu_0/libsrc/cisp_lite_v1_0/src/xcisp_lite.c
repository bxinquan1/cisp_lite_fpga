// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.1 (64-bit)
// Tool Version Limit: 2022.04
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
/***************************** Include Files *********************************/
#include "xcisp_lite.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XCisp_lite_CfgInitialize(XCisp_lite *InstancePtr, XCisp_lite_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Ctrl_BaseAddress = ConfigPtr->Ctrl_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XCisp_lite_Start(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_AP_CTRL) & 0x80;
    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XCisp_lite_IsDone(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XCisp_lite_IsIdle(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XCisp_lite_IsReady(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XCisp_lite_EnableAutoRestart(XCisp_lite *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_AP_CTRL, 0x80);
}

void XCisp_lite_DisableAutoRestart(XCisp_lite *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_AP_CTRL, 0);
}

void XCisp_lite_Set_bayer(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_BAYER_DATA, Data);
}

u32 XCisp_lite_Get_bayer(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_BAYER_DATA);
    return Data;
}

void XCisp_lite_Set_width(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_WIDTH_DATA, Data);
}

u32 XCisp_lite_Get_width(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_WIDTH_DATA);
    return Data;
}

void XCisp_lite_Set_height(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_HEIGHT_DATA, Data);
}

u32 XCisp_lite_Get_height(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_HEIGHT_DATA);
    return Data;
}

void XCisp_lite_Set_enable(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_ENABLE_DATA, Data);
}

u32 XCisp_lite_Get_enable(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_ENABLE_DATA);
    return Data;
}

void XCisp_lite_Set_dpc_threshold(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_DPC_THRESHOLD_DATA, Data);
}

u32 XCisp_lite_Get_dpc_threshold(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_DPC_THRESHOLD_DATA);
    return Data;
}

void XCisp_lite_Set_dgain_gain(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_DGAIN_GAIN_DATA, Data);
}

u32 XCisp_lite_Get_dgain_gain(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_DGAIN_GAIN_DATA);
    return Data;
}

void XCisp_lite_Set_lsc_grid_width(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_LSC_GRID_WIDTH_DATA, Data);
}

u32 XCisp_lite_Get_lsc_grid_width(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_LSC_GRID_WIDTH_DATA);
    return Data;
}

void XCisp_lite_Set_lsc_grid_height(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_LSC_GRID_HEIGHT_DATA, Data);
}

u32 XCisp_lite_Get_lsc_grid_height(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_LSC_GRID_HEIGHT_DATA);
    return Data;
}

void XCisp_lite_Set_lsc_grid_width_mul(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_LSC_GRID_WIDTH_MUL_DATA, Data);
}

u32 XCisp_lite_Get_lsc_grid_width_mul(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_LSC_GRID_WIDTH_MUL_DATA);
    return Data;
}

void XCisp_lite_Set_lsc_grid_width_rshift(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_LSC_GRID_WIDTH_RSHIFT_DATA, Data);
}

u32 XCisp_lite_Get_lsc_grid_width_rshift(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_LSC_GRID_WIDTH_RSHIFT_DATA);
    return Data;
}

void XCisp_lite_Set_lsc_grid_height_mul(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_LSC_GRID_HEIGHT_MUL_DATA, Data);
}

u32 XCisp_lite_Get_lsc_grid_height_mul(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_LSC_GRID_HEIGHT_MUL_DATA);
    return Data;
}

void XCisp_lite_Set_lsc_grid_height_rshift(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_LSC_GRID_HEIGHT_RSHIFT_DATA, Data);
}

u32 XCisp_lite_Get_lsc_grid_height_rshift(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_LSC_GRID_HEIGHT_RSHIFT_DATA);
    return Data;
}

void XCisp_lite_Set_ynr_cnr_level(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_YNR_CNR_LEVEL_DATA, Data);
}

u32 XCisp_lite_Get_ynr_cnr_level(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_YNR_CNR_LEVEL_DATA);
    return Data;
}

void XCisp_lite_Set_ee_strength(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_EE_STRENGTH_DATA, Data);
}

u32 XCisp_lite_Get_ee_strength(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_EE_STRENGTH_DATA);
    return Data;
}

void XCisp_lite_Set_vip_enable(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_VIP_ENABLE_DATA, Data);
}

u32 XCisp_lite_Get_vip_enable(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_VIP_ENABLE_DATA);
    return Data;
}

void XCisp_lite_Set_dscale_h(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_DSCALE_H_DATA, Data);
}

u32 XCisp_lite_Get_dscale_h(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_DSCALE_H_DATA);
    return Data;
}

void XCisp_lite_Set_dscale_v(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_DSCALE_V_DATA, Data);
}

u32 XCisp_lite_Get_dscale_v(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_DSCALE_V_DATA);
    return Data;
}

void XCisp_lite_Set_osd_color_fg(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_OSD_COLOR_FG_DATA, Data);
}

u32 XCisp_lite_Get_osd_color_fg(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_OSD_COLOR_FG_DATA);
    return Data;
}

void XCisp_lite_Set_osd_color_bg(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_OSD_COLOR_BG_DATA, Data);
}

u32 XCisp_lite_Get_osd_color_bg(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_OSD_COLOR_BG_DATA);
    return Data;
}

void XCisp_lite_Set_osd_blend(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_OSD_BLEND_DATA, Data);
}

u32 XCisp_lite_Get_osd_blend(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_OSD_BLEND_DATA);
    return Data;
}

void XCisp_lite_Set_yuv444to422_mode(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_YUV444TO422_MODE_DATA, Data);
}

u32 XCisp_lite_Get_yuv444to422_mode(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_YUV444TO422_MODE_DATA);
    return Data;
}

void XCisp_lite_Set_vip_enable_1(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_VIP_ENABLE_1_DATA, Data);
}

u32 XCisp_lite_Get_vip_enable_1(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_VIP_ENABLE_1_DATA);
    return Data;
}

void XCisp_lite_Set_dscale_h_1(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_DSCALE_H_1_DATA, Data);
}

u32 XCisp_lite_Get_dscale_h_1(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_DSCALE_H_1_DATA);
    return Data;
}

void XCisp_lite_Set_dscale_v_1(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_DSCALE_V_1_DATA, Data);
}

u32 XCisp_lite_Get_dscale_v_1(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_DSCALE_V_1_DATA);
    return Data;
}

void XCisp_lite_Set_osd_color_fg_1(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_OSD_COLOR_FG_1_DATA, Data);
}

u32 XCisp_lite_Get_osd_color_fg_1(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_OSD_COLOR_FG_1_DATA);
    return Data;
}

void XCisp_lite_Set_osd_color_bg_1(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_OSD_COLOR_BG_1_DATA, Data);
}

u32 XCisp_lite_Get_osd_color_bg_1(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_OSD_COLOR_BG_1_DATA);
    return Data;
}

void XCisp_lite_Set_osd_blend_1(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_OSD_BLEND_1_DATA, Data);
}

u32 XCisp_lite_Get_osd_blend_1(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_OSD_BLEND_1_DATA);
    return Data;
}

void XCisp_lite_Set_yuv444to422_mode_1(XCisp_lite *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_YUV444TO422_MODE_1_DATA, Data);
}

u32 XCisp_lite_Get_yuv444to422_mode_1(XCisp_lite *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_YUV444TO422_MODE_1_DATA);
    return Data;
}

u32 XCisp_lite_Get_blc_black_val_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BLC_BLACK_VAL_BASE);
}

u32 XCisp_lite_Get_blc_black_val_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BLC_BLACK_VAL_HIGH);
}

u32 XCisp_lite_Get_blc_black_val_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_BLC_BLACK_VAL_HIGH - XCISP_LITE_CTRL_ADDR_BLC_BLACK_VAL_BASE + 1);
}

u32 XCisp_lite_Get_blc_black_val_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_BLC_BLACK_VAL;
}

u32 XCisp_lite_Get_blc_black_val_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_BLC_BLACK_VAL;
}

u32 XCisp_lite_Write_blc_black_val_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_BLC_BLACK_VAL_HIGH - XCISP_LITE_CTRL_ADDR_BLC_BLACK_VAL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BLC_BLACK_VAL_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_blc_black_val_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_BLC_BLACK_VAL_HIGH - XCISP_LITE_CTRL_ADDR_BLC_BLACK_VAL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BLC_BLACK_VAL_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_blc_black_val_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_BLC_BLACK_VAL_HIGH - XCISP_LITE_CTRL_ADDR_BLC_BLACK_VAL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BLC_BLACK_VAL_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_blc_black_val_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_BLC_BLACK_VAL_HIGH - XCISP_LITE_CTRL_ADDR_BLC_BLACK_VAL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BLC_BLACK_VAL_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_blc_mul_coeff_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BLC_MUL_COEFF_BASE);
}

u32 XCisp_lite_Get_blc_mul_coeff_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BLC_MUL_COEFF_HIGH);
}

u32 XCisp_lite_Get_blc_mul_coeff_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_BLC_MUL_COEFF_HIGH - XCISP_LITE_CTRL_ADDR_BLC_MUL_COEFF_BASE + 1);
}

u32 XCisp_lite_Get_blc_mul_coeff_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_BLC_MUL_COEFF;
}

u32 XCisp_lite_Get_blc_mul_coeff_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_BLC_MUL_COEFF;
}

u32 XCisp_lite_Write_blc_mul_coeff_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_BLC_MUL_COEFF_HIGH - XCISP_LITE_CTRL_ADDR_BLC_MUL_COEFF_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BLC_MUL_COEFF_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_blc_mul_coeff_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_BLC_MUL_COEFF_HIGH - XCISP_LITE_CTRL_ADDR_BLC_MUL_COEFF_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BLC_MUL_COEFF_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_blc_mul_coeff_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_BLC_MUL_COEFF_HIGH - XCISP_LITE_CTRL_ADDR_BLC_MUL_COEFF_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BLC_MUL_COEFF_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_blc_mul_coeff_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_BLC_MUL_COEFF_HIGH - XCISP_LITE_CTRL_ADDR_BLC_MUL_COEFF_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BLC_MUL_COEFF_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_bnr_space_kernel_2_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_2_BASE);
}

u32 XCisp_lite_Get_bnr_space_kernel_2_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_2_HIGH);
}

u32 XCisp_lite_Get_bnr_space_kernel_2_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_2_HIGH - XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_2_BASE + 1);
}

u32 XCisp_lite_Get_bnr_space_kernel_2_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_BNR_SPACE_KERNEL_2;
}

u32 XCisp_lite_Get_bnr_space_kernel_2_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_BNR_SPACE_KERNEL_2;
}

u32 XCisp_lite_Write_bnr_space_kernel_2_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_2_HIGH - XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_2_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_2_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_bnr_space_kernel_2_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_2_HIGH - XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_2_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_2_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_bnr_space_kernel_2_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_2_HIGH - XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_2_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_2_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_bnr_space_kernel_2_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_2_HIGH - XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_2_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_2_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_bnr_space_kernel_1_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_1_BASE);
}

u32 XCisp_lite_Get_bnr_space_kernel_1_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_1_HIGH);
}

u32 XCisp_lite_Get_bnr_space_kernel_1_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_1_HIGH - XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_1_BASE + 1);
}

u32 XCisp_lite_Get_bnr_space_kernel_1_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_BNR_SPACE_KERNEL_1;
}

u32 XCisp_lite_Get_bnr_space_kernel_1_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_BNR_SPACE_KERNEL_1;
}

u32 XCisp_lite_Write_bnr_space_kernel_1_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_1_HIGH - XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_1_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_bnr_space_kernel_1_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_1_HIGH - XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_1_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_bnr_space_kernel_1_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_1_HIGH - XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_1_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_bnr_space_kernel_1_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_1_HIGH - XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_SPACE_KERNEL_1_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_bnr_color_curve_x_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_X_BASE);
}

u32 XCisp_lite_Get_bnr_color_curve_x_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_X_HIGH);
}

u32 XCisp_lite_Get_bnr_color_curve_x_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_X_HIGH - XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_X_BASE + 1);
}

u32 XCisp_lite_Get_bnr_color_curve_x_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_BNR_COLOR_CURVE_X;
}

u32 XCisp_lite_Get_bnr_color_curve_x_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_BNR_COLOR_CURVE_X;
}

u32 XCisp_lite_Write_bnr_color_curve_x_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_X_HIGH - XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_X_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_X_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_bnr_color_curve_x_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_X_HIGH - XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_X_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_X_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_bnr_color_curve_x_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_X_HIGH - XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_X_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_X_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_bnr_color_curve_x_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_X_HIGH - XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_X_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_X_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_bnr_color_curve_y_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_Y_BASE);
}

u32 XCisp_lite_Get_bnr_color_curve_y_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_Y_HIGH);
}

u32 XCisp_lite_Get_bnr_color_curve_y_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_Y_HIGH - XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_Y_BASE + 1);
}

u32 XCisp_lite_Get_bnr_color_curve_y_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_BNR_COLOR_CURVE_Y;
}

u32 XCisp_lite_Get_bnr_color_curve_y_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_BNR_COLOR_CURVE_Y;
}

u32 XCisp_lite_Write_bnr_color_curve_y_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_Y_HIGH - XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_Y_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_Y_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_bnr_color_curve_y_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_Y_HIGH - XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_Y_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_Y_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_bnr_color_curve_y_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_Y_HIGH - XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_Y_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_Y_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_bnr_color_curve_y_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_Y_HIGH - XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_Y_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_COLOR_CURVE_Y_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_stat_ae_rect_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_RECT_BASE);
}

u32 XCisp_lite_Get_stat_ae_rect_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_RECT_HIGH);
}

u32 XCisp_lite_Get_stat_ae_rect_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_STAT_AE_RECT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_RECT_BASE + 1);
}

u32 XCisp_lite_Get_stat_ae_rect_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_STAT_AE_RECT;
}

u32 XCisp_lite_Get_stat_ae_rect_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_STAT_AE_RECT;
}

u32 XCisp_lite_Write_stat_ae_rect_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_AE_RECT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_RECT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_RECT_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_ae_rect_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_AE_RECT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_RECT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_RECT_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_stat_ae_rect_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_AE_RECT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_RECT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_RECT_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_ae_rect_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_AE_RECT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_RECT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_RECT_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_stat_awb_rect_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_RECT_BASE);
}

u32 XCisp_lite_Get_stat_awb_rect_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_RECT_HIGH);
}

u32 XCisp_lite_Get_stat_awb_rect_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_STAT_AWB_RECT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_RECT_BASE + 1);
}

u32 XCisp_lite_Get_stat_awb_rect_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_STAT_AWB_RECT;
}

u32 XCisp_lite_Get_stat_awb_rect_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_STAT_AWB_RECT;
}

u32 XCisp_lite_Write_stat_awb_rect_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_AWB_RECT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_RECT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_RECT_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_awb_rect_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_AWB_RECT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_RECT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_RECT_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_stat_awb_rect_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_AWB_RECT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_RECT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_RECT_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_awb_rect_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_AWB_RECT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_RECT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_RECT_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_stat_awb_min_val_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_MIN_VAL_BASE);
}

u32 XCisp_lite_Get_stat_awb_min_val_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_MIN_VAL_HIGH);
}

u32 XCisp_lite_Get_stat_awb_min_val_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_STAT_AWB_MIN_VAL_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_MIN_VAL_BASE + 1);
}

u32 XCisp_lite_Get_stat_awb_min_val_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_STAT_AWB_MIN_VAL;
}

u32 XCisp_lite_Get_stat_awb_min_val_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_STAT_AWB_MIN_VAL;
}

u32 XCisp_lite_Write_stat_awb_min_val_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_AWB_MIN_VAL_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_MIN_VAL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_MIN_VAL_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_awb_min_val_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_AWB_MIN_VAL_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_MIN_VAL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_MIN_VAL_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_stat_awb_min_val_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_AWB_MIN_VAL_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_MIN_VAL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_MIN_VAL_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_awb_min_val_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_AWB_MIN_VAL_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_MIN_VAL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_MIN_VAL_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_stat_ae_out_cnt_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_CNT_BASE);
}

u32 XCisp_lite_Get_stat_ae_out_cnt_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_CNT_HIGH);
}

u32 XCisp_lite_Get_stat_ae_out_cnt_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_CNT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_CNT_BASE + 1);
}

u32 XCisp_lite_Get_stat_ae_out_cnt_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_STAT_AE_OUT_CNT;
}

u32 XCisp_lite_Get_stat_ae_out_cnt_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_STAT_AE_OUT_CNT;
}

u32 XCisp_lite_Write_stat_ae_out_cnt_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_CNT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_CNT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_CNT_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_ae_out_cnt_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_CNT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_CNT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_CNT_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_stat_ae_out_cnt_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_CNT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_CNT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_CNT_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_ae_out_cnt_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_CNT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_CNT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_CNT_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_stat_ae_out_sum_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_SUM_BASE);
}

u32 XCisp_lite_Get_stat_ae_out_sum_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_SUM_HIGH);
}

u32 XCisp_lite_Get_stat_ae_out_sum_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_SUM_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_SUM_BASE + 1);
}

u32 XCisp_lite_Get_stat_ae_out_sum_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_STAT_AE_OUT_SUM;
}

u32 XCisp_lite_Get_stat_ae_out_sum_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_STAT_AE_OUT_SUM;
}

u32 XCisp_lite_Write_stat_ae_out_sum_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_SUM_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_SUM_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_SUM_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_ae_out_sum_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_SUM_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_SUM_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_SUM_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_stat_ae_out_sum_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_SUM_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_SUM_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_SUM_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_ae_out_sum_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_SUM_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_SUM_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_SUM_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_stat_awb_max_val_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_MAX_VAL_BASE);
}

u32 XCisp_lite_Get_stat_awb_max_val_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_MAX_VAL_HIGH);
}

u32 XCisp_lite_Get_stat_awb_max_val_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_STAT_AWB_MAX_VAL_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_MAX_VAL_BASE + 1);
}

u32 XCisp_lite_Get_stat_awb_max_val_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_STAT_AWB_MAX_VAL;
}

u32 XCisp_lite_Get_stat_awb_max_val_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_STAT_AWB_MAX_VAL;
}

u32 XCisp_lite_Write_stat_awb_max_val_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_AWB_MAX_VAL_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_MAX_VAL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_MAX_VAL_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_awb_max_val_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_AWB_MAX_VAL_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_MAX_VAL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_MAX_VAL_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_stat_awb_max_val_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_AWB_MAX_VAL_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_MAX_VAL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_MAX_VAL_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_awb_max_val_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_AWB_MAX_VAL_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_MAX_VAL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_MAX_VAL_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_wb_gain_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_WB_GAIN_BASE);
}

u32 XCisp_lite_Get_wb_gain_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_WB_GAIN_HIGH);
}

u32 XCisp_lite_Get_wb_gain_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_WB_GAIN_HIGH - XCISP_LITE_CTRL_ADDR_WB_GAIN_BASE + 1);
}

u32 XCisp_lite_Get_wb_gain_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_WB_GAIN;
}

u32 XCisp_lite_Get_wb_gain_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_WB_GAIN;
}

u32 XCisp_lite_Write_wb_gain_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_WB_GAIN_HIGH - XCISP_LITE_CTRL_ADDR_WB_GAIN_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_WB_GAIN_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_wb_gain_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_WB_GAIN_HIGH - XCISP_LITE_CTRL_ADDR_WB_GAIN_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_WB_GAIN_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_wb_gain_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_WB_GAIN_HIGH - XCISP_LITE_CTRL_ADDR_WB_GAIN_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_WB_GAIN_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_wb_gain_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_WB_GAIN_HIGH - XCISP_LITE_CTRL_ADDR_WB_GAIN_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_WB_GAIN_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_ccm_offset_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CCM_OFFSET_BASE);
}

u32 XCisp_lite_Get_ccm_offset_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CCM_OFFSET_HIGH);
}

u32 XCisp_lite_Get_ccm_offset_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_CCM_OFFSET_HIGH - XCISP_LITE_CTRL_ADDR_CCM_OFFSET_BASE + 1);
}

u32 XCisp_lite_Get_ccm_offset_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_CCM_OFFSET;
}

u32 XCisp_lite_Get_ccm_offset_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_CCM_OFFSET;
}

u32 XCisp_lite_Write_ccm_offset_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_CCM_OFFSET_HIGH - XCISP_LITE_CTRL_ADDR_CCM_OFFSET_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CCM_OFFSET_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_ccm_offset_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_CCM_OFFSET_HIGH - XCISP_LITE_CTRL_ADDR_CCM_OFFSET_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CCM_OFFSET_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_ccm_offset_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_CCM_OFFSET_HIGH - XCISP_LITE_CTRL_ADDR_CCM_OFFSET_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CCM_OFFSET_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_ccm_offset_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_CCM_OFFSET_HIGH - XCISP_LITE_CTRL_ADDR_CCM_OFFSET_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CCM_OFFSET_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_stat_awb_out_cnt_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_CNT_BASE);
}

u32 XCisp_lite_Get_stat_awb_out_cnt_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_CNT_HIGH);
}

u32 XCisp_lite_Get_stat_awb_out_cnt_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_CNT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_CNT_BASE + 1);
}

u32 XCisp_lite_Get_stat_awb_out_cnt_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_STAT_AWB_OUT_CNT;
}

u32 XCisp_lite_Get_stat_awb_out_cnt_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_STAT_AWB_OUT_CNT;
}

u32 XCisp_lite_Write_stat_awb_out_cnt_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_CNT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_CNT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_CNT_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_awb_out_cnt_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_CNT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_CNT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_CNT_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_stat_awb_out_cnt_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_CNT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_CNT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_CNT_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_awb_out_cnt_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_CNT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_CNT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_CNT_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_stat_awb_out_sum_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_SUM_BASE);
}

u32 XCisp_lite_Get_stat_awb_out_sum_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_SUM_HIGH);
}

u32 XCisp_lite_Get_stat_awb_out_sum_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_SUM_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_SUM_BASE + 1);
}

u32 XCisp_lite_Get_stat_awb_out_sum_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_STAT_AWB_OUT_SUM;
}

u32 XCisp_lite_Get_stat_awb_out_sum_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_STAT_AWB_OUT_SUM;
}

u32 XCisp_lite_Write_stat_awb_out_sum_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_SUM_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_SUM_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_SUM_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_awb_out_sum_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_SUM_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_SUM_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_SUM_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_stat_awb_out_sum_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_SUM_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_SUM_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_SUM_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_awb_out_sum_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_SUM_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_SUM_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AWB_OUT_SUM_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_ccm_matrix_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CCM_MATRIX_BASE);
}

u32 XCisp_lite_Get_ccm_matrix_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CCM_MATRIX_HIGH);
}

u32 XCisp_lite_Get_ccm_matrix_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_CCM_MATRIX_HIGH - XCISP_LITE_CTRL_ADDR_CCM_MATRIX_BASE + 1);
}

u32 XCisp_lite_Get_ccm_matrix_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_CCM_MATRIX;
}

u32 XCisp_lite_Get_ccm_matrix_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_CCM_MATRIX;
}

u32 XCisp_lite_Write_ccm_matrix_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_CCM_MATRIX_HIGH - XCISP_LITE_CTRL_ADDR_CCM_MATRIX_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CCM_MATRIX_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_ccm_matrix_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_CCM_MATRIX_HIGH - XCISP_LITE_CTRL_ADDR_CCM_MATRIX_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CCM_MATRIX_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_ccm_matrix_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_CCM_MATRIX_HIGH - XCISP_LITE_CTRL_ADDR_CCM_MATRIX_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CCM_MATRIX_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_ccm_matrix_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_CCM_MATRIX_HIGH - XCISP_LITE_CTRL_ADDR_CCM_MATRIX_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CCM_MATRIX_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_ynr_color_curve_x_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_X_BASE);
}

u32 XCisp_lite_Get_ynr_color_curve_x_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_X_HIGH);
}

u32 XCisp_lite_Get_ynr_color_curve_x_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_X_HIGH - XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_X_BASE + 1);
}

u32 XCisp_lite_Get_ynr_color_curve_x_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_YNR_COLOR_CURVE_X;
}

u32 XCisp_lite_Get_ynr_color_curve_x_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_YNR_COLOR_CURVE_X;
}

u32 XCisp_lite_Write_ynr_color_curve_x_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_X_HIGH - XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_X_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_X_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_ynr_color_curve_x_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_X_HIGH - XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_X_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_X_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_ynr_color_curve_x_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_X_HIGH - XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_X_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_X_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_ynr_color_curve_x_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_X_HIGH - XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_X_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_X_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_ynr_color_curve_y_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_Y_BASE);
}

u32 XCisp_lite_Get_ynr_color_curve_y_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_Y_HIGH);
}

u32 XCisp_lite_Get_ynr_color_curve_y_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_Y_HIGH - XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_Y_BASE + 1);
}

u32 XCisp_lite_Get_ynr_color_curve_y_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_YNR_COLOR_CURVE_Y;
}

u32 XCisp_lite_Get_ynr_color_curve_y_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_YNR_COLOR_CURVE_Y;
}

u32 XCisp_lite_Write_ynr_color_curve_y_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_Y_HIGH - XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_Y_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_Y_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_ynr_color_curve_y_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_Y_HIGH - XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_Y_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_Y_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_ynr_color_curve_y_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_Y_HIGH - XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_Y_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_Y_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_ynr_color_curve_y_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_Y_HIGH - XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_Y_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_COLOR_CURVE_Y_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_ynr_space_kernel_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_SPACE_KERNEL_BASE);
}

u32 XCisp_lite_Get_ynr_space_kernel_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_SPACE_KERNEL_HIGH);
}

u32 XCisp_lite_Get_ynr_space_kernel_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_YNR_SPACE_KERNEL_HIGH - XCISP_LITE_CTRL_ADDR_YNR_SPACE_KERNEL_BASE + 1);
}

u32 XCisp_lite_Get_ynr_space_kernel_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_YNR_SPACE_KERNEL;
}

u32 XCisp_lite_Get_ynr_space_kernel_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_YNR_SPACE_KERNEL;
}

u32 XCisp_lite_Write_ynr_space_kernel_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_YNR_SPACE_KERNEL_HIGH - XCISP_LITE_CTRL_ADDR_YNR_SPACE_KERNEL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_SPACE_KERNEL_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_ynr_space_kernel_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_YNR_SPACE_KERNEL_HIGH - XCISP_LITE_CTRL_ADDR_YNR_SPACE_KERNEL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_SPACE_KERNEL_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_ynr_space_kernel_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_YNR_SPACE_KERNEL_HIGH - XCISP_LITE_CTRL_ADDR_YNR_SPACE_KERNEL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_SPACE_KERNEL_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_ynr_space_kernel_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_YNR_SPACE_KERNEL_HIGH - XCISP_LITE_CTRL_ADDR_YNR_SPACE_KERNEL_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_SPACE_KERNEL_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_crop_rect_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CROP_RECT_BASE);
}

u32 XCisp_lite_Get_crop_rect_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CROP_RECT_HIGH);
}

u32 XCisp_lite_Get_crop_rect_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_CROP_RECT_HIGH - XCISP_LITE_CTRL_ADDR_CROP_RECT_BASE + 1);
}

u32 XCisp_lite_Get_crop_rect_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_CROP_RECT;
}

u32 XCisp_lite_Get_crop_rect_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_CROP_RECT;
}

u32 XCisp_lite_Write_crop_rect_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_CROP_RECT_HIGH - XCISP_LITE_CTRL_ADDR_CROP_RECT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CROP_RECT_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_crop_rect_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_CROP_RECT_HIGH - XCISP_LITE_CTRL_ADDR_CROP_RECT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CROP_RECT_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_crop_rect_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_CROP_RECT_HIGH - XCISP_LITE_CTRL_ADDR_CROP_RECT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CROP_RECT_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_crop_rect_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_CROP_RECT_HIGH - XCISP_LITE_CTRL_ADDR_CROP_RECT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CROP_RECT_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_osd_rect_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RECT_BASE);
}

u32 XCisp_lite_Get_osd_rect_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RECT_HIGH);
}

u32 XCisp_lite_Get_osd_rect_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_OSD_RECT_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RECT_BASE + 1);
}

u32 XCisp_lite_Get_osd_rect_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_OSD_RECT;
}

u32 XCisp_lite_Get_osd_rect_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_OSD_RECT;
}

u32 XCisp_lite_Write_osd_rect_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_OSD_RECT_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RECT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RECT_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_osd_rect_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_OSD_RECT_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RECT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RECT_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_osd_rect_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_OSD_RECT_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RECT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RECT_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_osd_rect_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_OSD_RECT_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RECT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RECT_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_crop_rect_1_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CROP_RECT_1_BASE);
}

u32 XCisp_lite_Get_crop_rect_1_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CROP_RECT_1_HIGH);
}

u32 XCisp_lite_Get_crop_rect_1_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_CROP_RECT_1_HIGH - XCISP_LITE_CTRL_ADDR_CROP_RECT_1_BASE + 1);
}

u32 XCisp_lite_Get_crop_rect_1_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_CROP_RECT_1;
}

u32 XCisp_lite_Get_crop_rect_1_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_CROP_RECT_1;
}

u32 XCisp_lite_Write_crop_rect_1_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_CROP_RECT_1_HIGH - XCISP_LITE_CTRL_ADDR_CROP_RECT_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CROP_RECT_1_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_crop_rect_1_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_CROP_RECT_1_HIGH - XCISP_LITE_CTRL_ADDR_CROP_RECT_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CROP_RECT_1_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_crop_rect_1_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_CROP_RECT_1_HIGH - XCISP_LITE_CTRL_ADDR_CROP_RECT_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CROP_RECT_1_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_crop_rect_1_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_CROP_RECT_1_HIGH - XCISP_LITE_CTRL_ADDR_CROP_RECT_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_CROP_RECT_1_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_osd_rect_1_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RECT_1_BASE);
}

u32 XCisp_lite_Get_osd_rect_1_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RECT_1_HIGH);
}

u32 XCisp_lite_Get_osd_rect_1_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_OSD_RECT_1_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RECT_1_BASE + 1);
}

u32 XCisp_lite_Get_osd_rect_1_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_OSD_RECT_1;
}

u32 XCisp_lite_Get_osd_rect_1_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_OSD_RECT_1;
}

u32 XCisp_lite_Write_osd_rect_1_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_OSD_RECT_1_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RECT_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RECT_1_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_osd_rect_1_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_OSD_RECT_1_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RECT_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RECT_1_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_osd_rect_1_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_OSD_RECT_1_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RECT_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RECT_1_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_osd_rect_1_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_OSD_RECT_1_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RECT_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RECT_1_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_gamma_lut_table_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_BASE);
}

u32 XCisp_lite_Get_gamma_lut_table_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_HIGH);
}

u32 XCisp_lite_Get_gamma_lut_table_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_BASE + 1);
}

u32 XCisp_lite_Get_gamma_lut_table_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_GAMMA_LUT_TABLE;
}

u32 XCisp_lite_Get_gamma_lut_table_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_GAMMA_LUT_TABLE;
}

u32 XCisp_lite_Write_gamma_lut_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_gamma_lut_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_gamma_lut_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_gamma_lut_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_GAMMA_LUT_TABLE_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_lsc_grid_gain_table_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_BASE);
}

u32 XCisp_lite_Get_lsc_grid_gain_table_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_HIGH);
}

u32 XCisp_lite_Get_lsc_grid_gain_table_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_BASE + 1);
}

u32 XCisp_lite_Get_lsc_grid_gain_table_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_LSC_GRID_GAIN_TABLE;
}

u32 XCisp_lite_Get_lsc_grid_gain_table_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_LSC_GRID_GAIN_TABLE;
}

u32 XCisp_lite_Write_lsc_grid_gain_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_lsc_grid_gain_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_lsc_grid_gain_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_lsc_grid_gain_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_LSC_GRID_GAIN_TABLE_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_osd_ram_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RAM_BASE);
}

u32 XCisp_lite_Get_osd_ram_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RAM_HIGH);
}

u32 XCisp_lite_Get_osd_ram_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_OSD_RAM_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RAM_BASE + 1);
}

u32 XCisp_lite_Get_osd_ram_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_OSD_RAM;
}

u32 XCisp_lite_Get_osd_ram_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_OSD_RAM;
}

u32 XCisp_lite_Write_osd_ram_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_OSD_RAM_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RAM_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RAM_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_osd_ram_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_OSD_RAM_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RAM_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RAM_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_osd_ram_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_OSD_RAM_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RAM_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RAM_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_osd_ram_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_OSD_RAM_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RAM_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RAM_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_osd_ram_1_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RAM_1_BASE);
}

u32 XCisp_lite_Get_osd_ram_1_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RAM_1_HIGH);
}

u32 XCisp_lite_Get_osd_ram_1_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_OSD_RAM_1_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RAM_1_BASE + 1);
}

u32 XCisp_lite_Get_osd_ram_1_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_OSD_RAM_1;
}

u32 XCisp_lite_Get_osd_ram_1_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_OSD_RAM_1;
}

u32 XCisp_lite_Write_osd_ram_1_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_OSD_RAM_1_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RAM_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RAM_1_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_osd_ram_1_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_OSD_RAM_1_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RAM_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RAM_1_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_osd_ram_1_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_OSD_RAM_1_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RAM_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RAM_1_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_osd_ram_1_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_OSD_RAM_1_HIGH - XCISP_LITE_CTRL_ADDR_OSD_RAM_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_OSD_RAM_1_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_stat_ae_out_hist_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_BASE);
}

u32 XCisp_lite_Get_stat_ae_out_hist_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_HIGH);
}

u32 XCisp_lite_Get_stat_ae_out_hist_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_BASE + 1);
}

u32 XCisp_lite_Get_stat_ae_out_hist_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_STAT_AE_OUT_HIST;
}

u32 XCisp_lite_Get_stat_ae_out_hist_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_STAT_AE_OUT_HIST;
}

u32 XCisp_lite_Write_stat_ae_out_hist_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_ae_out_hist_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_stat_ae_out_hist_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_ae_out_hist_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_HIGH - XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_AE_OUT_HIST_BASE + offset + i);
    }
    return length;
}

void XCisp_lite_InterruptGlobalEnable(XCisp_lite *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_GIE, 1);
}

void XCisp_lite_InterruptGlobalDisable(XCisp_lite *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_GIE, 0);
}

void XCisp_lite_InterruptEnable(XCisp_lite *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_IER);
    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_IER, Register | Mask);
}

void XCisp_lite_InterruptDisable(XCisp_lite *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_IER);
    XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_IER, Register & (~Mask));
}

void XCisp_lite_InterruptClear(XCisp_lite *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    //XCisp_lite_WriteReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_ISR, Mask);
}

u32 XCisp_lite_InterruptGetEnabled(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_IER);
}

u32 XCisp_lite_InterruptGetStatus(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    // Current Interrupt Clear Behavior is Clear on Read(COR).
    return XCisp_lite_ReadReg(InstancePtr->Ctrl_BaseAddress, XCISP_LITE_CTRL_ADDR_ISR);
}

