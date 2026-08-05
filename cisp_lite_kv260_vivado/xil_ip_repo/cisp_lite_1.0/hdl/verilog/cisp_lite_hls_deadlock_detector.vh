
    wire dl_reset;
    wire dl_clock;
    assign dl_reset = ap_rst_n;
    assign dl_clock = ap_clk;
    wire [24:0] proc_0_data_FIFO_blk;
    wire [24:0] proc_0_data_PIPO_blk;
    wire [24:0] proc_0_start_FIFO_blk;
    wire [24:0] proc_0_TLF_FIFO_blk;
    wire [24:0] proc_0_input_sync_blk;
    wire [24:0] proc_0_output_sync_blk;
    wire [24:0] proc_dep_vld_vec_0;
    reg [24:0] proc_dep_vld_vec_0_reg;
    wire [24:0] in_chan_dep_vld_vec_0;
    wire [899:0] in_chan_dep_data_vec_0;
    wire [24:0] token_in_vec_0;
    wire [24:0] out_chan_dep_vld_vec_0;
    wire [35:0] out_chan_dep_data_0;
    wire [24:0] token_out_vec_0;
    wire dl_detect_out_0;
    wire dep_chan_vld_1_0;
    wire [35:0] dep_chan_data_1_0;
    wire token_1_0;
    wire dep_chan_vld_2_0;
    wire [35:0] dep_chan_data_2_0;
    wire token_2_0;
    wire dep_chan_vld_3_0;
    wire [35:0] dep_chan_data_3_0;
    wire token_3_0;
    wire dep_chan_vld_4_0;
    wire [35:0] dep_chan_data_4_0;
    wire token_4_0;
    wire dep_chan_vld_5_0;
    wire [35:0] dep_chan_data_5_0;
    wire token_5_0;
    wire dep_chan_vld_6_0;
    wire [35:0] dep_chan_data_6_0;
    wire token_6_0;
    wire dep_chan_vld_8_0;
    wire [35:0] dep_chan_data_8_0;
    wire token_8_0;
    wire dep_chan_vld_11_0;
    wire [35:0] dep_chan_data_11_0;
    wire token_11_0;
    wire dep_chan_vld_12_0;
    wire [35:0] dep_chan_data_12_0;
    wire token_12_0;
    wire dep_chan_vld_13_0;
    wire [35:0] dep_chan_data_13_0;
    wire token_13_0;
    wire dep_chan_vld_15_0;
    wire [35:0] dep_chan_data_15_0;
    wire token_15_0;
    wire dep_chan_vld_18_0;
    wire [35:0] dep_chan_data_18_0;
    wire token_18_0;
    wire dep_chan_vld_19_0;
    wire [35:0] dep_chan_data_19_0;
    wire token_19_0;
    wire dep_chan_vld_20_0;
    wire [35:0] dep_chan_data_20_0;
    wire token_20_0;
    wire dep_chan_vld_22_0;
    wire [35:0] dep_chan_data_22_0;
    wire token_22_0;
    wire dep_chan_vld_24_0;
    wire [35:0] dep_chan_data_24_0;
    wire token_24_0;
    wire dep_chan_vld_25_0;
    wire [35:0] dep_chan_data_25_0;
    wire token_25_0;
    wire dep_chan_vld_26_0;
    wire [35:0] dep_chan_data_26_0;
    wire token_26_0;
    wire dep_chan_vld_27_0;
    wire [35:0] dep_chan_data_27_0;
    wire token_27_0;
    wire dep_chan_vld_28_0;
    wire [35:0] dep_chan_data_28_0;
    wire token_28_0;
    wire dep_chan_vld_29_0;
    wire [35:0] dep_chan_data_29_0;
    wire token_29_0;
    wire dep_chan_vld_30_0;
    wire [35:0] dep_chan_data_30_0;
    wire token_30_0;
    wire dep_chan_vld_31_0;
    wire [35:0] dep_chan_data_31_0;
    wire token_31_0;
    wire dep_chan_vld_32_0;
    wire [35:0] dep_chan_data_32_0;
    wire token_32_0;
    wire dep_chan_vld_33_0;
    wire [35:0] dep_chan_data_33_0;
    wire token_33_0;
    wire [14:0] proc_1_data_FIFO_blk;
    wire [14:0] proc_1_data_PIPO_blk;
    wire [14:0] proc_1_start_FIFO_blk;
    wire [14:0] proc_1_TLF_FIFO_blk;
    wire [14:0] proc_1_input_sync_blk;
    wire [14:0] proc_1_output_sync_blk;
    wire [14:0] proc_dep_vld_vec_1;
    reg [14:0] proc_dep_vld_vec_1_reg;
    wire [14:0] in_chan_dep_vld_vec_1;
    wire [539:0] in_chan_dep_data_vec_1;
    wire [14:0] token_in_vec_1;
    wire [14:0] out_chan_dep_vld_vec_1;
    wire [35:0] out_chan_dep_data_1;
    wire [14:0] token_out_vec_1;
    wire dl_detect_out_1;
    wire dep_chan_vld_0_1;
    wire [35:0] dep_chan_data_0_1;
    wire token_0_1;
    wire dep_chan_vld_2_1;
    wire [35:0] dep_chan_data_2_1;
    wire token_2_1;
    wire dep_chan_vld_3_1;
    wire [35:0] dep_chan_data_3_1;
    wire token_3_1;
    wire dep_chan_vld_4_1;
    wire [35:0] dep_chan_data_4_1;
    wire token_4_1;
    wire dep_chan_vld_6_1;
    wire [35:0] dep_chan_data_6_1;
    wire token_6_1;
    wire dep_chan_vld_8_1;
    wire [35:0] dep_chan_data_8_1;
    wire token_8_1;
    wire dep_chan_vld_11_1;
    wire [35:0] dep_chan_data_11_1;
    wire token_11_1;
    wire dep_chan_vld_12_1;
    wire [35:0] dep_chan_data_12_1;
    wire token_12_1;
    wire dep_chan_vld_13_1;
    wire [35:0] dep_chan_data_13_1;
    wire token_13_1;
    wire dep_chan_vld_15_1;
    wire [35:0] dep_chan_data_15_1;
    wire token_15_1;
    wire dep_chan_vld_18_1;
    wire [35:0] dep_chan_data_18_1;
    wire token_18_1;
    wire dep_chan_vld_25_1;
    wire [35:0] dep_chan_data_25_1;
    wire token_25_1;
    wire dep_chan_vld_27_1;
    wire [35:0] dep_chan_data_27_1;
    wire token_27_1;
    wire dep_chan_vld_30_1;
    wire [35:0] dep_chan_data_30_1;
    wire token_30_1;
    wire dep_chan_vld_32_1;
    wire [35:0] dep_chan_data_32_1;
    wire token_32_1;
    wire [2:0] proc_2_data_FIFO_blk;
    wire [2:0] proc_2_data_PIPO_blk;
    wire [2:0] proc_2_start_FIFO_blk;
    wire [2:0] proc_2_TLF_FIFO_blk;
    wire [2:0] proc_2_input_sync_blk;
    wire [2:0] proc_2_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_2;
    reg [2:0] proc_dep_vld_vec_2_reg;
    wire [2:0] in_chan_dep_vld_vec_2;
    wire [107:0] in_chan_dep_data_vec_2;
    wire [2:0] token_in_vec_2;
    wire [2:0] out_chan_dep_vld_vec_2;
    wire [35:0] out_chan_dep_data_2;
    wire [2:0] token_out_vec_2;
    wire dl_detect_out_2;
    wire dep_chan_vld_0_2;
    wire [35:0] dep_chan_data_0_2;
    wire token_0_2;
    wire dep_chan_vld_1_2;
    wire [35:0] dep_chan_data_1_2;
    wire token_1_2;
    wire dep_chan_vld_3_2;
    wire [35:0] dep_chan_data_3_2;
    wire token_3_2;
    wire [14:0] proc_3_data_FIFO_blk;
    wire [14:0] proc_3_data_PIPO_blk;
    wire [14:0] proc_3_start_FIFO_blk;
    wire [14:0] proc_3_TLF_FIFO_blk;
    wire [14:0] proc_3_input_sync_blk;
    wire [14:0] proc_3_output_sync_blk;
    wire [14:0] proc_dep_vld_vec_3;
    reg [14:0] proc_dep_vld_vec_3_reg;
    wire [14:0] in_chan_dep_vld_vec_3;
    wire [539:0] in_chan_dep_data_vec_3;
    wire [14:0] token_in_vec_3;
    wire [14:0] out_chan_dep_vld_vec_3;
    wire [35:0] out_chan_dep_data_3;
    wire [14:0] token_out_vec_3;
    wire dl_detect_out_3;
    wire dep_chan_vld_0_3;
    wire [35:0] dep_chan_data_0_3;
    wire token_0_3;
    wire dep_chan_vld_1_3;
    wire [35:0] dep_chan_data_1_3;
    wire token_1_3;
    wire dep_chan_vld_2_3;
    wire [35:0] dep_chan_data_2_3;
    wire token_2_3;
    wire dep_chan_vld_4_3;
    wire [35:0] dep_chan_data_4_3;
    wire token_4_3;
    wire dep_chan_vld_6_3;
    wire [35:0] dep_chan_data_6_3;
    wire token_6_3;
    wire dep_chan_vld_8_3;
    wire [35:0] dep_chan_data_8_3;
    wire token_8_3;
    wire dep_chan_vld_11_3;
    wire [35:0] dep_chan_data_11_3;
    wire token_11_3;
    wire dep_chan_vld_12_3;
    wire [35:0] dep_chan_data_12_3;
    wire token_12_3;
    wire dep_chan_vld_13_3;
    wire [35:0] dep_chan_data_13_3;
    wire token_13_3;
    wire dep_chan_vld_15_3;
    wire [35:0] dep_chan_data_15_3;
    wire token_15_3;
    wire dep_chan_vld_18_3;
    wire [35:0] dep_chan_data_18_3;
    wire token_18_3;
    wire dep_chan_vld_25_3;
    wire [35:0] dep_chan_data_25_3;
    wire token_25_3;
    wire dep_chan_vld_27_3;
    wire [35:0] dep_chan_data_27_3;
    wire token_27_3;
    wire dep_chan_vld_30_3;
    wire [35:0] dep_chan_data_30_3;
    wire token_30_3;
    wire dep_chan_vld_32_3;
    wire [35:0] dep_chan_data_32_3;
    wire token_32_3;
    wire [14:0] proc_4_data_FIFO_blk;
    wire [14:0] proc_4_data_PIPO_blk;
    wire [14:0] proc_4_start_FIFO_blk;
    wire [14:0] proc_4_TLF_FIFO_blk;
    wire [14:0] proc_4_input_sync_blk;
    wire [14:0] proc_4_output_sync_blk;
    wire [14:0] proc_dep_vld_vec_4;
    reg [14:0] proc_dep_vld_vec_4_reg;
    wire [14:0] in_chan_dep_vld_vec_4;
    wire [539:0] in_chan_dep_data_vec_4;
    wire [14:0] token_in_vec_4;
    wire [14:0] out_chan_dep_vld_vec_4;
    wire [35:0] out_chan_dep_data_4;
    wire [14:0] token_out_vec_4;
    wire dl_detect_out_4;
    wire dep_chan_vld_0_4;
    wire [35:0] dep_chan_data_0_4;
    wire token_0_4;
    wire dep_chan_vld_1_4;
    wire [35:0] dep_chan_data_1_4;
    wire token_1_4;
    wire dep_chan_vld_3_4;
    wire [35:0] dep_chan_data_3_4;
    wire token_3_4;
    wire dep_chan_vld_5_4;
    wire [35:0] dep_chan_data_5_4;
    wire token_5_4;
    wire dep_chan_vld_6_4;
    wire [35:0] dep_chan_data_6_4;
    wire token_6_4;
    wire dep_chan_vld_8_4;
    wire [35:0] dep_chan_data_8_4;
    wire token_8_4;
    wire dep_chan_vld_11_4;
    wire [35:0] dep_chan_data_11_4;
    wire token_11_4;
    wire dep_chan_vld_12_4;
    wire [35:0] dep_chan_data_12_4;
    wire token_12_4;
    wire dep_chan_vld_13_4;
    wire [35:0] dep_chan_data_13_4;
    wire token_13_4;
    wire dep_chan_vld_15_4;
    wire [35:0] dep_chan_data_15_4;
    wire token_15_4;
    wire dep_chan_vld_18_4;
    wire [35:0] dep_chan_data_18_4;
    wire token_18_4;
    wire dep_chan_vld_25_4;
    wire [35:0] dep_chan_data_25_4;
    wire token_25_4;
    wire dep_chan_vld_27_4;
    wire [35:0] dep_chan_data_27_4;
    wire token_27_4;
    wire dep_chan_vld_30_4;
    wire [35:0] dep_chan_data_30_4;
    wire token_30_4;
    wire dep_chan_vld_32_4;
    wire [35:0] dep_chan_data_32_4;
    wire token_32_4;
    wire [2:0] proc_5_data_FIFO_blk;
    wire [2:0] proc_5_data_PIPO_blk;
    wire [2:0] proc_5_start_FIFO_blk;
    wire [2:0] proc_5_TLF_FIFO_blk;
    wire [2:0] proc_5_input_sync_blk;
    wire [2:0] proc_5_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_5;
    reg [2:0] proc_dep_vld_vec_5_reg;
    wire [2:0] in_chan_dep_vld_vec_5;
    wire [107:0] in_chan_dep_data_vec_5;
    wire [2:0] token_in_vec_5;
    wire [2:0] out_chan_dep_vld_vec_5;
    wire [35:0] out_chan_dep_data_5;
    wire [2:0] token_out_vec_5;
    wire dl_detect_out_5;
    wire dep_chan_vld_0_5;
    wire [35:0] dep_chan_data_0_5;
    wire token_0_5;
    wire dep_chan_vld_4_5;
    wire [35:0] dep_chan_data_4_5;
    wire token_4_5;
    wire dep_chan_vld_6_5;
    wire [35:0] dep_chan_data_6_5;
    wire token_6_5;
    wire [16:0] proc_6_data_FIFO_blk;
    wire [16:0] proc_6_data_PIPO_blk;
    wire [16:0] proc_6_start_FIFO_blk;
    wire [16:0] proc_6_TLF_FIFO_blk;
    wire [16:0] proc_6_input_sync_blk;
    wire [16:0] proc_6_output_sync_blk;
    wire [16:0] proc_dep_vld_vec_6;
    reg [16:0] proc_dep_vld_vec_6_reg;
    wire [16:0] in_chan_dep_vld_vec_6;
    wire [611:0] in_chan_dep_data_vec_6;
    wire [16:0] token_in_vec_6;
    wire [16:0] out_chan_dep_vld_vec_6;
    wire [35:0] out_chan_dep_data_6;
    wire [16:0] token_out_vec_6;
    wire dl_detect_out_6;
    wire dep_chan_vld_0_6;
    wire [35:0] dep_chan_data_0_6;
    wire token_0_6;
    wire dep_chan_vld_1_6;
    wire [35:0] dep_chan_data_1_6;
    wire token_1_6;
    wire dep_chan_vld_3_6;
    wire [35:0] dep_chan_data_3_6;
    wire token_3_6;
    wire dep_chan_vld_4_6;
    wire [35:0] dep_chan_data_4_6;
    wire token_4_6;
    wire dep_chan_vld_5_6;
    wire [35:0] dep_chan_data_5_6;
    wire token_5_6;
    wire dep_chan_vld_7_6;
    wire [35:0] dep_chan_data_7_6;
    wire token_7_6;
    wire dep_chan_vld_8_6;
    wire [35:0] dep_chan_data_8_6;
    wire token_8_6;
    wire dep_chan_vld_9_6;
    wire [35:0] dep_chan_data_9_6;
    wire token_9_6;
    wire dep_chan_vld_11_6;
    wire [35:0] dep_chan_data_11_6;
    wire token_11_6;
    wire dep_chan_vld_12_6;
    wire [35:0] dep_chan_data_12_6;
    wire token_12_6;
    wire dep_chan_vld_13_6;
    wire [35:0] dep_chan_data_13_6;
    wire token_13_6;
    wire dep_chan_vld_15_6;
    wire [35:0] dep_chan_data_15_6;
    wire token_15_6;
    wire dep_chan_vld_18_6;
    wire [35:0] dep_chan_data_18_6;
    wire token_18_6;
    wire dep_chan_vld_25_6;
    wire [35:0] dep_chan_data_25_6;
    wire token_25_6;
    wire dep_chan_vld_27_6;
    wire [35:0] dep_chan_data_27_6;
    wire token_27_6;
    wire dep_chan_vld_30_6;
    wire [35:0] dep_chan_data_30_6;
    wire token_30_6;
    wire dep_chan_vld_32_6;
    wire [35:0] dep_chan_data_32_6;
    wire token_32_6;
    wire [2:0] proc_7_data_FIFO_blk;
    wire [2:0] proc_7_data_PIPO_blk;
    wire [2:0] proc_7_start_FIFO_blk;
    wire [2:0] proc_7_TLF_FIFO_blk;
    wire [2:0] proc_7_input_sync_blk;
    wire [2:0] proc_7_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_7;
    reg [2:0] proc_dep_vld_vec_7_reg;
    wire [2:0] in_chan_dep_vld_vec_7;
    wire [107:0] in_chan_dep_data_vec_7;
    wire [2:0] token_in_vec_7;
    wire [2:0] out_chan_dep_vld_vec_7;
    wire [35:0] out_chan_dep_data_7;
    wire [2:0] token_out_vec_7;
    wire dl_detect_out_7;
    wire dep_chan_vld_6_7;
    wire [35:0] dep_chan_data_6_7;
    wire token_6_7;
    wire dep_chan_vld_8_7;
    wire [35:0] dep_chan_data_8_7;
    wire token_8_7;
    wire dep_chan_vld_9_7;
    wire [35:0] dep_chan_data_9_7;
    wire token_9_7;
    wire [16:0] proc_8_data_FIFO_blk;
    wire [16:0] proc_8_data_PIPO_blk;
    wire [16:0] proc_8_start_FIFO_blk;
    wire [16:0] proc_8_TLF_FIFO_blk;
    wire [16:0] proc_8_input_sync_blk;
    wire [16:0] proc_8_output_sync_blk;
    wire [16:0] proc_dep_vld_vec_8;
    reg [16:0] proc_dep_vld_vec_8_reg;
    wire [16:0] in_chan_dep_vld_vec_8;
    wire [611:0] in_chan_dep_data_vec_8;
    wire [16:0] token_in_vec_8;
    wire [16:0] out_chan_dep_vld_vec_8;
    wire [35:0] out_chan_dep_data_8;
    wire [16:0] token_out_vec_8;
    wire dl_detect_out_8;
    wire dep_chan_vld_0_8;
    wire [35:0] dep_chan_data_0_8;
    wire token_0_8;
    wire dep_chan_vld_1_8;
    wire [35:0] dep_chan_data_1_8;
    wire token_1_8;
    wire dep_chan_vld_3_8;
    wire [35:0] dep_chan_data_3_8;
    wire token_3_8;
    wire dep_chan_vld_4_8;
    wire [35:0] dep_chan_data_4_8;
    wire token_4_8;
    wire dep_chan_vld_6_8;
    wire [35:0] dep_chan_data_6_8;
    wire token_6_8;
    wire dep_chan_vld_7_8;
    wire [35:0] dep_chan_data_7_8;
    wire token_7_8;
    wire dep_chan_vld_11_8;
    wire [35:0] dep_chan_data_11_8;
    wire token_11_8;
    wire dep_chan_vld_12_8;
    wire [35:0] dep_chan_data_12_8;
    wire token_12_8;
    wire dep_chan_vld_13_8;
    wire [35:0] dep_chan_data_13_8;
    wire token_13_8;
    wire dep_chan_vld_15_8;
    wire [35:0] dep_chan_data_15_8;
    wire token_15_8;
    wire dep_chan_vld_18_8;
    wire [35:0] dep_chan_data_18_8;
    wire token_18_8;
    wire dep_chan_vld_25_8;
    wire [35:0] dep_chan_data_25_8;
    wire token_25_8;
    wire dep_chan_vld_27_8;
    wire [35:0] dep_chan_data_27_8;
    wire token_27_8;
    wire dep_chan_vld_30_8;
    wire [35:0] dep_chan_data_30_8;
    wire token_30_8;
    wire dep_chan_vld_32_8;
    wire [35:0] dep_chan_data_32_8;
    wire token_32_8;
    wire dep_chan_vld_34_8;
    wire [35:0] dep_chan_data_34_8;
    wire token_34_8;
    wire dep_chan_vld_35_8;
    wire [35:0] dep_chan_data_35_8;
    wire token_35_8;
    wire [2:0] proc_9_data_FIFO_blk;
    wire [2:0] proc_9_data_PIPO_blk;
    wire [2:0] proc_9_start_FIFO_blk;
    wire [2:0] proc_9_TLF_FIFO_blk;
    wire [2:0] proc_9_input_sync_blk;
    wire [2:0] proc_9_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_9;
    reg [2:0] proc_dep_vld_vec_9_reg;
    wire [2:0] in_chan_dep_vld_vec_9;
    wire [107:0] in_chan_dep_data_vec_9;
    wire [2:0] token_in_vec_9;
    wire [2:0] out_chan_dep_vld_vec_9;
    wire [35:0] out_chan_dep_data_9;
    wire [2:0] token_out_vec_9;
    wire dl_detect_out_9;
    wire dep_chan_vld_6_9;
    wire [35:0] dep_chan_data_6_9;
    wire token_6_9;
    wire dep_chan_vld_7_9;
    wire [35:0] dep_chan_data_7_9;
    wire token_7_9;
    wire dep_chan_vld_10_9;
    wire [35:0] dep_chan_data_10_9;
    wire token_10_9;
    wire [2:0] proc_10_data_FIFO_blk;
    wire [2:0] proc_10_data_PIPO_blk;
    wire [2:0] proc_10_start_FIFO_blk;
    wire [2:0] proc_10_TLF_FIFO_blk;
    wire [2:0] proc_10_input_sync_blk;
    wire [2:0] proc_10_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_10;
    reg [2:0] proc_dep_vld_vec_10_reg;
    wire [2:0] in_chan_dep_vld_vec_10;
    wire [107:0] in_chan_dep_data_vec_10;
    wire [2:0] token_in_vec_10;
    wire [2:0] out_chan_dep_vld_vec_10;
    wire [35:0] out_chan_dep_data_10;
    wire [2:0] token_out_vec_10;
    wire dl_detect_out_10;
    wire dep_chan_vld_9_10;
    wire [35:0] dep_chan_data_9_10;
    wire token_9_10;
    wire dep_chan_vld_11_10;
    wire [35:0] dep_chan_data_11_10;
    wire token_11_10;
    wire dep_chan_vld_12_10;
    wire [35:0] dep_chan_data_12_10;
    wire token_12_10;
    wire [16:0] proc_11_data_FIFO_blk;
    wire [16:0] proc_11_data_PIPO_blk;
    wire [16:0] proc_11_start_FIFO_blk;
    wire [16:0] proc_11_TLF_FIFO_blk;
    wire [16:0] proc_11_input_sync_blk;
    wire [16:0] proc_11_output_sync_blk;
    wire [16:0] proc_dep_vld_vec_11;
    reg [16:0] proc_dep_vld_vec_11_reg;
    wire [16:0] in_chan_dep_vld_vec_11;
    wire [611:0] in_chan_dep_data_vec_11;
    wire [16:0] token_in_vec_11;
    wire [16:0] out_chan_dep_vld_vec_11;
    wire [35:0] out_chan_dep_data_11;
    wire [16:0] token_out_vec_11;
    wire dl_detect_out_11;
    wire dep_chan_vld_0_11;
    wire [35:0] dep_chan_data_0_11;
    wire token_0_11;
    wire dep_chan_vld_1_11;
    wire [35:0] dep_chan_data_1_11;
    wire token_1_11;
    wire dep_chan_vld_3_11;
    wire [35:0] dep_chan_data_3_11;
    wire token_3_11;
    wire dep_chan_vld_4_11;
    wire [35:0] dep_chan_data_4_11;
    wire token_4_11;
    wire dep_chan_vld_6_11;
    wire [35:0] dep_chan_data_6_11;
    wire token_6_11;
    wire dep_chan_vld_8_11;
    wire [35:0] dep_chan_data_8_11;
    wire token_8_11;
    wire dep_chan_vld_10_11;
    wire [35:0] dep_chan_data_10_11;
    wire token_10_11;
    wire dep_chan_vld_12_11;
    wire [35:0] dep_chan_data_12_11;
    wire token_12_11;
    wire dep_chan_vld_13_11;
    wire [35:0] dep_chan_data_13_11;
    wire token_13_11;
    wire dep_chan_vld_15_11;
    wire [35:0] dep_chan_data_15_11;
    wire token_15_11;
    wire dep_chan_vld_18_11;
    wire [35:0] dep_chan_data_18_11;
    wire token_18_11;
    wire dep_chan_vld_25_11;
    wire [35:0] dep_chan_data_25_11;
    wire token_25_11;
    wire dep_chan_vld_27_11;
    wire [35:0] dep_chan_data_27_11;
    wire token_27_11;
    wire dep_chan_vld_30_11;
    wire [35:0] dep_chan_data_30_11;
    wire token_30_11;
    wire dep_chan_vld_32_11;
    wire [35:0] dep_chan_data_32_11;
    wire token_32_11;
    wire dep_chan_vld_34_11;
    wire [35:0] dep_chan_data_34_11;
    wire token_34_11;
    wire dep_chan_vld_35_11;
    wire [35:0] dep_chan_data_35_11;
    wire token_35_11;
    wire [14:0] proc_12_data_FIFO_blk;
    wire [14:0] proc_12_data_PIPO_blk;
    wire [14:0] proc_12_start_FIFO_blk;
    wire [14:0] proc_12_TLF_FIFO_blk;
    wire [14:0] proc_12_input_sync_blk;
    wire [14:0] proc_12_output_sync_blk;
    wire [14:0] proc_dep_vld_vec_12;
    reg [14:0] proc_dep_vld_vec_12_reg;
    wire [14:0] in_chan_dep_vld_vec_12;
    wire [539:0] in_chan_dep_data_vec_12;
    wire [14:0] token_in_vec_12;
    wire [14:0] out_chan_dep_vld_vec_12;
    wire [35:0] out_chan_dep_data_12;
    wire [14:0] token_out_vec_12;
    wire dl_detect_out_12;
    wire dep_chan_vld_0_12;
    wire [35:0] dep_chan_data_0_12;
    wire token_0_12;
    wire dep_chan_vld_1_12;
    wire [35:0] dep_chan_data_1_12;
    wire token_1_12;
    wire dep_chan_vld_3_12;
    wire [35:0] dep_chan_data_3_12;
    wire token_3_12;
    wire dep_chan_vld_4_12;
    wire [35:0] dep_chan_data_4_12;
    wire token_4_12;
    wire dep_chan_vld_6_12;
    wire [35:0] dep_chan_data_6_12;
    wire token_6_12;
    wire dep_chan_vld_8_12;
    wire [35:0] dep_chan_data_8_12;
    wire token_8_12;
    wire dep_chan_vld_10_12;
    wire [35:0] dep_chan_data_10_12;
    wire token_10_12;
    wire dep_chan_vld_11_12;
    wire [35:0] dep_chan_data_11_12;
    wire token_11_12;
    wire dep_chan_vld_13_12;
    wire [35:0] dep_chan_data_13_12;
    wire token_13_12;
    wire dep_chan_vld_15_12;
    wire [35:0] dep_chan_data_15_12;
    wire token_15_12;
    wire dep_chan_vld_18_12;
    wire [35:0] dep_chan_data_18_12;
    wire token_18_12;
    wire dep_chan_vld_25_12;
    wire [35:0] dep_chan_data_25_12;
    wire token_25_12;
    wire dep_chan_vld_27_12;
    wire [35:0] dep_chan_data_27_12;
    wire token_27_12;
    wire dep_chan_vld_30_12;
    wire [35:0] dep_chan_data_30_12;
    wire token_30_12;
    wire dep_chan_vld_32_12;
    wire [35:0] dep_chan_data_32_12;
    wire token_32_12;
    wire [14:0] proc_13_data_FIFO_blk;
    wire [14:0] proc_13_data_PIPO_blk;
    wire [14:0] proc_13_start_FIFO_blk;
    wire [14:0] proc_13_TLF_FIFO_blk;
    wire [14:0] proc_13_input_sync_blk;
    wire [14:0] proc_13_output_sync_blk;
    wire [14:0] proc_dep_vld_vec_13;
    reg [14:0] proc_dep_vld_vec_13_reg;
    wire [14:0] in_chan_dep_vld_vec_13;
    wire [539:0] in_chan_dep_data_vec_13;
    wire [14:0] token_in_vec_13;
    wire [14:0] out_chan_dep_vld_vec_13;
    wire [35:0] out_chan_dep_data_13;
    wire [14:0] token_out_vec_13;
    wire dl_detect_out_13;
    wire dep_chan_vld_0_13;
    wire [35:0] dep_chan_data_0_13;
    wire token_0_13;
    wire dep_chan_vld_1_13;
    wire [35:0] dep_chan_data_1_13;
    wire token_1_13;
    wire dep_chan_vld_3_13;
    wire [35:0] dep_chan_data_3_13;
    wire token_3_13;
    wire dep_chan_vld_4_13;
    wire [35:0] dep_chan_data_4_13;
    wire token_4_13;
    wire dep_chan_vld_6_13;
    wire [35:0] dep_chan_data_6_13;
    wire token_6_13;
    wire dep_chan_vld_8_13;
    wire [35:0] dep_chan_data_8_13;
    wire token_8_13;
    wire dep_chan_vld_11_13;
    wire [35:0] dep_chan_data_11_13;
    wire token_11_13;
    wire dep_chan_vld_12_13;
    wire [35:0] dep_chan_data_12_13;
    wire token_12_13;
    wire dep_chan_vld_14_13;
    wire [35:0] dep_chan_data_14_13;
    wire token_14_13;
    wire dep_chan_vld_15_13;
    wire [35:0] dep_chan_data_15_13;
    wire token_15_13;
    wire dep_chan_vld_18_13;
    wire [35:0] dep_chan_data_18_13;
    wire token_18_13;
    wire dep_chan_vld_25_13;
    wire [35:0] dep_chan_data_25_13;
    wire token_25_13;
    wire dep_chan_vld_27_13;
    wire [35:0] dep_chan_data_27_13;
    wire token_27_13;
    wire dep_chan_vld_30_13;
    wire [35:0] dep_chan_data_30_13;
    wire token_30_13;
    wire dep_chan_vld_32_13;
    wire [35:0] dep_chan_data_32_13;
    wire token_32_13;
    wire [1:0] proc_14_data_FIFO_blk;
    wire [1:0] proc_14_data_PIPO_blk;
    wire [1:0] proc_14_start_FIFO_blk;
    wire [1:0] proc_14_TLF_FIFO_blk;
    wire [1:0] proc_14_input_sync_blk;
    wire [1:0] proc_14_output_sync_blk;
    wire [1:0] proc_dep_vld_vec_14;
    reg [1:0] proc_dep_vld_vec_14_reg;
    wire [1:0] in_chan_dep_vld_vec_14;
    wire [71:0] in_chan_dep_data_vec_14;
    wire [1:0] token_in_vec_14;
    wire [1:0] out_chan_dep_vld_vec_14;
    wire [35:0] out_chan_dep_data_14;
    wire [1:0] token_out_vec_14;
    wire dl_detect_out_14;
    wire dep_chan_vld_13_14;
    wire [35:0] dep_chan_data_13_14;
    wire token_13_14;
    wire dep_chan_vld_15_14;
    wire [35:0] dep_chan_data_15_14;
    wire token_15_14;
    wire [15:0] proc_15_data_FIFO_blk;
    wire [15:0] proc_15_data_PIPO_blk;
    wire [15:0] proc_15_start_FIFO_blk;
    wire [15:0] proc_15_TLF_FIFO_blk;
    wire [15:0] proc_15_input_sync_blk;
    wire [15:0] proc_15_output_sync_blk;
    wire [15:0] proc_dep_vld_vec_15;
    reg [15:0] proc_dep_vld_vec_15_reg;
    wire [15:0] in_chan_dep_vld_vec_15;
    wire [575:0] in_chan_dep_data_vec_15;
    wire [15:0] token_in_vec_15;
    wire [15:0] out_chan_dep_vld_vec_15;
    wire [35:0] out_chan_dep_data_15;
    wire [15:0] token_out_vec_15;
    wire dl_detect_out_15;
    wire dep_chan_vld_0_15;
    wire [35:0] dep_chan_data_0_15;
    wire token_0_15;
    wire dep_chan_vld_1_15;
    wire [35:0] dep_chan_data_1_15;
    wire token_1_15;
    wire dep_chan_vld_3_15;
    wire [35:0] dep_chan_data_3_15;
    wire token_3_15;
    wire dep_chan_vld_4_15;
    wire [35:0] dep_chan_data_4_15;
    wire token_4_15;
    wire dep_chan_vld_6_15;
    wire [35:0] dep_chan_data_6_15;
    wire token_6_15;
    wire dep_chan_vld_8_15;
    wire [35:0] dep_chan_data_8_15;
    wire token_8_15;
    wire dep_chan_vld_11_15;
    wire [35:0] dep_chan_data_11_15;
    wire token_11_15;
    wire dep_chan_vld_12_15;
    wire [35:0] dep_chan_data_12_15;
    wire token_12_15;
    wire dep_chan_vld_13_15;
    wire [35:0] dep_chan_data_13_15;
    wire token_13_15;
    wire dep_chan_vld_14_15;
    wire [35:0] dep_chan_data_14_15;
    wire token_14_15;
    wire dep_chan_vld_16_15;
    wire [35:0] dep_chan_data_16_15;
    wire token_16_15;
    wire dep_chan_vld_18_15;
    wire [35:0] dep_chan_data_18_15;
    wire token_18_15;
    wire dep_chan_vld_25_15;
    wire [35:0] dep_chan_data_25_15;
    wire token_25_15;
    wire dep_chan_vld_27_15;
    wire [35:0] dep_chan_data_27_15;
    wire token_27_15;
    wire dep_chan_vld_30_15;
    wire [35:0] dep_chan_data_30_15;
    wire token_30_15;
    wire dep_chan_vld_32_15;
    wire [35:0] dep_chan_data_32_15;
    wire token_32_15;
    wire [3:0] proc_16_data_FIFO_blk;
    wire [3:0] proc_16_data_PIPO_blk;
    wire [3:0] proc_16_start_FIFO_blk;
    wire [3:0] proc_16_TLF_FIFO_blk;
    wire [3:0] proc_16_input_sync_blk;
    wire [3:0] proc_16_output_sync_blk;
    wire [3:0] proc_dep_vld_vec_16;
    reg [3:0] proc_dep_vld_vec_16_reg;
    wire [3:0] in_chan_dep_vld_vec_16;
    wire [143:0] in_chan_dep_data_vec_16;
    wire [3:0] token_in_vec_16;
    wire [3:0] out_chan_dep_vld_vec_16;
    wire [35:0] out_chan_dep_data_16;
    wire [3:0] token_out_vec_16;
    wire dl_detect_out_16;
    wire dep_chan_vld_15_16;
    wire [35:0] dep_chan_data_15_16;
    wire token_15_16;
    wire dep_chan_vld_17_16;
    wire [35:0] dep_chan_data_17_16;
    wire token_17_16;
    wire dep_chan_vld_19_16;
    wire [35:0] dep_chan_data_19_16;
    wire token_19_16;
    wire dep_chan_vld_20_16;
    wire [35:0] dep_chan_data_20_16;
    wire token_20_16;
    wire [3:0] proc_17_data_FIFO_blk;
    wire [3:0] proc_17_data_PIPO_blk;
    wire [3:0] proc_17_start_FIFO_blk;
    wire [3:0] proc_17_TLF_FIFO_blk;
    wire [3:0] proc_17_input_sync_blk;
    wire [3:0] proc_17_output_sync_blk;
    wire [3:0] proc_dep_vld_vec_17;
    reg [3:0] proc_dep_vld_vec_17_reg;
    wire [3:0] in_chan_dep_vld_vec_17;
    wire [143:0] in_chan_dep_data_vec_17;
    wire [3:0] token_in_vec_17;
    wire [3:0] out_chan_dep_vld_vec_17;
    wire [35:0] out_chan_dep_data_17;
    wire [3:0] token_out_vec_17;
    wire dl_detect_out_17;
    wire dep_chan_vld_16_17;
    wire [35:0] dep_chan_data_16_17;
    wire token_16_17;
    wire dep_chan_vld_18_17;
    wire [35:0] dep_chan_data_18_17;
    wire token_18_17;
    wire dep_chan_vld_19_17;
    wire [35:0] dep_chan_data_19_17;
    wire token_19_17;
    wire dep_chan_vld_20_17;
    wire [35:0] dep_chan_data_20_17;
    wire token_20_17;
    wire [16:0] proc_18_data_FIFO_blk;
    wire [16:0] proc_18_data_PIPO_blk;
    wire [16:0] proc_18_start_FIFO_blk;
    wire [16:0] proc_18_TLF_FIFO_blk;
    wire [16:0] proc_18_input_sync_blk;
    wire [16:0] proc_18_output_sync_blk;
    wire [16:0] proc_dep_vld_vec_18;
    reg [16:0] proc_dep_vld_vec_18_reg;
    wire [16:0] in_chan_dep_vld_vec_18;
    wire [611:0] in_chan_dep_data_vec_18;
    wire [16:0] token_in_vec_18;
    wire [16:0] out_chan_dep_vld_vec_18;
    wire [35:0] out_chan_dep_data_18;
    wire [16:0] token_out_vec_18;
    wire dl_detect_out_18;
    wire dep_chan_vld_0_18;
    wire [35:0] dep_chan_data_0_18;
    wire token_0_18;
    wire dep_chan_vld_1_18;
    wire [35:0] dep_chan_data_1_18;
    wire token_1_18;
    wire dep_chan_vld_3_18;
    wire [35:0] dep_chan_data_3_18;
    wire token_3_18;
    wire dep_chan_vld_4_18;
    wire [35:0] dep_chan_data_4_18;
    wire token_4_18;
    wire dep_chan_vld_6_18;
    wire [35:0] dep_chan_data_6_18;
    wire token_6_18;
    wire dep_chan_vld_8_18;
    wire [35:0] dep_chan_data_8_18;
    wire token_8_18;
    wire dep_chan_vld_11_18;
    wire [35:0] dep_chan_data_11_18;
    wire token_11_18;
    wire dep_chan_vld_12_18;
    wire [35:0] dep_chan_data_12_18;
    wire token_12_18;
    wire dep_chan_vld_13_18;
    wire [35:0] dep_chan_data_13_18;
    wire token_13_18;
    wire dep_chan_vld_15_18;
    wire [35:0] dep_chan_data_15_18;
    wire token_15_18;
    wire dep_chan_vld_17_18;
    wire [35:0] dep_chan_data_17_18;
    wire token_17_18;
    wire dep_chan_vld_21_18;
    wire [35:0] dep_chan_data_21_18;
    wire token_21_18;
    wire dep_chan_vld_22_18;
    wire [35:0] dep_chan_data_22_18;
    wire token_22_18;
    wire dep_chan_vld_25_18;
    wire [35:0] dep_chan_data_25_18;
    wire token_25_18;
    wire dep_chan_vld_27_18;
    wire [35:0] dep_chan_data_27_18;
    wire token_27_18;
    wire dep_chan_vld_30_18;
    wire [35:0] dep_chan_data_30_18;
    wire token_30_18;
    wire dep_chan_vld_32_18;
    wire [35:0] dep_chan_data_32_18;
    wire token_32_18;
    wire [3:0] proc_19_data_FIFO_blk;
    wire [3:0] proc_19_data_PIPO_blk;
    wire [3:0] proc_19_start_FIFO_blk;
    wire [3:0] proc_19_TLF_FIFO_blk;
    wire [3:0] proc_19_input_sync_blk;
    wire [3:0] proc_19_output_sync_blk;
    wire [3:0] proc_dep_vld_vec_19;
    reg [3:0] proc_dep_vld_vec_19_reg;
    wire [3:0] in_chan_dep_vld_vec_19;
    wire [143:0] in_chan_dep_data_vec_19;
    wire [3:0] token_in_vec_19;
    wire [3:0] out_chan_dep_vld_vec_19;
    wire [35:0] out_chan_dep_data_19;
    wire [3:0] token_out_vec_19;
    wire dl_detect_out_19;
    wire dep_chan_vld_0_19;
    wire [35:0] dep_chan_data_0_19;
    wire token_0_19;
    wire dep_chan_vld_16_19;
    wire [35:0] dep_chan_data_16_19;
    wire token_16_19;
    wire dep_chan_vld_17_19;
    wire [35:0] dep_chan_data_17_19;
    wire token_17_19;
    wire dep_chan_vld_21_19;
    wire [35:0] dep_chan_data_21_19;
    wire token_21_19;
    wire [3:0] proc_20_data_FIFO_blk;
    wire [3:0] proc_20_data_PIPO_blk;
    wire [3:0] proc_20_start_FIFO_blk;
    wire [3:0] proc_20_TLF_FIFO_blk;
    wire [3:0] proc_20_input_sync_blk;
    wire [3:0] proc_20_output_sync_blk;
    wire [3:0] proc_dep_vld_vec_20;
    reg [3:0] proc_dep_vld_vec_20_reg;
    wire [3:0] in_chan_dep_vld_vec_20;
    wire [143:0] in_chan_dep_data_vec_20;
    wire [3:0] token_in_vec_20;
    wire [3:0] out_chan_dep_vld_vec_20;
    wire [35:0] out_chan_dep_data_20;
    wire [3:0] token_out_vec_20;
    wire dl_detect_out_20;
    wire dep_chan_vld_0_20;
    wire [35:0] dep_chan_data_0_20;
    wire token_0_20;
    wire dep_chan_vld_16_20;
    wire [35:0] dep_chan_data_16_20;
    wire token_16_20;
    wire dep_chan_vld_17_20;
    wire [35:0] dep_chan_data_17_20;
    wire token_17_20;
    wire dep_chan_vld_21_20;
    wire [35:0] dep_chan_data_21_20;
    wire token_21_20;
    wire [3:0] proc_21_data_FIFO_blk;
    wire [3:0] proc_21_data_PIPO_blk;
    wire [3:0] proc_21_start_FIFO_blk;
    wire [3:0] proc_21_TLF_FIFO_blk;
    wire [3:0] proc_21_input_sync_blk;
    wire [3:0] proc_21_output_sync_blk;
    wire [3:0] proc_dep_vld_vec_21;
    reg [3:0] proc_dep_vld_vec_21_reg;
    wire [3:0] in_chan_dep_vld_vec_21;
    wire [143:0] in_chan_dep_data_vec_21;
    wire [3:0] token_in_vec_21;
    wire [3:0] out_chan_dep_vld_vec_21;
    wire [35:0] out_chan_dep_data_21;
    wire [3:0] token_out_vec_21;
    wire dl_detect_out_21;
    wire dep_chan_vld_18_21;
    wire [35:0] dep_chan_data_18_21;
    wire token_18_21;
    wire dep_chan_vld_19_21;
    wire [35:0] dep_chan_data_19_21;
    wire token_19_21;
    wire dep_chan_vld_20_21;
    wire [35:0] dep_chan_data_20_21;
    wire token_20_21;
    wire dep_chan_vld_22_21;
    wire [35:0] dep_chan_data_22_21;
    wire token_22_21;
    wire [3:0] proc_22_data_FIFO_blk;
    wire [3:0] proc_22_data_PIPO_blk;
    wire [3:0] proc_22_start_FIFO_blk;
    wire [3:0] proc_22_TLF_FIFO_blk;
    wire [3:0] proc_22_input_sync_blk;
    wire [3:0] proc_22_output_sync_blk;
    wire [3:0] proc_dep_vld_vec_22;
    reg [3:0] proc_dep_vld_vec_22_reg;
    wire [3:0] in_chan_dep_vld_vec_22;
    wire [143:0] in_chan_dep_data_vec_22;
    wire [3:0] token_in_vec_22;
    wire [3:0] out_chan_dep_vld_vec_22;
    wire [35:0] out_chan_dep_data_22;
    wire [3:0] token_out_vec_22;
    wire dl_detect_out_22;
    wire dep_chan_vld_0_22;
    wire [35:0] dep_chan_data_0_22;
    wire token_0_22;
    wire dep_chan_vld_18_22;
    wire [35:0] dep_chan_data_18_22;
    wire token_18_22;
    wire dep_chan_vld_21_22;
    wire [35:0] dep_chan_data_21_22;
    wire token_21_22;
    wire dep_chan_vld_23_22;
    wire [35:0] dep_chan_data_23_22;
    wire token_23_22;
    wire [2:0] proc_23_data_FIFO_blk;
    wire [2:0] proc_23_data_PIPO_blk;
    wire [2:0] proc_23_start_FIFO_blk;
    wire [2:0] proc_23_TLF_FIFO_blk;
    wire [2:0] proc_23_input_sync_blk;
    wire [2:0] proc_23_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_23;
    reg [2:0] proc_dep_vld_vec_23_reg;
    wire [2:0] in_chan_dep_vld_vec_23;
    wire [107:0] in_chan_dep_data_vec_23;
    wire [2:0] token_in_vec_23;
    wire [2:0] out_chan_dep_vld_vec_23;
    wire [35:0] out_chan_dep_data_23;
    wire [2:0] token_out_vec_23;
    wire dl_detect_out_23;
    wire dep_chan_vld_22_23;
    wire [35:0] dep_chan_data_22_23;
    wire token_22_23;
    wire dep_chan_vld_24_23;
    wire [35:0] dep_chan_data_24_23;
    wire token_24_23;
    wire dep_chan_vld_29_23;
    wire [35:0] dep_chan_data_29_23;
    wire token_29_23;
    wire [2:0] proc_24_data_FIFO_blk;
    wire [2:0] proc_24_data_PIPO_blk;
    wire [2:0] proc_24_start_FIFO_blk;
    wire [2:0] proc_24_TLF_FIFO_blk;
    wire [2:0] proc_24_input_sync_blk;
    wire [2:0] proc_24_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_24;
    reg [2:0] proc_dep_vld_vec_24_reg;
    wire [2:0] in_chan_dep_vld_vec_24;
    wire [107:0] in_chan_dep_data_vec_24;
    wire [2:0] token_in_vec_24;
    wire [2:0] out_chan_dep_vld_vec_24;
    wire [35:0] out_chan_dep_data_24;
    wire [2:0] token_out_vec_24;
    wire dl_detect_out_24;
    wire dep_chan_vld_0_24;
    wire [35:0] dep_chan_data_0_24;
    wire token_0_24;
    wire dep_chan_vld_23_24;
    wire [35:0] dep_chan_data_23_24;
    wire token_23_24;
    wire dep_chan_vld_25_24;
    wire [35:0] dep_chan_data_25_24;
    wire token_25_24;
    wire [15:0] proc_25_data_FIFO_blk;
    wire [15:0] proc_25_data_PIPO_blk;
    wire [15:0] proc_25_start_FIFO_blk;
    wire [15:0] proc_25_TLF_FIFO_blk;
    wire [15:0] proc_25_input_sync_blk;
    wire [15:0] proc_25_output_sync_blk;
    wire [15:0] proc_dep_vld_vec_25;
    reg [15:0] proc_dep_vld_vec_25_reg;
    wire [15:0] in_chan_dep_vld_vec_25;
    wire [575:0] in_chan_dep_data_vec_25;
    wire [15:0] token_in_vec_25;
    wire [15:0] out_chan_dep_vld_vec_25;
    wire [35:0] out_chan_dep_data_25;
    wire [15:0] token_out_vec_25;
    wire dl_detect_out_25;
    wire dep_chan_vld_0_25;
    wire [35:0] dep_chan_data_0_25;
    wire token_0_25;
    wire dep_chan_vld_1_25;
    wire [35:0] dep_chan_data_1_25;
    wire token_1_25;
    wire dep_chan_vld_3_25;
    wire [35:0] dep_chan_data_3_25;
    wire token_3_25;
    wire dep_chan_vld_4_25;
    wire [35:0] dep_chan_data_4_25;
    wire token_4_25;
    wire dep_chan_vld_6_25;
    wire [35:0] dep_chan_data_6_25;
    wire token_6_25;
    wire dep_chan_vld_8_25;
    wire [35:0] dep_chan_data_8_25;
    wire token_8_25;
    wire dep_chan_vld_11_25;
    wire [35:0] dep_chan_data_11_25;
    wire token_11_25;
    wire dep_chan_vld_12_25;
    wire [35:0] dep_chan_data_12_25;
    wire token_12_25;
    wire dep_chan_vld_13_25;
    wire [35:0] dep_chan_data_13_25;
    wire token_13_25;
    wire dep_chan_vld_15_25;
    wire [35:0] dep_chan_data_15_25;
    wire token_15_25;
    wire dep_chan_vld_18_25;
    wire [35:0] dep_chan_data_18_25;
    wire token_18_25;
    wire dep_chan_vld_24_25;
    wire [35:0] dep_chan_data_24_25;
    wire token_24_25;
    wire dep_chan_vld_26_25;
    wire [35:0] dep_chan_data_26_25;
    wire token_26_25;
    wire dep_chan_vld_27_25;
    wire [35:0] dep_chan_data_27_25;
    wire token_27_25;
    wire dep_chan_vld_30_25;
    wire [35:0] dep_chan_data_30_25;
    wire token_30_25;
    wire dep_chan_vld_32_25;
    wire [35:0] dep_chan_data_32_25;
    wire token_32_25;
    wire [2:0] proc_26_data_FIFO_blk;
    wire [2:0] proc_26_data_PIPO_blk;
    wire [2:0] proc_26_start_FIFO_blk;
    wire [2:0] proc_26_TLF_FIFO_blk;
    wire [2:0] proc_26_input_sync_blk;
    wire [2:0] proc_26_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_26;
    reg [2:0] proc_dep_vld_vec_26_reg;
    wire [2:0] in_chan_dep_vld_vec_26;
    wire [107:0] in_chan_dep_data_vec_26;
    wire [2:0] token_in_vec_26;
    wire [2:0] out_chan_dep_vld_vec_26;
    wire [35:0] out_chan_dep_data_26;
    wire [2:0] token_out_vec_26;
    wire dl_detect_out_26;
    wire dep_chan_vld_0_26;
    wire [35:0] dep_chan_data_0_26;
    wire token_0_26;
    wire dep_chan_vld_25_26;
    wire [35:0] dep_chan_data_25_26;
    wire token_25_26;
    wire dep_chan_vld_27_26;
    wire [35:0] dep_chan_data_27_26;
    wire token_27_26;
    wire [15:0] proc_27_data_FIFO_blk;
    wire [15:0] proc_27_data_PIPO_blk;
    wire [15:0] proc_27_start_FIFO_blk;
    wire [15:0] proc_27_TLF_FIFO_blk;
    wire [15:0] proc_27_input_sync_blk;
    wire [15:0] proc_27_output_sync_blk;
    wire [15:0] proc_dep_vld_vec_27;
    reg [15:0] proc_dep_vld_vec_27_reg;
    wire [15:0] in_chan_dep_vld_vec_27;
    wire [575:0] in_chan_dep_data_vec_27;
    wire [15:0] token_in_vec_27;
    wire [15:0] out_chan_dep_vld_vec_27;
    wire [35:0] out_chan_dep_data_27;
    wire [15:0] token_out_vec_27;
    wire dl_detect_out_27;
    wire dep_chan_vld_0_27;
    wire [35:0] dep_chan_data_0_27;
    wire token_0_27;
    wire dep_chan_vld_1_27;
    wire [35:0] dep_chan_data_1_27;
    wire token_1_27;
    wire dep_chan_vld_3_27;
    wire [35:0] dep_chan_data_3_27;
    wire token_3_27;
    wire dep_chan_vld_4_27;
    wire [35:0] dep_chan_data_4_27;
    wire token_4_27;
    wire dep_chan_vld_6_27;
    wire [35:0] dep_chan_data_6_27;
    wire token_6_27;
    wire dep_chan_vld_8_27;
    wire [35:0] dep_chan_data_8_27;
    wire token_8_27;
    wire dep_chan_vld_11_27;
    wire [35:0] dep_chan_data_11_27;
    wire token_11_27;
    wire dep_chan_vld_12_27;
    wire [35:0] dep_chan_data_12_27;
    wire token_12_27;
    wire dep_chan_vld_13_27;
    wire [35:0] dep_chan_data_13_27;
    wire token_13_27;
    wire dep_chan_vld_15_27;
    wire [35:0] dep_chan_data_15_27;
    wire token_15_27;
    wire dep_chan_vld_18_27;
    wire [35:0] dep_chan_data_18_27;
    wire token_18_27;
    wire dep_chan_vld_25_27;
    wire [35:0] dep_chan_data_25_27;
    wire token_25_27;
    wire dep_chan_vld_26_27;
    wire [35:0] dep_chan_data_26_27;
    wire token_26_27;
    wire dep_chan_vld_28_27;
    wire [35:0] dep_chan_data_28_27;
    wire token_28_27;
    wire dep_chan_vld_30_27;
    wire [35:0] dep_chan_data_30_27;
    wire token_30_27;
    wire dep_chan_vld_32_27;
    wire [35:0] dep_chan_data_32_27;
    wire token_32_27;
    wire [2:0] proc_28_data_FIFO_blk;
    wire [2:0] proc_28_data_PIPO_blk;
    wire [2:0] proc_28_start_FIFO_blk;
    wire [2:0] proc_28_TLF_FIFO_blk;
    wire [2:0] proc_28_input_sync_blk;
    wire [2:0] proc_28_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_28;
    reg [2:0] proc_dep_vld_vec_28_reg;
    wire [2:0] in_chan_dep_vld_vec_28;
    wire [107:0] in_chan_dep_data_vec_28;
    wire [2:0] token_in_vec_28;
    wire [2:0] out_chan_dep_vld_vec_28;
    wire [35:0] out_chan_dep_data_28;
    wire [2:0] token_out_vec_28;
    wire dl_detect_out_28;
    wire dep_chan_vld_0_28;
    wire [35:0] dep_chan_data_0_28;
    wire token_0_28;
    wire dep_chan_vld_27_28;
    wire [35:0] dep_chan_data_27_28;
    wire token_27_28;
    wire dep_chan_vld_34_28;
    wire [35:0] dep_chan_data_34_28;
    wire token_34_28;
    wire [2:0] proc_29_data_FIFO_blk;
    wire [2:0] proc_29_data_PIPO_blk;
    wire [2:0] proc_29_start_FIFO_blk;
    wire [2:0] proc_29_TLF_FIFO_blk;
    wire [2:0] proc_29_input_sync_blk;
    wire [2:0] proc_29_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_29;
    reg [2:0] proc_dep_vld_vec_29_reg;
    wire [2:0] in_chan_dep_vld_vec_29;
    wire [107:0] in_chan_dep_data_vec_29;
    wire [2:0] token_in_vec_29;
    wire [2:0] out_chan_dep_vld_vec_29;
    wire [35:0] out_chan_dep_data_29;
    wire [2:0] token_out_vec_29;
    wire dl_detect_out_29;
    wire dep_chan_vld_0_29;
    wire [35:0] dep_chan_data_0_29;
    wire token_0_29;
    wire dep_chan_vld_23_29;
    wire [35:0] dep_chan_data_23_29;
    wire token_23_29;
    wire dep_chan_vld_30_29;
    wire [35:0] dep_chan_data_30_29;
    wire token_30_29;
    wire [15:0] proc_30_data_FIFO_blk;
    wire [15:0] proc_30_data_PIPO_blk;
    wire [15:0] proc_30_start_FIFO_blk;
    wire [15:0] proc_30_TLF_FIFO_blk;
    wire [15:0] proc_30_input_sync_blk;
    wire [15:0] proc_30_output_sync_blk;
    wire [15:0] proc_dep_vld_vec_30;
    reg [15:0] proc_dep_vld_vec_30_reg;
    wire [15:0] in_chan_dep_vld_vec_30;
    wire [575:0] in_chan_dep_data_vec_30;
    wire [15:0] token_in_vec_30;
    wire [15:0] out_chan_dep_vld_vec_30;
    wire [35:0] out_chan_dep_data_30;
    wire [15:0] token_out_vec_30;
    wire dl_detect_out_30;
    wire dep_chan_vld_0_30;
    wire [35:0] dep_chan_data_0_30;
    wire token_0_30;
    wire dep_chan_vld_1_30;
    wire [35:0] dep_chan_data_1_30;
    wire token_1_30;
    wire dep_chan_vld_3_30;
    wire [35:0] dep_chan_data_3_30;
    wire token_3_30;
    wire dep_chan_vld_4_30;
    wire [35:0] dep_chan_data_4_30;
    wire token_4_30;
    wire dep_chan_vld_6_30;
    wire [35:0] dep_chan_data_6_30;
    wire token_6_30;
    wire dep_chan_vld_8_30;
    wire [35:0] dep_chan_data_8_30;
    wire token_8_30;
    wire dep_chan_vld_11_30;
    wire [35:0] dep_chan_data_11_30;
    wire token_11_30;
    wire dep_chan_vld_12_30;
    wire [35:0] dep_chan_data_12_30;
    wire token_12_30;
    wire dep_chan_vld_13_30;
    wire [35:0] dep_chan_data_13_30;
    wire token_13_30;
    wire dep_chan_vld_15_30;
    wire [35:0] dep_chan_data_15_30;
    wire token_15_30;
    wire dep_chan_vld_18_30;
    wire [35:0] dep_chan_data_18_30;
    wire token_18_30;
    wire dep_chan_vld_25_30;
    wire [35:0] dep_chan_data_25_30;
    wire token_25_30;
    wire dep_chan_vld_27_30;
    wire [35:0] dep_chan_data_27_30;
    wire token_27_30;
    wire dep_chan_vld_29_30;
    wire [35:0] dep_chan_data_29_30;
    wire token_29_30;
    wire dep_chan_vld_31_30;
    wire [35:0] dep_chan_data_31_30;
    wire token_31_30;
    wire dep_chan_vld_32_30;
    wire [35:0] dep_chan_data_32_30;
    wire token_32_30;
    wire [2:0] proc_31_data_FIFO_blk;
    wire [2:0] proc_31_data_PIPO_blk;
    wire [2:0] proc_31_start_FIFO_blk;
    wire [2:0] proc_31_TLF_FIFO_blk;
    wire [2:0] proc_31_input_sync_blk;
    wire [2:0] proc_31_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_31;
    reg [2:0] proc_dep_vld_vec_31_reg;
    wire [2:0] in_chan_dep_vld_vec_31;
    wire [107:0] in_chan_dep_data_vec_31;
    wire [2:0] token_in_vec_31;
    wire [2:0] out_chan_dep_vld_vec_31;
    wire [35:0] out_chan_dep_data_31;
    wire [2:0] token_out_vec_31;
    wire dl_detect_out_31;
    wire dep_chan_vld_0_31;
    wire [35:0] dep_chan_data_0_31;
    wire token_0_31;
    wire dep_chan_vld_30_31;
    wire [35:0] dep_chan_data_30_31;
    wire token_30_31;
    wire dep_chan_vld_32_31;
    wire [35:0] dep_chan_data_32_31;
    wire token_32_31;
    wire [15:0] proc_32_data_FIFO_blk;
    wire [15:0] proc_32_data_PIPO_blk;
    wire [15:0] proc_32_start_FIFO_blk;
    wire [15:0] proc_32_TLF_FIFO_blk;
    wire [15:0] proc_32_input_sync_blk;
    wire [15:0] proc_32_output_sync_blk;
    wire [15:0] proc_dep_vld_vec_32;
    reg [15:0] proc_dep_vld_vec_32_reg;
    wire [15:0] in_chan_dep_vld_vec_32;
    wire [575:0] in_chan_dep_data_vec_32;
    wire [15:0] token_in_vec_32;
    wire [15:0] out_chan_dep_vld_vec_32;
    wire [35:0] out_chan_dep_data_32;
    wire [15:0] token_out_vec_32;
    wire dl_detect_out_32;
    wire dep_chan_vld_0_32;
    wire [35:0] dep_chan_data_0_32;
    wire token_0_32;
    wire dep_chan_vld_1_32;
    wire [35:0] dep_chan_data_1_32;
    wire token_1_32;
    wire dep_chan_vld_3_32;
    wire [35:0] dep_chan_data_3_32;
    wire token_3_32;
    wire dep_chan_vld_4_32;
    wire [35:0] dep_chan_data_4_32;
    wire token_4_32;
    wire dep_chan_vld_6_32;
    wire [35:0] dep_chan_data_6_32;
    wire token_6_32;
    wire dep_chan_vld_8_32;
    wire [35:0] dep_chan_data_8_32;
    wire token_8_32;
    wire dep_chan_vld_11_32;
    wire [35:0] dep_chan_data_11_32;
    wire token_11_32;
    wire dep_chan_vld_12_32;
    wire [35:0] dep_chan_data_12_32;
    wire token_12_32;
    wire dep_chan_vld_13_32;
    wire [35:0] dep_chan_data_13_32;
    wire token_13_32;
    wire dep_chan_vld_15_32;
    wire [35:0] dep_chan_data_15_32;
    wire token_15_32;
    wire dep_chan_vld_18_32;
    wire [35:0] dep_chan_data_18_32;
    wire token_18_32;
    wire dep_chan_vld_25_32;
    wire [35:0] dep_chan_data_25_32;
    wire token_25_32;
    wire dep_chan_vld_27_32;
    wire [35:0] dep_chan_data_27_32;
    wire token_27_32;
    wire dep_chan_vld_30_32;
    wire [35:0] dep_chan_data_30_32;
    wire token_30_32;
    wire dep_chan_vld_31_32;
    wire [35:0] dep_chan_data_31_32;
    wire token_31_32;
    wire dep_chan_vld_33_32;
    wire [35:0] dep_chan_data_33_32;
    wire token_33_32;
    wire [2:0] proc_33_data_FIFO_blk;
    wire [2:0] proc_33_data_PIPO_blk;
    wire [2:0] proc_33_start_FIFO_blk;
    wire [2:0] proc_33_TLF_FIFO_blk;
    wire [2:0] proc_33_input_sync_blk;
    wire [2:0] proc_33_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_33;
    reg [2:0] proc_dep_vld_vec_33_reg;
    wire [2:0] in_chan_dep_vld_vec_33;
    wire [107:0] in_chan_dep_data_vec_33;
    wire [2:0] token_in_vec_33;
    wire [2:0] out_chan_dep_vld_vec_33;
    wire [35:0] out_chan_dep_data_33;
    wire [2:0] token_out_vec_33;
    wire dl_detect_out_33;
    wire dep_chan_vld_0_33;
    wire [35:0] dep_chan_data_0_33;
    wire token_0_33;
    wire dep_chan_vld_32_33;
    wire [35:0] dep_chan_data_32_33;
    wire token_32_33;
    wire dep_chan_vld_35_33;
    wire [35:0] dep_chan_data_35_33;
    wire token_35_33;
    wire [3:0] proc_34_data_FIFO_blk;
    wire [3:0] proc_34_data_PIPO_blk;
    wire [3:0] proc_34_start_FIFO_blk;
    wire [3:0] proc_34_TLF_FIFO_blk;
    wire [3:0] proc_34_input_sync_blk;
    wire [3:0] proc_34_output_sync_blk;
    wire [3:0] proc_dep_vld_vec_34;
    reg [3:0] proc_dep_vld_vec_34_reg;
    wire [3:0] in_chan_dep_vld_vec_34;
    wire [143:0] in_chan_dep_data_vec_34;
    wire [3:0] token_in_vec_34;
    wire [3:0] out_chan_dep_vld_vec_34;
    wire [35:0] out_chan_dep_data_34;
    wire [3:0] token_out_vec_34;
    wire dl_detect_out_34;
    wire dep_chan_vld_8_34;
    wire [35:0] dep_chan_data_8_34;
    wire token_8_34;
    wire dep_chan_vld_11_34;
    wire [35:0] dep_chan_data_11_34;
    wire token_11_34;
    wire dep_chan_vld_28_34;
    wire [35:0] dep_chan_data_28_34;
    wire token_28_34;
    wire dep_chan_vld_35_34;
    wire [35:0] dep_chan_data_35_34;
    wire token_35_34;
    wire [3:0] proc_35_data_FIFO_blk;
    wire [3:0] proc_35_data_PIPO_blk;
    wire [3:0] proc_35_start_FIFO_blk;
    wire [3:0] proc_35_TLF_FIFO_blk;
    wire [3:0] proc_35_input_sync_blk;
    wire [3:0] proc_35_output_sync_blk;
    wire [3:0] proc_dep_vld_vec_35;
    reg [3:0] proc_dep_vld_vec_35_reg;
    wire [3:0] in_chan_dep_vld_vec_35;
    wire [143:0] in_chan_dep_data_vec_35;
    wire [3:0] token_in_vec_35;
    wire [3:0] out_chan_dep_vld_vec_35;
    wire [35:0] out_chan_dep_data_35;
    wire [3:0] token_out_vec_35;
    wire dl_detect_out_35;
    wire dep_chan_vld_8_35;
    wire [35:0] dep_chan_data_8_35;
    wire token_8_35;
    wire dep_chan_vld_11_35;
    wire [35:0] dep_chan_data_11_35;
    wire token_11_35;
    wire dep_chan_vld_33_35;
    wire [35:0] dep_chan_data_33_35;
    wire token_33_35;
    wire dep_chan_vld_34_35;
    wire [35:0] dep_chan_data_34_35;
    wire token_34_35;
    wire [35:0] dl_in_vec;
    wire dl_detect_out;
    wire token_clear;
    reg [35:0] origin;

    reg ap_done_reg_0;// for module grp_top_pipeline_fu_600.top_stat_ae_i_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_0 <= 'b0;
        end
        else begin
            ap_done_reg_0 <= grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_done & ~grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_continue;
        end
    end

    reg ap_done_reg_1;// for module grp_top_pipeline_fu_600.top_stat_awb_i_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_1 <= 'b0;
        end
        else begin
            ap_done_reg_1 <= grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_done & ~grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_continue;
        end
    end

    reg ap_done_reg_2;// for module grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_2 <= 'b0;
        end
        else begin
            ap_done_reg_2 <= grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_U0.ap_done & ~grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_U0.ap_continue;
        end
    end

    reg ap_done_reg_3;// for module grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_7_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_3 <= 'b0;
        end
        else begin
            ap_done_reg_3 <= grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_7_U0.ap_done & ~grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_7_U0.ap_continue;
        end
    end

reg [15:0] trans_in_cnt_0;// for process grp_top_pipeline_fu_600.entry_proc_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_0 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.entry_proc_U0.start_write == 1'b1) begin
        trans_in_cnt_0 <= trans_in_cnt_0 + 16'h1;
    end
    else begin
        trans_in_cnt_0 <= trans_in_cnt_0;
    end
end

reg [15:0] trans_out_cnt_0;// for process grp_top_pipeline_fu_600.entry_proc_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_0 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.entry_proc_U0.ap_done == 1'b1 && grp_top_pipeline_fu_600.entry_proc_U0.ap_continue == 1'b1) begin
        trans_out_cnt_0 <= trans_out_cnt_0 + 16'h1;
    end
    else begin
        trans_out_cnt_0 <= trans_out_cnt_0;
    end
end

reg [15:0] trans_in_cnt_1;// for process grp_top_pipeline_fu_600.top_lsc_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_1 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.top_lsc_i_U0.start_write == 1'b1) begin
        trans_in_cnt_1 <= trans_in_cnt_1 + 16'h1;
    end
    else begin
        trans_in_cnt_1 <= trans_in_cnt_1;
    end
end

reg [15:0] trans_out_cnt_1;// for process grp_top_pipeline_fu_600.top_lsc_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_1 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.top_lsc_i_U0.ap_done == 1'b1 && grp_top_pipeline_fu_600.top_lsc_i_U0.ap_continue == 1'b1) begin
        trans_out_cnt_1 <= trans_out_cnt_1 + 16'h1;
    end
    else begin
        trans_out_cnt_1 <= trans_out_cnt_1;
    end
end

reg [15:0] trans_in_cnt_2;// for process grp_top_pipeline_fu_600.top_demosaic_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_2 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.top_demosaic_i_U0.start_write == 1'b1) begin
        trans_in_cnt_2 <= trans_in_cnt_2 + 16'h1;
    end
    else begin
        trans_in_cnt_2 <= trans_in_cnt_2;
    end
end

reg [15:0] trans_out_cnt_2;// for process grp_top_pipeline_fu_600.top_demosaic_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_2 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.top_demosaic_i_U0.ap_done == 1'b1 && grp_top_pipeline_fu_600.top_demosaic_i_U0.ap_continue == 1'b1) begin
        trans_out_cnt_2 <= trans_out_cnt_2 + 16'h1;
    end
    else begin
        trans_out_cnt_2 <= trans_out_cnt_2;
    end
end

reg [15:0] trans_in_cnt_3;// for process grp_top_pipeline_fu_600.top_ccm_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_3 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.top_ccm_i_U0.start_write == 1'b1) begin
        trans_in_cnt_3 <= trans_in_cnt_3 + 16'h1;
    end
    else begin
        trans_in_cnt_3 <= trans_in_cnt_3;
    end
end

reg [15:0] trans_out_cnt_3;// for process grp_top_pipeline_fu_600.top_ccm_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_3 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.top_ccm_i_U0.ap_done == 1'b1 && grp_top_pipeline_fu_600.top_ccm_i_U0.ap_continue == 1'b1) begin
        trans_out_cnt_3 <= trans_out_cnt_3 + 16'h1;
    end
    else begin
        trans_out_cnt_3 <= trans_out_cnt_3;
    end
end

reg [15:0] trans_in_cnt_4;// for process grp_top_pipeline_fu_600.top_gamma_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_4 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.top_gamma_i_U0.start_write == 1'b1) begin
        trans_in_cnt_4 <= trans_in_cnt_4 + 16'h1;
    end
    else begin
        trans_in_cnt_4 <= trans_in_cnt_4;
    end
end

reg [15:0] trans_out_cnt_4;// for process grp_top_pipeline_fu_600.top_gamma_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_4 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.top_gamma_i_U0.ap_done == 1'b1 && grp_top_pipeline_fu_600.top_gamma_i_U0.ap_continue == 1'b1) begin
        trans_out_cnt_4 <= trans_out_cnt_4 + 16'h1;
    end
    else begin
        trans_out_cnt_4 <= trans_out_cnt_4;
    end
end

reg [15:0] trans_in_cnt_5;// for process grp_top_pipeline_fu_600.top_csc_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_5 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.top_csc_i_U0.start_write == 1'b1) begin
        trans_in_cnt_5 <= trans_in_cnt_5 + 16'h1;
    end
    else begin
        trans_in_cnt_5 <= trans_in_cnt_5;
    end
end

reg [15:0] trans_out_cnt_5;// for process grp_top_pipeline_fu_600.top_csc_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_5 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.top_csc_i_U0.ap_done == 1'b1 && grp_top_pipeline_fu_600.top_csc_i_U0.ap_continue == 1'b1) begin
        trans_out_cnt_5 <= trans_out_cnt_5 + 16'h1;
    end
    else begin
        trans_out_cnt_5 <= trans_out_cnt_5;
    end
end

reg [15:0] trans_in_cnt_6;// for process grp_top_pipeline_fu_600.top_ynr_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_6 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.top_ynr_i_U0.start_write == 1'b1) begin
        trans_in_cnt_6 <= trans_in_cnt_6 + 16'h1;
    end
    else begin
        trans_in_cnt_6 <= trans_in_cnt_6;
    end
end

reg [15:0] trans_out_cnt_6;// for process grp_top_pipeline_fu_600.top_ynr_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_6 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.top_ynr_i_U0.ap_done == 1'b1 && grp_top_pipeline_fu_600.top_ynr_i_U0.ap_continue == 1'b1) begin
        trans_out_cnt_6 <= trans_out_cnt_6 + 16'h1;
    end
    else begin
        trans_out_cnt_6 <= trans_out_cnt_6;
    end
end

reg [15:0] trans_in_cnt_7;// for process grp_top_pipeline_fu_600.top_ee_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_7 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.top_ee_i_U0.start_write == 1'b1) begin
        trans_in_cnt_7 <= trans_in_cnt_7 + 16'h1;
    end
    else begin
        trans_in_cnt_7 <= trans_in_cnt_7;
    end
end

reg [15:0] trans_out_cnt_7;// for process grp_top_pipeline_fu_600.top_ee_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_7 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.top_ee_i_U0.ap_done == 1'b1 && grp_top_pipeline_fu_600.top_ee_i_U0.ap_continue == 1'b1) begin
        trans_out_cnt_7 <= trans_out_cnt_7 + 16'h1;
    end
    else begin
        trans_out_cnt_7 <= trans_out_cnt_7;
    end
end

reg [15:0] trans_in_cnt_8;// for process grp_top_pipeline_fu_600.top_yuv444to422_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_8 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.top_yuv444to422_i_U0.start_write == 1'b1) begin
        trans_in_cnt_8 <= trans_in_cnt_8 + 16'h1;
    end
    else begin
        trans_in_cnt_8 <= trans_in_cnt_8;
    end
end

reg [15:0] trans_out_cnt_8;// for process grp_top_pipeline_fu_600.top_yuv444to422_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_8 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.top_yuv444to422_i_U0.ap_done == 1'b1 && grp_top_pipeline_fu_600.top_yuv444to422_i_U0.ap_continue == 1'b1) begin
        trans_out_cnt_8 <= trans_out_cnt_8 + 16'h1;
    end
    else begin
        trans_out_cnt_8 <= trans_out_cnt_8;
    end
end

reg [15:0] trans_in_cnt_9;// for process grp_top_pipeline_fu_600.top_yuv444to422_i_6_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_9 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.top_yuv444to422_i_6_U0.start_write == 1'b1) begin
        trans_in_cnt_9 <= trans_in_cnt_9 + 16'h1;
    end
    else begin
        trans_in_cnt_9 <= trans_in_cnt_9;
    end
end

reg [15:0] trans_out_cnt_9;// for process grp_top_pipeline_fu_600.top_yuv444to422_i_6_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_9 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_600.top_yuv444to422_i_6_U0.ap_done == 1'b1 && grp_top_pipeline_fu_600.top_yuv444to422_i_6_U0.ap_continue == 1'b1) begin
        trans_out_cnt_9 <= trans_out_cnt_9 + 16'h1;
    end
    else begin
        trans_out_cnt_9 <= trans_out_cnt_9;
    end
end

    // Process: grp_top_pipeline_fu_600.entry_proc_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 0, 25, 25) cisp_lite_hls_deadlock_detect_unit_0 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_0),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_0),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_0),
        .token_in_vec(token_in_vec_0),
        .dl_detect_in(dl_detect_out),
        .origin(origin[0]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_0),
        .out_chan_dep_data(out_chan_dep_data_0),
        .token_out_vec(token_out_vec_0),
        .dl_detect_out(dl_in_vec[0]));

    assign proc_0_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.entry_proc_U0.bayer_c79_blk_n) | (~grp_top_pipeline_fu_600.entry_proc_U0.enable_c113_blk_n) | (~grp_top_pipeline_fu_600.entry_proc_U0.dpc_threshold_c_blk_n);
    assign proc_0_data_PIPO_blk[0] = 1'b0;
    assign proc_0_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_dpc_i_U0_U.if_full_n & grp_top_pipeline_fu_600.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_600.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_600.start_for_top_dpc_i_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[0] = 1'b0;
    assign proc_0_input_sync_blk[0] = 1'b0;
    assign proc_0_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_0[0] = dl_detect_out ? proc_dep_vld_vec_0_reg[0] : (proc_0_data_FIFO_blk[0] | proc_0_data_PIPO_blk[0] | proc_0_start_FIFO_blk[0] | proc_0_TLF_FIFO_blk[0] | proc_0_input_sync_blk[0] | proc_0_output_sync_blk[0]);
    assign proc_0_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.entry_proc_U0.dgain_gain_c_blk_n);
    assign proc_0_data_PIPO_blk[1] = 1'b0;
    assign proc_0_start_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_dgain_i_U0_U.if_full_n & grp_top_pipeline_fu_600.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_600.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_600.start_for_top_dgain_i_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[1] = 1'b0;
    assign proc_0_input_sync_blk[1] = 1'b0;
    assign proc_0_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_0[1] = dl_detect_out ? proc_dep_vld_vec_0_reg[1] : (proc_0_data_FIFO_blk[1] | proc_0_data_PIPO_blk[1] | proc_0_start_FIFO_blk[1] | proc_0_TLF_FIFO_blk[1] | proc_0_input_sync_blk[1] | proc_0_output_sync_blk[1]);
    assign proc_0_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.entry_proc_U0.ynr_cnr_level_c_blk_n);
    assign proc_0_data_PIPO_blk[2] = 1'b0;
    assign proc_0_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_cnr_i_1_U0_U.if_full_n & grp_top_pipeline_fu_600.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_600.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_600.start_for_top_cnr_i_1_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[2] = 1'b0;
    assign proc_0_input_sync_blk[2] = 1'b0;
    assign proc_0_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_0[2] = dl_detect_out ? proc_dep_vld_vec_0_reg[2] : (proc_0_data_FIFO_blk[2] | proc_0_data_PIPO_blk[2] | proc_0_start_FIFO_blk[2] | proc_0_TLF_FIFO_blk[2] | proc_0_input_sync_blk[2] | proc_0_output_sync_blk[2]);
    assign proc_0_data_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_600.entry_proc_U0.ynr_cnr_level_c114_blk_n);
    assign proc_0_data_PIPO_blk[3] = 1'b0;
    assign proc_0_start_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_cnr_i_U0_U.if_full_n & grp_top_pipeline_fu_600.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_600.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_600.start_for_top_cnr_i_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[3] = 1'b0;
    assign proc_0_input_sync_blk[3] = 1'b0;
    assign proc_0_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_0[3] = dl_detect_out ? proc_dep_vld_vec_0_reg[3] : (proc_0_data_FIFO_blk[3] | proc_0_data_PIPO_blk[3] | proc_0_start_FIFO_blk[3] | proc_0_TLF_FIFO_blk[3] | proc_0_input_sync_blk[3] | proc_0_output_sync_blk[3]);
    assign proc_0_data_FIFO_blk[4] = 1'b0 | (~grp_top_pipeline_fu_600.entry_proc_U0.ee_strength_c_blk_n);
    assign proc_0_data_PIPO_blk[4] = 1'b0;
    assign proc_0_start_FIFO_blk[4] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_ee_i_U0_U.if_full_n & grp_top_pipeline_fu_600.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_600.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_600.start_for_top_ee_i_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[4] = 1'b0;
    assign proc_0_input_sync_blk[4] = 1'b0;
    assign proc_0_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_0[4] = dl_detect_out ? proc_dep_vld_vec_0_reg[4] : (proc_0_data_FIFO_blk[4] | proc_0_data_PIPO_blk[4] | proc_0_start_FIFO_blk[4] | proc_0_TLF_FIFO_blk[4] | proc_0_input_sync_blk[4] | proc_0_output_sync_blk[4]);
    assign proc_0_data_FIFO_blk[5] = 1'b0 | (~grp_top_pipeline_fu_600.entry_proc_U0.vip_enable_c116_blk_n);
    assign proc_0_data_PIPO_blk[5] = 1'b0;
    assign proc_0_start_FIFO_blk[5] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_yuv2rgb_i_U0_U.if_full_n & grp_top_pipeline_fu_600.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_600.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_600.start_for_top_yuv2rgb_i_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[5] = 1'b0;
    assign proc_0_input_sync_blk[5] = 1'b0;
    assign proc_0_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_0[5] = dl_detect_out ? proc_dep_vld_vec_0_reg[5] : (proc_0_data_FIFO_blk[5] | proc_0_data_PIPO_blk[5] | proc_0_start_FIFO_blk[5] | proc_0_TLF_FIFO_blk[5] | proc_0_input_sync_blk[5] | proc_0_output_sync_blk[5]);
    assign proc_0_data_FIFO_blk[6] = 1'b0 | (~grp_top_pipeline_fu_600.entry_proc_U0.crop_width_c_blk_n) | (~grp_top_pipeline_fu_600.entry_proc_U0.crop_height_c_blk_n) | (~grp_top_pipeline_fu_600.entry_proc_U0.dscale_h_c_blk_n) | (~grp_top_pipeline_fu_600.entry_proc_U0.dscale_v_c_blk_n);
    assign proc_0_data_PIPO_blk[6] = 1'b0;
    assign proc_0_start_FIFO_blk[6] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_dscale_i_U0_U.if_full_n & grp_top_pipeline_fu_600.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_600.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_600.start_for_top_dscale_i_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[6] = 1'b0;
    assign proc_0_input_sync_blk[6] = 1'b0;
    assign proc_0_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_0[6] = dl_detect_out ? proc_dep_vld_vec_0_reg[6] : (proc_0_data_FIFO_blk[6] | proc_0_data_PIPO_blk[6] | proc_0_start_FIFO_blk[6] | proc_0_TLF_FIFO_blk[6] | proc_0_input_sync_blk[6] | proc_0_output_sync_blk[6]);
    assign proc_0_data_FIFO_blk[7] = 1'b0 | (~grp_top_pipeline_fu_600.entry_proc_U0.yuv444to422_mode_c_blk_n);
    assign proc_0_data_PIPO_blk[7] = 1'b0;
    assign proc_0_start_FIFO_blk[7] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_yuv444to422_i_U0_U.if_full_n & grp_top_pipeline_fu_600.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_600.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_600.start_for_top_yuv444to422_i_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[7] = 1'b0;
    assign proc_0_input_sync_blk[7] = 1'b0;
    assign proc_0_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_0[7] = dl_detect_out ? proc_dep_vld_vec_0_reg[7] : (proc_0_data_FIFO_blk[7] | proc_0_data_PIPO_blk[7] | proc_0_start_FIFO_blk[7] | proc_0_TLF_FIFO_blk[7] | proc_0_input_sync_blk[7] | proc_0_output_sync_blk[7]);
    assign proc_0_data_FIFO_blk[8] = 1'b0 | (~grp_top_pipeline_fu_600.entry_proc_U0.vip_enable_1_c120_blk_n);
    assign proc_0_data_PIPO_blk[8] = 1'b0;
    assign proc_0_start_FIFO_blk[8] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_yuv2rgb_i_2_U0_U.if_full_n & grp_top_pipeline_fu_600.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_600.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_600.start_for_top_yuv2rgb_i_2_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[8] = 1'b0;
    assign proc_0_input_sync_blk[8] = 1'b0;
    assign proc_0_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_0[8] = dl_detect_out ? proc_dep_vld_vec_0_reg[8] : (proc_0_data_FIFO_blk[8] | proc_0_data_PIPO_blk[8] | proc_0_start_FIFO_blk[8] | proc_0_TLF_FIFO_blk[8] | proc_0_input_sync_blk[8] | proc_0_output_sync_blk[8]);
    assign proc_0_data_FIFO_blk[9] = 1'b0 | (~grp_top_pipeline_fu_600.entry_proc_U0.crop_width_1_c_blk_n) | (~grp_top_pipeline_fu_600.entry_proc_U0.crop_height_1_c_blk_n) | (~grp_top_pipeline_fu_600.entry_proc_U0.dscale_h_1_c_blk_n) | (~grp_top_pipeline_fu_600.entry_proc_U0.dscale_v_1_c_blk_n);
    assign proc_0_data_PIPO_blk[9] = 1'b0;
    assign proc_0_start_FIFO_blk[9] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_dscale_i_4_U0_U.if_full_n & grp_top_pipeline_fu_600.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_600.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_600.start_for_top_dscale_i_4_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[9] = 1'b0;
    assign proc_0_input_sync_blk[9] = 1'b0;
    assign proc_0_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_0[9] = dl_detect_out ? proc_dep_vld_vec_0_reg[9] : (proc_0_data_FIFO_blk[9] | proc_0_data_PIPO_blk[9] | proc_0_start_FIFO_blk[9] | proc_0_TLF_FIFO_blk[9] | proc_0_input_sync_blk[9] | proc_0_output_sync_blk[9]);
    assign proc_0_data_FIFO_blk[10] = 1'b0 | (~grp_top_pipeline_fu_600.entry_proc_U0.yuv444to422_mode_1_c_blk_n);
    assign proc_0_data_PIPO_blk[10] = 1'b0;
    assign proc_0_start_FIFO_blk[10] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_yuv444to422_i_6_U0_U.if_full_n & grp_top_pipeline_fu_600.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_600.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_600.start_for_top_yuv444to422_i_6_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[10] = 1'b0;
    assign proc_0_input_sync_blk[10] = 1'b0;
    assign proc_0_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_0[10] = dl_detect_out ? proc_dep_vld_vec_0_reg[10] : (proc_0_data_FIFO_blk[10] | proc_0_data_PIPO_blk[10] | proc_0_start_FIFO_blk[10] | proc_0_TLF_FIFO_blk[10] | proc_0_input_sync_blk[10] | proc_0_output_sync_blk[10]);
    assign proc_0_data_FIFO_blk[11] = 1'b0;
    assign proc_0_data_PIPO_blk[11] = 1'b0;
    assign proc_0_start_FIFO_blk[11] = 1'b0;
    assign proc_0_TLF_FIFO_blk[11] = 1'b0;
    assign proc_0_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_600.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_0_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_0[11] = dl_detect_out ? proc_dep_vld_vec_0_reg[11] : (proc_0_data_FIFO_blk[11] | proc_0_data_PIPO_blk[11] | proc_0_start_FIFO_blk[11] | proc_0_TLF_FIFO_blk[11] | proc_0_input_sync_blk[11] | proc_0_output_sync_blk[11]);
    assign proc_0_data_FIFO_blk[12] = 1'b0;
    assign proc_0_data_PIPO_blk[12] = 1'b0;
    assign proc_0_start_FIFO_blk[12] = 1'b0;
    assign proc_0_TLF_FIFO_blk[12] = 1'b0;
    assign proc_0_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_600.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_0_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_0[12] = dl_detect_out ? proc_dep_vld_vec_0_reg[12] : (proc_0_data_FIFO_blk[12] | proc_0_data_PIPO_blk[12] | proc_0_start_FIFO_blk[12] | proc_0_TLF_FIFO_blk[12] | proc_0_input_sync_blk[12] | proc_0_output_sync_blk[12]);
    assign proc_0_data_FIFO_blk[13] = 1'b0;
    assign proc_0_data_PIPO_blk[13] = 1'b0;
    assign proc_0_start_FIFO_blk[13] = 1'b0;
    assign proc_0_TLF_FIFO_blk[13] = 1'b0;
    assign proc_0_input_sync_blk[13] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_600.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_0_output_sync_blk[13] = 1'b0;
    assign proc_dep_vld_vec_0[13] = dl_detect_out ? proc_dep_vld_vec_0_reg[13] : (proc_0_data_FIFO_blk[13] | proc_0_data_PIPO_blk[13] | proc_0_start_FIFO_blk[13] | proc_0_TLF_FIFO_blk[13] | proc_0_input_sync_blk[13] | proc_0_output_sync_blk[13]);
    assign proc_0_data_FIFO_blk[14] = 1'b0;
    assign proc_0_data_PIPO_blk[14] = 1'b0;
    assign proc_0_start_FIFO_blk[14] = 1'b0;
    assign proc_0_TLF_FIFO_blk[14] = 1'b0;
    assign proc_0_input_sync_blk[14] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_600.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready);
    assign proc_0_output_sync_blk[14] = 1'b0;
    assign proc_dep_vld_vec_0[14] = dl_detect_out ? proc_dep_vld_vec_0_reg[14] : (proc_0_data_FIFO_blk[14] | proc_0_data_PIPO_blk[14] | proc_0_start_FIFO_blk[14] | proc_0_TLF_FIFO_blk[14] | proc_0_input_sync_blk[14] | proc_0_output_sync_blk[14]);
    assign proc_0_data_FIFO_blk[15] = 1'b0;
    assign proc_0_data_PIPO_blk[15] = 1'b0;
    assign proc_0_start_FIFO_blk[15] = 1'b0;
    assign proc_0_TLF_FIFO_blk[15] = 1'b0;
    assign proc_0_input_sync_blk[15] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_600.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_0_output_sync_blk[15] = 1'b0;
    assign proc_dep_vld_vec_0[15] = dl_detect_out ? proc_dep_vld_vec_0_reg[15] : (proc_0_data_FIFO_blk[15] | proc_0_data_PIPO_blk[15] | proc_0_start_FIFO_blk[15] | proc_0_TLF_FIFO_blk[15] | proc_0_input_sync_blk[15] | proc_0_output_sync_blk[15]);
    assign proc_0_data_FIFO_blk[16] = 1'b0;
    assign proc_0_data_PIPO_blk[16] = 1'b0;
    assign proc_0_start_FIFO_blk[16] = 1'b0;
    assign proc_0_TLF_FIFO_blk[16] = 1'b0;
    assign proc_0_input_sync_blk[16] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_600.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_0_output_sync_blk[16] = 1'b0;
    assign proc_dep_vld_vec_0[16] = dl_detect_out ? proc_dep_vld_vec_0_reg[16] : (proc_0_data_FIFO_blk[16] | proc_0_data_PIPO_blk[16] | proc_0_start_FIFO_blk[16] | proc_0_TLF_FIFO_blk[16] | proc_0_input_sync_blk[16] | proc_0_output_sync_blk[16]);
    assign proc_0_data_FIFO_blk[17] = 1'b0;
    assign proc_0_data_PIPO_blk[17] = 1'b0;
    assign proc_0_start_FIFO_blk[17] = 1'b0;
    assign proc_0_TLF_FIFO_blk[17] = 1'b0;
    assign proc_0_input_sync_blk[17] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_600.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_0_output_sync_blk[17] = 1'b0;
    assign proc_dep_vld_vec_0[17] = dl_detect_out ? proc_dep_vld_vec_0_reg[17] : (proc_0_data_FIFO_blk[17] | proc_0_data_PIPO_blk[17] | proc_0_start_FIFO_blk[17] | proc_0_TLF_FIFO_blk[17] | proc_0_input_sync_blk[17] | proc_0_output_sync_blk[17]);
    assign proc_0_data_FIFO_blk[18] = 1'b0;
    assign proc_0_data_PIPO_blk[18] = 1'b0;
    assign proc_0_start_FIFO_blk[18] = 1'b0;
    assign proc_0_TLF_FIFO_blk[18] = 1'b0;
    assign proc_0_input_sync_blk[18] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_600.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_0_output_sync_blk[18] = 1'b0;
    assign proc_dep_vld_vec_0[18] = dl_detect_out ? proc_dep_vld_vec_0_reg[18] : (proc_0_data_FIFO_blk[18] | proc_0_data_PIPO_blk[18] | proc_0_start_FIFO_blk[18] | proc_0_TLF_FIFO_blk[18] | proc_0_input_sync_blk[18] | proc_0_output_sync_blk[18]);
    assign proc_0_data_FIFO_blk[19] = 1'b0;
    assign proc_0_data_PIPO_blk[19] = 1'b0;
    assign proc_0_start_FIFO_blk[19] = 1'b0;
    assign proc_0_TLF_FIFO_blk[19] = 1'b0;
    assign proc_0_input_sync_blk[19] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_600.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_0_output_sync_blk[19] = 1'b0;
    assign proc_dep_vld_vec_0[19] = dl_detect_out ? proc_dep_vld_vec_0_reg[19] : (proc_0_data_FIFO_blk[19] | proc_0_data_PIPO_blk[19] | proc_0_start_FIFO_blk[19] | proc_0_TLF_FIFO_blk[19] | proc_0_input_sync_blk[19] | proc_0_output_sync_blk[19]);
    assign proc_0_data_FIFO_blk[20] = 1'b0;
    assign proc_0_data_PIPO_blk[20] = 1'b0;
    assign proc_0_start_FIFO_blk[20] = 1'b0;
    assign proc_0_TLF_FIFO_blk[20] = 1'b0;
    assign proc_0_input_sync_blk[20] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_600.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_0_output_sync_blk[20] = 1'b0;
    assign proc_dep_vld_vec_0[20] = dl_detect_out ? proc_dep_vld_vec_0_reg[20] : (proc_0_data_FIFO_blk[20] | proc_0_data_PIPO_blk[20] | proc_0_start_FIFO_blk[20] | proc_0_TLF_FIFO_blk[20] | proc_0_input_sync_blk[20] | proc_0_output_sync_blk[20]);
    assign proc_0_data_FIFO_blk[21] = 1'b0;
    assign proc_0_data_PIPO_blk[21] = 1'b0;
    assign proc_0_start_FIFO_blk[21] = 1'b0;
    assign proc_0_TLF_FIFO_blk[21] = 1'b0;
    assign proc_0_input_sync_blk[21] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_600.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_0_output_sync_blk[21] = 1'b0;
    assign proc_dep_vld_vec_0[21] = dl_detect_out ? proc_dep_vld_vec_0_reg[21] : (proc_0_data_FIFO_blk[21] | proc_0_data_PIPO_blk[21] | proc_0_start_FIFO_blk[21] | proc_0_TLF_FIFO_blk[21] | proc_0_input_sync_blk[21] | proc_0_output_sync_blk[21]);
    assign proc_0_data_FIFO_blk[22] = 1'b0;
    assign proc_0_data_PIPO_blk[22] = 1'b0;
    assign proc_0_start_FIFO_blk[22] = 1'b0;
    assign proc_0_TLF_FIFO_blk[22] = 1'b0;
    assign proc_0_input_sync_blk[22] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_600.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready);
    assign proc_0_output_sync_blk[22] = 1'b0;
    assign proc_dep_vld_vec_0[22] = dl_detect_out ? proc_dep_vld_vec_0_reg[22] : (proc_0_data_FIFO_blk[22] | proc_0_data_PIPO_blk[22] | proc_0_start_FIFO_blk[22] | proc_0_TLF_FIFO_blk[22] | proc_0_input_sync_blk[22] | proc_0_output_sync_blk[22]);
    assign proc_0_data_FIFO_blk[23] = 1'b0;
    assign proc_0_data_PIPO_blk[23] = 1'b0;
    assign proc_0_start_FIFO_blk[23] = 1'b0;
    assign proc_0_TLF_FIFO_blk[23] = 1'b0;
    assign proc_0_input_sync_blk[23] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_600.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_0_output_sync_blk[23] = 1'b0;
    assign proc_dep_vld_vec_0[23] = dl_detect_out ? proc_dep_vld_vec_0_reg[23] : (proc_0_data_FIFO_blk[23] | proc_0_data_PIPO_blk[23] | proc_0_start_FIFO_blk[23] | proc_0_TLF_FIFO_blk[23] | proc_0_input_sync_blk[23] | proc_0_output_sync_blk[23]);
    assign proc_0_data_FIFO_blk[24] = 1'b0;
    assign proc_0_data_PIPO_blk[24] = 1'b0;
    assign proc_0_start_FIFO_blk[24] = 1'b0;
    assign proc_0_TLF_FIFO_blk[24] = 1'b0;
    assign proc_0_input_sync_blk[24] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_600.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready);
    assign proc_0_output_sync_blk[24] = 1'b0;
    assign proc_dep_vld_vec_0[24] = dl_detect_out ? proc_dep_vld_vec_0_reg[24] : (proc_0_data_FIFO_blk[24] | proc_0_data_PIPO_blk[24] | proc_0_start_FIFO_blk[24] | proc_0_TLF_FIFO_blk[24] | proc_0_input_sync_blk[24] | proc_0_output_sync_blk[24]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_0_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_0_reg <= proc_dep_vld_vec_0;
        end
    end
    assign in_chan_dep_vld_vec_0[0] = dep_chan_vld_1_0;
    assign in_chan_dep_data_vec_0[35 : 0] = dep_chan_data_1_0;
    assign token_in_vec_0[0] = token_1_0;
    assign in_chan_dep_vld_vec_0[1] = dep_chan_vld_2_0;
    assign in_chan_dep_data_vec_0[71 : 36] = dep_chan_data_2_0;
    assign token_in_vec_0[1] = token_2_0;
    assign in_chan_dep_vld_vec_0[2] = dep_chan_vld_3_0;
    assign in_chan_dep_data_vec_0[107 : 72] = dep_chan_data_3_0;
    assign token_in_vec_0[2] = token_3_0;
    assign in_chan_dep_vld_vec_0[3] = dep_chan_vld_4_0;
    assign in_chan_dep_data_vec_0[143 : 108] = dep_chan_data_4_0;
    assign token_in_vec_0[3] = token_4_0;
    assign in_chan_dep_vld_vec_0[4] = dep_chan_vld_5_0;
    assign in_chan_dep_data_vec_0[179 : 144] = dep_chan_data_5_0;
    assign token_in_vec_0[4] = token_5_0;
    assign in_chan_dep_vld_vec_0[5] = dep_chan_vld_6_0;
    assign in_chan_dep_data_vec_0[215 : 180] = dep_chan_data_6_0;
    assign token_in_vec_0[5] = token_6_0;
    assign in_chan_dep_vld_vec_0[6] = dep_chan_vld_8_0;
    assign in_chan_dep_data_vec_0[251 : 216] = dep_chan_data_8_0;
    assign token_in_vec_0[6] = token_8_0;
    assign in_chan_dep_vld_vec_0[7] = dep_chan_vld_11_0;
    assign in_chan_dep_data_vec_0[287 : 252] = dep_chan_data_11_0;
    assign token_in_vec_0[7] = token_11_0;
    assign in_chan_dep_vld_vec_0[8] = dep_chan_vld_12_0;
    assign in_chan_dep_data_vec_0[323 : 288] = dep_chan_data_12_0;
    assign token_in_vec_0[8] = token_12_0;
    assign in_chan_dep_vld_vec_0[9] = dep_chan_vld_13_0;
    assign in_chan_dep_data_vec_0[359 : 324] = dep_chan_data_13_0;
    assign token_in_vec_0[9] = token_13_0;
    assign in_chan_dep_vld_vec_0[10] = dep_chan_vld_15_0;
    assign in_chan_dep_data_vec_0[395 : 360] = dep_chan_data_15_0;
    assign token_in_vec_0[10] = token_15_0;
    assign in_chan_dep_vld_vec_0[11] = dep_chan_vld_18_0;
    assign in_chan_dep_data_vec_0[431 : 396] = dep_chan_data_18_0;
    assign token_in_vec_0[11] = token_18_0;
    assign in_chan_dep_vld_vec_0[12] = dep_chan_vld_19_0;
    assign in_chan_dep_data_vec_0[467 : 432] = dep_chan_data_19_0;
    assign token_in_vec_0[12] = token_19_0;
    assign in_chan_dep_vld_vec_0[13] = dep_chan_vld_20_0;
    assign in_chan_dep_data_vec_0[503 : 468] = dep_chan_data_20_0;
    assign token_in_vec_0[13] = token_20_0;
    assign in_chan_dep_vld_vec_0[14] = dep_chan_vld_22_0;
    assign in_chan_dep_data_vec_0[539 : 504] = dep_chan_data_22_0;
    assign token_in_vec_0[14] = token_22_0;
    assign in_chan_dep_vld_vec_0[15] = dep_chan_vld_24_0;
    assign in_chan_dep_data_vec_0[575 : 540] = dep_chan_data_24_0;
    assign token_in_vec_0[15] = token_24_0;
    assign in_chan_dep_vld_vec_0[16] = dep_chan_vld_25_0;
    assign in_chan_dep_data_vec_0[611 : 576] = dep_chan_data_25_0;
    assign token_in_vec_0[16] = token_25_0;
    assign in_chan_dep_vld_vec_0[17] = dep_chan_vld_26_0;
    assign in_chan_dep_data_vec_0[647 : 612] = dep_chan_data_26_0;
    assign token_in_vec_0[17] = token_26_0;
    assign in_chan_dep_vld_vec_0[18] = dep_chan_vld_27_0;
    assign in_chan_dep_data_vec_0[683 : 648] = dep_chan_data_27_0;
    assign token_in_vec_0[18] = token_27_0;
    assign in_chan_dep_vld_vec_0[19] = dep_chan_vld_28_0;
    assign in_chan_dep_data_vec_0[719 : 684] = dep_chan_data_28_0;
    assign token_in_vec_0[19] = token_28_0;
    assign in_chan_dep_vld_vec_0[20] = dep_chan_vld_29_0;
    assign in_chan_dep_data_vec_0[755 : 720] = dep_chan_data_29_0;
    assign token_in_vec_0[20] = token_29_0;
    assign in_chan_dep_vld_vec_0[21] = dep_chan_vld_30_0;
    assign in_chan_dep_data_vec_0[791 : 756] = dep_chan_data_30_0;
    assign token_in_vec_0[21] = token_30_0;
    assign in_chan_dep_vld_vec_0[22] = dep_chan_vld_31_0;
    assign in_chan_dep_data_vec_0[827 : 792] = dep_chan_data_31_0;
    assign token_in_vec_0[22] = token_31_0;
    assign in_chan_dep_vld_vec_0[23] = dep_chan_vld_32_0;
    assign in_chan_dep_data_vec_0[863 : 828] = dep_chan_data_32_0;
    assign token_in_vec_0[23] = token_32_0;
    assign in_chan_dep_vld_vec_0[24] = dep_chan_vld_33_0;
    assign in_chan_dep_data_vec_0[899 : 864] = dep_chan_data_33_0;
    assign token_in_vec_0[24] = token_33_0;
    assign dep_chan_vld_0_2 = out_chan_dep_vld_vec_0[0];
    assign dep_chan_data_0_2 = out_chan_dep_data_0;
    assign token_0_2 = token_out_vec_0[0];
    assign dep_chan_vld_0_5 = out_chan_dep_vld_vec_0[1];
    assign dep_chan_data_0_5 = out_chan_dep_data_0;
    assign token_0_5 = token_out_vec_0[1];
    assign dep_chan_vld_0_20 = out_chan_dep_vld_vec_0[2];
    assign dep_chan_data_0_20 = out_chan_dep_data_0;
    assign token_0_20 = token_out_vec_0[2];
    assign dep_chan_vld_0_19 = out_chan_dep_vld_vec_0[3];
    assign dep_chan_data_0_19 = out_chan_dep_data_0;
    assign token_0_19 = token_out_vec_0[3];
    assign dep_chan_vld_0_22 = out_chan_dep_vld_vec_0[4];
    assign dep_chan_data_0_22 = out_chan_dep_data_0;
    assign token_0_22 = token_out_vec_0[4];
    assign dep_chan_vld_0_24 = out_chan_dep_vld_vec_0[5];
    assign dep_chan_data_0_24 = out_chan_dep_data_0;
    assign token_0_24 = token_out_vec_0[5];
    assign dep_chan_vld_0_26 = out_chan_dep_vld_vec_0[6];
    assign dep_chan_data_0_26 = out_chan_dep_data_0;
    assign token_0_26 = token_out_vec_0[6];
    assign dep_chan_vld_0_28 = out_chan_dep_vld_vec_0[7];
    assign dep_chan_data_0_28 = out_chan_dep_data_0;
    assign token_0_28 = token_out_vec_0[7];
    assign dep_chan_vld_0_29 = out_chan_dep_vld_vec_0[8];
    assign dep_chan_data_0_29 = out_chan_dep_data_0;
    assign token_0_29 = token_out_vec_0[8];
    assign dep_chan_vld_0_31 = out_chan_dep_vld_vec_0[9];
    assign dep_chan_data_0_31 = out_chan_dep_data_0;
    assign token_0_31 = token_out_vec_0[9];
    assign dep_chan_vld_0_33 = out_chan_dep_vld_vec_0[10];
    assign dep_chan_data_0_33 = out_chan_dep_data_0;
    assign token_0_33 = token_out_vec_0[10];
    assign dep_chan_vld_0_1 = out_chan_dep_vld_vec_0[11];
    assign dep_chan_data_0_1 = out_chan_dep_data_0;
    assign token_0_1 = token_out_vec_0[11];
    assign dep_chan_vld_0_3 = out_chan_dep_vld_vec_0[12];
    assign dep_chan_data_0_3 = out_chan_dep_data_0;
    assign token_0_3 = token_out_vec_0[12];
    assign dep_chan_vld_0_4 = out_chan_dep_vld_vec_0[13];
    assign dep_chan_data_0_4 = out_chan_dep_data_0;
    assign token_0_4 = token_out_vec_0[13];
    assign dep_chan_vld_0_6 = out_chan_dep_vld_vec_0[14];
    assign dep_chan_data_0_6 = out_chan_dep_data_0;
    assign token_0_6 = token_out_vec_0[14];
    assign dep_chan_vld_0_8 = out_chan_dep_vld_vec_0[15];
    assign dep_chan_data_0_8 = out_chan_dep_data_0;
    assign token_0_8 = token_out_vec_0[15];
    assign dep_chan_vld_0_11 = out_chan_dep_vld_vec_0[16];
    assign dep_chan_data_0_11 = out_chan_dep_data_0;
    assign token_0_11 = token_out_vec_0[16];
    assign dep_chan_vld_0_12 = out_chan_dep_vld_vec_0[17];
    assign dep_chan_data_0_12 = out_chan_dep_data_0;
    assign token_0_12 = token_out_vec_0[17];
    assign dep_chan_vld_0_13 = out_chan_dep_vld_vec_0[18];
    assign dep_chan_data_0_13 = out_chan_dep_data_0;
    assign token_0_13 = token_out_vec_0[18];
    assign dep_chan_vld_0_15 = out_chan_dep_vld_vec_0[19];
    assign dep_chan_data_0_15 = out_chan_dep_data_0;
    assign token_0_15 = token_out_vec_0[19];
    assign dep_chan_vld_0_18 = out_chan_dep_vld_vec_0[20];
    assign dep_chan_data_0_18 = out_chan_dep_data_0;
    assign token_0_18 = token_out_vec_0[20];
    assign dep_chan_vld_0_25 = out_chan_dep_vld_vec_0[21];
    assign dep_chan_data_0_25 = out_chan_dep_data_0;
    assign token_0_25 = token_out_vec_0[21];
    assign dep_chan_vld_0_27 = out_chan_dep_vld_vec_0[22];
    assign dep_chan_data_0_27 = out_chan_dep_data_0;
    assign token_0_27 = token_out_vec_0[22];
    assign dep_chan_vld_0_30 = out_chan_dep_vld_vec_0[23];
    assign dep_chan_data_0_30 = out_chan_dep_data_0;
    assign token_0_30 = token_out_vec_0[23];
    assign dep_chan_vld_0_32 = out_chan_dep_vld_vec_0[24];
    assign dep_chan_data_0_32 = out_chan_dep_data_0;
    assign token_0_32 = token_out_vec_0[24];

    // Process: grp_top_pipeline_fu_600.top_axis_video_to_stream_12_1_4096_4096_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 1, 15, 15) cisp_lite_hls_deadlock_detect_unit_1 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_1),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_1),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_1),
        .token_in_vec(token_in_vec_1),
        .dl_detect_in(dl_detect_out),
        .origin(origin[1]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_1),
        .out_chan_dep_data(out_chan_dep_data_1),
        .token_out_vec(token_out_vec_1),
        .dl_detect_out(dl_in_vec[1]));

    assign proc_1_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_axis_video_to_stream_12_1_4096_4096_U0.grp_top_axis_video_to_stream_12_1_4096_4096_Pipeline_cols_loop_fu_112.strm_top_in31_blk_n) | (~grp_top_pipeline_fu_600.top_axis_video_to_stream_12_1_4096_4096_U0.width_c93_blk_n) | (~grp_top_pipeline_fu_600.top_axis_video_to_stream_12_1_4096_4096_U0.height_c107_blk_n);
    assign proc_1_data_PIPO_blk[0] = 1'b0;
    assign proc_1_start_FIFO_blk[0] = 1'b0;
    assign proc_1_TLF_FIFO_blk[0] = 1'b0;
    assign proc_1_input_sync_blk[0] = 1'b0;
    assign proc_1_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_1[0] = dl_detect_out ? proc_dep_vld_vec_1_reg[0] : (proc_1_data_FIFO_blk[0] | proc_1_data_PIPO_blk[0] | proc_1_start_FIFO_blk[0] | proc_1_TLF_FIFO_blk[0] | proc_1_input_sync_blk[0] | proc_1_output_sync_blk[0]);
    assign proc_1_data_FIFO_blk[1] = 1'b0;
    assign proc_1_data_PIPO_blk[1] = 1'b0;
    assign proc_1_start_FIFO_blk[1] = 1'b0;
    assign proc_1_TLF_FIFO_blk[1] = 1'b0;
    assign proc_1_input_sync_blk[1] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_600.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready);
    assign proc_1_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_1[1] = dl_detect_out ? proc_dep_vld_vec_1_reg[1] : (proc_1_data_FIFO_blk[1] | proc_1_data_PIPO_blk[1] | proc_1_start_FIFO_blk[1] | proc_1_TLF_FIFO_blk[1] | proc_1_input_sync_blk[1] | proc_1_output_sync_blk[1]);
    assign proc_1_data_FIFO_blk[2] = 1'b0;
    assign proc_1_data_PIPO_blk[2] = 1'b0;
    assign proc_1_start_FIFO_blk[2] = 1'b0;
    assign proc_1_TLF_FIFO_blk[2] = 1'b0;
    assign proc_1_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_600.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_1_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_1[2] = dl_detect_out ? proc_dep_vld_vec_1_reg[2] : (proc_1_data_FIFO_blk[2] | proc_1_data_PIPO_blk[2] | proc_1_start_FIFO_blk[2] | proc_1_TLF_FIFO_blk[2] | proc_1_input_sync_blk[2] | proc_1_output_sync_blk[2]);
    assign proc_1_data_FIFO_blk[3] = 1'b0;
    assign proc_1_data_PIPO_blk[3] = 1'b0;
    assign proc_1_start_FIFO_blk[3] = 1'b0;
    assign proc_1_TLF_FIFO_blk[3] = 1'b0;
    assign proc_1_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_600.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_1_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_1[3] = dl_detect_out ? proc_dep_vld_vec_1_reg[3] : (proc_1_data_FIFO_blk[3] | proc_1_data_PIPO_blk[3] | proc_1_start_FIFO_blk[3] | proc_1_TLF_FIFO_blk[3] | proc_1_input_sync_blk[3] | proc_1_output_sync_blk[3]);
    assign proc_1_data_FIFO_blk[4] = 1'b0;
    assign proc_1_data_PIPO_blk[4] = 1'b0;
    assign proc_1_start_FIFO_blk[4] = 1'b0;
    assign proc_1_TLF_FIFO_blk[4] = 1'b0;
    assign proc_1_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_600.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready);
    assign proc_1_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_1[4] = dl_detect_out ? proc_dep_vld_vec_1_reg[4] : (proc_1_data_FIFO_blk[4] | proc_1_data_PIPO_blk[4] | proc_1_start_FIFO_blk[4] | proc_1_TLF_FIFO_blk[4] | proc_1_input_sync_blk[4] | proc_1_output_sync_blk[4]);
    assign proc_1_data_FIFO_blk[5] = 1'b0;
    assign proc_1_data_PIPO_blk[5] = 1'b0;
    assign proc_1_start_FIFO_blk[5] = 1'b0;
    assign proc_1_TLF_FIFO_blk[5] = 1'b0;
    assign proc_1_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_600.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_1_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_1[5] = dl_detect_out ? proc_dep_vld_vec_1_reg[5] : (proc_1_data_FIFO_blk[5] | proc_1_data_PIPO_blk[5] | proc_1_start_FIFO_blk[5] | proc_1_TLF_FIFO_blk[5] | proc_1_input_sync_blk[5] | proc_1_output_sync_blk[5]);
    assign proc_1_data_FIFO_blk[6] = 1'b0;
    assign proc_1_data_PIPO_blk[6] = 1'b0;
    assign proc_1_start_FIFO_blk[6] = 1'b0;
    assign proc_1_TLF_FIFO_blk[6] = 1'b0;
    assign proc_1_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_600.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_1_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_1[6] = dl_detect_out ? proc_dep_vld_vec_1_reg[6] : (proc_1_data_FIFO_blk[6] | proc_1_data_PIPO_blk[6] | proc_1_start_FIFO_blk[6] | proc_1_TLF_FIFO_blk[6] | proc_1_input_sync_blk[6] | proc_1_output_sync_blk[6]);
    assign proc_1_data_FIFO_blk[7] = 1'b0;
    assign proc_1_data_PIPO_blk[7] = 1'b0;
    assign proc_1_start_FIFO_blk[7] = 1'b0;
    assign proc_1_TLF_FIFO_blk[7] = 1'b0;
    assign proc_1_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_600.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_1_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_1[7] = dl_detect_out ? proc_dep_vld_vec_1_reg[7] : (proc_1_data_FIFO_blk[7] | proc_1_data_PIPO_blk[7] | proc_1_start_FIFO_blk[7] | proc_1_TLF_FIFO_blk[7] | proc_1_input_sync_blk[7] | proc_1_output_sync_blk[7]);
    assign proc_1_data_FIFO_blk[8] = 1'b0;
    assign proc_1_data_PIPO_blk[8] = 1'b0;
    assign proc_1_start_FIFO_blk[8] = 1'b0;
    assign proc_1_TLF_FIFO_blk[8] = 1'b0;
    assign proc_1_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_600.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_1_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_1[8] = dl_detect_out ? proc_dep_vld_vec_1_reg[8] : (proc_1_data_FIFO_blk[8] | proc_1_data_PIPO_blk[8] | proc_1_start_FIFO_blk[8] | proc_1_TLF_FIFO_blk[8] | proc_1_input_sync_blk[8] | proc_1_output_sync_blk[8]);
    assign proc_1_data_FIFO_blk[9] = 1'b0;
    assign proc_1_data_PIPO_blk[9] = 1'b0;
    assign proc_1_start_FIFO_blk[9] = 1'b0;
    assign proc_1_TLF_FIFO_blk[9] = 1'b0;
    assign proc_1_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_600.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_1_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_1[9] = dl_detect_out ? proc_dep_vld_vec_1_reg[9] : (proc_1_data_FIFO_blk[9] | proc_1_data_PIPO_blk[9] | proc_1_start_FIFO_blk[9] | proc_1_TLF_FIFO_blk[9] | proc_1_input_sync_blk[9] | proc_1_output_sync_blk[9]);
    assign proc_1_data_FIFO_blk[10] = 1'b0;
    assign proc_1_data_PIPO_blk[10] = 1'b0;
    assign proc_1_start_FIFO_blk[10] = 1'b0;
    assign proc_1_TLF_FIFO_blk[10] = 1'b0;
    assign proc_1_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_600.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_1_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_1[10] = dl_detect_out ? proc_dep_vld_vec_1_reg[10] : (proc_1_data_FIFO_blk[10] | proc_1_data_PIPO_blk[10] | proc_1_start_FIFO_blk[10] | proc_1_TLF_FIFO_blk[10] | proc_1_input_sync_blk[10] | proc_1_output_sync_blk[10]);
    assign proc_1_data_FIFO_blk[11] = 1'b0;
    assign proc_1_data_PIPO_blk[11] = 1'b0;
    assign proc_1_start_FIFO_blk[11] = 1'b0;
    assign proc_1_TLF_FIFO_blk[11] = 1'b0;
    assign proc_1_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_600.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_1_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_1[11] = dl_detect_out ? proc_dep_vld_vec_1_reg[11] : (proc_1_data_FIFO_blk[11] | proc_1_data_PIPO_blk[11] | proc_1_start_FIFO_blk[11] | proc_1_TLF_FIFO_blk[11] | proc_1_input_sync_blk[11] | proc_1_output_sync_blk[11]);
    assign proc_1_data_FIFO_blk[12] = 1'b0;
    assign proc_1_data_PIPO_blk[12] = 1'b0;
    assign proc_1_start_FIFO_blk[12] = 1'b0;
    assign proc_1_TLF_FIFO_blk[12] = 1'b0;
    assign proc_1_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_600.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready);
    assign proc_1_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_1[12] = dl_detect_out ? proc_dep_vld_vec_1_reg[12] : (proc_1_data_FIFO_blk[12] | proc_1_data_PIPO_blk[12] | proc_1_start_FIFO_blk[12] | proc_1_TLF_FIFO_blk[12] | proc_1_input_sync_blk[12] | proc_1_output_sync_blk[12]);
    assign proc_1_data_FIFO_blk[13] = 1'b0;
    assign proc_1_data_PIPO_blk[13] = 1'b0;
    assign proc_1_start_FIFO_blk[13] = 1'b0;
    assign proc_1_TLF_FIFO_blk[13] = 1'b0;
    assign proc_1_input_sync_blk[13] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_600.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_1_output_sync_blk[13] = 1'b0;
    assign proc_dep_vld_vec_1[13] = dl_detect_out ? proc_dep_vld_vec_1_reg[13] : (proc_1_data_FIFO_blk[13] | proc_1_data_PIPO_blk[13] | proc_1_start_FIFO_blk[13] | proc_1_TLF_FIFO_blk[13] | proc_1_input_sync_blk[13] | proc_1_output_sync_blk[13]);
    assign proc_1_data_FIFO_blk[14] = 1'b0;
    assign proc_1_data_PIPO_blk[14] = 1'b0;
    assign proc_1_start_FIFO_blk[14] = 1'b0;
    assign proc_1_TLF_FIFO_blk[14] = 1'b0;
    assign proc_1_input_sync_blk[14] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_600.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready);
    assign proc_1_output_sync_blk[14] = 1'b0;
    assign proc_dep_vld_vec_1[14] = dl_detect_out ? proc_dep_vld_vec_1_reg[14] : (proc_1_data_FIFO_blk[14] | proc_1_data_PIPO_blk[14] | proc_1_start_FIFO_blk[14] | proc_1_TLF_FIFO_blk[14] | proc_1_input_sync_blk[14] | proc_1_output_sync_blk[14]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_1_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_1_reg <= proc_dep_vld_vec_1;
        end
    end
    assign in_chan_dep_vld_vec_1[0] = dep_chan_vld_0_1;
    assign in_chan_dep_data_vec_1[35 : 0] = dep_chan_data_0_1;
    assign token_in_vec_1[0] = token_0_1;
    assign in_chan_dep_vld_vec_1[1] = dep_chan_vld_2_1;
    assign in_chan_dep_data_vec_1[71 : 36] = dep_chan_data_2_1;
    assign token_in_vec_1[1] = token_2_1;
    assign in_chan_dep_vld_vec_1[2] = dep_chan_vld_3_1;
    assign in_chan_dep_data_vec_1[107 : 72] = dep_chan_data_3_1;
    assign token_in_vec_1[2] = token_3_1;
    assign in_chan_dep_vld_vec_1[3] = dep_chan_vld_4_1;
    assign in_chan_dep_data_vec_1[143 : 108] = dep_chan_data_4_1;
    assign token_in_vec_1[3] = token_4_1;
    assign in_chan_dep_vld_vec_1[4] = dep_chan_vld_6_1;
    assign in_chan_dep_data_vec_1[179 : 144] = dep_chan_data_6_1;
    assign token_in_vec_1[4] = token_6_1;
    assign in_chan_dep_vld_vec_1[5] = dep_chan_vld_8_1;
    assign in_chan_dep_data_vec_1[215 : 180] = dep_chan_data_8_1;
    assign token_in_vec_1[5] = token_8_1;
    assign in_chan_dep_vld_vec_1[6] = dep_chan_vld_11_1;
    assign in_chan_dep_data_vec_1[251 : 216] = dep_chan_data_11_1;
    assign token_in_vec_1[6] = token_11_1;
    assign in_chan_dep_vld_vec_1[7] = dep_chan_vld_12_1;
    assign in_chan_dep_data_vec_1[287 : 252] = dep_chan_data_12_1;
    assign token_in_vec_1[7] = token_12_1;
    assign in_chan_dep_vld_vec_1[8] = dep_chan_vld_13_1;
    assign in_chan_dep_data_vec_1[323 : 288] = dep_chan_data_13_1;
    assign token_in_vec_1[8] = token_13_1;
    assign in_chan_dep_vld_vec_1[9] = dep_chan_vld_15_1;
    assign in_chan_dep_data_vec_1[359 : 324] = dep_chan_data_15_1;
    assign token_in_vec_1[9] = token_15_1;
    assign in_chan_dep_vld_vec_1[10] = dep_chan_vld_18_1;
    assign in_chan_dep_data_vec_1[395 : 360] = dep_chan_data_18_1;
    assign token_in_vec_1[10] = token_18_1;
    assign in_chan_dep_vld_vec_1[11] = dep_chan_vld_25_1;
    assign in_chan_dep_data_vec_1[431 : 396] = dep_chan_data_25_1;
    assign token_in_vec_1[11] = token_25_1;
    assign in_chan_dep_vld_vec_1[12] = dep_chan_vld_27_1;
    assign in_chan_dep_data_vec_1[467 : 432] = dep_chan_data_27_1;
    assign token_in_vec_1[12] = token_27_1;
    assign in_chan_dep_vld_vec_1[13] = dep_chan_vld_30_1;
    assign in_chan_dep_data_vec_1[503 : 468] = dep_chan_data_30_1;
    assign token_in_vec_1[13] = token_30_1;
    assign in_chan_dep_vld_vec_1[14] = dep_chan_vld_32_1;
    assign in_chan_dep_data_vec_1[539 : 504] = dep_chan_data_32_1;
    assign token_in_vec_1[14] = token_32_1;
    assign dep_chan_vld_1_2 = out_chan_dep_vld_vec_1[0];
    assign dep_chan_data_1_2 = out_chan_dep_data_1;
    assign token_1_2 = token_out_vec_1[0];
    assign dep_chan_vld_1_0 = out_chan_dep_vld_vec_1[1];
    assign dep_chan_data_1_0 = out_chan_dep_data_1;
    assign token_1_0 = token_out_vec_1[1];
    assign dep_chan_vld_1_3 = out_chan_dep_vld_vec_1[2];
    assign dep_chan_data_1_3 = out_chan_dep_data_1;
    assign token_1_3 = token_out_vec_1[2];
    assign dep_chan_vld_1_4 = out_chan_dep_vld_vec_1[3];
    assign dep_chan_data_1_4 = out_chan_dep_data_1;
    assign token_1_4 = token_out_vec_1[3];
    assign dep_chan_vld_1_6 = out_chan_dep_vld_vec_1[4];
    assign dep_chan_data_1_6 = out_chan_dep_data_1;
    assign token_1_6 = token_out_vec_1[4];
    assign dep_chan_vld_1_8 = out_chan_dep_vld_vec_1[5];
    assign dep_chan_data_1_8 = out_chan_dep_data_1;
    assign token_1_8 = token_out_vec_1[5];
    assign dep_chan_vld_1_11 = out_chan_dep_vld_vec_1[6];
    assign dep_chan_data_1_11 = out_chan_dep_data_1;
    assign token_1_11 = token_out_vec_1[6];
    assign dep_chan_vld_1_12 = out_chan_dep_vld_vec_1[7];
    assign dep_chan_data_1_12 = out_chan_dep_data_1;
    assign token_1_12 = token_out_vec_1[7];
    assign dep_chan_vld_1_13 = out_chan_dep_vld_vec_1[8];
    assign dep_chan_data_1_13 = out_chan_dep_data_1;
    assign token_1_13 = token_out_vec_1[8];
    assign dep_chan_vld_1_15 = out_chan_dep_vld_vec_1[9];
    assign dep_chan_data_1_15 = out_chan_dep_data_1;
    assign token_1_15 = token_out_vec_1[9];
    assign dep_chan_vld_1_18 = out_chan_dep_vld_vec_1[10];
    assign dep_chan_data_1_18 = out_chan_dep_data_1;
    assign token_1_18 = token_out_vec_1[10];
    assign dep_chan_vld_1_25 = out_chan_dep_vld_vec_1[11];
    assign dep_chan_data_1_25 = out_chan_dep_data_1;
    assign token_1_25 = token_out_vec_1[11];
    assign dep_chan_vld_1_27 = out_chan_dep_vld_vec_1[12];
    assign dep_chan_data_1_27 = out_chan_dep_data_1;
    assign token_1_27 = token_out_vec_1[12];
    assign dep_chan_vld_1_30 = out_chan_dep_vld_vec_1[13];
    assign dep_chan_data_1_30 = out_chan_dep_data_1;
    assign token_1_30 = token_out_vec_1[13];
    assign dep_chan_vld_1_32 = out_chan_dep_vld_vec_1[14];
    assign dep_chan_data_1_32 = out_chan_dep_data_1;
    assign token_1_32 = token_out_vec_1[14];

    // Process: grp_top_pipeline_fu_600.top_dpc_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 2, 3, 3) cisp_lite_hls_deadlock_detect_unit_2 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_2),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_2),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_2),
        .token_in_vec(token_in_vec_2),
        .dl_detect_in(dl_detect_out),
        .origin(origin[2]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_2),
        .out_chan_dep_data(out_chan_dep_data_2),
        .token_out_vec(token_out_vec_2),
        .dl_detect_out(dl_in_vec[2]));

    assign proc_2_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_dpc_i_U0.enable_blk_n) | (~grp_top_pipeline_fu_600.top_dpc_i_U0.bayer_blk_n) | (~grp_top_pipeline_fu_600.top_dpc_i_U0.dpc_threshold_blk_n);
    assign proc_2_data_PIPO_blk[0] = 1'b0;
    assign proc_2_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_dpc_i_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_dpc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_dpc_i_U0_U.if_write);
    assign proc_2_TLF_FIFO_blk[0] = 1'b0;
    assign proc_2_input_sync_blk[0] = 1'b0;
    assign proc_2_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_2[0] = dl_detect_out ? proc_dep_vld_vec_2_reg[0] : (proc_2_data_FIFO_blk[0] | proc_2_data_PIPO_blk[0] | proc_2_start_FIFO_blk[0] | proc_2_TLF_FIFO_blk[0] | proc_2_input_sync_blk[0] | proc_2_output_sync_blk[0]);
    assign proc_2_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_dpc_i_U0.grp_top_strm_copy_12_1_4096_4096_s_fu_76.grp_top_strm_copy_12_1_4096_4096_Pipeline_cols_loop_fu_64.strm_dgain_out_i84_blk_n) | (~grp_top_pipeline_fu_600.top_dpc_i_U0.width_blk_n) | (~grp_top_pipeline_fu_600.top_dpc_i_U0.height_blk_n);
    assign proc_2_data_PIPO_blk[1] = 1'b0;
    assign proc_2_start_FIFO_blk[1] = 1'b0;
    assign proc_2_TLF_FIFO_blk[1] = 1'b0;
    assign proc_2_input_sync_blk[1] = 1'b0;
    assign proc_2_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_2[1] = dl_detect_out ? proc_dep_vld_vec_2_reg[1] : (proc_2_data_FIFO_blk[1] | proc_2_data_PIPO_blk[1] | proc_2_start_FIFO_blk[1] | proc_2_TLF_FIFO_blk[1] | proc_2_input_sync_blk[1] | proc_2_output_sync_blk[1]);
    assign proc_2_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_dpc_i_U0.grp_top_strm_copy_12_1_4096_4096_s_fu_76.grp_top_strm_copy_12_1_4096_4096_Pipeline_cols_loop_fu_64.strm_lsc_out_i9_blk_n);
    assign proc_2_data_PIPO_blk[2] = 1'b0;
    assign proc_2_start_FIFO_blk[2] = 1'b0;
    assign proc_2_TLF_FIFO_blk[2] = 1'b0;
    assign proc_2_input_sync_blk[2] = 1'b0;
    assign proc_2_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_2[2] = dl_detect_out ? proc_dep_vld_vec_2_reg[2] : (proc_2_data_FIFO_blk[2] | proc_2_data_PIPO_blk[2] | proc_2_start_FIFO_blk[2] | proc_2_TLF_FIFO_blk[2] | proc_2_input_sync_blk[2] | proc_2_output_sync_blk[2]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_2_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_2_reg <= proc_dep_vld_vec_2;
        end
    end
    assign in_chan_dep_vld_vec_2[0] = dep_chan_vld_0_2;
    assign in_chan_dep_data_vec_2[35 : 0] = dep_chan_data_0_2;
    assign token_in_vec_2[0] = token_0_2;
    assign in_chan_dep_vld_vec_2[1] = dep_chan_vld_1_2;
    assign in_chan_dep_data_vec_2[71 : 36] = dep_chan_data_1_2;
    assign token_in_vec_2[1] = token_1_2;
    assign in_chan_dep_vld_vec_2[2] = dep_chan_vld_3_2;
    assign in_chan_dep_data_vec_2[107 : 72] = dep_chan_data_3_2;
    assign token_in_vec_2[2] = token_3_2;
    assign dep_chan_vld_2_0 = out_chan_dep_vld_vec_2[0];
    assign dep_chan_data_2_0 = out_chan_dep_data_2;
    assign token_2_0 = token_out_vec_2[0];
    assign dep_chan_vld_2_1 = out_chan_dep_vld_vec_2[1];
    assign dep_chan_data_2_1 = out_chan_dep_data_2;
    assign token_2_1 = token_out_vec_2[1];
    assign dep_chan_vld_2_3 = out_chan_dep_vld_vec_2[2];
    assign dep_chan_data_2_3 = out_chan_dep_data_2;
    assign token_2_3 = token_out_vec_2[2];

    // Process: grp_top_pipeline_fu_600.top_blc_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 3, 15, 15) cisp_lite_hls_deadlock_detect_unit_3 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_3),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_3),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_3),
        .token_in_vec(token_in_vec_3),
        .dl_detect_in(dl_detect_out),
        .origin(origin[3]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_3),
        .out_chan_dep_data(out_chan_dep_data_3),
        .token_out_vec(token_out_vec_3),
        .dl_detect_out(dl_in_vec[3]));

    assign proc_3_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_blc_i_U0.grp_top_strm_copy_12_1_4096_4096_s_fu_72.grp_top_strm_copy_12_1_4096_4096_Pipeline_cols_loop_fu_64.strm_dgain_out_i84_blk_n);
    assign proc_3_data_PIPO_blk[0] = 1'b0;
    assign proc_3_start_FIFO_blk[0] = 1'b0;
    assign proc_3_TLF_FIFO_blk[0] = 1'b0;
    assign proc_3_input_sync_blk[0] = 1'b0;
    assign proc_3_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_3[0] = dl_detect_out ? proc_dep_vld_vec_3_reg[0] : (proc_3_data_FIFO_blk[0] | proc_3_data_PIPO_blk[0] | proc_3_start_FIFO_blk[0] | proc_3_TLF_FIFO_blk[0] | proc_3_input_sync_blk[0] | proc_3_output_sync_blk[0]);
    assign proc_3_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_blc_i_U0.grp_top_strm_copy_12_1_4096_4096_s_fu_72.grp_top_strm_copy_12_1_4096_4096_Pipeline_cols_loop_fu_64.strm_lsc_out_i9_blk_n);
    assign proc_3_data_PIPO_blk[1] = 1'b0;
    assign proc_3_start_FIFO_blk[1] = 1'b0;
    assign proc_3_TLF_FIFO_blk[1] = 1'b0;
    assign proc_3_input_sync_blk[1] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_3_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_3[1] = dl_detect_out ? proc_dep_vld_vec_3_reg[1] : (proc_3_data_FIFO_blk[1] | proc_3_data_PIPO_blk[1] | proc_3_start_FIFO_blk[1] | proc_3_TLF_FIFO_blk[1] | proc_3_input_sync_blk[1] | proc_3_output_sync_blk[1]);
    assign proc_3_data_FIFO_blk[2] = 1'b0;
    assign proc_3_data_PIPO_blk[2] = 1'b0;
    assign proc_3_start_FIFO_blk[2] = 1'b0;
    assign proc_3_TLF_FIFO_blk[2] = 1'b0;
    assign proc_3_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready);
    assign proc_3_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_3[2] = dl_detect_out ? proc_dep_vld_vec_3_reg[2] : (proc_3_data_FIFO_blk[2] | proc_3_data_PIPO_blk[2] | proc_3_start_FIFO_blk[2] | proc_3_TLF_FIFO_blk[2] | proc_3_input_sync_blk[2] | proc_3_output_sync_blk[2]);
    assign proc_3_data_FIFO_blk[3] = 1'b0;
    assign proc_3_data_PIPO_blk[3] = 1'b0;
    assign proc_3_start_FIFO_blk[3] = 1'b0;
    assign proc_3_TLF_FIFO_blk[3] = 1'b0;
    assign proc_3_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_3_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_3[3] = dl_detect_out ? proc_dep_vld_vec_3_reg[3] : (proc_3_data_FIFO_blk[3] | proc_3_data_PIPO_blk[3] | proc_3_start_FIFO_blk[3] | proc_3_TLF_FIFO_blk[3] | proc_3_input_sync_blk[3] | proc_3_output_sync_blk[3]);
    assign proc_3_data_FIFO_blk[4] = 1'b0;
    assign proc_3_data_PIPO_blk[4] = 1'b0;
    assign proc_3_start_FIFO_blk[4] = 1'b0;
    assign proc_3_TLF_FIFO_blk[4] = 1'b0;
    assign proc_3_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready);
    assign proc_3_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_3[4] = dl_detect_out ? proc_dep_vld_vec_3_reg[4] : (proc_3_data_FIFO_blk[4] | proc_3_data_PIPO_blk[4] | proc_3_start_FIFO_blk[4] | proc_3_TLF_FIFO_blk[4] | proc_3_input_sync_blk[4] | proc_3_output_sync_blk[4]);
    assign proc_3_data_FIFO_blk[5] = 1'b0;
    assign proc_3_data_PIPO_blk[5] = 1'b0;
    assign proc_3_start_FIFO_blk[5] = 1'b0;
    assign proc_3_TLF_FIFO_blk[5] = 1'b0;
    assign proc_3_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_3_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_3[5] = dl_detect_out ? proc_dep_vld_vec_3_reg[5] : (proc_3_data_FIFO_blk[5] | proc_3_data_PIPO_blk[5] | proc_3_start_FIFO_blk[5] | proc_3_TLF_FIFO_blk[5] | proc_3_input_sync_blk[5] | proc_3_output_sync_blk[5]);
    assign proc_3_data_FIFO_blk[6] = 1'b0;
    assign proc_3_data_PIPO_blk[6] = 1'b0;
    assign proc_3_start_FIFO_blk[6] = 1'b0;
    assign proc_3_TLF_FIFO_blk[6] = 1'b0;
    assign proc_3_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_3_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_3[6] = dl_detect_out ? proc_dep_vld_vec_3_reg[6] : (proc_3_data_FIFO_blk[6] | proc_3_data_PIPO_blk[6] | proc_3_start_FIFO_blk[6] | proc_3_TLF_FIFO_blk[6] | proc_3_input_sync_blk[6] | proc_3_output_sync_blk[6]);
    assign proc_3_data_FIFO_blk[7] = 1'b0;
    assign proc_3_data_PIPO_blk[7] = 1'b0;
    assign proc_3_start_FIFO_blk[7] = 1'b0;
    assign proc_3_TLF_FIFO_blk[7] = 1'b0;
    assign proc_3_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_3_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_3[7] = dl_detect_out ? proc_dep_vld_vec_3_reg[7] : (proc_3_data_FIFO_blk[7] | proc_3_data_PIPO_blk[7] | proc_3_start_FIFO_blk[7] | proc_3_TLF_FIFO_blk[7] | proc_3_input_sync_blk[7] | proc_3_output_sync_blk[7]);
    assign proc_3_data_FIFO_blk[8] = 1'b0;
    assign proc_3_data_PIPO_blk[8] = 1'b0;
    assign proc_3_start_FIFO_blk[8] = 1'b0;
    assign proc_3_TLF_FIFO_blk[8] = 1'b0;
    assign proc_3_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_3_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_3[8] = dl_detect_out ? proc_dep_vld_vec_3_reg[8] : (proc_3_data_FIFO_blk[8] | proc_3_data_PIPO_blk[8] | proc_3_start_FIFO_blk[8] | proc_3_TLF_FIFO_blk[8] | proc_3_input_sync_blk[8] | proc_3_output_sync_blk[8]);
    assign proc_3_data_FIFO_blk[9] = 1'b0;
    assign proc_3_data_PIPO_blk[9] = 1'b0;
    assign proc_3_start_FIFO_blk[9] = 1'b0;
    assign proc_3_TLF_FIFO_blk[9] = 1'b0;
    assign proc_3_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_3_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_3[9] = dl_detect_out ? proc_dep_vld_vec_3_reg[9] : (proc_3_data_FIFO_blk[9] | proc_3_data_PIPO_blk[9] | proc_3_start_FIFO_blk[9] | proc_3_TLF_FIFO_blk[9] | proc_3_input_sync_blk[9] | proc_3_output_sync_blk[9]);
    assign proc_3_data_FIFO_blk[10] = 1'b0;
    assign proc_3_data_PIPO_blk[10] = 1'b0;
    assign proc_3_start_FIFO_blk[10] = 1'b0;
    assign proc_3_TLF_FIFO_blk[10] = 1'b0;
    assign proc_3_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_3_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_3[10] = dl_detect_out ? proc_dep_vld_vec_3_reg[10] : (proc_3_data_FIFO_blk[10] | proc_3_data_PIPO_blk[10] | proc_3_start_FIFO_blk[10] | proc_3_TLF_FIFO_blk[10] | proc_3_input_sync_blk[10] | proc_3_output_sync_blk[10]);
    assign proc_3_data_FIFO_blk[11] = 1'b0;
    assign proc_3_data_PIPO_blk[11] = 1'b0;
    assign proc_3_start_FIFO_blk[11] = 1'b0;
    assign proc_3_TLF_FIFO_blk[11] = 1'b0;
    assign proc_3_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_3_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_3[11] = dl_detect_out ? proc_dep_vld_vec_3_reg[11] : (proc_3_data_FIFO_blk[11] | proc_3_data_PIPO_blk[11] | proc_3_start_FIFO_blk[11] | proc_3_TLF_FIFO_blk[11] | proc_3_input_sync_blk[11] | proc_3_output_sync_blk[11]);
    assign proc_3_data_FIFO_blk[12] = 1'b0;
    assign proc_3_data_PIPO_blk[12] = 1'b0;
    assign proc_3_start_FIFO_blk[12] = 1'b0;
    assign proc_3_TLF_FIFO_blk[12] = 1'b0;
    assign proc_3_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready);
    assign proc_3_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_3[12] = dl_detect_out ? proc_dep_vld_vec_3_reg[12] : (proc_3_data_FIFO_blk[12] | proc_3_data_PIPO_blk[12] | proc_3_start_FIFO_blk[12] | proc_3_TLF_FIFO_blk[12] | proc_3_input_sync_blk[12] | proc_3_output_sync_blk[12]);
    assign proc_3_data_FIFO_blk[13] = 1'b0;
    assign proc_3_data_PIPO_blk[13] = 1'b0;
    assign proc_3_start_FIFO_blk[13] = 1'b0;
    assign proc_3_TLF_FIFO_blk[13] = 1'b0;
    assign proc_3_input_sync_blk[13] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_3_output_sync_blk[13] = 1'b0;
    assign proc_dep_vld_vec_3[13] = dl_detect_out ? proc_dep_vld_vec_3_reg[13] : (proc_3_data_FIFO_blk[13] | proc_3_data_PIPO_blk[13] | proc_3_start_FIFO_blk[13] | proc_3_TLF_FIFO_blk[13] | proc_3_input_sync_blk[13] | proc_3_output_sync_blk[13]);
    assign proc_3_data_FIFO_blk[14] = 1'b0;
    assign proc_3_data_PIPO_blk[14] = 1'b0;
    assign proc_3_start_FIFO_blk[14] = 1'b0;
    assign proc_3_TLF_FIFO_blk[14] = 1'b0;
    assign proc_3_input_sync_blk[14] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready);
    assign proc_3_output_sync_blk[14] = 1'b0;
    assign proc_dep_vld_vec_3[14] = dl_detect_out ? proc_dep_vld_vec_3_reg[14] : (proc_3_data_FIFO_blk[14] | proc_3_data_PIPO_blk[14] | proc_3_start_FIFO_blk[14] | proc_3_TLF_FIFO_blk[14] | proc_3_input_sync_blk[14] | proc_3_output_sync_blk[14]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_3_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_3_reg <= proc_dep_vld_vec_3;
        end
    end
    assign in_chan_dep_vld_vec_3[0] = dep_chan_vld_0_3;
    assign in_chan_dep_data_vec_3[35 : 0] = dep_chan_data_0_3;
    assign token_in_vec_3[0] = token_0_3;
    assign in_chan_dep_vld_vec_3[1] = dep_chan_vld_1_3;
    assign in_chan_dep_data_vec_3[71 : 36] = dep_chan_data_1_3;
    assign token_in_vec_3[1] = token_1_3;
    assign in_chan_dep_vld_vec_3[2] = dep_chan_vld_2_3;
    assign in_chan_dep_data_vec_3[107 : 72] = dep_chan_data_2_3;
    assign token_in_vec_3[2] = token_2_3;
    assign in_chan_dep_vld_vec_3[3] = dep_chan_vld_4_3;
    assign in_chan_dep_data_vec_3[143 : 108] = dep_chan_data_4_3;
    assign token_in_vec_3[3] = token_4_3;
    assign in_chan_dep_vld_vec_3[4] = dep_chan_vld_6_3;
    assign in_chan_dep_data_vec_3[179 : 144] = dep_chan_data_6_3;
    assign token_in_vec_3[4] = token_6_3;
    assign in_chan_dep_vld_vec_3[5] = dep_chan_vld_8_3;
    assign in_chan_dep_data_vec_3[215 : 180] = dep_chan_data_8_3;
    assign token_in_vec_3[5] = token_8_3;
    assign in_chan_dep_vld_vec_3[6] = dep_chan_vld_11_3;
    assign in_chan_dep_data_vec_3[251 : 216] = dep_chan_data_11_3;
    assign token_in_vec_3[6] = token_11_3;
    assign in_chan_dep_vld_vec_3[7] = dep_chan_vld_12_3;
    assign in_chan_dep_data_vec_3[287 : 252] = dep_chan_data_12_3;
    assign token_in_vec_3[7] = token_12_3;
    assign in_chan_dep_vld_vec_3[8] = dep_chan_vld_13_3;
    assign in_chan_dep_data_vec_3[323 : 288] = dep_chan_data_13_3;
    assign token_in_vec_3[8] = token_13_3;
    assign in_chan_dep_vld_vec_3[9] = dep_chan_vld_15_3;
    assign in_chan_dep_data_vec_3[359 : 324] = dep_chan_data_15_3;
    assign token_in_vec_3[9] = token_15_3;
    assign in_chan_dep_vld_vec_3[10] = dep_chan_vld_18_3;
    assign in_chan_dep_data_vec_3[395 : 360] = dep_chan_data_18_3;
    assign token_in_vec_3[10] = token_18_3;
    assign in_chan_dep_vld_vec_3[11] = dep_chan_vld_25_3;
    assign in_chan_dep_data_vec_3[431 : 396] = dep_chan_data_25_3;
    assign token_in_vec_3[11] = token_25_3;
    assign in_chan_dep_vld_vec_3[12] = dep_chan_vld_27_3;
    assign in_chan_dep_data_vec_3[467 : 432] = dep_chan_data_27_3;
    assign token_in_vec_3[12] = token_27_3;
    assign in_chan_dep_vld_vec_3[13] = dep_chan_vld_30_3;
    assign in_chan_dep_data_vec_3[503 : 468] = dep_chan_data_30_3;
    assign token_in_vec_3[13] = token_30_3;
    assign in_chan_dep_vld_vec_3[14] = dep_chan_vld_32_3;
    assign in_chan_dep_data_vec_3[539 : 504] = dep_chan_data_32_3;
    assign token_in_vec_3[14] = token_32_3;
    assign dep_chan_vld_3_2 = out_chan_dep_vld_vec_3[0];
    assign dep_chan_data_3_2 = out_chan_dep_data_3;
    assign token_3_2 = token_out_vec_3[0];
    assign dep_chan_vld_3_4 = out_chan_dep_vld_vec_3[1];
    assign dep_chan_data_3_4 = out_chan_dep_data_3;
    assign token_3_4 = token_out_vec_3[1];
    assign dep_chan_vld_3_0 = out_chan_dep_vld_vec_3[2];
    assign dep_chan_data_3_0 = out_chan_dep_data_3;
    assign token_3_0 = token_out_vec_3[2];
    assign dep_chan_vld_3_1 = out_chan_dep_vld_vec_3[3];
    assign dep_chan_data_3_1 = out_chan_dep_data_3;
    assign token_3_1 = token_out_vec_3[3];
    assign dep_chan_vld_3_6 = out_chan_dep_vld_vec_3[4];
    assign dep_chan_data_3_6 = out_chan_dep_data_3;
    assign token_3_6 = token_out_vec_3[4];
    assign dep_chan_vld_3_8 = out_chan_dep_vld_vec_3[5];
    assign dep_chan_data_3_8 = out_chan_dep_data_3;
    assign token_3_8 = token_out_vec_3[5];
    assign dep_chan_vld_3_11 = out_chan_dep_vld_vec_3[6];
    assign dep_chan_data_3_11 = out_chan_dep_data_3;
    assign token_3_11 = token_out_vec_3[6];
    assign dep_chan_vld_3_12 = out_chan_dep_vld_vec_3[7];
    assign dep_chan_data_3_12 = out_chan_dep_data_3;
    assign token_3_12 = token_out_vec_3[7];
    assign dep_chan_vld_3_13 = out_chan_dep_vld_vec_3[8];
    assign dep_chan_data_3_13 = out_chan_dep_data_3;
    assign token_3_13 = token_out_vec_3[8];
    assign dep_chan_vld_3_15 = out_chan_dep_vld_vec_3[9];
    assign dep_chan_data_3_15 = out_chan_dep_data_3;
    assign token_3_15 = token_out_vec_3[9];
    assign dep_chan_vld_3_18 = out_chan_dep_vld_vec_3[10];
    assign dep_chan_data_3_18 = out_chan_dep_data_3;
    assign token_3_18 = token_out_vec_3[10];
    assign dep_chan_vld_3_25 = out_chan_dep_vld_vec_3[11];
    assign dep_chan_data_3_25 = out_chan_dep_data_3;
    assign token_3_25 = token_out_vec_3[11];
    assign dep_chan_vld_3_27 = out_chan_dep_vld_vec_3[12];
    assign dep_chan_data_3_27 = out_chan_dep_data_3;
    assign token_3_27 = token_out_vec_3[12];
    assign dep_chan_vld_3_30 = out_chan_dep_vld_vec_3[13];
    assign dep_chan_data_3_30 = out_chan_dep_data_3;
    assign token_3_30 = token_out_vec_3[13];
    assign dep_chan_vld_3_32 = out_chan_dep_vld_vec_3[14];
    assign dep_chan_data_3_32 = out_chan_dep_data_3;
    assign token_3_32 = token_out_vec_3[14];

    // Process: grp_top_pipeline_fu_600.top_bnr_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 4, 15, 15) cisp_lite_hls_deadlock_detect_unit_4 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_4),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_4),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_4),
        .token_in_vec(token_in_vec_4),
        .dl_detect_in(dl_detect_out),
        .origin(origin[4]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_4),
        .out_chan_dep_data(out_chan_dep_data_4),
        .token_out_vec(token_out_vec_4),
        .dl_detect_out(dl_in_vec[4]));

    assign proc_4_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_bnr_i_U0.grp_cisp_bnr_12_1_4096_4096_5_s_fu_134.grp_cisp_bnr_12_1_4096_4096_5_Pipeline_cols_loop_fu_444.strm_blc_out_i6_blk_n);
    assign proc_4_data_PIPO_blk[0] = 1'b0;
    assign proc_4_start_FIFO_blk[0] = 1'b0;
    assign proc_4_TLF_FIFO_blk[0] = 1'b0;
    assign proc_4_input_sync_blk[0] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_4_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_4[0] = dl_detect_out ? proc_dep_vld_vec_4_reg[0] : (proc_4_data_FIFO_blk[0] | proc_4_data_PIPO_blk[0] | proc_4_start_FIFO_blk[0] | proc_4_TLF_FIFO_blk[0] | proc_4_input_sync_blk[0] | proc_4_output_sync_blk[0]);
    assign proc_4_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_bnr_i_U0.grp_cisp_bnr_12_1_4096_4096_5_s_fu_134.grp_cisp_bnr_12_1_4096_4096_5_Pipeline_cols_loop_fu_444.strm_bnr_out_i7_blk_n) | (~grp_top_pipeline_fu_600.top_bnr_i_U0.width_c92_blk_n) | (~grp_top_pipeline_fu_600.top_bnr_i_U0.height_c106_blk_n) | (~grp_top_pipeline_fu_600.top_bnr_i_U0.enable_c112_blk_n);
    assign proc_4_data_PIPO_blk[1] = 1'b0;
    assign proc_4_start_FIFO_blk[1] = 1'b0;
    assign proc_4_TLF_FIFO_blk[1] = 1'b0;
    assign proc_4_input_sync_blk[1] = 1'b0;
    assign proc_4_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_4[1] = dl_detect_out ? proc_dep_vld_vec_4_reg[1] : (proc_4_data_FIFO_blk[1] | proc_4_data_PIPO_blk[1] | proc_4_start_FIFO_blk[1] | proc_4_TLF_FIFO_blk[1] | proc_4_input_sync_blk[1] | proc_4_output_sync_blk[1]);
    assign proc_4_data_FIFO_blk[2] = 1'b0;
    assign proc_4_data_PIPO_blk[2] = 1'b0;
    assign proc_4_start_FIFO_blk[2] = 1'b0;
    assign proc_4_TLF_FIFO_blk[2] = 1'b0;
    assign proc_4_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready);
    assign proc_4_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_4[2] = dl_detect_out ? proc_dep_vld_vec_4_reg[2] : (proc_4_data_FIFO_blk[2] | proc_4_data_PIPO_blk[2] | proc_4_start_FIFO_blk[2] | proc_4_TLF_FIFO_blk[2] | proc_4_input_sync_blk[2] | proc_4_output_sync_blk[2]);
    assign proc_4_data_FIFO_blk[3] = 1'b0;
    assign proc_4_data_PIPO_blk[3] = 1'b0;
    assign proc_4_start_FIFO_blk[3] = 1'b0;
    assign proc_4_TLF_FIFO_blk[3] = 1'b0;
    assign proc_4_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_4_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_4[3] = dl_detect_out ? proc_dep_vld_vec_4_reg[3] : (proc_4_data_FIFO_blk[3] | proc_4_data_PIPO_blk[3] | proc_4_start_FIFO_blk[3] | proc_4_TLF_FIFO_blk[3] | proc_4_input_sync_blk[3] | proc_4_output_sync_blk[3]);
    assign proc_4_data_FIFO_blk[4] = 1'b0;
    assign proc_4_data_PIPO_blk[4] = 1'b0;
    assign proc_4_start_FIFO_blk[4] = 1'b0;
    assign proc_4_TLF_FIFO_blk[4] = 1'b0;
    assign proc_4_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready);
    assign proc_4_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_4[4] = dl_detect_out ? proc_dep_vld_vec_4_reg[4] : (proc_4_data_FIFO_blk[4] | proc_4_data_PIPO_blk[4] | proc_4_start_FIFO_blk[4] | proc_4_TLF_FIFO_blk[4] | proc_4_input_sync_blk[4] | proc_4_output_sync_blk[4]);
    assign proc_4_data_FIFO_blk[5] = 1'b0;
    assign proc_4_data_PIPO_blk[5] = 1'b0;
    assign proc_4_start_FIFO_blk[5] = 1'b0;
    assign proc_4_TLF_FIFO_blk[5] = 1'b0;
    assign proc_4_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_4_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_4[5] = dl_detect_out ? proc_dep_vld_vec_4_reg[5] : (proc_4_data_FIFO_blk[5] | proc_4_data_PIPO_blk[5] | proc_4_start_FIFO_blk[5] | proc_4_TLF_FIFO_blk[5] | proc_4_input_sync_blk[5] | proc_4_output_sync_blk[5]);
    assign proc_4_data_FIFO_blk[6] = 1'b0;
    assign proc_4_data_PIPO_blk[6] = 1'b0;
    assign proc_4_start_FIFO_blk[6] = 1'b0;
    assign proc_4_TLF_FIFO_blk[6] = 1'b0;
    assign proc_4_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_4_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_4[6] = dl_detect_out ? proc_dep_vld_vec_4_reg[6] : (proc_4_data_FIFO_blk[6] | proc_4_data_PIPO_blk[6] | proc_4_start_FIFO_blk[6] | proc_4_TLF_FIFO_blk[6] | proc_4_input_sync_blk[6] | proc_4_output_sync_blk[6]);
    assign proc_4_data_FIFO_blk[7] = 1'b0;
    assign proc_4_data_PIPO_blk[7] = 1'b0;
    assign proc_4_start_FIFO_blk[7] = 1'b0;
    assign proc_4_TLF_FIFO_blk[7] = 1'b0;
    assign proc_4_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_4_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_4[7] = dl_detect_out ? proc_dep_vld_vec_4_reg[7] : (proc_4_data_FIFO_blk[7] | proc_4_data_PIPO_blk[7] | proc_4_start_FIFO_blk[7] | proc_4_TLF_FIFO_blk[7] | proc_4_input_sync_blk[7] | proc_4_output_sync_blk[7]);
    assign proc_4_data_FIFO_blk[8] = 1'b0;
    assign proc_4_data_PIPO_blk[8] = 1'b0;
    assign proc_4_start_FIFO_blk[8] = 1'b0;
    assign proc_4_TLF_FIFO_blk[8] = 1'b0;
    assign proc_4_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_4_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_4[8] = dl_detect_out ? proc_dep_vld_vec_4_reg[8] : (proc_4_data_FIFO_blk[8] | proc_4_data_PIPO_blk[8] | proc_4_start_FIFO_blk[8] | proc_4_TLF_FIFO_blk[8] | proc_4_input_sync_blk[8] | proc_4_output_sync_blk[8]);
    assign proc_4_data_FIFO_blk[9] = 1'b0;
    assign proc_4_data_PIPO_blk[9] = 1'b0;
    assign proc_4_start_FIFO_blk[9] = 1'b0;
    assign proc_4_TLF_FIFO_blk[9] = 1'b0;
    assign proc_4_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_4_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_4[9] = dl_detect_out ? proc_dep_vld_vec_4_reg[9] : (proc_4_data_FIFO_blk[9] | proc_4_data_PIPO_blk[9] | proc_4_start_FIFO_blk[9] | proc_4_TLF_FIFO_blk[9] | proc_4_input_sync_blk[9] | proc_4_output_sync_blk[9]);
    assign proc_4_data_FIFO_blk[10] = 1'b0;
    assign proc_4_data_PIPO_blk[10] = 1'b0;
    assign proc_4_start_FIFO_blk[10] = 1'b0;
    assign proc_4_TLF_FIFO_blk[10] = 1'b0;
    assign proc_4_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_4_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_4[10] = dl_detect_out ? proc_dep_vld_vec_4_reg[10] : (proc_4_data_FIFO_blk[10] | proc_4_data_PIPO_blk[10] | proc_4_start_FIFO_blk[10] | proc_4_TLF_FIFO_blk[10] | proc_4_input_sync_blk[10] | proc_4_output_sync_blk[10]);
    assign proc_4_data_FIFO_blk[11] = 1'b0;
    assign proc_4_data_PIPO_blk[11] = 1'b0;
    assign proc_4_start_FIFO_blk[11] = 1'b0;
    assign proc_4_TLF_FIFO_blk[11] = 1'b0;
    assign proc_4_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_4_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_4[11] = dl_detect_out ? proc_dep_vld_vec_4_reg[11] : (proc_4_data_FIFO_blk[11] | proc_4_data_PIPO_blk[11] | proc_4_start_FIFO_blk[11] | proc_4_TLF_FIFO_blk[11] | proc_4_input_sync_blk[11] | proc_4_output_sync_blk[11]);
    assign proc_4_data_FIFO_blk[12] = 1'b0;
    assign proc_4_data_PIPO_blk[12] = 1'b0;
    assign proc_4_start_FIFO_blk[12] = 1'b0;
    assign proc_4_TLF_FIFO_blk[12] = 1'b0;
    assign proc_4_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready);
    assign proc_4_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_4[12] = dl_detect_out ? proc_dep_vld_vec_4_reg[12] : (proc_4_data_FIFO_blk[12] | proc_4_data_PIPO_blk[12] | proc_4_start_FIFO_blk[12] | proc_4_TLF_FIFO_blk[12] | proc_4_input_sync_blk[12] | proc_4_output_sync_blk[12]);
    assign proc_4_data_FIFO_blk[13] = 1'b0;
    assign proc_4_data_PIPO_blk[13] = 1'b0;
    assign proc_4_start_FIFO_blk[13] = 1'b0;
    assign proc_4_TLF_FIFO_blk[13] = 1'b0;
    assign proc_4_input_sync_blk[13] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_4_output_sync_blk[13] = 1'b0;
    assign proc_dep_vld_vec_4[13] = dl_detect_out ? proc_dep_vld_vec_4_reg[13] : (proc_4_data_FIFO_blk[13] | proc_4_data_PIPO_blk[13] | proc_4_start_FIFO_blk[13] | proc_4_TLF_FIFO_blk[13] | proc_4_input_sync_blk[13] | proc_4_output_sync_blk[13]);
    assign proc_4_data_FIFO_blk[14] = 1'b0;
    assign proc_4_data_PIPO_blk[14] = 1'b0;
    assign proc_4_start_FIFO_blk[14] = 1'b0;
    assign proc_4_TLF_FIFO_blk[14] = 1'b0;
    assign proc_4_input_sync_blk[14] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready);
    assign proc_4_output_sync_blk[14] = 1'b0;
    assign proc_dep_vld_vec_4[14] = dl_detect_out ? proc_dep_vld_vec_4_reg[14] : (proc_4_data_FIFO_blk[14] | proc_4_data_PIPO_blk[14] | proc_4_start_FIFO_blk[14] | proc_4_TLF_FIFO_blk[14] | proc_4_input_sync_blk[14] | proc_4_output_sync_blk[14]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_4_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_4_reg <= proc_dep_vld_vec_4;
        end
    end
    assign in_chan_dep_vld_vec_4[0] = dep_chan_vld_0_4;
    assign in_chan_dep_data_vec_4[35 : 0] = dep_chan_data_0_4;
    assign token_in_vec_4[0] = token_0_4;
    assign in_chan_dep_vld_vec_4[1] = dep_chan_vld_1_4;
    assign in_chan_dep_data_vec_4[71 : 36] = dep_chan_data_1_4;
    assign token_in_vec_4[1] = token_1_4;
    assign in_chan_dep_vld_vec_4[2] = dep_chan_vld_3_4;
    assign in_chan_dep_data_vec_4[107 : 72] = dep_chan_data_3_4;
    assign token_in_vec_4[2] = token_3_4;
    assign in_chan_dep_vld_vec_4[3] = dep_chan_vld_5_4;
    assign in_chan_dep_data_vec_4[143 : 108] = dep_chan_data_5_4;
    assign token_in_vec_4[3] = token_5_4;
    assign in_chan_dep_vld_vec_4[4] = dep_chan_vld_6_4;
    assign in_chan_dep_data_vec_4[179 : 144] = dep_chan_data_6_4;
    assign token_in_vec_4[4] = token_6_4;
    assign in_chan_dep_vld_vec_4[5] = dep_chan_vld_8_4;
    assign in_chan_dep_data_vec_4[215 : 180] = dep_chan_data_8_4;
    assign token_in_vec_4[5] = token_8_4;
    assign in_chan_dep_vld_vec_4[6] = dep_chan_vld_11_4;
    assign in_chan_dep_data_vec_4[251 : 216] = dep_chan_data_11_4;
    assign token_in_vec_4[6] = token_11_4;
    assign in_chan_dep_vld_vec_4[7] = dep_chan_vld_12_4;
    assign in_chan_dep_data_vec_4[287 : 252] = dep_chan_data_12_4;
    assign token_in_vec_4[7] = token_12_4;
    assign in_chan_dep_vld_vec_4[8] = dep_chan_vld_13_4;
    assign in_chan_dep_data_vec_4[323 : 288] = dep_chan_data_13_4;
    assign token_in_vec_4[8] = token_13_4;
    assign in_chan_dep_vld_vec_4[9] = dep_chan_vld_15_4;
    assign in_chan_dep_data_vec_4[359 : 324] = dep_chan_data_15_4;
    assign token_in_vec_4[9] = token_15_4;
    assign in_chan_dep_vld_vec_4[10] = dep_chan_vld_18_4;
    assign in_chan_dep_data_vec_4[395 : 360] = dep_chan_data_18_4;
    assign token_in_vec_4[10] = token_18_4;
    assign in_chan_dep_vld_vec_4[11] = dep_chan_vld_25_4;
    assign in_chan_dep_data_vec_4[431 : 396] = dep_chan_data_25_4;
    assign token_in_vec_4[11] = token_25_4;
    assign in_chan_dep_vld_vec_4[12] = dep_chan_vld_27_4;
    assign in_chan_dep_data_vec_4[467 : 432] = dep_chan_data_27_4;
    assign token_in_vec_4[12] = token_27_4;
    assign in_chan_dep_vld_vec_4[13] = dep_chan_vld_30_4;
    assign in_chan_dep_data_vec_4[503 : 468] = dep_chan_data_30_4;
    assign token_in_vec_4[13] = token_30_4;
    assign in_chan_dep_vld_vec_4[14] = dep_chan_vld_32_4;
    assign in_chan_dep_data_vec_4[539 : 504] = dep_chan_data_32_4;
    assign token_in_vec_4[14] = token_32_4;
    assign dep_chan_vld_4_3 = out_chan_dep_vld_vec_4[0];
    assign dep_chan_data_4_3 = out_chan_dep_data_4;
    assign token_4_3 = token_out_vec_4[0];
    assign dep_chan_vld_4_5 = out_chan_dep_vld_vec_4[1];
    assign dep_chan_data_4_5 = out_chan_dep_data_4;
    assign token_4_5 = token_out_vec_4[1];
    assign dep_chan_vld_4_0 = out_chan_dep_vld_vec_4[2];
    assign dep_chan_data_4_0 = out_chan_dep_data_4;
    assign token_4_0 = token_out_vec_4[2];
    assign dep_chan_vld_4_1 = out_chan_dep_vld_vec_4[3];
    assign dep_chan_data_4_1 = out_chan_dep_data_4;
    assign token_4_1 = token_out_vec_4[3];
    assign dep_chan_vld_4_6 = out_chan_dep_vld_vec_4[4];
    assign dep_chan_data_4_6 = out_chan_dep_data_4;
    assign token_4_6 = token_out_vec_4[4];
    assign dep_chan_vld_4_8 = out_chan_dep_vld_vec_4[5];
    assign dep_chan_data_4_8 = out_chan_dep_data_4;
    assign token_4_8 = token_out_vec_4[5];
    assign dep_chan_vld_4_11 = out_chan_dep_vld_vec_4[6];
    assign dep_chan_data_4_11 = out_chan_dep_data_4;
    assign token_4_11 = token_out_vec_4[6];
    assign dep_chan_vld_4_12 = out_chan_dep_vld_vec_4[7];
    assign dep_chan_data_4_12 = out_chan_dep_data_4;
    assign token_4_12 = token_out_vec_4[7];
    assign dep_chan_vld_4_13 = out_chan_dep_vld_vec_4[8];
    assign dep_chan_data_4_13 = out_chan_dep_data_4;
    assign token_4_13 = token_out_vec_4[8];
    assign dep_chan_vld_4_15 = out_chan_dep_vld_vec_4[9];
    assign dep_chan_data_4_15 = out_chan_dep_data_4;
    assign token_4_15 = token_out_vec_4[9];
    assign dep_chan_vld_4_18 = out_chan_dep_vld_vec_4[10];
    assign dep_chan_data_4_18 = out_chan_dep_data_4;
    assign token_4_18 = token_out_vec_4[10];
    assign dep_chan_vld_4_25 = out_chan_dep_vld_vec_4[11];
    assign dep_chan_data_4_25 = out_chan_dep_data_4;
    assign token_4_25 = token_out_vec_4[11];
    assign dep_chan_vld_4_27 = out_chan_dep_vld_vec_4[12];
    assign dep_chan_data_4_27 = out_chan_dep_data_4;
    assign token_4_27 = token_out_vec_4[12];
    assign dep_chan_vld_4_30 = out_chan_dep_vld_vec_4[13];
    assign dep_chan_data_4_30 = out_chan_dep_data_4;
    assign token_4_30 = token_out_vec_4[13];
    assign dep_chan_vld_4_32 = out_chan_dep_vld_vec_4[14];
    assign dep_chan_data_4_32 = out_chan_dep_data_4;
    assign token_4_32 = token_out_vec_4[14];

    // Process: grp_top_pipeline_fu_600.top_dgain_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 5, 3, 3) cisp_lite_hls_deadlock_detect_unit_5 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_5),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_5),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_5),
        .token_in_vec(token_in_vec_5),
        .dl_detect_in(dl_detect_out),
        .origin(origin[5]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_5),
        .out_chan_dep_data(out_chan_dep_data_5),
        .token_out_vec(token_out_vec_5),
        .dl_detect_out(dl_in_vec[5]));

    assign proc_5_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_dgain_i_U0.enable_blk_n) | (~grp_top_pipeline_fu_600.top_dgain_i_U0.grp_top_strm_copy_12_1_4096_4096_s_fu_70.grp_top_strm_copy_12_1_4096_4096_Pipeline_cols_loop_fu_64.strm_dgain_out_i84_blk_n) | (~grp_top_pipeline_fu_600.top_dgain_i_U0.width_blk_n) | (~grp_top_pipeline_fu_600.top_dgain_i_U0.height_blk_n);
    assign proc_5_data_PIPO_blk[0] = 1'b0;
    assign proc_5_start_FIFO_blk[0] = 1'b0;
    assign proc_5_TLF_FIFO_blk[0] = 1'b0;
    assign proc_5_input_sync_blk[0] = 1'b0;
    assign proc_5_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_5[0] = dl_detect_out ? proc_dep_vld_vec_5_reg[0] : (proc_5_data_FIFO_blk[0] | proc_5_data_PIPO_blk[0] | proc_5_start_FIFO_blk[0] | proc_5_TLF_FIFO_blk[0] | proc_5_input_sync_blk[0] | proc_5_output_sync_blk[0]);
    assign proc_5_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_dgain_i_U0.grp_top_strm_copy_12_1_4096_4096_s_fu_70.grp_top_strm_copy_12_1_4096_4096_Pipeline_cols_loop_fu_64.strm_lsc_out_i9_blk_n);
    assign proc_5_data_PIPO_blk[1] = 1'b0;
    assign proc_5_start_FIFO_blk[1] = 1'b0;
    assign proc_5_TLF_FIFO_blk[1] = 1'b0;
    assign proc_5_input_sync_blk[1] = 1'b0;
    assign proc_5_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_5[1] = dl_detect_out ? proc_dep_vld_vec_5_reg[1] : (proc_5_data_FIFO_blk[1] | proc_5_data_PIPO_blk[1] | proc_5_start_FIFO_blk[1] | proc_5_TLF_FIFO_blk[1] | proc_5_input_sync_blk[1] | proc_5_output_sync_blk[1]);
    assign proc_5_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_dgain_i_U0.dgain_gain_blk_n);
    assign proc_5_data_PIPO_blk[2] = 1'b0;
    assign proc_5_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_dgain_i_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_dgain_i_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_dgain_i_U0_U.if_write);
    assign proc_5_TLF_FIFO_blk[2] = 1'b0;
    assign proc_5_input_sync_blk[2] = 1'b0;
    assign proc_5_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_5[2] = dl_detect_out ? proc_dep_vld_vec_5_reg[2] : (proc_5_data_FIFO_blk[2] | proc_5_data_PIPO_blk[2] | proc_5_start_FIFO_blk[2] | proc_5_TLF_FIFO_blk[2] | proc_5_input_sync_blk[2] | proc_5_output_sync_blk[2]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_5_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_5_reg <= proc_dep_vld_vec_5;
        end
    end
    assign in_chan_dep_vld_vec_5[0] = dep_chan_vld_0_5;
    assign in_chan_dep_data_vec_5[35 : 0] = dep_chan_data_0_5;
    assign token_in_vec_5[0] = token_0_5;
    assign in_chan_dep_vld_vec_5[1] = dep_chan_vld_4_5;
    assign in_chan_dep_data_vec_5[71 : 36] = dep_chan_data_4_5;
    assign token_in_vec_5[1] = token_4_5;
    assign in_chan_dep_vld_vec_5[2] = dep_chan_vld_6_5;
    assign in_chan_dep_data_vec_5[107 : 72] = dep_chan_data_6_5;
    assign token_in_vec_5[2] = token_6_5;
    assign dep_chan_vld_5_4 = out_chan_dep_vld_vec_5[0];
    assign dep_chan_data_5_4 = out_chan_dep_data_5;
    assign token_5_4 = token_out_vec_5[0];
    assign dep_chan_vld_5_6 = out_chan_dep_vld_vec_5[1];
    assign dep_chan_data_5_6 = out_chan_dep_data_5;
    assign token_5_6 = token_out_vec_5[1];
    assign dep_chan_vld_5_0 = out_chan_dep_vld_vec_5[2];
    assign dep_chan_data_5_0 = out_chan_dep_data_5;
    assign token_5_0 = token_out_vec_5[2];

    // Process: grp_top_pipeline_fu_600.top_lsc_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 6, 17, 17) cisp_lite_hls_deadlock_detect_unit_6 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_6),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_6),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_6),
        .token_in_vec(token_in_vec_6),
        .dl_detect_in(dl_detect_out),
        .origin(origin[6]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_6),
        .out_chan_dep_data(out_chan_dep_data_6),
        .token_out_vec(token_out_vec_6),
        .dl_detect_out(dl_in_vec[6]));

    assign proc_6_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_lsc_i_U0.grp_top_strm_copy_12_1_4096_4096_s_fu_182.grp_top_strm_copy_12_1_4096_4096_Pipeline_cols_loop_fu_64.strm_dgain_out_i84_blk_n);
    assign proc_6_data_PIPO_blk[0] = 1'b0;
    assign proc_6_start_FIFO_blk[0] = 1'b0;
    assign proc_6_TLF_FIFO_blk[0] = 1'b0;
    assign proc_6_input_sync_blk[0] = 1'b0;
    assign proc_6_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_6[0] = dl_detect_out ? proc_dep_vld_vec_6_reg[0] : (proc_6_data_FIFO_blk[0] | proc_6_data_PIPO_blk[0] | proc_6_start_FIFO_blk[0] | proc_6_TLF_FIFO_blk[0] | proc_6_input_sync_blk[0] | proc_6_output_sync_blk[0]);
    assign proc_6_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_lsc_i_U0.grp_top_strm_copy_12_1_4096_4096_s_fu_182.grp_top_strm_copy_12_1_4096_4096_Pipeline_cols_loop_fu_64.strm_lsc_out_i9_blk_n) | (~grp_top_pipeline_fu_600.top_lsc_i_U0.width_c91_blk_n) | (~grp_top_pipeline_fu_600.top_lsc_i_U0.height_c105_blk_n);
    assign proc_6_data_PIPO_blk[1] = 1'b0;
    assign proc_6_start_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_strm_copy2_12_1_4096_4096_U0_U.if_full_n & grp_top_pipeline_fu_600.top_lsc_i_U0.ap_start & ~grp_top_pipeline_fu_600.top_lsc_i_U0.real_start & (trans_in_cnt_1 == trans_out_cnt_1) & ~grp_top_pipeline_fu_600.start_for_top_strm_copy2_12_1_4096_4096_U0_U.if_read);
    assign proc_6_TLF_FIFO_blk[1] = 1'b0;
    assign proc_6_input_sync_blk[1] = 1'b0;
    assign proc_6_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_6[1] = dl_detect_out ? proc_dep_vld_vec_6_reg[1] : (proc_6_data_FIFO_blk[1] | proc_6_data_PIPO_blk[1] | proc_6_start_FIFO_blk[1] | proc_6_TLF_FIFO_blk[1] | proc_6_input_sync_blk[1] | proc_6_output_sync_blk[1]);
    assign proc_6_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_lsc_i_U0.bayer_c_blk_n) | (~grp_top_pipeline_fu_600.top_lsc_i_U0.enable_c111_blk_n);
    assign proc_6_data_PIPO_blk[2] = 1'b0;
    assign proc_6_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_demosaic_i_U0_U.if_full_n & grp_top_pipeline_fu_600.top_lsc_i_U0.ap_start & ~grp_top_pipeline_fu_600.top_lsc_i_U0.real_start & (trans_in_cnt_1 == trans_out_cnt_1) & ~grp_top_pipeline_fu_600.start_for_top_demosaic_i_U0_U.if_read);
    assign proc_6_TLF_FIFO_blk[2] = 1'b0;
    assign proc_6_input_sync_blk[2] = 1'b0;
    assign proc_6_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_6[2] = dl_detect_out ? proc_dep_vld_vec_6_reg[2] : (proc_6_data_FIFO_blk[2] | proc_6_data_PIPO_blk[2] | proc_6_start_FIFO_blk[2] | proc_6_TLF_FIFO_blk[2] | proc_6_input_sync_blk[2] | proc_6_output_sync_blk[2]);
    assign proc_6_data_FIFO_blk[3] = 1'b0;
    assign proc_6_data_PIPO_blk[3] = 1'b0;
    assign proc_6_start_FIFO_blk[3] = 1'b0;
    assign proc_6_TLF_FIFO_blk[3] = 1'b0;
    assign proc_6_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_lsc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready);
    assign proc_6_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_6[3] = dl_detect_out ? proc_dep_vld_vec_6_reg[3] : (proc_6_data_FIFO_blk[3] | proc_6_data_PIPO_blk[3] | proc_6_start_FIFO_blk[3] | proc_6_TLF_FIFO_blk[3] | proc_6_input_sync_blk[3] | proc_6_output_sync_blk[3]);
    assign proc_6_data_FIFO_blk[4] = 1'b0;
    assign proc_6_data_PIPO_blk[4] = 1'b0;
    assign proc_6_start_FIFO_blk[4] = 1'b0;
    assign proc_6_TLF_FIFO_blk[4] = 1'b0;
    assign proc_6_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_lsc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_6_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_6[4] = dl_detect_out ? proc_dep_vld_vec_6_reg[4] : (proc_6_data_FIFO_blk[4] | proc_6_data_PIPO_blk[4] | proc_6_start_FIFO_blk[4] | proc_6_TLF_FIFO_blk[4] | proc_6_input_sync_blk[4] | proc_6_output_sync_blk[4]);
    assign proc_6_data_FIFO_blk[5] = 1'b0;
    assign proc_6_data_PIPO_blk[5] = 1'b0;
    assign proc_6_start_FIFO_blk[5] = 1'b0;
    assign proc_6_TLF_FIFO_blk[5] = 1'b0;
    assign proc_6_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_lsc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_6_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_6[5] = dl_detect_out ? proc_dep_vld_vec_6_reg[5] : (proc_6_data_FIFO_blk[5] | proc_6_data_PIPO_blk[5] | proc_6_start_FIFO_blk[5] | proc_6_TLF_FIFO_blk[5] | proc_6_input_sync_blk[5] | proc_6_output_sync_blk[5]);
    assign proc_6_data_FIFO_blk[6] = 1'b0;
    assign proc_6_data_PIPO_blk[6] = 1'b0;
    assign proc_6_start_FIFO_blk[6] = 1'b0;
    assign proc_6_TLF_FIFO_blk[6] = 1'b0;
    assign proc_6_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_lsc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_6_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_6[6] = dl_detect_out ? proc_dep_vld_vec_6_reg[6] : (proc_6_data_FIFO_blk[6] | proc_6_data_PIPO_blk[6] | proc_6_start_FIFO_blk[6] | proc_6_TLF_FIFO_blk[6] | proc_6_input_sync_blk[6] | proc_6_output_sync_blk[6]);
    assign proc_6_data_FIFO_blk[7] = 1'b0;
    assign proc_6_data_PIPO_blk[7] = 1'b0;
    assign proc_6_start_FIFO_blk[7] = 1'b0;
    assign proc_6_TLF_FIFO_blk[7] = 1'b0;
    assign proc_6_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_lsc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_6_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_6[7] = dl_detect_out ? proc_dep_vld_vec_6_reg[7] : (proc_6_data_FIFO_blk[7] | proc_6_data_PIPO_blk[7] | proc_6_start_FIFO_blk[7] | proc_6_TLF_FIFO_blk[7] | proc_6_input_sync_blk[7] | proc_6_output_sync_blk[7]);
    assign proc_6_data_FIFO_blk[8] = 1'b0;
    assign proc_6_data_PIPO_blk[8] = 1'b0;
    assign proc_6_start_FIFO_blk[8] = 1'b0;
    assign proc_6_TLF_FIFO_blk[8] = 1'b0;
    assign proc_6_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_lsc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_6_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_6[8] = dl_detect_out ? proc_dep_vld_vec_6_reg[8] : (proc_6_data_FIFO_blk[8] | proc_6_data_PIPO_blk[8] | proc_6_start_FIFO_blk[8] | proc_6_TLF_FIFO_blk[8] | proc_6_input_sync_blk[8] | proc_6_output_sync_blk[8]);
    assign proc_6_data_FIFO_blk[9] = 1'b0;
    assign proc_6_data_PIPO_blk[9] = 1'b0;
    assign proc_6_start_FIFO_blk[9] = 1'b0;
    assign proc_6_TLF_FIFO_blk[9] = 1'b0;
    assign proc_6_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_lsc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_6_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_6[9] = dl_detect_out ? proc_dep_vld_vec_6_reg[9] : (proc_6_data_FIFO_blk[9] | proc_6_data_PIPO_blk[9] | proc_6_start_FIFO_blk[9] | proc_6_TLF_FIFO_blk[9] | proc_6_input_sync_blk[9] | proc_6_output_sync_blk[9]);
    assign proc_6_data_FIFO_blk[10] = 1'b0;
    assign proc_6_data_PIPO_blk[10] = 1'b0;
    assign proc_6_start_FIFO_blk[10] = 1'b0;
    assign proc_6_TLF_FIFO_blk[10] = 1'b0;
    assign proc_6_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_lsc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_6_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_6[10] = dl_detect_out ? proc_dep_vld_vec_6_reg[10] : (proc_6_data_FIFO_blk[10] | proc_6_data_PIPO_blk[10] | proc_6_start_FIFO_blk[10] | proc_6_TLF_FIFO_blk[10] | proc_6_input_sync_blk[10] | proc_6_output_sync_blk[10]);
    assign proc_6_data_FIFO_blk[11] = 1'b0;
    assign proc_6_data_PIPO_blk[11] = 1'b0;
    assign proc_6_start_FIFO_blk[11] = 1'b0;
    assign proc_6_TLF_FIFO_blk[11] = 1'b0;
    assign proc_6_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_lsc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_6_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_6[11] = dl_detect_out ? proc_dep_vld_vec_6_reg[11] : (proc_6_data_FIFO_blk[11] | proc_6_data_PIPO_blk[11] | proc_6_start_FIFO_blk[11] | proc_6_TLF_FIFO_blk[11] | proc_6_input_sync_blk[11] | proc_6_output_sync_blk[11]);
    assign proc_6_data_FIFO_blk[12] = 1'b0;
    assign proc_6_data_PIPO_blk[12] = 1'b0;
    assign proc_6_start_FIFO_blk[12] = 1'b0;
    assign proc_6_TLF_FIFO_blk[12] = 1'b0;
    assign proc_6_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_lsc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_6_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_6[12] = dl_detect_out ? proc_dep_vld_vec_6_reg[12] : (proc_6_data_FIFO_blk[12] | proc_6_data_PIPO_blk[12] | proc_6_start_FIFO_blk[12] | proc_6_TLF_FIFO_blk[12] | proc_6_input_sync_blk[12] | proc_6_output_sync_blk[12]);
    assign proc_6_data_FIFO_blk[13] = 1'b0;
    assign proc_6_data_PIPO_blk[13] = 1'b0;
    assign proc_6_start_FIFO_blk[13] = 1'b0;
    assign proc_6_TLF_FIFO_blk[13] = 1'b0;
    assign proc_6_input_sync_blk[13] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_lsc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_6_output_sync_blk[13] = 1'b0;
    assign proc_dep_vld_vec_6[13] = dl_detect_out ? proc_dep_vld_vec_6_reg[13] : (proc_6_data_FIFO_blk[13] | proc_6_data_PIPO_blk[13] | proc_6_start_FIFO_blk[13] | proc_6_TLF_FIFO_blk[13] | proc_6_input_sync_blk[13] | proc_6_output_sync_blk[13]);
    assign proc_6_data_FIFO_blk[14] = 1'b0;
    assign proc_6_data_PIPO_blk[14] = 1'b0;
    assign proc_6_start_FIFO_blk[14] = 1'b0;
    assign proc_6_TLF_FIFO_blk[14] = 1'b0;
    assign proc_6_input_sync_blk[14] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_lsc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready);
    assign proc_6_output_sync_blk[14] = 1'b0;
    assign proc_dep_vld_vec_6[14] = dl_detect_out ? proc_dep_vld_vec_6_reg[14] : (proc_6_data_FIFO_blk[14] | proc_6_data_PIPO_blk[14] | proc_6_start_FIFO_blk[14] | proc_6_TLF_FIFO_blk[14] | proc_6_input_sync_blk[14] | proc_6_output_sync_blk[14]);
    assign proc_6_data_FIFO_blk[15] = 1'b0;
    assign proc_6_data_PIPO_blk[15] = 1'b0;
    assign proc_6_start_FIFO_blk[15] = 1'b0;
    assign proc_6_TLF_FIFO_blk[15] = 1'b0;
    assign proc_6_input_sync_blk[15] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_lsc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_6_output_sync_blk[15] = 1'b0;
    assign proc_dep_vld_vec_6[15] = dl_detect_out ? proc_dep_vld_vec_6_reg[15] : (proc_6_data_FIFO_blk[15] | proc_6_data_PIPO_blk[15] | proc_6_start_FIFO_blk[15] | proc_6_TLF_FIFO_blk[15] | proc_6_input_sync_blk[15] | proc_6_output_sync_blk[15]);
    assign proc_6_data_FIFO_blk[16] = 1'b0;
    assign proc_6_data_PIPO_blk[16] = 1'b0;
    assign proc_6_start_FIFO_blk[16] = 1'b0;
    assign proc_6_TLF_FIFO_blk[16] = 1'b0;
    assign proc_6_input_sync_blk[16] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready & grp_top_pipeline_fu_600.top_lsc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready);
    assign proc_6_output_sync_blk[16] = 1'b0;
    assign proc_dep_vld_vec_6[16] = dl_detect_out ? proc_dep_vld_vec_6_reg[16] : (proc_6_data_FIFO_blk[16] | proc_6_data_PIPO_blk[16] | proc_6_start_FIFO_blk[16] | proc_6_TLF_FIFO_blk[16] | proc_6_input_sync_blk[16] | proc_6_output_sync_blk[16]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_6_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_6_reg <= proc_dep_vld_vec_6;
        end
    end
    assign in_chan_dep_vld_vec_6[0] = dep_chan_vld_0_6;
    assign in_chan_dep_data_vec_6[35 : 0] = dep_chan_data_0_6;
    assign token_in_vec_6[0] = token_0_6;
    assign in_chan_dep_vld_vec_6[1] = dep_chan_vld_1_6;
    assign in_chan_dep_data_vec_6[71 : 36] = dep_chan_data_1_6;
    assign token_in_vec_6[1] = token_1_6;
    assign in_chan_dep_vld_vec_6[2] = dep_chan_vld_3_6;
    assign in_chan_dep_data_vec_6[107 : 72] = dep_chan_data_3_6;
    assign token_in_vec_6[2] = token_3_6;
    assign in_chan_dep_vld_vec_6[3] = dep_chan_vld_4_6;
    assign in_chan_dep_data_vec_6[143 : 108] = dep_chan_data_4_6;
    assign token_in_vec_6[3] = token_4_6;
    assign in_chan_dep_vld_vec_6[4] = dep_chan_vld_5_6;
    assign in_chan_dep_data_vec_6[179 : 144] = dep_chan_data_5_6;
    assign token_in_vec_6[4] = token_5_6;
    assign in_chan_dep_vld_vec_6[5] = dep_chan_vld_7_6;
    assign in_chan_dep_data_vec_6[215 : 180] = dep_chan_data_7_6;
    assign token_in_vec_6[5] = token_7_6;
    assign in_chan_dep_vld_vec_6[6] = dep_chan_vld_8_6;
    assign in_chan_dep_data_vec_6[251 : 216] = dep_chan_data_8_6;
    assign token_in_vec_6[6] = token_8_6;
    assign in_chan_dep_vld_vec_6[7] = dep_chan_vld_9_6;
    assign in_chan_dep_data_vec_6[287 : 252] = dep_chan_data_9_6;
    assign token_in_vec_6[7] = token_9_6;
    assign in_chan_dep_vld_vec_6[8] = dep_chan_vld_11_6;
    assign in_chan_dep_data_vec_6[323 : 288] = dep_chan_data_11_6;
    assign token_in_vec_6[8] = token_11_6;
    assign in_chan_dep_vld_vec_6[9] = dep_chan_vld_12_6;
    assign in_chan_dep_data_vec_6[359 : 324] = dep_chan_data_12_6;
    assign token_in_vec_6[9] = token_12_6;
    assign in_chan_dep_vld_vec_6[10] = dep_chan_vld_13_6;
    assign in_chan_dep_data_vec_6[395 : 360] = dep_chan_data_13_6;
    assign token_in_vec_6[10] = token_13_6;
    assign in_chan_dep_vld_vec_6[11] = dep_chan_vld_15_6;
    assign in_chan_dep_data_vec_6[431 : 396] = dep_chan_data_15_6;
    assign token_in_vec_6[11] = token_15_6;
    assign in_chan_dep_vld_vec_6[12] = dep_chan_vld_18_6;
    assign in_chan_dep_data_vec_6[467 : 432] = dep_chan_data_18_6;
    assign token_in_vec_6[12] = token_18_6;
    assign in_chan_dep_vld_vec_6[13] = dep_chan_vld_25_6;
    assign in_chan_dep_data_vec_6[503 : 468] = dep_chan_data_25_6;
    assign token_in_vec_6[13] = token_25_6;
    assign in_chan_dep_vld_vec_6[14] = dep_chan_vld_27_6;
    assign in_chan_dep_data_vec_6[539 : 504] = dep_chan_data_27_6;
    assign token_in_vec_6[14] = token_27_6;
    assign in_chan_dep_vld_vec_6[15] = dep_chan_vld_30_6;
    assign in_chan_dep_data_vec_6[575 : 540] = dep_chan_data_30_6;
    assign token_in_vec_6[15] = token_30_6;
    assign in_chan_dep_vld_vec_6[16] = dep_chan_vld_32_6;
    assign in_chan_dep_data_vec_6[611 : 576] = dep_chan_data_32_6;
    assign token_in_vec_6[16] = token_32_6;
    assign dep_chan_vld_6_5 = out_chan_dep_vld_vec_6[0];
    assign dep_chan_data_6_5 = out_chan_dep_data_6;
    assign token_6_5 = token_out_vec_6[0];
    assign dep_chan_vld_6_7 = out_chan_dep_vld_vec_6[1];
    assign dep_chan_data_6_7 = out_chan_dep_data_6;
    assign token_6_7 = token_out_vec_6[1];
    assign dep_chan_vld_6_9 = out_chan_dep_vld_vec_6[2];
    assign dep_chan_data_6_9 = out_chan_dep_data_6;
    assign token_6_9 = token_out_vec_6[2];
    assign dep_chan_vld_6_0 = out_chan_dep_vld_vec_6[3];
    assign dep_chan_data_6_0 = out_chan_dep_data_6;
    assign token_6_0 = token_out_vec_6[3];
    assign dep_chan_vld_6_1 = out_chan_dep_vld_vec_6[4];
    assign dep_chan_data_6_1 = out_chan_dep_data_6;
    assign token_6_1 = token_out_vec_6[4];
    assign dep_chan_vld_6_3 = out_chan_dep_vld_vec_6[5];
    assign dep_chan_data_6_3 = out_chan_dep_data_6;
    assign token_6_3 = token_out_vec_6[5];
    assign dep_chan_vld_6_4 = out_chan_dep_vld_vec_6[6];
    assign dep_chan_data_6_4 = out_chan_dep_data_6;
    assign token_6_4 = token_out_vec_6[6];
    assign dep_chan_vld_6_8 = out_chan_dep_vld_vec_6[7];
    assign dep_chan_data_6_8 = out_chan_dep_data_6;
    assign token_6_8 = token_out_vec_6[7];
    assign dep_chan_vld_6_11 = out_chan_dep_vld_vec_6[8];
    assign dep_chan_data_6_11 = out_chan_dep_data_6;
    assign token_6_11 = token_out_vec_6[8];
    assign dep_chan_vld_6_12 = out_chan_dep_vld_vec_6[9];
    assign dep_chan_data_6_12 = out_chan_dep_data_6;
    assign token_6_12 = token_out_vec_6[9];
    assign dep_chan_vld_6_13 = out_chan_dep_vld_vec_6[10];
    assign dep_chan_data_6_13 = out_chan_dep_data_6;
    assign token_6_13 = token_out_vec_6[10];
    assign dep_chan_vld_6_15 = out_chan_dep_vld_vec_6[11];
    assign dep_chan_data_6_15 = out_chan_dep_data_6;
    assign token_6_15 = token_out_vec_6[11];
    assign dep_chan_vld_6_18 = out_chan_dep_vld_vec_6[12];
    assign dep_chan_data_6_18 = out_chan_dep_data_6;
    assign token_6_18 = token_out_vec_6[12];
    assign dep_chan_vld_6_25 = out_chan_dep_vld_vec_6[13];
    assign dep_chan_data_6_25 = out_chan_dep_data_6;
    assign token_6_25 = token_out_vec_6[13];
    assign dep_chan_vld_6_27 = out_chan_dep_vld_vec_6[14];
    assign dep_chan_data_6_27 = out_chan_dep_data_6;
    assign token_6_27 = token_out_vec_6[14];
    assign dep_chan_vld_6_30 = out_chan_dep_vld_vec_6[15];
    assign dep_chan_data_6_30 = out_chan_dep_data_6;
    assign token_6_30 = token_out_vec_6[15];
    assign dep_chan_vld_6_32 = out_chan_dep_vld_vec_6[16];
    assign dep_chan_data_6_32 = out_chan_dep_data_6;
    assign token_6_32 = token_out_vec_6[16];

    // Process: grp_top_pipeline_fu_600.top_strm_copy2_12_1_4096_4096_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 7, 3, 3) cisp_lite_hls_deadlock_detect_unit_7 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_7),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_7),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_7),
        .token_in_vec(token_in_vec_7),
        .dl_detect_in(dl_detect_out),
        .origin(origin[7]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_7),
        .out_chan_dep_data(out_chan_dep_data_7),
        .token_out_vec(token_out_vec_7),
        .dl_detect_out(dl_in_vec[7]));

    assign proc_7_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_copy2_12_1_4096_4096_U0.grp_top_strm_copy2_12_1_4096_4096_Pipeline_cols_loop_fu_98.strm_lsc_out_i9_blk_n) | (~grp_top_pipeline_fu_600.top_strm_copy2_12_1_4096_4096_U0.width_blk_n) | (~grp_top_pipeline_fu_600.top_strm_copy2_12_1_4096_4096_U0.height_blk_n);
    assign proc_7_data_PIPO_blk[0] = 1'b0;
    assign proc_7_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_strm_copy2_12_1_4096_4096_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_strm_copy2_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_strm_copy2_12_1_4096_4096_U0_U.if_write);
    assign proc_7_TLF_FIFO_blk[0] = 1'b0;
    assign proc_7_input_sync_blk[0] = 1'b0;
    assign proc_7_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_7[0] = dl_detect_out ? proc_dep_vld_vec_7_reg[0] : (proc_7_data_FIFO_blk[0] | proc_7_data_PIPO_blk[0] | proc_7_start_FIFO_blk[0] | proc_7_TLF_FIFO_blk[0] | proc_7_input_sync_blk[0] | proc_7_output_sync_blk[0]);
    assign proc_7_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_copy2_12_1_4096_4096_U0.grp_top_strm_copy2_12_1_4096_4096_Pipeline_cols_loop_fu_98.strm_lsc_out_copy_i10_blk_n) | (~grp_top_pipeline_fu_600.top_strm_copy2_12_1_4096_4096_U0.width_c90_blk_n) | (~grp_top_pipeline_fu_600.top_strm_copy2_12_1_4096_4096_U0.height_c104_blk_n);
    assign proc_7_data_PIPO_blk[1] = 1'b0;
    assign proc_7_start_FIFO_blk[1] = 1'b0;
    assign proc_7_TLF_FIFO_blk[1] = 1'b0;
    assign proc_7_input_sync_blk[1] = 1'b0;
    assign proc_7_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_7[1] = dl_detect_out ? proc_dep_vld_vec_7_reg[1] : (proc_7_data_FIFO_blk[1] | proc_7_data_PIPO_blk[1] | proc_7_start_FIFO_blk[1] | proc_7_TLF_FIFO_blk[1] | proc_7_input_sync_blk[1] | proc_7_output_sync_blk[1]);
    assign proc_7_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_copy2_12_1_4096_4096_U0.grp_top_strm_copy2_12_1_4096_4096_Pipeline_cols_loop_fu_98.strm_stat_ae_in_i11_blk_n);
    assign proc_7_data_PIPO_blk[2] = 1'b0;
    assign proc_7_start_FIFO_blk[2] = 1'b0;
    assign proc_7_TLF_FIFO_blk[2] = 1'b0;
    assign proc_7_input_sync_blk[2] = 1'b0;
    assign proc_7_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_7[2] = dl_detect_out ? proc_dep_vld_vec_7_reg[2] : (proc_7_data_FIFO_blk[2] | proc_7_data_PIPO_blk[2] | proc_7_start_FIFO_blk[2] | proc_7_TLF_FIFO_blk[2] | proc_7_input_sync_blk[2] | proc_7_output_sync_blk[2]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_7_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_7_reg <= proc_dep_vld_vec_7;
        end
    end
    assign in_chan_dep_vld_vec_7[0] = dep_chan_vld_6_7;
    assign in_chan_dep_data_vec_7[35 : 0] = dep_chan_data_6_7;
    assign token_in_vec_7[0] = token_6_7;
    assign in_chan_dep_vld_vec_7[1] = dep_chan_vld_8_7;
    assign in_chan_dep_data_vec_7[71 : 36] = dep_chan_data_8_7;
    assign token_in_vec_7[1] = token_8_7;
    assign in_chan_dep_vld_vec_7[2] = dep_chan_vld_9_7;
    assign in_chan_dep_data_vec_7[107 : 72] = dep_chan_data_9_7;
    assign token_in_vec_7[2] = token_9_7;
    assign dep_chan_vld_7_6 = out_chan_dep_vld_vec_7[0];
    assign dep_chan_data_7_6 = out_chan_dep_data_7;
    assign token_7_6 = token_out_vec_7[0];
    assign dep_chan_vld_7_9 = out_chan_dep_vld_vec_7[1];
    assign dep_chan_data_7_9 = out_chan_dep_data_7;
    assign token_7_9 = token_out_vec_7[1];
    assign dep_chan_vld_7_8 = out_chan_dep_vld_vec_7[2];
    assign dep_chan_data_7_8 = out_chan_dep_data_7;
    assign token_7_8 = token_out_vec_7[2];

    // Process: grp_top_pipeline_fu_600.top_stat_ae_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 8, 17, 17) cisp_lite_hls_deadlock_detect_unit_8 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_8),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_8),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_8),
        .token_in_vec(token_in_vec_8),
        .dl_detect_in(dl_detect_out),
        .origin(origin[8]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_8),
        .out_chan_dep_data(out_chan_dep_data_8),
        .token_out_vec(token_out_vec_8),
        .dl_detect_out(dl_in_vec[8]));

    assign proc_8_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_stat_ae_i_U0.grp_cisp_stat_ae_12_1_4096_4096_36_8_s_fu_88.grp_cisp_stat_ae_12_1_4096_4096_36_8_Pipeline_cols_loop_fu_351.strm_stat_ae_in_i11_blk_n);
    assign proc_8_data_PIPO_blk[0] = 1'b0;
    assign proc_8_start_FIFO_blk[0] = 1'b0;
    assign proc_8_TLF_FIFO_blk[0] = 1'b0;
    assign proc_8_input_sync_blk[0] = 1'b0;
    assign proc_8_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_8[0] = dl_detect_out ? proc_dep_vld_vec_8_reg[0] : (proc_8_data_FIFO_blk[0] | proc_8_data_PIPO_blk[0] | proc_8_start_FIFO_blk[0] | proc_8_TLF_FIFO_blk[0] | proc_8_input_sync_blk[0] | proc_8_output_sync_blk[0]);
    assign proc_8_data_FIFO_blk[1] = 1'b0;
    assign proc_8_data_PIPO_blk[1] = 1'b0;
    assign proc_8_start_FIFO_blk[1] = 1'b0;
    assign proc_8_TLF_FIFO_blk[1] = 1'b0;
    assign proc_8_input_sync_blk[1] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready);
    assign proc_8_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_8[1] = dl_detect_out ? proc_dep_vld_vec_8_reg[1] : (proc_8_data_FIFO_blk[1] | proc_8_data_PIPO_blk[1] | proc_8_start_FIFO_blk[1] | proc_8_TLF_FIFO_blk[1] | proc_8_input_sync_blk[1] | proc_8_output_sync_blk[1]);
    assign proc_8_data_FIFO_blk[2] = 1'b0;
    assign proc_8_data_PIPO_blk[2] = 1'b0;
    assign proc_8_start_FIFO_blk[2] = 1'b0;
    assign proc_8_TLF_FIFO_blk[2] = 1'b0;
    assign proc_8_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_8_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_8[2] = dl_detect_out ? proc_dep_vld_vec_8_reg[2] : (proc_8_data_FIFO_blk[2] | proc_8_data_PIPO_blk[2] | proc_8_start_FIFO_blk[2] | proc_8_TLF_FIFO_blk[2] | proc_8_input_sync_blk[2] | proc_8_output_sync_blk[2]);
    assign proc_8_data_FIFO_blk[3] = 1'b0;
    assign proc_8_data_PIPO_blk[3] = 1'b0;
    assign proc_8_start_FIFO_blk[3] = 1'b0;
    assign proc_8_TLF_FIFO_blk[3] = 1'b0;
    assign proc_8_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_8_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_8[3] = dl_detect_out ? proc_dep_vld_vec_8_reg[3] : (proc_8_data_FIFO_blk[3] | proc_8_data_PIPO_blk[3] | proc_8_start_FIFO_blk[3] | proc_8_TLF_FIFO_blk[3] | proc_8_input_sync_blk[3] | proc_8_output_sync_blk[3]);
    assign proc_8_data_FIFO_blk[4] = 1'b0;
    assign proc_8_data_PIPO_blk[4] = 1'b0;
    assign proc_8_start_FIFO_blk[4] = 1'b0;
    assign proc_8_TLF_FIFO_blk[4] = 1'b0;
    assign proc_8_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_8_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_8[4] = dl_detect_out ? proc_dep_vld_vec_8_reg[4] : (proc_8_data_FIFO_blk[4] | proc_8_data_PIPO_blk[4] | proc_8_start_FIFO_blk[4] | proc_8_TLF_FIFO_blk[4] | proc_8_input_sync_blk[4] | proc_8_output_sync_blk[4]);
    assign proc_8_data_FIFO_blk[5] = 1'b0;
    assign proc_8_data_PIPO_blk[5] = 1'b0;
    assign proc_8_start_FIFO_blk[5] = 1'b0;
    assign proc_8_TLF_FIFO_blk[5] = 1'b0;
    assign proc_8_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready);
    assign proc_8_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_8[5] = dl_detect_out ? proc_dep_vld_vec_8_reg[5] : (proc_8_data_FIFO_blk[5] | proc_8_data_PIPO_blk[5] | proc_8_start_FIFO_blk[5] | proc_8_TLF_FIFO_blk[5] | proc_8_input_sync_blk[5] | proc_8_output_sync_blk[5]);
    assign proc_8_data_FIFO_blk[6] = 1'b0;
    assign proc_8_data_PIPO_blk[6] = 1'b0;
    assign proc_8_start_FIFO_blk[6] = 1'b0;
    assign proc_8_TLF_FIFO_blk[6] = 1'b0;
    assign proc_8_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_8_output_sync_blk[6] = 1'b0 | (ap_done_reg_0 & grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_done & ~grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_done);
    assign proc_dep_vld_vec_8[6] = dl_detect_out ? proc_dep_vld_vec_8_reg[6] : (proc_8_data_FIFO_blk[6] | proc_8_data_PIPO_blk[6] | proc_8_start_FIFO_blk[6] | proc_8_TLF_FIFO_blk[6] | proc_8_input_sync_blk[6] | proc_8_output_sync_blk[6]);
    assign proc_8_data_FIFO_blk[7] = 1'b0;
    assign proc_8_data_PIPO_blk[7] = 1'b0;
    assign proc_8_start_FIFO_blk[7] = 1'b0;
    assign proc_8_TLF_FIFO_blk[7] = 1'b0;
    assign proc_8_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_8_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_8[7] = dl_detect_out ? proc_dep_vld_vec_8_reg[7] : (proc_8_data_FIFO_blk[7] | proc_8_data_PIPO_blk[7] | proc_8_start_FIFO_blk[7] | proc_8_TLF_FIFO_blk[7] | proc_8_input_sync_blk[7] | proc_8_output_sync_blk[7]);
    assign proc_8_data_FIFO_blk[8] = 1'b0;
    assign proc_8_data_PIPO_blk[8] = 1'b0;
    assign proc_8_start_FIFO_blk[8] = 1'b0;
    assign proc_8_TLF_FIFO_blk[8] = 1'b0;
    assign proc_8_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_8_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_8[8] = dl_detect_out ? proc_dep_vld_vec_8_reg[8] : (proc_8_data_FIFO_blk[8] | proc_8_data_PIPO_blk[8] | proc_8_start_FIFO_blk[8] | proc_8_TLF_FIFO_blk[8] | proc_8_input_sync_blk[8] | proc_8_output_sync_blk[8]);
    assign proc_8_data_FIFO_blk[9] = 1'b0;
    assign proc_8_data_PIPO_blk[9] = 1'b0;
    assign proc_8_start_FIFO_blk[9] = 1'b0;
    assign proc_8_TLF_FIFO_blk[9] = 1'b0;
    assign proc_8_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_8_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_8[9] = dl_detect_out ? proc_dep_vld_vec_8_reg[9] : (proc_8_data_FIFO_blk[9] | proc_8_data_PIPO_blk[9] | proc_8_start_FIFO_blk[9] | proc_8_TLF_FIFO_blk[9] | proc_8_input_sync_blk[9] | proc_8_output_sync_blk[9]);
    assign proc_8_data_FIFO_blk[10] = 1'b0;
    assign proc_8_data_PIPO_blk[10] = 1'b0;
    assign proc_8_start_FIFO_blk[10] = 1'b0;
    assign proc_8_TLF_FIFO_blk[10] = 1'b0;
    assign proc_8_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_8_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_8[10] = dl_detect_out ? proc_dep_vld_vec_8_reg[10] : (proc_8_data_FIFO_blk[10] | proc_8_data_PIPO_blk[10] | proc_8_start_FIFO_blk[10] | proc_8_TLF_FIFO_blk[10] | proc_8_input_sync_blk[10] | proc_8_output_sync_blk[10]);
    assign proc_8_data_FIFO_blk[11] = 1'b0;
    assign proc_8_data_PIPO_blk[11] = 1'b0;
    assign proc_8_start_FIFO_blk[11] = 1'b0;
    assign proc_8_TLF_FIFO_blk[11] = 1'b0;
    assign proc_8_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_8_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_8[11] = dl_detect_out ? proc_dep_vld_vec_8_reg[11] : (proc_8_data_FIFO_blk[11] | proc_8_data_PIPO_blk[11] | proc_8_start_FIFO_blk[11] | proc_8_TLF_FIFO_blk[11] | proc_8_input_sync_blk[11] | proc_8_output_sync_blk[11]);
    assign proc_8_data_FIFO_blk[12] = 1'b0;
    assign proc_8_data_PIPO_blk[12] = 1'b0;
    assign proc_8_start_FIFO_blk[12] = 1'b0;
    assign proc_8_TLF_FIFO_blk[12] = 1'b0;
    assign proc_8_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready);
    assign proc_8_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_8[12] = dl_detect_out ? proc_dep_vld_vec_8_reg[12] : (proc_8_data_FIFO_blk[12] | proc_8_data_PIPO_blk[12] | proc_8_start_FIFO_blk[12] | proc_8_TLF_FIFO_blk[12] | proc_8_input_sync_blk[12] | proc_8_output_sync_blk[12]);
    assign proc_8_data_FIFO_blk[13] = 1'b0;
    assign proc_8_data_PIPO_blk[13] = 1'b0;
    assign proc_8_start_FIFO_blk[13] = 1'b0;
    assign proc_8_TLF_FIFO_blk[13] = 1'b0;
    assign proc_8_input_sync_blk[13] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_8_output_sync_blk[13] = 1'b0;
    assign proc_dep_vld_vec_8[13] = dl_detect_out ? proc_dep_vld_vec_8_reg[13] : (proc_8_data_FIFO_blk[13] | proc_8_data_PIPO_blk[13] | proc_8_start_FIFO_blk[13] | proc_8_TLF_FIFO_blk[13] | proc_8_input_sync_blk[13] | proc_8_output_sync_blk[13]);
    assign proc_8_data_FIFO_blk[14] = 1'b0;
    assign proc_8_data_PIPO_blk[14] = 1'b0;
    assign proc_8_start_FIFO_blk[14] = 1'b0;
    assign proc_8_TLF_FIFO_blk[14] = 1'b0;
    assign proc_8_input_sync_blk[14] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready);
    assign proc_8_output_sync_blk[14] = 1'b0;
    assign proc_dep_vld_vec_8[14] = dl_detect_out ? proc_dep_vld_vec_8_reg[14] : (proc_8_data_FIFO_blk[14] | proc_8_data_PIPO_blk[14] | proc_8_start_FIFO_blk[14] | proc_8_TLF_FIFO_blk[14] | proc_8_input_sync_blk[14] | proc_8_output_sync_blk[14]);
    assign proc_8_data_FIFO_blk[15] = 1'b0;
    assign proc_8_data_PIPO_blk[15] = 1'b0;
    assign proc_8_start_FIFO_blk[15] = 1'b0;
    assign proc_8_TLF_FIFO_blk[15] = 1'b0;
    assign proc_8_input_sync_blk[15] = 1'b0;
    assign proc_8_output_sync_blk[15] = 1'b0 | (ap_done_reg_0 & grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_done & ~grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_U0.ap_done);
    assign proc_dep_vld_vec_8[15] = dl_detect_out ? proc_dep_vld_vec_8_reg[15] : (proc_8_data_FIFO_blk[15] | proc_8_data_PIPO_blk[15] | proc_8_start_FIFO_blk[15] | proc_8_TLF_FIFO_blk[15] | proc_8_input_sync_blk[15] | proc_8_output_sync_blk[15]);
    assign proc_8_data_FIFO_blk[16] = 1'b0;
    assign proc_8_data_PIPO_blk[16] = 1'b0;
    assign proc_8_start_FIFO_blk[16] = 1'b0;
    assign proc_8_TLF_FIFO_blk[16] = 1'b0;
    assign proc_8_input_sync_blk[16] = 1'b0;
    assign proc_8_output_sync_blk[16] = 1'b0 | (ap_done_reg_0 & grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_done & ~grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_7_U0.ap_done);
    assign proc_dep_vld_vec_8[16] = dl_detect_out ? proc_dep_vld_vec_8_reg[16] : (proc_8_data_FIFO_blk[16] | proc_8_data_PIPO_blk[16] | proc_8_start_FIFO_blk[16] | proc_8_TLF_FIFO_blk[16] | proc_8_input_sync_blk[16] | proc_8_output_sync_blk[16]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_8_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_8_reg <= proc_dep_vld_vec_8;
        end
    end
    assign in_chan_dep_vld_vec_8[0] = dep_chan_vld_0_8;
    assign in_chan_dep_data_vec_8[35 : 0] = dep_chan_data_0_8;
    assign token_in_vec_8[0] = token_0_8;
    assign in_chan_dep_vld_vec_8[1] = dep_chan_vld_1_8;
    assign in_chan_dep_data_vec_8[71 : 36] = dep_chan_data_1_8;
    assign token_in_vec_8[1] = token_1_8;
    assign in_chan_dep_vld_vec_8[2] = dep_chan_vld_3_8;
    assign in_chan_dep_data_vec_8[107 : 72] = dep_chan_data_3_8;
    assign token_in_vec_8[2] = token_3_8;
    assign in_chan_dep_vld_vec_8[3] = dep_chan_vld_4_8;
    assign in_chan_dep_data_vec_8[143 : 108] = dep_chan_data_4_8;
    assign token_in_vec_8[3] = token_4_8;
    assign in_chan_dep_vld_vec_8[4] = dep_chan_vld_6_8;
    assign in_chan_dep_data_vec_8[179 : 144] = dep_chan_data_6_8;
    assign token_in_vec_8[4] = token_6_8;
    assign in_chan_dep_vld_vec_8[5] = dep_chan_vld_7_8;
    assign in_chan_dep_data_vec_8[215 : 180] = dep_chan_data_7_8;
    assign token_in_vec_8[5] = token_7_8;
    assign in_chan_dep_vld_vec_8[6] = dep_chan_vld_11_8;
    assign in_chan_dep_data_vec_8[251 : 216] = dep_chan_data_11_8;
    assign token_in_vec_8[6] = token_11_8;
    assign in_chan_dep_vld_vec_8[7] = dep_chan_vld_12_8;
    assign in_chan_dep_data_vec_8[287 : 252] = dep_chan_data_12_8;
    assign token_in_vec_8[7] = token_12_8;
    assign in_chan_dep_vld_vec_8[8] = dep_chan_vld_13_8;
    assign in_chan_dep_data_vec_8[323 : 288] = dep_chan_data_13_8;
    assign token_in_vec_8[8] = token_13_8;
    assign in_chan_dep_vld_vec_8[9] = dep_chan_vld_15_8;
    assign in_chan_dep_data_vec_8[359 : 324] = dep_chan_data_15_8;
    assign token_in_vec_8[9] = token_15_8;
    assign in_chan_dep_vld_vec_8[10] = dep_chan_vld_18_8;
    assign in_chan_dep_data_vec_8[395 : 360] = dep_chan_data_18_8;
    assign token_in_vec_8[10] = token_18_8;
    assign in_chan_dep_vld_vec_8[11] = dep_chan_vld_25_8;
    assign in_chan_dep_data_vec_8[431 : 396] = dep_chan_data_25_8;
    assign token_in_vec_8[11] = token_25_8;
    assign in_chan_dep_vld_vec_8[12] = dep_chan_vld_27_8;
    assign in_chan_dep_data_vec_8[467 : 432] = dep_chan_data_27_8;
    assign token_in_vec_8[12] = token_27_8;
    assign in_chan_dep_vld_vec_8[13] = dep_chan_vld_30_8;
    assign in_chan_dep_data_vec_8[503 : 468] = dep_chan_data_30_8;
    assign token_in_vec_8[13] = token_30_8;
    assign in_chan_dep_vld_vec_8[14] = dep_chan_vld_32_8;
    assign in_chan_dep_data_vec_8[539 : 504] = dep_chan_data_32_8;
    assign token_in_vec_8[14] = token_32_8;
    assign in_chan_dep_vld_vec_8[15] = dep_chan_vld_34_8;
    assign in_chan_dep_data_vec_8[575 : 540] = dep_chan_data_34_8;
    assign token_in_vec_8[15] = token_34_8;
    assign in_chan_dep_vld_vec_8[16] = dep_chan_vld_35_8;
    assign in_chan_dep_data_vec_8[611 : 576] = dep_chan_data_35_8;
    assign token_in_vec_8[16] = token_35_8;
    assign dep_chan_vld_8_7 = out_chan_dep_vld_vec_8[0];
    assign dep_chan_data_8_7 = out_chan_dep_data_8;
    assign token_8_7 = token_out_vec_8[0];
    assign dep_chan_vld_8_0 = out_chan_dep_vld_vec_8[1];
    assign dep_chan_data_8_0 = out_chan_dep_data_8;
    assign token_8_0 = token_out_vec_8[1];
    assign dep_chan_vld_8_1 = out_chan_dep_vld_vec_8[2];
    assign dep_chan_data_8_1 = out_chan_dep_data_8;
    assign token_8_1 = token_out_vec_8[2];
    assign dep_chan_vld_8_3 = out_chan_dep_vld_vec_8[3];
    assign dep_chan_data_8_3 = out_chan_dep_data_8;
    assign token_8_3 = token_out_vec_8[3];
    assign dep_chan_vld_8_4 = out_chan_dep_vld_vec_8[4];
    assign dep_chan_data_8_4 = out_chan_dep_data_8;
    assign token_8_4 = token_out_vec_8[4];
    assign dep_chan_vld_8_6 = out_chan_dep_vld_vec_8[5];
    assign dep_chan_data_8_6 = out_chan_dep_data_8;
    assign token_8_6 = token_out_vec_8[5];
    assign dep_chan_vld_8_11 = out_chan_dep_vld_vec_8[6];
    assign dep_chan_data_8_11 = out_chan_dep_data_8;
    assign token_8_11 = token_out_vec_8[6];
    assign dep_chan_vld_8_12 = out_chan_dep_vld_vec_8[7];
    assign dep_chan_data_8_12 = out_chan_dep_data_8;
    assign token_8_12 = token_out_vec_8[7];
    assign dep_chan_vld_8_13 = out_chan_dep_vld_vec_8[8];
    assign dep_chan_data_8_13 = out_chan_dep_data_8;
    assign token_8_13 = token_out_vec_8[8];
    assign dep_chan_vld_8_15 = out_chan_dep_vld_vec_8[9];
    assign dep_chan_data_8_15 = out_chan_dep_data_8;
    assign token_8_15 = token_out_vec_8[9];
    assign dep_chan_vld_8_18 = out_chan_dep_vld_vec_8[10];
    assign dep_chan_data_8_18 = out_chan_dep_data_8;
    assign token_8_18 = token_out_vec_8[10];
    assign dep_chan_vld_8_25 = out_chan_dep_vld_vec_8[11];
    assign dep_chan_data_8_25 = out_chan_dep_data_8;
    assign token_8_25 = token_out_vec_8[11];
    assign dep_chan_vld_8_27 = out_chan_dep_vld_vec_8[12];
    assign dep_chan_data_8_27 = out_chan_dep_data_8;
    assign token_8_27 = token_out_vec_8[12];
    assign dep_chan_vld_8_30 = out_chan_dep_vld_vec_8[13];
    assign dep_chan_data_8_30 = out_chan_dep_data_8;
    assign token_8_30 = token_out_vec_8[13];
    assign dep_chan_vld_8_32 = out_chan_dep_vld_vec_8[14];
    assign dep_chan_data_8_32 = out_chan_dep_data_8;
    assign token_8_32 = token_out_vec_8[14];
    assign dep_chan_vld_8_34 = out_chan_dep_vld_vec_8[15];
    assign dep_chan_data_8_34 = out_chan_dep_data_8;
    assign token_8_34 = token_out_vec_8[15];
    assign dep_chan_vld_8_35 = out_chan_dep_vld_vec_8[16];
    assign dep_chan_data_8_35 = out_chan_dep_data_8;
    assign token_8_35 = token_out_vec_8[16];

    // Process: grp_top_pipeline_fu_600.top_demosaic_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 9, 3, 3) cisp_lite_hls_deadlock_detect_unit_9 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_9),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_9),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_9),
        .token_in_vec(token_in_vec_9),
        .dl_detect_in(dl_detect_out),
        .origin(origin[9]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_9),
        .out_chan_dep_data(out_chan_dep_data_9),
        .token_out_vec(token_out_vec_9),
        .dl_detect_out(dl_in_vec[9]));

    assign proc_9_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_demosaic_i_U0.enable_blk_n) | (~grp_top_pipeline_fu_600.top_demosaic_i_U0.bayer_blk_n);
    assign proc_9_data_PIPO_blk[0] = 1'b0;
    assign proc_9_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_demosaic_i_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_demosaic_i_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_demosaic_i_U0_U.if_write);
    assign proc_9_TLF_FIFO_blk[0] = 1'b0;
    assign proc_9_input_sync_blk[0] = 1'b0;
    assign proc_9_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_9[0] = dl_detect_out ? proc_dep_vld_vec_9_reg[0] : (proc_9_data_FIFO_blk[0] | proc_9_data_PIPO_blk[0] | proc_9_start_FIFO_blk[0] | proc_9_TLF_FIFO_blk[0] | proc_9_input_sync_blk[0] | proc_9_output_sync_blk[0]);
    assign proc_9_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_demosaic_i_U0.grp_top_strm_chn_copy3_12_1_4096_4096_s_fu_92.grp_top_strm_chn_copy3_12_1_4096_4096_Pipeline_cols_loop_fu_64.strm_lsc_out_copy_i10_blk_n) | (~grp_top_pipeline_fu_600.top_demosaic_i_U0.width_blk_n) | (~grp_top_pipeline_fu_600.top_demosaic_i_U0.height_blk_n);
    assign proc_9_data_PIPO_blk[1] = 1'b0;
    assign proc_9_start_FIFO_blk[1] = 1'b0;
    assign proc_9_TLF_FIFO_blk[1] = 1'b0;
    assign proc_9_input_sync_blk[1] = 1'b0;
    assign proc_9_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_9[1] = dl_detect_out ? proc_dep_vld_vec_9_reg[1] : (proc_9_data_FIFO_blk[1] | proc_9_data_PIPO_blk[1] | proc_9_start_FIFO_blk[1] | proc_9_TLF_FIFO_blk[1] | proc_9_input_sync_blk[1] | proc_9_output_sync_blk[1]);
    assign proc_9_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_demosaic_i_U0.grp_top_strm_chn_copy3_12_1_4096_4096_s_fu_92.grp_top_strm_chn_copy3_12_1_4096_4096_Pipeline_cols_loop_fu_64.strm_demosaic_out_i12_blk_n) | (~grp_top_pipeline_fu_600.top_demosaic_i_U0.width_c89_blk_n) | (~grp_top_pipeline_fu_600.top_demosaic_i_U0.height_c103_blk_n);
    assign proc_9_data_PIPO_blk[2] = 1'b0;
    assign proc_9_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_strm_copy2_36_1_4096_4096_U0_U.if_full_n & grp_top_pipeline_fu_600.top_demosaic_i_U0.ap_start & ~grp_top_pipeline_fu_600.top_demosaic_i_U0.real_start & (trans_in_cnt_2 == trans_out_cnt_2) & ~grp_top_pipeline_fu_600.start_for_top_strm_copy2_36_1_4096_4096_U0_U.if_read);
    assign proc_9_TLF_FIFO_blk[2] = 1'b0;
    assign proc_9_input_sync_blk[2] = 1'b0;
    assign proc_9_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_9[2] = dl_detect_out ? proc_dep_vld_vec_9_reg[2] : (proc_9_data_FIFO_blk[2] | proc_9_data_PIPO_blk[2] | proc_9_start_FIFO_blk[2] | proc_9_TLF_FIFO_blk[2] | proc_9_input_sync_blk[2] | proc_9_output_sync_blk[2]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_9_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_9_reg <= proc_dep_vld_vec_9;
        end
    end
    assign in_chan_dep_vld_vec_9[0] = dep_chan_vld_6_9;
    assign in_chan_dep_data_vec_9[35 : 0] = dep_chan_data_6_9;
    assign token_in_vec_9[0] = token_6_9;
    assign in_chan_dep_vld_vec_9[1] = dep_chan_vld_7_9;
    assign in_chan_dep_data_vec_9[71 : 36] = dep_chan_data_7_9;
    assign token_in_vec_9[1] = token_7_9;
    assign in_chan_dep_vld_vec_9[2] = dep_chan_vld_10_9;
    assign in_chan_dep_data_vec_9[107 : 72] = dep_chan_data_10_9;
    assign token_in_vec_9[2] = token_10_9;
    assign dep_chan_vld_9_6 = out_chan_dep_vld_vec_9[0];
    assign dep_chan_data_9_6 = out_chan_dep_data_9;
    assign token_9_6 = token_out_vec_9[0];
    assign dep_chan_vld_9_7 = out_chan_dep_vld_vec_9[1];
    assign dep_chan_data_9_7 = out_chan_dep_data_9;
    assign token_9_7 = token_out_vec_9[1];
    assign dep_chan_vld_9_10 = out_chan_dep_vld_vec_9[2];
    assign dep_chan_data_9_10 = out_chan_dep_data_9;
    assign token_9_10 = token_out_vec_9[2];

    // Process: grp_top_pipeline_fu_600.top_strm_copy2_36_1_4096_4096_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 10, 3, 3) cisp_lite_hls_deadlock_detect_unit_10 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_10),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_10),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_10),
        .token_in_vec(token_in_vec_10),
        .dl_detect_in(dl_detect_out),
        .origin(origin[10]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_10),
        .out_chan_dep_data(out_chan_dep_data_10),
        .token_out_vec(token_out_vec_10),
        .dl_detect_out(dl_in_vec[10]));

    assign proc_10_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_copy2_36_1_4096_4096_U0.grp_top_strm_copy2_36_1_4096_4096_Pipeline_cols_loop_fu_76.strm_demosaic_out_i12_blk_n) | (~grp_top_pipeline_fu_600.top_strm_copy2_36_1_4096_4096_U0.width_blk_n) | (~grp_top_pipeline_fu_600.top_strm_copy2_36_1_4096_4096_U0.height_blk_n);
    assign proc_10_data_PIPO_blk[0] = 1'b0;
    assign proc_10_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_strm_copy2_36_1_4096_4096_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_strm_copy2_36_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_strm_copy2_36_1_4096_4096_U0_U.if_write);
    assign proc_10_TLF_FIFO_blk[0] = 1'b0;
    assign proc_10_input_sync_blk[0] = 1'b0;
    assign proc_10_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_10[0] = dl_detect_out ? proc_dep_vld_vec_10_reg[0] : (proc_10_data_FIFO_blk[0] | proc_10_data_PIPO_blk[0] | proc_10_start_FIFO_blk[0] | proc_10_TLF_FIFO_blk[0] | proc_10_input_sync_blk[0] | proc_10_output_sync_blk[0]);
    assign proc_10_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_copy2_36_1_4096_4096_U0.grp_top_strm_copy2_36_1_4096_4096_Pipeline_cols_loop_fu_76.strm_demosaic_out_copy_i13_blk_n);
    assign proc_10_data_PIPO_blk[1] = 1'b0;
    assign proc_10_start_FIFO_blk[1] = 1'b0;
    assign proc_10_TLF_FIFO_blk[1] = 1'b0;
    assign proc_10_input_sync_blk[1] = 1'b0;
    assign proc_10_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_10[1] = dl_detect_out ? proc_dep_vld_vec_10_reg[1] : (proc_10_data_FIFO_blk[1] | proc_10_data_PIPO_blk[1] | proc_10_start_FIFO_blk[1] | proc_10_TLF_FIFO_blk[1] | proc_10_input_sync_blk[1] | proc_10_output_sync_blk[1]);
    assign proc_10_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_copy2_36_1_4096_4096_U0.grp_top_strm_copy2_36_1_4096_4096_Pipeline_cols_loop_fu_76.strm_stat_awb_in_i14_blk_n);
    assign proc_10_data_PIPO_blk[2] = 1'b0;
    assign proc_10_start_FIFO_blk[2] = 1'b0;
    assign proc_10_TLF_FIFO_blk[2] = 1'b0;
    assign proc_10_input_sync_blk[2] = 1'b0;
    assign proc_10_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_10[2] = dl_detect_out ? proc_dep_vld_vec_10_reg[2] : (proc_10_data_FIFO_blk[2] | proc_10_data_PIPO_blk[2] | proc_10_start_FIFO_blk[2] | proc_10_TLF_FIFO_blk[2] | proc_10_input_sync_blk[2] | proc_10_output_sync_blk[2]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_10_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_10_reg <= proc_dep_vld_vec_10;
        end
    end
    assign in_chan_dep_vld_vec_10[0] = dep_chan_vld_9_10;
    assign in_chan_dep_data_vec_10[35 : 0] = dep_chan_data_9_10;
    assign token_in_vec_10[0] = token_9_10;
    assign in_chan_dep_vld_vec_10[1] = dep_chan_vld_11_10;
    assign in_chan_dep_data_vec_10[71 : 36] = dep_chan_data_11_10;
    assign token_in_vec_10[1] = token_11_10;
    assign in_chan_dep_vld_vec_10[2] = dep_chan_vld_12_10;
    assign in_chan_dep_data_vec_10[107 : 72] = dep_chan_data_12_10;
    assign token_in_vec_10[2] = token_12_10;
    assign dep_chan_vld_10_9 = out_chan_dep_vld_vec_10[0];
    assign dep_chan_data_10_9 = out_chan_dep_data_10;
    assign token_10_9 = token_out_vec_10[0];
    assign dep_chan_vld_10_12 = out_chan_dep_vld_vec_10[1];
    assign dep_chan_data_10_12 = out_chan_dep_data_10;
    assign token_10_12 = token_out_vec_10[1];
    assign dep_chan_vld_10_11 = out_chan_dep_vld_vec_10[2];
    assign dep_chan_data_10_11 = out_chan_dep_data_10;
    assign token_10_11 = token_out_vec_10[2];

    // Process: grp_top_pipeline_fu_600.top_stat_awb_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 11, 17, 17) cisp_lite_hls_deadlock_detect_unit_11 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_11),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_11),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_11),
        .token_in_vec(token_in_vec_11),
        .dl_detect_in(dl_detect_out),
        .origin(origin[11]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_11),
        .out_chan_dep_data(out_chan_dep_data_11),
        .token_out_vec(token_out_vec_11),
        .dl_detect_out(dl_in_vec[11]));

    assign proc_11_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_stat_awb_i_U0.grp_cisp_stat_awb_12_1_4096_4096_36_s_fu_78.grp_cisp_stat_awb_12_1_4096_4096_36_Pipeline_cols_loop_fu_261.strm_stat_awb_in_i14_blk_n);
    assign proc_11_data_PIPO_blk[0] = 1'b0;
    assign proc_11_start_FIFO_blk[0] = 1'b0;
    assign proc_11_TLF_FIFO_blk[0] = 1'b0;
    assign proc_11_input_sync_blk[0] = 1'b0;
    assign proc_11_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_11[0] = dl_detect_out ? proc_dep_vld_vec_11_reg[0] : (proc_11_data_FIFO_blk[0] | proc_11_data_PIPO_blk[0] | proc_11_start_FIFO_blk[0] | proc_11_TLF_FIFO_blk[0] | proc_11_input_sync_blk[0] | proc_11_output_sync_blk[0]);
    assign proc_11_data_FIFO_blk[1] = 1'b0;
    assign proc_11_data_PIPO_blk[1] = 1'b0;
    assign proc_11_start_FIFO_blk[1] = 1'b0;
    assign proc_11_TLF_FIFO_blk[1] = 1'b0;
    assign proc_11_input_sync_blk[1] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready);
    assign proc_11_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_11[1] = dl_detect_out ? proc_dep_vld_vec_11_reg[1] : (proc_11_data_FIFO_blk[1] | proc_11_data_PIPO_blk[1] | proc_11_start_FIFO_blk[1] | proc_11_TLF_FIFO_blk[1] | proc_11_input_sync_blk[1] | proc_11_output_sync_blk[1]);
    assign proc_11_data_FIFO_blk[2] = 1'b0;
    assign proc_11_data_PIPO_blk[2] = 1'b0;
    assign proc_11_start_FIFO_blk[2] = 1'b0;
    assign proc_11_TLF_FIFO_blk[2] = 1'b0;
    assign proc_11_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_11_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_11[2] = dl_detect_out ? proc_dep_vld_vec_11_reg[2] : (proc_11_data_FIFO_blk[2] | proc_11_data_PIPO_blk[2] | proc_11_start_FIFO_blk[2] | proc_11_TLF_FIFO_blk[2] | proc_11_input_sync_blk[2] | proc_11_output_sync_blk[2]);
    assign proc_11_data_FIFO_blk[3] = 1'b0;
    assign proc_11_data_PIPO_blk[3] = 1'b0;
    assign proc_11_start_FIFO_blk[3] = 1'b0;
    assign proc_11_TLF_FIFO_blk[3] = 1'b0;
    assign proc_11_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_11_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_11[3] = dl_detect_out ? proc_dep_vld_vec_11_reg[3] : (proc_11_data_FIFO_blk[3] | proc_11_data_PIPO_blk[3] | proc_11_start_FIFO_blk[3] | proc_11_TLF_FIFO_blk[3] | proc_11_input_sync_blk[3] | proc_11_output_sync_blk[3]);
    assign proc_11_data_FIFO_blk[4] = 1'b0;
    assign proc_11_data_PIPO_blk[4] = 1'b0;
    assign proc_11_start_FIFO_blk[4] = 1'b0;
    assign proc_11_TLF_FIFO_blk[4] = 1'b0;
    assign proc_11_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_11_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_11[4] = dl_detect_out ? proc_dep_vld_vec_11_reg[4] : (proc_11_data_FIFO_blk[4] | proc_11_data_PIPO_blk[4] | proc_11_start_FIFO_blk[4] | proc_11_TLF_FIFO_blk[4] | proc_11_input_sync_blk[4] | proc_11_output_sync_blk[4]);
    assign proc_11_data_FIFO_blk[5] = 1'b0;
    assign proc_11_data_PIPO_blk[5] = 1'b0;
    assign proc_11_start_FIFO_blk[5] = 1'b0;
    assign proc_11_TLF_FIFO_blk[5] = 1'b0;
    assign proc_11_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready);
    assign proc_11_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_11[5] = dl_detect_out ? proc_dep_vld_vec_11_reg[5] : (proc_11_data_FIFO_blk[5] | proc_11_data_PIPO_blk[5] | proc_11_start_FIFO_blk[5] | proc_11_TLF_FIFO_blk[5] | proc_11_input_sync_blk[5] | proc_11_output_sync_blk[5]);
    assign proc_11_data_FIFO_blk[6] = 1'b0;
    assign proc_11_data_PIPO_blk[6] = 1'b0;
    assign proc_11_start_FIFO_blk[6] = 1'b0;
    assign proc_11_TLF_FIFO_blk[6] = 1'b0;
    assign proc_11_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_11_output_sync_blk[6] = 1'b0 | (ap_done_reg_1 & grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_done & ~grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_done);
    assign proc_dep_vld_vec_11[6] = dl_detect_out ? proc_dep_vld_vec_11_reg[6] : (proc_11_data_FIFO_blk[6] | proc_11_data_PIPO_blk[6] | proc_11_start_FIFO_blk[6] | proc_11_TLF_FIFO_blk[6] | proc_11_input_sync_blk[6] | proc_11_output_sync_blk[6]);
    assign proc_11_data_FIFO_blk[7] = 1'b0;
    assign proc_11_data_PIPO_blk[7] = 1'b0;
    assign proc_11_start_FIFO_blk[7] = 1'b0;
    assign proc_11_TLF_FIFO_blk[7] = 1'b0;
    assign proc_11_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_11_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_11[7] = dl_detect_out ? proc_dep_vld_vec_11_reg[7] : (proc_11_data_FIFO_blk[7] | proc_11_data_PIPO_blk[7] | proc_11_start_FIFO_blk[7] | proc_11_TLF_FIFO_blk[7] | proc_11_input_sync_blk[7] | proc_11_output_sync_blk[7]);
    assign proc_11_data_FIFO_blk[8] = 1'b0;
    assign proc_11_data_PIPO_blk[8] = 1'b0;
    assign proc_11_start_FIFO_blk[8] = 1'b0;
    assign proc_11_TLF_FIFO_blk[8] = 1'b0;
    assign proc_11_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_11_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_11[8] = dl_detect_out ? proc_dep_vld_vec_11_reg[8] : (proc_11_data_FIFO_blk[8] | proc_11_data_PIPO_blk[8] | proc_11_start_FIFO_blk[8] | proc_11_TLF_FIFO_blk[8] | proc_11_input_sync_blk[8] | proc_11_output_sync_blk[8]);
    assign proc_11_data_FIFO_blk[9] = 1'b0;
    assign proc_11_data_PIPO_blk[9] = 1'b0;
    assign proc_11_start_FIFO_blk[9] = 1'b0;
    assign proc_11_TLF_FIFO_blk[9] = 1'b0;
    assign proc_11_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_11_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_11[9] = dl_detect_out ? proc_dep_vld_vec_11_reg[9] : (proc_11_data_FIFO_blk[9] | proc_11_data_PIPO_blk[9] | proc_11_start_FIFO_blk[9] | proc_11_TLF_FIFO_blk[9] | proc_11_input_sync_blk[9] | proc_11_output_sync_blk[9]);
    assign proc_11_data_FIFO_blk[10] = 1'b0;
    assign proc_11_data_PIPO_blk[10] = 1'b0;
    assign proc_11_start_FIFO_blk[10] = 1'b0;
    assign proc_11_TLF_FIFO_blk[10] = 1'b0;
    assign proc_11_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_11_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_11[10] = dl_detect_out ? proc_dep_vld_vec_11_reg[10] : (proc_11_data_FIFO_blk[10] | proc_11_data_PIPO_blk[10] | proc_11_start_FIFO_blk[10] | proc_11_TLF_FIFO_blk[10] | proc_11_input_sync_blk[10] | proc_11_output_sync_blk[10]);
    assign proc_11_data_FIFO_blk[11] = 1'b0;
    assign proc_11_data_PIPO_blk[11] = 1'b0;
    assign proc_11_start_FIFO_blk[11] = 1'b0;
    assign proc_11_TLF_FIFO_blk[11] = 1'b0;
    assign proc_11_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_11_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_11[11] = dl_detect_out ? proc_dep_vld_vec_11_reg[11] : (proc_11_data_FIFO_blk[11] | proc_11_data_PIPO_blk[11] | proc_11_start_FIFO_blk[11] | proc_11_TLF_FIFO_blk[11] | proc_11_input_sync_blk[11] | proc_11_output_sync_blk[11]);
    assign proc_11_data_FIFO_blk[12] = 1'b0;
    assign proc_11_data_PIPO_blk[12] = 1'b0;
    assign proc_11_start_FIFO_blk[12] = 1'b0;
    assign proc_11_TLF_FIFO_blk[12] = 1'b0;
    assign proc_11_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready);
    assign proc_11_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_11[12] = dl_detect_out ? proc_dep_vld_vec_11_reg[12] : (proc_11_data_FIFO_blk[12] | proc_11_data_PIPO_blk[12] | proc_11_start_FIFO_blk[12] | proc_11_TLF_FIFO_blk[12] | proc_11_input_sync_blk[12] | proc_11_output_sync_blk[12]);
    assign proc_11_data_FIFO_blk[13] = 1'b0;
    assign proc_11_data_PIPO_blk[13] = 1'b0;
    assign proc_11_start_FIFO_blk[13] = 1'b0;
    assign proc_11_TLF_FIFO_blk[13] = 1'b0;
    assign proc_11_input_sync_blk[13] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_11_output_sync_blk[13] = 1'b0;
    assign proc_dep_vld_vec_11[13] = dl_detect_out ? proc_dep_vld_vec_11_reg[13] : (proc_11_data_FIFO_blk[13] | proc_11_data_PIPO_blk[13] | proc_11_start_FIFO_blk[13] | proc_11_TLF_FIFO_blk[13] | proc_11_input_sync_blk[13] | proc_11_output_sync_blk[13]);
    assign proc_11_data_FIFO_blk[14] = 1'b0;
    assign proc_11_data_PIPO_blk[14] = 1'b0;
    assign proc_11_start_FIFO_blk[14] = 1'b0;
    assign proc_11_TLF_FIFO_blk[14] = 1'b0;
    assign proc_11_input_sync_blk[14] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready);
    assign proc_11_output_sync_blk[14] = 1'b0;
    assign proc_dep_vld_vec_11[14] = dl_detect_out ? proc_dep_vld_vec_11_reg[14] : (proc_11_data_FIFO_blk[14] | proc_11_data_PIPO_blk[14] | proc_11_start_FIFO_blk[14] | proc_11_TLF_FIFO_blk[14] | proc_11_input_sync_blk[14] | proc_11_output_sync_blk[14]);
    assign proc_11_data_FIFO_blk[15] = 1'b0;
    assign proc_11_data_PIPO_blk[15] = 1'b0;
    assign proc_11_start_FIFO_blk[15] = 1'b0;
    assign proc_11_TLF_FIFO_blk[15] = 1'b0;
    assign proc_11_input_sync_blk[15] = 1'b0;
    assign proc_11_output_sync_blk[15] = 1'b0 | (ap_done_reg_1 & grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_done & ~grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_U0.ap_done);
    assign proc_dep_vld_vec_11[15] = dl_detect_out ? proc_dep_vld_vec_11_reg[15] : (proc_11_data_FIFO_blk[15] | proc_11_data_PIPO_blk[15] | proc_11_start_FIFO_blk[15] | proc_11_TLF_FIFO_blk[15] | proc_11_input_sync_blk[15] | proc_11_output_sync_blk[15]);
    assign proc_11_data_FIFO_blk[16] = 1'b0;
    assign proc_11_data_PIPO_blk[16] = 1'b0;
    assign proc_11_start_FIFO_blk[16] = 1'b0;
    assign proc_11_TLF_FIFO_blk[16] = 1'b0;
    assign proc_11_input_sync_blk[16] = 1'b0;
    assign proc_11_output_sync_blk[16] = 1'b0 | (ap_done_reg_1 & grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_done & ~grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_7_U0.ap_done);
    assign proc_dep_vld_vec_11[16] = dl_detect_out ? proc_dep_vld_vec_11_reg[16] : (proc_11_data_FIFO_blk[16] | proc_11_data_PIPO_blk[16] | proc_11_start_FIFO_blk[16] | proc_11_TLF_FIFO_blk[16] | proc_11_input_sync_blk[16] | proc_11_output_sync_blk[16]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_11_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_11_reg <= proc_dep_vld_vec_11;
        end
    end
    assign in_chan_dep_vld_vec_11[0] = dep_chan_vld_0_11;
    assign in_chan_dep_data_vec_11[35 : 0] = dep_chan_data_0_11;
    assign token_in_vec_11[0] = token_0_11;
    assign in_chan_dep_vld_vec_11[1] = dep_chan_vld_1_11;
    assign in_chan_dep_data_vec_11[71 : 36] = dep_chan_data_1_11;
    assign token_in_vec_11[1] = token_1_11;
    assign in_chan_dep_vld_vec_11[2] = dep_chan_vld_3_11;
    assign in_chan_dep_data_vec_11[107 : 72] = dep_chan_data_3_11;
    assign token_in_vec_11[2] = token_3_11;
    assign in_chan_dep_vld_vec_11[3] = dep_chan_vld_4_11;
    assign in_chan_dep_data_vec_11[143 : 108] = dep_chan_data_4_11;
    assign token_in_vec_11[3] = token_4_11;
    assign in_chan_dep_vld_vec_11[4] = dep_chan_vld_6_11;
    assign in_chan_dep_data_vec_11[179 : 144] = dep_chan_data_6_11;
    assign token_in_vec_11[4] = token_6_11;
    assign in_chan_dep_vld_vec_11[5] = dep_chan_vld_8_11;
    assign in_chan_dep_data_vec_11[215 : 180] = dep_chan_data_8_11;
    assign token_in_vec_11[5] = token_8_11;
    assign in_chan_dep_vld_vec_11[6] = dep_chan_vld_10_11;
    assign in_chan_dep_data_vec_11[251 : 216] = dep_chan_data_10_11;
    assign token_in_vec_11[6] = token_10_11;
    assign in_chan_dep_vld_vec_11[7] = dep_chan_vld_12_11;
    assign in_chan_dep_data_vec_11[287 : 252] = dep_chan_data_12_11;
    assign token_in_vec_11[7] = token_12_11;
    assign in_chan_dep_vld_vec_11[8] = dep_chan_vld_13_11;
    assign in_chan_dep_data_vec_11[323 : 288] = dep_chan_data_13_11;
    assign token_in_vec_11[8] = token_13_11;
    assign in_chan_dep_vld_vec_11[9] = dep_chan_vld_15_11;
    assign in_chan_dep_data_vec_11[359 : 324] = dep_chan_data_15_11;
    assign token_in_vec_11[9] = token_15_11;
    assign in_chan_dep_vld_vec_11[10] = dep_chan_vld_18_11;
    assign in_chan_dep_data_vec_11[395 : 360] = dep_chan_data_18_11;
    assign token_in_vec_11[10] = token_18_11;
    assign in_chan_dep_vld_vec_11[11] = dep_chan_vld_25_11;
    assign in_chan_dep_data_vec_11[431 : 396] = dep_chan_data_25_11;
    assign token_in_vec_11[11] = token_25_11;
    assign in_chan_dep_vld_vec_11[12] = dep_chan_vld_27_11;
    assign in_chan_dep_data_vec_11[467 : 432] = dep_chan_data_27_11;
    assign token_in_vec_11[12] = token_27_11;
    assign in_chan_dep_vld_vec_11[13] = dep_chan_vld_30_11;
    assign in_chan_dep_data_vec_11[503 : 468] = dep_chan_data_30_11;
    assign token_in_vec_11[13] = token_30_11;
    assign in_chan_dep_vld_vec_11[14] = dep_chan_vld_32_11;
    assign in_chan_dep_data_vec_11[539 : 504] = dep_chan_data_32_11;
    assign token_in_vec_11[14] = token_32_11;
    assign in_chan_dep_vld_vec_11[15] = dep_chan_vld_34_11;
    assign in_chan_dep_data_vec_11[575 : 540] = dep_chan_data_34_11;
    assign token_in_vec_11[15] = token_34_11;
    assign in_chan_dep_vld_vec_11[16] = dep_chan_vld_35_11;
    assign in_chan_dep_data_vec_11[611 : 576] = dep_chan_data_35_11;
    assign token_in_vec_11[16] = token_35_11;
    assign dep_chan_vld_11_10 = out_chan_dep_vld_vec_11[0];
    assign dep_chan_data_11_10 = out_chan_dep_data_11;
    assign token_11_10 = token_out_vec_11[0];
    assign dep_chan_vld_11_0 = out_chan_dep_vld_vec_11[1];
    assign dep_chan_data_11_0 = out_chan_dep_data_11;
    assign token_11_0 = token_out_vec_11[1];
    assign dep_chan_vld_11_1 = out_chan_dep_vld_vec_11[2];
    assign dep_chan_data_11_1 = out_chan_dep_data_11;
    assign token_11_1 = token_out_vec_11[2];
    assign dep_chan_vld_11_3 = out_chan_dep_vld_vec_11[3];
    assign dep_chan_data_11_3 = out_chan_dep_data_11;
    assign token_11_3 = token_out_vec_11[3];
    assign dep_chan_vld_11_4 = out_chan_dep_vld_vec_11[4];
    assign dep_chan_data_11_4 = out_chan_dep_data_11;
    assign token_11_4 = token_out_vec_11[4];
    assign dep_chan_vld_11_6 = out_chan_dep_vld_vec_11[5];
    assign dep_chan_data_11_6 = out_chan_dep_data_11;
    assign token_11_6 = token_out_vec_11[5];
    assign dep_chan_vld_11_8 = out_chan_dep_vld_vec_11[6];
    assign dep_chan_data_11_8 = out_chan_dep_data_11;
    assign token_11_8 = token_out_vec_11[6];
    assign dep_chan_vld_11_12 = out_chan_dep_vld_vec_11[7];
    assign dep_chan_data_11_12 = out_chan_dep_data_11;
    assign token_11_12 = token_out_vec_11[7];
    assign dep_chan_vld_11_13 = out_chan_dep_vld_vec_11[8];
    assign dep_chan_data_11_13 = out_chan_dep_data_11;
    assign token_11_13 = token_out_vec_11[8];
    assign dep_chan_vld_11_15 = out_chan_dep_vld_vec_11[9];
    assign dep_chan_data_11_15 = out_chan_dep_data_11;
    assign token_11_15 = token_out_vec_11[9];
    assign dep_chan_vld_11_18 = out_chan_dep_vld_vec_11[10];
    assign dep_chan_data_11_18 = out_chan_dep_data_11;
    assign token_11_18 = token_out_vec_11[10];
    assign dep_chan_vld_11_25 = out_chan_dep_vld_vec_11[11];
    assign dep_chan_data_11_25 = out_chan_dep_data_11;
    assign token_11_25 = token_out_vec_11[11];
    assign dep_chan_vld_11_27 = out_chan_dep_vld_vec_11[12];
    assign dep_chan_data_11_27 = out_chan_dep_data_11;
    assign token_11_27 = token_out_vec_11[12];
    assign dep_chan_vld_11_30 = out_chan_dep_vld_vec_11[13];
    assign dep_chan_data_11_30 = out_chan_dep_data_11;
    assign token_11_30 = token_out_vec_11[13];
    assign dep_chan_vld_11_32 = out_chan_dep_vld_vec_11[14];
    assign dep_chan_data_11_32 = out_chan_dep_data_11;
    assign token_11_32 = token_out_vec_11[14];
    assign dep_chan_vld_11_34 = out_chan_dep_vld_vec_11[15];
    assign dep_chan_data_11_34 = out_chan_dep_data_11;
    assign token_11_34 = token_out_vec_11[15];
    assign dep_chan_vld_11_35 = out_chan_dep_vld_vec_11[16];
    assign dep_chan_data_11_35 = out_chan_dep_data_11;
    assign token_11_35 = token_out_vec_11[16];

    // Process: grp_top_pipeline_fu_600.top_wb_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 12, 15, 15) cisp_lite_hls_deadlock_detect_unit_12 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_12),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_12),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_12),
        .token_in_vec(token_in_vec_12),
        .dl_detect_in(dl_detect_out),
        .origin(origin[12]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_12),
        .out_chan_dep_data(out_chan_dep_data_12),
        .token_out_vec(token_out_vec_12),
        .dl_detect_out(dl_in_vec[12]));

    assign proc_12_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_wb_i_U0.grp_top_strm_copy_36_1_4096_4096_s_fu_64.grp_top_strm_copy_36_1_4096_4096_Pipeline_cols_loop_fu_64.strm_wb_out_i151_blk_n);
    assign proc_12_data_PIPO_blk[0] = 1'b0;
    assign proc_12_start_FIFO_blk[0] = 1'b0;
    assign proc_12_TLF_FIFO_blk[0] = 1'b0;
    assign proc_12_input_sync_blk[0] = 1'b0;
    assign proc_12_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_12[0] = dl_detect_out ? proc_dep_vld_vec_12_reg[0] : (proc_12_data_FIFO_blk[0] | proc_12_data_PIPO_blk[0] | proc_12_start_FIFO_blk[0] | proc_12_TLF_FIFO_blk[0] | proc_12_input_sync_blk[0] | proc_12_output_sync_blk[0]);
    assign proc_12_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_wb_i_U0.grp_top_strm_copy_36_1_4096_4096_s_fu_64.grp_top_strm_copy_36_1_4096_4096_Pipeline_cols_loop_fu_64.strm_ccm_out_i16_blk_n);
    assign proc_12_data_PIPO_blk[1] = 1'b0;
    assign proc_12_start_FIFO_blk[1] = 1'b0;
    assign proc_12_TLF_FIFO_blk[1] = 1'b0;
    assign proc_12_input_sync_blk[1] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_12_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_12[1] = dl_detect_out ? proc_dep_vld_vec_12_reg[1] : (proc_12_data_FIFO_blk[1] | proc_12_data_PIPO_blk[1] | proc_12_start_FIFO_blk[1] | proc_12_TLF_FIFO_blk[1] | proc_12_input_sync_blk[1] | proc_12_output_sync_blk[1]);
    assign proc_12_data_FIFO_blk[2] = 1'b0;
    assign proc_12_data_PIPO_blk[2] = 1'b0;
    assign proc_12_start_FIFO_blk[2] = 1'b0;
    assign proc_12_TLF_FIFO_blk[2] = 1'b0;
    assign proc_12_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready);
    assign proc_12_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_12[2] = dl_detect_out ? proc_dep_vld_vec_12_reg[2] : (proc_12_data_FIFO_blk[2] | proc_12_data_PIPO_blk[2] | proc_12_start_FIFO_blk[2] | proc_12_TLF_FIFO_blk[2] | proc_12_input_sync_blk[2] | proc_12_output_sync_blk[2]);
    assign proc_12_data_FIFO_blk[3] = 1'b0;
    assign proc_12_data_PIPO_blk[3] = 1'b0;
    assign proc_12_start_FIFO_blk[3] = 1'b0;
    assign proc_12_TLF_FIFO_blk[3] = 1'b0;
    assign proc_12_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_12_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_12[3] = dl_detect_out ? proc_dep_vld_vec_12_reg[3] : (proc_12_data_FIFO_blk[3] | proc_12_data_PIPO_blk[3] | proc_12_start_FIFO_blk[3] | proc_12_TLF_FIFO_blk[3] | proc_12_input_sync_blk[3] | proc_12_output_sync_blk[3]);
    assign proc_12_data_FIFO_blk[4] = 1'b0;
    assign proc_12_data_PIPO_blk[4] = 1'b0;
    assign proc_12_start_FIFO_blk[4] = 1'b0;
    assign proc_12_TLF_FIFO_blk[4] = 1'b0;
    assign proc_12_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_12_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_12[4] = dl_detect_out ? proc_dep_vld_vec_12_reg[4] : (proc_12_data_FIFO_blk[4] | proc_12_data_PIPO_blk[4] | proc_12_start_FIFO_blk[4] | proc_12_TLF_FIFO_blk[4] | proc_12_input_sync_blk[4] | proc_12_output_sync_blk[4]);
    assign proc_12_data_FIFO_blk[5] = 1'b0;
    assign proc_12_data_PIPO_blk[5] = 1'b0;
    assign proc_12_start_FIFO_blk[5] = 1'b0;
    assign proc_12_TLF_FIFO_blk[5] = 1'b0;
    assign proc_12_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_12_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_12[5] = dl_detect_out ? proc_dep_vld_vec_12_reg[5] : (proc_12_data_FIFO_blk[5] | proc_12_data_PIPO_blk[5] | proc_12_start_FIFO_blk[5] | proc_12_TLF_FIFO_blk[5] | proc_12_input_sync_blk[5] | proc_12_output_sync_blk[5]);
    assign proc_12_data_FIFO_blk[6] = 1'b0;
    assign proc_12_data_PIPO_blk[6] = 1'b0;
    assign proc_12_start_FIFO_blk[6] = 1'b0;
    assign proc_12_TLF_FIFO_blk[6] = 1'b0;
    assign proc_12_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready);
    assign proc_12_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_12[6] = dl_detect_out ? proc_dep_vld_vec_12_reg[6] : (proc_12_data_FIFO_blk[6] | proc_12_data_PIPO_blk[6] | proc_12_start_FIFO_blk[6] | proc_12_TLF_FIFO_blk[6] | proc_12_input_sync_blk[6] | proc_12_output_sync_blk[6]);
    assign proc_12_data_FIFO_blk[7] = 1'b0;
    assign proc_12_data_PIPO_blk[7] = 1'b0;
    assign proc_12_start_FIFO_blk[7] = 1'b0;
    assign proc_12_TLF_FIFO_blk[7] = 1'b0;
    assign proc_12_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_12_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_12[7] = dl_detect_out ? proc_dep_vld_vec_12_reg[7] : (proc_12_data_FIFO_blk[7] | proc_12_data_PIPO_blk[7] | proc_12_start_FIFO_blk[7] | proc_12_TLF_FIFO_blk[7] | proc_12_input_sync_blk[7] | proc_12_output_sync_blk[7]);
    assign proc_12_data_FIFO_blk[8] = 1'b0;
    assign proc_12_data_PIPO_blk[8] = 1'b0;
    assign proc_12_start_FIFO_blk[8] = 1'b0;
    assign proc_12_TLF_FIFO_blk[8] = 1'b0;
    assign proc_12_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_12_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_12[8] = dl_detect_out ? proc_dep_vld_vec_12_reg[8] : (proc_12_data_FIFO_blk[8] | proc_12_data_PIPO_blk[8] | proc_12_start_FIFO_blk[8] | proc_12_TLF_FIFO_blk[8] | proc_12_input_sync_blk[8] | proc_12_output_sync_blk[8]);
    assign proc_12_data_FIFO_blk[9] = 1'b0;
    assign proc_12_data_PIPO_blk[9] = 1'b0;
    assign proc_12_start_FIFO_blk[9] = 1'b0;
    assign proc_12_TLF_FIFO_blk[9] = 1'b0;
    assign proc_12_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_12_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_12[9] = dl_detect_out ? proc_dep_vld_vec_12_reg[9] : (proc_12_data_FIFO_blk[9] | proc_12_data_PIPO_blk[9] | proc_12_start_FIFO_blk[9] | proc_12_TLF_FIFO_blk[9] | proc_12_input_sync_blk[9] | proc_12_output_sync_blk[9]);
    assign proc_12_data_FIFO_blk[10] = 1'b0;
    assign proc_12_data_PIPO_blk[10] = 1'b0;
    assign proc_12_start_FIFO_blk[10] = 1'b0;
    assign proc_12_TLF_FIFO_blk[10] = 1'b0;
    assign proc_12_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_12_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_12[10] = dl_detect_out ? proc_dep_vld_vec_12_reg[10] : (proc_12_data_FIFO_blk[10] | proc_12_data_PIPO_blk[10] | proc_12_start_FIFO_blk[10] | proc_12_TLF_FIFO_blk[10] | proc_12_input_sync_blk[10] | proc_12_output_sync_blk[10]);
    assign proc_12_data_FIFO_blk[11] = 1'b0;
    assign proc_12_data_PIPO_blk[11] = 1'b0;
    assign proc_12_start_FIFO_blk[11] = 1'b0;
    assign proc_12_TLF_FIFO_blk[11] = 1'b0;
    assign proc_12_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_12_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_12[11] = dl_detect_out ? proc_dep_vld_vec_12_reg[11] : (proc_12_data_FIFO_blk[11] | proc_12_data_PIPO_blk[11] | proc_12_start_FIFO_blk[11] | proc_12_TLF_FIFO_blk[11] | proc_12_input_sync_blk[11] | proc_12_output_sync_blk[11]);
    assign proc_12_data_FIFO_blk[12] = 1'b0;
    assign proc_12_data_PIPO_blk[12] = 1'b0;
    assign proc_12_start_FIFO_blk[12] = 1'b0;
    assign proc_12_TLF_FIFO_blk[12] = 1'b0;
    assign proc_12_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready);
    assign proc_12_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_12[12] = dl_detect_out ? proc_dep_vld_vec_12_reg[12] : (proc_12_data_FIFO_blk[12] | proc_12_data_PIPO_blk[12] | proc_12_start_FIFO_blk[12] | proc_12_TLF_FIFO_blk[12] | proc_12_input_sync_blk[12] | proc_12_output_sync_blk[12]);
    assign proc_12_data_FIFO_blk[13] = 1'b0;
    assign proc_12_data_PIPO_blk[13] = 1'b0;
    assign proc_12_start_FIFO_blk[13] = 1'b0;
    assign proc_12_TLF_FIFO_blk[13] = 1'b0;
    assign proc_12_input_sync_blk[13] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_12_output_sync_blk[13] = 1'b0;
    assign proc_dep_vld_vec_12[13] = dl_detect_out ? proc_dep_vld_vec_12_reg[13] : (proc_12_data_FIFO_blk[13] | proc_12_data_PIPO_blk[13] | proc_12_start_FIFO_blk[13] | proc_12_TLF_FIFO_blk[13] | proc_12_input_sync_blk[13] | proc_12_output_sync_blk[13]);
    assign proc_12_data_FIFO_blk[14] = 1'b0;
    assign proc_12_data_PIPO_blk[14] = 1'b0;
    assign proc_12_start_FIFO_blk[14] = 1'b0;
    assign proc_12_TLF_FIFO_blk[14] = 1'b0;
    assign proc_12_input_sync_blk[14] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_600.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready);
    assign proc_12_output_sync_blk[14] = 1'b0;
    assign proc_dep_vld_vec_12[14] = dl_detect_out ? proc_dep_vld_vec_12_reg[14] : (proc_12_data_FIFO_blk[14] | proc_12_data_PIPO_blk[14] | proc_12_start_FIFO_blk[14] | proc_12_TLF_FIFO_blk[14] | proc_12_input_sync_blk[14] | proc_12_output_sync_blk[14]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_12_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_12_reg <= proc_dep_vld_vec_12;
        end
    end
    assign in_chan_dep_vld_vec_12[0] = dep_chan_vld_0_12;
    assign in_chan_dep_data_vec_12[35 : 0] = dep_chan_data_0_12;
    assign token_in_vec_12[0] = token_0_12;
    assign in_chan_dep_vld_vec_12[1] = dep_chan_vld_1_12;
    assign in_chan_dep_data_vec_12[71 : 36] = dep_chan_data_1_12;
    assign token_in_vec_12[1] = token_1_12;
    assign in_chan_dep_vld_vec_12[2] = dep_chan_vld_3_12;
    assign in_chan_dep_data_vec_12[107 : 72] = dep_chan_data_3_12;
    assign token_in_vec_12[2] = token_3_12;
    assign in_chan_dep_vld_vec_12[3] = dep_chan_vld_4_12;
    assign in_chan_dep_data_vec_12[143 : 108] = dep_chan_data_4_12;
    assign token_in_vec_12[3] = token_4_12;
    assign in_chan_dep_vld_vec_12[4] = dep_chan_vld_6_12;
    assign in_chan_dep_data_vec_12[179 : 144] = dep_chan_data_6_12;
    assign token_in_vec_12[4] = token_6_12;
    assign in_chan_dep_vld_vec_12[5] = dep_chan_vld_8_12;
    assign in_chan_dep_data_vec_12[215 : 180] = dep_chan_data_8_12;
    assign token_in_vec_12[5] = token_8_12;
    assign in_chan_dep_vld_vec_12[6] = dep_chan_vld_10_12;
    assign in_chan_dep_data_vec_12[251 : 216] = dep_chan_data_10_12;
    assign token_in_vec_12[6] = token_10_12;
    assign in_chan_dep_vld_vec_12[7] = dep_chan_vld_11_12;
    assign in_chan_dep_data_vec_12[287 : 252] = dep_chan_data_11_12;
    assign token_in_vec_12[7] = token_11_12;
    assign in_chan_dep_vld_vec_12[8] = dep_chan_vld_13_12;
    assign in_chan_dep_data_vec_12[323 : 288] = dep_chan_data_13_12;
    assign token_in_vec_12[8] = token_13_12;
    assign in_chan_dep_vld_vec_12[9] = dep_chan_vld_15_12;
    assign in_chan_dep_data_vec_12[359 : 324] = dep_chan_data_15_12;
    assign token_in_vec_12[9] = token_15_12;
    assign in_chan_dep_vld_vec_12[10] = dep_chan_vld_18_12;
    assign in_chan_dep_data_vec_12[395 : 360] = dep_chan_data_18_12;
    assign token_in_vec_12[10] = token_18_12;
    assign in_chan_dep_vld_vec_12[11] = dep_chan_vld_25_12;
    assign in_chan_dep_data_vec_12[431 : 396] = dep_chan_data_25_12;
    assign token_in_vec_12[11] = token_25_12;
    assign in_chan_dep_vld_vec_12[12] = dep_chan_vld_27_12;
    assign in_chan_dep_data_vec_12[467 : 432] = dep_chan_data_27_12;
    assign token_in_vec_12[12] = token_27_12;
    assign in_chan_dep_vld_vec_12[13] = dep_chan_vld_30_12;
    assign in_chan_dep_data_vec_12[503 : 468] = dep_chan_data_30_12;
    assign token_in_vec_12[13] = token_30_12;
    assign in_chan_dep_vld_vec_12[14] = dep_chan_vld_32_12;
    assign in_chan_dep_data_vec_12[539 : 504] = dep_chan_data_32_12;
    assign token_in_vec_12[14] = token_32_12;
    assign dep_chan_vld_12_10 = out_chan_dep_vld_vec_12[0];
    assign dep_chan_data_12_10 = out_chan_dep_data_12;
    assign token_12_10 = token_out_vec_12[0];
    assign dep_chan_vld_12_13 = out_chan_dep_vld_vec_12[1];
    assign dep_chan_data_12_13 = out_chan_dep_data_12;
    assign token_12_13 = token_out_vec_12[1];
    assign dep_chan_vld_12_0 = out_chan_dep_vld_vec_12[2];
    assign dep_chan_data_12_0 = out_chan_dep_data_12;
    assign token_12_0 = token_out_vec_12[2];
    assign dep_chan_vld_12_1 = out_chan_dep_vld_vec_12[3];
    assign dep_chan_data_12_1 = out_chan_dep_data_12;
    assign token_12_1 = token_out_vec_12[3];
    assign dep_chan_vld_12_3 = out_chan_dep_vld_vec_12[4];
    assign dep_chan_data_12_3 = out_chan_dep_data_12;
    assign token_12_3 = token_out_vec_12[4];
    assign dep_chan_vld_12_4 = out_chan_dep_vld_vec_12[5];
    assign dep_chan_data_12_4 = out_chan_dep_data_12;
    assign token_12_4 = token_out_vec_12[5];
    assign dep_chan_vld_12_6 = out_chan_dep_vld_vec_12[6];
    assign dep_chan_data_12_6 = out_chan_dep_data_12;
    assign token_12_6 = token_out_vec_12[6];
    assign dep_chan_vld_12_8 = out_chan_dep_vld_vec_12[7];
    assign dep_chan_data_12_8 = out_chan_dep_data_12;
    assign token_12_8 = token_out_vec_12[7];
    assign dep_chan_vld_12_11 = out_chan_dep_vld_vec_12[8];
    assign dep_chan_data_12_11 = out_chan_dep_data_12;
    assign token_12_11 = token_out_vec_12[8];
    assign dep_chan_vld_12_15 = out_chan_dep_vld_vec_12[9];
    assign dep_chan_data_12_15 = out_chan_dep_data_12;
    assign token_12_15 = token_out_vec_12[9];
    assign dep_chan_vld_12_18 = out_chan_dep_vld_vec_12[10];
    assign dep_chan_data_12_18 = out_chan_dep_data_12;
    assign token_12_18 = token_out_vec_12[10];
    assign dep_chan_vld_12_25 = out_chan_dep_vld_vec_12[11];
    assign dep_chan_data_12_25 = out_chan_dep_data_12;
    assign token_12_25 = token_out_vec_12[11];
    assign dep_chan_vld_12_27 = out_chan_dep_vld_vec_12[12];
    assign dep_chan_data_12_27 = out_chan_dep_data_12;
    assign token_12_27 = token_out_vec_12[12];
    assign dep_chan_vld_12_30 = out_chan_dep_vld_vec_12[13];
    assign dep_chan_data_12_30 = out_chan_dep_data_12;
    assign token_12_30 = token_out_vec_12[13];
    assign dep_chan_vld_12_32 = out_chan_dep_vld_vec_12[14];
    assign dep_chan_data_12_32 = out_chan_dep_data_12;
    assign token_12_32 = token_out_vec_12[14];

    // Process: grp_top_pipeline_fu_600.top_ccm_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 13, 15, 15) cisp_lite_hls_deadlock_detect_unit_13 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_13),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_13),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_13),
        .token_in_vec(token_in_vec_13),
        .dl_detect_in(dl_detect_out),
        .origin(origin[13]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_13),
        .out_chan_dep_data(out_chan_dep_data_13),
        .token_out_vec(token_out_vec_13),
        .dl_detect_out(dl_in_vec[13]));

    assign proc_13_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_ccm_i_U0.grp_top_strm_copy_36_1_4096_4096_s_fu_98.grp_top_strm_copy_36_1_4096_4096_Pipeline_cols_loop_fu_64.strm_wb_out_i151_blk_n);
    assign proc_13_data_PIPO_blk[0] = 1'b0;
    assign proc_13_start_FIFO_blk[0] = 1'b0;
    assign proc_13_TLF_FIFO_blk[0] = 1'b0;
    assign proc_13_input_sync_blk[0] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_13_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_13[0] = dl_detect_out ? proc_dep_vld_vec_13_reg[0] : (proc_13_data_FIFO_blk[0] | proc_13_data_PIPO_blk[0] | proc_13_start_FIFO_blk[0] | proc_13_TLF_FIFO_blk[0] | proc_13_input_sync_blk[0] | proc_13_output_sync_blk[0]);
    assign proc_13_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_ccm_i_U0.grp_top_strm_copy_36_1_4096_4096_s_fu_98.grp_top_strm_copy_36_1_4096_4096_Pipeline_cols_loop_fu_64.strm_ccm_out_i16_blk_n) | (~grp_top_pipeline_fu_600.top_ccm_i_U0.width_c88_blk_n) | (~grp_top_pipeline_fu_600.top_ccm_i_U0.height_c102_blk_n);
    assign proc_13_data_PIPO_blk[1] = 1'b0;
    assign proc_13_start_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_strm_chn_bits_cut_12_8_1_4096_4096_U0_U.if_full_n & grp_top_pipeline_fu_600.top_ccm_i_U0.ap_start & ~grp_top_pipeline_fu_600.top_ccm_i_U0.real_start & (trans_in_cnt_3 == trans_out_cnt_3) & ~grp_top_pipeline_fu_600.start_for_top_strm_chn_bits_cut_12_8_1_4096_4096_U0_U.if_read);
    assign proc_13_TLF_FIFO_blk[1] = 1'b0;
    assign proc_13_input_sync_blk[1] = 1'b0;
    assign proc_13_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_13[1] = dl_detect_out ? proc_dep_vld_vec_13_reg[1] : (proc_13_data_FIFO_blk[1] | proc_13_data_PIPO_blk[1] | proc_13_start_FIFO_blk[1] | proc_13_TLF_FIFO_blk[1] | proc_13_input_sync_blk[1] | proc_13_output_sync_blk[1]);
    assign proc_13_data_FIFO_blk[2] = 1'b0;
    assign proc_13_data_PIPO_blk[2] = 1'b0;
    assign proc_13_start_FIFO_blk[2] = 1'b0;
    assign proc_13_TLF_FIFO_blk[2] = 1'b0;
    assign proc_13_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready);
    assign proc_13_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_13[2] = dl_detect_out ? proc_dep_vld_vec_13_reg[2] : (proc_13_data_FIFO_blk[2] | proc_13_data_PIPO_blk[2] | proc_13_start_FIFO_blk[2] | proc_13_TLF_FIFO_blk[2] | proc_13_input_sync_blk[2] | proc_13_output_sync_blk[2]);
    assign proc_13_data_FIFO_blk[3] = 1'b0;
    assign proc_13_data_PIPO_blk[3] = 1'b0;
    assign proc_13_start_FIFO_blk[3] = 1'b0;
    assign proc_13_TLF_FIFO_blk[3] = 1'b0;
    assign proc_13_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_13_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_13[3] = dl_detect_out ? proc_dep_vld_vec_13_reg[3] : (proc_13_data_FIFO_blk[3] | proc_13_data_PIPO_blk[3] | proc_13_start_FIFO_blk[3] | proc_13_TLF_FIFO_blk[3] | proc_13_input_sync_blk[3] | proc_13_output_sync_blk[3]);
    assign proc_13_data_FIFO_blk[4] = 1'b0;
    assign proc_13_data_PIPO_blk[4] = 1'b0;
    assign proc_13_start_FIFO_blk[4] = 1'b0;
    assign proc_13_TLF_FIFO_blk[4] = 1'b0;
    assign proc_13_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_13_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_13[4] = dl_detect_out ? proc_dep_vld_vec_13_reg[4] : (proc_13_data_FIFO_blk[4] | proc_13_data_PIPO_blk[4] | proc_13_start_FIFO_blk[4] | proc_13_TLF_FIFO_blk[4] | proc_13_input_sync_blk[4] | proc_13_output_sync_blk[4]);
    assign proc_13_data_FIFO_blk[5] = 1'b0;
    assign proc_13_data_PIPO_blk[5] = 1'b0;
    assign proc_13_start_FIFO_blk[5] = 1'b0;
    assign proc_13_TLF_FIFO_blk[5] = 1'b0;
    assign proc_13_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_13_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_13[5] = dl_detect_out ? proc_dep_vld_vec_13_reg[5] : (proc_13_data_FIFO_blk[5] | proc_13_data_PIPO_blk[5] | proc_13_start_FIFO_blk[5] | proc_13_TLF_FIFO_blk[5] | proc_13_input_sync_blk[5] | proc_13_output_sync_blk[5]);
    assign proc_13_data_FIFO_blk[6] = 1'b0;
    assign proc_13_data_PIPO_blk[6] = 1'b0;
    assign proc_13_start_FIFO_blk[6] = 1'b0;
    assign proc_13_TLF_FIFO_blk[6] = 1'b0;
    assign proc_13_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready);
    assign proc_13_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_13[6] = dl_detect_out ? proc_dep_vld_vec_13_reg[6] : (proc_13_data_FIFO_blk[6] | proc_13_data_PIPO_blk[6] | proc_13_start_FIFO_blk[6] | proc_13_TLF_FIFO_blk[6] | proc_13_input_sync_blk[6] | proc_13_output_sync_blk[6]);
    assign proc_13_data_FIFO_blk[7] = 1'b0;
    assign proc_13_data_PIPO_blk[7] = 1'b0;
    assign proc_13_start_FIFO_blk[7] = 1'b0;
    assign proc_13_TLF_FIFO_blk[7] = 1'b0;
    assign proc_13_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_13_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_13[7] = dl_detect_out ? proc_dep_vld_vec_13_reg[7] : (proc_13_data_FIFO_blk[7] | proc_13_data_PIPO_blk[7] | proc_13_start_FIFO_blk[7] | proc_13_TLF_FIFO_blk[7] | proc_13_input_sync_blk[7] | proc_13_output_sync_blk[7]);
    assign proc_13_data_FIFO_blk[8] = 1'b0;
    assign proc_13_data_PIPO_blk[8] = 1'b0;
    assign proc_13_start_FIFO_blk[8] = 1'b0;
    assign proc_13_TLF_FIFO_blk[8] = 1'b0;
    assign proc_13_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_13_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_13[8] = dl_detect_out ? proc_dep_vld_vec_13_reg[8] : (proc_13_data_FIFO_blk[8] | proc_13_data_PIPO_blk[8] | proc_13_start_FIFO_blk[8] | proc_13_TLF_FIFO_blk[8] | proc_13_input_sync_blk[8] | proc_13_output_sync_blk[8]);
    assign proc_13_data_FIFO_blk[9] = 1'b0;
    assign proc_13_data_PIPO_blk[9] = 1'b0;
    assign proc_13_start_FIFO_blk[9] = 1'b0;
    assign proc_13_TLF_FIFO_blk[9] = 1'b0;
    assign proc_13_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_13_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_13[9] = dl_detect_out ? proc_dep_vld_vec_13_reg[9] : (proc_13_data_FIFO_blk[9] | proc_13_data_PIPO_blk[9] | proc_13_start_FIFO_blk[9] | proc_13_TLF_FIFO_blk[9] | proc_13_input_sync_blk[9] | proc_13_output_sync_blk[9]);
    assign proc_13_data_FIFO_blk[10] = 1'b0;
    assign proc_13_data_PIPO_blk[10] = 1'b0;
    assign proc_13_start_FIFO_blk[10] = 1'b0;
    assign proc_13_TLF_FIFO_blk[10] = 1'b0;
    assign proc_13_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_13_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_13[10] = dl_detect_out ? proc_dep_vld_vec_13_reg[10] : (proc_13_data_FIFO_blk[10] | proc_13_data_PIPO_blk[10] | proc_13_start_FIFO_blk[10] | proc_13_TLF_FIFO_blk[10] | proc_13_input_sync_blk[10] | proc_13_output_sync_blk[10]);
    assign proc_13_data_FIFO_blk[11] = 1'b0;
    assign proc_13_data_PIPO_blk[11] = 1'b0;
    assign proc_13_start_FIFO_blk[11] = 1'b0;
    assign proc_13_TLF_FIFO_blk[11] = 1'b0;
    assign proc_13_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_13_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_13[11] = dl_detect_out ? proc_dep_vld_vec_13_reg[11] : (proc_13_data_FIFO_blk[11] | proc_13_data_PIPO_blk[11] | proc_13_start_FIFO_blk[11] | proc_13_TLF_FIFO_blk[11] | proc_13_input_sync_blk[11] | proc_13_output_sync_blk[11]);
    assign proc_13_data_FIFO_blk[12] = 1'b0;
    assign proc_13_data_PIPO_blk[12] = 1'b0;
    assign proc_13_start_FIFO_blk[12] = 1'b0;
    assign proc_13_TLF_FIFO_blk[12] = 1'b0;
    assign proc_13_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready);
    assign proc_13_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_13[12] = dl_detect_out ? proc_dep_vld_vec_13_reg[12] : (proc_13_data_FIFO_blk[12] | proc_13_data_PIPO_blk[12] | proc_13_start_FIFO_blk[12] | proc_13_TLF_FIFO_blk[12] | proc_13_input_sync_blk[12] | proc_13_output_sync_blk[12]);
    assign proc_13_data_FIFO_blk[13] = 1'b0;
    assign proc_13_data_PIPO_blk[13] = 1'b0;
    assign proc_13_start_FIFO_blk[13] = 1'b0;
    assign proc_13_TLF_FIFO_blk[13] = 1'b0;
    assign proc_13_input_sync_blk[13] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_13_output_sync_blk[13] = 1'b0;
    assign proc_dep_vld_vec_13[13] = dl_detect_out ? proc_dep_vld_vec_13_reg[13] : (proc_13_data_FIFO_blk[13] | proc_13_data_PIPO_blk[13] | proc_13_start_FIFO_blk[13] | proc_13_TLF_FIFO_blk[13] | proc_13_input_sync_blk[13] | proc_13_output_sync_blk[13]);
    assign proc_13_data_FIFO_blk[14] = 1'b0;
    assign proc_13_data_PIPO_blk[14] = 1'b0;
    assign proc_13_start_FIFO_blk[14] = 1'b0;
    assign proc_13_TLF_FIFO_blk[14] = 1'b0;
    assign proc_13_input_sync_blk[14] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready);
    assign proc_13_output_sync_blk[14] = 1'b0;
    assign proc_dep_vld_vec_13[14] = dl_detect_out ? proc_dep_vld_vec_13_reg[14] : (proc_13_data_FIFO_blk[14] | proc_13_data_PIPO_blk[14] | proc_13_start_FIFO_blk[14] | proc_13_TLF_FIFO_blk[14] | proc_13_input_sync_blk[14] | proc_13_output_sync_blk[14]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_13_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_13_reg <= proc_dep_vld_vec_13;
        end
    end
    assign in_chan_dep_vld_vec_13[0] = dep_chan_vld_0_13;
    assign in_chan_dep_data_vec_13[35 : 0] = dep_chan_data_0_13;
    assign token_in_vec_13[0] = token_0_13;
    assign in_chan_dep_vld_vec_13[1] = dep_chan_vld_1_13;
    assign in_chan_dep_data_vec_13[71 : 36] = dep_chan_data_1_13;
    assign token_in_vec_13[1] = token_1_13;
    assign in_chan_dep_vld_vec_13[2] = dep_chan_vld_3_13;
    assign in_chan_dep_data_vec_13[107 : 72] = dep_chan_data_3_13;
    assign token_in_vec_13[2] = token_3_13;
    assign in_chan_dep_vld_vec_13[3] = dep_chan_vld_4_13;
    assign in_chan_dep_data_vec_13[143 : 108] = dep_chan_data_4_13;
    assign token_in_vec_13[3] = token_4_13;
    assign in_chan_dep_vld_vec_13[4] = dep_chan_vld_6_13;
    assign in_chan_dep_data_vec_13[179 : 144] = dep_chan_data_6_13;
    assign token_in_vec_13[4] = token_6_13;
    assign in_chan_dep_vld_vec_13[5] = dep_chan_vld_8_13;
    assign in_chan_dep_data_vec_13[215 : 180] = dep_chan_data_8_13;
    assign token_in_vec_13[5] = token_8_13;
    assign in_chan_dep_vld_vec_13[6] = dep_chan_vld_11_13;
    assign in_chan_dep_data_vec_13[251 : 216] = dep_chan_data_11_13;
    assign token_in_vec_13[6] = token_11_13;
    assign in_chan_dep_vld_vec_13[7] = dep_chan_vld_12_13;
    assign in_chan_dep_data_vec_13[287 : 252] = dep_chan_data_12_13;
    assign token_in_vec_13[7] = token_12_13;
    assign in_chan_dep_vld_vec_13[8] = dep_chan_vld_14_13;
    assign in_chan_dep_data_vec_13[323 : 288] = dep_chan_data_14_13;
    assign token_in_vec_13[8] = token_14_13;
    assign in_chan_dep_vld_vec_13[9] = dep_chan_vld_15_13;
    assign in_chan_dep_data_vec_13[359 : 324] = dep_chan_data_15_13;
    assign token_in_vec_13[9] = token_15_13;
    assign in_chan_dep_vld_vec_13[10] = dep_chan_vld_18_13;
    assign in_chan_dep_data_vec_13[395 : 360] = dep_chan_data_18_13;
    assign token_in_vec_13[10] = token_18_13;
    assign in_chan_dep_vld_vec_13[11] = dep_chan_vld_25_13;
    assign in_chan_dep_data_vec_13[431 : 396] = dep_chan_data_25_13;
    assign token_in_vec_13[11] = token_25_13;
    assign in_chan_dep_vld_vec_13[12] = dep_chan_vld_27_13;
    assign in_chan_dep_data_vec_13[467 : 432] = dep_chan_data_27_13;
    assign token_in_vec_13[12] = token_27_13;
    assign in_chan_dep_vld_vec_13[13] = dep_chan_vld_30_13;
    assign in_chan_dep_data_vec_13[503 : 468] = dep_chan_data_30_13;
    assign token_in_vec_13[13] = token_30_13;
    assign in_chan_dep_vld_vec_13[14] = dep_chan_vld_32_13;
    assign in_chan_dep_data_vec_13[539 : 504] = dep_chan_data_32_13;
    assign token_in_vec_13[14] = token_32_13;
    assign dep_chan_vld_13_12 = out_chan_dep_vld_vec_13[0];
    assign dep_chan_data_13_12 = out_chan_dep_data_13;
    assign token_13_12 = token_out_vec_13[0];
    assign dep_chan_vld_13_14 = out_chan_dep_vld_vec_13[1];
    assign dep_chan_data_13_14 = out_chan_dep_data_13;
    assign token_13_14 = token_out_vec_13[1];
    assign dep_chan_vld_13_0 = out_chan_dep_vld_vec_13[2];
    assign dep_chan_data_13_0 = out_chan_dep_data_13;
    assign token_13_0 = token_out_vec_13[2];
    assign dep_chan_vld_13_1 = out_chan_dep_vld_vec_13[3];
    assign dep_chan_data_13_1 = out_chan_dep_data_13;
    assign token_13_1 = token_out_vec_13[3];
    assign dep_chan_vld_13_3 = out_chan_dep_vld_vec_13[4];
    assign dep_chan_data_13_3 = out_chan_dep_data_13;
    assign token_13_3 = token_out_vec_13[4];
    assign dep_chan_vld_13_4 = out_chan_dep_vld_vec_13[5];
    assign dep_chan_data_13_4 = out_chan_dep_data_13;
    assign token_13_4 = token_out_vec_13[5];
    assign dep_chan_vld_13_6 = out_chan_dep_vld_vec_13[6];
    assign dep_chan_data_13_6 = out_chan_dep_data_13;
    assign token_13_6 = token_out_vec_13[6];
    assign dep_chan_vld_13_8 = out_chan_dep_vld_vec_13[7];
    assign dep_chan_data_13_8 = out_chan_dep_data_13;
    assign token_13_8 = token_out_vec_13[7];
    assign dep_chan_vld_13_11 = out_chan_dep_vld_vec_13[8];
    assign dep_chan_data_13_11 = out_chan_dep_data_13;
    assign token_13_11 = token_out_vec_13[8];
    assign dep_chan_vld_13_15 = out_chan_dep_vld_vec_13[9];
    assign dep_chan_data_13_15 = out_chan_dep_data_13;
    assign token_13_15 = token_out_vec_13[9];
    assign dep_chan_vld_13_18 = out_chan_dep_vld_vec_13[10];
    assign dep_chan_data_13_18 = out_chan_dep_data_13;
    assign token_13_18 = token_out_vec_13[10];
    assign dep_chan_vld_13_25 = out_chan_dep_vld_vec_13[11];
    assign dep_chan_data_13_25 = out_chan_dep_data_13;
    assign token_13_25 = token_out_vec_13[11];
    assign dep_chan_vld_13_27 = out_chan_dep_vld_vec_13[12];
    assign dep_chan_data_13_27 = out_chan_dep_data_13;
    assign token_13_27 = token_out_vec_13[12];
    assign dep_chan_vld_13_30 = out_chan_dep_vld_vec_13[13];
    assign dep_chan_data_13_30 = out_chan_dep_data_13;
    assign token_13_30 = token_out_vec_13[13];
    assign dep_chan_vld_13_32 = out_chan_dep_vld_vec_13[14];
    assign dep_chan_data_13_32 = out_chan_dep_data_13;
    assign token_13_32 = token_out_vec_13[14];

    // Process: grp_top_pipeline_fu_600.top_strm_chn_bits_cut_12_8_1_4096_4096_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 14, 2, 2) cisp_lite_hls_deadlock_detect_unit_14 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_14),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_14),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_14),
        .token_in_vec(token_in_vec_14),
        .dl_detect_in(dl_detect_out),
        .origin(origin[14]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_14),
        .out_chan_dep_data(out_chan_dep_data_14),
        .token_out_vec(token_out_vec_14),
        .dl_detect_out(dl_in_vec[14]));

    assign proc_14_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_chn_bits_cut_12_8_1_4096_4096_U0.grp_top_strm_chn_bits_cut_12_8_1_4096_4096_Pipeline_cols_loop_fu_74.strm_ccm_out_i16_blk_n) | (~grp_top_pipeline_fu_600.top_strm_chn_bits_cut_12_8_1_4096_4096_U0.width_blk_n) | (~grp_top_pipeline_fu_600.top_strm_chn_bits_cut_12_8_1_4096_4096_U0.height_blk_n);
    assign proc_14_data_PIPO_blk[0] = 1'b0;
    assign proc_14_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_strm_chn_bits_cut_12_8_1_4096_4096_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_strm_chn_bits_cut_12_8_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_strm_chn_bits_cut_12_8_1_4096_4096_U0_U.if_write);
    assign proc_14_TLF_FIFO_blk[0] = 1'b0;
    assign proc_14_input_sync_blk[0] = 1'b0;
    assign proc_14_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_14[0] = dl_detect_out ? proc_dep_vld_vec_14_reg[0] : (proc_14_data_FIFO_blk[0] | proc_14_data_PIPO_blk[0] | proc_14_start_FIFO_blk[0] | proc_14_TLF_FIFO_blk[0] | proc_14_input_sync_blk[0] | proc_14_output_sync_blk[0]);
    assign proc_14_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_chn_bits_cut_12_8_1_4096_4096_U0.grp_top_strm_chn_bits_cut_12_8_1_4096_4096_Pipeline_cols_loop_fu_74.strm_ltm_out_i17_blk_n);
    assign proc_14_data_PIPO_blk[1] = 1'b0;
    assign proc_14_start_FIFO_blk[1] = 1'b0;
    assign proc_14_TLF_FIFO_blk[1] = 1'b0;
    assign proc_14_input_sync_blk[1] = 1'b0;
    assign proc_14_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_14[1] = dl_detect_out ? proc_dep_vld_vec_14_reg[1] : (proc_14_data_FIFO_blk[1] | proc_14_data_PIPO_blk[1] | proc_14_start_FIFO_blk[1] | proc_14_TLF_FIFO_blk[1] | proc_14_input_sync_blk[1] | proc_14_output_sync_blk[1]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_14_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_14_reg <= proc_dep_vld_vec_14;
        end
    end
    assign in_chan_dep_vld_vec_14[0] = dep_chan_vld_13_14;
    assign in_chan_dep_data_vec_14[35 : 0] = dep_chan_data_13_14;
    assign token_in_vec_14[0] = token_13_14;
    assign in_chan_dep_vld_vec_14[1] = dep_chan_vld_15_14;
    assign in_chan_dep_data_vec_14[71 : 36] = dep_chan_data_15_14;
    assign token_in_vec_14[1] = token_15_14;
    assign dep_chan_vld_14_13 = out_chan_dep_vld_vec_14[0];
    assign dep_chan_data_14_13 = out_chan_dep_data_14;
    assign token_14_13 = token_out_vec_14[0];
    assign dep_chan_vld_14_15 = out_chan_dep_vld_vec_14[1];
    assign dep_chan_data_14_15 = out_chan_dep_data_14;
    assign token_14_15 = token_out_vec_14[1];

    // Process: grp_top_pipeline_fu_600.top_gamma_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 15, 16, 16) cisp_lite_hls_deadlock_detect_unit_15 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_15),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_15),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_15),
        .token_in_vec(token_in_vec_15),
        .dl_detect_in(dl_detect_out),
        .origin(origin[15]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_15),
        .out_chan_dep_data(out_chan_dep_data_15),
        .token_out_vec(token_out_vec_15),
        .dl_detect_out(dl_in_vec[15]));

    assign proc_15_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_gamma_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_108.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_osd_out_i299_blk_n);
    assign proc_15_data_PIPO_blk[0] = 1'b0;
    assign proc_15_start_FIFO_blk[0] = 1'b0;
    assign proc_15_TLF_FIFO_blk[0] = 1'b0;
    assign proc_15_input_sync_blk[0] = 1'b0;
    assign proc_15_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_15[0] = dl_detect_out ? proc_dep_vld_vec_15_reg[0] : (proc_15_data_FIFO_blk[0] | proc_15_data_PIPO_blk[0] | proc_15_start_FIFO_blk[0] | proc_15_TLF_FIFO_blk[0] | proc_15_input_sync_blk[0] | proc_15_output_sync_blk[0]);
    assign proc_15_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_gamma_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_108.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_vip_out_136_blk_n) | (~grp_top_pipeline_fu_600.top_gamma_i_U0.width_c87_blk_n) | (~grp_top_pipeline_fu_600.top_gamma_i_U0.height_c101_blk_n) | (~grp_top_pipeline_fu_600.top_gamma_i_U0.enable_c110_blk_n);
    assign proc_15_data_PIPO_blk[1] = 1'b0;
    assign proc_15_start_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_csc_i_U0_U.if_full_n & grp_top_pipeline_fu_600.top_gamma_i_U0.ap_start & ~grp_top_pipeline_fu_600.top_gamma_i_U0.real_start & (trans_in_cnt_4 == trans_out_cnt_4) & ~grp_top_pipeline_fu_600.start_for_top_csc_i_U0_U.if_read);
    assign proc_15_TLF_FIFO_blk[1] = 1'b0;
    assign proc_15_input_sync_blk[1] = 1'b0;
    assign proc_15_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_15[1] = dl_detect_out ? proc_dep_vld_vec_15_reg[1] : (proc_15_data_FIFO_blk[1] | proc_15_data_PIPO_blk[1] | proc_15_start_FIFO_blk[1] | proc_15_TLF_FIFO_blk[1] | proc_15_input_sync_blk[1] | proc_15_output_sync_blk[1]);
    assign proc_15_data_FIFO_blk[2] = 1'b0;
    assign proc_15_data_PIPO_blk[2] = 1'b0;
    assign proc_15_start_FIFO_blk[2] = 1'b0;
    assign proc_15_TLF_FIFO_blk[2] = 1'b0;
    assign proc_15_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_600.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready);
    assign proc_15_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_15[2] = dl_detect_out ? proc_dep_vld_vec_15_reg[2] : (proc_15_data_FIFO_blk[2] | proc_15_data_PIPO_blk[2] | proc_15_start_FIFO_blk[2] | proc_15_TLF_FIFO_blk[2] | proc_15_input_sync_blk[2] | proc_15_output_sync_blk[2]);
    assign proc_15_data_FIFO_blk[3] = 1'b0;
    assign proc_15_data_PIPO_blk[3] = 1'b0;
    assign proc_15_start_FIFO_blk[3] = 1'b0;
    assign proc_15_TLF_FIFO_blk[3] = 1'b0;
    assign proc_15_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_600.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_15_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_15[3] = dl_detect_out ? proc_dep_vld_vec_15_reg[3] : (proc_15_data_FIFO_blk[3] | proc_15_data_PIPO_blk[3] | proc_15_start_FIFO_blk[3] | proc_15_TLF_FIFO_blk[3] | proc_15_input_sync_blk[3] | proc_15_output_sync_blk[3]);
    assign proc_15_data_FIFO_blk[4] = 1'b0;
    assign proc_15_data_PIPO_blk[4] = 1'b0;
    assign proc_15_start_FIFO_blk[4] = 1'b0;
    assign proc_15_TLF_FIFO_blk[4] = 1'b0;
    assign proc_15_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_600.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_15_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_15[4] = dl_detect_out ? proc_dep_vld_vec_15_reg[4] : (proc_15_data_FIFO_blk[4] | proc_15_data_PIPO_blk[4] | proc_15_start_FIFO_blk[4] | proc_15_TLF_FIFO_blk[4] | proc_15_input_sync_blk[4] | proc_15_output_sync_blk[4]);
    assign proc_15_data_FIFO_blk[5] = 1'b0;
    assign proc_15_data_PIPO_blk[5] = 1'b0;
    assign proc_15_start_FIFO_blk[5] = 1'b0;
    assign proc_15_TLF_FIFO_blk[5] = 1'b0;
    assign proc_15_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_600.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_15_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_15[5] = dl_detect_out ? proc_dep_vld_vec_15_reg[5] : (proc_15_data_FIFO_blk[5] | proc_15_data_PIPO_blk[5] | proc_15_start_FIFO_blk[5] | proc_15_TLF_FIFO_blk[5] | proc_15_input_sync_blk[5] | proc_15_output_sync_blk[5]);
    assign proc_15_data_FIFO_blk[6] = 1'b0;
    assign proc_15_data_PIPO_blk[6] = 1'b0;
    assign proc_15_start_FIFO_blk[6] = 1'b0;
    assign proc_15_TLF_FIFO_blk[6] = 1'b0;
    assign proc_15_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_600.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready);
    assign proc_15_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_15[6] = dl_detect_out ? proc_dep_vld_vec_15_reg[6] : (proc_15_data_FIFO_blk[6] | proc_15_data_PIPO_blk[6] | proc_15_start_FIFO_blk[6] | proc_15_TLF_FIFO_blk[6] | proc_15_input_sync_blk[6] | proc_15_output_sync_blk[6]);
    assign proc_15_data_FIFO_blk[7] = 1'b0;
    assign proc_15_data_PIPO_blk[7] = 1'b0;
    assign proc_15_start_FIFO_blk[7] = 1'b0;
    assign proc_15_TLF_FIFO_blk[7] = 1'b0;
    assign proc_15_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_600.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_15_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_15[7] = dl_detect_out ? proc_dep_vld_vec_15_reg[7] : (proc_15_data_FIFO_blk[7] | proc_15_data_PIPO_blk[7] | proc_15_start_FIFO_blk[7] | proc_15_TLF_FIFO_blk[7] | proc_15_input_sync_blk[7] | proc_15_output_sync_blk[7]);
    assign proc_15_data_FIFO_blk[8] = 1'b0;
    assign proc_15_data_PIPO_blk[8] = 1'b0;
    assign proc_15_start_FIFO_blk[8] = 1'b0;
    assign proc_15_TLF_FIFO_blk[8] = 1'b0;
    assign proc_15_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_600.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_15_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_15[8] = dl_detect_out ? proc_dep_vld_vec_15_reg[8] : (proc_15_data_FIFO_blk[8] | proc_15_data_PIPO_blk[8] | proc_15_start_FIFO_blk[8] | proc_15_TLF_FIFO_blk[8] | proc_15_input_sync_blk[8] | proc_15_output_sync_blk[8]);
    assign proc_15_data_FIFO_blk[9] = 1'b0;
    assign proc_15_data_PIPO_blk[9] = 1'b0;
    assign proc_15_start_FIFO_blk[9] = 1'b0;
    assign proc_15_TLF_FIFO_blk[9] = 1'b0;
    assign proc_15_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_600.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_15_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_15[9] = dl_detect_out ? proc_dep_vld_vec_15_reg[9] : (proc_15_data_FIFO_blk[9] | proc_15_data_PIPO_blk[9] | proc_15_start_FIFO_blk[9] | proc_15_TLF_FIFO_blk[9] | proc_15_input_sync_blk[9] | proc_15_output_sync_blk[9]);
    assign proc_15_data_FIFO_blk[10] = 1'b0;
    assign proc_15_data_PIPO_blk[10] = 1'b0;
    assign proc_15_start_FIFO_blk[10] = 1'b0;
    assign proc_15_TLF_FIFO_blk[10] = 1'b0;
    assign proc_15_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_600.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_15_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_15[10] = dl_detect_out ? proc_dep_vld_vec_15_reg[10] : (proc_15_data_FIFO_blk[10] | proc_15_data_PIPO_blk[10] | proc_15_start_FIFO_blk[10] | proc_15_TLF_FIFO_blk[10] | proc_15_input_sync_blk[10] | proc_15_output_sync_blk[10]);
    assign proc_15_data_FIFO_blk[11] = 1'b0;
    assign proc_15_data_PIPO_blk[11] = 1'b0;
    assign proc_15_start_FIFO_blk[11] = 1'b0;
    assign proc_15_TLF_FIFO_blk[11] = 1'b0;
    assign proc_15_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_600.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_15_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_15[11] = dl_detect_out ? proc_dep_vld_vec_15_reg[11] : (proc_15_data_FIFO_blk[11] | proc_15_data_PIPO_blk[11] | proc_15_start_FIFO_blk[11] | proc_15_TLF_FIFO_blk[11] | proc_15_input_sync_blk[11] | proc_15_output_sync_blk[11]);
    assign proc_15_data_FIFO_blk[12] = 1'b0;
    assign proc_15_data_PIPO_blk[12] = 1'b0;
    assign proc_15_start_FIFO_blk[12] = 1'b0;
    assign proc_15_TLF_FIFO_blk[12] = 1'b0;
    assign proc_15_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_600.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_15_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_15[12] = dl_detect_out ? proc_dep_vld_vec_15_reg[12] : (proc_15_data_FIFO_blk[12] | proc_15_data_PIPO_blk[12] | proc_15_start_FIFO_blk[12] | proc_15_TLF_FIFO_blk[12] | proc_15_input_sync_blk[12] | proc_15_output_sync_blk[12]);
    assign proc_15_data_FIFO_blk[13] = 1'b0;
    assign proc_15_data_PIPO_blk[13] = 1'b0;
    assign proc_15_start_FIFO_blk[13] = 1'b0;
    assign proc_15_TLF_FIFO_blk[13] = 1'b0;
    assign proc_15_input_sync_blk[13] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_600.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready);
    assign proc_15_output_sync_blk[13] = 1'b0;
    assign proc_dep_vld_vec_15[13] = dl_detect_out ? proc_dep_vld_vec_15_reg[13] : (proc_15_data_FIFO_blk[13] | proc_15_data_PIPO_blk[13] | proc_15_start_FIFO_blk[13] | proc_15_TLF_FIFO_blk[13] | proc_15_input_sync_blk[13] | proc_15_output_sync_blk[13]);
    assign proc_15_data_FIFO_blk[14] = 1'b0;
    assign proc_15_data_PIPO_blk[14] = 1'b0;
    assign proc_15_start_FIFO_blk[14] = 1'b0;
    assign proc_15_TLF_FIFO_blk[14] = 1'b0;
    assign proc_15_input_sync_blk[14] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_600.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_15_output_sync_blk[14] = 1'b0;
    assign proc_dep_vld_vec_15[14] = dl_detect_out ? proc_dep_vld_vec_15_reg[14] : (proc_15_data_FIFO_blk[14] | proc_15_data_PIPO_blk[14] | proc_15_start_FIFO_blk[14] | proc_15_TLF_FIFO_blk[14] | proc_15_input_sync_blk[14] | proc_15_output_sync_blk[14]);
    assign proc_15_data_FIFO_blk[15] = 1'b0;
    assign proc_15_data_PIPO_blk[15] = 1'b0;
    assign proc_15_start_FIFO_blk[15] = 1'b0;
    assign proc_15_TLF_FIFO_blk[15] = 1'b0;
    assign proc_15_input_sync_blk[15] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_600.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready);
    assign proc_15_output_sync_blk[15] = 1'b0;
    assign proc_dep_vld_vec_15[15] = dl_detect_out ? proc_dep_vld_vec_15_reg[15] : (proc_15_data_FIFO_blk[15] | proc_15_data_PIPO_blk[15] | proc_15_start_FIFO_blk[15] | proc_15_TLF_FIFO_blk[15] | proc_15_input_sync_blk[15] | proc_15_output_sync_blk[15]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_15_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_15_reg <= proc_dep_vld_vec_15;
        end
    end
    assign in_chan_dep_vld_vec_15[0] = dep_chan_vld_0_15;
    assign in_chan_dep_data_vec_15[35 : 0] = dep_chan_data_0_15;
    assign token_in_vec_15[0] = token_0_15;
    assign in_chan_dep_vld_vec_15[1] = dep_chan_vld_1_15;
    assign in_chan_dep_data_vec_15[71 : 36] = dep_chan_data_1_15;
    assign token_in_vec_15[1] = token_1_15;
    assign in_chan_dep_vld_vec_15[2] = dep_chan_vld_3_15;
    assign in_chan_dep_data_vec_15[107 : 72] = dep_chan_data_3_15;
    assign token_in_vec_15[2] = token_3_15;
    assign in_chan_dep_vld_vec_15[3] = dep_chan_vld_4_15;
    assign in_chan_dep_data_vec_15[143 : 108] = dep_chan_data_4_15;
    assign token_in_vec_15[3] = token_4_15;
    assign in_chan_dep_vld_vec_15[4] = dep_chan_vld_6_15;
    assign in_chan_dep_data_vec_15[179 : 144] = dep_chan_data_6_15;
    assign token_in_vec_15[4] = token_6_15;
    assign in_chan_dep_vld_vec_15[5] = dep_chan_vld_8_15;
    assign in_chan_dep_data_vec_15[215 : 180] = dep_chan_data_8_15;
    assign token_in_vec_15[5] = token_8_15;
    assign in_chan_dep_vld_vec_15[6] = dep_chan_vld_11_15;
    assign in_chan_dep_data_vec_15[251 : 216] = dep_chan_data_11_15;
    assign token_in_vec_15[6] = token_11_15;
    assign in_chan_dep_vld_vec_15[7] = dep_chan_vld_12_15;
    assign in_chan_dep_data_vec_15[287 : 252] = dep_chan_data_12_15;
    assign token_in_vec_15[7] = token_12_15;
    assign in_chan_dep_vld_vec_15[8] = dep_chan_vld_13_15;
    assign in_chan_dep_data_vec_15[323 : 288] = dep_chan_data_13_15;
    assign token_in_vec_15[8] = token_13_15;
    assign in_chan_dep_vld_vec_15[9] = dep_chan_vld_14_15;
    assign in_chan_dep_data_vec_15[359 : 324] = dep_chan_data_14_15;
    assign token_in_vec_15[9] = token_14_15;
    assign in_chan_dep_vld_vec_15[10] = dep_chan_vld_16_15;
    assign in_chan_dep_data_vec_15[395 : 360] = dep_chan_data_16_15;
    assign token_in_vec_15[10] = token_16_15;
    assign in_chan_dep_vld_vec_15[11] = dep_chan_vld_18_15;
    assign in_chan_dep_data_vec_15[431 : 396] = dep_chan_data_18_15;
    assign token_in_vec_15[11] = token_18_15;
    assign in_chan_dep_vld_vec_15[12] = dep_chan_vld_25_15;
    assign in_chan_dep_data_vec_15[467 : 432] = dep_chan_data_25_15;
    assign token_in_vec_15[12] = token_25_15;
    assign in_chan_dep_vld_vec_15[13] = dep_chan_vld_27_15;
    assign in_chan_dep_data_vec_15[503 : 468] = dep_chan_data_27_15;
    assign token_in_vec_15[13] = token_27_15;
    assign in_chan_dep_vld_vec_15[14] = dep_chan_vld_30_15;
    assign in_chan_dep_data_vec_15[539 : 504] = dep_chan_data_30_15;
    assign token_in_vec_15[14] = token_30_15;
    assign in_chan_dep_vld_vec_15[15] = dep_chan_vld_32_15;
    assign in_chan_dep_data_vec_15[575 : 540] = dep_chan_data_32_15;
    assign token_in_vec_15[15] = token_32_15;
    assign dep_chan_vld_15_14 = out_chan_dep_vld_vec_15[0];
    assign dep_chan_data_15_14 = out_chan_dep_data_15;
    assign token_15_14 = token_out_vec_15[0];
    assign dep_chan_vld_15_16 = out_chan_dep_vld_vec_15[1];
    assign dep_chan_data_15_16 = out_chan_dep_data_15;
    assign token_15_16 = token_out_vec_15[1];
    assign dep_chan_vld_15_0 = out_chan_dep_vld_vec_15[2];
    assign dep_chan_data_15_0 = out_chan_dep_data_15;
    assign token_15_0 = token_out_vec_15[2];
    assign dep_chan_vld_15_1 = out_chan_dep_vld_vec_15[3];
    assign dep_chan_data_15_1 = out_chan_dep_data_15;
    assign token_15_1 = token_out_vec_15[3];
    assign dep_chan_vld_15_3 = out_chan_dep_vld_vec_15[4];
    assign dep_chan_data_15_3 = out_chan_dep_data_15;
    assign token_15_3 = token_out_vec_15[4];
    assign dep_chan_vld_15_4 = out_chan_dep_vld_vec_15[5];
    assign dep_chan_data_15_4 = out_chan_dep_data_15;
    assign token_15_4 = token_out_vec_15[5];
    assign dep_chan_vld_15_6 = out_chan_dep_vld_vec_15[6];
    assign dep_chan_data_15_6 = out_chan_dep_data_15;
    assign token_15_6 = token_out_vec_15[6];
    assign dep_chan_vld_15_8 = out_chan_dep_vld_vec_15[7];
    assign dep_chan_data_15_8 = out_chan_dep_data_15;
    assign token_15_8 = token_out_vec_15[7];
    assign dep_chan_vld_15_11 = out_chan_dep_vld_vec_15[8];
    assign dep_chan_data_15_11 = out_chan_dep_data_15;
    assign token_15_11 = token_out_vec_15[8];
    assign dep_chan_vld_15_12 = out_chan_dep_vld_vec_15[9];
    assign dep_chan_data_15_12 = out_chan_dep_data_15;
    assign token_15_12 = token_out_vec_15[9];
    assign dep_chan_vld_15_13 = out_chan_dep_vld_vec_15[10];
    assign dep_chan_data_15_13 = out_chan_dep_data_15;
    assign token_15_13 = token_out_vec_15[10];
    assign dep_chan_vld_15_18 = out_chan_dep_vld_vec_15[11];
    assign dep_chan_data_15_18 = out_chan_dep_data_15;
    assign token_15_18 = token_out_vec_15[11];
    assign dep_chan_vld_15_25 = out_chan_dep_vld_vec_15[12];
    assign dep_chan_data_15_25 = out_chan_dep_data_15;
    assign token_15_25 = token_out_vec_15[12];
    assign dep_chan_vld_15_27 = out_chan_dep_vld_vec_15[13];
    assign dep_chan_data_15_27 = out_chan_dep_data_15;
    assign token_15_27 = token_out_vec_15[13];
    assign dep_chan_vld_15_30 = out_chan_dep_vld_vec_15[14];
    assign dep_chan_data_15_30 = out_chan_dep_data_15;
    assign token_15_30 = token_out_vec_15[14];
    assign dep_chan_vld_15_32 = out_chan_dep_vld_vec_15[15];
    assign dep_chan_data_15_32 = out_chan_dep_data_15;
    assign token_15_32 = token_out_vec_15[15];

    // Process: grp_top_pipeline_fu_600.top_csc_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 16, 4, 4) cisp_lite_hls_deadlock_detect_unit_16 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_16),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_16),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_16),
        .token_in_vec(token_in_vec_16),
        .dl_detect_in(dl_detect_out),
        .origin(origin[16]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_16),
        .out_chan_dep_data(out_chan_dep_data_16),
        .token_out_vec(token_out_vec_16),
        .dl_detect_out(dl_in_vec[16]));

    assign proc_16_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_csc_i_U0.enable_blk_n) | (~grp_top_pipeline_fu_600.top_csc_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_104.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_osd_out_i299_blk_n) | (~grp_top_pipeline_fu_600.top_csc_i_U0.width_blk_n) | (~grp_top_pipeline_fu_600.top_csc_i_U0.height_blk_n);
    assign proc_16_data_PIPO_blk[0] = 1'b0;
    assign proc_16_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_csc_i_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_csc_i_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_csc_i_U0_U.if_write);
    assign proc_16_TLF_FIFO_blk[0] = 1'b0;
    assign proc_16_input_sync_blk[0] = 1'b0;
    assign proc_16_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_16[0] = dl_detect_out ? proc_dep_vld_vec_16_reg[0] : (proc_16_data_FIFO_blk[0] | proc_16_data_PIPO_blk[0] | proc_16_start_FIFO_blk[0] | proc_16_TLF_FIFO_blk[0] | proc_16_input_sync_blk[0] | proc_16_output_sync_blk[0]);
    assign proc_16_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_csc_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_104.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_vip_out_136_blk_n) | (~grp_top_pipeline_fu_600.top_csc_i_U0.width_c86_blk_n) | (~grp_top_pipeline_fu_600.top_csc_i_U0.height_c100_blk_n);
    assign proc_16_data_PIPO_blk[1] = 1'b0;
    assign proc_16_start_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_strm_chn_split3_8_1_4096_4096_U0_U.if_full_n & grp_top_pipeline_fu_600.top_csc_i_U0.ap_start & ~grp_top_pipeline_fu_600.top_csc_i_U0.real_start & (trans_in_cnt_5 == trans_out_cnt_5) & ~grp_top_pipeline_fu_600.start_for_top_strm_chn_split3_8_1_4096_4096_U0_U.if_read);
    assign proc_16_TLF_FIFO_blk[1] = 1'b0;
    assign proc_16_input_sync_blk[1] = 1'b0;
    assign proc_16_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_16[1] = dl_detect_out ? proc_dep_vld_vec_16_reg[1] : (proc_16_data_FIFO_blk[1] | proc_16_data_PIPO_blk[1] | proc_16_start_FIFO_blk[1] | proc_16_TLF_FIFO_blk[1] | proc_16_input_sync_blk[1] | proc_16_output_sync_blk[1]);
    assign proc_16_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_csc_i_U0.enable_c108_blk_n);
    assign proc_16_data_PIPO_blk[2] = 1'b0;
    assign proc_16_start_FIFO_blk[2] = 1'b0;
    assign proc_16_TLF_FIFO_blk[2] = 1'b0;
    assign proc_16_input_sync_blk[2] = 1'b0;
    assign proc_16_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_16[2] = dl_detect_out ? proc_dep_vld_vec_16_reg[2] : (proc_16_data_FIFO_blk[2] | proc_16_data_PIPO_blk[2] | proc_16_start_FIFO_blk[2] | proc_16_TLF_FIFO_blk[2] | proc_16_input_sync_blk[2] | proc_16_output_sync_blk[2]);
    assign proc_16_data_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_600.top_csc_i_U0.enable_c109_blk_n);
    assign proc_16_data_PIPO_blk[3] = 1'b0;
    assign proc_16_start_FIFO_blk[3] = 1'b0;
    assign proc_16_TLF_FIFO_blk[3] = 1'b0;
    assign proc_16_input_sync_blk[3] = 1'b0;
    assign proc_16_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_16[3] = dl_detect_out ? proc_dep_vld_vec_16_reg[3] : (proc_16_data_FIFO_blk[3] | proc_16_data_PIPO_blk[3] | proc_16_start_FIFO_blk[3] | proc_16_TLF_FIFO_blk[3] | proc_16_input_sync_blk[3] | proc_16_output_sync_blk[3]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_16_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_16_reg <= proc_dep_vld_vec_16;
        end
    end
    assign in_chan_dep_vld_vec_16[0] = dep_chan_vld_15_16;
    assign in_chan_dep_data_vec_16[35 : 0] = dep_chan_data_15_16;
    assign token_in_vec_16[0] = token_15_16;
    assign in_chan_dep_vld_vec_16[1] = dep_chan_vld_17_16;
    assign in_chan_dep_data_vec_16[71 : 36] = dep_chan_data_17_16;
    assign token_in_vec_16[1] = token_17_16;
    assign in_chan_dep_vld_vec_16[2] = dep_chan_vld_19_16;
    assign in_chan_dep_data_vec_16[107 : 72] = dep_chan_data_19_16;
    assign token_in_vec_16[2] = token_19_16;
    assign in_chan_dep_vld_vec_16[3] = dep_chan_vld_20_16;
    assign in_chan_dep_data_vec_16[143 : 108] = dep_chan_data_20_16;
    assign token_in_vec_16[3] = token_20_16;
    assign dep_chan_vld_16_15 = out_chan_dep_vld_vec_16[0];
    assign dep_chan_data_16_15 = out_chan_dep_data_16;
    assign token_16_15 = token_out_vec_16[0];
    assign dep_chan_vld_16_17 = out_chan_dep_vld_vec_16[1];
    assign dep_chan_data_16_17 = out_chan_dep_data_16;
    assign token_16_17 = token_out_vec_16[1];
    assign dep_chan_vld_16_20 = out_chan_dep_vld_vec_16[2];
    assign dep_chan_data_16_20 = out_chan_dep_data_16;
    assign token_16_20 = token_out_vec_16[2];
    assign dep_chan_vld_16_19 = out_chan_dep_vld_vec_16[3];
    assign dep_chan_data_16_19 = out_chan_dep_data_16;
    assign token_16_19 = token_out_vec_16[3];

    // Process: grp_top_pipeline_fu_600.top_strm_chn_split3_8_1_4096_4096_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 17, 4, 4) cisp_lite_hls_deadlock_detect_unit_17 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_17),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_17),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_17),
        .token_in_vec(token_in_vec_17),
        .dl_detect_in(dl_detect_out),
        .origin(origin[17]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_17),
        .out_chan_dep_data(out_chan_dep_data_17),
        .token_out_vec(token_out_vec_17),
        .dl_detect_out(dl_in_vec[17]));

    assign proc_17_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_chn_split3_8_1_4096_4096_U0.grp_top_strm_chn_split3_8_1_4096_4096_Pipeline_cols_loop_fu_120.strm_csc_out_i19_blk_n) | (~grp_top_pipeline_fu_600.top_strm_chn_split3_8_1_4096_4096_U0.width_blk_n) | (~grp_top_pipeline_fu_600.top_strm_chn_split3_8_1_4096_4096_U0.height_blk_n);
    assign proc_17_data_PIPO_blk[0] = 1'b0;
    assign proc_17_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_strm_chn_split3_8_1_4096_4096_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_strm_chn_split3_8_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_strm_chn_split3_8_1_4096_4096_U0_U.if_write);
    assign proc_17_TLF_FIFO_blk[0] = 1'b0;
    assign proc_17_input_sync_blk[0] = 1'b0;
    assign proc_17_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_17[0] = dl_detect_out ? proc_dep_vld_vec_17_reg[0] : (proc_17_data_FIFO_blk[0] | proc_17_data_PIPO_blk[0] | proc_17_start_FIFO_blk[0] | proc_17_TLF_FIFO_blk[0] | proc_17_input_sync_blk[0] | proc_17_output_sync_blk[0]);
    assign proc_17_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_chn_split3_8_1_4096_4096_U0.grp_top_strm_chn_split3_8_1_4096_4096_Pipeline_cols_loop_fu_120.strm_csc_out_y_i20_blk_n);
    assign proc_17_data_PIPO_blk[1] = 1'b0;
    assign proc_17_start_FIFO_blk[1] = 1'b0;
    assign proc_17_TLF_FIFO_blk[1] = 1'b0;
    assign proc_17_input_sync_blk[1] = 1'b0;
    assign proc_17_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_17[1] = dl_detect_out ? proc_dep_vld_vec_17_reg[1] : (proc_17_data_FIFO_blk[1] | proc_17_data_PIPO_blk[1] | proc_17_start_FIFO_blk[1] | proc_17_TLF_FIFO_blk[1] | proc_17_input_sync_blk[1] | proc_17_output_sync_blk[1]);
    assign proc_17_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_chn_split3_8_1_4096_4096_U0.grp_top_strm_chn_split3_8_1_4096_4096_Pipeline_cols_loop_fu_120.strm_csc_out_u_i21_blk_n) | (~grp_top_pipeline_fu_600.top_strm_chn_split3_8_1_4096_4096_U0.width_c85_blk_n) | (~grp_top_pipeline_fu_600.top_strm_chn_split3_8_1_4096_4096_U0.height_c99_blk_n);
    assign proc_17_data_PIPO_blk[2] = 1'b0;
    assign proc_17_start_FIFO_blk[2] = 1'b0;
    assign proc_17_TLF_FIFO_blk[2] = 1'b0;
    assign proc_17_input_sync_blk[2] = 1'b0;
    assign proc_17_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_17[2] = dl_detect_out ? proc_dep_vld_vec_17_reg[2] : (proc_17_data_FIFO_blk[2] | proc_17_data_PIPO_blk[2] | proc_17_start_FIFO_blk[2] | proc_17_TLF_FIFO_blk[2] | proc_17_input_sync_blk[2] | proc_17_output_sync_blk[2]);
    assign proc_17_data_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_chn_split3_8_1_4096_4096_U0.grp_top_strm_chn_split3_8_1_4096_4096_Pipeline_cols_loop_fu_120.strm_csc_out_v_i22_blk_n) | (~grp_top_pipeline_fu_600.top_strm_chn_split3_8_1_4096_4096_U0.width_c84_blk_n) | (~grp_top_pipeline_fu_600.top_strm_chn_split3_8_1_4096_4096_U0.height_c98_blk_n);
    assign proc_17_data_PIPO_blk[3] = 1'b0;
    assign proc_17_start_FIFO_blk[3] = 1'b0;
    assign proc_17_TLF_FIFO_blk[3] = 1'b0;
    assign proc_17_input_sync_blk[3] = 1'b0;
    assign proc_17_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_17[3] = dl_detect_out ? proc_dep_vld_vec_17_reg[3] : (proc_17_data_FIFO_blk[3] | proc_17_data_PIPO_blk[3] | proc_17_start_FIFO_blk[3] | proc_17_TLF_FIFO_blk[3] | proc_17_input_sync_blk[3] | proc_17_output_sync_blk[3]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_17_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_17_reg <= proc_dep_vld_vec_17;
        end
    end
    assign in_chan_dep_vld_vec_17[0] = dep_chan_vld_16_17;
    assign in_chan_dep_data_vec_17[35 : 0] = dep_chan_data_16_17;
    assign token_in_vec_17[0] = token_16_17;
    assign in_chan_dep_vld_vec_17[1] = dep_chan_vld_18_17;
    assign in_chan_dep_data_vec_17[71 : 36] = dep_chan_data_18_17;
    assign token_in_vec_17[1] = token_18_17;
    assign in_chan_dep_vld_vec_17[2] = dep_chan_vld_19_17;
    assign in_chan_dep_data_vec_17[107 : 72] = dep_chan_data_19_17;
    assign token_in_vec_17[2] = token_19_17;
    assign in_chan_dep_vld_vec_17[3] = dep_chan_vld_20_17;
    assign in_chan_dep_data_vec_17[143 : 108] = dep_chan_data_20_17;
    assign token_in_vec_17[3] = token_20_17;
    assign dep_chan_vld_17_16 = out_chan_dep_vld_vec_17[0];
    assign dep_chan_data_17_16 = out_chan_dep_data_17;
    assign token_17_16 = token_out_vec_17[0];
    assign dep_chan_vld_17_18 = out_chan_dep_vld_vec_17[1];
    assign dep_chan_data_17_18 = out_chan_dep_data_17;
    assign token_17_18 = token_out_vec_17[1];
    assign dep_chan_vld_17_19 = out_chan_dep_vld_vec_17[2];
    assign dep_chan_data_17_19 = out_chan_dep_data_17;
    assign token_17_19 = token_out_vec_17[2];
    assign dep_chan_vld_17_20 = out_chan_dep_vld_vec_17[3];
    assign dep_chan_data_17_20 = out_chan_dep_data_17;
    assign token_17_20 = token_out_vec_17[3];

    // Process: grp_top_pipeline_fu_600.top_ynr_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 18, 17, 17) cisp_lite_hls_deadlock_detect_unit_18 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_18),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_18),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_18),
        .token_in_vec(token_in_vec_18),
        .dl_detect_in(dl_detect_out),
        .origin(origin[18]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_18),
        .out_chan_dep_data(out_chan_dep_data_18),
        .token_out_vec(token_out_vec_18),
        .dl_detect_out(dl_in_vec[18]));

    assign proc_18_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_ynr_i_U0.grp_top_strm_copy_8_1_4096_4096_s_fu_112.grp_top_strm_copy_8_1_4096_4096_Pipeline_cols_loop_fu_64.strm_csc_out_v_i22_blk_n);
    assign proc_18_data_PIPO_blk[0] = 1'b0;
    assign proc_18_start_FIFO_blk[0] = 1'b0;
    assign proc_18_TLF_FIFO_blk[0] = 1'b0;
    assign proc_18_input_sync_blk[0] = 1'b0;
    assign proc_18_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_18[0] = dl_detect_out ? proc_dep_vld_vec_18_reg[0] : (proc_18_data_FIFO_blk[0] | proc_18_data_PIPO_blk[0] | proc_18_start_FIFO_blk[0] | proc_18_TLF_FIFO_blk[0] | proc_18_input_sync_blk[0] | proc_18_output_sync_blk[0]);
    assign proc_18_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_ynr_i_U0.grp_top_strm_copy_8_1_4096_4096_s_fu_112.grp_top_strm_copy_8_1_4096_4096_Pipeline_cols_loop_fu_64.strm_cnr_out_v_i25_blk_n) | (~grp_top_pipeline_fu_600.top_ynr_i_U0.width_c83_blk_n) | (~grp_top_pipeline_fu_600.top_ynr_i_U0.height_c97_blk_n);
    assign proc_18_data_PIPO_blk[1] = 1'b0;
    assign proc_18_start_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_strm_chn_merge3_8_1_4096_4096_U0_U.if_full_n & grp_top_pipeline_fu_600.top_ynr_i_U0.ap_start & ~grp_top_pipeline_fu_600.top_ynr_i_U0.real_start & (trans_in_cnt_6 == trans_out_cnt_6) & ~grp_top_pipeline_fu_600.start_for_top_strm_chn_merge3_8_1_4096_4096_U0_U.if_read);
    assign proc_18_TLF_FIFO_blk[1] = 1'b0;
    assign proc_18_input_sync_blk[1] = 1'b0;
    assign proc_18_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_18[1] = dl_detect_out ? proc_dep_vld_vec_18_reg[1] : (proc_18_data_FIFO_blk[1] | proc_18_data_PIPO_blk[1] | proc_18_start_FIFO_blk[1] | proc_18_TLF_FIFO_blk[1] | proc_18_input_sync_blk[1] | proc_18_output_sync_blk[1]);
    assign proc_18_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_ynr_i_U0.enable_c_blk_n);
    assign proc_18_data_PIPO_blk[2] = 1'b0;
    assign proc_18_start_FIFO_blk[2] = 1'b0;
    assign proc_18_TLF_FIFO_blk[2] = 1'b0;
    assign proc_18_input_sync_blk[2] = 1'b0;
    assign proc_18_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_18[2] = dl_detect_out ? proc_dep_vld_vec_18_reg[2] : (proc_18_data_FIFO_blk[2] | proc_18_data_PIPO_blk[2] | proc_18_start_FIFO_blk[2] | proc_18_TLF_FIFO_blk[2] | proc_18_input_sync_blk[2] | proc_18_output_sync_blk[2]);
    assign proc_18_data_FIFO_blk[3] = 1'b0;
    assign proc_18_data_PIPO_blk[3] = 1'b0;
    assign proc_18_start_FIFO_blk[3] = 1'b0;
    assign proc_18_TLF_FIFO_blk[3] = 1'b0;
    assign proc_18_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready);
    assign proc_18_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_18[3] = dl_detect_out ? proc_dep_vld_vec_18_reg[3] : (proc_18_data_FIFO_blk[3] | proc_18_data_PIPO_blk[3] | proc_18_start_FIFO_blk[3] | proc_18_TLF_FIFO_blk[3] | proc_18_input_sync_blk[3] | proc_18_output_sync_blk[3]);
    assign proc_18_data_FIFO_blk[4] = 1'b0;
    assign proc_18_data_PIPO_blk[4] = 1'b0;
    assign proc_18_start_FIFO_blk[4] = 1'b0;
    assign proc_18_TLF_FIFO_blk[4] = 1'b0;
    assign proc_18_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_18_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_18[4] = dl_detect_out ? proc_dep_vld_vec_18_reg[4] : (proc_18_data_FIFO_blk[4] | proc_18_data_PIPO_blk[4] | proc_18_start_FIFO_blk[4] | proc_18_TLF_FIFO_blk[4] | proc_18_input_sync_blk[4] | proc_18_output_sync_blk[4]);
    assign proc_18_data_FIFO_blk[5] = 1'b0;
    assign proc_18_data_PIPO_blk[5] = 1'b0;
    assign proc_18_start_FIFO_blk[5] = 1'b0;
    assign proc_18_TLF_FIFO_blk[5] = 1'b0;
    assign proc_18_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_18_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_18[5] = dl_detect_out ? proc_dep_vld_vec_18_reg[5] : (proc_18_data_FIFO_blk[5] | proc_18_data_PIPO_blk[5] | proc_18_start_FIFO_blk[5] | proc_18_TLF_FIFO_blk[5] | proc_18_input_sync_blk[5] | proc_18_output_sync_blk[5]);
    assign proc_18_data_FIFO_blk[6] = 1'b0;
    assign proc_18_data_PIPO_blk[6] = 1'b0;
    assign proc_18_start_FIFO_blk[6] = 1'b0;
    assign proc_18_TLF_FIFO_blk[6] = 1'b0;
    assign proc_18_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_18_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_18[6] = dl_detect_out ? proc_dep_vld_vec_18_reg[6] : (proc_18_data_FIFO_blk[6] | proc_18_data_PIPO_blk[6] | proc_18_start_FIFO_blk[6] | proc_18_TLF_FIFO_blk[6] | proc_18_input_sync_blk[6] | proc_18_output_sync_blk[6]);
    assign proc_18_data_FIFO_blk[7] = 1'b0;
    assign proc_18_data_PIPO_blk[7] = 1'b0;
    assign proc_18_start_FIFO_blk[7] = 1'b0;
    assign proc_18_TLF_FIFO_blk[7] = 1'b0;
    assign proc_18_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready);
    assign proc_18_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_18[7] = dl_detect_out ? proc_dep_vld_vec_18_reg[7] : (proc_18_data_FIFO_blk[7] | proc_18_data_PIPO_blk[7] | proc_18_start_FIFO_blk[7] | proc_18_TLF_FIFO_blk[7] | proc_18_input_sync_blk[7] | proc_18_output_sync_blk[7]);
    assign proc_18_data_FIFO_blk[8] = 1'b0;
    assign proc_18_data_PIPO_blk[8] = 1'b0;
    assign proc_18_start_FIFO_blk[8] = 1'b0;
    assign proc_18_TLF_FIFO_blk[8] = 1'b0;
    assign proc_18_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_18_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_18[8] = dl_detect_out ? proc_dep_vld_vec_18_reg[8] : (proc_18_data_FIFO_blk[8] | proc_18_data_PIPO_blk[8] | proc_18_start_FIFO_blk[8] | proc_18_TLF_FIFO_blk[8] | proc_18_input_sync_blk[8] | proc_18_output_sync_blk[8]);
    assign proc_18_data_FIFO_blk[9] = 1'b0;
    assign proc_18_data_PIPO_blk[9] = 1'b0;
    assign proc_18_start_FIFO_blk[9] = 1'b0;
    assign proc_18_TLF_FIFO_blk[9] = 1'b0;
    assign proc_18_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_18_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_18[9] = dl_detect_out ? proc_dep_vld_vec_18_reg[9] : (proc_18_data_FIFO_blk[9] | proc_18_data_PIPO_blk[9] | proc_18_start_FIFO_blk[9] | proc_18_TLF_FIFO_blk[9] | proc_18_input_sync_blk[9] | proc_18_output_sync_blk[9]);
    assign proc_18_data_FIFO_blk[10] = 1'b0;
    assign proc_18_data_PIPO_blk[10] = 1'b0;
    assign proc_18_start_FIFO_blk[10] = 1'b0;
    assign proc_18_TLF_FIFO_blk[10] = 1'b0;
    assign proc_18_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_18_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_18[10] = dl_detect_out ? proc_dep_vld_vec_18_reg[10] : (proc_18_data_FIFO_blk[10] | proc_18_data_PIPO_blk[10] | proc_18_start_FIFO_blk[10] | proc_18_TLF_FIFO_blk[10] | proc_18_input_sync_blk[10] | proc_18_output_sync_blk[10]);
    assign proc_18_data_FIFO_blk[11] = 1'b0;
    assign proc_18_data_PIPO_blk[11] = 1'b0;
    assign proc_18_start_FIFO_blk[11] = 1'b0;
    assign proc_18_TLF_FIFO_blk[11] = 1'b0;
    assign proc_18_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_18_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_18[11] = dl_detect_out ? proc_dep_vld_vec_18_reg[11] : (proc_18_data_FIFO_blk[11] | proc_18_data_PIPO_blk[11] | proc_18_start_FIFO_blk[11] | proc_18_TLF_FIFO_blk[11] | proc_18_input_sync_blk[11] | proc_18_output_sync_blk[11]);
    assign proc_18_data_FIFO_blk[12] = 1'b0;
    assign proc_18_data_PIPO_blk[12] = 1'b0;
    assign proc_18_start_FIFO_blk[12] = 1'b0;
    assign proc_18_TLF_FIFO_blk[12] = 1'b0;
    assign proc_18_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_18_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_18[12] = dl_detect_out ? proc_dep_vld_vec_18_reg[12] : (proc_18_data_FIFO_blk[12] | proc_18_data_PIPO_blk[12] | proc_18_start_FIFO_blk[12] | proc_18_TLF_FIFO_blk[12] | proc_18_input_sync_blk[12] | proc_18_output_sync_blk[12]);
    assign proc_18_data_FIFO_blk[13] = 1'b0;
    assign proc_18_data_PIPO_blk[13] = 1'b0;
    assign proc_18_start_FIFO_blk[13] = 1'b0;
    assign proc_18_TLF_FIFO_blk[13] = 1'b0;
    assign proc_18_input_sync_blk[13] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_18_output_sync_blk[13] = 1'b0;
    assign proc_dep_vld_vec_18[13] = dl_detect_out ? proc_dep_vld_vec_18_reg[13] : (proc_18_data_FIFO_blk[13] | proc_18_data_PIPO_blk[13] | proc_18_start_FIFO_blk[13] | proc_18_TLF_FIFO_blk[13] | proc_18_input_sync_blk[13] | proc_18_output_sync_blk[13]);
    assign proc_18_data_FIFO_blk[14] = 1'b0;
    assign proc_18_data_PIPO_blk[14] = 1'b0;
    assign proc_18_start_FIFO_blk[14] = 1'b0;
    assign proc_18_TLF_FIFO_blk[14] = 1'b0;
    assign proc_18_input_sync_blk[14] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready);
    assign proc_18_output_sync_blk[14] = 1'b0;
    assign proc_dep_vld_vec_18[14] = dl_detect_out ? proc_dep_vld_vec_18_reg[14] : (proc_18_data_FIFO_blk[14] | proc_18_data_PIPO_blk[14] | proc_18_start_FIFO_blk[14] | proc_18_TLF_FIFO_blk[14] | proc_18_input_sync_blk[14] | proc_18_output_sync_blk[14]);
    assign proc_18_data_FIFO_blk[15] = 1'b0;
    assign proc_18_data_PIPO_blk[15] = 1'b0;
    assign proc_18_start_FIFO_blk[15] = 1'b0;
    assign proc_18_TLF_FIFO_blk[15] = 1'b0;
    assign proc_18_input_sync_blk[15] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_18_output_sync_blk[15] = 1'b0;
    assign proc_dep_vld_vec_18[15] = dl_detect_out ? proc_dep_vld_vec_18_reg[15] : (proc_18_data_FIFO_blk[15] | proc_18_data_PIPO_blk[15] | proc_18_start_FIFO_blk[15] | proc_18_TLF_FIFO_blk[15] | proc_18_input_sync_blk[15] | proc_18_output_sync_blk[15]);
    assign proc_18_data_FIFO_blk[16] = 1'b0;
    assign proc_18_data_PIPO_blk[16] = 1'b0;
    assign proc_18_start_FIFO_blk[16] = 1'b0;
    assign proc_18_TLF_FIFO_blk[16] = 1'b0;
    assign proc_18_input_sync_blk[16] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_600.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready);
    assign proc_18_output_sync_blk[16] = 1'b0;
    assign proc_dep_vld_vec_18[16] = dl_detect_out ? proc_dep_vld_vec_18_reg[16] : (proc_18_data_FIFO_blk[16] | proc_18_data_PIPO_blk[16] | proc_18_start_FIFO_blk[16] | proc_18_TLF_FIFO_blk[16] | proc_18_input_sync_blk[16] | proc_18_output_sync_blk[16]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_18_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_18_reg <= proc_dep_vld_vec_18;
        end
    end
    assign in_chan_dep_vld_vec_18[0] = dep_chan_vld_0_18;
    assign in_chan_dep_data_vec_18[35 : 0] = dep_chan_data_0_18;
    assign token_in_vec_18[0] = token_0_18;
    assign in_chan_dep_vld_vec_18[1] = dep_chan_vld_1_18;
    assign in_chan_dep_data_vec_18[71 : 36] = dep_chan_data_1_18;
    assign token_in_vec_18[1] = token_1_18;
    assign in_chan_dep_vld_vec_18[2] = dep_chan_vld_3_18;
    assign in_chan_dep_data_vec_18[107 : 72] = dep_chan_data_3_18;
    assign token_in_vec_18[2] = token_3_18;
    assign in_chan_dep_vld_vec_18[3] = dep_chan_vld_4_18;
    assign in_chan_dep_data_vec_18[143 : 108] = dep_chan_data_4_18;
    assign token_in_vec_18[3] = token_4_18;
    assign in_chan_dep_vld_vec_18[4] = dep_chan_vld_6_18;
    assign in_chan_dep_data_vec_18[179 : 144] = dep_chan_data_6_18;
    assign token_in_vec_18[4] = token_6_18;
    assign in_chan_dep_vld_vec_18[5] = dep_chan_vld_8_18;
    assign in_chan_dep_data_vec_18[215 : 180] = dep_chan_data_8_18;
    assign token_in_vec_18[5] = token_8_18;
    assign in_chan_dep_vld_vec_18[6] = dep_chan_vld_11_18;
    assign in_chan_dep_data_vec_18[251 : 216] = dep_chan_data_11_18;
    assign token_in_vec_18[6] = token_11_18;
    assign in_chan_dep_vld_vec_18[7] = dep_chan_vld_12_18;
    assign in_chan_dep_data_vec_18[287 : 252] = dep_chan_data_12_18;
    assign token_in_vec_18[7] = token_12_18;
    assign in_chan_dep_vld_vec_18[8] = dep_chan_vld_13_18;
    assign in_chan_dep_data_vec_18[323 : 288] = dep_chan_data_13_18;
    assign token_in_vec_18[8] = token_13_18;
    assign in_chan_dep_vld_vec_18[9] = dep_chan_vld_15_18;
    assign in_chan_dep_data_vec_18[359 : 324] = dep_chan_data_15_18;
    assign token_in_vec_18[9] = token_15_18;
    assign in_chan_dep_vld_vec_18[10] = dep_chan_vld_17_18;
    assign in_chan_dep_data_vec_18[395 : 360] = dep_chan_data_17_18;
    assign token_in_vec_18[10] = token_17_18;
    assign in_chan_dep_vld_vec_18[11] = dep_chan_vld_21_18;
    assign in_chan_dep_data_vec_18[431 : 396] = dep_chan_data_21_18;
    assign token_in_vec_18[11] = token_21_18;
    assign in_chan_dep_vld_vec_18[12] = dep_chan_vld_22_18;
    assign in_chan_dep_data_vec_18[467 : 432] = dep_chan_data_22_18;
    assign token_in_vec_18[12] = token_22_18;
    assign in_chan_dep_vld_vec_18[13] = dep_chan_vld_25_18;
    assign in_chan_dep_data_vec_18[503 : 468] = dep_chan_data_25_18;
    assign token_in_vec_18[13] = token_25_18;
    assign in_chan_dep_vld_vec_18[14] = dep_chan_vld_27_18;
    assign in_chan_dep_data_vec_18[539 : 504] = dep_chan_data_27_18;
    assign token_in_vec_18[14] = token_27_18;
    assign in_chan_dep_vld_vec_18[15] = dep_chan_vld_30_18;
    assign in_chan_dep_data_vec_18[575 : 540] = dep_chan_data_30_18;
    assign token_in_vec_18[15] = token_30_18;
    assign in_chan_dep_vld_vec_18[16] = dep_chan_vld_32_18;
    assign in_chan_dep_data_vec_18[611 : 576] = dep_chan_data_32_18;
    assign token_in_vec_18[16] = token_32_18;
    assign dep_chan_vld_18_17 = out_chan_dep_vld_vec_18[0];
    assign dep_chan_data_18_17 = out_chan_dep_data_18;
    assign token_18_17 = token_out_vec_18[0];
    assign dep_chan_vld_18_21 = out_chan_dep_vld_vec_18[1];
    assign dep_chan_data_18_21 = out_chan_dep_data_18;
    assign token_18_21 = token_out_vec_18[1];
    assign dep_chan_vld_18_22 = out_chan_dep_vld_vec_18[2];
    assign dep_chan_data_18_22 = out_chan_dep_data_18;
    assign token_18_22 = token_out_vec_18[2];
    assign dep_chan_vld_18_0 = out_chan_dep_vld_vec_18[3];
    assign dep_chan_data_18_0 = out_chan_dep_data_18;
    assign token_18_0 = token_out_vec_18[3];
    assign dep_chan_vld_18_1 = out_chan_dep_vld_vec_18[4];
    assign dep_chan_data_18_1 = out_chan_dep_data_18;
    assign token_18_1 = token_out_vec_18[4];
    assign dep_chan_vld_18_3 = out_chan_dep_vld_vec_18[5];
    assign dep_chan_data_18_3 = out_chan_dep_data_18;
    assign token_18_3 = token_out_vec_18[5];
    assign dep_chan_vld_18_4 = out_chan_dep_vld_vec_18[6];
    assign dep_chan_data_18_4 = out_chan_dep_data_18;
    assign token_18_4 = token_out_vec_18[6];
    assign dep_chan_vld_18_6 = out_chan_dep_vld_vec_18[7];
    assign dep_chan_data_18_6 = out_chan_dep_data_18;
    assign token_18_6 = token_out_vec_18[7];
    assign dep_chan_vld_18_8 = out_chan_dep_vld_vec_18[8];
    assign dep_chan_data_18_8 = out_chan_dep_data_18;
    assign token_18_8 = token_out_vec_18[8];
    assign dep_chan_vld_18_11 = out_chan_dep_vld_vec_18[9];
    assign dep_chan_data_18_11 = out_chan_dep_data_18;
    assign token_18_11 = token_out_vec_18[9];
    assign dep_chan_vld_18_12 = out_chan_dep_vld_vec_18[10];
    assign dep_chan_data_18_12 = out_chan_dep_data_18;
    assign token_18_12 = token_out_vec_18[10];
    assign dep_chan_vld_18_13 = out_chan_dep_vld_vec_18[11];
    assign dep_chan_data_18_13 = out_chan_dep_data_18;
    assign token_18_13 = token_out_vec_18[11];
    assign dep_chan_vld_18_15 = out_chan_dep_vld_vec_18[12];
    assign dep_chan_data_18_15 = out_chan_dep_data_18;
    assign token_18_15 = token_out_vec_18[12];
    assign dep_chan_vld_18_25 = out_chan_dep_vld_vec_18[13];
    assign dep_chan_data_18_25 = out_chan_dep_data_18;
    assign token_18_25 = token_out_vec_18[13];
    assign dep_chan_vld_18_27 = out_chan_dep_vld_vec_18[14];
    assign dep_chan_data_18_27 = out_chan_dep_data_18;
    assign token_18_27 = token_out_vec_18[14];
    assign dep_chan_vld_18_30 = out_chan_dep_vld_vec_18[15];
    assign dep_chan_data_18_30 = out_chan_dep_data_18;
    assign token_18_30 = token_out_vec_18[15];
    assign dep_chan_vld_18_32 = out_chan_dep_vld_vec_18[16];
    assign dep_chan_data_18_32 = out_chan_dep_data_18;
    assign token_18_32 = token_out_vec_18[16];

    // Process: grp_top_pipeline_fu_600.top_cnr_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 19, 4, 4) cisp_lite_hls_deadlock_detect_unit_19 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_19),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_19),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_19),
        .token_in_vec(token_in_vec_19),
        .dl_detect_in(dl_detect_out),
        .origin(origin[19]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_19),
        .out_chan_dep_data(out_chan_dep_data_19),
        .token_out_vec(token_out_vec_19),
        .dl_detect_out(dl_in_vec[19]));

    assign proc_19_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_cnr_i_U0.enable_blk_n);
    assign proc_19_data_PIPO_blk[0] = 1'b0;
    assign proc_19_start_FIFO_blk[0] = 1'b0;
    assign proc_19_TLF_FIFO_blk[0] = 1'b0;
    assign proc_19_input_sync_blk[0] = 1'b0;
    assign proc_19_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_19[0] = dl_detect_out ? proc_dep_vld_vec_19_reg[0] : (proc_19_data_FIFO_blk[0] | proc_19_data_PIPO_blk[0] | proc_19_start_FIFO_blk[0] | proc_19_TLF_FIFO_blk[0] | proc_19_input_sync_blk[0] | proc_19_output_sync_blk[0]);
    assign proc_19_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_cnr_i_U0.grp_top_strm_copy_8_1_4096_4096_s_fu_120.grp_top_strm_copy_8_1_4096_4096_Pipeline_cols_loop_fu_64.strm_csc_out_v_i22_blk_n) | (~grp_top_pipeline_fu_600.top_cnr_i_U0.width_blk_n) | (~grp_top_pipeline_fu_600.top_cnr_i_U0.height_blk_n);
    assign proc_19_data_PIPO_blk[1] = 1'b0;
    assign proc_19_start_FIFO_blk[1] = 1'b0;
    assign proc_19_TLF_FIFO_blk[1] = 1'b0;
    assign proc_19_input_sync_blk[1] = 1'b0;
    assign proc_19_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_19[1] = dl_detect_out ? proc_dep_vld_vec_19_reg[1] : (proc_19_data_FIFO_blk[1] | proc_19_data_PIPO_blk[1] | proc_19_start_FIFO_blk[1] | proc_19_TLF_FIFO_blk[1] | proc_19_input_sync_blk[1] | proc_19_output_sync_blk[1]);
    assign proc_19_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_cnr_i_U0.grp_top_strm_copy_8_1_4096_4096_s_fu_120.grp_top_strm_copy_8_1_4096_4096_Pipeline_cols_loop_fu_64.strm_cnr_out_v_i25_blk_n);
    assign proc_19_data_PIPO_blk[2] = 1'b0;
    assign proc_19_start_FIFO_blk[2] = 1'b0;
    assign proc_19_TLF_FIFO_blk[2] = 1'b0;
    assign proc_19_input_sync_blk[2] = 1'b0;
    assign proc_19_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_19[2] = dl_detect_out ? proc_dep_vld_vec_19_reg[2] : (proc_19_data_FIFO_blk[2] | proc_19_data_PIPO_blk[2] | proc_19_start_FIFO_blk[2] | proc_19_TLF_FIFO_blk[2] | proc_19_input_sync_blk[2] | proc_19_output_sync_blk[2]);
    assign proc_19_data_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_600.top_cnr_i_U0.ynr_cnr_level_blk_n);
    assign proc_19_data_PIPO_blk[3] = 1'b0;
    assign proc_19_start_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_cnr_i_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_cnr_i_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_cnr_i_U0_U.if_write);
    assign proc_19_TLF_FIFO_blk[3] = 1'b0;
    assign proc_19_input_sync_blk[3] = 1'b0;
    assign proc_19_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_19[3] = dl_detect_out ? proc_dep_vld_vec_19_reg[3] : (proc_19_data_FIFO_blk[3] | proc_19_data_PIPO_blk[3] | proc_19_start_FIFO_blk[3] | proc_19_TLF_FIFO_blk[3] | proc_19_input_sync_blk[3] | proc_19_output_sync_blk[3]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_19_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_19_reg <= proc_dep_vld_vec_19;
        end
    end
    assign in_chan_dep_vld_vec_19[0] = dep_chan_vld_0_19;
    assign in_chan_dep_data_vec_19[35 : 0] = dep_chan_data_0_19;
    assign token_in_vec_19[0] = token_0_19;
    assign in_chan_dep_vld_vec_19[1] = dep_chan_vld_16_19;
    assign in_chan_dep_data_vec_19[71 : 36] = dep_chan_data_16_19;
    assign token_in_vec_19[1] = token_16_19;
    assign in_chan_dep_vld_vec_19[2] = dep_chan_vld_17_19;
    assign in_chan_dep_data_vec_19[107 : 72] = dep_chan_data_17_19;
    assign token_in_vec_19[2] = token_17_19;
    assign in_chan_dep_vld_vec_19[3] = dep_chan_vld_21_19;
    assign in_chan_dep_data_vec_19[143 : 108] = dep_chan_data_21_19;
    assign token_in_vec_19[3] = token_21_19;
    assign dep_chan_vld_19_16 = out_chan_dep_vld_vec_19[0];
    assign dep_chan_data_19_16 = out_chan_dep_data_19;
    assign token_19_16 = token_out_vec_19[0];
    assign dep_chan_vld_19_17 = out_chan_dep_vld_vec_19[1];
    assign dep_chan_data_19_17 = out_chan_dep_data_19;
    assign token_19_17 = token_out_vec_19[1];
    assign dep_chan_vld_19_21 = out_chan_dep_vld_vec_19[2];
    assign dep_chan_data_19_21 = out_chan_dep_data_19;
    assign token_19_21 = token_out_vec_19[2];
    assign dep_chan_vld_19_0 = out_chan_dep_vld_vec_19[3];
    assign dep_chan_data_19_0 = out_chan_dep_data_19;
    assign token_19_0 = token_out_vec_19[3];

    // Process: grp_top_pipeline_fu_600.top_cnr_i_1_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 20, 4, 4) cisp_lite_hls_deadlock_detect_unit_20 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_20),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_20),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_20),
        .token_in_vec(token_in_vec_20),
        .dl_detect_in(dl_detect_out),
        .origin(origin[20]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_20),
        .out_chan_dep_data(out_chan_dep_data_20),
        .token_out_vec(token_out_vec_20),
        .dl_detect_out(dl_in_vec[20]));

    assign proc_20_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_cnr_i_1_U0.enable_blk_n);
    assign proc_20_data_PIPO_blk[0] = 1'b0;
    assign proc_20_start_FIFO_blk[0] = 1'b0;
    assign proc_20_TLF_FIFO_blk[0] = 1'b0;
    assign proc_20_input_sync_blk[0] = 1'b0;
    assign proc_20_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_20[0] = dl_detect_out ? proc_dep_vld_vec_20_reg[0] : (proc_20_data_FIFO_blk[0] | proc_20_data_PIPO_blk[0] | proc_20_start_FIFO_blk[0] | proc_20_TLF_FIFO_blk[0] | proc_20_input_sync_blk[0] | proc_20_output_sync_blk[0]);
    assign proc_20_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_cnr_i_1_U0.grp_top_strm_copy_8_1_4096_4096_s_fu_120.grp_top_strm_copy_8_1_4096_4096_Pipeline_cols_loop_fu_64.strm_csc_out_v_i22_blk_n) | (~grp_top_pipeline_fu_600.top_cnr_i_1_U0.width_blk_n) | (~grp_top_pipeline_fu_600.top_cnr_i_1_U0.height_blk_n);
    assign proc_20_data_PIPO_blk[1] = 1'b0;
    assign proc_20_start_FIFO_blk[1] = 1'b0;
    assign proc_20_TLF_FIFO_blk[1] = 1'b0;
    assign proc_20_input_sync_blk[1] = 1'b0;
    assign proc_20_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_20[1] = dl_detect_out ? proc_dep_vld_vec_20_reg[1] : (proc_20_data_FIFO_blk[1] | proc_20_data_PIPO_blk[1] | proc_20_start_FIFO_blk[1] | proc_20_TLF_FIFO_blk[1] | proc_20_input_sync_blk[1] | proc_20_output_sync_blk[1]);
    assign proc_20_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_cnr_i_1_U0.grp_top_strm_copy_8_1_4096_4096_s_fu_120.grp_top_strm_copy_8_1_4096_4096_Pipeline_cols_loop_fu_64.strm_cnr_out_v_i25_blk_n);
    assign proc_20_data_PIPO_blk[2] = 1'b0;
    assign proc_20_start_FIFO_blk[2] = 1'b0;
    assign proc_20_TLF_FIFO_blk[2] = 1'b0;
    assign proc_20_input_sync_blk[2] = 1'b0;
    assign proc_20_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_20[2] = dl_detect_out ? proc_dep_vld_vec_20_reg[2] : (proc_20_data_FIFO_blk[2] | proc_20_data_PIPO_blk[2] | proc_20_start_FIFO_blk[2] | proc_20_TLF_FIFO_blk[2] | proc_20_input_sync_blk[2] | proc_20_output_sync_blk[2]);
    assign proc_20_data_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_600.top_cnr_i_1_U0.ynr_cnr_level_blk_n);
    assign proc_20_data_PIPO_blk[3] = 1'b0;
    assign proc_20_start_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_cnr_i_1_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_cnr_i_1_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_cnr_i_1_U0_U.if_write);
    assign proc_20_TLF_FIFO_blk[3] = 1'b0;
    assign proc_20_input_sync_blk[3] = 1'b0;
    assign proc_20_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_20[3] = dl_detect_out ? proc_dep_vld_vec_20_reg[3] : (proc_20_data_FIFO_blk[3] | proc_20_data_PIPO_blk[3] | proc_20_start_FIFO_blk[3] | proc_20_TLF_FIFO_blk[3] | proc_20_input_sync_blk[3] | proc_20_output_sync_blk[3]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_20_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_20_reg <= proc_dep_vld_vec_20;
        end
    end
    assign in_chan_dep_vld_vec_20[0] = dep_chan_vld_0_20;
    assign in_chan_dep_data_vec_20[35 : 0] = dep_chan_data_0_20;
    assign token_in_vec_20[0] = token_0_20;
    assign in_chan_dep_vld_vec_20[1] = dep_chan_vld_16_20;
    assign in_chan_dep_data_vec_20[71 : 36] = dep_chan_data_16_20;
    assign token_in_vec_20[1] = token_16_20;
    assign in_chan_dep_vld_vec_20[2] = dep_chan_vld_17_20;
    assign in_chan_dep_data_vec_20[107 : 72] = dep_chan_data_17_20;
    assign token_in_vec_20[2] = token_17_20;
    assign in_chan_dep_vld_vec_20[3] = dep_chan_vld_21_20;
    assign in_chan_dep_data_vec_20[143 : 108] = dep_chan_data_21_20;
    assign token_in_vec_20[3] = token_21_20;
    assign dep_chan_vld_20_16 = out_chan_dep_vld_vec_20[0];
    assign dep_chan_data_20_16 = out_chan_dep_data_20;
    assign token_20_16 = token_out_vec_20[0];
    assign dep_chan_vld_20_17 = out_chan_dep_vld_vec_20[1];
    assign dep_chan_data_20_17 = out_chan_dep_data_20;
    assign token_20_17 = token_out_vec_20[1];
    assign dep_chan_vld_20_21 = out_chan_dep_vld_vec_20[2];
    assign dep_chan_data_20_21 = out_chan_dep_data_20;
    assign token_20_21 = token_out_vec_20[2];
    assign dep_chan_vld_20_0 = out_chan_dep_vld_vec_20[3];
    assign dep_chan_data_20_0 = out_chan_dep_data_20;
    assign token_20_0 = token_out_vec_20[3];

    // Process: grp_top_pipeline_fu_600.top_strm_chn_merge3_8_1_4096_4096_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 21, 4, 4) cisp_lite_hls_deadlock_detect_unit_21 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_21),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_21),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_21),
        .token_in_vec(token_in_vec_21),
        .dl_detect_in(dl_detect_out),
        .origin(origin[21]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_21),
        .out_chan_dep_data(out_chan_dep_data_21),
        .token_out_vec(token_out_vec_21),
        .dl_detect_out(dl_in_vec[21]));

    assign proc_21_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_chn_merge3_8_1_4096_4096_U0.grp_top_strm_chn_merge3_8_1_4096_4096_Pipeline_cols_loop_fu_98.strm_ynr_out_y_i23_blk_n) | (~grp_top_pipeline_fu_600.top_strm_chn_merge3_8_1_4096_4096_U0.width_blk_n) | (~grp_top_pipeline_fu_600.top_strm_chn_merge3_8_1_4096_4096_U0.height_blk_n);
    assign proc_21_data_PIPO_blk[0] = 1'b0;
    assign proc_21_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_strm_chn_merge3_8_1_4096_4096_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_strm_chn_merge3_8_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_strm_chn_merge3_8_1_4096_4096_U0_U.if_write);
    assign proc_21_TLF_FIFO_blk[0] = 1'b0;
    assign proc_21_input_sync_blk[0] = 1'b0;
    assign proc_21_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_21[0] = dl_detect_out ? proc_dep_vld_vec_21_reg[0] : (proc_21_data_FIFO_blk[0] | proc_21_data_PIPO_blk[0] | proc_21_start_FIFO_blk[0] | proc_21_TLF_FIFO_blk[0] | proc_21_input_sync_blk[0] | proc_21_output_sync_blk[0]);
    assign proc_21_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_chn_merge3_8_1_4096_4096_U0.grp_top_strm_chn_merge3_8_1_4096_4096_Pipeline_cols_loop_fu_98.strm_cnr_out_u_i24_blk_n);
    assign proc_21_data_PIPO_blk[1] = 1'b0;
    assign proc_21_start_FIFO_blk[1] = 1'b0;
    assign proc_21_TLF_FIFO_blk[1] = 1'b0;
    assign proc_21_input_sync_blk[1] = 1'b0;
    assign proc_21_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_21[1] = dl_detect_out ? proc_dep_vld_vec_21_reg[1] : (proc_21_data_FIFO_blk[1] | proc_21_data_PIPO_blk[1] | proc_21_start_FIFO_blk[1] | proc_21_TLF_FIFO_blk[1] | proc_21_input_sync_blk[1] | proc_21_output_sync_blk[1]);
    assign proc_21_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_chn_merge3_8_1_4096_4096_U0.grp_top_strm_chn_merge3_8_1_4096_4096_Pipeline_cols_loop_fu_98.strm_cnr_out_v_i25_blk_n);
    assign proc_21_data_PIPO_blk[2] = 1'b0;
    assign proc_21_start_FIFO_blk[2] = 1'b0;
    assign proc_21_TLF_FIFO_blk[2] = 1'b0;
    assign proc_21_input_sync_blk[2] = 1'b0;
    assign proc_21_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_21[2] = dl_detect_out ? proc_dep_vld_vec_21_reg[2] : (proc_21_data_FIFO_blk[2] | proc_21_data_PIPO_blk[2] | proc_21_start_FIFO_blk[2] | proc_21_TLF_FIFO_blk[2] | proc_21_input_sync_blk[2] | proc_21_output_sync_blk[2]);
    assign proc_21_data_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_chn_merge3_8_1_4096_4096_U0.grp_top_strm_chn_merge3_8_1_4096_4096_Pipeline_cols_loop_fu_98.strm_yuv_merge_out_i26_blk_n) | (~grp_top_pipeline_fu_600.top_strm_chn_merge3_8_1_4096_4096_U0.width_c82_blk_n) | (~grp_top_pipeline_fu_600.top_strm_chn_merge3_8_1_4096_4096_U0.height_c96_blk_n);
    assign proc_21_data_PIPO_blk[3] = 1'b0;
    assign proc_21_start_FIFO_blk[3] = 1'b0;
    assign proc_21_TLF_FIFO_blk[3] = 1'b0;
    assign proc_21_input_sync_blk[3] = 1'b0;
    assign proc_21_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_21[3] = dl_detect_out ? proc_dep_vld_vec_21_reg[3] : (proc_21_data_FIFO_blk[3] | proc_21_data_PIPO_blk[3] | proc_21_start_FIFO_blk[3] | proc_21_TLF_FIFO_blk[3] | proc_21_input_sync_blk[3] | proc_21_output_sync_blk[3]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_21_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_21_reg <= proc_dep_vld_vec_21;
        end
    end
    assign in_chan_dep_vld_vec_21[0] = dep_chan_vld_18_21;
    assign in_chan_dep_data_vec_21[35 : 0] = dep_chan_data_18_21;
    assign token_in_vec_21[0] = token_18_21;
    assign in_chan_dep_vld_vec_21[1] = dep_chan_vld_19_21;
    assign in_chan_dep_data_vec_21[71 : 36] = dep_chan_data_19_21;
    assign token_in_vec_21[1] = token_19_21;
    assign in_chan_dep_vld_vec_21[2] = dep_chan_vld_20_21;
    assign in_chan_dep_data_vec_21[107 : 72] = dep_chan_data_20_21;
    assign token_in_vec_21[2] = token_20_21;
    assign in_chan_dep_vld_vec_21[3] = dep_chan_vld_22_21;
    assign in_chan_dep_data_vec_21[143 : 108] = dep_chan_data_22_21;
    assign token_in_vec_21[3] = token_22_21;
    assign dep_chan_vld_21_18 = out_chan_dep_vld_vec_21[0];
    assign dep_chan_data_21_18 = out_chan_dep_data_21;
    assign token_21_18 = token_out_vec_21[0];
    assign dep_chan_vld_21_19 = out_chan_dep_vld_vec_21[1];
    assign dep_chan_data_21_19 = out_chan_dep_data_21;
    assign token_21_19 = token_out_vec_21[1];
    assign dep_chan_vld_21_20 = out_chan_dep_vld_vec_21[2];
    assign dep_chan_data_21_20 = out_chan_dep_data_21;
    assign token_21_20 = token_out_vec_21[2];
    assign dep_chan_vld_21_22 = out_chan_dep_vld_vec_21[3];
    assign dep_chan_data_21_22 = out_chan_dep_data_21;
    assign token_21_22 = token_out_vec_21[3];

    // Process: grp_top_pipeline_fu_600.top_ee_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 22, 4, 4) cisp_lite_hls_deadlock_detect_unit_22 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_22),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_22),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_22),
        .token_in_vec(token_in_vec_22),
        .dl_detect_in(dl_detect_out),
        .origin(origin[22]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_22),
        .out_chan_dep_data(out_chan_dep_data_22),
        .token_out_vec(token_out_vec_22),
        .dl_detect_out(dl_in_vec[22]));

    assign proc_22_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_ee_i_U0.enable_blk_n);
    assign proc_22_data_PIPO_blk[0] = 1'b0;
    assign proc_22_start_FIFO_blk[0] = 1'b0;
    assign proc_22_TLF_FIFO_blk[0] = 1'b0;
    assign proc_22_input_sync_blk[0] = 1'b0;
    assign proc_22_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_22[0] = dl_detect_out ? proc_dep_vld_vec_22_reg[0] : (proc_22_data_FIFO_blk[0] | proc_22_data_PIPO_blk[0] | proc_22_start_FIFO_blk[0] | proc_22_TLF_FIFO_blk[0] | proc_22_input_sync_blk[0] | proc_22_output_sync_blk[0]);
    assign proc_22_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_ee_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_92.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_osd_out_i299_blk_n) | (~grp_top_pipeline_fu_600.top_ee_i_U0.width_blk_n) | (~grp_top_pipeline_fu_600.top_ee_i_U0.height_blk_n);
    assign proc_22_data_PIPO_blk[1] = 1'b0;
    assign proc_22_start_FIFO_blk[1] = 1'b0;
    assign proc_22_TLF_FIFO_blk[1] = 1'b0;
    assign proc_22_input_sync_blk[1] = 1'b0;
    assign proc_22_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_22[1] = dl_detect_out ? proc_dep_vld_vec_22_reg[1] : (proc_22_data_FIFO_blk[1] | proc_22_data_PIPO_blk[1] | proc_22_start_FIFO_blk[1] | proc_22_TLF_FIFO_blk[1] | proc_22_input_sync_blk[1] | proc_22_output_sync_blk[1]);
    assign proc_22_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_ee_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_92.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_vip_out_136_blk_n) | (~grp_top_pipeline_fu_600.top_ee_i_U0.width_c81_blk_n) | (~grp_top_pipeline_fu_600.top_ee_i_U0.height_c95_blk_n);
    assign proc_22_data_PIPO_blk[2] = 1'b0;
    assign proc_22_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_strm_copy2_24_1_4096_4096_U0_U.if_full_n & grp_top_pipeline_fu_600.top_ee_i_U0.ap_start & ~grp_top_pipeline_fu_600.top_ee_i_U0.real_start & (trans_in_cnt_7 == trans_out_cnt_7) & ~grp_top_pipeline_fu_600.start_for_top_strm_copy2_24_1_4096_4096_U0_U.if_read);
    assign proc_22_TLF_FIFO_blk[2] = 1'b0;
    assign proc_22_input_sync_blk[2] = 1'b0;
    assign proc_22_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_22[2] = dl_detect_out ? proc_dep_vld_vec_22_reg[2] : (proc_22_data_FIFO_blk[2] | proc_22_data_PIPO_blk[2] | proc_22_start_FIFO_blk[2] | proc_22_TLF_FIFO_blk[2] | proc_22_input_sync_blk[2] | proc_22_output_sync_blk[2]);
    assign proc_22_data_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_600.top_ee_i_U0.ee_strength_blk_n);
    assign proc_22_data_PIPO_blk[3] = 1'b0;
    assign proc_22_start_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_ee_i_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_ee_i_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_ee_i_U0_U.if_write);
    assign proc_22_TLF_FIFO_blk[3] = 1'b0;
    assign proc_22_input_sync_blk[3] = 1'b0;
    assign proc_22_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_22[3] = dl_detect_out ? proc_dep_vld_vec_22_reg[3] : (proc_22_data_FIFO_blk[3] | proc_22_data_PIPO_blk[3] | proc_22_start_FIFO_blk[3] | proc_22_TLF_FIFO_blk[3] | proc_22_input_sync_blk[3] | proc_22_output_sync_blk[3]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_22_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_22_reg <= proc_dep_vld_vec_22;
        end
    end
    assign in_chan_dep_vld_vec_22[0] = dep_chan_vld_0_22;
    assign in_chan_dep_data_vec_22[35 : 0] = dep_chan_data_0_22;
    assign token_in_vec_22[0] = token_0_22;
    assign in_chan_dep_vld_vec_22[1] = dep_chan_vld_18_22;
    assign in_chan_dep_data_vec_22[71 : 36] = dep_chan_data_18_22;
    assign token_in_vec_22[1] = token_18_22;
    assign in_chan_dep_vld_vec_22[2] = dep_chan_vld_21_22;
    assign in_chan_dep_data_vec_22[107 : 72] = dep_chan_data_21_22;
    assign token_in_vec_22[2] = token_21_22;
    assign in_chan_dep_vld_vec_22[3] = dep_chan_vld_23_22;
    assign in_chan_dep_data_vec_22[143 : 108] = dep_chan_data_23_22;
    assign token_in_vec_22[3] = token_23_22;
    assign dep_chan_vld_22_18 = out_chan_dep_vld_vec_22[0];
    assign dep_chan_data_22_18 = out_chan_dep_data_22;
    assign token_22_18 = token_out_vec_22[0];
    assign dep_chan_vld_22_21 = out_chan_dep_vld_vec_22[1];
    assign dep_chan_data_22_21 = out_chan_dep_data_22;
    assign token_22_21 = token_out_vec_22[1];
    assign dep_chan_vld_22_23 = out_chan_dep_vld_vec_22[2];
    assign dep_chan_data_22_23 = out_chan_dep_data_22;
    assign token_22_23 = token_out_vec_22[2];
    assign dep_chan_vld_22_0 = out_chan_dep_vld_vec_22[3];
    assign dep_chan_data_22_0 = out_chan_dep_data_22;
    assign token_22_0 = token_out_vec_22[3];

    // Process: grp_top_pipeline_fu_600.top_strm_copy2_24_1_4096_4096_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 23, 3, 3) cisp_lite_hls_deadlock_detect_unit_23 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_23),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_23),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_23),
        .token_in_vec(token_in_vec_23),
        .dl_detect_in(dl_detect_out),
        .origin(origin[23]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_23),
        .out_chan_dep_data(out_chan_dep_data_23),
        .token_out_vec(token_out_vec_23),
        .dl_detect_out(dl_in_vec[23]));

    assign proc_23_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_copy2_24_1_4096_4096_U0.grp_top_strm_copy2_24_1_4096_4096_Pipeline_cols_loop_fu_118.strm_isp_out32_blk_n) | (~grp_top_pipeline_fu_600.top_strm_copy2_24_1_4096_4096_U0.width_blk_n) | (~grp_top_pipeline_fu_600.top_strm_copy2_24_1_4096_4096_U0.height_blk_n);
    assign proc_23_data_PIPO_blk[0] = 1'b0;
    assign proc_23_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_strm_copy2_24_1_4096_4096_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_strm_copy2_24_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_strm_copy2_24_1_4096_4096_U0_U.if_write);
    assign proc_23_TLF_FIFO_blk[0] = 1'b0;
    assign proc_23_input_sync_blk[0] = 1'b0;
    assign proc_23_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_23[0] = dl_detect_out ? proc_dep_vld_vec_23_reg[0] : (proc_23_data_FIFO_blk[0] | proc_23_data_PIPO_blk[0] | proc_23_start_FIFO_blk[0] | proc_23_TLF_FIFO_blk[0] | proc_23_input_sync_blk[0] | proc_23_output_sync_blk[0]);
    assign proc_23_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_copy2_24_1_4096_4096_U0.grp_top_strm_copy2_24_1_4096_4096_Pipeline_cols_loop_fu_118.strm_vip_in33_blk_n) | (~grp_top_pipeline_fu_600.top_strm_copy2_24_1_4096_4096_U0.width_c80_blk_n) | (~grp_top_pipeline_fu_600.top_strm_copy2_24_1_4096_4096_U0.height_c94_blk_n);
    assign proc_23_data_PIPO_blk[1] = 1'b0;
    assign proc_23_start_FIFO_blk[1] = 1'b0;
    assign proc_23_TLF_FIFO_blk[1] = 1'b0;
    assign proc_23_input_sync_blk[1] = 1'b0;
    assign proc_23_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_23[1] = dl_detect_out ? proc_dep_vld_vec_23_reg[1] : (proc_23_data_FIFO_blk[1] | proc_23_data_PIPO_blk[1] | proc_23_start_FIFO_blk[1] | proc_23_TLF_FIFO_blk[1] | proc_23_input_sync_blk[1] | proc_23_output_sync_blk[1]);
    assign proc_23_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_copy2_24_1_4096_4096_U0.grp_top_strm_copy2_24_1_4096_4096_Pipeline_cols_loop_fu_118.strm_vip_in_134_blk_n) | (~grp_top_pipeline_fu_600.top_strm_copy2_24_1_4096_4096_U0.width_c_blk_n) | (~grp_top_pipeline_fu_600.top_strm_copy2_24_1_4096_4096_U0.height_c_blk_n);
    assign proc_23_data_PIPO_blk[2] = 1'b0;
    assign proc_23_start_FIFO_blk[2] = 1'b0;
    assign proc_23_TLF_FIFO_blk[2] = 1'b0;
    assign proc_23_input_sync_blk[2] = 1'b0;
    assign proc_23_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_23[2] = dl_detect_out ? proc_dep_vld_vec_23_reg[2] : (proc_23_data_FIFO_blk[2] | proc_23_data_PIPO_blk[2] | proc_23_start_FIFO_blk[2] | proc_23_TLF_FIFO_blk[2] | proc_23_input_sync_blk[2] | proc_23_output_sync_blk[2]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_23_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_23_reg <= proc_dep_vld_vec_23;
        end
    end
    assign in_chan_dep_vld_vec_23[0] = dep_chan_vld_22_23;
    assign in_chan_dep_data_vec_23[35 : 0] = dep_chan_data_22_23;
    assign token_in_vec_23[0] = token_22_23;
    assign in_chan_dep_vld_vec_23[1] = dep_chan_vld_24_23;
    assign in_chan_dep_data_vec_23[71 : 36] = dep_chan_data_24_23;
    assign token_in_vec_23[1] = token_24_23;
    assign in_chan_dep_vld_vec_23[2] = dep_chan_vld_29_23;
    assign in_chan_dep_data_vec_23[107 : 72] = dep_chan_data_29_23;
    assign token_in_vec_23[2] = token_29_23;
    assign dep_chan_vld_23_22 = out_chan_dep_vld_vec_23[0];
    assign dep_chan_data_23_22 = out_chan_dep_data_23;
    assign token_23_22 = token_out_vec_23[0];
    assign dep_chan_vld_23_24 = out_chan_dep_vld_vec_23[1];
    assign dep_chan_data_23_24 = out_chan_dep_data_23;
    assign token_23_24 = token_out_vec_23[1];
    assign dep_chan_vld_23_29 = out_chan_dep_vld_vec_23[2];
    assign dep_chan_data_23_29 = out_chan_dep_data_23;
    assign token_23_29 = token_out_vec_23[2];

    // Process: grp_top_pipeline_fu_600.top_yuv2rgb_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 24, 3, 3) cisp_lite_hls_deadlock_detect_unit_24 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_24),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_24),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_24),
        .token_in_vec(token_in_vec_24),
        .dl_detect_in(dl_detect_out),
        .origin(origin[24]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_24),
        .out_chan_dep_data(out_chan_dep_data_24),
        .token_out_vec(token_out_vec_24),
        .dl_detect_out(dl_in_vec[24]));

    assign proc_24_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_yuv2rgb_i_U0.vip_enable_blk_n);
    assign proc_24_data_PIPO_blk[0] = 1'b0;
    assign proc_24_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_yuv2rgb_i_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_yuv2rgb_i_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_yuv2rgb_i_U0_U.if_write);
    assign proc_24_TLF_FIFO_blk[0] = 1'b0;
    assign proc_24_input_sync_blk[0] = 1'b0;
    assign proc_24_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_24[0] = dl_detect_out ? proc_dep_vld_vec_24_reg[0] : (proc_24_data_FIFO_blk[0] | proc_24_data_PIPO_blk[0] | proc_24_start_FIFO_blk[0] | proc_24_TLF_FIFO_blk[0] | proc_24_input_sync_blk[0] | proc_24_output_sync_blk[0]);
    assign proc_24_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_yuv2rgb_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_56.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_osd_out_i299_blk_n) | (~grp_top_pipeline_fu_600.top_yuv2rgb_i_U0.width_blk_n) | (~grp_top_pipeline_fu_600.top_yuv2rgb_i_U0.height_blk_n);
    assign proc_24_data_PIPO_blk[1] = 1'b0;
    assign proc_24_start_FIFO_blk[1] = 1'b0;
    assign proc_24_TLF_FIFO_blk[1] = 1'b0;
    assign proc_24_input_sync_blk[1] = 1'b0;
    assign proc_24_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_24[1] = dl_detect_out ? proc_dep_vld_vec_24_reg[1] : (proc_24_data_FIFO_blk[1] | proc_24_data_PIPO_blk[1] | proc_24_start_FIFO_blk[1] | proc_24_TLF_FIFO_blk[1] | proc_24_input_sync_blk[1] | proc_24_output_sync_blk[1]);
    assign proc_24_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_yuv2rgb_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_56.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_vip_out_136_blk_n);
    assign proc_24_data_PIPO_blk[2] = 1'b0;
    assign proc_24_start_FIFO_blk[2] = 1'b0;
    assign proc_24_TLF_FIFO_blk[2] = 1'b0;
    assign proc_24_input_sync_blk[2] = 1'b0;
    assign proc_24_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_24[2] = dl_detect_out ? proc_dep_vld_vec_24_reg[2] : (proc_24_data_FIFO_blk[2] | proc_24_data_PIPO_blk[2] | proc_24_start_FIFO_blk[2] | proc_24_TLF_FIFO_blk[2] | proc_24_input_sync_blk[2] | proc_24_output_sync_blk[2]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_24_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_24_reg <= proc_dep_vld_vec_24;
        end
    end
    assign in_chan_dep_vld_vec_24[0] = dep_chan_vld_0_24;
    assign in_chan_dep_data_vec_24[35 : 0] = dep_chan_data_0_24;
    assign token_in_vec_24[0] = token_0_24;
    assign in_chan_dep_vld_vec_24[1] = dep_chan_vld_23_24;
    assign in_chan_dep_data_vec_24[71 : 36] = dep_chan_data_23_24;
    assign token_in_vec_24[1] = token_23_24;
    assign in_chan_dep_vld_vec_24[2] = dep_chan_vld_25_24;
    assign in_chan_dep_data_vec_24[107 : 72] = dep_chan_data_25_24;
    assign token_in_vec_24[2] = token_25_24;
    assign dep_chan_vld_24_0 = out_chan_dep_vld_vec_24[0];
    assign dep_chan_data_24_0 = out_chan_dep_data_24;
    assign token_24_0 = token_out_vec_24[0];
    assign dep_chan_vld_24_23 = out_chan_dep_vld_vec_24[1];
    assign dep_chan_data_24_23 = out_chan_dep_data_24;
    assign token_24_23 = token_out_vec_24[1];
    assign dep_chan_vld_24_25 = out_chan_dep_vld_vec_24[2];
    assign dep_chan_data_24_25 = out_chan_dep_data_24;
    assign token_24_25 = token_out_vec_24[2];

    // Process: grp_top_pipeline_fu_600.top_crop_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 25, 16, 16) cisp_lite_hls_deadlock_detect_unit_25 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_25),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_25),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_25),
        .token_in_vec(token_in_vec_25),
        .dl_detect_in(dl_detect_out),
        .origin(origin[25]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_25),
        .out_chan_dep_data(out_chan_dep_data_25),
        .token_out_vec(token_out_vec_25),
        .dl_detect_out(dl_in_vec[25]));

    assign proc_25_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_crop_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_84.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_osd_out_i299_blk_n);
    assign proc_25_data_PIPO_blk[0] = 1'b0;
    assign proc_25_start_FIFO_blk[0] = 1'b0;
    assign proc_25_TLF_FIFO_blk[0] = 1'b0;
    assign proc_25_input_sync_blk[0] = 1'b0;
    assign proc_25_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_25[0] = dl_detect_out ? proc_dep_vld_vec_25_reg[0] : (proc_25_data_FIFO_blk[0] | proc_25_data_PIPO_blk[0] | proc_25_start_FIFO_blk[0] | proc_25_TLF_FIFO_blk[0] | proc_25_input_sync_blk[0] | proc_25_output_sync_blk[0]);
    assign proc_25_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_crop_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_84.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_vip_out_136_blk_n) | (~grp_top_pipeline_fu_600.top_crop_i_U0.vip_enable_c115_blk_n);
    assign proc_25_data_PIPO_blk[1] = 1'b0;
    assign proc_25_start_FIFO_blk[1] = 1'b0;
    assign proc_25_TLF_FIFO_blk[1] = 1'b0;
    assign proc_25_input_sync_blk[1] = 1'b0;
    assign proc_25_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_25[1] = dl_detect_out ? proc_dep_vld_vec_25_reg[1] : (proc_25_data_FIFO_blk[1] | proc_25_data_PIPO_blk[1] | proc_25_start_FIFO_blk[1] | proc_25_TLF_FIFO_blk[1] | proc_25_input_sync_blk[1] | proc_25_output_sync_blk[1]);
    assign proc_25_data_FIFO_blk[2] = 1'b0;
    assign proc_25_data_PIPO_blk[2] = 1'b0;
    assign proc_25_start_FIFO_blk[2] = 1'b0;
    assign proc_25_TLF_FIFO_blk[2] = 1'b0;
    assign proc_25_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready);
    assign proc_25_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_25[2] = dl_detect_out ? proc_dep_vld_vec_25_reg[2] : (proc_25_data_FIFO_blk[2] | proc_25_data_PIPO_blk[2] | proc_25_start_FIFO_blk[2] | proc_25_TLF_FIFO_blk[2] | proc_25_input_sync_blk[2] | proc_25_output_sync_blk[2]);
    assign proc_25_data_FIFO_blk[3] = 1'b0;
    assign proc_25_data_PIPO_blk[3] = 1'b0;
    assign proc_25_start_FIFO_blk[3] = 1'b0;
    assign proc_25_TLF_FIFO_blk[3] = 1'b0;
    assign proc_25_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_25_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_25[3] = dl_detect_out ? proc_dep_vld_vec_25_reg[3] : (proc_25_data_FIFO_blk[3] | proc_25_data_PIPO_blk[3] | proc_25_start_FIFO_blk[3] | proc_25_TLF_FIFO_blk[3] | proc_25_input_sync_blk[3] | proc_25_output_sync_blk[3]);
    assign proc_25_data_FIFO_blk[4] = 1'b0;
    assign proc_25_data_PIPO_blk[4] = 1'b0;
    assign proc_25_start_FIFO_blk[4] = 1'b0;
    assign proc_25_TLF_FIFO_blk[4] = 1'b0;
    assign proc_25_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_25_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_25[4] = dl_detect_out ? proc_dep_vld_vec_25_reg[4] : (proc_25_data_FIFO_blk[4] | proc_25_data_PIPO_blk[4] | proc_25_start_FIFO_blk[4] | proc_25_TLF_FIFO_blk[4] | proc_25_input_sync_blk[4] | proc_25_output_sync_blk[4]);
    assign proc_25_data_FIFO_blk[5] = 1'b0;
    assign proc_25_data_PIPO_blk[5] = 1'b0;
    assign proc_25_start_FIFO_blk[5] = 1'b0;
    assign proc_25_TLF_FIFO_blk[5] = 1'b0;
    assign proc_25_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_25_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_25[5] = dl_detect_out ? proc_dep_vld_vec_25_reg[5] : (proc_25_data_FIFO_blk[5] | proc_25_data_PIPO_blk[5] | proc_25_start_FIFO_blk[5] | proc_25_TLF_FIFO_blk[5] | proc_25_input_sync_blk[5] | proc_25_output_sync_blk[5]);
    assign proc_25_data_FIFO_blk[6] = 1'b0;
    assign proc_25_data_PIPO_blk[6] = 1'b0;
    assign proc_25_start_FIFO_blk[6] = 1'b0;
    assign proc_25_TLF_FIFO_blk[6] = 1'b0;
    assign proc_25_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready);
    assign proc_25_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_25[6] = dl_detect_out ? proc_dep_vld_vec_25_reg[6] : (proc_25_data_FIFO_blk[6] | proc_25_data_PIPO_blk[6] | proc_25_start_FIFO_blk[6] | proc_25_TLF_FIFO_blk[6] | proc_25_input_sync_blk[6] | proc_25_output_sync_blk[6]);
    assign proc_25_data_FIFO_blk[7] = 1'b0;
    assign proc_25_data_PIPO_blk[7] = 1'b0;
    assign proc_25_start_FIFO_blk[7] = 1'b0;
    assign proc_25_TLF_FIFO_blk[7] = 1'b0;
    assign proc_25_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_25_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_25[7] = dl_detect_out ? proc_dep_vld_vec_25_reg[7] : (proc_25_data_FIFO_blk[7] | proc_25_data_PIPO_blk[7] | proc_25_start_FIFO_blk[7] | proc_25_TLF_FIFO_blk[7] | proc_25_input_sync_blk[7] | proc_25_output_sync_blk[7]);
    assign proc_25_data_FIFO_blk[8] = 1'b0;
    assign proc_25_data_PIPO_blk[8] = 1'b0;
    assign proc_25_start_FIFO_blk[8] = 1'b0;
    assign proc_25_TLF_FIFO_blk[8] = 1'b0;
    assign proc_25_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_25_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_25[8] = dl_detect_out ? proc_dep_vld_vec_25_reg[8] : (proc_25_data_FIFO_blk[8] | proc_25_data_PIPO_blk[8] | proc_25_start_FIFO_blk[8] | proc_25_TLF_FIFO_blk[8] | proc_25_input_sync_blk[8] | proc_25_output_sync_blk[8]);
    assign proc_25_data_FIFO_blk[9] = 1'b0;
    assign proc_25_data_PIPO_blk[9] = 1'b0;
    assign proc_25_start_FIFO_blk[9] = 1'b0;
    assign proc_25_TLF_FIFO_blk[9] = 1'b0;
    assign proc_25_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_25_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_25[9] = dl_detect_out ? proc_dep_vld_vec_25_reg[9] : (proc_25_data_FIFO_blk[9] | proc_25_data_PIPO_blk[9] | proc_25_start_FIFO_blk[9] | proc_25_TLF_FIFO_blk[9] | proc_25_input_sync_blk[9] | proc_25_output_sync_blk[9]);
    assign proc_25_data_FIFO_blk[10] = 1'b0;
    assign proc_25_data_PIPO_blk[10] = 1'b0;
    assign proc_25_start_FIFO_blk[10] = 1'b0;
    assign proc_25_TLF_FIFO_blk[10] = 1'b0;
    assign proc_25_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_25_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_25[10] = dl_detect_out ? proc_dep_vld_vec_25_reg[10] : (proc_25_data_FIFO_blk[10] | proc_25_data_PIPO_blk[10] | proc_25_start_FIFO_blk[10] | proc_25_TLF_FIFO_blk[10] | proc_25_input_sync_blk[10] | proc_25_output_sync_blk[10]);
    assign proc_25_data_FIFO_blk[11] = 1'b0;
    assign proc_25_data_PIPO_blk[11] = 1'b0;
    assign proc_25_start_FIFO_blk[11] = 1'b0;
    assign proc_25_TLF_FIFO_blk[11] = 1'b0;
    assign proc_25_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_25_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_25[11] = dl_detect_out ? proc_dep_vld_vec_25_reg[11] : (proc_25_data_FIFO_blk[11] | proc_25_data_PIPO_blk[11] | proc_25_start_FIFO_blk[11] | proc_25_TLF_FIFO_blk[11] | proc_25_input_sync_blk[11] | proc_25_output_sync_blk[11]);
    assign proc_25_data_FIFO_blk[12] = 1'b0;
    assign proc_25_data_PIPO_blk[12] = 1'b0;
    assign proc_25_start_FIFO_blk[12] = 1'b0;
    assign proc_25_TLF_FIFO_blk[12] = 1'b0;
    assign proc_25_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_25_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_25[12] = dl_detect_out ? proc_dep_vld_vec_25_reg[12] : (proc_25_data_FIFO_blk[12] | proc_25_data_PIPO_blk[12] | proc_25_start_FIFO_blk[12] | proc_25_TLF_FIFO_blk[12] | proc_25_input_sync_blk[12] | proc_25_output_sync_blk[12]);
    assign proc_25_data_FIFO_blk[13] = 1'b0;
    assign proc_25_data_PIPO_blk[13] = 1'b0;
    assign proc_25_start_FIFO_blk[13] = 1'b0;
    assign proc_25_TLF_FIFO_blk[13] = 1'b0;
    assign proc_25_input_sync_blk[13] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready);
    assign proc_25_output_sync_blk[13] = 1'b0;
    assign proc_dep_vld_vec_25[13] = dl_detect_out ? proc_dep_vld_vec_25_reg[13] : (proc_25_data_FIFO_blk[13] | proc_25_data_PIPO_blk[13] | proc_25_start_FIFO_blk[13] | proc_25_TLF_FIFO_blk[13] | proc_25_input_sync_blk[13] | proc_25_output_sync_blk[13]);
    assign proc_25_data_FIFO_blk[14] = 1'b0;
    assign proc_25_data_PIPO_blk[14] = 1'b0;
    assign proc_25_start_FIFO_blk[14] = 1'b0;
    assign proc_25_TLF_FIFO_blk[14] = 1'b0;
    assign proc_25_input_sync_blk[14] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_25_output_sync_blk[14] = 1'b0;
    assign proc_dep_vld_vec_25[14] = dl_detect_out ? proc_dep_vld_vec_25_reg[14] : (proc_25_data_FIFO_blk[14] | proc_25_data_PIPO_blk[14] | proc_25_start_FIFO_blk[14] | proc_25_TLF_FIFO_blk[14] | proc_25_input_sync_blk[14] | proc_25_output_sync_blk[14]);
    assign proc_25_data_FIFO_blk[15] = 1'b0;
    assign proc_25_data_PIPO_blk[15] = 1'b0;
    assign proc_25_start_FIFO_blk[15] = 1'b0;
    assign proc_25_TLF_FIFO_blk[15] = 1'b0;
    assign proc_25_input_sync_blk[15] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready);
    assign proc_25_output_sync_blk[15] = 1'b0;
    assign proc_dep_vld_vec_25[15] = dl_detect_out ? proc_dep_vld_vec_25_reg[15] : (proc_25_data_FIFO_blk[15] | proc_25_data_PIPO_blk[15] | proc_25_start_FIFO_blk[15] | proc_25_TLF_FIFO_blk[15] | proc_25_input_sync_blk[15] | proc_25_output_sync_blk[15]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_25_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_25_reg <= proc_dep_vld_vec_25;
        end
    end
    assign in_chan_dep_vld_vec_25[0] = dep_chan_vld_0_25;
    assign in_chan_dep_data_vec_25[35 : 0] = dep_chan_data_0_25;
    assign token_in_vec_25[0] = token_0_25;
    assign in_chan_dep_vld_vec_25[1] = dep_chan_vld_1_25;
    assign in_chan_dep_data_vec_25[71 : 36] = dep_chan_data_1_25;
    assign token_in_vec_25[1] = token_1_25;
    assign in_chan_dep_vld_vec_25[2] = dep_chan_vld_3_25;
    assign in_chan_dep_data_vec_25[107 : 72] = dep_chan_data_3_25;
    assign token_in_vec_25[2] = token_3_25;
    assign in_chan_dep_vld_vec_25[3] = dep_chan_vld_4_25;
    assign in_chan_dep_data_vec_25[143 : 108] = dep_chan_data_4_25;
    assign token_in_vec_25[3] = token_4_25;
    assign in_chan_dep_vld_vec_25[4] = dep_chan_vld_6_25;
    assign in_chan_dep_data_vec_25[179 : 144] = dep_chan_data_6_25;
    assign token_in_vec_25[4] = token_6_25;
    assign in_chan_dep_vld_vec_25[5] = dep_chan_vld_8_25;
    assign in_chan_dep_data_vec_25[215 : 180] = dep_chan_data_8_25;
    assign token_in_vec_25[5] = token_8_25;
    assign in_chan_dep_vld_vec_25[6] = dep_chan_vld_11_25;
    assign in_chan_dep_data_vec_25[251 : 216] = dep_chan_data_11_25;
    assign token_in_vec_25[6] = token_11_25;
    assign in_chan_dep_vld_vec_25[7] = dep_chan_vld_12_25;
    assign in_chan_dep_data_vec_25[287 : 252] = dep_chan_data_12_25;
    assign token_in_vec_25[7] = token_12_25;
    assign in_chan_dep_vld_vec_25[8] = dep_chan_vld_13_25;
    assign in_chan_dep_data_vec_25[323 : 288] = dep_chan_data_13_25;
    assign token_in_vec_25[8] = token_13_25;
    assign in_chan_dep_vld_vec_25[9] = dep_chan_vld_15_25;
    assign in_chan_dep_data_vec_25[359 : 324] = dep_chan_data_15_25;
    assign token_in_vec_25[9] = token_15_25;
    assign in_chan_dep_vld_vec_25[10] = dep_chan_vld_18_25;
    assign in_chan_dep_data_vec_25[395 : 360] = dep_chan_data_18_25;
    assign token_in_vec_25[10] = token_18_25;
    assign in_chan_dep_vld_vec_25[11] = dep_chan_vld_24_25;
    assign in_chan_dep_data_vec_25[431 : 396] = dep_chan_data_24_25;
    assign token_in_vec_25[11] = token_24_25;
    assign in_chan_dep_vld_vec_25[12] = dep_chan_vld_26_25;
    assign in_chan_dep_data_vec_25[467 : 432] = dep_chan_data_26_25;
    assign token_in_vec_25[12] = token_26_25;
    assign in_chan_dep_vld_vec_25[13] = dep_chan_vld_27_25;
    assign in_chan_dep_data_vec_25[503 : 468] = dep_chan_data_27_25;
    assign token_in_vec_25[13] = token_27_25;
    assign in_chan_dep_vld_vec_25[14] = dep_chan_vld_30_25;
    assign in_chan_dep_data_vec_25[539 : 504] = dep_chan_data_30_25;
    assign token_in_vec_25[14] = token_30_25;
    assign in_chan_dep_vld_vec_25[15] = dep_chan_vld_32_25;
    assign in_chan_dep_data_vec_25[575 : 540] = dep_chan_data_32_25;
    assign token_in_vec_25[15] = token_32_25;
    assign dep_chan_vld_25_24 = out_chan_dep_vld_vec_25[0];
    assign dep_chan_data_25_24 = out_chan_dep_data_25;
    assign token_25_24 = token_out_vec_25[0];
    assign dep_chan_vld_25_26 = out_chan_dep_vld_vec_25[1];
    assign dep_chan_data_25_26 = out_chan_dep_data_25;
    assign token_25_26 = token_out_vec_25[1];
    assign dep_chan_vld_25_0 = out_chan_dep_vld_vec_25[2];
    assign dep_chan_data_25_0 = out_chan_dep_data_25;
    assign token_25_0 = token_out_vec_25[2];
    assign dep_chan_vld_25_1 = out_chan_dep_vld_vec_25[3];
    assign dep_chan_data_25_1 = out_chan_dep_data_25;
    assign token_25_1 = token_out_vec_25[3];
    assign dep_chan_vld_25_3 = out_chan_dep_vld_vec_25[4];
    assign dep_chan_data_25_3 = out_chan_dep_data_25;
    assign token_25_3 = token_out_vec_25[4];
    assign dep_chan_vld_25_4 = out_chan_dep_vld_vec_25[5];
    assign dep_chan_data_25_4 = out_chan_dep_data_25;
    assign token_25_4 = token_out_vec_25[5];
    assign dep_chan_vld_25_6 = out_chan_dep_vld_vec_25[6];
    assign dep_chan_data_25_6 = out_chan_dep_data_25;
    assign token_25_6 = token_out_vec_25[6];
    assign dep_chan_vld_25_8 = out_chan_dep_vld_vec_25[7];
    assign dep_chan_data_25_8 = out_chan_dep_data_25;
    assign token_25_8 = token_out_vec_25[7];
    assign dep_chan_vld_25_11 = out_chan_dep_vld_vec_25[8];
    assign dep_chan_data_25_11 = out_chan_dep_data_25;
    assign token_25_11 = token_out_vec_25[8];
    assign dep_chan_vld_25_12 = out_chan_dep_vld_vec_25[9];
    assign dep_chan_data_25_12 = out_chan_dep_data_25;
    assign token_25_12 = token_out_vec_25[9];
    assign dep_chan_vld_25_13 = out_chan_dep_vld_vec_25[10];
    assign dep_chan_data_25_13 = out_chan_dep_data_25;
    assign token_25_13 = token_out_vec_25[10];
    assign dep_chan_vld_25_15 = out_chan_dep_vld_vec_25[11];
    assign dep_chan_data_25_15 = out_chan_dep_data_25;
    assign token_25_15 = token_out_vec_25[11];
    assign dep_chan_vld_25_18 = out_chan_dep_vld_vec_25[12];
    assign dep_chan_data_25_18 = out_chan_dep_data_25;
    assign token_25_18 = token_out_vec_25[12];
    assign dep_chan_vld_25_27 = out_chan_dep_vld_vec_25[13];
    assign dep_chan_data_25_27 = out_chan_dep_data_25;
    assign token_25_27 = token_out_vec_25[13];
    assign dep_chan_vld_25_30 = out_chan_dep_vld_vec_25[14];
    assign dep_chan_data_25_30 = out_chan_dep_data_25;
    assign token_25_30 = token_out_vec_25[14];
    assign dep_chan_vld_25_32 = out_chan_dep_vld_vec_25[15];
    assign dep_chan_data_25_32 = out_chan_dep_data_25;
    assign token_25_32 = token_out_vec_25[15];

    // Process: grp_top_pipeline_fu_600.top_dscale_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 26, 3, 3) cisp_lite_hls_deadlock_detect_unit_26 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_26),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_26),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_26),
        .token_in_vec(token_in_vec_26),
        .dl_detect_in(dl_detect_out),
        .origin(origin[26]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_26),
        .out_chan_dep_data(out_chan_dep_data_26),
        .token_out_vec(token_out_vec_26),
        .dl_detect_out(dl_in_vec[26]));

    assign proc_26_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_dscale_i_U0.vip_enable_blk_n) | (~grp_top_pipeline_fu_600.top_dscale_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_76.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_osd_out_i299_blk_n);
    assign proc_26_data_PIPO_blk[0] = 1'b0;
    assign proc_26_start_FIFO_blk[0] = 1'b0;
    assign proc_26_TLF_FIFO_blk[0] = 1'b0;
    assign proc_26_input_sync_blk[0] = 1'b0;
    assign proc_26_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_26[0] = dl_detect_out ? proc_dep_vld_vec_26_reg[0] : (proc_26_data_FIFO_blk[0] | proc_26_data_PIPO_blk[0] | proc_26_start_FIFO_blk[0] | proc_26_TLF_FIFO_blk[0] | proc_26_input_sync_blk[0] | proc_26_output_sync_blk[0]);
    assign proc_26_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_dscale_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_76.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_vip_out_136_blk_n);
    assign proc_26_data_PIPO_blk[1] = 1'b0;
    assign proc_26_start_FIFO_blk[1] = 1'b0;
    assign proc_26_TLF_FIFO_blk[1] = 1'b0;
    assign proc_26_input_sync_blk[1] = 1'b0;
    assign proc_26_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_26[1] = dl_detect_out ? proc_dep_vld_vec_26_reg[1] : (proc_26_data_FIFO_blk[1] | proc_26_data_PIPO_blk[1] | proc_26_start_FIFO_blk[1] | proc_26_TLF_FIFO_blk[1] | proc_26_input_sync_blk[1] | proc_26_output_sync_blk[1]);
    assign proc_26_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_dscale_i_U0.crop_width_blk_n) | (~grp_top_pipeline_fu_600.top_dscale_i_U0.crop_height_blk_n) | (~grp_top_pipeline_fu_600.top_dscale_i_U0.dscale_h_blk_n) | (~grp_top_pipeline_fu_600.top_dscale_i_U0.dscale_v_blk_n);
    assign proc_26_data_PIPO_blk[2] = 1'b0;
    assign proc_26_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_dscale_i_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_dscale_i_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_dscale_i_U0_U.if_write);
    assign proc_26_TLF_FIFO_blk[2] = 1'b0;
    assign proc_26_input_sync_blk[2] = 1'b0;
    assign proc_26_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_26[2] = dl_detect_out ? proc_dep_vld_vec_26_reg[2] : (proc_26_data_FIFO_blk[2] | proc_26_data_PIPO_blk[2] | proc_26_start_FIFO_blk[2] | proc_26_TLF_FIFO_blk[2] | proc_26_input_sync_blk[2] | proc_26_output_sync_blk[2]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_26_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_26_reg <= proc_dep_vld_vec_26;
        end
    end
    assign in_chan_dep_vld_vec_26[0] = dep_chan_vld_0_26;
    assign in_chan_dep_data_vec_26[35 : 0] = dep_chan_data_0_26;
    assign token_in_vec_26[0] = token_0_26;
    assign in_chan_dep_vld_vec_26[1] = dep_chan_vld_25_26;
    assign in_chan_dep_data_vec_26[71 : 36] = dep_chan_data_25_26;
    assign token_in_vec_26[1] = token_25_26;
    assign in_chan_dep_vld_vec_26[2] = dep_chan_vld_27_26;
    assign in_chan_dep_data_vec_26[107 : 72] = dep_chan_data_27_26;
    assign token_in_vec_26[2] = token_27_26;
    assign dep_chan_vld_26_25 = out_chan_dep_vld_vec_26[0];
    assign dep_chan_data_26_25 = out_chan_dep_data_26;
    assign token_26_25 = token_out_vec_26[0];
    assign dep_chan_vld_26_27 = out_chan_dep_vld_vec_26[1];
    assign dep_chan_data_26_27 = out_chan_dep_data_26;
    assign token_26_27 = token_out_vec_26[1];
    assign dep_chan_vld_26_0 = out_chan_dep_vld_vec_26[2];
    assign dep_chan_data_26_0 = out_chan_dep_data_26;
    assign token_26_0 = token_out_vec_26[2];

    // Process: grp_top_pipeline_fu_600.top_osd_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 27, 16, 16) cisp_lite_hls_deadlock_detect_unit_27 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_27),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_27),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_27),
        .token_in_vec(token_in_vec_27),
        .dl_detect_in(dl_detect_out),
        .origin(origin[27]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_27),
        .out_chan_dep_data(out_chan_dep_data_27),
        .token_out_vec(token_out_vec_27),
        .dl_detect_out(dl_in_vec[27]));

    assign proc_27_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_osd_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_138.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_osd_out_i299_blk_n);
    assign proc_27_data_PIPO_blk[0] = 1'b0;
    assign proc_27_start_FIFO_blk[0] = 1'b0;
    assign proc_27_TLF_FIFO_blk[0] = 1'b0;
    assign proc_27_input_sync_blk[0] = 1'b0;
    assign proc_27_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_27[0] = dl_detect_out ? proc_dep_vld_vec_27_reg[0] : (proc_27_data_FIFO_blk[0] | proc_27_data_PIPO_blk[0] | proc_27_start_FIFO_blk[0] | proc_27_TLF_FIFO_blk[0] | proc_27_input_sync_blk[0] | proc_27_output_sync_blk[0]);
    assign proc_27_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_osd_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_138.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_vip_out_136_blk_n) | (~grp_top_pipeline_fu_600.top_osd_i_U0.vip_enable_c_blk_n) | (~grp_top_pipeline_fu_600.top_osd_i_U0.dscale_width_c117_blk_n) | (~grp_top_pipeline_fu_600.top_osd_i_U0.dscale_height_c118_blk_n);
    assign proc_27_data_PIPO_blk[1] = 1'b0;
    assign proc_27_start_FIFO_blk[1] = 1'b0;
    assign proc_27_TLF_FIFO_blk[1] = 1'b0;
    assign proc_27_input_sync_blk[1] = 1'b0;
    assign proc_27_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_27[1] = dl_detect_out ? proc_dep_vld_vec_27_reg[1] : (proc_27_data_FIFO_blk[1] | proc_27_data_PIPO_blk[1] | proc_27_start_FIFO_blk[1] | proc_27_TLF_FIFO_blk[1] | proc_27_input_sync_blk[1] | proc_27_output_sync_blk[1]);
    assign proc_27_data_FIFO_blk[2] = 1'b0;
    assign proc_27_data_PIPO_blk[2] = 1'b0;
    assign proc_27_start_FIFO_blk[2] = 1'b0;
    assign proc_27_TLF_FIFO_blk[2] = 1'b0;
    assign proc_27_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready);
    assign proc_27_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_27[2] = dl_detect_out ? proc_dep_vld_vec_27_reg[2] : (proc_27_data_FIFO_blk[2] | proc_27_data_PIPO_blk[2] | proc_27_start_FIFO_blk[2] | proc_27_TLF_FIFO_blk[2] | proc_27_input_sync_blk[2] | proc_27_output_sync_blk[2]);
    assign proc_27_data_FIFO_blk[3] = 1'b0;
    assign proc_27_data_PIPO_blk[3] = 1'b0;
    assign proc_27_start_FIFO_blk[3] = 1'b0;
    assign proc_27_TLF_FIFO_blk[3] = 1'b0;
    assign proc_27_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_27_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_27[3] = dl_detect_out ? proc_dep_vld_vec_27_reg[3] : (proc_27_data_FIFO_blk[3] | proc_27_data_PIPO_blk[3] | proc_27_start_FIFO_blk[3] | proc_27_TLF_FIFO_blk[3] | proc_27_input_sync_blk[3] | proc_27_output_sync_blk[3]);
    assign proc_27_data_FIFO_blk[4] = 1'b0;
    assign proc_27_data_PIPO_blk[4] = 1'b0;
    assign proc_27_start_FIFO_blk[4] = 1'b0;
    assign proc_27_TLF_FIFO_blk[4] = 1'b0;
    assign proc_27_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_27_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_27[4] = dl_detect_out ? proc_dep_vld_vec_27_reg[4] : (proc_27_data_FIFO_blk[4] | proc_27_data_PIPO_blk[4] | proc_27_start_FIFO_blk[4] | proc_27_TLF_FIFO_blk[4] | proc_27_input_sync_blk[4] | proc_27_output_sync_blk[4]);
    assign proc_27_data_FIFO_blk[5] = 1'b0;
    assign proc_27_data_PIPO_blk[5] = 1'b0;
    assign proc_27_start_FIFO_blk[5] = 1'b0;
    assign proc_27_TLF_FIFO_blk[5] = 1'b0;
    assign proc_27_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_27_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_27[5] = dl_detect_out ? proc_dep_vld_vec_27_reg[5] : (proc_27_data_FIFO_blk[5] | proc_27_data_PIPO_blk[5] | proc_27_start_FIFO_blk[5] | proc_27_TLF_FIFO_blk[5] | proc_27_input_sync_blk[5] | proc_27_output_sync_blk[5]);
    assign proc_27_data_FIFO_blk[6] = 1'b0;
    assign proc_27_data_PIPO_blk[6] = 1'b0;
    assign proc_27_start_FIFO_blk[6] = 1'b0;
    assign proc_27_TLF_FIFO_blk[6] = 1'b0;
    assign proc_27_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready);
    assign proc_27_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_27[6] = dl_detect_out ? proc_dep_vld_vec_27_reg[6] : (proc_27_data_FIFO_blk[6] | proc_27_data_PIPO_blk[6] | proc_27_start_FIFO_blk[6] | proc_27_TLF_FIFO_blk[6] | proc_27_input_sync_blk[6] | proc_27_output_sync_blk[6]);
    assign proc_27_data_FIFO_blk[7] = 1'b0;
    assign proc_27_data_PIPO_blk[7] = 1'b0;
    assign proc_27_start_FIFO_blk[7] = 1'b0;
    assign proc_27_TLF_FIFO_blk[7] = 1'b0;
    assign proc_27_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_27_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_27[7] = dl_detect_out ? proc_dep_vld_vec_27_reg[7] : (proc_27_data_FIFO_blk[7] | proc_27_data_PIPO_blk[7] | proc_27_start_FIFO_blk[7] | proc_27_TLF_FIFO_blk[7] | proc_27_input_sync_blk[7] | proc_27_output_sync_blk[7]);
    assign proc_27_data_FIFO_blk[8] = 1'b0;
    assign proc_27_data_PIPO_blk[8] = 1'b0;
    assign proc_27_start_FIFO_blk[8] = 1'b0;
    assign proc_27_TLF_FIFO_blk[8] = 1'b0;
    assign proc_27_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_27_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_27[8] = dl_detect_out ? proc_dep_vld_vec_27_reg[8] : (proc_27_data_FIFO_blk[8] | proc_27_data_PIPO_blk[8] | proc_27_start_FIFO_blk[8] | proc_27_TLF_FIFO_blk[8] | proc_27_input_sync_blk[8] | proc_27_output_sync_blk[8]);
    assign proc_27_data_FIFO_blk[9] = 1'b0;
    assign proc_27_data_PIPO_blk[9] = 1'b0;
    assign proc_27_start_FIFO_blk[9] = 1'b0;
    assign proc_27_TLF_FIFO_blk[9] = 1'b0;
    assign proc_27_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_27_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_27[9] = dl_detect_out ? proc_dep_vld_vec_27_reg[9] : (proc_27_data_FIFO_blk[9] | proc_27_data_PIPO_blk[9] | proc_27_start_FIFO_blk[9] | proc_27_TLF_FIFO_blk[9] | proc_27_input_sync_blk[9] | proc_27_output_sync_blk[9]);
    assign proc_27_data_FIFO_blk[10] = 1'b0;
    assign proc_27_data_PIPO_blk[10] = 1'b0;
    assign proc_27_start_FIFO_blk[10] = 1'b0;
    assign proc_27_TLF_FIFO_blk[10] = 1'b0;
    assign proc_27_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_27_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_27[10] = dl_detect_out ? proc_dep_vld_vec_27_reg[10] : (proc_27_data_FIFO_blk[10] | proc_27_data_PIPO_blk[10] | proc_27_start_FIFO_blk[10] | proc_27_TLF_FIFO_blk[10] | proc_27_input_sync_blk[10] | proc_27_output_sync_blk[10]);
    assign proc_27_data_FIFO_blk[11] = 1'b0;
    assign proc_27_data_PIPO_blk[11] = 1'b0;
    assign proc_27_start_FIFO_blk[11] = 1'b0;
    assign proc_27_TLF_FIFO_blk[11] = 1'b0;
    assign proc_27_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_27_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_27[11] = dl_detect_out ? proc_dep_vld_vec_27_reg[11] : (proc_27_data_FIFO_blk[11] | proc_27_data_PIPO_blk[11] | proc_27_start_FIFO_blk[11] | proc_27_TLF_FIFO_blk[11] | proc_27_input_sync_blk[11] | proc_27_output_sync_blk[11]);
    assign proc_27_data_FIFO_blk[12] = 1'b0;
    assign proc_27_data_PIPO_blk[12] = 1'b0;
    assign proc_27_start_FIFO_blk[12] = 1'b0;
    assign proc_27_TLF_FIFO_blk[12] = 1'b0;
    assign proc_27_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_27_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_27[12] = dl_detect_out ? proc_dep_vld_vec_27_reg[12] : (proc_27_data_FIFO_blk[12] | proc_27_data_PIPO_blk[12] | proc_27_start_FIFO_blk[12] | proc_27_TLF_FIFO_blk[12] | proc_27_input_sync_blk[12] | proc_27_output_sync_blk[12]);
    assign proc_27_data_FIFO_blk[13] = 1'b0;
    assign proc_27_data_PIPO_blk[13] = 1'b0;
    assign proc_27_start_FIFO_blk[13] = 1'b0;
    assign proc_27_TLF_FIFO_blk[13] = 1'b0;
    assign proc_27_input_sync_blk[13] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_27_output_sync_blk[13] = 1'b0;
    assign proc_dep_vld_vec_27[13] = dl_detect_out ? proc_dep_vld_vec_27_reg[13] : (proc_27_data_FIFO_blk[13] | proc_27_data_PIPO_blk[13] | proc_27_start_FIFO_blk[13] | proc_27_TLF_FIFO_blk[13] | proc_27_input_sync_blk[13] | proc_27_output_sync_blk[13]);
    assign proc_27_data_FIFO_blk[14] = 1'b0;
    assign proc_27_data_PIPO_blk[14] = 1'b0;
    assign proc_27_start_FIFO_blk[14] = 1'b0;
    assign proc_27_TLF_FIFO_blk[14] = 1'b0;
    assign proc_27_input_sync_blk[14] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_27_output_sync_blk[14] = 1'b0;
    assign proc_dep_vld_vec_27[14] = dl_detect_out ? proc_dep_vld_vec_27_reg[14] : (proc_27_data_FIFO_blk[14] | proc_27_data_PIPO_blk[14] | proc_27_start_FIFO_blk[14] | proc_27_TLF_FIFO_blk[14] | proc_27_input_sync_blk[14] | proc_27_output_sync_blk[14]);
    assign proc_27_data_FIFO_blk[15] = 1'b0;
    assign proc_27_data_PIPO_blk[15] = 1'b0;
    assign proc_27_start_FIFO_blk[15] = 1'b0;
    assign proc_27_TLF_FIFO_blk[15] = 1'b0;
    assign proc_27_input_sync_blk[15] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready);
    assign proc_27_output_sync_blk[15] = 1'b0;
    assign proc_dep_vld_vec_27[15] = dl_detect_out ? proc_dep_vld_vec_27_reg[15] : (proc_27_data_FIFO_blk[15] | proc_27_data_PIPO_blk[15] | proc_27_start_FIFO_blk[15] | proc_27_TLF_FIFO_blk[15] | proc_27_input_sync_blk[15] | proc_27_output_sync_blk[15]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_27_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_27_reg <= proc_dep_vld_vec_27;
        end
    end
    assign in_chan_dep_vld_vec_27[0] = dep_chan_vld_0_27;
    assign in_chan_dep_data_vec_27[35 : 0] = dep_chan_data_0_27;
    assign token_in_vec_27[0] = token_0_27;
    assign in_chan_dep_vld_vec_27[1] = dep_chan_vld_1_27;
    assign in_chan_dep_data_vec_27[71 : 36] = dep_chan_data_1_27;
    assign token_in_vec_27[1] = token_1_27;
    assign in_chan_dep_vld_vec_27[2] = dep_chan_vld_3_27;
    assign in_chan_dep_data_vec_27[107 : 72] = dep_chan_data_3_27;
    assign token_in_vec_27[2] = token_3_27;
    assign in_chan_dep_vld_vec_27[3] = dep_chan_vld_4_27;
    assign in_chan_dep_data_vec_27[143 : 108] = dep_chan_data_4_27;
    assign token_in_vec_27[3] = token_4_27;
    assign in_chan_dep_vld_vec_27[4] = dep_chan_vld_6_27;
    assign in_chan_dep_data_vec_27[179 : 144] = dep_chan_data_6_27;
    assign token_in_vec_27[4] = token_6_27;
    assign in_chan_dep_vld_vec_27[5] = dep_chan_vld_8_27;
    assign in_chan_dep_data_vec_27[215 : 180] = dep_chan_data_8_27;
    assign token_in_vec_27[5] = token_8_27;
    assign in_chan_dep_vld_vec_27[6] = dep_chan_vld_11_27;
    assign in_chan_dep_data_vec_27[251 : 216] = dep_chan_data_11_27;
    assign token_in_vec_27[6] = token_11_27;
    assign in_chan_dep_vld_vec_27[7] = dep_chan_vld_12_27;
    assign in_chan_dep_data_vec_27[287 : 252] = dep_chan_data_12_27;
    assign token_in_vec_27[7] = token_12_27;
    assign in_chan_dep_vld_vec_27[8] = dep_chan_vld_13_27;
    assign in_chan_dep_data_vec_27[323 : 288] = dep_chan_data_13_27;
    assign token_in_vec_27[8] = token_13_27;
    assign in_chan_dep_vld_vec_27[9] = dep_chan_vld_15_27;
    assign in_chan_dep_data_vec_27[359 : 324] = dep_chan_data_15_27;
    assign token_in_vec_27[9] = token_15_27;
    assign in_chan_dep_vld_vec_27[10] = dep_chan_vld_18_27;
    assign in_chan_dep_data_vec_27[395 : 360] = dep_chan_data_18_27;
    assign token_in_vec_27[10] = token_18_27;
    assign in_chan_dep_vld_vec_27[11] = dep_chan_vld_25_27;
    assign in_chan_dep_data_vec_27[431 : 396] = dep_chan_data_25_27;
    assign token_in_vec_27[11] = token_25_27;
    assign in_chan_dep_vld_vec_27[12] = dep_chan_vld_26_27;
    assign in_chan_dep_data_vec_27[467 : 432] = dep_chan_data_26_27;
    assign token_in_vec_27[12] = token_26_27;
    assign in_chan_dep_vld_vec_27[13] = dep_chan_vld_28_27;
    assign in_chan_dep_data_vec_27[503 : 468] = dep_chan_data_28_27;
    assign token_in_vec_27[13] = token_28_27;
    assign in_chan_dep_vld_vec_27[14] = dep_chan_vld_30_27;
    assign in_chan_dep_data_vec_27[539 : 504] = dep_chan_data_30_27;
    assign token_in_vec_27[14] = token_30_27;
    assign in_chan_dep_vld_vec_27[15] = dep_chan_vld_32_27;
    assign in_chan_dep_data_vec_27[575 : 540] = dep_chan_data_32_27;
    assign token_in_vec_27[15] = token_32_27;
    assign dep_chan_vld_27_26 = out_chan_dep_vld_vec_27[0];
    assign dep_chan_data_27_26 = out_chan_dep_data_27;
    assign token_27_26 = token_out_vec_27[0];
    assign dep_chan_vld_27_28 = out_chan_dep_vld_vec_27[1];
    assign dep_chan_data_27_28 = out_chan_dep_data_27;
    assign token_27_28 = token_out_vec_27[1];
    assign dep_chan_vld_27_0 = out_chan_dep_vld_vec_27[2];
    assign dep_chan_data_27_0 = out_chan_dep_data_27;
    assign token_27_0 = token_out_vec_27[2];
    assign dep_chan_vld_27_1 = out_chan_dep_vld_vec_27[3];
    assign dep_chan_data_27_1 = out_chan_dep_data_27;
    assign token_27_1 = token_out_vec_27[3];
    assign dep_chan_vld_27_3 = out_chan_dep_vld_vec_27[4];
    assign dep_chan_data_27_3 = out_chan_dep_data_27;
    assign token_27_3 = token_out_vec_27[4];
    assign dep_chan_vld_27_4 = out_chan_dep_vld_vec_27[5];
    assign dep_chan_data_27_4 = out_chan_dep_data_27;
    assign token_27_4 = token_out_vec_27[5];
    assign dep_chan_vld_27_6 = out_chan_dep_vld_vec_27[6];
    assign dep_chan_data_27_6 = out_chan_dep_data_27;
    assign token_27_6 = token_out_vec_27[6];
    assign dep_chan_vld_27_8 = out_chan_dep_vld_vec_27[7];
    assign dep_chan_data_27_8 = out_chan_dep_data_27;
    assign token_27_8 = token_out_vec_27[7];
    assign dep_chan_vld_27_11 = out_chan_dep_vld_vec_27[8];
    assign dep_chan_data_27_11 = out_chan_dep_data_27;
    assign token_27_11 = token_out_vec_27[8];
    assign dep_chan_vld_27_12 = out_chan_dep_vld_vec_27[9];
    assign dep_chan_data_27_12 = out_chan_dep_data_27;
    assign token_27_12 = token_out_vec_27[9];
    assign dep_chan_vld_27_13 = out_chan_dep_vld_vec_27[10];
    assign dep_chan_data_27_13 = out_chan_dep_data_27;
    assign token_27_13 = token_out_vec_27[10];
    assign dep_chan_vld_27_15 = out_chan_dep_vld_vec_27[11];
    assign dep_chan_data_27_15 = out_chan_dep_data_27;
    assign token_27_15 = token_out_vec_27[11];
    assign dep_chan_vld_27_18 = out_chan_dep_vld_vec_27[12];
    assign dep_chan_data_27_18 = out_chan_dep_data_27;
    assign token_27_18 = token_out_vec_27[12];
    assign dep_chan_vld_27_25 = out_chan_dep_vld_vec_27[13];
    assign dep_chan_data_27_25 = out_chan_dep_data_27;
    assign token_27_25 = token_out_vec_27[13];
    assign dep_chan_vld_27_30 = out_chan_dep_vld_vec_27[14];
    assign dep_chan_data_27_30 = out_chan_dep_data_27;
    assign token_27_30 = token_out_vec_27[14];
    assign dep_chan_vld_27_32 = out_chan_dep_vld_vec_27[15];
    assign dep_chan_data_27_32 = out_chan_dep_data_27;
    assign token_27_32 = token_out_vec_27[15];

    // Process: grp_top_pipeline_fu_600.top_yuv444to422_i_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 28, 3, 3) cisp_lite_hls_deadlock_detect_unit_28 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_28),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_28),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_28),
        .token_in_vec(token_in_vec_28),
        .dl_detect_in(dl_detect_out),
        .origin(origin[28]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_28),
        .out_chan_dep_data(out_chan_dep_data_28),
        .token_out_vec(token_out_vec_28),
        .dl_detect_out(dl_in_vec[28]));

    assign proc_28_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_yuv444to422_i_U0.vip_enable_blk_n) | (~grp_top_pipeline_fu_600.top_yuv444to422_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_92.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_osd_out_i299_blk_n) | (~grp_top_pipeline_fu_600.top_yuv444to422_i_U0.dscale_width_blk_n) | (~grp_top_pipeline_fu_600.top_yuv444to422_i_U0.dscale_height_blk_n);
    assign proc_28_data_PIPO_blk[0] = 1'b0;
    assign proc_28_start_FIFO_blk[0] = 1'b0;
    assign proc_28_TLF_FIFO_blk[0] = 1'b0;
    assign proc_28_input_sync_blk[0] = 1'b0;
    assign proc_28_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_28[0] = dl_detect_out ? proc_dep_vld_vec_28_reg[0] : (proc_28_data_FIFO_blk[0] | proc_28_data_PIPO_blk[0] | proc_28_start_FIFO_blk[0] | proc_28_TLF_FIFO_blk[0] | proc_28_input_sync_blk[0] | proc_28_output_sync_blk[0]);
    assign proc_28_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_yuv444to422_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_92.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_vip_out_136_blk_n) | (~grp_top_pipeline_fu_600.top_yuv444to422_i_U0.dscale_width_c_blk_n) | (~grp_top_pipeline_fu_600.top_yuv444to422_i_U0.dscale_height_c_blk_n);
    assign proc_28_data_PIPO_blk[1] = 1'b0;
    assign proc_28_start_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_strm_to_axis_video_8_1_4096_4096_U0_U.if_full_n & grp_top_pipeline_fu_600.top_yuv444to422_i_U0.ap_start & ~grp_top_pipeline_fu_600.top_yuv444to422_i_U0.real_start & (trans_in_cnt_8 == trans_out_cnt_8) & ~grp_top_pipeline_fu_600.start_for_top_strm_to_axis_video_8_1_4096_4096_U0_U.if_read);
    assign proc_28_TLF_FIFO_blk[1] = 1'b0;
    assign proc_28_input_sync_blk[1] = 1'b0;
    assign proc_28_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_28[1] = dl_detect_out ? proc_dep_vld_vec_28_reg[1] : (proc_28_data_FIFO_blk[1] | proc_28_data_PIPO_blk[1] | proc_28_start_FIFO_blk[1] | proc_28_TLF_FIFO_blk[1] | proc_28_input_sync_blk[1] | proc_28_output_sync_blk[1]);
    assign proc_28_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_yuv444to422_i_U0.yuv444to422_mode_blk_n);
    assign proc_28_data_PIPO_blk[2] = 1'b0;
    assign proc_28_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_yuv444to422_i_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_yuv444to422_i_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_yuv444to422_i_U0_U.if_write);
    assign proc_28_TLF_FIFO_blk[2] = 1'b0;
    assign proc_28_input_sync_blk[2] = 1'b0;
    assign proc_28_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_28[2] = dl_detect_out ? proc_dep_vld_vec_28_reg[2] : (proc_28_data_FIFO_blk[2] | proc_28_data_PIPO_blk[2] | proc_28_start_FIFO_blk[2] | proc_28_TLF_FIFO_blk[2] | proc_28_input_sync_blk[2] | proc_28_output_sync_blk[2]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_28_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_28_reg <= proc_dep_vld_vec_28;
        end
    end
    assign in_chan_dep_vld_vec_28[0] = dep_chan_vld_0_28;
    assign in_chan_dep_data_vec_28[35 : 0] = dep_chan_data_0_28;
    assign token_in_vec_28[0] = token_0_28;
    assign in_chan_dep_vld_vec_28[1] = dep_chan_vld_27_28;
    assign in_chan_dep_data_vec_28[71 : 36] = dep_chan_data_27_28;
    assign token_in_vec_28[1] = token_27_28;
    assign in_chan_dep_vld_vec_28[2] = dep_chan_vld_34_28;
    assign in_chan_dep_data_vec_28[107 : 72] = dep_chan_data_34_28;
    assign token_in_vec_28[2] = token_34_28;
    assign dep_chan_vld_28_27 = out_chan_dep_vld_vec_28[0];
    assign dep_chan_data_28_27 = out_chan_dep_data_28;
    assign token_28_27 = token_out_vec_28[0];
    assign dep_chan_vld_28_34 = out_chan_dep_vld_vec_28[1];
    assign dep_chan_data_28_34 = out_chan_dep_data_28;
    assign token_28_34 = token_out_vec_28[1];
    assign dep_chan_vld_28_0 = out_chan_dep_vld_vec_28[2];
    assign dep_chan_data_28_0 = out_chan_dep_data_28;
    assign token_28_0 = token_out_vec_28[2];

    // Process: grp_top_pipeline_fu_600.top_yuv2rgb_i_2_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 29, 3, 3) cisp_lite_hls_deadlock_detect_unit_29 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_29),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_29),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_29),
        .token_in_vec(token_in_vec_29),
        .dl_detect_in(dl_detect_out),
        .origin(origin[29]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_29),
        .out_chan_dep_data(out_chan_dep_data_29),
        .token_out_vec(token_out_vec_29),
        .dl_detect_out(dl_in_vec[29]));

    assign proc_29_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_yuv2rgb_i_2_U0.vip_enable_1_blk_n);
    assign proc_29_data_PIPO_blk[0] = 1'b0;
    assign proc_29_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_yuv2rgb_i_2_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_yuv2rgb_i_2_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_yuv2rgb_i_2_U0_U.if_write);
    assign proc_29_TLF_FIFO_blk[0] = 1'b0;
    assign proc_29_input_sync_blk[0] = 1'b0;
    assign proc_29_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_29[0] = dl_detect_out ? proc_dep_vld_vec_29_reg[0] : (proc_29_data_FIFO_blk[0] | proc_29_data_PIPO_blk[0] | proc_29_start_FIFO_blk[0] | proc_29_TLF_FIFO_blk[0] | proc_29_input_sync_blk[0] | proc_29_output_sync_blk[0]);
    assign proc_29_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_yuv2rgb_i_2_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_56.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_osd_out_i299_blk_n) | (~grp_top_pipeline_fu_600.top_yuv2rgb_i_2_U0.width_blk_n) | (~grp_top_pipeline_fu_600.top_yuv2rgb_i_2_U0.height_blk_n);
    assign proc_29_data_PIPO_blk[1] = 1'b0;
    assign proc_29_start_FIFO_blk[1] = 1'b0;
    assign proc_29_TLF_FIFO_blk[1] = 1'b0;
    assign proc_29_input_sync_blk[1] = 1'b0;
    assign proc_29_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_29[1] = dl_detect_out ? proc_dep_vld_vec_29_reg[1] : (proc_29_data_FIFO_blk[1] | proc_29_data_PIPO_blk[1] | proc_29_start_FIFO_blk[1] | proc_29_TLF_FIFO_blk[1] | proc_29_input_sync_blk[1] | proc_29_output_sync_blk[1]);
    assign proc_29_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_yuv2rgb_i_2_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_56.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_vip_out_136_blk_n);
    assign proc_29_data_PIPO_blk[2] = 1'b0;
    assign proc_29_start_FIFO_blk[2] = 1'b0;
    assign proc_29_TLF_FIFO_blk[2] = 1'b0;
    assign proc_29_input_sync_blk[2] = 1'b0;
    assign proc_29_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_29[2] = dl_detect_out ? proc_dep_vld_vec_29_reg[2] : (proc_29_data_FIFO_blk[2] | proc_29_data_PIPO_blk[2] | proc_29_start_FIFO_blk[2] | proc_29_TLF_FIFO_blk[2] | proc_29_input_sync_blk[2] | proc_29_output_sync_blk[2]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_29_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_29_reg <= proc_dep_vld_vec_29;
        end
    end
    assign in_chan_dep_vld_vec_29[0] = dep_chan_vld_0_29;
    assign in_chan_dep_data_vec_29[35 : 0] = dep_chan_data_0_29;
    assign token_in_vec_29[0] = token_0_29;
    assign in_chan_dep_vld_vec_29[1] = dep_chan_vld_23_29;
    assign in_chan_dep_data_vec_29[71 : 36] = dep_chan_data_23_29;
    assign token_in_vec_29[1] = token_23_29;
    assign in_chan_dep_vld_vec_29[2] = dep_chan_vld_30_29;
    assign in_chan_dep_data_vec_29[107 : 72] = dep_chan_data_30_29;
    assign token_in_vec_29[2] = token_30_29;
    assign dep_chan_vld_29_0 = out_chan_dep_vld_vec_29[0];
    assign dep_chan_data_29_0 = out_chan_dep_data_29;
    assign token_29_0 = token_out_vec_29[0];
    assign dep_chan_vld_29_23 = out_chan_dep_vld_vec_29[1];
    assign dep_chan_data_29_23 = out_chan_dep_data_29;
    assign token_29_23 = token_out_vec_29[1];
    assign dep_chan_vld_29_30 = out_chan_dep_vld_vec_29[2];
    assign dep_chan_data_29_30 = out_chan_dep_data_29;
    assign token_29_30 = token_out_vec_29[2];

    // Process: grp_top_pipeline_fu_600.top_crop_i_3_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 30, 16, 16) cisp_lite_hls_deadlock_detect_unit_30 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_30),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_30),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_30),
        .token_in_vec(token_in_vec_30),
        .dl_detect_in(dl_detect_out),
        .origin(origin[30]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_30),
        .out_chan_dep_data(out_chan_dep_data_30),
        .token_out_vec(token_out_vec_30),
        .dl_detect_out(dl_in_vec[30]));

    assign proc_30_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_crop_i_3_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_84.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_osd_out_i299_blk_n);
    assign proc_30_data_PIPO_blk[0] = 1'b0;
    assign proc_30_start_FIFO_blk[0] = 1'b0;
    assign proc_30_TLF_FIFO_blk[0] = 1'b0;
    assign proc_30_input_sync_blk[0] = 1'b0;
    assign proc_30_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_30[0] = dl_detect_out ? proc_dep_vld_vec_30_reg[0] : (proc_30_data_FIFO_blk[0] | proc_30_data_PIPO_blk[0] | proc_30_start_FIFO_blk[0] | proc_30_TLF_FIFO_blk[0] | proc_30_input_sync_blk[0] | proc_30_output_sync_blk[0]);
    assign proc_30_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_crop_i_3_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_84.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_vip_out_136_blk_n) | (~grp_top_pipeline_fu_600.top_crop_i_3_U0.vip_enable_1_c119_blk_n);
    assign proc_30_data_PIPO_blk[1] = 1'b0;
    assign proc_30_start_FIFO_blk[1] = 1'b0;
    assign proc_30_TLF_FIFO_blk[1] = 1'b0;
    assign proc_30_input_sync_blk[1] = 1'b0;
    assign proc_30_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_30[1] = dl_detect_out ? proc_dep_vld_vec_30_reg[1] : (proc_30_data_FIFO_blk[1] | proc_30_data_PIPO_blk[1] | proc_30_start_FIFO_blk[1] | proc_30_TLF_FIFO_blk[1] | proc_30_input_sync_blk[1] | proc_30_output_sync_blk[1]);
    assign proc_30_data_FIFO_blk[2] = 1'b0;
    assign proc_30_data_PIPO_blk[2] = 1'b0;
    assign proc_30_start_FIFO_blk[2] = 1'b0;
    assign proc_30_TLF_FIFO_blk[2] = 1'b0;
    assign proc_30_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready);
    assign proc_30_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_30[2] = dl_detect_out ? proc_dep_vld_vec_30_reg[2] : (proc_30_data_FIFO_blk[2] | proc_30_data_PIPO_blk[2] | proc_30_start_FIFO_blk[2] | proc_30_TLF_FIFO_blk[2] | proc_30_input_sync_blk[2] | proc_30_output_sync_blk[2]);
    assign proc_30_data_FIFO_blk[3] = 1'b0;
    assign proc_30_data_PIPO_blk[3] = 1'b0;
    assign proc_30_start_FIFO_blk[3] = 1'b0;
    assign proc_30_TLF_FIFO_blk[3] = 1'b0;
    assign proc_30_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_30_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_30[3] = dl_detect_out ? proc_dep_vld_vec_30_reg[3] : (proc_30_data_FIFO_blk[3] | proc_30_data_PIPO_blk[3] | proc_30_start_FIFO_blk[3] | proc_30_TLF_FIFO_blk[3] | proc_30_input_sync_blk[3] | proc_30_output_sync_blk[3]);
    assign proc_30_data_FIFO_blk[4] = 1'b0;
    assign proc_30_data_PIPO_blk[4] = 1'b0;
    assign proc_30_start_FIFO_blk[4] = 1'b0;
    assign proc_30_TLF_FIFO_blk[4] = 1'b0;
    assign proc_30_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_30_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_30[4] = dl_detect_out ? proc_dep_vld_vec_30_reg[4] : (proc_30_data_FIFO_blk[4] | proc_30_data_PIPO_blk[4] | proc_30_start_FIFO_blk[4] | proc_30_TLF_FIFO_blk[4] | proc_30_input_sync_blk[4] | proc_30_output_sync_blk[4]);
    assign proc_30_data_FIFO_blk[5] = 1'b0;
    assign proc_30_data_PIPO_blk[5] = 1'b0;
    assign proc_30_start_FIFO_blk[5] = 1'b0;
    assign proc_30_TLF_FIFO_blk[5] = 1'b0;
    assign proc_30_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_30_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_30[5] = dl_detect_out ? proc_dep_vld_vec_30_reg[5] : (proc_30_data_FIFO_blk[5] | proc_30_data_PIPO_blk[5] | proc_30_start_FIFO_blk[5] | proc_30_TLF_FIFO_blk[5] | proc_30_input_sync_blk[5] | proc_30_output_sync_blk[5]);
    assign proc_30_data_FIFO_blk[6] = 1'b0;
    assign proc_30_data_PIPO_blk[6] = 1'b0;
    assign proc_30_start_FIFO_blk[6] = 1'b0;
    assign proc_30_TLF_FIFO_blk[6] = 1'b0;
    assign proc_30_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready);
    assign proc_30_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_30[6] = dl_detect_out ? proc_dep_vld_vec_30_reg[6] : (proc_30_data_FIFO_blk[6] | proc_30_data_PIPO_blk[6] | proc_30_start_FIFO_blk[6] | proc_30_TLF_FIFO_blk[6] | proc_30_input_sync_blk[6] | proc_30_output_sync_blk[6]);
    assign proc_30_data_FIFO_blk[7] = 1'b0;
    assign proc_30_data_PIPO_blk[7] = 1'b0;
    assign proc_30_start_FIFO_blk[7] = 1'b0;
    assign proc_30_TLF_FIFO_blk[7] = 1'b0;
    assign proc_30_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_30_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_30[7] = dl_detect_out ? proc_dep_vld_vec_30_reg[7] : (proc_30_data_FIFO_blk[7] | proc_30_data_PIPO_blk[7] | proc_30_start_FIFO_blk[7] | proc_30_TLF_FIFO_blk[7] | proc_30_input_sync_blk[7] | proc_30_output_sync_blk[7]);
    assign proc_30_data_FIFO_blk[8] = 1'b0;
    assign proc_30_data_PIPO_blk[8] = 1'b0;
    assign proc_30_start_FIFO_blk[8] = 1'b0;
    assign proc_30_TLF_FIFO_blk[8] = 1'b0;
    assign proc_30_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_30_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_30[8] = dl_detect_out ? proc_dep_vld_vec_30_reg[8] : (proc_30_data_FIFO_blk[8] | proc_30_data_PIPO_blk[8] | proc_30_start_FIFO_blk[8] | proc_30_TLF_FIFO_blk[8] | proc_30_input_sync_blk[8] | proc_30_output_sync_blk[8]);
    assign proc_30_data_FIFO_blk[9] = 1'b0;
    assign proc_30_data_PIPO_blk[9] = 1'b0;
    assign proc_30_start_FIFO_blk[9] = 1'b0;
    assign proc_30_TLF_FIFO_blk[9] = 1'b0;
    assign proc_30_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_30_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_30[9] = dl_detect_out ? proc_dep_vld_vec_30_reg[9] : (proc_30_data_FIFO_blk[9] | proc_30_data_PIPO_blk[9] | proc_30_start_FIFO_blk[9] | proc_30_TLF_FIFO_blk[9] | proc_30_input_sync_blk[9] | proc_30_output_sync_blk[9]);
    assign proc_30_data_FIFO_blk[10] = 1'b0;
    assign proc_30_data_PIPO_blk[10] = 1'b0;
    assign proc_30_start_FIFO_blk[10] = 1'b0;
    assign proc_30_TLF_FIFO_blk[10] = 1'b0;
    assign proc_30_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_30_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_30[10] = dl_detect_out ? proc_dep_vld_vec_30_reg[10] : (proc_30_data_FIFO_blk[10] | proc_30_data_PIPO_blk[10] | proc_30_start_FIFO_blk[10] | proc_30_TLF_FIFO_blk[10] | proc_30_input_sync_blk[10] | proc_30_output_sync_blk[10]);
    assign proc_30_data_FIFO_blk[11] = 1'b0;
    assign proc_30_data_PIPO_blk[11] = 1'b0;
    assign proc_30_start_FIFO_blk[11] = 1'b0;
    assign proc_30_TLF_FIFO_blk[11] = 1'b0;
    assign proc_30_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_30_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_30[11] = dl_detect_out ? proc_dep_vld_vec_30_reg[11] : (proc_30_data_FIFO_blk[11] | proc_30_data_PIPO_blk[11] | proc_30_start_FIFO_blk[11] | proc_30_TLF_FIFO_blk[11] | proc_30_input_sync_blk[11] | proc_30_output_sync_blk[11]);
    assign proc_30_data_FIFO_blk[12] = 1'b0;
    assign proc_30_data_PIPO_blk[12] = 1'b0;
    assign proc_30_start_FIFO_blk[12] = 1'b0;
    assign proc_30_TLF_FIFO_blk[12] = 1'b0;
    assign proc_30_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_30_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_30[12] = dl_detect_out ? proc_dep_vld_vec_30_reg[12] : (proc_30_data_FIFO_blk[12] | proc_30_data_PIPO_blk[12] | proc_30_start_FIFO_blk[12] | proc_30_TLF_FIFO_blk[12] | proc_30_input_sync_blk[12] | proc_30_output_sync_blk[12]);
    assign proc_30_data_FIFO_blk[13] = 1'b0;
    assign proc_30_data_PIPO_blk[13] = 1'b0;
    assign proc_30_start_FIFO_blk[13] = 1'b0;
    assign proc_30_TLF_FIFO_blk[13] = 1'b0;
    assign proc_30_input_sync_blk[13] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_30_output_sync_blk[13] = 1'b0;
    assign proc_dep_vld_vec_30[13] = dl_detect_out ? proc_dep_vld_vec_30_reg[13] : (proc_30_data_FIFO_blk[13] | proc_30_data_PIPO_blk[13] | proc_30_start_FIFO_blk[13] | proc_30_TLF_FIFO_blk[13] | proc_30_input_sync_blk[13] | proc_30_output_sync_blk[13]);
    assign proc_30_data_FIFO_blk[14] = 1'b0;
    assign proc_30_data_PIPO_blk[14] = 1'b0;
    assign proc_30_start_FIFO_blk[14] = 1'b0;
    assign proc_30_TLF_FIFO_blk[14] = 1'b0;
    assign proc_30_input_sync_blk[14] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready);
    assign proc_30_output_sync_blk[14] = 1'b0;
    assign proc_dep_vld_vec_30[14] = dl_detect_out ? proc_dep_vld_vec_30_reg[14] : (proc_30_data_FIFO_blk[14] | proc_30_data_PIPO_blk[14] | proc_30_start_FIFO_blk[14] | proc_30_TLF_FIFO_blk[14] | proc_30_input_sync_blk[14] | proc_30_output_sync_blk[14]);
    assign proc_30_data_FIFO_blk[15] = 1'b0;
    assign proc_30_data_PIPO_blk[15] = 1'b0;
    assign proc_30_start_FIFO_blk[15] = 1'b0;
    assign proc_30_TLF_FIFO_blk[15] = 1'b0;
    assign proc_30_input_sync_blk[15] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_600.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready);
    assign proc_30_output_sync_blk[15] = 1'b0;
    assign proc_dep_vld_vec_30[15] = dl_detect_out ? proc_dep_vld_vec_30_reg[15] : (proc_30_data_FIFO_blk[15] | proc_30_data_PIPO_blk[15] | proc_30_start_FIFO_blk[15] | proc_30_TLF_FIFO_blk[15] | proc_30_input_sync_blk[15] | proc_30_output_sync_blk[15]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_30_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_30_reg <= proc_dep_vld_vec_30;
        end
    end
    assign in_chan_dep_vld_vec_30[0] = dep_chan_vld_0_30;
    assign in_chan_dep_data_vec_30[35 : 0] = dep_chan_data_0_30;
    assign token_in_vec_30[0] = token_0_30;
    assign in_chan_dep_vld_vec_30[1] = dep_chan_vld_1_30;
    assign in_chan_dep_data_vec_30[71 : 36] = dep_chan_data_1_30;
    assign token_in_vec_30[1] = token_1_30;
    assign in_chan_dep_vld_vec_30[2] = dep_chan_vld_3_30;
    assign in_chan_dep_data_vec_30[107 : 72] = dep_chan_data_3_30;
    assign token_in_vec_30[2] = token_3_30;
    assign in_chan_dep_vld_vec_30[3] = dep_chan_vld_4_30;
    assign in_chan_dep_data_vec_30[143 : 108] = dep_chan_data_4_30;
    assign token_in_vec_30[3] = token_4_30;
    assign in_chan_dep_vld_vec_30[4] = dep_chan_vld_6_30;
    assign in_chan_dep_data_vec_30[179 : 144] = dep_chan_data_6_30;
    assign token_in_vec_30[4] = token_6_30;
    assign in_chan_dep_vld_vec_30[5] = dep_chan_vld_8_30;
    assign in_chan_dep_data_vec_30[215 : 180] = dep_chan_data_8_30;
    assign token_in_vec_30[5] = token_8_30;
    assign in_chan_dep_vld_vec_30[6] = dep_chan_vld_11_30;
    assign in_chan_dep_data_vec_30[251 : 216] = dep_chan_data_11_30;
    assign token_in_vec_30[6] = token_11_30;
    assign in_chan_dep_vld_vec_30[7] = dep_chan_vld_12_30;
    assign in_chan_dep_data_vec_30[287 : 252] = dep_chan_data_12_30;
    assign token_in_vec_30[7] = token_12_30;
    assign in_chan_dep_vld_vec_30[8] = dep_chan_vld_13_30;
    assign in_chan_dep_data_vec_30[323 : 288] = dep_chan_data_13_30;
    assign token_in_vec_30[8] = token_13_30;
    assign in_chan_dep_vld_vec_30[9] = dep_chan_vld_15_30;
    assign in_chan_dep_data_vec_30[359 : 324] = dep_chan_data_15_30;
    assign token_in_vec_30[9] = token_15_30;
    assign in_chan_dep_vld_vec_30[10] = dep_chan_vld_18_30;
    assign in_chan_dep_data_vec_30[395 : 360] = dep_chan_data_18_30;
    assign token_in_vec_30[10] = token_18_30;
    assign in_chan_dep_vld_vec_30[11] = dep_chan_vld_25_30;
    assign in_chan_dep_data_vec_30[431 : 396] = dep_chan_data_25_30;
    assign token_in_vec_30[11] = token_25_30;
    assign in_chan_dep_vld_vec_30[12] = dep_chan_vld_27_30;
    assign in_chan_dep_data_vec_30[467 : 432] = dep_chan_data_27_30;
    assign token_in_vec_30[12] = token_27_30;
    assign in_chan_dep_vld_vec_30[13] = dep_chan_vld_29_30;
    assign in_chan_dep_data_vec_30[503 : 468] = dep_chan_data_29_30;
    assign token_in_vec_30[13] = token_29_30;
    assign in_chan_dep_vld_vec_30[14] = dep_chan_vld_31_30;
    assign in_chan_dep_data_vec_30[539 : 504] = dep_chan_data_31_30;
    assign token_in_vec_30[14] = token_31_30;
    assign in_chan_dep_vld_vec_30[15] = dep_chan_vld_32_30;
    assign in_chan_dep_data_vec_30[575 : 540] = dep_chan_data_32_30;
    assign token_in_vec_30[15] = token_32_30;
    assign dep_chan_vld_30_29 = out_chan_dep_vld_vec_30[0];
    assign dep_chan_data_30_29 = out_chan_dep_data_30;
    assign token_30_29 = token_out_vec_30[0];
    assign dep_chan_vld_30_31 = out_chan_dep_vld_vec_30[1];
    assign dep_chan_data_30_31 = out_chan_dep_data_30;
    assign token_30_31 = token_out_vec_30[1];
    assign dep_chan_vld_30_0 = out_chan_dep_vld_vec_30[2];
    assign dep_chan_data_30_0 = out_chan_dep_data_30;
    assign token_30_0 = token_out_vec_30[2];
    assign dep_chan_vld_30_1 = out_chan_dep_vld_vec_30[3];
    assign dep_chan_data_30_1 = out_chan_dep_data_30;
    assign token_30_1 = token_out_vec_30[3];
    assign dep_chan_vld_30_3 = out_chan_dep_vld_vec_30[4];
    assign dep_chan_data_30_3 = out_chan_dep_data_30;
    assign token_30_3 = token_out_vec_30[4];
    assign dep_chan_vld_30_4 = out_chan_dep_vld_vec_30[5];
    assign dep_chan_data_30_4 = out_chan_dep_data_30;
    assign token_30_4 = token_out_vec_30[5];
    assign dep_chan_vld_30_6 = out_chan_dep_vld_vec_30[6];
    assign dep_chan_data_30_6 = out_chan_dep_data_30;
    assign token_30_6 = token_out_vec_30[6];
    assign dep_chan_vld_30_8 = out_chan_dep_vld_vec_30[7];
    assign dep_chan_data_30_8 = out_chan_dep_data_30;
    assign token_30_8 = token_out_vec_30[7];
    assign dep_chan_vld_30_11 = out_chan_dep_vld_vec_30[8];
    assign dep_chan_data_30_11 = out_chan_dep_data_30;
    assign token_30_11 = token_out_vec_30[8];
    assign dep_chan_vld_30_12 = out_chan_dep_vld_vec_30[9];
    assign dep_chan_data_30_12 = out_chan_dep_data_30;
    assign token_30_12 = token_out_vec_30[9];
    assign dep_chan_vld_30_13 = out_chan_dep_vld_vec_30[10];
    assign dep_chan_data_30_13 = out_chan_dep_data_30;
    assign token_30_13 = token_out_vec_30[10];
    assign dep_chan_vld_30_15 = out_chan_dep_vld_vec_30[11];
    assign dep_chan_data_30_15 = out_chan_dep_data_30;
    assign token_30_15 = token_out_vec_30[11];
    assign dep_chan_vld_30_18 = out_chan_dep_vld_vec_30[12];
    assign dep_chan_data_30_18 = out_chan_dep_data_30;
    assign token_30_18 = token_out_vec_30[12];
    assign dep_chan_vld_30_25 = out_chan_dep_vld_vec_30[13];
    assign dep_chan_data_30_25 = out_chan_dep_data_30;
    assign token_30_25 = token_out_vec_30[13];
    assign dep_chan_vld_30_27 = out_chan_dep_vld_vec_30[14];
    assign dep_chan_data_30_27 = out_chan_dep_data_30;
    assign token_30_27 = token_out_vec_30[14];
    assign dep_chan_vld_30_32 = out_chan_dep_vld_vec_30[15];
    assign dep_chan_data_30_32 = out_chan_dep_data_30;
    assign token_30_32 = token_out_vec_30[15];

    // Process: grp_top_pipeline_fu_600.top_dscale_i_4_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 31, 3, 3) cisp_lite_hls_deadlock_detect_unit_31 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_31),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_31),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_31),
        .token_in_vec(token_in_vec_31),
        .dl_detect_in(dl_detect_out),
        .origin(origin[31]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_31),
        .out_chan_dep_data(out_chan_dep_data_31),
        .token_out_vec(token_out_vec_31),
        .dl_detect_out(dl_in_vec[31]));

    assign proc_31_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_dscale_i_4_U0.vip_enable_1_blk_n) | (~grp_top_pipeline_fu_600.top_dscale_i_4_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_76.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_osd_out_i299_blk_n);
    assign proc_31_data_PIPO_blk[0] = 1'b0;
    assign proc_31_start_FIFO_blk[0] = 1'b0;
    assign proc_31_TLF_FIFO_blk[0] = 1'b0;
    assign proc_31_input_sync_blk[0] = 1'b0;
    assign proc_31_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_31[0] = dl_detect_out ? proc_dep_vld_vec_31_reg[0] : (proc_31_data_FIFO_blk[0] | proc_31_data_PIPO_blk[0] | proc_31_start_FIFO_blk[0] | proc_31_TLF_FIFO_blk[0] | proc_31_input_sync_blk[0] | proc_31_output_sync_blk[0]);
    assign proc_31_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_dscale_i_4_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_76.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_vip_out_136_blk_n);
    assign proc_31_data_PIPO_blk[1] = 1'b0;
    assign proc_31_start_FIFO_blk[1] = 1'b0;
    assign proc_31_TLF_FIFO_blk[1] = 1'b0;
    assign proc_31_input_sync_blk[1] = 1'b0;
    assign proc_31_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_31[1] = dl_detect_out ? proc_dep_vld_vec_31_reg[1] : (proc_31_data_FIFO_blk[1] | proc_31_data_PIPO_blk[1] | proc_31_start_FIFO_blk[1] | proc_31_TLF_FIFO_blk[1] | proc_31_input_sync_blk[1] | proc_31_output_sync_blk[1]);
    assign proc_31_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_dscale_i_4_U0.crop_width_1_blk_n) | (~grp_top_pipeline_fu_600.top_dscale_i_4_U0.crop_height_1_blk_n) | (~grp_top_pipeline_fu_600.top_dscale_i_4_U0.dscale_h_1_blk_n) | (~grp_top_pipeline_fu_600.top_dscale_i_4_U0.dscale_v_1_blk_n);
    assign proc_31_data_PIPO_blk[2] = 1'b0;
    assign proc_31_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_dscale_i_4_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_dscale_i_4_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_dscale_i_4_U0_U.if_write);
    assign proc_31_TLF_FIFO_blk[2] = 1'b0;
    assign proc_31_input_sync_blk[2] = 1'b0;
    assign proc_31_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_31[2] = dl_detect_out ? proc_dep_vld_vec_31_reg[2] : (proc_31_data_FIFO_blk[2] | proc_31_data_PIPO_blk[2] | proc_31_start_FIFO_blk[2] | proc_31_TLF_FIFO_blk[2] | proc_31_input_sync_blk[2] | proc_31_output_sync_blk[2]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_31_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_31_reg <= proc_dep_vld_vec_31;
        end
    end
    assign in_chan_dep_vld_vec_31[0] = dep_chan_vld_0_31;
    assign in_chan_dep_data_vec_31[35 : 0] = dep_chan_data_0_31;
    assign token_in_vec_31[0] = token_0_31;
    assign in_chan_dep_vld_vec_31[1] = dep_chan_vld_30_31;
    assign in_chan_dep_data_vec_31[71 : 36] = dep_chan_data_30_31;
    assign token_in_vec_31[1] = token_30_31;
    assign in_chan_dep_vld_vec_31[2] = dep_chan_vld_32_31;
    assign in_chan_dep_data_vec_31[107 : 72] = dep_chan_data_32_31;
    assign token_in_vec_31[2] = token_32_31;
    assign dep_chan_vld_31_30 = out_chan_dep_vld_vec_31[0];
    assign dep_chan_data_31_30 = out_chan_dep_data_31;
    assign token_31_30 = token_out_vec_31[0];
    assign dep_chan_vld_31_32 = out_chan_dep_vld_vec_31[1];
    assign dep_chan_data_31_32 = out_chan_dep_data_31;
    assign token_31_32 = token_out_vec_31[1];
    assign dep_chan_vld_31_0 = out_chan_dep_vld_vec_31[2];
    assign dep_chan_data_31_0 = out_chan_dep_data_31;
    assign token_31_0 = token_out_vec_31[2];

    // Process: grp_top_pipeline_fu_600.top_osd_i_5_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 32, 16, 16) cisp_lite_hls_deadlock_detect_unit_32 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_32),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_32),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_32),
        .token_in_vec(token_in_vec_32),
        .dl_detect_in(dl_detect_out),
        .origin(origin[32]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_32),
        .out_chan_dep_data(out_chan_dep_data_32),
        .token_out_vec(token_out_vec_32),
        .dl_detect_out(dl_in_vec[32]));

    assign proc_32_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_osd_i_5_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_138.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_osd_out_i299_blk_n);
    assign proc_32_data_PIPO_blk[0] = 1'b0;
    assign proc_32_start_FIFO_blk[0] = 1'b0;
    assign proc_32_TLF_FIFO_blk[0] = 1'b0;
    assign proc_32_input_sync_blk[0] = 1'b0;
    assign proc_32_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_32[0] = dl_detect_out ? proc_dep_vld_vec_32_reg[0] : (proc_32_data_FIFO_blk[0] | proc_32_data_PIPO_blk[0] | proc_32_start_FIFO_blk[0] | proc_32_TLF_FIFO_blk[0] | proc_32_input_sync_blk[0] | proc_32_output_sync_blk[0]);
    assign proc_32_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_osd_i_5_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_138.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_vip_out_136_blk_n) | (~grp_top_pipeline_fu_600.top_osd_i_5_U0.vip_enable_1_c_blk_n) | (~grp_top_pipeline_fu_600.top_osd_i_5_U0.dscale_width_1_c121_blk_n) | (~grp_top_pipeline_fu_600.top_osd_i_5_U0.dscale_height_1_c122_blk_n);
    assign proc_32_data_PIPO_blk[1] = 1'b0;
    assign proc_32_start_FIFO_blk[1] = 1'b0;
    assign proc_32_TLF_FIFO_blk[1] = 1'b0;
    assign proc_32_input_sync_blk[1] = 1'b0;
    assign proc_32_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_32[1] = dl_detect_out ? proc_dep_vld_vec_32_reg[1] : (proc_32_data_FIFO_blk[1] | proc_32_data_PIPO_blk[1] | proc_32_start_FIFO_blk[1] | proc_32_TLF_FIFO_blk[1] | proc_32_input_sync_blk[1] | proc_32_output_sync_blk[1]);
    assign proc_32_data_FIFO_blk[2] = 1'b0;
    assign proc_32_data_PIPO_blk[2] = 1'b0;
    assign proc_32_start_FIFO_blk[2] = 1'b0;
    assign proc_32_TLF_FIFO_blk[2] = 1'b0;
    assign proc_32_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_5_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_entry_proc_U0_ap_ready);
    assign proc_32_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_32[2] = dl_detect_out ? proc_dep_vld_vec_32_reg[2] : (proc_32_data_FIFO_blk[2] | proc_32_data_PIPO_blk[2] | proc_32_start_FIFO_blk[2] | proc_32_TLF_FIFO_blk[2] | proc_32_input_sync_blk[2] | proc_32_output_sync_blk[2]);
    assign proc_32_data_FIFO_blk[3] = 1'b0;
    assign proc_32_data_PIPO_blk[3] = 1'b0;
    assign proc_32_start_FIFO_blk[3] = 1'b0;
    assign proc_32_TLF_FIFO_blk[3] = 1'b0;
    assign proc_32_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_5_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_32_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_32[3] = dl_detect_out ? proc_dep_vld_vec_32_reg[3] : (proc_32_data_FIFO_blk[3] | proc_32_data_PIPO_blk[3] | proc_32_start_FIFO_blk[3] | proc_32_TLF_FIFO_blk[3] | proc_32_input_sync_blk[3] | proc_32_output_sync_blk[3]);
    assign proc_32_data_FIFO_blk[4] = 1'b0;
    assign proc_32_data_PIPO_blk[4] = 1'b0;
    assign proc_32_start_FIFO_blk[4] = 1'b0;
    assign proc_32_TLF_FIFO_blk[4] = 1'b0;
    assign proc_32_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_5_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_32_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_32[4] = dl_detect_out ? proc_dep_vld_vec_32_reg[4] : (proc_32_data_FIFO_blk[4] | proc_32_data_PIPO_blk[4] | proc_32_start_FIFO_blk[4] | proc_32_TLF_FIFO_blk[4] | proc_32_input_sync_blk[4] | proc_32_output_sync_blk[4]);
    assign proc_32_data_FIFO_blk[5] = 1'b0;
    assign proc_32_data_PIPO_blk[5] = 1'b0;
    assign proc_32_start_FIFO_blk[5] = 1'b0;
    assign proc_32_TLF_FIFO_blk[5] = 1'b0;
    assign proc_32_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_5_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_32_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_32[5] = dl_detect_out ? proc_dep_vld_vec_32_reg[5] : (proc_32_data_FIFO_blk[5] | proc_32_data_PIPO_blk[5] | proc_32_start_FIFO_blk[5] | proc_32_TLF_FIFO_blk[5] | proc_32_input_sync_blk[5] | proc_32_output_sync_blk[5]);
    assign proc_32_data_FIFO_blk[6] = 1'b0;
    assign proc_32_data_PIPO_blk[6] = 1'b0;
    assign proc_32_start_FIFO_blk[6] = 1'b0;
    assign proc_32_TLF_FIFO_blk[6] = 1'b0;
    assign proc_32_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_5_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_lsc_i_U0_ap_ready);
    assign proc_32_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_32[6] = dl_detect_out ? proc_dep_vld_vec_32_reg[6] : (proc_32_data_FIFO_blk[6] | proc_32_data_PIPO_blk[6] | proc_32_start_FIFO_blk[6] | proc_32_TLF_FIFO_blk[6] | proc_32_input_sync_blk[6] | proc_32_output_sync_blk[6]);
    assign proc_32_data_FIFO_blk[7] = 1'b0;
    assign proc_32_data_PIPO_blk[7] = 1'b0;
    assign proc_32_start_FIFO_blk[7] = 1'b0;
    assign proc_32_TLF_FIFO_blk[7] = 1'b0;
    assign proc_32_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_5_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_32_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_32[7] = dl_detect_out ? proc_dep_vld_vec_32_reg[7] : (proc_32_data_FIFO_blk[7] | proc_32_data_PIPO_blk[7] | proc_32_start_FIFO_blk[7] | proc_32_TLF_FIFO_blk[7] | proc_32_input_sync_blk[7] | proc_32_output_sync_blk[7]);
    assign proc_32_data_FIFO_blk[8] = 1'b0;
    assign proc_32_data_PIPO_blk[8] = 1'b0;
    assign proc_32_start_FIFO_blk[8] = 1'b0;
    assign proc_32_TLF_FIFO_blk[8] = 1'b0;
    assign proc_32_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_5_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_32_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_32[8] = dl_detect_out ? proc_dep_vld_vec_32_reg[8] : (proc_32_data_FIFO_blk[8] | proc_32_data_PIPO_blk[8] | proc_32_start_FIFO_blk[8] | proc_32_TLF_FIFO_blk[8] | proc_32_input_sync_blk[8] | proc_32_output_sync_blk[8]);
    assign proc_32_data_FIFO_blk[9] = 1'b0;
    assign proc_32_data_PIPO_blk[9] = 1'b0;
    assign proc_32_start_FIFO_blk[9] = 1'b0;
    assign proc_32_TLF_FIFO_blk[9] = 1'b0;
    assign proc_32_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_5_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_32_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_32[9] = dl_detect_out ? proc_dep_vld_vec_32_reg[9] : (proc_32_data_FIFO_blk[9] | proc_32_data_PIPO_blk[9] | proc_32_start_FIFO_blk[9] | proc_32_TLF_FIFO_blk[9] | proc_32_input_sync_blk[9] | proc_32_output_sync_blk[9]);
    assign proc_32_data_FIFO_blk[10] = 1'b0;
    assign proc_32_data_PIPO_blk[10] = 1'b0;
    assign proc_32_start_FIFO_blk[10] = 1'b0;
    assign proc_32_TLF_FIFO_blk[10] = 1'b0;
    assign proc_32_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_5_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_32_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_32[10] = dl_detect_out ? proc_dep_vld_vec_32_reg[10] : (proc_32_data_FIFO_blk[10] | proc_32_data_PIPO_blk[10] | proc_32_start_FIFO_blk[10] | proc_32_TLF_FIFO_blk[10] | proc_32_input_sync_blk[10] | proc_32_output_sync_blk[10]);
    assign proc_32_data_FIFO_blk[11] = 1'b0;
    assign proc_32_data_PIPO_blk[11] = 1'b0;
    assign proc_32_start_FIFO_blk[11] = 1'b0;
    assign proc_32_TLF_FIFO_blk[11] = 1'b0;
    assign proc_32_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_5_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_32_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_32[11] = dl_detect_out ? proc_dep_vld_vec_32_reg[11] : (proc_32_data_FIFO_blk[11] | proc_32_data_PIPO_blk[11] | proc_32_start_FIFO_blk[11] | proc_32_TLF_FIFO_blk[11] | proc_32_input_sync_blk[11] | proc_32_output_sync_blk[11]);
    assign proc_32_data_FIFO_blk[12] = 1'b0;
    assign proc_32_data_PIPO_blk[12] = 1'b0;
    assign proc_32_start_FIFO_blk[12] = 1'b0;
    assign proc_32_TLF_FIFO_blk[12] = 1'b0;
    assign proc_32_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_5_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_32_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_32[12] = dl_detect_out ? proc_dep_vld_vec_32_reg[12] : (proc_32_data_FIFO_blk[12] | proc_32_data_PIPO_blk[12] | proc_32_start_FIFO_blk[12] | proc_32_TLF_FIFO_blk[12] | proc_32_input_sync_blk[12] | proc_32_output_sync_blk[12]);
    assign proc_32_data_FIFO_blk[13] = 1'b0;
    assign proc_32_data_PIPO_blk[13] = 1'b0;
    assign proc_32_start_FIFO_blk[13] = 1'b0;
    assign proc_32_TLF_FIFO_blk[13] = 1'b0;
    assign proc_32_input_sync_blk[13] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_5_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_32_output_sync_blk[13] = 1'b0;
    assign proc_dep_vld_vec_32[13] = dl_detect_out ? proc_dep_vld_vec_32_reg[13] : (proc_32_data_FIFO_blk[13] | proc_32_data_PIPO_blk[13] | proc_32_start_FIFO_blk[13] | proc_32_TLF_FIFO_blk[13] | proc_32_input_sync_blk[13] | proc_32_output_sync_blk[13]);
    assign proc_32_data_FIFO_blk[14] = 1'b0;
    assign proc_32_data_PIPO_blk[14] = 1'b0;
    assign proc_32_start_FIFO_blk[14] = 1'b0;
    assign proc_32_TLF_FIFO_blk[14] = 1'b0;
    assign proc_32_input_sync_blk[14] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_5_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_osd_i_U0_ap_ready);
    assign proc_32_output_sync_blk[14] = 1'b0;
    assign proc_dep_vld_vec_32[14] = dl_detect_out ? proc_dep_vld_vec_32_reg[14] : (proc_32_data_FIFO_blk[14] | proc_32_data_PIPO_blk[14] | proc_32_start_FIFO_blk[14] | proc_32_TLF_FIFO_blk[14] | proc_32_input_sync_blk[14] | proc_32_output_sync_blk[14]);
    assign proc_32_data_FIFO_blk[15] = 1'b0;
    assign proc_32_data_PIPO_blk[15] = 1'b0;
    assign proc_32_start_FIFO_blk[15] = 1'b0;
    assign proc_32_TLF_FIFO_blk[15] = 1'b0;
    assign proc_32_input_sync_blk[15] = 1'b0 | (grp_top_pipeline_fu_600.ap_sync_top_osd_i_5_U0_ap_ready & grp_top_pipeline_fu_600.top_osd_i_5_U0.ap_idle & ~grp_top_pipeline_fu_600.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_32_output_sync_blk[15] = 1'b0;
    assign proc_dep_vld_vec_32[15] = dl_detect_out ? proc_dep_vld_vec_32_reg[15] : (proc_32_data_FIFO_blk[15] | proc_32_data_PIPO_blk[15] | proc_32_start_FIFO_blk[15] | proc_32_TLF_FIFO_blk[15] | proc_32_input_sync_blk[15] | proc_32_output_sync_blk[15]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_32_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_32_reg <= proc_dep_vld_vec_32;
        end
    end
    assign in_chan_dep_vld_vec_32[0] = dep_chan_vld_0_32;
    assign in_chan_dep_data_vec_32[35 : 0] = dep_chan_data_0_32;
    assign token_in_vec_32[0] = token_0_32;
    assign in_chan_dep_vld_vec_32[1] = dep_chan_vld_1_32;
    assign in_chan_dep_data_vec_32[71 : 36] = dep_chan_data_1_32;
    assign token_in_vec_32[1] = token_1_32;
    assign in_chan_dep_vld_vec_32[2] = dep_chan_vld_3_32;
    assign in_chan_dep_data_vec_32[107 : 72] = dep_chan_data_3_32;
    assign token_in_vec_32[2] = token_3_32;
    assign in_chan_dep_vld_vec_32[3] = dep_chan_vld_4_32;
    assign in_chan_dep_data_vec_32[143 : 108] = dep_chan_data_4_32;
    assign token_in_vec_32[3] = token_4_32;
    assign in_chan_dep_vld_vec_32[4] = dep_chan_vld_6_32;
    assign in_chan_dep_data_vec_32[179 : 144] = dep_chan_data_6_32;
    assign token_in_vec_32[4] = token_6_32;
    assign in_chan_dep_vld_vec_32[5] = dep_chan_vld_8_32;
    assign in_chan_dep_data_vec_32[215 : 180] = dep_chan_data_8_32;
    assign token_in_vec_32[5] = token_8_32;
    assign in_chan_dep_vld_vec_32[6] = dep_chan_vld_11_32;
    assign in_chan_dep_data_vec_32[251 : 216] = dep_chan_data_11_32;
    assign token_in_vec_32[6] = token_11_32;
    assign in_chan_dep_vld_vec_32[7] = dep_chan_vld_12_32;
    assign in_chan_dep_data_vec_32[287 : 252] = dep_chan_data_12_32;
    assign token_in_vec_32[7] = token_12_32;
    assign in_chan_dep_vld_vec_32[8] = dep_chan_vld_13_32;
    assign in_chan_dep_data_vec_32[323 : 288] = dep_chan_data_13_32;
    assign token_in_vec_32[8] = token_13_32;
    assign in_chan_dep_vld_vec_32[9] = dep_chan_vld_15_32;
    assign in_chan_dep_data_vec_32[359 : 324] = dep_chan_data_15_32;
    assign token_in_vec_32[9] = token_15_32;
    assign in_chan_dep_vld_vec_32[10] = dep_chan_vld_18_32;
    assign in_chan_dep_data_vec_32[395 : 360] = dep_chan_data_18_32;
    assign token_in_vec_32[10] = token_18_32;
    assign in_chan_dep_vld_vec_32[11] = dep_chan_vld_25_32;
    assign in_chan_dep_data_vec_32[431 : 396] = dep_chan_data_25_32;
    assign token_in_vec_32[11] = token_25_32;
    assign in_chan_dep_vld_vec_32[12] = dep_chan_vld_27_32;
    assign in_chan_dep_data_vec_32[467 : 432] = dep_chan_data_27_32;
    assign token_in_vec_32[12] = token_27_32;
    assign in_chan_dep_vld_vec_32[13] = dep_chan_vld_30_32;
    assign in_chan_dep_data_vec_32[503 : 468] = dep_chan_data_30_32;
    assign token_in_vec_32[13] = token_30_32;
    assign in_chan_dep_vld_vec_32[14] = dep_chan_vld_31_32;
    assign in_chan_dep_data_vec_32[539 : 504] = dep_chan_data_31_32;
    assign token_in_vec_32[14] = token_31_32;
    assign in_chan_dep_vld_vec_32[15] = dep_chan_vld_33_32;
    assign in_chan_dep_data_vec_32[575 : 540] = dep_chan_data_33_32;
    assign token_in_vec_32[15] = token_33_32;
    assign dep_chan_vld_32_31 = out_chan_dep_vld_vec_32[0];
    assign dep_chan_data_32_31 = out_chan_dep_data_32;
    assign token_32_31 = token_out_vec_32[0];
    assign dep_chan_vld_32_33 = out_chan_dep_vld_vec_32[1];
    assign dep_chan_data_32_33 = out_chan_dep_data_32;
    assign token_32_33 = token_out_vec_32[1];
    assign dep_chan_vld_32_0 = out_chan_dep_vld_vec_32[2];
    assign dep_chan_data_32_0 = out_chan_dep_data_32;
    assign token_32_0 = token_out_vec_32[2];
    assign dep_chan_vld_32_1 = out_chan_dep_vld_vec_32[3];
    assign dep_chan_data_32_1 = out_chan_dep_data_32;
    assign token_32_1 = token_out_vec_32[3];
    assign dep_chan_vld_32_3 = out_chan_dep_vld_vec_32[4];
    assign dep_chan_data_32_3 = out_chan_dep_data_32;
    assign token_32_3 = token_out_vec_32[4];
    assign dep_chan_vld_32_4 = out_chan_dep_vld_vec_32[5];
    assign dep_chan_data_32_4 = out_chan_dep_data_32;
    assign token_32_4 = token_out_vec_32[5];
    assign dep_chan_vld_32_6 = out_chan_dep_vld_vec_32[6];
    assign dep_chan_data_32_6 = out_chan_dep_data_32;
    assign token_32_6 = token_out_vec_32[6];
    assign dep_chan_vld_32_8 = out_chan_dep_vld_vec_32[7];
    assign dep_chan_data_32_8 = out_chan_dep_data_32;
    assign token_32_8 = token_out_vec_32[7];
    assign dep_chan_vld_32_11 = out_chan_dep_vld_vec_32[8];
    assign dep_chan_data_32_11 = out_chan_dep_data_32;
    assign token_32_11 = token_out_vec_32[8];
    assign dep_chan_vld_32_12 = out_chan_dep_vld_vec_32[9];
    assign dep_chan_data_32_12 = out_chan_dep_data_32;
    assign token_32_12 = token_out_vec_32[9];
    assign dep_chan_vld_32_13 = out_chan_dep_vld_vec_32[10];
    assign dep_chan_data_32_13 = out_chan_dep_data_32;
    assign token_32_13 = token_out_vec_32[10];
    assign dep_chan_vld_32_15 = out_chan_dep_vld_vec_32[11];
    assign dep_chan_data_32_15 = out_chan_dep_data_32;
    assign token_32_15 = token_out_vec_32[11];
    assign dep_chan_vld_32_18 = out_chan_dep_vld_vec_32[12];
    assign dep_chan_data_32_18 = out_chan_dep_data_32;
    assign token_32_18 = token_out_vec_32[12];
    assign dep_chan_vld_32_25 = out_chan_dep_vld_vec_32[13];
    assign dep_chan_data_32_25 = out_chan_dep_data_32;
    assign token_32_25 = token_out_vec_32[13];
    assign dep_chan_vld_32_27 = out_chan_dep_vld_vec_32[14];
    assign dep_chan_data_32_27 = out_chan_dep_data_32;
    assign token_32_27 = token_out_vec_32[14];
    assign dep_chan_vld_32_30 = out_chan_dep_vld_vec_32[15];
    assign dep_chan_data_32_30 = out_chan_dep_data_32;
    assign token_32_30 = token_out_vec_32[15];

    // Process: grp_top_pipeline_fu_600.top_yuv444to422_i_6_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 33, 3, 3) cisp_lite_hls_deadlock_detect_unit_33 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_33),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_33),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_33),
        .token_in_vec(token_in_vec_33),
        .dl_detect_in(dl_detect_out),
        .origin(origin[33]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_33),
        .out_chan_dep_data(out_chan_dep_data_33),
        .token_out_vec(token_out_vec_33),
        .dl_detect_out(dl_in_vec[33]));

    assign proc_33_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_yuv444to422_i_6_U0.vip_enable_1_blk_n) | (~grp_top_pipeline_fu_600.top_yuv444to422_i_6_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_92.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_osd_out_i299_blk_n) | (~grp_top_pipeline_fu_600.top_yuv444to422_i_6_U0.dscale_width_1_blk_n) | (~grp_top_pipeline_fu_600.top_yuv444to422_i_6_U0.dscale_height_1_blk_n);
    assign proc_33_data_PIPO_blk[0] = 1'b0;
    assign proc_33_start_FIFO_blk[0] = 1'b0;
    assign proc_33_TLF_FIFO_blk[0] = 1'b0;
    assign proc_33_input_sync_blk[0] = 1'b0;
    assign proc_33_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_33[0] = dl_detect_out ? proc_dep_vld_vec_33_reg[0] : (proc_33_data_FIFO_blk[0] | proc_33_data_PIPO_blk[0] | proc_33_start_FIFO_blk[0] | proc_33_TLF_FIFO_blk[0] | proc_33_input_sync_blk[0] | proc_33_output_sync_blk[0]);
    assign proc_33_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.top_yuv444to422_i_6_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_92.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_vip_out_136_blk_n) | (~grp_top_pipeline_fu_600.top_yuv444to422_i_6_U0.dscale_width_1_c_blk_n) | (~grp_top_pipeline_fu_600.top_yuv444to422_i_6_U0.dscale_height_1_c_blk_n);
    assign proc_33_data_PIPO_blk[1] = 1'b0;
    assign proc_33_start_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_strm_to_axis_video_8_1_4096_4096_7_U0_U.if_full_n & grp_top_pipeline_fu_600.top_yuv444to422_i_6_U0.ap_start & ~grp_top_pipeline_fu_600.top_yuv444to422_i_6_U0.real_start & (trans_in_cnt_9 == trans_out_cnt_9) & ~grp_top_pipeline_fu_600.start_for_top_strm_to_axis_video_8_1_4096_4096_7_U0_U.if_read);
    assign proc_33_TLF_FIFO_blk[1] = 1'b0;
    assign proc_33_input_sync_blk[1] = 1'b0;
    assign proc_33_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_33[1] = dl_detect_out ? proc_dep_vld_vec_33_reg[1] : (proc_33_data_FIFO_blk[1] | proc_33_data_PIPO_blk[1] | proc_33_start_FIFO_blk[1] | proc_33_TLF_FIFO_blk[1] | proc_33_input_sync_blk[1] | proc_33_output_sync_blk[1]);
    assign proc_33_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.top_yuv444to422_i_6_U0.yuv444to422_mode_1_blk_n);
    assign proc_33_data_PIPO_blk[2] = 1'b0;
    assign proc_33_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_yuv444to422_i_6_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_yuv444to422_i_6_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_yuv444to422_i_6_U0_U.if_write);
    assign proc_33_TLF_FIFO_blk[2] = 1'b0;
    assign proc_33_input_sync_blk[2] = 1'b0;
    assign proc_33_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_33[2] = dl_detect_out ? proc_dep_vld_vec_33_reg[2] : (proc_33_data_FIFO_blk[2] | proc_33_data_PIPO_blk[2] | proc_33_start_FIFO_blk[2] | proc_33_TLF_FIFO_blk[2] | proc_33_input_sync_blk[2] | proc_33_output_sync_blk[2]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_33_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_33_reg <= proc_dep_vld_vec_33;
        end
    end
    assign in_chan_dep_vld_vec_33[0] = dep_chan_vld_0_33;
    assign in_chan_dep_data_vec_33[35 : 0] = dep_chan_data_0_33;
    assign token_in_vec_33[0] = token_0_33;
    assign in_chan_dep_vld_vec_33[1] = dep_chan_vld_32_33;
    assign in_chan_dep_data_vec_33[71 : 36] = dep_chan_data_32_33;
    assign token_in_vec_33[1] = token_32_33;
    assign in_chan_dep_vld_vec_33[2] = dep_chan_vld_35_33;
    assign in_chan_dep_data_vec_33[107 : 72] = dep_chan_data_35_33;
    assign token_in_vec_33[2] = token_35_33;
    assign dep_chan_vld_33_32 = out_chan_dep_vld_vec_33[0];
    assign dep_chan_data_33_32 = out_chan_dep_data_33;
    assign token_33_32 = token_out_vec_33[0];
    assign dep_chan_vld_33_35 = out_chan_dep_vld_vec_33[1];
    assign dep_chan_data_33_35 = out_chan_dep_data_33;
    assign token_33_35 = token_out_vec_33[1];
    assign dep_chan_vld_33_0 = out_chan_dep_vld_vec_33[2];
    assign dep_chan_data_33_0 = out_chan_dep_data_33;
    assign token_33_0 = token_out_vec_33[2];

    // Process: grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 34, 4, 4) cisp_lite_hls_deadlock_detect_unit_34 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_34),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_34),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_34),
        .token_in_vec(token_in_vec_34),
        .dl_detect_in(dl_detect_out),
        .origin(origin[34]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_34),
        .out_chan_dep_data(out_chan_dep_data_34),
        .token_out_vec(token_out_vec_34),
        .dl_detect_out(dl_in_vec[34]));

    assign proc_34_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_U0.grp_top_strm_to_axis_video_8_1_4096_4096_Pipeline_cols_loop_fu_90.strm_vip_out35_blk_n) | (~grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_U0.width_blk_n) | (~grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_U0.height_blk_n);
    assign proc_34_data_PIPO_blk[0] = 1'b0;
    assign proc_34_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_strm_to_axis_video_8_1_4096_4096_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_strm_to_axis_video_8_1_4096_4096_U0_U.if_write);
    assign proc_34_TLF_FIFO_blk[0] = 1'b0;
    assign proc_34_input_sync_blk[0] = 1'b0;
    assign proc_34_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_34[0] = dl_detect_out ? proc_dep_vld_vec_34_reg[0] : (proc_34_data_FIFO_blk[0] | proc_34_data_PIPO_blk[0] | proc_34_start_FIFO_blk[0] | proc_34_TLF_FIFO_blk[0] | proc_34_input_sync_blk[0] | proc_34_output_sync_blk[0]);
    assign proc_34_data_FIFO_blk[1] = 1'b0;
    assign proc_34_data_PIPO_blk[1] = 1'b0;
    assign proc_34_start_FIFO_blk[1] = 1'b0;
    assign proc_34_TLF_FIFO_blk[1] = 1'b0;
    assign proc_34_input_sync_blk[1] = 1'b0;
    assign proc_34_output_sync_blk[1] = 1'b0 | (ap_done_reg_2 & grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_U0.ap_done & ~grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_done);
    assign proc_dep_vld_vec_34[1] = dl_detect_out ? proc_dep_vld_vec_34_reg[1] : (proc_34_data_FIFO_blk[1] | proc_34_data_PIPO_blk[1] | proc_34_start_FIFO_blk[1] | proc_34_TLF_FIFO_blk[1] | proc_34_input_sync_blk[1] | proc_34_output_sync_blk[1]);
    assign proc_34_data_FIFO_blk[2] = 1'b0;
    assign proc_34_data_PIPO_blk[2] = 1'b0;
    assign proc_34_start_FIFO_blk[2] = 1'b0;
    assign proc_34_TLF_FIFO_blk[2] = 1'b0;
    assign proc_34_input_sync_blk[2] = 1'b0;
    assign proc_34_output_sync_blk[2] = 1'b0 | (ap_done_reg_2 & grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_U0.ap_done & ~grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_done);
    assign proc_dep_vld_vec_34[2] = dl_detect_out ? proc_dep_vld_vec_34_reg[2] : (proc_34_data_FIFO_blk[2] | proc_34_data_PIPO_blk[2] | proc_34_start_FIFO_blk[2] | proc_34_TLF_FIFO_blk[2] | proc_34_input_sync_blk[2] | proc_34_output_sync_blk[2]);
    assign proc_34_data_FIFO_blk[3] = 1'b0;
    assign proc_34_data_PIPO_blk[3] = 1'b0;
    assign proc_34_start_FIFO_blk[3] = 1'b0;
    assign proc_34_TLF_FIFO_blk[3] = 1'b0;
    assign proc_34_input_sync_blk[3] = 1'b0;
    assign proc_34_output_sync_blk[3] = 1'b0 | (ap_done_reg_2 & grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_U0.ap_done & ~grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_7_U0.ap_done);
    assign proc_dep_vld_vec_34[3] = dl_detect_out ? proc_dep_vld_vec_34_reg[3] : (proc_34_data_FIFO_blk[3] | proc_34_data_PIPO_blk[3] | proc_34_start_FIFO_blk[3] | proc_34_TLF_FIFO_blk[3] | proc_34_input_sync_blk[3] | proc_34_output_sync_blk[3]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_34_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_34_reg <= proc_dep_vld_vec_34;
        end
    end
    assign in_chan_dep_vld_vec_34[0] = dep_chan_vld_8_34;
    assign in_chan_dep_data_vec_34[35 : 0] = dep_chan_data_8_34;
    assign token_in_vec_34[0] = token_8_34;
    assign in_chan_dep_vld_vec_34[1] = dep_chan_vld_11_34;
    assign in_chan_dep_data_vec_34[71 : 36] = dep_chan_data_11_34;
    assign token_in_vec_34[1] = token_11_34;
    assign in_chan_dep_vld_vec_34[2] = dep_chan_vld_28_34;
    assign in_chan_dep_data_vec_34[107 : 72] = dep_chan_data_28_34;
    assign token_in_vec_34[2] = token_28_34;
    assign in_chan_dep_vld_vec_34[3] = dep_chan_vld_35_34;
    assign in_chan_dep_data_vec_34[143 : 108] = dep_chan_data_35_34;
    assign token_in_vec_34[3] = token_35_34;
    assign dep_chan_vld_34_28 = out_chan_dep_vld_vec_34[0];
    assign dep_chan_data_34_28 = out_chan_dep_data_34;
    assign token_34_28 = token_out_vec_34[0];
    assign dep_chan_vld_34_8 = out_chan_dep_vld_vec_34[1];
    assign dep_chan_data_34_8 = out_chan_dep_data_34;
    assign token_34_8 = token_out_vec_34[1];
    assign dep_chan_vld_34_11 = out_chan_dep_vld_vec_34[2];
    assign dep_chan_data_34_11 = out_chan_dep_data_34;
    assign token_34_11 = token_out_vec_34[2];
    assign dep_chan_vld_34_35 = out_chan_dep_vld_vec_34[3];
    assign dep_chan_data_34_35 = out_chan_dep_data_34;
    assign token_34_35 = token_out_vec_34[3];

    // Process: grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_7_U0
    cisp_lite_hls_deadlock_detect_unit #(36, 35, 4, 4) cisp_lite_hls_deadlock_detect_unit_35 (
        .reset(dl_reset),
        .clock(dl_clock),
        .proc_dep_vld_vec(proc_dep_vld_vec_35),
        .in_chan_dep_vld_vec(in_chan_dep_vld_vec_35),
        .in_chan_dep_data_vec(in_chan_dep_data_vec_35),
        .token_in_vec(token_in_vec_35),
        .dl_detect_in(dl_detect_out),
        .origin(origin[35]),
        .token_clear(token_clear),
        .out_chan_dep_vld_vec(out_chan_dep_vld_vec_35),
        .out_chan_dep_data(out_chan_dep_data_35),
        .token_out_vec(token_out_vec_35),
        .dl_detect_out(dl_in_vec[35]));

    assign proc_35_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_7_U0.grp_top_strm_to_axis_video_8_1_4096_4096_7_Pipeline_cols_loop_fu_90.strm_vip_out_136_blk_n) | (~grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_7_U0.width_blk_n) | (~grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_7_U0.height_blk_n);
    assign proc_35_data_PIPO_blk[0] = 1'b0;
    assign proc_35_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_600.start_for_top_strm_to_axis_video_8_1_4096_4096_7_U0_U.if_empty_n & grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_7_U0.ap_idle & ~grp_top_pipeline_fu_600.start_for_top_strm_to_axis_video_8_1_4096_4096_7_U0_U.if_write);
    assign proc_35_TLF_FIFO_blk[0] = 1'b0;
    assign proc_35_input_sync_blk[0] = 1'b0;
    assign proc_35_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_35[0] = dl_detect_out ? proc_dep_vld_vec_35_reg[0] : (proc_35_data_FIFO_blk[0] | proc_35_data_PIPO_blk[0] | proc_35_start_FIFO_blk[0] | proc_35_TLF_FIFO_blk[0] | proc_35_input_sync_blk[0] | proc_35_output_sync_blk[0]);
    assign proc_35_data_FIFO_blk[1] = 1'b0;
    assign proc_35_data_PIPO_blk[1] = 1'b0;
    assign proc_35_start_FIFO_blk[1] = 1'b0;
    assign proc_35_TLF_FIFO_blk[1] = 1'b0;
    assign proc_35_input_sync_blk[1] = 1'b0;
    assign proc_35_output_sync_blk[1] = 1'b0 | (ap_done_reg_3 & grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_7_U0.ap_done & ~grp_top_pipeline_fu_600.top_stat_ae_i_U0.ap_done);
    assign proc_dep_vld_vec_35[1] = dl_detect_out ? proc_dep_vld_vec_35_reg[1] : (proc_35_data_FIFO_blk[1] | proc_35_data_PIPO_blk[1] | proc_35_start_FIFO_blk[1] | proc_35_TLF_FIFO_blk[1] | proc_35_input_sync_blk[1] | proc_35_output_sync_blk[1]);
    assign proc_35_data_FIFO_blk[2] = 1'b0;
    assign proc_35_data_PIPO_blk[2] = 1'b0;
    assign proc_35_start_FIFO_blk[2] = 1'b0;
    assign proc_35_TLF_FIFO_blk[2] = 1'b0;
    assign proc_35_input_sync_blk[2] = 1'b0;
    assign proc_35_output_sync_blk[2] = 1'b0 | (ap_done_reg_3 & grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_7_U0.ap_done & ~grp_top_pipeline_fu_600.top_stat_awb_i_U0.ap_done);
    assign proc_dep_vld_vec_35[2] = dl_detect_out ? proc_dep_vld_vec_35_reg[2] : (proc_35_data_FIFO_blk[2] | proc_35_data_PIPO_blk[2] | proc_35_start_FIFO_blk[2] | proc_35_TLF_FIFO_blk[2] | proc_35_input_sync_blk[2] | proc_35_output_sync_blk[2]);
    assign proc_35_data_FIFO_blk[3] = 1'b0;
    assign proc_35_data_PIPO_blk[3] = 1'b0;
    assign proc_35_start_FIFO_blk[3] = 1'b0;
    assign proc_35_TLF_FIFO_blk[3] = 1'b0;
    assign proc_35_input_sync_blk[3] = 1'b0;
    assign proc_35_output_sync_blk[3] = 1'b0 | (ap_done_reg_3 & grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_7_U0.ap_done & ~grp_top_pipeline_fu_600.top_strm_to_axis_video_8_1_4096_4096_U0.ap_done);
    assign proc_dep_vld_vec_35[3] = dl_detect_out ? proc_dep_vld_vec_35_reg[3] : (proc_35_data_FIFO_blk[3] | proc_35_data_PIPO_blk[3] | proc_35_start_FIFO_blk[3] | proc_35_TLF_FIFO_blk[3] | proc_35_input_sync_blk[3] | proc_35_output_sync_blk[3]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_35_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_35_reg <= proc_dep_vld_vec_35;
        end
    end
    assign in_chan_dep_vld_vec_35[0] = dep_chan_vld_8_35;
    assign in_chan_dep_data_vec_35[35 : 0] = dep_chan_data_8_35;
    assign token_in_vec_35[0] = token_8_35;
    assign in_chan_dep_vld_vec_35[1] = dep_chan_vld_11_35;
    assign in_chan_dep_data_vec_35[71 : 36] = dep_chan_data_11_35;
    assign token_in_vec_35[1] = token_11_35;
    assign in_chan_dep_vld_vec_35[2] = dep_chan_vld_33_35;
    assign in_chan_dep_data_vec_35[107 : 72] = dep_chan_data_33_35;
    assign token_in_vec_35[2] = token_33_35;
    assign in_chan_dep_vld_vec_35[3] = dep_chan_vld_34_35;
    assign in_chan_dep_data_vec_35[143 : 108] = dep_chan_data_34_35;
    assign token_in_vec_35[3] = token_34_35;
    assign dep_chan_vld_35_33 = out_chan_dep_vld_vec_35[0];
    assign dep_chan_data_35_33 = out_chan_dep_data_35;
    assign token_35_33 = token_out_vec_35[0];
    assign dep_chan_vld_35_8 = out_chan_dep_vld_vec_35[1];
    assign dep_chan_data_35_8 = out_chan_dep_data_35;
    assign token_35_8 = token_out_vec_35[1];
    assign dep_chan_vld_35_11 = out_chan_dep_vld_vec_35[2];
    assign dep_chan_data_35_11 = out_chan_dep_data_35;
    assign token_35_11 = token_out_vec_35[2];
    assign dep_chan_vld_35_34 = out_chan_dep_vld_vec_35[3];
    assign dep_chan_data_35_34 = out_chan_dep_data_35;
    assign token_35_34 = token_out_vec_35[3];


`include "cisp_lite_hls_deadlock_report_unit.vh"
