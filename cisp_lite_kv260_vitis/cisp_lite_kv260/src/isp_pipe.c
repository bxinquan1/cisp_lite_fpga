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

/* Use instance-named INTC IDs. Canonical XPAR_INTC_0_V_FRMBUF_WR_N_VEC_ID
 * order changes when Platform is regenerated (4 identical v_frmbuf_wr IPs). */
#define ISP_IRQ_INTR    XPAR_AXI_INTC_ISP_PPL_CISP_LITE_INTERRUPT_INTR
#define RD_IRQ_INTR	    XPAR_AXI_INTC_ISP_PPL_CISP_RD_INTERRUPT_INTR
#define RD_S_IRQ_INTR	XPAR_AXI_INTC_ISP_PPL_CISP_RD_S_INTERRUPT_INTR
#define WR_IRQ_INTR	    XPAR_AXI_INTC_ISP_PPL_CISP_WR_INTERRUPT_INTR
#define WR1_IRQ_INTR    XPAR_AXI_INTC_ISP_PPL_CISP_WR_1_INTERRUPT_INTR

static volatile unsigned _rd_int_num;
static volatile unsigned _rd_s_int_num;
static volatile unsigned _wr_int_num;
static volatile unsigned _isp_int_num;

static XV_FrmbufRd_l2     v_frmbuf_rd;
static XV_FrmbufRd_l2     v_frmbuf_rd_s;
static XV_FrmbufWr_l2     v_frmbuf_wr;
static XV_FrmbufWr_l2     v_frmbuf_wr1;
static XCisp_lite          cisp_inst = {0};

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

static void _v_frmbuf_wr_callback(void *data)
{
	(void)data;
	_wr_int_num ++;
}

static int v_frmbuf_wr_init_rgb8(XV_FrmbufWr_l2 *inst, u16 device_id,
		UINTPTR yptr, UINTPTR cptr, unsigned width, unsigned height)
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

	XVFrmbufWr_SetCallback(inst, XVFRMBUFWR_HANDLER_DONE, _v_frmbuf_wr_callback, inst);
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
static unsigned char  drc_lut_table[256] = {0,65,83,95,106,116,124,132,138,144,147,149,151,153,155,157,159,160,161,163,164,165,167,168,169,170,171,172,173,174,174,175,176,177,178,179,180,181,182,183,184,185,186,187,187,188,189,190,190,191,192,193,193,194,195,195,196,196,197,198,198,199,199,200,200,201,202,202,203,203,204,204,205,205,205,206,206,207,207,208,208,209,209,210,210,210,211,211,212,212,212,213,213,213,214,214,215,215,215,216,216,216,217,217,217,218,218,218,219,219,219,220,220,220,221,221,221,222,222,222,223,223,223,223,224,224,224,225,225,225,225,226,226,226,227,227,227,227,228,228,228,228,229,229,229,229,230,230,230,230,231,231,231,231,232,232,232,232,232,233,233,233,233,234,234,234,234,234,235,235,235,235,236,236,236,236,236,237,237,237,237,237,238,238,238,238,238,239,239,239,239,239,239,240,240,240,240,241,241,241,241,242,242,242,243,243,243,243,244,244,244,244,245,245,245,245,246,246,246,246,247,247,247,247,248,248,248,248,249,249,249,249,250,250,250,250,251,251,251,251,252,252,252,252,252,253,253,253,253,254,254,254,254,254,255,255};
static unsigned char  gamma_lut_table[(1 << 8)*3] = {0,19,27,33,38,42,47,50,54,57,60,63,66,68,71,74,76,78,81,83,85,87,89,91,93,95,97,99,100,102,104,106,107,109,111,112,114,116,117,119,120,122,123,125,126,127,129,130,132,133,134,136,137,138,139,141,142,143,144,145,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,173,174,175,176,177,178,179,179,180,181,182,183,183,184,185,186,187,187,188,189,190,190,191,192,192,193,194,195,195,196,197,197,198,199,199,200,201,201,202,203,203,204,204,205,206,206,207,208,208,209,209,210,210,211,212,212,213,213,214,214,215,216,216,217,217,218,218,219,219,220,220,221,221,222,222,223,223,224,224,225,225,226,226,227,227,228,228,229,229,230,230,230,231,231,232,232,233,233,233,234,234,235,235,236,236,236,237,237,238,238,238,239,239,240,240,240,241,241,241,242,242,242,243,243,244,244,244,245,245,245,246,246,246,246,247,247,247,248,248,248,249,249,249,250,250,250,250,251,251,251,251,252,252,252,252,253,253,253,253,254,254,254,254,254,254,255,255,255,255,0,19,27,33,38,42,47,50,54,57,60,63,66,68,71,74,76,78,81,83,85,87,89,91,93,95,97,99,100,102,104,106,107,109,111,112,114,116,117,119,120,122,123,125,126,127,129,130,132,133,134,136,137,138,139,141,142,143,144,145,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,173,174,175,176,177,178,179,179,180,181,182,183,183,184,185,186,187,187,188,189,190,190,191,192,192,193,194,195,195,196,197,197,198,199,199,200,201,201,202,203,203,204,204,205,206,206,207,208,208,209,209,210,210,211,212,212,213,213,214,214,215,216,216,217,217,218,218,219,219,220,220,221,221,222,222,223,223,224,224,225,225,226,226,227,227,228,228,229,229,230,230,230,231,231,232,232,233,233,233,234,234,235,235,236,236,236,237,237,238,238,238,239,239,240,240,240,241,241,241,242,242,242,243,243,244,244,244,245,245,245,246,246,246,246,247,247,247,248,248,248,249,249,249,250,250,250,250,251,251,251,251,252,252,252,252,253,253,253,253,254,254,254,254,254,254,255,255,255,255,0,19,27,33,38,42,47,50,54,57,60,63,66,68,71,74,76,78,81,83,85,87,89,91,93,95,97,99,100,102,104,106,107,109,111,112,114,116,117,119,120,122,123,125,126,127,129,130,132,133,134,136,137,138,139,141,142,143,144,145,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,173,174,175,176,177,178,179,179,180,181,182,183,183,184,185,186,187,187,188,189,190,190,191,192,192,193,194,195,195,196,197,197,198,199,199,200,201,201,202,203,203,204,204,205,206,206,207,208,208,209,209,210,210,211,212,212,213,213,214,214,215,216,216,217,217,218,218,219,219,220,220,221,221,222,222,223,223,224,224,225,225,226,226,227,227,228,228,229,229,230,230,230,231,231,232,232,233,233,233,234,234,235,235,236,236,236,237,237,238,238,238,239,239,240,240,240,241,241,241,242,242,242,243,243,244,244,244,245,245,245,246,246,246,246,247,247,247,248,248,248,249,249,249,250,250,250,250,251,251,251,251,252,252,252,252,253,253,253,253,254,254,254,254,254,254,255,255,255,255};
static unsigned char  ynr_space_kernel[7*7] = {28,29,29,30,29,29,28,29,30,30,30,30,30,29,29,30,31,31,31,30,29,30,30,31,31,31,30,30,29,30,31,31,31,30,29,29,30,30,30,30,30,29,28,29,29,30,29,29,28};
static unsigned char  ynr_color_weight_table[256] = {31,31,31,31,31,31,25,25,25,25,25,25,20,20,20,20,20,20,16,16,16,16,16,16,12,12,12,12,12,12,8,8,8,8,8,8,5,5,5,5,5,5,3,3,3,3,3,3,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1};
static unsigned char  ynr_cnr_level = 4;
static unsigned char  ee_strength = 30;
static unsigned short stat_ae_rect[4] = {0,0,0,0};
static unsigned short stat_awb_rect[4] = {0,0,0,0};
static unsigned short stat_af_rect[4] = {0,0,0,0};
static unsigned short stat_awb_min_val[3] = {0, 0, 0};
static unsigned short stat_awb_max_val[3] = {65535,65535,65535};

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

static void cisp_ppl_init_hw(unsigned bayer, unsigned width, unsigned height, unsigned out_width, unsigned out_height, int hdr_en)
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
	} else {
		isp_enable |= 1 << TOP_ISP_EN_BIT_GAMMA   ;
	}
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
#if SNS_TYPE == SNS_TYPE_OV5647
	ov5647_set_exposure(exposure);
#endif
}
void _set_gain(unsigned gain, void* priv_data)
{
#if SNS_TYPE == SNS_TYPE_AR1335
	ar1335_set_gain(gain);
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

typedef struct {
	XCisp_lite* pinst;
	//CMOS I/F
	void (*pfn_set_exposure)(unsigned exposure, void* priv_data);
	void (*pfn_set_gain)(unsigned gain, void* priv_data);
	void (*pfn_set_focus)(unsigned focus_pos, void* priv_data);
	void *priv_data;

	//AE config
	unsigned ae_target_luminance;
	unsigned ae_max_exposure;
	unsigned ae_max_gain;

	//AE runtime
	int hdr_en;
	unsigned ae_cur_exposure; /* long exposure when hdr_en */
	unsigned ae_cur_gain;
	unsigned ae_cur_isp_dgain;
	unsigned hdr_short_exposure;
	unsigned hdr_ratio; /* U8.8, matches TOP_CFG_HDR_RATIO */

	//AWB runtime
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

	//AF runtime
	unsigned af_state;
	unsigned af_cur_pos;
	unsigned af_best_pos;
	float    af_best_fv;
	float    af_locked_fv; // baseline FV at lock time
	unsigned af_fine_min;
	unsigned af_fine_max;
	unsigned af_settle_cnt;
	unsigned af_unstable_cnt; // consecutive frames out of band before relock
} IspContext;

#define AE_HIST_BINS     256
#define AE_HIST_ENTRIES  (AE_HIST_BINS * 4)
#define AE_HIST_WORDS    (AE_HIST_ENTRIES * 2) /* 36b/entry: lo32 + hi4 */
#define AE_PERCENTILE    55
#define AE_SAT_RATIO_MAX 5

static int long_hold_cnt = 0;
static void hdr_update_short_exposure(IspContext *ctx)
{
	unsigned ratio = ctx->hdr_ratio ? ctx->hdr_ratio : 4096;
	unsigned s = (unsigned)(((unsigned long)ctx->ae_cur_exposure * 256 + ratio / 2) / ratio);

	ctx->hdr_short_exposure = s < 1 ? 1 : s;
}

/* AE stat is on long BLC: odd MIPI frame idx = long, even = short (see camif ping-pong). */
static int hdr_frame_is_long(unsigned mipi_frame_idx)
{
	if (long_hold_cnt > 0) {
		long_hold_cnt --;
		return 1;
	}
	return mipi_frame_idx & 1;
}

static u64 ae_hist_entry(const u32 *words, int idx)
{
	u64 lo = words[idx * 2];
	u64 hi = words[idx * 2 + 1] & 0x0fu;
	return lo | (hi << 32);
}

static void ae_read_hist_grgb(XCisp_lite *pinst, u32 hist_raw[AE_HIST_WORDS],
		unsigned long long hist_g[AE_HIST_BINS])
{
	int b;

	XCisp_lite_Read_stat_ae_out_hist_Words(pinst, 0, hist_raw, AE_HIST_WORDS);
	for (b = 0; b < AE_HIST_BINS; b++) {
		hist_g[b] = ae_hist_entry(hist_raw, 1 * AE_HIST_BINS + b);
		hist_g[b] += ae_hist_entry(hist_raw, 2 * AE_HIST_BINS + b);
	}
}

static void osd_hist_set_pixel(unsigned char *bmp, int x, int y)
{
	int byte_idx = (y * OSD_HIST_W + x) / 8;

	bmp[byte_idx] |= (unsigned char)(1u << (7 - (x & 7)));
}

void isp_pipe_update_ae_hist_osd(void)
{
	u32 hist_raw[AE_HIST_WORDS];
	unsigned long long hist256[AE_HIST_BINS];
	unsigned long long hist128[OSD_HIST_BINS];
	unsigned char bmp[OSD_HIST_RAM_BYTES];
	unsigned long long max_val = 1;
	int b, x, y;

	ae_read_hist_grgb(&cisp_inst, hist_raw, hist256);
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

#if 0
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
	XCisp_lite_Read_stat_out_Bytes(pinst, TOP_STAT_AE_OUT_CNT, (char *)stat_ae_cnt, sizeof(stat_ae_cnt));
	XCisp_lite_Read_stat_out_Bytes(pinst, TOP_STAT_AE_OUT_SUM, (char *)stat_ae_sum, sizeof(stat_ae_sum));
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
	unsigned long long luma_sum = (stat_ae_sum[1] + stat_ae_sum[2]) * cur_isp_dgain / 256;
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
		if (cur_exposure != tar_exposure) {
			context->ae_cur_exposure = tar_exposure;
			if (context->hdr_en) {
				hdr_update_short_exposure(context);
			} else {
				context->pfn_set_exposure(tar_exposure, context->priv_data);
			}
			long_hold_cnt = 2;
		}
		if (cur_gain != tar_gain) {
			context->ae_cur_gain = tar_gain;
			context->pfn_set_gain(tar_gain, context->priv_data);
			long_hold_cnt = 2;
		}
		if (cur_isp_dgain != tar_isp_dgain) {
			u32 word = tar_isp_dgain;
			context->ae_cur_isp_dgain = tar_isp_dgain;
			XCisp_lite_Write_isp_cfg_Words(pinst, TOP_CFG_DGAIN_GAIN / 4, &word, 1);
		}
	}
}
#else
/*
 * AE on long BLC (before HDR/DGAIN). P55 + highlight clamp; fold isp_dgain
 * into feedback since hist has no DGAIN. Step: expo -> again -> dgain (up),
 * reverse when darkening.
 */
static void isp_ae_handler(IspContext *context)
{
	XCisp_lite *pinst = context->pinst;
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
	u32 hist_raw[AE_HIST_WORDS];
	unsigned long long hist_g[AE_HIST_BINS];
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

	ae_read_hist_grgb(pinst, hist_raw, hist_g);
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
		if (cur_gain != tar_gain) {
			context->pfn_set_gain(tar_gain, context->priv_data);
			long_hold_cnt = 2;
		}
		if (cur_isp_dgain != tar_isp_dgain) {
			u32 word = tar_isp_dgain;
			XCisp_lite_Write_isp_cfg_Words(pinst, TOP_CFG_DGAIN_GAIN / 4, &word, 1);
		}
		context->ae_cur_exposure = tar_exposure;
		context->ae_cur_gain = tar_gain;
		context->ae_cur_isp_dgain = tar_isp_dgain;
		if (cur_exposure != tar_exposure) {
			if (context->hdr_en) {
				hdr_update_short_exposure(context);
			} else {
				context->pfn_set_exposure(tar_exposure, context->priv_data);
			}
			long_hold_cnt = 2;
		}
	}
}
#endif

static void isp_awb_handler(IspContext *context)
{
	XCisp_lite* pinst = context->pinst;
	unsigned cur_rgain = context->awb_cur_rgain;
	unsigned cur_bgain = context->awb_cur_bgain;

	u64 stat_awb_cnt[3];
	u64 stat_awb_sum[3];
	XCisp_lite_Read_stat_out_Bytes(pinst, TOP_STAT_AWB_OUT_CNT, (char *)stat_awb_cnt, sizeof(stat_awb_cnt));
	XCisp_lite_Read_stat_out_Bytes(pinst, TOP_STAT_AWB_OUT_SUM, (char *)stat_awb_sum, sizeof(stat_awb_sum));
	u32 awb_avg_luma[3] = {0};
	awb_avg_luma[0] = (stat_awb_sum[0] + stat_awb_cnt[0] / 2) / stat_awb_cnt[0];
	awb_avg_luma[1] = (stat_awb_sum[1] + stat_awb_cnt[1] / 2) / stat_awb_cnt[1];
	awb_avg_luma[2] = (stat_awb_sum[2] + stat_awb_cnt[2] / 2) / stat_awb_cnt[2];

	u64 stat_ae_cnt[4];
	u64 stat_ae_sum[4];
	XCisp_lite_Read_stat_out_Bytes(pinst, TOP_STAT_AE_OUT_CNT, (char *)stat_ae_cnt, sizeof(stat_ae_cnt));
	XCisp_lite_Read_stat_out_Bytes(pinst, TOP_STAT_AE_OUT_SUM, (char *)stat_ae_sum, sizeof(stat_ae_sum));
	u32 ae_avg_luma[4] = {0};
	ae_avg_luma[0] = (stat_ae_sum[0] + stat_ae_cnt[0] / 2) / stat_ae_cnt[0];
	ae_avg_luma[1] = (stat_ae_sum[1] + stat_ae_cnt[1] / 2) / stat_ae_cnt[1];
	ae_avg_luma[2] = (stat_ae_sum[2] + stat_ae_cnt[2] / 2) / stat_ae_cnt[2];
	ae_avg_luma[3] = (stat_ae_sum[3] + stat_ae_cnt[3] / 2) / stat_ae_cnt[3];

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
		printf("ALG_AWB RGain:0x%03X BGain:0x%03X (avg_rgb:%llu,%llu,%llu) avg_ae:%llu,%llu,%llu,%llu\n",
				tar_rgain, tar_bgain, awb_avg_luma[0], awb_avg_luma[1], awb_avg_luma[2],
				ae_avg_luma[0], ae_avg_luma[1], ae_avg_luma[2], ae_avg_luma[3]);
		u16 wb_gain[3] = {tar_rgain, 0x100, tar_bgain};
		XCisp_lite_Write_isp_cfg_Bytes(pinst, TOP_CFG_WB_GAIN, (char *)wb_gain, sizeof(wb_gain));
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
	if (context->pfn_set_focus) {
		context->pfn_set_focus(pos, context->priv_data);
	}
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
	XCisp_lite* pinst = context->pinst;
/*
 * CISP - Auto Focus Statistics
 * 统计指定ROI内Y通道水平/垂直梯度差分平方和(对焦评价值)
 * FV_H = Σ (Y(i,j) - Y(i,j-1))^2
 * FV_V = Σ (Y(i,j) - Y(i-1,j))^2
 * CNT_H/CNT_V: 实际计入FV的像素个数(|grad| >= threshold)
 * 可选 threshold: |grad| < threshold 时不累计,用于抑制噪声
 */
	u64 out_fv[2];
	u64 out_cnt[2];
	XCisp_lite_Read_stat_out_Bytes(pinst, TOP_STAT_AF_OUT_FV, (char *)out_fv, sizeof(out_fv));
	XCisp_lite_Read_stat_out_Bytes(pinst, TOP_STAT_AF_OUT_CNT, (char *)out_cnt, sizeof(out_cnt));
	u64 fv_h = out_fv[0];
	u64 fv_v = out_fv[1];
	u64 cnt_h = out_cnt[0];
	u64 cnt_v = out_cnt[1];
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
			"(fv_h %llu cnt_h %llu avg_h %.2f fv_v %llu cnt_v %llu avg_v %.2f)\n",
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


static IspContext isp_context = {0};

void isp_pipe_on_frame_start(unsigned mipi_frame_idx)
{
	unsigned exp;

	if (!isp_context.hdr_en) {
		return;
	}
	exp = hdr_frame_is_long(mipi_frame_idx)
		? isp_context.ae_cur_exposure : isp_context.hdr_short_exposure;
	_set_exposure(exp, NULL);
	// printf("%u\n", exp);
}

int isp_pipe_init(UINTPTR rawptr, UINTPTR rawptr_s, UINTPTR rgbptr, int hdr_en)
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
	isp_context.pfn_set_focus = _set_focus;
	isp_context.priv_data = NULL;
	isp_context.hdr_en = hdr_en;
	isp_context.ae_target_luminance = 4095U * 18U / 100U; //FIXME hdr_en ? (4095U * 15U / 100U) : (4095U * 18U / 100U);
	isp_context.ae_max_exposure = max_exposure;
	isp_context.ae_max_gain = max_gain;
	isp_context.ae_cur_gain = 0x0100;
	isp_context.ae_cur_isp_dgain = 0x0100;
	isp_context.ae_cur_exposure = max_exposure;
	if (hdr_en) {
		isp_context.hdr_ratio = hdr_ratio ? hdr_ratio : 4096;
		hdr_update_short_exposure(&isp_context);
	}
	_set_exposure(isp_context.ae_cur_exposure, NULL);
	_set_gain(isp_context.ae_cur_gain, NULL);
	_set_focus(180, NULL);

	isp_context.awb_cur_rgain = 0x0100;
	isp_context.awb_cur_bgain = 0x0100;
	isp_context.af_min_pos = 0;
	isp_context.af_max_pos = 1023;
	isp_context.af_coarse_step = 64;
	isp_context.af_fine_step = 8;
	isp_context.af_settle_frames = 2;
	isp_context.af_relock_low = 0.90f;
	isp_context.af_relock_high = 1.10f;
	isp_context.af_state = AF_STATE_INIT;
	isp_context.af_cur_pos = 0;
	isp_context.af_best_pos = 0;
	isp_context.af_best_fv = 0.0f;
	isp_context.af_locked_fv = 0.0f;
	isp_context.af_fine_min = 0;
	isp_context.af_fine_max = 0;
	isp_context.af_settle_cnt = 0;
	isp_context.af_unstable_cnt = 0;

	XIntc_Connect(&AxiIntc, RD_IRQ_INTR, (XInterruptHandler)XVFrmbufRd_InterruptHandler, &v_frmbuf_rd);
	XIntc_Connect(&AxiIntc, RD_S_IRQ_INTR, (XInterruptHandler)XVFrmbufRd_InterruptHandler, &v_frmbuf_rd_s);
	XIntc_Connect(&AxiIntc, ISP_IRQ_INTR, (XInterruptHandler)isp_isr, &cisp_inst);
	XIntc_Connect(&AxiIntc, WR_IRQ_INTR, (XInterruptHandler)XVFrmbufWr_InterruptHandler, &v_frmbuf_wr);
	XIntc_Connect(&AxiIntc, WR1_IRQ_INTR, (XInterruptHandler)XVFrmbufWr_InterruptHandler, &v_frmbuf_wr1);
	XIntc_Enable(&AxiIntc, RD_IRQ_INTR);
	XIntc_Enable(&AxiIntc, RD_S_IRQ_INTR);
	XIntc_Enable(&AxiIntc, ISP_IRQ_INTR);
	XIntc_Enable(&AxiIntc, WR_IRQ_INTR);
	XIntc_Enable(&AxiIntc, WR1_IRQ_INTR);

	cisp_ppl_init_hw(SNS_BAYER, SNS_WIDTH, SNS_HEIGHT, DISP_WIDTH, DISP_HEIGHT, hdr_en);
	v_frmbuf_wr_init_rgb8(&v_frmbuf_wr, V_FRM_WR_ID, rgbptr, 0, DISP_WIDTH, DISP_HEIGHT);
	v_frmbuf_wr_init_rgb8(&v_frmbuf_wr1, V_FRM_WR1_ID, rgbptr + 0x1000000, 0, SNS_WIDTH, SNS_HEIGHT);
	v_frmbuf_rd_init_raw(&v_frmbuf_rd, V_FRM_RD_ID, _v_frmbuf_rd_callback, rawptr, SNS_BITS, SNS_WIDTH, SNS_HEIGHT);
	v_frmbuf_rd_init_raw(&v_frmbuf_rd_s, V_FRM_RD_S_ID, _v_frmbuf_rd_s_callback, rawptr_s, SNS_BITS, SNS_WIDTH, SNS_HEIGHT);

//	isp_pipe_update_ae_hist_osd();

	return 0;
}

int isp_pipe_handler(void)
{
	isp_ae_handler(&isp_context);
	isp_awb_handler(&isp_context);
	// isp_af_handler(&isp_context);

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
	if (isp_context.hdr_en) {
		XVFrmbufRd_Start(&v_frmbuf_rd_s);
	}
	return 0;
}

int isp_pipe_get_int_num(unsigned *rd_int_num, unsigned *rd_s_int_num, unsigned *isp_int_num, unsigned *wr_int_num)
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
	return 0;
}


