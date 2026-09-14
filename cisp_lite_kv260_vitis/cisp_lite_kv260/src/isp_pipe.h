#ifndef __ISP_PIPE_H__
#define __ISP_PIPE_H__

#include "hw_config.h"

int isp_pipe_init(UINTPTR rawptr, UINTPTR rgbptr, UINTPTR tdnptr, int hdr_en, int tdn_en);
int isp_pipe_trigger(void);
int isp_pipe_handler(void);
int isp_pipe_get_int_num(unsigned *rd_int_num, unsigned *rd_s_int_num, unsigned *isp_int_num,
		unsigned *wr_int_num, unsigned *wr_1_int_num,
		unsigned *tdn_rd_int_num, unsigned *tdn_wr_int_num);
void isp_pipe_on_frame_start(unsigned mipi_frame_idx);
void isp_pipe_update_ae_hist_osd(void);

#endif
