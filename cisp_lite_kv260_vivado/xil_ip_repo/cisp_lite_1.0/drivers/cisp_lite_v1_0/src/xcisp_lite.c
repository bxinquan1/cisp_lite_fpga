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

u32 XCisp_lite_Get_bnr_range_weight_table_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_RANGE_WEIGHT_TABLE_BASE);
}

u32 XCisp_lite_Get_bnr_range_weight_table_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_RANGE_WEIGHT_TABLE_HIGH);
}

u32 XCisp_lite_Get_bnr_range_weight_table_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_BNR_RANGE_WEIGHT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_BNR_RANGE_WEIGHT_TABLE_BASE + 1);
}

u32 XCisp_lite_Get_bnr_range_weight_table_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_BNR_RANGE_WEIGHT_TABLE;
}

u32 XCisp_lite_Get_bnr_range_weight_table_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_BNR_RANGE_WEIGHT_TABLE;
}

u32 XCisp_lite_Write_bnr_range_weight_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_BNR_RANGE_WEIGHT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_BNR_RANGE_WEIGHT_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_RANGE_WEIGHT_TABLE_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_bnr_range_weight_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_BNR_RANGE_WEIGHT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_BNR_RANGE_WEIGHT_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_RANGE_WEIGHT_TABLE_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_bnr_range_weight_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_BNR_RANGE_WEIGHT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_BNR_RANGE_WEIGHT_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_RANGE_WEIGHT_TABLE_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_bnr_range_weight_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_BNR_RANGE_WEIGHT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_BNR_RANGE_WEIGHT_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_BNR_RANGE_WEIGHT_TABLE_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_isp_cfg_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_ISP_CFG_BASE);
}

u32 XCisp_lite_Get_isp_cfg_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_ISP_CFG_HIGH);
}

u32 XCisp_lite_Get_isp_cfg_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_ISP_CFG_HIGH - XCISP_LITE_CTRL_ADDR_ISP_CFG_BASE + 1);
}

u32 XCisp_lite_Get_isp_cfg_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_ISP_CFG;
}

u32 XCisp_lite_Get_isp_cfg_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_ISP_CFG;
}

u32 XCisp_lite_Write_isp_cfg_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_ISP_CFG_HIGH - XCISP_LITE_CTRL_ADDR_ISP_CFG_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_ISP_CFG_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_isp_cfg_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_ISP_CFG_HIGH - XCISP_LITE_CTRL_ADDR_ISP_CFG_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_ISP_CFG_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_isp_cfg_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_ISP_CFG_HIGH - XCISP_LITE_CTRL_ADDR_ISP_CFG_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_ISP_CFG_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_isp_cfg_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_ISP_CFG_HIGH - XCISP_LITE_CTRL_ADDR_ISP_CFG_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_ISP_CFG_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_drc_lut_table_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_DRC_LUT_TABLE_BASE);
}

u32 XCisp_lite_Get_drc_lut_table_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_DRC_LUT_TABLE_HIGH);
}

u32 XCisp_lite_Get_drc_lut_table_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_DRC_LUT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_DRC_LUT_TABLE_BASE + 1);
}

u32 XCisp_lite_Get_drc_lut_table_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_DRC_LUT_TABLE;
}

u32 XCisp_lite_Get_drc_lut_table_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_DRC_LUT_TABLE;
}

u32 XCisp_lite_Write_drc_lut_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_DRC_LUT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_DRC_LUT_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_DRC_LUT_TABLE_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_drc_lut_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_DRC_LUT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_DRC_LUT_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_DRC_LUT_TABLE_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_drc_lut_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_DRC_LUT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_DRC_LUT_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_DRC_LUT_TABLE_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_drc_lut_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_DRC_LUT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_DRC_LUT_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_DRC_LUT_TABLE_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_tdn_alpha_lut_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_TDN_ALPHA_LUT_BASE);
}

u32 XCisp_lite_Get_tdn_alpha_lut_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_TDN_ALPHA_LUT_HIGH);
}

u32 XCisp_lite_Get_tdn_alpha_lut_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_TDN_ALPHA_LUT_HIGH - XCISP_LITE_CTRL_ADDR_TDN_ALPHA_LUT_BASE + 1);
}

u32 XCisp_lite_Get_tdn_alpha_lut_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_TDN_ALPHA_LUT;
}

u32 XCisp_lite_Get_tdn_alpha_lut_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_TDN_ALPHA_LUT;
}

u32 XCisp_lite_Write_tdn_alpha_lut_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_TDN_ALPHA_LUT_HIGH - XCISP_LITE_CTRL_ADDR_TDN_ALPHA_LUT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_TDN_ALPHA_LUT_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_tdn_alpha_lut_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_TDN_ALPHA_LUT_HIGH - XCISP_LITE_CTRL_ADDR_TDN_ALPHA_LUT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_TDN_ALPHA_LUT_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_tdn_alpha_lut_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_TDN_ALPHA_LUT_HIGH - XCISP_LITE_CTRL_ADDR_TDN_ALPHA_LUT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_TDN_ALPHA_LUT_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_tdn_alpha_lut_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_TDN_ALPHA_LUT_HIGH - XCISP_LITE_CTRL_ADDR_TDN_ALPHA_LUT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_TDN_ALPHA_LUT_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_ynr_range_weight_table_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_RANGE_WEIGHT_TABLE_BASE);
}

u32 XCisp_lite_Get_ynr_range_weight_table_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_RANGE_WEIGHT_TABLE_HIGH);
}

u32 XCisp_lite_Get_ynr_range_weight_table_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_YNR_RANGE_WEIGHT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_YNR_RANGE_WEIGHT_TABLE_BASE + 1);
}

u32 XCisp_lite_Get_ynr_range_weight_table_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_YNR_RANGE_WEIGHT_TABLE;
}

u32 XCisp_lite_Get_ynr_range_weight_table_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_YNR_RANGE_WEIGHT_TABLE;
}

u32 XCisp_lite_Write_ynr_range_weight_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_YNR_RANGE_WEIGHT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_YNR_RANGE_WEIGHT_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_RANGE_WEIGHT_TABLE_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_ynr_range_weight_table_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_YNR_RANGE_WEIGHT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_YNR_RANGE_WEIGHT_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_RANGE_WEIGHT_TABLE_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_ynr_range_weight_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_YNR_RANGE_WEIGHT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_YNR_RANGE_WEIGHT_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_RANGE_WEIGHT_TABLE_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_ynr_range_weight_table_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_YNR_RANGE_WEIGHT_TABLE_HIGH - XCISP_LITE_CTRL_ADDR_YNR_RANGE_WEIGHT_TABLE_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_YNR_RANGE_WEIGHT_TABLE_BASE + offset + i);
    }
    return length;
}

u32 XCisp_lite_Get_stat_out_BaseAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_OUT_BASE);
}

u32 XCisp_lite_Get_stat_out_HighAddress(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_OUT_HIGH);
}

u32 XCisp_lite_Get_stat_out_TotalBytes(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XCISP_LITE_CTRL_ADDR_STAT_OUT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_OUT_BASE + 1);
}

u32 XCisp_lite_Get_stat_out_BitWidth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_WIDTH_STAT_OUT;
}

u32 XCisp_lite_Get_stat_out_Depth(XCisp_lite *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCISP_LITE_CTRL_DEPTH_STAT_OUT;
}

u32 XCisp_lite_Write_stat_out_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_OUT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_OUT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_OUT_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_out_Words(XCisp_lite *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XCISP_LITE_CTRL_ADDR_STAT_OUT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_OUT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_OUT_BASE + (offset + i)*4);
    }
    return length;
}

u32 XCisp_lite_Write_stat_out_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_OUT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_OUT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_OUT_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XCisp_lite_Read_stat_out_Bytes(XCisp_lite *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XCISP_LITE_CTRL_ADDR_STAT_OUT_HIGH - XCISP_LITE_CTRL_ADDR_STAT_OUT_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Ctrl_BaseAddress + XCISP_LITE_CTRL_ADDR_STAT_OUT_BASE + offset + i);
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

