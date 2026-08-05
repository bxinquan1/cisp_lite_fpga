#include <xil_printf.h>
#include <sleep.h>
#include <stdio.h>

#include "sys_intc.h"
#include "xv_frmbufwr_l2.h"
#include "xv_frmbufrd_l2.h"
#include "isp_pipe.h"
#include "xcisp_lite.h"

#include "ov5647.h"
#include "ar1335.h"
#include "imx219.h"
#include "hw_config.h"

#define V_FRM_RD_ID	    XPAR_ISP_PPL_CISP_RD_DEVICE_ID
#define V_FRM_WR_ID	    XPAR_ISP_PPL_CISP_WR_DEVICE_ID
#define V_FRM_WR1_ID	XPAR_ISP_PPL_CISP_WR_1_DEVICE_ID

#define ISP_IRQ_INTR    XPAR_INTC_0_CISP_LITE_0_VEC_ID
#define RD_IRQ_INTR	    XPAR_INTC_0_V_FRMBUF_RD_0_VEC_ID
#define WR_IRQ_INTR	    XPAR_INTC_0_V_FRMBUF_WR_1_VEC_ID
#define WR1_IRQ_INTR    XPAR_INTC_0_V_FRMBUF_WR_2_VEC_ID

static volatile unsigned _rd_int_num;
static volatile unsigned _wr_int_num;
static volatile unsigned _isp_int_num;

static XV_FrmbufRd_l2     v_frmbuf_rd;
static XV_FrmbufWr_l2     v_frmbuf_wr;
static XV_FrmbufWr_l2     v_frmbuf_wr1;
static XCisp_lite          cisp_inst = {0};


static void _v_frmbuf_rd_callback(void *data)
{
	// printf("_v_frmbuf_rd_callback\r\n");
	_rd_int_num ++;
	// XVFrmbufRd_Start(data);
}

static int v_frmbuf_rd_init_raw(UINTPTR yptr, UINTPTR cptr, unsigned bits, unsigned width, unsigned height)
{
	int Status;
	XVidC_ColorFormat Cfmt;
	XVidC_VideoStream VidStream = {0};
	u32 StrideInBytes = 0;

	Cfmt = (bits == 10) ? XVIDC_CSF_MEM_Y10 : XVIDC_CSF_MEM_Y8;
	StrideInBytes = ALIGN((width+2) / 3 * 4, 256); //xYYY

	VidStream.ColorFormatId = XVIDC_CSF_YONLY;
	VidStream.ColorDepth = (bits == 10) ? XVIDC_BPC_10 : XVIDC_BPC_8;
	VidStream.PixPerClk = XVIDC_PPC_2;
	VidStream.VmId = XVIDC_VM_CUSTOM;
	VidStream.FrameRate = XVidC_GetFrameRate(XVIDC_VM_1920x1080_30_P);
	VidStream.Timing = *(XVidC_GetTimingInfo(XVIDC_VM_1920x1080_30_P));
	VidStream.AspectRatio = XVIDC_AR_4_3;
	VidStream.IsInterlaced = 0;
	VidStream.Is3D = 0;
	VidStream.Timing.HActive = width;
	VidStream.Timing.VActive = height;

	Status = XVFrmbufRd_Initialize(&v_frmbuf_rd, V_FRM_RD_ID);
	if(Status != XST_SUCCESS) {
	  xil_printf("ERROR:: Frame Buffer Read initialization failed %d(%04X)\r\n", Status, Status);
	  return(XST_FAILURE);
	}

	Status = XVFrmbufRd_SetMemFormat(&v_frmbuf_rd, StrideInBytes, Cfmt, &VidStream);
	if(Status != XST_SUCCESS) {
	  xil_printf("ERROR:: Unable to configure Frame Buffer Read %d(%04X)\r\n", Status, Status);
	  return(XST_FAILURE);
	}

	Status = XVFrmbufRd_SetBufferAddr(&v_frmbuf_rd, yptr);
	if(Status != XST_SUCCESS) {
	  xil_printf("ERROR:: Unable to configure Frame Buffer Read buffer address %d(%04X)\r\n", Status, Status);
	  return(XST_FAILURE);
	}

	/* Set Chroma Buffer Address for semi-planar color formats */
	if ((Cfmt == XVIDC_CSF_MEM_Y_UV8) || (Cfmt == XVIDC_CSF_MEM_Y_UV8_420) ||
	    (Cfmt == XVIDC_CSF_MEM_Y_UV10) || (Cfmt == XVIDC_CSF_MEM_Y_UV10_420)) {
	  Status = XVFrmbufRd_SetChromaBufferAddr(&v_frmbuf_rd, cptr);
	  if(Status != XST_SUCCESS) {
	    xil_printf("ERROR:: Unable to configure Frame Buffer Read chroma buffer address %d(%04X)\r\n", Status, Status);
	    return(XST_FAILURE);
	  }
	}

	XVFrmbufRd_SetCallback(&v_frmbuf_rd, XVFRMBUFRD_HANDLER_DONE, _v_frmbuf_rd_callback, &v_frmbuf_rd);

	/* Enable Interrupt */
	XVFrmbufRd_InterruptEnable(&v_frmbuf_rd, XVFRMBUFRD_IRQ_DONE_MASK);

	/* Start Frame Buffers */
	// XVFrmbufRd_Start(&v_frmbuf_rd);

	xil_printf("INFO: FRMBUF configured\r\n");
	return(Status);
}


static void _v_frmbuf_wr_callback(void *data)
{
	// printf("_v_frmbuf_wr_callback isp\r\n");
	_wr_int_num ++;
	// XVFrmbufWr_Start(data);
}

static int v_frmbuf_wr_init_rgb8(UINTPTR yptr, UINTPTR cptr, unsigned width, unsigned height)
{
	int Status;
	XVidC_ColorFormat Cfmt;
	XVidC_VideoStream VidStream = {0};
	u32 StrideInBytes;

	Cfmt = XVIDC_CSF_MEM_BGR8;
	StrideInBytes = ALIGN(width*3, 256); //RGB align256

	VidStream.ColorFormatId = XVIDC_CSF_RGB;
	VidStream.ColorDepth = XVIDC_BPC_8;
	VidStream.PixPerClk = XVIDC_PPC_2;
	VidStream.VmId = XVIDC_VM_1920x1080_30_P;
	VidStream.FrameRate = XVidC_GetFrameRate(VidStream.VmId);
	VidStream.Timing = *(XVidC_GetTimingInfo(VidStream.VmId));
	VidStream.AspectRatio = XVIDC_AR_16_9;
	VidStream.IsInterlaced = 0;
	VidStream.Is3D = 0;
	VidStream.Timing.HActive = width;
	VidStream.Timing.VActive = height;

	Status = XVFrmbufWr_Initialize(&v_frmbuf_wr, V_FRM_WR_ID);
	if(Status != XST_SUCCESS) {
	  xil_printf("ERROR:: Frame Buffer Write initialization failed %d(%04X)\r\n", Status, Status);
	  return(XST_FAILURE);
	}

	Status = XVFrmbufWr_SetMemFormat(&v_frmbuf_wr, StrideInBytes, Cfmt, &VidStream);
	if(Status != XST_SUCCESS) {
	  xil_printf("ERROR:: Unable to configure Frame Buffer Write %d(%04X)\r\n", Status, Status);
	  return(XST_FAILURE);
	}

	Status = XVFrmbufWr_SetBufferAddr(&v_frmbuf_wr, yptr);
	if(Status != XST_SUCCESS) {
	  xil_printf("ERROR:: Unable to configure Frame Buffer Write buffer address %d(%04X)\r\n", Status, Status);
	  return(XST_FAILURE);
	}

	/* Set Chroma Buffer Address for semi-planar color formats */
	if ((Cfmt == XVIDC_CSF_MEM_Y_UV8) || (Cfmt == XVIDC_CSF_MEM_Y_UV8_420) ||
	    (Cfmt == XVIDC_CSF_MEM_Y_UV10) || (Cfmt == XVIDC_CSF_MEM_Y_UV10_420)) {
	  Status = XVFrmbufWr_SetChromaBufferAddr(&v_frmbuf_wr, cptr);
	  if(Status != XST_SUCCESS) {
	    xil_printf("ERROR:: Unable to configure Frame Buffer Write chroma buffer address %d(%04X)\r\n", Status, Status);
	    return(XST_FAILURE);
	  }
	}

	XVFrmbufWr_SetCallback(&v_frmbuf_wr, XVFRMBUFWR_HANDLER_DONE, _v_frmbuf_wr_callback, &v_frmbuf_wr);

	/* Enable Interrupt */
	XVFrmbufWr_InterruptEnable(&v_frmbuf_wr, XVFRMBUFWR_IRQ_DONE_MASK);

	/* Start Frame Buffers */
	// XVFrmbufWr_Start(&v_frmbuf_wr);

	xil_printf("INFO: FRMBUF configured\r\n");
	return(Status);
}

static int v_frmbuf_wr1_init_rgb8(UINTPTR yptr, UINTPTR cptr, unsigned width, unsigned height)
{
	int Status;
	XVidC_ColorFormat Cfmt;
	XVidC_VideoStream VidStream = {0};
	u32 StrideInBytes;

	Cfmt = XVIDC_CSF_MEM_BGR8;
	StrideInBytes = ALIGN(width*3, 256); //RGB align256

	VidStream.ColorFormatId = XVIDC_CSF_RGB;
	VidStream.ColorDepth = XVIDC_BPC_8;
	VidStream.PixPerClk = XVIDC_PPC_2;
	VidStream.VmId = XVIDC_VM_1920x1080_30_P;
	VidStream.FrameRate = XVidC_GetFrameRate(VidStream.VmId);
	VidStream.Timing = *(XVidC_GetTimingInfo(VidStream.VmId));
	VidStream.AspectRatio = XVIDC_AR_16_9;
	VidStream.IsInterlaced = 0;
	VidStream.Is3D = 0;
	VidStream.Timing.HActive = width;
	VidStream.Timing.VActive = height;

	Status = XVFrmbufWr_Initialize(&v_frmbuf_wr1, V_FRM_WR1_ID);
	if(Status != XST_SUCCESS) {
	  xil_printf("ERROR:: Frame Buffer Write initialization failed %d(%04X)\r\n", Status, Status);
	  return(XST_FAILURE);
	}

	Status = XVFrmbufWr_SetMemFormat(&v_frmbuf_wr1, StrideInBytes, Cfmt, &VidStream);
	if(Status != XST_SUCCESS) {
	  xil_printf("ERROR:: Unable to configure Frame Buffer Write %d(%04X)\r\n", Status, Status);
	  return(XST_FAILURE);
	}

	Status = XVFrmbufWr_SetBufferAddr(&v_frmbuf_wr1, yptr);
	if(Status != XST_SUCCESS) {
	  xil_printf("ERROR:: Unable to configure Frame Buffer Write buffer address %d(%04X)\r\n", Status, Status);
	  return(XST_FAILURE);
	}

	/* Set Chroma Buffer Address for semi-planar color formats */
	if ((Cfmt == XVIDC_CSF_MEM_Y_UV8) || (Cfmt == XVIDC_CSF_MEM_Y_UV8_420) ||
	    (Cfmt == XVIDC_CSF_MEM_Y_UV10) || (Cfmt == XVIDC_CSF_MEM_Y_UV10_420)) {
	  Status = XVFrmbufWr_SetChromaBufferAddr(&v_frmbuf_wr1, cptr);
	  if(Status != XST_SUCCESS) {
	    xil_printf("ERROR:: Unable to configure Frame Buffer Write chroma buffer address %d(%04X)\r\n", Status, Status);
	    return(XST_FAILURE);
	  }
	}

	XVFrmbufWr_SetCallback(&v_frmbuf_wr1, XVFRMBUFWR_HANDLER_DONE, _v_frmbuf_wr_callback, &v_frmbuf_wr1);

	/* Enable Interrupt */
	XVFrmbufWr_InterruptEnable(&v_frmbuf_wr1, XVFRMBUFWR_IRQ_DONE_MASK);

	/* Start Frame Buffers */
	// XVFrmbufWr_Start(&v_frmbuf_wr1);

	xil_printf("INFO: FRMBUF configured\r\n");
	return(Status);
}

static void isp_isr(UINTPTR isr_context)
{
	XCisp_lite_InterruptGetStatus(isr_context); //clear on read
	// printf("isp_isr\n");
	_isp_int_num ++;
	// XCisp_lite_Start(&cisp_inst);
}

static unsigned short dpc_threshold = 1024;
static unsigned short blc_black_val[4] = {160,160,160,160};
static unsigned short blc_mul_coeff[4] = {266,266,266,266};
static unsigned char  bnr_space_kernel_1[3*3] = {25,27,25,27,31,27,25,27,25};
static unsigned char  bnr_space_kernel_2[2*2] = {29,29,29,29};
static unsigned short bnr_color_curve_x[9]= {10,20,40,80,100,150,200,300,400};
static unsigned char  bnr_color_curve_y[9] = {25,15,7,3,1,0,0,0,0};
static unsigned short dgain_gain = 0x100;
static unsigned short wb_gain[3] = {363,0x100,363};
static unsigned short ccm_matrix[3*3] = { 416,-160,0,-48,336,-32,16,-192,432 };
static unsigned short ccm_offset[3] = {0, 0, 0};
static unsigned char  gamma_lut_table[(1 << 8)*3] = {0,19,27,33,38,42,47,50,54,57,60,63,66,68,71,74,76,78,81,83,85,87,89,91,93,95,97,99,100,102,104,106,107,109,111,112,114,116,117,119,120,122,123,125,126,127,129,130,132,133,134,136,137,138,139,141,142,143,144,145,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,173,174,175,176,177,178,179,179,180,181,182,183,183,184,185,186,187,187,188,189,190,190,191,192,192,193,194,195,195,196,197,197,198,199,199,200,201,201,202,203,203,204,204,205,206,206,207,208,208,209,209,210,210,211,212,212,213,213,214,214,215,216,216,217,217,218,218,219,219,220,220,221,221,222,222,223,223,224,224,225,225,226,226,227,227,228,228,229,229,230,230,230,231,231,232,232,233,233,233,234,234,235,235,236,236,236,237,237,238,238,238,239,239,240,240,240,241,241,241,242,242,242,243,243,244,244,244,245,245,245,246,246,246,246,247,247,247,248,248,248,249,249,249,250,250,250,250,251,251,251,251,252,252,252,252,253,253,253,253,254,254,254,254,254,254,255,255,255,255,0,19,27,33,38,42,47,50,54,57,60,63,66,68,71,74,76,78,81,83,85,87,89,91,93,95,97,99,100,102,104,106,107,109,111,112,114,116,117,119,120,122,123,125,126,127,129,130,132,133,134,136,137,138,139,141,142,143,144,145,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,173,174,175,176,177,178,179,179,180,181,182,183,183,184,185,186,187,187,188,189,190,190,191,192,192,193,194,195,195,196,197,197,198,199,199,200,201,201,202,203,203,204,204,205,206,206,207,208,208,209,209,210,210,211,212,212,213,213,214,214,215,216,216,217,217,218,218,219,219,220,220,221,221,222,222,223,223,224,224,225,225,226,226,227,227,228,228,229,229,230,230,230,231,231,232,232,233,233,233,234,234,235,235,236,236,236,237,237,238,238,238,239,239,240,240,240,241,241,241,242,242,242,243,243,244,244,244,245,245,245,246,246,246,246,247,247,247,248,248,248,249,249,249,250,250,250,250,251,251,251,251,252,252,252,252,253,253,253,253,254,254,254,254,254,254,255,255,255,255,0,19,27,33,38,42,47,50,54,57,60,63,66,68,71,74,76,78,81,83,85,87,89,91,93,95,97,99,100,102,104,106,107,109,111,112,114,116,117,119,120,122,123,125,126,127,129,130,132,133,134,136,137,138,139,141,142,143,144,145,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,173,174,175,176,177,178,179,179,180,181,182,183,183,184,185,186,187,187,188,189,190,190,191,192,192,193,194,195,195,196,197,197,198,199,199,200,201,201,202,203,203,204,204,205,206,206,207,208,208,209,209,210,210,211,212,212,213,213,214,214,215,216,216,217,217,218,218,219,219,220,220,221,221,222,222,223,223,224,224,225,225,226,226,227,227,228,228,229,229,230,230,230,231,231,232,232,233,233,233,234,234,235,235,236,236,236,237,237,238,238,238,239,239,240,240,240,241,241,241,242,242,242,243,243,244,244,244,245,245,245,246,246,246,246,247,247,247,248,248,248,249,249,249,250,250,250,250,251,251,251,251,252,252,252,252,253,253,253,253,254,254,254,254,254,254,255,255,255,255};
static unsigned char  ynr_space_kernel[7*7] = {28,29,29,30,29,29,28,29,30,30,30,30,30,29,29,30,31,31,31,30,29,30,30,31,31,31,30,30,29,30,31,31,31,30,29,29,30,30,30,30,30,29,28,29,29,30,29,29,28};
static unsigned char  ynr_color_curve_x[9]= {6,12,18,24,30,36,42,48,54};
static unsigned char  ynr_color_curve_y[9] = {25,20,16,12,8,5,3,1,1};
static unsigned char  ynr_cnr_level = 4;
static unsigned char  ee_strength = 30;
static unsigned short stat_ae_rect[4] = {0,0,0,0};
static unsigned short stat_awb_rect[4] = {0,0,0,0};
static unsigned short stat_awb_min_val[3] = {0, 0, 0};
static unsigned short stat_awb_max_val[3] = {4095,4095,4095};

static unsigned char osd_bitmap[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0xff, 0xf0, 0x00, 0xff, 0xe0, 0x00, 0x00, 0x0f, 0xfe, 0x00, 0x00, 0xff, 0xfc, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xff, 0xe0, 0x00, 0x00, 0xff, 0xe0, 0x00, 0x00, 0xff, 0xff, 0xe0, 0x00, 0xff, 0xff, 0xc0, 0x00,
    0x07, 0xf7, 0xf0, 0x00, 0x3f, 0x80, 0x00, 0x00, 0x1f, 0xfe, 0x00, 0x00, 0x7f, 0xff, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0x80, 0x00, 0x00, 0x3f, 0x80, 0x00, 0x00, 0xff, 0xff, 0xe0, 0x00, 0x3f, 0xff, 0xc0, 0x00,
    0x0f, 0x81, 0xf0, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x3c, 0x1e, 0x00, 0x00, 0x1e, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0xf0, 0xf0, 0xe0, 0x00, 0x1e, 0x01, 0xc0, 0x00,
    0x1f, 0x00, 0xf0, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x7c, 0x0e, 0x00, 0x00, 0x1e, 0x0f, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0xe0, 0xf0, 0x60, 0x00, 0x1e, 0x01, 0xc0, 0x00,
    0x3e, 0x00, 0x70, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x78, 0x06, 0x00, 0x00, 0x1e, 0x0f, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0xc0, 0xf0, 0x60, 0x00, 0x1e, 0x00, 0xc0, 0x00,
    0x3e, 0x00, 0x30, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x7c, 0x06, 0x00, 0x00, 0x1e, 0x0f, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x00, 0x00, 0x1e, 0x00, 0x00, 0x00,
    0x7c, 0x00, 0x30, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x7e, 0x06, 0x00, 0x00, 0x1e, 0x0f, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x00, 0x00, 0x1e, 0x03, 0x00, 0x00,
    0x7c, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x3f, 0x80, 0x00, 0x00, 0x1e, 0x0f, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x00, 0x00, 0x1e, 0x07, 0x00, 0x00,
    0x7c, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x1e, 0x0f, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x00, 0x00, 0x1e, 0x0f, 0x00, 0x00,
    0xfc, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x1f, 0xf0, 0x00, 0x00, 0x1e, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x00, 0x00, 0x1f, 0xff, 0x00, 0x00,
    0xf8, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x07, 0xfc, 0x00, 0x00, 0x1f, 0xff, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x00, 0x00, 0x1f, 0xff, 0x00, 0x00,
    0xfc, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x03, 0xfe, 0x00, 0x00, 0x1f, 0xfe, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x00, 0x00, 0x1e, 0x07, 0x00, 0x00,
    0xfc, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x00, 0xff, 0x00, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x00, 0x00, 0x1e, 0x03, 0x00, 0x00,
    0x7c, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x00, 0x3f, 0x80, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x00, 0x00, 0x1e, 0x03, 0x00, 0x00,
    0x7c, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x70, 0x1f, 0x80, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x00, 0x00, 0x1e, 0x00, 0x00, 0x00,
    0x7e, 0x00, 0x00, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x70, 0x0f, 0x80, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1e, 0x00, 0x70, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x00, 0x00, 0x1e, 0x00, 0x00, 0x00,
    0x3e, 0x00, 0x38, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x70, 0x07, 0x80, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1e, 0x00, 0x60, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x00, 0x00, 0x1e, 0x00, 0x70, 0x00,
    0x3f, 0x00, 0x70, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x78, 0x0f, 0x80, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1e, 0x00, 0xe0, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x00, 0x00, 0x1e, 0x00, 0xe0, 0x00,
    0x1f, 0xc1, 0xf0, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x7c, 0x1f, 0x00, 0x00, 0x1e, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1f, 0x01, 0xe0, 0x00, 0x1f, 0x00, 0x00, 0x00, 0x01, 0xf0, 0x00, 0x00, 0x1f, 0x01, 0xe0, 0x00,
    0x0f, 0xff, 0xc0, 0x00, 0x3f, 0x80, 0x00, 0x00, 0x7f, 0xfe, 0x00, 0x00, 0x7f, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xff, 0xc0, 0x00, 0x3f, 0x80, 0x00, 0x00, 0x03, 0xf8, 0x00, 0x00, 0x7f, 0xff, 0xc0, 0x00,
    0x03, 0xff, 0x80, 0x00, 0xff, 0xe0, 0x00, 0x00, 0x7f, 0xfc, 0x00, 0x00, 0xff, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xff, 0xff, 0xc0, 0x00, 0xff, 0xe0, 0x00, 0x00, 0x07, 0xfe, 0x00, 0x00, 0xff, 0xff, 0xc0, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0xff, 0xff, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0xff, 0xff, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

#include <math.h>
static float get_best_mul_rshift(float radio, int max_rshift, int *mul, int *rshift)
{
    int best_rshift = 1;
    int best_mul = radio * (1 << best_rshift) + 0.5;
    float min_diff = fabs((float)best_mul / (1 << best_rshift) - radio);
    for (int i = 2; i <= max_rshift; i++) {
        int tmp_rshift = i;
        int tmp_mul = radio * (1 << tmp_rshift) + 0.5;
        float diff = fabs((float)tmp_mul / (1 << tmp_rshift) - radio);
        if (diff < min_diff) {
            min_diff = diff;
            best_rshift = tmp_rshift;
            best_mul = tmp_mul;
        }
    }
    *mul = best_mul;
    *rshift = best_rshift;
    return min_diff;
}

static void cisp_ppl_init_hw(unsigned bayer, unsigned width, unsigned height, unsigned out_width, unsigned out_height)
{
	XCisp_lite_Config *cisp_cfg = XCisp_lite_LookupConfig(0);
	XCisp_lite_CfgInitialize(&cisp_inst, cisp_cfg);

#define ISP_EN_BIT_DPC         0
#define ISP_EN_BIT_BLC         1
#define ISP_EN_BIT_BNR         2
#define ISP_EN_BIT_DGAIN       3
#define ISP_EN_BIT_LSC         4
#define ISP_EN_BIT_DEMOSAIC    5
#define ISP_EN_BIT_WB          6
#define ISP_EN_BIT_CCM         7
#define ISP_EN_BIT_GAMMA       8
#define ISP_EN_BIT_CSC         9
#define ISP_EN_BIT_YUVNR       10
#define ISP_EN_BIT_EE          11
#define ISP_EN_BIT_STAT_AE     12
#define ISP_EN_BIT_STAT_AWB    13
#define VIP_EN_BIT_YUV2RGB     0
#define VIP_EN_BIT_CROP        1
#define VIP_EN_BIT_DSCALE      2
#define VIP_EN_BIT_OSD         3
#define VIP_EN_BIT_YUV444TO422 4

#define TOP_LSC_GRID_M 16
#define TOP_LSC_GRID_N 12

#define TOP_OSD_RAM_SIZE             2048


	u32 isp_enable = 0;
	u32 vip_enable = 0;
	isp_enable |= 1 << ISP_EN_BIT_DPC     ;
	isp_enable |= 1 << ISP_EN_BIT_BLC     ;
	isp_enable |= 1 << ISP_EN_BIT_BNR     ;
	isp_enable |= 1 << ISP_EN_BIT_DGAIN   ;
	isp_enable |= 1 << ISP_EN_BIT_LSC     ;
	isp_enable |= 1 << ISP_EN_BIT_DEMOSAIC;
	isp_enable |= 1 << ISP_EN_BIT_WB      ;
	isp_enable |= 1 << ISP_EN_BIT_CCM     ;
	isp_enable |= 1 << ISP_EN_BIT_GAMMA   ;
	isp_enable |= 1 << ISP_EN_BIT_CSC     ;
	isp_enable |= 1 << ISP_EN_BIT_YUVNR   ;
	isp_enable |= 1 << ISP_EN_BIT_EE      ;
	isp_enable |= 1 << ISP_EN_BIT_STAT_AE ;
	isp_enable |= 1 << ISP_EN_BIT_STAT_AWB;

	vip_enable |= 1 << VIP_EN_BIT_YUV2RGB    ;
	vip_enable |= 1 << VIP_EN_BIT_CROP       ;
	// vip_enable |= 1 << VIP_EN_BIT_DSCALE     ;
	vip_enable |= 1 << VIP_EN_BIT_OSD       ;
	// vip_enable |= 1 << VIP_EN_BIT_YUV444TO422;

    unsigned short grid_width = (width + TOP_LSC_GRID_M / 2) / TOP_LSC_GRID_M;
    unsigned short grid_height = (height + TOP_LSC_GRID_N / 2) / TOP_LSC_GRID_N;
    int best_mul, best_rshift;
    float diff = get_best_mul_rshift(1.0/grid_width, 16, &best_mul, &best_rshift);
    printf("best mul %u rshift %u diff %f\n", best_mul, best_rshift, diff);
    unsigned short grid_width_mul = best_mul;
    unsigned char grid_width_rshift = best_rshift - 1;
    diff = get_best_mul_rshift(1.0/grid_height, 16, &best_mul, &best_rshift);
    printf("best mul %u rshift %u diff %f\n", best_mul, best_rshift, diff);
    unsigned short grid_height_mul = best_mul;
    unsigned char grid_height_rshift = best_rshift - 1;
    unsigned short grid_gain_table[TOP_LSC_GRID_M * TOP_LSC_GRID_N * 4];
    printf("\n");
    for (int i = 0; i < TOP_LSC_GRID_N; i++) {
        for (int j = 0; j < TOP_LSC_GRID_M; j++) {
            float center_j = (TOP_LSC_GRID_M - 1) / 2.0;
            float center_i = (TOP_LSC_GRID_N - 1) / 2.0;
            float distanc_j = fabs(j - center_j) / center_j;
            float distanc_i = fabs(i - center_i) / center_i;
            unsigned short gain = (distanc_i + distanc_j) * 128 + 256;
            grid_gain_table[0 * TOP_LSC_GRID_M * TOP_LSC_GRID_N + i * TOP_LSC_GRID_M + j] = gain;
            grid_gain_table[1 * TOP_LSC_GRID_M * TOP_LSC_GRID_N + i * TOP_LSC_GRID_M + j] = gain;
            grid_gain_table[2 * TOP_LSC_GRID_M * TOP_LSC_GRID_N + i * TOP_LSC_GRID_M + j] = gain;
            grid_gain_table[3 * TOP_LSC_GRID_M * TOP_LSC_GRID_N + i * TOP_LSC_GRID_M + j] = gain;
            printf("%u ", gain);
        }
        printf("\n");
    }

	stat_ae_rect[2] = width;
	stat_ae_rect[3] = height;
	stat_awb_rect[2] = width;
	stat_awb_rect[3] = height;
	
	unsigned short crop_rect[4] = {0};
	crop_rect[0] = (width - out_width) / 2 / 4 * 4;
	crop_rect[1] = (height - out_height) / 2 / 4 * 4;
	crop_rect[2] = out_width;
	crop_rect[3] = out_height;

	if (out_width <= width / 2 && out_height <= height / 2) {
		vip_enable |= 1 << VIP_EN_BIT_DSCALE;
		crop_rect[0] = (width - out_width * 2) / 2 / 4 * 4;
		crop_rect[1] = (height - out_height * 2) / 2 / 4 * 4;
		crop_rect[2] = out_width * 2;
		crop_rect[3] = out_height * 2;
	}

	unsigned short osd_rect[4] = {0, 0, 288, 32};
	unsigned osd_color_fg = 0x8080ff;
	unsigned osd_color_bg = 0x808000;
	unsigned char osd_blend = 40;

	XCisp_lite_Set_bayer(&cisp_inst, bayer);
	XCisp_lite_Set_width(&cisp_inst, width);
	XCisp_lite_Set_height(&cisp_inst, height);
	XCisp_lite_Set_enable(&cisp_inst, isp_enable);
	XCisp_lite_Set_dpc_threshold(&cisp_inst, dpc_threshold);
	XCisp_lite_Write_blc_black_val_Bytes(&cisp_inst, 0, blc_black_val, sizeof(blc_black_val));
	XCisp_lite_Write_blc_mul_coeff_Bytes(&cisp_inst, 0, blc_mul_coeff, sizeof(blc_mul_coeff));
	XCisp_lite_Write_bnr_space_kernel_1_Bytes(&cisp_inst, 0, bnr_space_kernel_1, sizeof(bnr_space_kernel_1));
	XCisp_lite_Write_bnr_space_kernel_2_Bytes(&cisp_inst, 0, bnr_space_kernel_2, sizeof(bnr_space_kernel_2));
	XCisp_lite_Write_bnr_color_curve_x_Bytes(&cisp_inst, 0, bnr_color_curve_x, sizeof(bnr_color_curve_x));
	XCisp_lite_Write_bnr_color_curve_y_Bytes(&cisp_inst, 0, bnr_color_curve_y, sizeof(bnr_color_curve_y));
	XCisp_lite_Set_dgain_gain(&cisp_inst, dgain_gain);
	XCisp_lite_Set_lsc_grid_width(&cisp_inst, grid_width);
	XCisp_lite_Set_lsc_grid_height(&cisp_inst, grid_height);
	XCisp_lite_Set_lsc_grid_width_mul(&cisp_inst, grid_width_mul);
	XCisp_lite_Set_lsc_grid_width_rshift(&cisp_inst, grid_width_rshift);
	XCisp_lite_Set_lsc_grid_height_mul(&cisp_inst, grid_height_mul);
	XCisp_lite_Set_lsc_grid_height_rshift(&cisp_inst, grid_height_rshift);
	XCisp_lite_Write_lsc_grid_gain_table_Bytes(&cisp_inst, 0, grid_gain_table, sizeof(grid_gain_table));
	XCisp_lite_Write_wb_gain_Bytes(&cisp_inst, 0, wb_gain, sizeof(wb_gain));
	XCisp_lite_Write_ccm_matrix_Bytes(&cisp_inst, 0, ccm_matrix, sizeof(ccm_matrix));
	XCisp_lite_Write_ccm_offset_Bytes(&cisp_inst, 0, ccm_offset, sizeof(ccm_offset));
	XCisp_lite_Write_gamma_lut_table_Bytes(&cisp_inst, 0, gamma_lut_table, sizeof(gamma_lut_table));
	XCisp_lite_Write_ynr_space_kernel_Bytes(&cisp_inst, 0, ynr_space_kernel, sizeof(ynr_space_kernel));
	XCisp_lite_Write_ynr_color_curve_x_Bytes(&cisp_inst, 0, ynr_color_curve_x, sizeof(ynr_color_curve_x));
	XCisp_lite_Write_ynr_color_curve_y_Bytes(&cisp_inst, 0, ynr_color_curve_y, sizeof(ynr_color_curve_y));
	XCisp_lite_Set_ynr_cnr_level(&cisp_inst, ynr_cnr_level);
	XCisp_lite_Set_ee_strength(&cisp_inst, ee_strength);
	XCisp_lite_Write_stat_ae_rect_Bytes(&cisp_inst, 0, stat_ae_rect, sizeof(stat_ae_rect));
	XCisp_lite_Write_stat_awb_rect_Bytes(&cisp_inst, 0, stat_awb_rect, sizeof(stat_awb_rect));
	XCisp_lite_Write_stat_awb_min_val_Bytes(&cisp_inst, 0, stat_awb_min_val, sizeof(stat_awb_min_val));
	XCisp_lite_Write_stat_awb_max_val_Bytes(&cisp_inst, 0, stat_awb_max_val, sizeof(stat_awb_max_val));

	XCisp_lite_Set_vip_enable(&cisp_inst, vip_enable);
	XCisp_lite_Write_crop_rect_Bytes(&cisp_inst, 0, crop_rect, sizeof(crop_rect));
	XCisp_lite_Set_dscale_h(&cisp_inst, 0);
	XCisp_lite_Set_dscale_v(&cisp_inst, 0);
	XCisp_lite_Write_osd_ram_Bytes(&cisp_inst, 0, osd_bitmap, sizeof(osd_bitmap));
	XCisp_lite_Write_osd_rect_Bytes(&cisp_inst, 0, osd_rect, sizeof(osd_rect));
	XCisp_lite_Set_osd_color_fg(&cisp_inst, osd_color_fg);
	XCisp_lite_Set_osd_color_bg(&cisp_inst, osd_color_bg);
	XCisp_lite_Set_osd_blend(&cisp_inst, osd_blend);
	XCisp_lite_Set_yuv444to422_mode(&cisp_inst, 0);

	u32 vip_enable_1 = 0;//1 << VIP_EN_BIT_CROP       ;
	unsigned short crop_rect_1[4] = {0};
	XCisp_lite_Set_vip_enable_1(&cisp_inst, vip_enable_1);
	XCisp_lite_Write_crop_rect_1_Bytes(&cisp_inst, 0, crop_rect_1, sizeof(crop_rect_1));
	XCisp_lite_Set_dscale_h_1(&cisp_inst, 0);
	XCisp_lite_Set_dscale_v_1(&cisp_inst, 0);
	XCisp_lite_Write_osd_ram_1_Bytes(&cisp_inst, 0, osd_bitmap, sizeof(osd_bitmap));
	XCisp_lite_Write_osd_rect_1_Bytes(&cisp_inst, 0, osd_rect, sizeof(osd_rect));
	XCisp_lite_Set_osd_color_fg_1(&cisp_inst, osd_color_fg);
	XCisp_lite_Set_osd_color_bg_1(&cisp_inst, osd_color_bg);
	XCisp_lite_Set_osd_blend_1(&cisp_inst, osd_blend);
	XCisp_lite_Set_yuv444to422_mode_1(&cisp_inst, 0);


	printf("format %u %u x %u enable %x\n",
			XCisp_lite_Get_bayer(&cisp_inst),
			XCisp_lite_Get_width(&cisp_inst),
			XCisp_lite_Get_height(&cisp_inst),
			XCisp_lite_Get_enable(&cisp_inst));

	XCisp_lite_InterruptEnable(&cisp_inst, 1<<0);//ap_done interrupt
	XCisp_lite_InterruptGlobalEnable(&cisp_inst);

	XCisp_lite_Start(&cisp_inst);
}

static void _set_exposure(unsigned exposure, void* priv_data)
{
#if SNS_TYPE == SNS_TYPE_AR1335
	ar1335_set_exposure(exposure);
#endif
#if SNS_TYPE == SNS_TYPE_OV5647
	ov5647_set_exposure(exposure);
#endif
}
static void _set_gain(unsigned gain, void* priv_data)
{
#if SNS_TYPE == SNS_TYPE_AR1335
	ar1335_set_gain(gain);
#endif
#if SNS_TYPE == SNS_TYPE_OV5647
	ov5647_set_gain(gain);
#endif
}

typedef struct {
	XCisp_lite* pinst;
	//CMOS I/F
	void (*pfn_set_exposure)(unsigned exposure, void* priv_data);
	void (*pfn_set_gain)(unsigned gain, void* priv_data);
	void *priv_data;

	//AE config
	unsigned ae_target_luminance;
	unsigned ae_max_exposure;
	unsigned ae_max_gain;

	//AE runtime
	unsigned ae_cur_exposure;
	unsigned ae_cur_gain;
	unsigned ae_cur_isp_dgain;

	//AWB runtime
	unsigned awb_cur_rgain;
	unsigned awb_cur_bgain;
} IspContext;

static void isp_ae_handler(IspContext *context)
{
	XCisp_lite* pinst = context->pinst;
	unsigned cur_exposure = context->ae_cur_exposure;
	unsigned cur_gain = context->ae_cur_gain;
	unsigned cur_isp_dgain = context->ae_cur_isp_dgain;
	unsigned tar_luma = context->ae_target_luminance;
	unsigned max_exposure = context->ae_max_exposure;
	unsigned max_gain = context->ae_max_gain;

	u64 stat_ae_cnt[4];
	u64 stat_ae_sum[4];
	XCisp_lite_Read_stat_ae_out_cnt_Bytes(pinst, 0, stat_ae_cnt, sizeof(stat_ae_cnt));
	XCisp_lite_Read_stat_ae_out_sum_Bytes(pinst, 0, stat_ae_sum, sizeof(stat_ae_sum));
	u32 ae_avg_luma[4] = {0};
	ae_avg_luma[0] = (stat_ae_sum[0] + stat_ae_cnt[0] / 2) / stat_ae_cnt[0];
	ae_avg_luma[1] = (stat_ae_sum[1] + stat_ae_cnt[1] / 2) / stat_ae_cnt[1];
	ae_avg_luma[2] = (stat_ae_sum[2] + stat_ae_cnt[2] / 2) / stat_ae_cnt[2];
	ae_avg_luma[3] = (stat_ae_sum[3] + stat_ae_cnt[3] / 2) / stat_ae_cnt[3];
//	printf("%llu,%llu,%lu %llu,%llu,%lu %llu,%llu,%lu %llu,%llu,%lu\n",
//			stat_ae_sum[0], stat_ae_cnt[0], ae_avg_luma[0],
//			stat_ae_sum[1], stat_ae_cnt[1], ae_avg_luma[1],
//			stat_ae_sum[2], stat_ae_cnt[2], ae_avg_luma[2],
//			stat_ae_sum[3], stat_ae_cnt[3], ae_avg_luma[3]);
	unsigned long long pix_cnt = stat_ae_cnt[1] + stat_ae_cnt[2]; //use gr,gb
	unsigned long long luma_sum = stat_ae_sum[1] + stat_ae_sum[2];
	unsigned tar_factor = (pix_cnt * tar_luma * 256 + luma_sum / 2) / luma_sum;
	tar_factor = tar_factor > 2*256 ? 2*256 : tar_factor;

	unsigned tar_exposure = cur_exposure;
	unsigned tar_gain = cur_gain;
	unsigned tar_isp_dgain = cur_isp_dgain;
	unsigned expo_diff, gain_diff, isp_dgain_diff;
	if (tar_factor > 18*16) {
		expo_diff = (((cur_exposure * tar_factor) >> 8) - cur_exposure) >> 1;
		expo_diff = expo_diff > 0 ? expo_diff : 1;
		gain_diff = (((cur_gain * tar_factor) >> 8) - cur_gain) >> 1;
		gain_diff = gain_diff > 0 ? gain_diff : 1;
		isp_dgain_diff = (((cur_isp_dgain * tar_factor) >> 8) - cur_isp_dgain) >> 1;
		isp_dgain_diff = isp_dgain_diff > 0 ? isp_dgain_diff : 1;
		if (cur_exposure < max_exposure) {
			if (cur_exposure + expo_diff > max_exposure)
				tar_exposure = max_exposure;
			else
				tar_exposure = cur_exposure + expo_diff;
		}
		else if (cur_gain < max_gain) {
			if (cur_gain + gain_diff > max_gain)
				tar_gain = max_gain;
			else
				tar_gain = cur_gain + gain_diff;
		}
		else if (cur_isp_dgain < 0x0fff) {
			if (cur_isp_dgain + isp_dgain_diff > 0x0fff)
				tar_isp_dgain = 0xfff;
			else
				tar_isp_dgain = cur_isp_dgain + isp_dgain_diff;
		}
	}
	else if (tar_factor < 14*16) {
		expo_diff = (cur_exposure - ((cur_exposure * tar_factor) >> 8)) >> 1;
		expo_diff = expo_diff > 0 ? expo_diff : 1;
		gain_diff = (cur_gain - ((cur_gain * tar_factor) >> 8)) >> 1;
		gain_diff = gain_diff > 0 ? gain_diff : 1;
		isp_dgain_diff = (cur_isp_dgain - ((cur_isp_dgain * tar_factor) >> 8)) >> 1;
		isp_dgain_diff = isp_dgain_diff > 0 ? isp_dgain_diff : 1;
		if (cur_isp_dgain > 16*16) {
			if (cur_isp_dgain < 16*16 + isp_dgain_diff)
				tar_isp_dgain = 16*16;
			else
				tar_isp_dgain = cur_isp_dgain - isp_dgain_diff;
		}
		else if (cur_gain > 16*16) {
			if (cur_gain < 16*16 + gain_diff)
				tar_gain = 16*16;
			else
				tar_gain = cur_gain - gain_diff;
		}
		else if (cur_exposure > 1) {
			if (cur_exposure < 1 + expo_diff)
				tar_exposure = 1;
			else
				tar_exposure = cur_exposure - expo_diff;
		}
	}
	if (cur_exposure != tar_exposure || cur_gain != tar_gain || cur_isp_dgain != tar_isp_dgain) {
		printf("ALG_AEC: Exposure:%u Gain:0x%05X ISP_DGain:0x%03X (pixcnt:%llu sum_luma:%llu, avg_luma:%llu, target_luma:%u)\n",
				tar_exposure, tar_gain, tar_isp_dgain, pix_cnt, luma_sum, (luma_sum+pix_cnt/2)/pix_cnt, tar_luma);
		if (cur_exposure != tar_exposure)
			context->pfn_set_exposure(tar_exposure, context->priv_data);
		if (cur_gain != tar_gain)
			context->pfn_set_gain(tar_gain, context->priv_data);
		if (cur_isp_dgain != tar_isp_dgain)
			XCisp_lite_Set_dgain_gain(pinst, tar_isp_dgain);
		context->ae_cur_exposure = tar_exposure;
		context->ae_cur_gain = tar_gain;
		context->ae_cur_isp_dgain = tar_isp_dgain;
	}
}

static void isp_awb_handler(IspContext *context)
{
	XCisp_lite* pinst = context->pinst;
	unsigned cur_rgain = context->awb_cur_rgain;
	unsigned cur_bgain = context->awb_cur_bgain;

	u64 stat_awb_cnt[3];
	u64 stat_awb_sum[3];
	XCisp_lite_Read_stat_awb_out_cnt_Bytes(pinst, 0, stat_awb_cnt, sizeof(stat_awb_cnt));
	XCisp_lite_Read_stat_awb_out_sum_Bytes(pinst, 0, stat_awb_sum, sizeof(stat_awb_sum));
	u32 awb_avg_luma[3] = {0};
	awb_avg_luma[0] = (stat_awb_sum[0] + stat_awb_cnt[0] / 2) / stat_awb_cnt[0];
	awb_avg_luma[1] = (stat_awb_sum[1] + stat_awb_cnt[1] / 2) / stat_awb_cnt[1];
	awb_avg_luma[2] = (stat_awb_sum[2] + stat_awb_cnt[2] / 2) / stat_awb_cnt[2];

	unsigned tar_rgain = ((awb_avg_luma[1] << 8) + awb_avg_luma[0] / 2) / awb_avg_luma[0];
	unsigned tar_bgain = ((awb_avg_luma[1] << 8) + awb_avg_luma[2] / 2) / awb_avg_luma[2];

	if (cur_rgain < tar_rgain) {
		if (tar_rgain - cur_rgain >= 10*16) {
			tar_rgain = cur_rgain + (tar_rgain - cur_rgain) / 5;
		}
	} else if (cur_rgain > tar_rgain) {
		if (cur_rgain - tar_rgain >= 10*16) {
			tar_rgain = cur_rgain - (cur_rgain - tar_rgain) / 5;
		}
	}
	if (cur_bgain < tar_bgain) {
		if (tar_bgain - cur_bgain >= 10*16) {
			tar_bgain = cur_bgain + (tar_bgain - cur_bgain) / 5;
		}
	} else if (cur_bgain > tar_bgain) {
		if (cur_bgain - tar_bgain >= 10*16) {
			tar_bgain = cur_bgain - (cur_bgain - tar_bgain) / 5;
		}
	}

	if (abs((int)cur_rgain - (int)tar_rgain) > 0x1 || abs((int)cur_bgain - (int)tar_bgain) > 0x1) {
		printf("ALG_AWB RGain:0x%03X BGain:0x%03X (avg_rgb:%llu,%llu,%llu)\n",
				tar_rgain, tar_bgain, awb_avg_luma[0], awb_avg_luma[1], awb_avg_luma[2]);
		u16 wb_gain[3] = {tar_rgain, 0x100, tar_bgain};
		XCisp_lite_Write_wb_gain_Bytes(pinst, 0, wb_gain, sizeof(wb_gain));
		context->awb_cur_rgain = tar_rgain;
		context->awb_cur_bgain = tar_bgain;
	}
}


static IspContext isp_context = {0};

int isp_pipe_init(UINTPTR rawptr, UINTPTR rgbptr)
{

	unsigned max_exposure = 0, max_gain = 0;
#if SNS_TYPE == SNS_TYPE_AR1335
	ar1335_init(SNS_WIDTH, SNS_HEIGHT, &max_exposure, &max_gain);
#endif
#if SNS_TYPE == SNS_TYPE_IMX219
	imx219_init(SNS_WIDTH, SNS_HEIGHT, &max_exposure, &max_gain);
#endif
#if SNS_TYPE == SNS_TYPE_OV5647
	ov5647_init(SNS_WIDTH, SNS_HEIGHT, &max_exposure, &max_gain);
#endif

	isp_context.pinst = &cisp_inst;
	isp_context.pfn_set_exposure = _set_exposure;
	isp_context.pfn_set_gain = _set_gain;
	isp_context.priv_data = NULL;
	isp_context.ae_target_luminance = 4095*18/100;
	isp_context.ae_max_exposure = max_exposure;
	isp_context.ae_max_gain = max_gain;
	isp_context.ae_cur_exposure = max_exposure;
	isp_context.ae_cur_gain = 0x0100;
	isp_context.ae_cur_isp_dgain = 0x0100;
	isp_context.awb_cur_rgain = 0x0100;
	isp_context.awb_cur_bgain = 0x0100;

	XIntc_Connect(&AxiIntc, RD_IRQ_INTR, (XInterruptHandler)XVFrmbufRd_InterruptHandler, &v_frmbuf_rd);
	XIntc_Connect(&AxiIntc, ISP_IRQ_INTR, (XInterruptHandler)isp_isr, &cisp_inst);
	XIntc_Connect(&AxiIntc, WR_IRQ_INTR, (XInterruptHandler)XVFrmbufWr_InterruptHandler, &v_frmbuf_wr);
	XIntc_Connect(&AxiIntc, WR1_IRQ_INTR, (XInterruptHandler)XVFrmbufWr_InterruptHandler, &v_frmbuf_wr1);
	XIntc_Enable(&AxiIntc, RD_IRQ_INTR);
	XIntc_Enable(&AxiIntc, ISP_IRQ_INTR);
	XIntc_Enable(&AxiIntc, WR_IRQ_INTR);
	XIntc_Enable(&AxiIntc, WR1_IRQ_INTR);

	cisp_ppl_init_hw(SNS_BAYER, SNS_WIDTH, SNS_HEIGHT, DISP_WIDTH, DISP_HEIGHT);

	v_frmbuf_wr_init_rgb8(rgbptr, 0, DISP_WIDTH, DISP_HEIGHT);

	v_frmbuf_wr1_init_rgb8(rgbptr + 0x1000000, 0, SNS_WIDTH, SNS_HEIGHT);

	v_frmbuf_rd_init_raw(rawptr, 0, 10, SNS_WIDTH, SNS_HEIGHT);

	return 0;
}

int isp_pipe_handler(void)
{
	isp_ae_handler(&isp_context);
	isp_awb_handler(&isp_context);

	//unsigned long long pix_cnt = XIL_ISP_LITE_mReadReg(ISP_BASE, ISP_REG_STAT_AE_PIX_CNT_L) | ((unsigned long long)XIL_ISP_LITE_mReadReg(ISP_BASE, ISP_REG_STAT_AE_PIX_CNT_H) << 32);
	//unsigned long long luma_sum = XIL_ISP_LITE_mReadReg(ISP_BASE, ISP_REG_STAT_AE_SUM_L) | ((unsigned long long)XIL_ISP_LITE_mReadReg(ISP_BASE, ISP_REG_STAT_AE_SUM_H) << 32);
	//printf("%llu, %llu\n", pix_cnt, luma_sum);
	return 0;
}

int isp_pipe_trigger(void)
{
	XVFrmbufWr_Start(&v_frmbuf_wr);
	XVFrmbufWr_Start(&v_frmbuf_wr1);
	XCisp_lite_Start(&cisp_inst);
	XVFrmbufRd_Start(&v_frmbuf_rd);
	return 0;
}

int isp_pipe_get_int_num(unsigned *rd_int_num, unsigned *isp_int_num, unsigned *wr_int_num)
{
	if (rd_int_num) {
		*rd_int_num = _rd_int_num;
	}
	if (isp_int_num) {
		*isp_int_num = _isp_int_num;
	}
	if (wr_int_num) {
		*wr_int_num = _wr_int_num;
	}
	return 0;
}


