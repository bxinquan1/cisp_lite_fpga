#ifndef __ISP_CFG_H__
#define __ISP_CFG_H__


// for isp_enable/vip_enable
#define TOP_ISP_EN_BIT_DPC                   0
#define TOP_ISP_EN_BIT_DPC_S                 1
#define TOP_ISP_EN_BIT_BLC                   2
#define TOP_ISP_EN_BIT_BLC_S                 3
#define TOP_ISP_EN_BIT_HDR                   4
#define TOP_ISP_EN_BIT_BNR                   5
#define TOP_ISP_EN_BIT_DGAIN                 6
#define TOP_ISP_EN_BIT_LSC                   7
#define TOP_ISP_EN_BIT_DEMOSAIC              8
#define TOP_ISP_EN_BIT_WB                    9
#define TOP_ISP_EN_BIT_CCM                   10
#define TOP_ISP_EN_BIT_DRC                   11
#define TOP_ISP_EN_BIT_GAMMA                 12
#define TOP_ISP_EN_BIT_CSC                   13
#define TOP_ISP_EN_BIT_YUVNR                 14
#define TOP_ISP_EN_BIT_TDN                   15
#define TOP_ISP_EN_BIT_EE                    16
#define TOP_ISP_EN_BIT_STAT_AE               17
#define TOP_ISP_EN_BIT_STAT_AWB              18
#define TOP_ISP_EN_BIT_STAT_AF               19
#define TOP_VIP_EN_BIT_YUV2RGB               0
#define TOP_VIP_EN_BIT_CROP                  1
#define TOP_VIP_EN_BIT_DSCALE                2
#define TOP_VIP_EN_BIT_OSD                   3
#define TOP_VIP_EN_BIT_YUV444TO422           4

#define TOP_CFG_BAYER                        0
#define TOP_CFG_RESOLUTION                   4
#define TOP_CFG_ENABLE                       8
#define TOP_CFG_VIP0_ENABLE                  12
#define TOP_CFG_VIP1_ENABLE                  16
#define TOP_CFG_DPC_THRESHOLD                20
#define TOP_CFG_DPC_S_THRESHOLD              24
#define TOP_CFG_BLC_BLACK_VAL                28
#define TOP_CFG_BLC_MUL_COEFF                36
#define TOP_CFG_BLC_S_BLACK_VAL              44
#define TOP_CFG_BLC_S_MUL_COEFF              52
#define TOP_CFG_HDR_RATIO                    60 /* U8.8 */
#define TOP_CFG_HDR_TH                       64 /* [15:0] th_lo, [31:16] th_hi */
#define TOP_CFG_HDR_SAT_NOISE                68 /* [15:0] sat_th, [31:16] noise_th */
#define TOP_CFG_HDR_MOTION_TH                72
#define TOP_CFG_BNR_SPATIAL_WEIGHT_KERNEL_1  76  /* 5x5, 25 bytes */
#define TOP_CFG_BNR_SPATIAL_WEIGHT_KERNEL_2  104 /* 4x4, 16 bytes */
#define TOP_CFG_DGAIN_GAIN                   124
#define TOP_CFG_LSC_GRID_WIDTH               128
#define TOP_CFG_LSC_GRID_HEIGHT              132
#define TOP_CFG_LSC_GRID_WIDTH_MUL           136
#define TOP_CFG_LSC_GRID_WIDTH_RSHIFT        140
#define TOP_CFG_LSC_GRID_HEIGHT_MUL          144
#define TOP_CFG_LSC_GRID_HEIGHT_RSHIFT       148
#define TOP_CFG_STAT_AE_RECT                 152
#define TOP_CFG_STAT_AWB_RECT                160
#define TOP_CFG_STAT_AWB_MIN_VAL             168
#define TOP_CFG_STAT_AWB_MAX_VAL             176
#define TOP_CFG_STAT_AF_RECT                 184
#define TOP_CFG_STAT_AF_THRESHOLD            192
#define TOP_CFG_WB_GAIN                      196
#define TOP_CFG_CCM_MATRIX                   204
#define TOP_CFG_CCM_OFFSET                   224
#define TOP_CFG_YNR_SPATIAL_WEIGHT_KERNEL    232
#define TOP_CFG_YNR_CNR_LEVEL                284
#define TOP_CFG_EE_STRENGTH                  288
#define TOP_CFG_VIP0_CROP_RECT               292
#define TOP_CFG_VIP0_DSCALE_RESOLUTION       300 /* [15:0] out_width, [31:16] out_height */
#define TOP_CFG_VIP0_OSD_RECT                304
#define TOP_CFG_VIP0_OSD_COLOR_FG            312
#define TOP_CFG_VIP0_OSD_COLOR_BG            316
#define TOP_CFG_VIP0_OSD_BLEND               320
#define TOP_CFG_VIP0_YUV444TO422_MODE        324
#define TOP_CFG_VIP1_CROP_RECT               328
#define TOP_CFG_VIP1_DSCALE_RESOLUTION       336 /* [15:0] out_width, [31:16] out_height */
#define TOP_CFG_VIP1_OSD_RECT                340
#define TOP_CFG_VIP1_OSD_COLOR_FG            348
#define TOP_CFG_VIP1_OSD_COLOR_BG            352
#define TOP_CFG_VIP1_OSD_BLEND               356
#define TOP_CFG_VIP1_YUV444TO422_MODE        360
#define TOP_CFG_TDN_CTRL                     364 /* [0] sad3, [3:1] sad_shift, [4] chroma */
#define TOP_ISP_CFG_BYTES                    368
#define TOP_ISP_CFG_SIZE                     ((TOP_ISP_CFG_BYTES + 3) / 4)

#define TOP_STAT_AE_OUT_CNT                  0
#define TOP_STAT_AE_OUT_SUM                  32
#define TOP_STAT_AWB_OUT_CNT                 64
#define TOP_STAT_AWB_OUT_SUM                 88
#define TOP_STAT_AF_OUT_FV                   112
#define TOP_STAT_AF_OUT_CNT                  128
#define TOP_STAT_OUT_BYTES                   144
#define TOP_STAT_OUT_SIZE                    ((TOP_STAT_OUT_BYTES + 3) / 4)


#include <math.h>

static void bnr_gen_lut_table(
		unsigned char space_kernel_1[5 * 5],
		unsigned char space_kernel_2[4 * 4],
		unsigned char color_weight_table[256],
		float sigma_s, float sigma_r)
{
    const int wmax = (1 << 5) - 1;
    unsigned char k9[9 * 9];
    const int r = 9 / 2;
    for (int i = 0; i < 9; i++) {
        for (int j = 0; j < 9; j++) {
            int di = i - r;
            int dj = j - r;
            double g = exp(-(double)(di * di + dj * dj) / (2.0 * sigma_s * sigma_s));
            int w = (int)round(wmax * g);
            if (w < 0) {
                w = 0;
            }
            if (w > wmax) {
                w = wmax;
            }
            k9[i * 9 + j] = w;
        }
    }
    for (int i = 0; i < 5; i++) {
        for (int j = 0; j < 5; j++) {
            space_kernel_1[i * 5 + j] = k9[(i * 2) * 9 + (j * 2)];
        }
    }
    for (int i = 0; i < 4; i++) {
        for (int j = 0; j < 4; j++) {
            space_kernel_2[i * 4 + j] = k9[(i * 2 + 1) * 9 + (j * 2 + 1)];
        }
    }
    /* table[d] = Gr(d), d=0..255, σ_r in table-index units */
    for (int d = 0; d < 256; d++) {
        double g = exp(-(double)(d * d) / (2.0 * sigma_r * sigma_r));
        int w = (int)round(wmax * g);
        if (w < 0) {
            w = 0;
        }
        if (w > wmax) {
            w = wmax;
        }
        if (d > 0 && w > (int)color_weight_table[d - 1]) {
            w = (int)color_weight_table[d - 1];
        }
        color_weight_table[d] = w;
    }
}

static void ynr_gen_lut_table(
		unsigned char space_kernel[7 * 7],
		unsigned char color_weight_table[256],
		float sigma_s, float sigma_r)
{
    const int wmax = (1 << 5) - 1;
    for (int i = 0; i < 7; i++) {
        for (int j = 0; j < 7; j++) {
            int di = i - 3;
            int dj = j - 3;
            double g = exp(-(double)(di * di + dj * dj) / (2.0 * sigma_s * sigma_s));
            int w = (int)round(wmax * g);
            if (w < 0) {
                w = 0;
            }
            if (w > wmax) {
                w = wmax;
            }
            space_kernel[i * 7 + j] = w;
        }
    }
    for (int d = 0; d < (1 << 5); d++) {
        double g = exp(-(double)(d * d) / (2.0 * sigma_r * sigma_r));
        int w = (int)round(wmax * g);
        if (w < 0) {
            w = 0;
        }
        if (w > wmax) {
            w = wmax;
        }
        if (d > 0 && w > (int)color_weight_table[d - 1]) {
            w = (int)color_weight_table[d - 1];
        }
        color_weight_table[d] = w;
    }
}

#endif
