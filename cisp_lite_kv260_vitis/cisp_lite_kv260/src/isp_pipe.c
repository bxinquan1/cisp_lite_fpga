#include <xil_printf.h>
#include <sleep.h>
#include <stdio.h>
#include <string.h>
#include <math.h>

#include "sys_intc.h"
#include "xv_frmbufwr_l2.h"
#include "xv_frmbufrd_l2.h"
#include "isp_pipe.h"
#include "isp_cfg.h"
#include "xcisp_lite.h"

#include "ov5647.h"
#include "ar1335.h"
#include "imx219.h"
#include "hw_config.h"

#define V_FRM_RD_ID	    XPAR_ISP_PPL_CISP_RD_DEVICE_ID
#define V_FRM_RD_S_ID   XPAR_ISP_PPL_CISP_RD_S_DEVICE_ID
#define V_FRM_WR_ID	    XPAR_ISP_PPL_CISP_WR_DEVICE_ID
#define V_FRM_WR1_ID	XPAR_ISP_PPL_CISP_WR_1_DEVICE_ID
#define V_TDN_RD_ID     XPAR_ISP_PPL_TDN_RD_DEVICE_ID
#define V_TDN_WR_ID	    XPAR_ISP_PPL_TDN_WR_DEVICE_ID

/* Use instance-named INTC IDs. Canonical XPAR_INTC_0_V_FRMBUF_WR_N_VEC_ID
 * order changes when Platform is regenerated (4 identical v_frmbuf_wr IPs). */
#define ISP_IRQ_INTR    XPAR_AXI_INTC_ISP_PPL_CISP_LITE_INTERRUPT_INTR
#define RD_IRQ_INTR	    XPAR_AXI_INTC_ISP_PPL_CISP_RD_INTERRUPT_INTR
#define RD_S_IRQ_INTR	XPAR_AXI_INTC_ISP_PPL_CISP_RD_S_INTERRUPT_INTR
#define WR_IRQ_INTR	    XPAR_AXI_INTC_ISP_PPL_CISP_WR_INTERRUPT_INTR
#define WR1_IRQ_INTR    XPAR_AXI_INTC_ISP_PPL_CISP_WR_1_INTERRUPT_INTR
#define TDN_RD_IRQ_INTR	XPAR_AXI_INTC_ISP_PPL_TDN_RD_INTERRUPT_INTR
#define TDN_WR_IRQ_INTR	XPAR_AXI_INTC_ISP_PPL_TDN_WR_INTERRUPT_INTR

static volatile unsigned _rd_int_num;
static volatile unsigned _rd_s_int_num;
static volatile unsigned _wr_int_num;
static volatile unsigned _wr_1_int_num;
static volatile unsigned _isp_int_num;
static volatile unsigned _isp_tdn_rd_int_num;
static volatile unsigned _isp_tdn_wr_int_num;

static XV_FrmbufRd_l2     v_frmbuf_rd;
static XV_FrmbufRd_l2     v_frmbuf_rd_s;
static XV_FrmbufWr_l2     v_frmbuf_wr;
static XV_FrmbufWr_l2     v_frmbuf_wr1;
static XV_FrmbufRd_l2     v_isp_tdn_rd;
static XV_FrmbufWr_l2     v_isp_tdn_wr;
static XCisp_lite         cisp_inst = {0};

static void isp_cfg_set_u(u32 mem[], int byte_off, int bit_w, u32 val)
{
	int sh = (byte_off & 3) * 8;
	u32 mask = (bit_w >= 32) ? 0xffffffffu : ((1u << bit_w) - 1u);
	mem[byte_off >> 2] &= ~(mask << sh);
	mem[byte_off >> 2] |= (val & mask) << sh;
}

static u32 isp_cfg_get_u(const u32 mem[], int byte_off, int bit_w)
{
	int sh = (byte_off & 3) * 8;
	u32 mask = (bit_w >= 32) ? 0xffffffffu : ((1u << bit_w) - 1u);
	return (mem[byte_off >> 2] >> sh) & mask;
}


static void _v_frmbuf_rd_callback(void *data)
{
	(void)data;
	_rd_int_num ++;
}

static void _v_frmbuf_rd_s_callback(void *data)
{
	(void)data;
	_rd_s_int_num ++;
}

static int v_frmbuf_rd_init_raw(XV_FrmbufRd_l2 *inst, u16 device_id,
		void (*done_cb)(void *), UINTPTR yptr,
		unsigned bits, unsigned width, unsigned height)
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

	Status = XVFrmbufRd_Initialize(inst, device_id);
	if (Status != XST_SUCCESS) {
		xil_printf("ERROR:: Frame Buffer Read initialization failed %d(%04X)\r\n", Status, Status);
		return XST_FAILURE;
	}

	Status = XVFrmbufRd_SetMemFormat(inst, StrideInBytes, Cfmt, &VidStream);
	if (Status != XST_SUCCESS) {
		xil_printf("ERROR:: Unable to configure Frame Buffer Read %d(%04X)\r\n", Status, Status);
		return XST_FAILURE;
	}

	Status = XVFrmbufRd_SetBufferAddr(inst, yptr);
	if (Status != XST_SUCCESS) {
		xil_printf("ERROR:: Unable to configure Frame Buffer Read buffer address %d(%04X)\r\n", Status, Status);
		return XST_FAILURE;
	}

	XVFrmbufRd_SetCallback(inst, XVFRMBUFRD_HANDLER_DONE, done_cb, inst);
	XVFrmbufRd_InterruptEnable(inst, XVFRMBUFRD_IRQ_DONE_MASK);
	xil_printf("INFO: FRMBUF RD configured\r\n");
	return Status;
}


static void _v_isp_tdn_rd_callback(void *data)
{
	(void)data;
	_isp_tdn_rd_int_num ++;
}

static int v_frmbuf_rd_init_yuv(XV_FrmbufRd_l2 *inst, u16 device_id,
		void (*done_cb)(void *), UINTPTR yptr,
		unsigned width, unsigned height)
{
	int Status;
	XVidC_ColorFormat Cfmt;
	XVidC_VideoStream VidStream = {0};
	u32 StrideInBytes = 0;

	Cfmt = XVIDC_CSF_MEM_YUV8;
	StrideInBytes = ALIGN(width * 3, 256); //YUV888

	VidStream.ColorFormatId = XVIDC_CSF_YCRCB_444;
	VidStream.ColorDepth = XVIDC_BPC_8;
	VidStream.PixPerClk = XVIDC_PPC_2;
	VidStream.VmId = XVIDC_VM_CUSTOM;
	VidStream.FrameRate = XVidC_GetFrameRate(XVIDC_VM_1920x1080_30_P);
	VidStream.Timing = *(XVidC_GetTimingInfo(XVIDC_VM_1920x1080_30_P));
	VidStream.AspectRatio = XVIDC_AR_4_3;
	VidStream.IsInterlaced = 0;
	VidStream.Is3D = 0;
	VidStream.Timing.HActive = width;
	VidStream.Timing.VActive = height;

	Status = XVFrmbufRd_Initialize(inst, device_id);
	if (Status != XST_SUCCESS) {
		xil_printf("ERROR:: Frame Buffer Read initialization failed %d(%04X)\r\n", Status, Status);
		return XST_FAILURE;
	}

	Status = XVFrmbufRd_SetMemFormat(inst, StrideInBytes, Cfmt, &VidStream);
	if (Status != XST_SUCCESS) {
		xil_printf("ERROR:: Unable to configure Frame Buffer Read %d(%04X)\r\n", Status, Status);
		return XST_FAILURE;
	}

	Status = XVFrmbufRd_SetBufferAddr(inst, yptr);
	if (Status != XST_SUCCESS) {
		xil_printf("ERROR:: Unable to configure Frame Buffer Read buffer address %d(%04X)\r\n", Status, Status);
		return XST_FAILURE;
	}

	XVFrmbufRd_SetCallback(inst, XVFRMBUFRD_HANDLER_DONE, done_cb, inst);
	XVFrmbufRd_InterruptEnable(inst, XVFRMBUFRD_IRQ_DONE_MASK);
	xil_printf("INFO: FRMBUF RD configured\r\n");
	return Status;
}


static void _v_frmbuf_wr_callback(void *data)
{
	(void)data;
	_wr_int_num ++;
}

static void _v_frmbuf_wr_1_callback(void *data)
{
	(void)data;
	_wr_1_int_num ++;
}

static int v_frmbuf_wr_init_rgb8(XV_FrmbufWr_l2 *inst, u16 device_id,
		void (*done_cb)(void *), UINTPTR yptr, UINTPTR cptr, unsigned width, unsigned height)
{
	int Status;
	XVidC_ColorFormat Cfmt;
	XVidC_VideoStream VidStream = {0};
	u32 StrideInBytes;

	Cfmt = XVIDC_CSF_MEM_BGR8;
	StrideInBytes = ALIGN(width*3, 256);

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

	Status = XVFrmbufWr_Initialize(inst, device_id);
	if (Status != XST_SUCCESS) {
		xil_printf("ERROR:: Frame Buffer Write initialization failed %d(%04X)\r\n", Status, Status);
		return XST_FAILURE;
	}

	Status = XVFrmbufWr_SetMemFormat(inst, StrideInBytes, Cfmt, &VidStream);
	if (Status != XST_SUCCESS) {
		xil_printf("ERROR:: Unable to configure Frame Buffer Write %d(%04X)\r\n", Status, Status);
		return XST_FAILURE;
	}

	Status = XVFrmbufWr_SetBufferAddr(inst, yptr);
	if (Status != XST_SUCCESS) {
		xil_printf("ERROR:: Unable to configure Frame Buffer Write buffer address %d(%04X)\r\n", Status, Status);
		return XST_FAILURE;
	}

	if ((Cfmt == XVIDC_CSF_MEM_Y_UV8) || (Cfmt == XVIDC_CSF_MEM_Y_UV8_420) ||
	    (Cfmt == XVIDC_CSF_MEM_Y_UV10) || (Cfmt == XVIDC_CSF_MEM_Y_UV10_420)) {
		Status = XVFrmbufWr_SetChromaBufferAddr(inst, cptr);
		if (Status != XST_SUCCESS) {
			xil_printf("ERROR:: Unable to configure Frame Buffer Write chroma buffer address %d(%04X)\r\n", Status, Status);
			return XST_FAILURE;
		}
	}

	XVFrmbufWr_SetCallback(inst, XVFRMBUFWR_HANDLER_DONE, done_cb, inst);
	XVFrmbufWr_InterruptEnable(inst, XVFRMBUFWR_IRQ_DONE_MASK);
	xil_printf("INFO: FRMBUF WR configured\r\n");
	return Status;
}

static void _v_isp_tdn_wr_callback(void *data)
{
	(void)data;
	_isp_tdn_wr_int_num ++;
}

static int v_frmbuf_wr_init_yuv(XV_FrmbufWr_l2 *inst, u16 device_id,
		void (*done_cb)(void *), UINTPTR yptr, unsigned width, unsigned height)
{
	int Status;
	XVidC_ColorFormat Cfmt;
	XVidC_VideoStream VidStream = {0};
	u32 StrideInBytes;

	Cfmt = XVIDC_CSF_MEM_YUV8;
	StrideInBytes = ALIGN(width*3, 256);

	VidStream.ColorFormatId = XVIDC_CSF_YCRCB_444;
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

	Status = XVFrmbufWr_Initialize(inst, device_id);
	if (Status != XST_SUCCESS) {
		xil_printf("ERROR:: Frame Buffer Write initialization failed %d(%04X)\r\n", Status, Status);
		return XST_FAILURE;
	}

	Status = XVFrmbufWr_SetMemFormat(inst, StrideInBytes, Cfmt, &VidStream);
	if (Status != XST_SUCCESS) {
		xil_printf("ERROR:: Unable to configure Frame Buffer Write %d(%04X)\r\n", Status, Status);
		return XST_FAILURE;
	}

	Status = XVFrmbufWr_SetBufferAddr(inst, yptr);
	if (Status != XST_SUCCESS) {
		xil_printf("ERROR:: Unable to configure Frame Buffer Write buffer address %d(%04X)\r\n", Status, Status);
		return XST_FAILURE;
	}

	XVFrmbufWr_SetCallback(inst, XVFRMBUFWR_HANDLER_DONE, done_cb, inst);
	XVFrmbufWr_InterruptEnable(inst, XVFRMBUFWR_IRQ_DONE_MASK);
	xil_printf("INFO: FRMBUF WR configured\r\n");
	return Status;
}


static void isp_isr(UINTPTR isr_context)
{
	XCisp_lite_InterruptGetStatus((XCisp_lite *)isr_context); //clear on read
	// printf("isp_isr\n");
	_isp_int_num ++;
	// XCisp_lite_Start(&cisp_inst);
	// isp_pipe_trigger();
}

static unsigned short dpc_threshold = 1024;
static unsigned short blc_black_val[4] = {160,160,160,160};
static unsigned short blc_mul_coeff[4] = {266,266,266,266};
static unsigned short hdr_ratio = 4096;
static unsigned short hdr_th_lo = 3400;
static unsigned short hdr_th_hi = 3800;
static unsigned short hdr_sat_th = 3800;
static unsigned short hdr_noise_th = 32;
static unsigned short hdr_motion_th = 8192;
static unsigned char  bnr_space_kernel_1[3*3] = {25,27,25,27,31,27,25,27,25};
static unsigned char  bnr_space_kernel_2[2*2] = {29,29,29,29};
static unsigned short bnr_color_curve_x[9]= {10,20,40,80,100,150,200,300,400};
static unsigned char  bnr_color_curve_y[9] = {25,15,7,3,1,0,0,0,0};
static unsigned short dgain_gain = 0x100;
static unsigned short wb_gain[3] = {0x1e8,0x100,0x191};
//static unsigned short ccm_matrix[3*3] = { 0,256,0,0,256,0,0,256,0 };
static unsigned short ccm_matrix[3*3] = { 416,-160,0,-48,336,-32,16,-192,432 };
static unsigned short ccm_offset[3] = {0, 0, 0};

/* 1: auto DRC from AE hist; 0: fixed drc_lut_table only */
#define DRC_AUTO 1

/* Linear-light 16->8 tone compress for HDR (Y>>8 index). Inverse-gamma of the
 * former display curve so GAMMA (1/2.2) does the OETF. Lifts 12-bit long range
 * (idx 0..15) and compresses short*ratio highlights (idx 16..255). */
static unsigned char drc_lut_table[256] = {0,13,22,29,37,45,52,60,66,73,76,78,81,83,85,88,90,91,93,95,97,98,100,102,103,105,106,107,109,110,110,111,113,114,116,117,119,120,121,123,124,126,127,129,129,130,132,133,133,135,137,138,138,140,141,141,143,143,145,146,146,148,148,149,149,151,153,153,154,154,156,156,158,158,158,159,159,161,161,163,163,165,165,166,166,166,168,168,170,170,170,172,172,172,173,173,175,175,175,177,177,177,179,179,179,181,181,181,182,182,182,184,184,184,186,186,186,188,188,188,190,190,190,190,192,192,192,194,194,194,194,196,196,196,197,197,197,197,199,199,199,199,201,201,201,201,203,203,203,203,205,205,205,205,207,207,207,207,207,209,209,209,209,211,211,211,211,211,213,213,213,213,215,215,215,215,215,217,217,217,217,217,219,219,219,219,219,221,221,221,221,221,221,223,223,223,223,225,225,225,225,227,227,227,229,229,229,229,231,231,231,231,234,234,234,234,236,236,236,236,238,238,238,238,240,240,240,240,242,242,242,242,244,244,244,244,246,246,246,246,248,248,248,248,248,251,251,251,251,253,253,253,253,253,255,255};
static unsigned char gamma_lut_table[(1 << 8)*3] = {0,19,27,33,38,42,47,50,54,57,60,63,66,68,71,74,76,78,81,83,85,87,89,91,93,95,97,99,100,102,104,106,107,109,111,112,114,116,117,119,120,122,123,125,126,127,129,130,132,133,134,136,137,138,139,141,142,143,144,145,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,173,174,175,176,177,178,179,179,180,181,182,183,183,184,185,186,187,187,188,189,190,190,191,192,192,193,194,195,195,196,197,197,198,199,199,200,201,201,202,203,203,204,204,205,206,206,207,208,208,209,209,210,210,211,212,212,213,213,214,214,215,216,216,217,217,218,218,219,219,220,220,221,221,222,222,223,223,224,224,225,225,226,226,227,227,228,228,229,229,230,230,230,231,231,232,232,233,233,233,234,234,235,235,236,236,236,237,237,238,238,238,239,239,240,240,240,241,241,241,242,242,242,243,243,244,244,244,245,245,245,246,246,246,246,247,247,247,248,248,248,249,249,249,250,250,250,250,251,251,251,251,252,252,252,252,253,253,253,253,254,254,254,254,254,254,255,255,255,255,0,19,27,33,38,42,47,50,54,57,60,63,66,68,71,74,76,78,81,83,85,87,89,91,93,95,97,99,100,102,104,106,107,109,111,112,114,116,117,119,120,122,123,125,126,127,129,130,132,133,134,136,137,138,139,141,142,143,144,145,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,173,174,175,176,177,178,179,179,180,181,182,183,183,184,185,186,187,187,188,189,190,190,191,192,192,193,194,195,195,196,197,197,198,199,199,200,201,201,202,203,203,204,204,205,206,206,207,208,208,209,209,210,210,211,212,212,213,213,214,214,215,216,216,217,217,218,218,219,219,220,220,221,221,222,222,223,223,224,224,225,225,226,226,227,227,228,228,229,229,230,230,230,231,231,232,232,233,233,233,234,234,235,235,236,236,236,237,237,238,238,238,239,239,240,240,240,241,241,241,242,242,242,243,243,244,244,244,245,245,245,246,246,246,246,247,247,247,248,248,248,249,249,249,250,250,250,250,251,251,251,251,252,252,252,252,253,253,253,253,254,254,254,254,254,254,255,255,255,255,0,19,27,33,38,42,47,50,54,57,60,63,66,68,71,74,76,78,81,83,85,87,89,91,93,95,97,99,100,102,104,106,107,109,111,112,114,116,117,119,120,122,123,125,126,127,129,130,132,133,134,136,137,138,139,141,142,143,144,145,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,173,174,175,176,177,178,179,179,180,181,182,183,183,184,185,186,187,187,188,189,190,190,191,192,192,193,194,195,195,196,197,197,198,199,199,200,201,201,202,203,203,204,204,205,206,206,207,208,208,209,209,210,210,211,212,212,213,213,214,214,215,216,216,217,217,218,218,219,219,220,220,221,221,222,222,223,223,224,224,225,225,226,226,227,227,228,228,229,229,230,230,230,231,231,232,232,233,233,233,234,234,235,235,236,236,236,237,237,238,238,238,239,239,240,240,240,241,241,241,242,242,242,243,243,244,244,244,245,245,245,246,246,246,246,247,247,247,248,248,248,249,249,249,250,250,250,250,251,251,251,251,252,252,252,252,253,253,253,253,254,254,254,254,254,254,255,255,255,255};
static unsigned char ynr_space_kernel[7*7] = {28,29,29,30,29,29,28,29,30,30,30,30,30,29,29,30,31,31,31,30,29,30,30,31,31,31,30,30,29,30,31,31,31,30,29,29,30,30,30,30,30,29,28,29,29,30,29,29,28};
static unsigned char ynr_color_weight_table[256] = {31,31,31,31,31,31,25,25,25,25,25,25,20,20,20,20,20,20,16,16,16,16,16,16,12,12,12,12,12,12,8,8,8,8,8,8,5,5,5,5,5,5,3,3,3,3,3,3,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1};
static unsigned char ynr_cnr_level = 4;
static unsigned char tdn_alpha_lut[256] = {0}; //tdn_make_alpha_lut fill
static unsigned int  tdn_sad3 = 1;
static unsigned int  tdn_sad_shift = 3;
static unsigned int  tdn_chroma = 1;
static unsigned char  ee_strength = 30;
static unsigned short stat_ae_rect[4] = {0,0,0,0};
static unsigned short stat_awb_rect[4] = {0,0,0,0};
static unsigned short stat_af_rect[4] = {0,0,0,0};
static unsigned short stat_awb_min_val[3] = {0, 0, 0};
static unsigned short stat_awb_max_val[3] = {65535,65535,65535};

static void tdn_make_alpha_lut(void)
{
	const int still_floor = 32;
	const int motion_clip = 24;
	for (int d = 0; d < 256; d++) {
		if (d >= motion_clip) {
			tdn_alpha_lut[d] = 255;
		} else {
			tdn_alpha_lut[d] = (still_floor + (255 - still_floor) * d / motion_clip);
		}
	}
}

#define OSD_HIST_W           128
#define OSD_HIST_H           128
#define OSD_HIST_RAM_BYTES   2048
#define OSD_HIST_BINS        128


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

static void cisp_ppl_init_hw(unsigned bayer, unsigned width, unsigned height, unsigned out_width, unsigned out_height, int hdr_en, int tdn_en)
{
	XCisp_lite_Config *cisp_cfg = XCisp_lite_LookupConfig(0);
	XCisp_lite_CfgInitialize(&cisp_inst, cisp_cfg);


#define TOP_LSC_GRID_M 16
#define TOP_LSC_GRID_N 12

#define TOP_OSD_RAM_SIZE             2048


	u32 isp_enable = 0;
	u32 vip_enable = 0;
	isp_enable |= 1 << TOP_ISP_EN_BIT_DPC     ;
	isp_enable |= 1 << TOP_ISP_EN_BIT_DPC_S   ;
	isp_enable |= 1 << TOP_ISP_EN_BIT_BLC     ;
	isp_enable |= 1 << TOP_ISP_EN_BIT_BLC_S   ;
	if (hdr_en) {
		isp_enable |= 1 << TOP_ISP_EN_BIT_HDR     ;
		isp_enable |= 1 << TOP_ISP_EN_BIT_DRC     ;
	}
	if (tdn_en) {
		isp_enable |= 1 << TOP_ISP_EN_BIT_TDN ;
	}
	isp_enable |= 1 << TOP_ISP_EN_BIT_GAMMA   ;
	// isp_enable |= 1 << TOP_ISP_EN_BIT_BNR     ;
	isp_enable |= 1 << TOP_ISP_EN_BIT_DGAIN   ;
	// isp_enable |= 1 << TOP_ISP_EN_BIT_LSC     ;
	isp_enable |= 1 << TOP_ISP_EN_BIT_DEMOSAIC;
	isp_enable |= 1 << TOP_ISP_EN_BIT_WB      ;
	isp_enable |= 1 << TOP_ISP_EN_BIT_CCM     ;
	isp_enable |= 1 << TOP_ISP_EN_BIT_CSC     ;
	// isp_enable |= 1 << TOP_ISP_EN_BIT_YUVNR   ;
	// isp_enable |= 1 << TOP_ISP_EN_BIT_EE      ;
	isp_enable |= 1 << TOP_ISP_EN_BIT_STAT_AE ;
	isp_enable |= 1 << TOP_ISP_EN_BIT_STAT_AWB;
	isp_enable |= 1 << TOP_ISP_EN_BIT_STAT_AF ;

	vip_enable |= 1 << TOP_VIP_EN_BIT_YUV2RGB    ;
	// vip_enable |= 1 << TOP_VIP_EN_BIT_CROP       ;
	vip_enable |= 1 << TOP_VIP_EN_BIT_DSCALE     ;
	vip_enable |= 1 << TOP_VIP_EN_BIT_OSD       ;
	// vip_enable |= 1 << TOP_VIP_EN_BIT_YUV444TO422;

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
	stat_af_rect[0] = width/4;
	stat_af_rect[1] = height/4;
	stat_af_rect[2] = width/2;
	stat_af_rect[3] = height/2;
	
	unsigned short crop_rect[4] = {0};
	crop_rect[0] = (width - out_width) / 2 / 4 * 4;
	crop_rect[1] = (height - out_height) / 2 / 4 * 4;
	crop_rect[2] = out_width;
	crop_rect[3] = out_height;

	// if (out_width <= width / 2 && out_height <= height / 2) {
	// 	vip_enable |= 1 << TOP_VIP_EN_BIT_DSCALE;
	// 	crop_rect[0] = (width - out_width * 2) / 2 / 4 * 4;
	// 	crop_rect[1] = (height - out_height * 2) / 2 / 4 * 4;
	// 	crop_rect[2] = out_width * 2;
	// 	crop_rect[3] = out_height * 2;
	// }
	u32 dscale_resolution = (out_height << 16) | out_width;

	unsigned short osd_rect[4] = {16, 0, OSD_HIST_W, OSD_HIST_H};
	unsigned short osd_rect_1[4] = {0, 0, 0, 0};
	/* OSD sits after YUV2RGB: pixel/stream order is GBR (cvip_yuv2rgb ch0/1/2). */
	unsigned osd_color_fg = 0x0000ff; /* G=0xC0 B=0 R=0, green bars */
	unsigned osd_color_bg = 0x202020; /* G/B/R=0x20, dark panel */
	unsigned char osd_blend = 255;

	osd_rect[1] = (out_height > OSD_HIST_H + 16) ? (out_height - OSD_HIST_H - 16) : 0;
	u32 vip_enable_1 = 0; /* 1 << TOP_VIP_EN_BIT_CROP */
	unsigned short crop_rect_1[4] = {0};

	u32 isp_cfg[TOP_ISP_CFG_SIZE] = {0};
	int i;
	isp_cfg_set_u(isp_cfg, TOP_CFG_BAYER, 8, bayer);
	isp_cfg_set_u(isp_cfg, TOP_CFG_RESOLUTION, 32, ((u32)height << 16) | (u32)width);
	isp_cfg_set_u(isp_cfg, TOP_CFG_ENABLE, 32, isp_enable);
	isp_cfg_set_u(isp_cfg, TOP_CFG_VIP0_ENABLE, 32, vip_enable);
	isp_cfg_set_u(isp_cfg, TOP_CFG_VIP1_ENABLE, 32, vip_enable_1);
	isp_cfg_set_u(isp_cfg, TOP_CFG_DPC_THRESHOLD, 16, dpc_threshold);
	isp_cfg_set_u(isp_cfg, TOP_CFG_DPC_S_THRESHOLD, 16, dpc_threshold);
	for (i = 0; i < 4; i++) {
		isp_cfg_set_u(isp_cfg, TOP_CFG_BLC_BLACK_VAL + i * 2, 16, blc_black_val[i]);
		isp_cfg_set_u(isp_cfg, TOP_CFG_BLC_S_BLACK_VAL + i * 2, 16, blc_black_val[i]);
		isp_cfg_set_u(isp_cfg, TOP_CFG_BLC_MUL_COEFF + i * 2, 16, blc_mul_coeff[i]);
		isp_cfg_set_u(isp_cfg, TOP_CFG_BLC_S_MUL_COEFF + i * 2, 16, blc_mul_coeff[i]);
		isp_cfg_set_u(isp_cfg, TOP_CFG_BNR_SPACE_KERNEL_2 + i * 1, 8, bnr_space_kernel_2[i]);
		isp_cfg_set_u(isp_cfg, TOP_CFG_STAT_AE_RECT + i * 2, 16, stat_ae_rect[i]);
		isp_cfg_set_u(isp_cfg, TOP_CFG_STAT_AWB_RECT + i * 2, 16, stat_awb_rect[i]);
		isp_cfg_set_u(isp_cfg, TOP_CFG_STAT_AF_RECT + i * 2, 16, stat_af_rect[i]);
		isp_cfg_set_u(isp_cfg, TOP_CFG_VIP0_CROP_RECT + i * 2, 16, crop_rect[i]);
		isp_cfg_set_u(isp_cfg, TOP_CFG_VIP0_OSD_RECT + i * 2, 16, osd_rect[i]);
		isp_cfg_set_u(isp_cfg, TOP_CFG_VIP1_CROP_RECT + i * 2, 16, crop_rect_1[i]);
		isp_cfg_set_u(isp_cfg, TOP_CFG_VIP1_OSD_RECT + i * 2, 16, osd_rect_1[i]);
	}
	for (i = 0; i < 9; i++) {
		isp_cfg_set_u(isp_cfg, TOP_CFG_BNR_SPACE_KERNEL_1 + i * 1, 8, bnr_space_kernel_1[i]);
		isp_cfg_set_u(isp_cfg, TOP_CFG_BNR_COLOR_CURVE_X + i * 2, 16, bnr_color_curve_x[i]);
		isp_cfg_set_u(isp_cfg, TOP_CFG_BNR_COLOR_CURVE_Y + i * 1, 8, bnr_color_curve_y[i]);
		isp_cfg_set_u(isp_cfg, TOP_CFG_CCM_MATRIX + i * 2, 16, ccm_matrix[i]);
	}
	for (i = 0; i < 3; i++) {
		isp_cfg_set_u(isp_cfg, TOP_CFG_STAT_AWB_MIN_VAL + i * 2, 16, stat_awb_min_val[i]);
		isp_cfg_set_u(isp_cfg, TOP_CFG_STAT_AWB_MAX_VAL + i * 2, 16, stat_awb_max_val[i]);
		isp_cfg_set_u(isp_cfg, TOP_CFG_WB_GAIN + i * 2, 16, wb_gain[i]);
		isp_cfg_set_u(isp_cfg, TOP_CFG_CCM_OFFSET + i * 2, 16, ccm_offset[i]);
	}
	isp_cfg_set_u(isp_cfg, TOP_CFG_HDR_RATIO, 16, hdr_ratio);
	isp_cfg_set_u(isp_cfg, TOP_CFG_HDR_TH, 32, ((u32)hdr_th_hi << 16) | hdr_th_lo);
	isp_cfg_set_u(isp_cfg, TOP_CFG_HDR_SAT_NOISE, 32, ((u32)hdr_noise_th << 16) | hdr_sat_th);
	isp_cfg_set_u(isp_cfg, TOP_CFG_HDR_MOTION_TH, 16, hdr_motion_th);
	isp_cfg_set_u(isp_cfg, TOP_CFG_DGAIN_GAIN, 16, dgain_gain);
	isp_cfg_set_u(isp_cfg, TOP_CFG_LSC_GRID_WIDTH, 16, grid_width);
	isp_cfg_set_u(isp_cfg, TOP_CFG_LSC_GRID_HEIGHT, 16, grid_height);
	isp_cfg_set_u(isp_cfg, TOP_CFG_LSC_GRID_WIDTH_MUL, 16, grid_width_mul);
	isp_cfg_set_u(isp_cfg, TOP_CFG_LSC_GRID_WIDTH_RSHIFT, 8, grid_width_rshift);
	isp_cfg_set_u(isp_cfg, TOP_CFG_LSC_GRID_HEIGHT_MUL, 16, grid_height_mul);
	isp_cfg_set_u(isp_cfg, TOP_CFG_LSC_GRID_HEIGHT_RSHIFT, 8, grid_height_rshift);
	isp_cfg_set_u(isp_cfg, TOP_CFG_STAT_AF_THRESHOLD, 8, 5);
	for (i = 0; i < 49; i++) {
		isp_cfg_set_u(isp_cfg, TOP_CFG_YNR_SPACE_KERNEL + i * 1, 8, ynr_space_kernel[i]);
	}
	isp_cfg_set_u(isp_cfg, TOP_CFG_YNR_CNR_LEVEL, 8, ynr_cnr_level);
	isp_cfg_set_u(isp_cfg, TOP_CFG_TDN_CTRL, 8, (tdn_chroma << 4) | (tdn_sad_shift << 1) | tdn_sad3);
	isp_cfg_set_u(isp_cfg, TOP_CFG_EE_STRENGTH, 8, ee_strength);
	isp_cfg_set_u(isp_cfg, TOP_CFG_VIP0_DSCALE_RESOLUTION, 32, dscale_resolution);
	isp_cfg_set_u(isp_cfg, TOP_CFG_VIP0_OSD_COLOR_FG, 32, osd_color_fg);
	isp_cfg_set_u(isp_cfg, TOP_CFG_VIP0_OSD_COLOR_BG, 32, osd_color_bg);
	isp_cfg_set_u(isp_cfg, TOP_CFG_VIP0_OSD_BLEND, 8, osd_blend);
	isp_cfg_set_u(isp_cfg, TOP_CFG_VIP0_YUV444TO422_MODE, 8, 0);
	isp_cfg_set_u(isp_cfg, TOP_CFG_VIP1_DSCALE_RESOLUTION, 32, dscale_resolution);
	isp_cfg_set_u(isp_cfg, TOP_CFG_VIP1_OSD_COLOR_FG, 32, osd_color_fg);
	isp_cfg_set_u(isp_cfg, TOP_CFG_VIP1_OSD_COLOR_BG, 32, osd_color_bg);
	isp_cfg_set_u(isp_cfg, TOP_CFG_VIP1_OSD_BLEND, 8, osd_blend);
	isp_cfg_set_u(isp_cfg, TOP_CFG_VIP1_YUV444TO422_MODE, 8, 0);

	XCisp_lite_Write_isp_cfg_Words(&cisp_inst, 0, isp_cfg, TOP_ISP_CFG_SIZE);
	XCisp_lite_Write_lsc_grid_gain_table_Bytes(&cisp_inst, 0, (char *)grid_gain_table, sizeof(grid_gain_table));
	XCisp_lite_Write_drc_lut_table_Bytes(&cisp_inst, 0, (char *)drc_lut_table, sizeof(drc_lut_table));
	XCisp_lite_Write_gamma_lut_table_Bytes(&cisp_inst, 0, (char *)gamma_lut_table, sizeof(gamma_lut_table));
	XCisp_lite_Write_ynr_color_weight_table_Bytes(&cisp_inst, 0, (char *)ynr_color_weight_table, sizeof(ynr_color_weight_table));
	tdn_make_alpha_lut();
	XCisp_lite_Write_tdn_alpha_lut_Bytes(&cisp_inst, 0, (char *)tdn_alpha_lut, sizeof(tdn_alpha_lut));
	{
		unsigned char osd_ram_zero[OSD_HIST_RAM_BYTES];
		memset(osd_ram_zero, 0, sizeof(osd_ram_zero));
		XCisp_lite_Write_osd_ram_Bytes(&cisp_inst, 0, (char *)osd_ram_zero, sizeof(osd_ram_zero));
		XCisp_lite_Write_osd_ram_1_Bytes(&cisp_inst, 0, (char *)osd_ram_zero, sizeof(osd_ram_zero));
	}

	printf("format %u %u x %u enable %x\n",
			isp_cfg_get_u(isp_cfg, TOP_CFG_BAYER, 8),
			isp_cfg_get_u(isp_cfg, TOP_CFG_RESOLUTION, 16),
			isp_cfg_get_u(isp_cfg, TOP_CFG_RESOLUTION, 32) >> 16,
			isp_cfg_get_u(isp_cfg, TOP_CFG_ENABLE, 32));

	XCisp_lite_InterruptEnable(&cisp_inst, 1<<0);//ap_done interrupt
	XCisp_lite_InterruptGlobalEnable(&cisp_inst);

	XCisp_lite_Start(&cisp_inst);
}

void _set_exposure(unsigned exposure, void* priv_data)
{
#if SNS_TYPE == SNS_TYPE_AR1335
	ar1335_set_exposure(exposure);
#endif
#if SNS_TYPE == SNS_TYPE_IMX219
	imx219_set_exposure(exposure);
#endif
#if SNS_TYPE == SNS_TYPE_OV5647
	ov5647_set_exposure(exposure);
#endif
}
void _set_gain(unsigned gain, void* priv_data)
{
#if SNS_TYPE == SNS_TYPE_AR1335
	ar1335_set_gain(gain);
#endif
#if SNS_TYPE == SNS_TYPE_IMX219
	imx219_set_gain(gain);
#endif
#if SNS_TYPE == SNS_TYPE_OV5647
	ov5647_set_gain(gain);
#endif
}

static void _set_focus(unsigned focus_pos/*0-1023*/, void* priv_data)
{
#if SNS_TYPE == SNS_TYPE_AR1335
	vcm_set_value(focus_pos);
#endif
}

enum {
	AF_STATE_INIT = 0,
	AF_STATE_COARSE,
	AF_STATE_FINE,
	AF_STATE_GOTO_BEST,
	AF_STATE_LOCKED
};

#define AE_HIST_BINS     256
#define AE_HIST_ENTRIES  (AE_HIST_BINS * 4)
#define AE_HIST_WORDS    (AE_HIST_ENTRIES * 2) /* 36b/entry: lo32 + hi4 */
#define AE_PERCENTILE    55
#define AE_SAT_RATIO_MAX 5

typedef struct {
	u64 ae_cnt[4];
	u64 ae_sum[4];
	u64 awb_cnt[3];
	u64 awb_sum[3];
	u64 af_fv[2];
	u64 af_cnt[2];
	u64 ae_hist_g[AE_HIST_BINS];
} IspStat;

typedef struct {
	XCisp_lite* pinst;
	//CMOS I/F
	void (*pfn_set_exposure)(unsigned exposure, void* priv_data);
	void (*pfn_set_gain)(unsigned gain, void* priv_data);
	void (*pfn_set_focus)(unsigned focus_pos, void* priv_data);
	void *priv_data;

	IspStat stat;
	int tdn_en;

	//AE config
	unsigned ae_target_luminance;
	unsigned ae_max_exposure;
	unsigned ae_max_gain;

	//AE runtime (pending next-frame config)
	int hdr_en;
	unsigned ae_cur_exposure; /* long exposure when hdr_en */
	unsigned ae_cur_gain;
	unsigned ae_cur_isp_dgain;
	unsigned hdr_short_exposure;
	unsigned hdr_ratio; /* U8.8, matches TOP_CFG_HDR_RATIO */

	/* DRC: blend 0=fixed lut .. 256=extra highlight compress */
	unsigned drc_blend_w;
	unsigned drc_lut_w;
	unsigned char drc_lut[256];

	//AWB runtime (pending)
	unsigned awb_cur_rgain;
	unsigned awb_cur_bgain;

	//AF config
	unsigned af_min_pos;
	unsigned af_max_pos;
	unsigned af_coarse_step;
	unsigned af_fine_step;
	unsigned af_settle_frames;
	float    af_relock_low;  // fv/locked_fv below this -> scene change / defocus
	float    af_relock_high; // fv/locked_fv above this -> scene change (FV may rise)

	//AF runtime (af_cur_pos is pending VCM)
	unsigned af_state;
	unsigned af_cur_pos;
	unsigned af_best_pos;
	float    af_best_fv;
	float    af_locked_fv; // baseline FV at lock time
	unsigned af_fine_min;
	unsigned af_fine_max;
	unsigned af_settle_cnt;
	unsigned af_unstable_cnt; // consecutive frames out of band before relock

	// last values written to HW (skip apply when unchanged)
	unsigned sns_applied_exposure;
	unsigned sns_applied_gain;
	unsigned isp_applied_dgain;
	unsigned isp_applied_rgain;
	unsigned isp_applied_bgain;
	unsigned isp_applied_drc_w;
	unsigned vcm_applied_pos;
} IspContext;

static IspContext isp_context = {0};

#if SNS_TYPE == SNS_TYPE_AR1335
static int long_hold_cnt = 0;
#endif
static void hdr_update_short_exposure(IspContext *ctx)
{
	unsigned ratio = ctx->hdr_ratio ? ctx->hdr_ratio : 4096;
	unsigned s = (unsigned)(((unsigned long)ctx->ae_cur_exposure * 256 + ratio / 2) / ratio);

	ctx->hdr_short_exposure = s < 1 ? 1 : s;
}

/* AE stat is on long BLC: odd MIPI frame idx = long, even = short (see camif ping-pong). */
static int hdr_frame_is_long(unsigned mipi_frame_idx)
{
#if SNS_TYPE == SNS_TYPE_AR1335
	if (long_hold_cnt > 0) {
		long_hold_cnt --;
		return 1;
	}
#endif
	return mipi_frame_idx & 1;
}

static u64 ae_hist_entry(const u32 *words, int idx)
{
	u64 lo = words[idx * 2];
	u64 hi = words[idx * 2 + 1] & 0x0fu;
	return lo | (hi << 32);
}

static void ae_fill_hist_g(XCisp_lite *pinst, u64 hist_g[AE_HIST_BINS])
{
	u32 hist_raw[AE_HIST_WORDS];
	int b;

	XCisp_lite_Read_stat_ae_out_hist_Words(pinst, 0, hist_raw, AE_HIST_WORDS);
	for (b = 0; b < AE_HIST_BINS; b++) {
		hist_g[b] = ae_hist_entry(hist_raw, 1 * AE_HIST_BINS + b);
		hist_g[b] += ae_hist_entry(hist_raw, 2 * AE_HIST_BINS + b);
	}
}

static void isp_read_stats(IspContext *ctx)
{
	XCisp_lite *pinst = ctx->pinst;

	XCisp_lite_Read_stat_out_Bytes(pinst, TOP_STAT_AE_OUT_CNT,
			(char *)ctx->stat.ae_cnt, sizeof(ctx->stat.ae_cnt));
	XCisp_lite_Read_stat_out_Bytes(pinst, TOP_STAT_AE_OUT_SUM,
			(char *)ctx->stat.ae_sum, sizeof(ctx->stat.ae_sum));
	XCisp_lite_Read_stat_out_Bytes(pinst, TOP_STAT_AWB_OUT_CNT,
			(char *)ctx->stat.awb_cnt, sizeof(ctx->stat.awb_cnt));
	XCisp_lite_Read_stat_out_Bytes(pinst, TOP_STAT_AWB_OUT_SUM,
			(char *)ctx->stat.awb_sum, sizeof(ctx->stat.awb_sum));
	XCisp_lite_Read_stat_out_Bytes(pinst, TOP_STAT_AF_OUT_FV,
			(char *)ctx->stat.af_fv, sizeof(ctx->stat.af_fv));
	XCisp_lite_Read_stat_out_Bytes(pinst, TOP_STAT_AF_OUT_CNT,
			(char *)ctx->stat.af_cnt, sizeof(ctx->stat.af_cnt));
	ae_fill_hist_g(pinst, ctx->stat.ae_hist_g);
}

static void isp_apply_sensor(IspContext *ctx, unsigned mipi_frame_idx)
{
	unsigned exp = ctx->ae_cur_exposure;
	unsigned gain = ctx->ae_cur_gain;

	if (ctx->hdr_en) {
		exp = hdr_frame_is_long(mipi_frame_idx)
			? ctx->ae_cur_exposure : ctx->hdr_short_exposure;
	}
	if (ctx->pfn_set_exposure && exp != ctx->sns_applied_exposure) {
		ctx->pfn_set_exposure(exp, ctx->priv_data);
		ctx->sns_applied_exposure = exp;
	}
	if (ctx->pfn_set_gain && gain != ctx->sns_applied_gain) {
		ctx->pfn_set_gain(gain, ctx->priv_data);
		ctx->sns_applied_gain = gain;
	}
}

static void isp_apply_isp_cfg(IspContext *ctx)
{
	XCisp_lite *pinst = ctx->pinst;

	if (ctx->ae_cur_isp_dgain != ctx->isp_applied_dgain) {
		u32 word = ctx->ae_cur_isp_dgain;

		XCisp_lite_Write_isp_cfg_Words(pinst, TOP_CFG_DGAIN_GAIN / 4, &word, 1);
		ctx->isp_applied_dgain = ctx->ae_cur_isp_dgain;
	}
	if (ctx->awb_cur_rgain != ctx->isp_applied_rgain
			|| ctx->awb_cur_bgain != ctx->isp_applied_bgain) {
		u16 wb[3] = {ctx->awb_cur_rgain, 0x100, ctx->awb_cur_bgain};

		XCisp_lite_Write_isp_cfg_Bytes(pinst, TOP_CFG_WB_GAIN, (char *)wb, sizeof(wb));
		ctx->isp_applied_rgain = ctx->awb_cur_rgain;
		ctx->isp_applied_bgain = ctx->awb_cur_bgain;
	}
#if DRC_AUTO
	if (ctx->drc_lut_w != ctx->isp_applied_drc_w) {
		XCisp_lite_Write_drc_lut_table_Bytes(pinst, 0, (char *)ctx->drc_lut, sizeof(ctx->drc_lut));
		ctx->isp_applied_drc_w = ctx->drc_lut_w;
//		printf("\nDRC_LUT: [");
//		for (int i = 0; i < 256; i++) {
//			printf("%u, ", ctx->drc_lut[i]);
//		}
//		printf("]\n");
	}
#endif
}

static void isp_apply_vcm(IspContext *ctx)
{
	if (!ctx->pfn_set_focus || ctx->af_cur_pos == ctx->vcm_applied_pos) {
		return;
	}
	ctx->pfn_set_focus(ctx->af_cur_pos, ctx->priv_data);
	ctx->vcm_applied_pos = ctx->af_cur_pos;
}

static void osd_hist_set_pixel(unsigned char *bmp, int x, int y)
{
	int byte_idx = (y * OSD_HIST_W + x) / 8;

	bmp[byte_idx] |= (unsigned char)(1u << (7 - (x & 7)));
}

void isp_pipe_update_ae_hist_osd(void)
{
	IspContext *pcontext = &isp_context;
	const u64 *hist256 = pcontext->stat.ae_hist_g;
	u64 hist128[OSD_HIST_BINS];
	unsigned char bmp[OSD_HIST_RAM_BYTES];
	u64 max_val = 1;
	int b, x, y;

	for (b = 0; b < OSD_HIST_BINS; b++) {
		hist128[b] = hist256[b * 2] + hist256[b * 2 + 1];
	}
	for (b = 0; b < OSD_HIST_BINS; b++) {
		if (hist128[b] > max_val) {
			max_val = hist128[b];
		}
	}
	memset(bmp, 0, sizeof(bmp));
	for (x = 0; x < OSD_HIST_BINS; x++) {
		int h = (int)((hist128[x] * (OSD_HIST_H - 1) + max_val / 2) / max_val);

		if (hist128[x] > 0 && h < 1) {
			h = 1;
		}
		for (y = OSD_HIST_H - h; y < OSD_HIST_H; y++) {
			osd_hist_set_pixel(bmp, x, y);
		}
	}
	XCisp_lite_Write_osd_ram_Bytes(&cisp_inst, 0, (char *)bmp, OSD_HIST_RAM_BYTES);
}

/* 0: mean luma (AE cnt/sum), 1: histogram P55 */
#define AE_USE_HIST 1

static void isp_ae_commit(IspContext *context,
		unsigned cur_exposure, unsigned cur_gain, unsigned cur_isp_dgain,
		unsigned tar_exposure, unsigned tar_gain, unsigned tar_isp_dgain)
{
	context->ae_cur_exposure = tar_exposure;
	context->ae_cur_gain = tar_gain;
	context->ae_cur_isp_dgain = tar_isp_dgain;
	if (context->hdr_en) {
		hdr_update_short_exposure(context);
	}
#if SNS_TYPE == SNS_TYPE_AR1335
	if (cur_exposure != tar_exposure || cur_gain != tar_gain) {
		long_hold_cnt = 2;
	}
#endif
}

/* Mean luma on Gr/Gb (AE cnt/sum). Step: expo -> again -> dgain (up), reverse when darkening. */
static void isp_ae_handler_avg(IspContext *context)
{
	const u64 *stat_ae_cnt = context->stat.ae_cnt;
	const u64 *stat_ae_sum = context->stat.ae_sum;
	unsigned cur_exposure = context->ae_cur_exposure;
	unsigned cur_gain = context->ae_cur_gain;
	unsigned cur_isp_dgain = context->ae_cur_isp_dgain;
	unsigned tar_luma = context->ae_target_luminance;
	unsigned max_exposure = context->ae_max_exposure;
	unsigned max_gain = context->ae_max_gain;
	unsigned tar_exposure = cur_exposure;
	unsigned tar_gain = cur_gain;
	unsigned tar_isp_dgain = cur_isp_dgain;
	unsigned tar_factor, expo_diff, gain_diff, isp_dgain_diff;
	u64 pix_cnt = stat_ae_cnt[1] + stat_ae_cnt[2];
	u64 luma_sum;

	if (pix_cnt == 0) {
		return;
	}
	luma_sum = (stat_ae_sum[1] + stat_ae_sum[2]) * cur_isp_dgain / 256;
	if (luma_sum == 0) {
		return;
	}
	tar_factor = (unsigned)((pix_cnt * tar_luma * 256 + luma_sum / 2) / luma_sum);
	if (tar_factor > 2 * 256) {
		tar_factor = 2 * 256;
	}

	if (tar_factor > 18 * 16) {
		expo_diff = (((cur_exposure * tar_factor) >> 8) - cur_exposure) >> 1;
		expo_diff = expo_diff > 0 ? expo_diff : 1;
		gain_diff = (((cur_gain * tar_factor) >> 8) - cur_gain) >> 1;
		gain_diff = gain_diff > 0 ? gain_diff : 1;
		isp_dgain_diff = (((cur_isp_dgain * tar_factor) >> 8) - cur_isp_dgain) >> 1;
		isp_dgain_diff = isp_dgain_diff > 0 ? isp_dgain_diff : 1;
		if (cur_exposure < max_exposure) {
			if (cur_exposure + expo_diff > max_exposure) {
				tar_exposure = max_exposure;
			} else {
				tar_exposure = cur_exposure + expo_diff;
			}
		} else if (cur_gain < max_gain) {
			if (cur_gain + gain_diff > max_gain) {
				tar_gain = max_gain;
			} else {
				tar_gain = cur_gain + gain_diff;
			}
		} else if (cur_isp_dgain < 0x0fff) {
			if (cur_isp_dgain + isp_dgain_diff > 0x0fff) {
				tar_isp_dgain = 0xfff;
			} else {
				tar_isp_dgain = cur_isp_dgain + isp_dgain_diff;
			}
		}
	} else if (tar_factor < 14 * 16) {
		expo_diff = (cur_exposure - ((cur_exposure * tar_factor) >> 8)) >> 1;
		expo_diff = expo_diff > 0 ? expo_diff : 1;
		gain_diff = (cur_gain - ((cur_gain * tar_factor) >> 8)) >> 1;
		gain_diff = gain_diff > 0 ? gain_diff : 1;
		isp_dgain_diff = (cur_isp_dgain - ((cur_isp_dgain * tar_factor) >> 8)) >> 1;
		isp_dgain_diff = isp_dgain_diff > 0 ? isp_dgain_diff : 1;
		if (cur_isp_dgain > 16 * 16) {
			if (cur_isp_dgain < 16 * 16 + isp_dgain_diff) {
				tar_isp_dgain = 16 * 16;
			} else {
				tar_isp_dgain = cur_isp_dgain - isp_dgain_diff;
			}
		} else if (cur_gain > 16 * 16) {
			if (cur_gain < 16 * 16 + gain_diff) {
				tar_gain = 16 * 16;
			} else {
				tar_gain = cur_gain - gain_diff;
			}
		} else if (cur_exposure > 1) {
			if (cur_exposure < 1 + expo_diff) {
				tar_exposure = 1;
			} else {
				tar_exposure = cur_exposure - expo_diff;
			}
		}
	}

	if (cur_exposure != tar_exposure || cur_gain != tar_gain || cur_isp_dgain != tar_isp_dgain) {
		printf("ALG_AEC: Exposure:%u Gain:0x%05X ISP_DGain:0x%03X (pixcnt:%lu sum_luma:%lu, avg_luma:%lu, target_luma:%u)\n",
				tar_exposure, tar_gain, tar_isp_dgain, pix_cnt, luma_sum, (luma_sum + pix_cnt / 2) / pix_cnt, tar_luma);
		isp_ae_commit(context, cur_exposure, cur_gain, cur_isp_dgain,
				tar_exposure, tar_gain, tar_isp_dgain);
	}
}

/*
 * AE on long BLC (before HDR/DGAIN). P55 + highlight clamp; fold isp_dgain
 * into feedback since hist has no DGAIN. Step: expo -> again -> dgain (up),
 * reverse when darkening.
 */
static void isp_ae_handler_hist(IspContext *context)
{
	const u64 *hist_g = context->stat.ae_hist_g;
	unsigned cur_exposure = context->ae_cur_exposure;
	unsigned cur_gain = context->ae_cur_gain;
	unsigned cur_isp_dgain = context->ae_cur_isp_dgain;
	unsigned tar_luma = context->ae_target_luminance;
	unsigned max_exposure = context->ae_max_exposure;
	unsigned max_gain = context->ae_max_gain;
	unsigned tar_exposure = cur_exposure;
	unsigned tar_gain = cur_gain;
	unsigned tar_isp_dgain = cur_isp_dgain;
	unsigned measured_luma = 0, effective_luma, tar_factor, err, shift, step, ideal;
	unsigned long long valid_cnt = 0, sat_cnt = 0, target, acc;
	unsigned exclude_bin, sat_bin;
	int b;

	if (context->hdr_en) {
		exclude_bin = hdr_th_hi >> 4;
		if (exclude_bin == 0 || exclude_bin > AE_HIST_BINS) {
			exclude_bin = AE_HIST_BINS;
		}
		sat_bin = exclude_bin;
	} else {
		exclude_bin = AE_HIST_BINS;
		sat_bin = 254;
	}

	for (b = 0; b < AE_HIST_BINS; b++) {
		if (b < (int)exclude_bin) {
			valid_cnt += hist_g[b];
		}
		if (b >= (int)sat_bin) {
			sat_cnt += hist_g[b];
		}
	}
	if (valid_cnt > 0) {
		target = valid_cnt * AE_PERCENTILE / 100;
		if (target == 0) {
			target = 1;
		}
		acc = 0;
		for (b = 0; b < (int)exclude_bin; b++) {
			acc += hist_g[b];
			if (acc >= target) {
				measured_luma = (unsigned)(b * 16 + 8);
				break;
			}
		}
		if (measured_luma == 0) {
			measured_luma = (unsigned)((exclude_bin - 1) * 16 + 8);
		}
	}
	if (measured_luma == 0 || valid_cnt == 0) {
		return;
	}

	/* BLC hist has no ISP dgain — close the loop in software */
	{
		unsigned dgain = cur_isp_dgain ? cur_isp_dgain : 256;

		effective_luma = (unsigned)(((unsigned long long)measured_luma * dgain + 128) / 256);
	}
	tar_factor = (unsigned)(((unsigned long long)tar_luma * 256 + effective_luma / 2) / effective_luma);
	if (tar_factor > 512) {
		tar_factor = 512;
	}
	if (tar_factor > 256 && (sat_cnt + valid_cnt) > 0
			&& sat_cnt * 100 > AE_SAT_RATIO_MAX * (sat_cnt + valid_cnt)) {
		tar_factor = 256;
	}

	err = (tar_factor > 256) ? (tar_factor - 256) : (256 - tar_factor);
	if (err <= 16) {
		return; /* ~±6% deadband */
	}
	shift = (err > 96) ? 1 : ((err > 32) ? 2 : 3);

	if (tar_factor > 256) {
		if (cur_exposure < max_exposure) {
			ideal = (unsigned)(((unsigned long long)cur_exposure * tar_factor + 128) >> 8);
			step = (ideal - cur_exposure) >> shift;
			tar_exposure = cur_exposure + (step > 0 ? step : 1);
			if (tar_exposure > max_exposure) {
				tar_exposure = max_exposure;
			}
		} else if (cur_gain < max_gain) {
			ideal = (unsigned)(((unsigned long long)cur_gain * tar_factor + 128) >> 8);
			step = (ideal - cur_gain) >> shift;
			tar_gain = cur_gain + (step > 0 ? step : 1);
			if (tar_gain > max_gain) {
				tar_gain = max_gain;
			}
		} else if (cur_isp_dgain < 0x0fff) {
			ideal = (unsigned)(((unsigned long long)cur_isp_dgain * tar_factor + 128) >> 8);
			step = (ideal - cur_isp_dgain) >> shift;
			tar_isp_dgain = cur_isp_dgain + (step > 0 ? step : 1);
			if (tar_isp_dgain > 0x0fff) {
				tar_isp_dgain = 0x0fff;
			}
		}
	} else {
		if (cur_isp_dgain > 256) {
			ideal = (unsigned)(((unsigned long long)cur_isp_dgain * tar_factor + 128) >> 8);
			step = (cur_isp_dgain - ideal) >> shift;
			tar_isp_dgain = cur_isp_dgain - (step > 0 ? step : 1);
			if (tar_isp_dgain < 256) {
				tar_isp_dgain = 256;
			}
		} else if (cur_gain > 256) {
			ideal = (unsigned)(((unsigned long long)cur_gain * tar_factor + 128) >> 8);
			step = (cur_gain - ideal) >> shift;
			tar_gain = cur_gain - (step > 0 ? step : 1);
			if (tar_gain < 256) {
				tar_gain = 256;
			}
		} else if (cur_exposure > 1) {
			ideal = (unsigned)(((unsigned long long)cur_exposure * tar_factor + 128) >> 8);
			step = (cur_exposure - ideal) >> shift;
			tar_exposure = cur_exposure - (step > 0 ? step : 1);
			if (tar_exposure < 1) {
				tar_exposure = 1;
			}
		}
	}

	if (cur_exposure != tar_exposure || cur_gain != tar_gain || cur_isp_dgain != tar_isp_dgain) {
		printf("ALG_AEC: Exposure:%u Gain:0x%05X ISP_DGain:0x%03X "
				"(valid:%llu sat:%llu luma:%u/%u target:%u tf:%u)\n",
				tar_exposure, tar_gain, tar_isp_dgain,
				valid_cnt, sat_cnt, measured_luma, effective_luma, tar_luma, tar_factor);
		isp_ae_commit(context, cur_exposure, cur_gain, cur_isp_dgain,
				tar_exposure, tar_gain, tar_isp_dgain);
	}
}

static void isp_ae_handler(IspContext *context)
{
#if AE_USE_HIST
	isp_ae_handler_hist(context);
#else
	isp_ae_handler_avg(context);
#endif
}

#if DRC_AUTO
/*
 * HDR merge is 12->16 linear: H = Long*w + Short*ratio*(1-w). DRC compresses
 * that to linear 8-bit; GAMMA then applies the 1/2.2 OETF. Never use identity:
 * mid-grey lives in the 12-bit long range (LUT idx 0..15). Blend fixed lut (lo)
 * vs extra highlight compress (hi) from long-frame highlight ratio.
 */
#define DRC_LONG_IDX    16    /* Y_16>>8 == 4096, end of 12-bit long range */
#define DRC_HI_BIN      212   /* ~3400/4095, near long-frame knee */
#define DRC_W_LO        5     /* hi_ratio < ~2%  → fixed lut */
#define DRC_W_HI        51    /* hi_ratio > ~20% → extra compress */
#define DRC_IIR_NUM     1
#define DRC_IIR_DEN     8

static unsigned drc_lut_hi_at(unsigned i)
{
	unsigned base;
	unsigned span;
	unsigned x, y;

	if (i < DRC_LONG_IDX) {
		return drc_lut_table[i];
	}
	/* Square remap of idx 16..255: flatten short*ratio highlights, still 255. */
	base = drc_lut_table[DRC_LONG_IDX];
	span = 255 - DRC_LONG_IDX;
	x = i - DRC_LONG_IDX;
	y = (x * x) / span;
	return base + (255 - base) * y / span;
}

static void isp_drc_handler(IspContext *context)
{
	const u64 *hist_g = context->stat.ae_hist_g;
	unsigned i;
	u64 total = 0;
	u64 hi_cnt = 0;
	unsigned hi_q8, w_tgt, w;

	if (!context->hdr_en) {
		return;
	}
	for (i = 0; i < AE_HIST_BINS; i++) {
		total += hist_g[i];
		if (i >= DRC_HI_BIN) {
			hi_cnt += hist_g[i];
		}
	}
	if (total == 0) {
		return;
	}

	hi_q8 = (unsigned)((hi_cnt * 256ull + total / 2) / total);
	if (hi_q8 <= DRC_W_LO) {
		w_tgt = 0;
	} else if (hi_q8 >= DRC_W_HI) {
		w_tgt = 256;
	} else {
		w_tgt = (hi_q8 - DRC_W_LO) * 256 / (DRC_W_HI - DRC_W_LO);
	}

	context->drc_blend_w = (context->drc_blend_w * (DRC_IIR_DEN - DRC_IIR_NUM)
			+ w_tgt * DRC_IIR_NUM) / DRC_IIR_DEN;

	w = context->drc_blend_w;
	if (w == context->drc_lut_w) {
		return;
	}
	if (w > context->drc_lut_w) {
		if (w - context->drc_lut_w < 4 && w != 256) {
			return;
		}
	} else if (context->drc_lut_w - w < 4 && w != 0) {
		return;
	}

	for (i = 0; i < 256; i++) {
		unsigned lo = drc_lut_table[i];
		unsigned hi = drc_lut_hi_at(i);
		unsigned v = (lo * (256 - w) + hi * w + 128) >> 8;

		if (v > 255) {
			v = 255;
		}
		context->drc_lut[i] = (unsigned char)v;
	}
	context->drc_lut[0] = 0;
	context->drc_lut[255] = 255;
	context->drc_lut_w = w;
	printf("ALG_DRC: w=%u/%u hi_q8=%u hi_cnt=%lu total=%lu\n",
			w, 256, hi_q8, hi_cnt, total);
}
#endif

static void isp_awb_handler(IspContext *context)
{
	const u64 *stat_awb_cnt = context->stat.awb_cnt;
	const u64 *stat_awb_sum = context->stat.awb_sum;
	unsigned cur_rgain = context->awb_cur_rgain;
	unsigned cur_bgain = context->awb_cur_bgain;
	u64 awb_avg_luma[3] = {0};
	unsigned tar_rgain, tar_bgain;

	if (stat_awb_cnt[0] == 0 || stat_awb_cnt[1] == 0 || stat_awb_cnt[2] == 0) {
		return;
	}
	awb_avg_luma[0] = (stat_awb_sum[0] + stat_awb_cnt[0] / 2) / stat_awb_cnt[0];
	awb_avg_luma[1] = (stat_awb_sum[1] + stat_awb_cnt[1] / 2) / stat_awb_cnt[1];
	awb_avg_luma[2] = (stat_awb_sum[2] + stat_awb_cnt[2] / 2) / stat_awb_cnt[2];
	if (awb_avg_luma[0] == 0 || awb_avg_luma[2] == 0) {
		return;
	}

	tar_rgain = ((awb_avg_luma[1] << 8) + awb_avg_luma[0] / 2) / awb_avg_luma[0];
	tar_bgain = ((awb_avg_luma[1] << 8) + awb_avg_luma[2] / 2) / awb_avg_luma[2];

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
		printf("ALG_AWB RGain:0x%03X BGain:0x%03X (avg_rgb:%lu,%lu,%lu)\n",
				tar_rgain, tar_bgain, awb_avg_luma[0], awb_avg_luma[1], awb_avg_luma[2]);
		context->awb_cur_rgain = tar_rgain;
		context->awb_cur_bgain = tar_bgain;
	}
}

static void af_move_focus(IspContext *context, unsigned pos)
{
	if (pos < context->af_min_pos) {
		pos = context->af_min_pos;
	}
	if (pos > context->af_max_pos) {
		pos = context->af_max_pos;
	}
	context->af_cur_pos = pos;
	context->af_settle_cnt = context->af_settle_frames;
}

static void af_restart(IspContext *context)
{
	context->af_best_fv = 0.0f;
	context->af_best_pos = context->af_min_pos;
	context->af_locked_fv = 0.0f;
	context->af_unstable_cnt = 0;
	context->af_state = AF_STATE_COARSE;
	af_move_focus(context, context->af_min_pos);
	printf("ALG_AF: restart coarse scan [%u..%u] step %u\n",
			context->af_min_pos, context->af_max_pos, context->af_coarse_step);
}

/*
 * Contrast AF: coarse scan -> fine scan around peak -> lock at best position.
 * FV from HW: normalized |grad|^2 of Y in ROI (H+V).
 */
static void isp_af_handler(IspContext *context)
{
	u64 fv_h = context->stat.af_fv[0];
	u64 fv_v = context->stat.af_fv[1];
	u64 cnt_h = context->stat.af_cnt[0];
	u64 cnt_v = context->stat.af_cnt[1];
	float avg_h = (cnt_h > 0) ? ((float)fv_h / (float)cnt_h) : 0.0f;
	float avg_v = (cnt_v > 0) ? ((float)fv_v / (float)cnt_v) : 0.0f;
	float fv = avg_h + avg_v;

	if (context->af_state == AF_STATE_INIT) {
		af_restart(context);
		return;
	}

	if (context->af_settle_cnt > 0) {
		context->af_settle_cnt--;
		return;
	}

	if (cnt_h == 0 && cnt_v == 0) {
		return;
	}

	unsigned cur = context->af_cur_pos;

	if (context->af_state == AF_STATE_LOCKED) {
		/*
		 * Scene / FOV change may make FV either drop (blur) or rise a lot
		 * (new texture / different content while still soft). Detect both.
		 */
		if (context->af_locked_fv > 0.0f) {
			float ratio = fv / context->af_locked_fv;
			if (ratio < context->af_relock_low || ratio > context->af_relock_high) {
				context->af_unstable_cnt++;
				if (context->af_unstable_cnt >= 3) {
					printf("ALG_AF: FV change %.2f vs locked %.2f (ratio %.2f), relock\n",
							fv, context->af_locked_fv, ratio);
					af_restart(context);
				}
			} else {
				context->af_unstable_cnt = 0;
			}
		}
		return;
	}

	if (fv > context->af_best_fv) {
		context->af_best_fv = fv;
		context->af_best_pos = cur;
	}

	printf("ALG_AF: state %u pos %u fv %.2f best_pos %u best_fv %.2f "
			"(fv_h %lu cnt_h %lu avg_h %.2f fv_v %lu cnt_v %lu avg_v %.2f)\n",
			context->af_state, cur, fv, context->af_best_pos, context->af_best_fv,
			fv_h, cnt_h, avg_h, fv_v, cnt_v, avg_v);

	if (context->af_state == AF_STATE_COARSE) {
		if (cur + context->af_coarse_step <= context->af_max_pos) {
			af_move_focus(context, cur + context->af_coarse_step);
		} else {
			unsigned half = context->af_coarse_step;
			unsigned fmin = (context->af_best_pos > context->af_min_pos + half) ?
					(context->af_best_pos - half) : context->af_min_pos;
			unsigned fmax = (context->af_best_pos + half < context->af_max_pos) ?
					(context->af_best_pos + half) : context->af_max_pos;
			context->af_fine_min = fmin;
			context->af_fine_max = fmax;
			context->af_best_fv = 0.0f; /* re-evaluate peak in fine pass */
			context->af_state = AF_STATE_FINE;
			printf("ALG_AF: coarse done, fine scan [%u..%u] step %u\n",
					fmin, fmax, context->af_fine_step);
			af_move_focus(context, fmin);
		}
	} else if (context->af_state == AF_STATE_FINE) {
		if (cur + context->af_fine_step <= context->af_fine_max) {
			af_move_focus(context, cur + context->af_fine_step);
		} else {
			context->af_state = AF_STATE_GOTO_BEST;
			printf("ALG_AF: fine done, goto best %u fv %.2f\n",
					context->af_best_pos, context->af_best_fv);
			af_move_focus(context, context->af_best_pos);
		}
	} else if (context->af_state == AF_STATE_GOTO_BEST) {
		context->af_best_fv = fv;
		context->af_locked_fv = fv;
		context->af_unstable_cnt = 0;
		context->af_state = AF_STATE_LOCKED;
		printf("ALG_AF: locked pos %u fv %.2f\n", context->af_cur_pos, fv);
	}
}


void isp_pipe_on_frame_start(unsigned mipi_frame_idx)
{
	IspContext *pcontext = &isp_context;

	isp_apply_sensor(pcontext, mipi_frame_idx);
}

int isp_pipe_init(UINTPTR rawptr, UINTPTR rgbptr, UINTPTR tdnptr, int hdr_en, int tdn_en)
{
	IspContext *pcontext = &isp_context;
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

	pcontext->pinst = &cisp_inst;
	pcontext->pfn_set_exposure = _set_exposure;
	pcontext->pfn_set_gain = _set_gain;
	pcontext->pfn_set_focus = _set_focus;
	pcontext->priv_data = NULL;
	pcontext->hdr_en = hdr_en;
	pcontext->tdn_en = tdn_en;
	pcontext->ae_target_luminance = 4095U * 18U / 100U;
	pcontext->ae_max_exposure = max_exposure;
	pcontext->ae_max_gain = max_gain;
	pcontext->ae_cur_gain = 0x0100;
	pcontext->ae_cur_isp_dgain = 0x0100;
	pcontext->ae_cur_exposure = max_exposure;
	if (hdr_en) {
		pcontext->hdr_ratio = hdr_ratio ? hdr_ratio : 4096;
		hdr_update_short_exposure(pcontext);
	}
	pcontext->sns_applied_exposure = pcontext->ae_cur_exposure;
	pcontext->sns_applied_gain = pcontext->ae_cur_gain;
	pcontext->vcm_applied_pos = 180;
	pcontext->isp_applied_dgain = pcontext->ae_cur_isp_dgain;
	pcontext->isp_applied_rgain = wb_gain[0];
	pcontext->isp_applied_bgain = wb_gain[2];
#if DRC_AUTO
	pcontext->drc_blend_w = 0;
	pcontext->drc_lut_w = 0;
	pcontext->isp_applied_drc_w = 0;
	memcpy(pcontext->drc_lut, drc_lut_table, sizeof(pcontext->drc_lut));
#endif

	pcontext->awb_cur_rgain = wb_gain[0];
	pcontext->awb_cur_bgain = wb_gain[2];
	pcontext->af_min_pos = 0;
	pcontext->af_max_pos = 1023;
	pcontext->af_coarse_step = 64;
	pcontext->af_fine_step = 8;
	pcontext->af_settle_frames = 2;
	pcontext->af_relock_low = 0.90f;
	pcontext->af_relock_high = 1.10f;
	pcontext->af_state = AF_STATE_INIT;
	pcontext->af_cur_pos = 180;
	pcontext->af_best_pos = 0;
	pcontext->af_best_fv = 0.0f;
	pcontext->af_locked_fv = 0.0f;
	pcontext->af_fine_min = 0;
	pcontext->af_fine_max = 0;
	pcontext->af_settle_cnt = 0;
	pcontext->af_unstable_cnt = 0;

	XIntc_Connect(&AxiIntc, RD_IRQ_INTR, (XInterruptHandler)XVFrmbufRd_InterruptHandler, &v_frmbuf_rd);
	XIntc_Connect(&AxiIntc, RD_S_IRQ_INTR, (XInterruptHandler)XVFrmbufRd_InterruptHandler, &v_frmbuf_rd_s);
	XIntc_Connect(&AxiIntc, ISP_IRQ_INTR, (XInterruptHandler)isp_isr, &cisp_inst);
	XIntc_Connect(&AxiIntc, WR_IRQ_INTR, (XInterruptHandler)XVFrmbufWr_InterruptHandler, &v_frmbuf_wr);
	XIntc_Connect(&AxiIntc, WR1_IRQ_INTR, (XInterruptHandler)XVFrmbufWr_InterruptHandler, &v_frmbuf_wr1);
	XIntc_Connect(&AxiIntc, TDN_WR_IRQ_INTR, (XInterruptHandler)XVFrmbufWr_InterruptHandler, &v_isp_tdn_wr);
	XIntc_Connect(&AxiIntc, TDN_RD_IRQ_INTR, (XInterruptHandler)XVFrmbufRd_InterruptHandler, &v_isp_tdn_rd);
	XIntc_Enable(&AxiIntc, RD_IRQ_INTR);
	XIntc_Enable(&AxiIntc, RD_S_IRQ_INTR);
	XIntc_Enable(&AxiIntc, ISP_IRQ_INTR);
	XIntc_Enable(&AxiIntc, WR_IRQ_INTR);
	XIntc_Enable(&AxiIntc, WR1_IRQ_INTR);
	XIntc_Enable(&AxiIntc, TDN_WR_IRQ_INTR);
	XIntc_Enable(&AxiIntc, TDN_RD_IRQ_INTR);

	_set_exposure(pcontext->ae_cur_exposure, NULL);
	_set_gain(pcontext->ae_cur_gain, NULL);
	_set_focus(180, NULL);

	cisp_ppl_init_hw(SNS_BAYER, SNS_WIDTH, SNS_HEIGHT, DISP_WIDTH, DISP_HEIGHT, hdr_en, tdn_en);
	v_frmbuf_wr_init_rgb8(&v_frmbuf_wr, V_FRM_WR_ID, _v_frmbuf_wr_callback, rgbptr, 0, DISP_WIDTH, DISP_HEIGHT);
	v_frmbuf_wr_init_rgb8(&v_frmbuf_wr1, V_FRM_WR1_ID, _v_frmbuf_wr_1_callback, rgbptr + 0x2000000, 0, SNS_WIDTH, SNS_HEIGHT);
	v_frmbuf_wr_init_yuv(&v_isp_tdn_wr, V_TDN_WR_ID, _v_isp_tdn_wr_callback, tdnptr, SNS_WIDTH, SNS_HEIGHT);
	v_frmbuf_rd_init_raw(&v_frmbuf_rd, V_FRM_RD_ID, _v_frmbuf_rd_callback, rawptr, SNS_BITS, SNS_WIDTH, SNS_HEIGHT);
	v_frmbuf_rd_init_raw(&v_frmbuf_rd_s, V_FRM_RD_S_ID, _v_frmbuf_rd_s_callback, rawptr + 0x1000000, SNS_BITS, SNS_WIDTH, SNS_HEIGHT);
	v_frmbuf_rd_init_yuv(&v_isp_tdn_rd, V_TDN_RD_ID, _v_isp_tdn_rd_callback, tdnptr, SNS_WIDTH, SNS_HEIGHT);

//	isp_pipe_update_ae_hist_osd();

	return 0;
}

int isp_pipe_handler(void)
{
	IspContext *pcontext = &isp_context;

	isp_read_stats(pcontext);
	isp_ae_handler(pcontext);
#if DRC_AUTO
	isp_drc_handler(pcontext);
#endif
	isp_awb_handler(pcontext);
	// isp_af_handler(pcontext);
	isp_apply_vcm(pcontext);

	return 0;
}

int isp_pipe_trigger(void)
{
	IspContext *pcontext = &isp_context;

	isp_apply_isp_cfg(pcontext);
	XVFrmbufWr_Start(&v_frmbuf_wr);
	XVFrmbufWr_Start(&v_frmbuf_wr1);
	if (pcontext->tdn_en) {
		XVFrmbufWr_Start(&v_isp_tdn_wr);
	}
	XCisp_lite_Start(&cisp_inst);
	if (pcontext->tdn_en) {
		XVFrmbufRd_Start(&v_isp_tdn_rd);
	}
	XVFrmbufRd_Start(&v_frmbuf_rd);
	if (pcontext->hdr_en) {
		XVFrmbufRd_Start(&v_frmbuf_rd_s);
	}
	return 0;
}

int isp_pipe_get_int_num(unsigned *rd_int_num, unsigned *rd_s_int_num, unsigned *isp_int_num,
		unsigned *wr_int_num, unsigned *wr_1_int_num,
		unsigned *tdn_rd_int_num, unsigned *tdn_wr_int_num)
{
	if (rd_int_num) {
		*rd_int_num = _rd_int_num;
	}
	if (rd_s_int_num) {
		*rd_s_int_num = _rd_s_int_num;
	}
	if (isp_int_num) {
		*isp_int_num = _isp_int_num;
	}
	if (wr_int_num) {
		*wr_int_num = _wr_int_num;
	}
	if (wr_1_int_num) {
		*wr_1_int_num = _wr_1_int_num;
	}
	if (tdn_rd_int_num) {
		*tdn_rd_int_num = _isp_tdn_rd_int_num;
	}
	if (tdn_wr_int_num) {
		*tdn_wr_int_num = _isp_tdn_wr_int_num;
	}
	return 0;
}


