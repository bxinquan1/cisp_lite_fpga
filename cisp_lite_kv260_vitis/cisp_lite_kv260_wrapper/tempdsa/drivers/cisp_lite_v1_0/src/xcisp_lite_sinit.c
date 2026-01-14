// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2022.1 (64-bit)
// Tool Version Limit: 2022.04
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// ==============================================================
#ifndef __linux__

#include "xstatus.h"
#include "xparameters.h"
#include "xcisp_lite.h"

extern XCisp_lite_Config XCisp_lite_ConfigTable[];

XCisp_lite_Config *XCisp_lite_LookupConfig(u16 DeviceId) {
	XCisp_lite_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XCISP_LITE_NUM_INSTANCES; Index++) {
		if (XCisp_lite_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XCisp_lite_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XCisp_lite_Initialize(XCisp_lite *InstancePtr, u16 DeviceId) {
	XCisp_lite_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XCisp_lite_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XCisp_lite_CfgInitialize(InstancePtr, ConfigPtr);
}

#endif

