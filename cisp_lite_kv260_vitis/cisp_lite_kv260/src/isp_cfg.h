#ifndef __ISP_CFG_H__
#define __ISP_CFG_H__

/*
 * cisp_lite AXI-Lite packing (must match src/top_pipeline.hpp).
 * TOP_CFG_* / TOP_STAT_* are byte offsets into isp_cfg / stat_out.
 * Named field slot = next of {4,8} bytes that fits logical width; field aligned to slot.
 * Array element slot = next of {1,2,4,8} bytes that fits element width; packed from array start.
 * RESOLUTION shares one u32: [15:0]=width, [31:16]=height.
 */
#define TOP_CFG_BAYER                        0
#define TOP_CFG_RESOLUTION                   4
#define TOP_CFG_ENABLE                       8
#define TOP_CFG_VIP0_ENABLE                  12
#define TOP_CFG_VIP1_ENABLE                  16
#define TOP_CFG_DPC_THRESHOLD                20
#define TOP_CFG_BLC_BLACK_VAL                24
#define TOP_CFG_BLC_MUL_COEFF                32
#define TOP_CFG_BNR_SPACE_KERNEL_1           40
#define TOP_CFG_BNR_SPACE_KERNEL_2           52
#define TOP_CFG_BNR_COLOR_CURVE_X            56
#define TOP_CFG_BNR_COLOR_CURVE_Y            76
#define TOP_CFG_DGAIN_GAIN                   88
#define TOP_CFG_LSC_GRID_WIDTH               92
#define TOP_CFG_LSC_GRID_HEIGHT              96
#define TOP_CFG_LSC_GRID_WIDTH_MUL           100
#define TOP_CFG_LSC_GRID_WIDTH_RSHIFT        104
#define TOP_CFG_LSC_GRID_HEIGHT_MUL          108
#define TOP_CFG_LSC_GRID_HEIGHT_RSHIFT       112
#define TOP_CFG_STAT_AE_RECT                 116
#define TOP_CFG_STAT_AWB_RECT                124
#define TOP_CFG_STAT_AWB_MIN_VAL             132
#define TOP_CFG_STAT_AWB_MAX_VAL             140
#define TOP_CFG_STAT_AF_RECT                 148
#define TOP_CFG_STAT_AF_THRESHOLD            156
#define TOP_CFG_WB_GAIN                      160
#define TOP_CFG_CCM_MATRIX                   168
#define TOP_CFG_CCM_OFFSET                   188
#define TOP_CFG_YNR_SPACE_KERNEL             196
#define TOP_CFG_YNR_CNR_LEVEL                248
#define TOP_CFG_EE_STRENGTH                  252
#define TOP_CFG_VIP0_CROP_RECT               256
#define TOP_CFG_VIP0_DSCALE_RESOLUTION       264 /* [15:0] out_width, [31:16] out_height */
#define TOP_CFG_VIP0_OSD_RECT                268
#define TOP_CFG_VIP0_OSD_COLOR_FG            276
#define TOP_CFG_VIP0_OSD_COLOR_BG            280
#define TOP_CFG_VIP0_OSD_BLEND               284
#define TOP_CFG_VIP0_YUV444TO422_MODE        288
#define TOP_CFG_VIP1_CROP_RECT               292
#define TOP_CFG_VIP1_DSCALE_RESOLUTION       300 /* [15:0] out_width, [31:16] out_height */
#define TOP_CFG_VIP1_OSD_RECT                304
#define TOP_CFG_VIP1_OSD_COLOR_FG            312
#define TOP_CFG_VIP1_OSD_COLOR_BG            316
#define TOP_CFG_VIP1_OSD_BLEND               320
#define TOP_CFG_VIP1_YUV444TO422_MODE        324
#define TOP_ISP_CFG_BYTES                    328
#define TOP_ISP_CFG_SIZE                     ((TOP_ISP_CFG_BYTES + 3) / 4)

/*
 * Small AE/AWB/AF outputs in one 32-bit AXI-Lite BRAM.
 * 8-byte slot per 36/40-bit value: lo32 at off, hi bits at off+4.
 */
#define TOP_STAT_AE_OUT_CNT                  0
#define TOP_STAT_AE_OUT_SUM                  32
#define TOP_STAT_AWB_OUT_CNT                 64
#define TOP_STAT_AWB_OUT_SUM                 88
#define TOP_STAT_AF_OUT_FV                   112
#define TOP_STAT_AF_OUT_CNT                  128
#define TOP_STAT_OUT_BYTES                   144
#define TOP_STAT_OUT_SIZE                    ((TOP_STAT_OUT_BYTES + 3) / 4)

#endif
