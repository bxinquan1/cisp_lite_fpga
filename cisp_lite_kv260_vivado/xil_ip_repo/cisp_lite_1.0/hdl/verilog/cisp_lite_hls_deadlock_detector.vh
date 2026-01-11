
    wire dl_reset;
    wire dl_clock;
    assign dl_reset = ap_rst_n;
    assign dl_clock = ap_clk;
    wire [21:0] proc_0_data_FIFO_blk;
    wire [21:0] proc_0_data_PIPO_blk;
    wire [21:0] proc_0_start_FIFO_blk;
    wire [21:0] proc_0_TLF_FIFO_blk;
    wire [21:0] proc_0_input_sync_blk;
    wire [21:0] proc_0_output_sync_blk;
    wire [21:0] proc_dep_vld_vec_0;
    reg [21:0] proc_dep_vld_vec_0_reg;
    wire [21:0] in_chan_dep_vld_vec_0;
    wire [725:0] in_chan_dep_data_vec_0;
    wire [21:0] token_in_vec_0;
    wire [21:0] out_chan_dep_vld_vec_0;
    wire [32:0] out_chan_dep_data_0;
    wire [21:0] token_out_vec_0;
    wire dl_detect_out_0;
    wire dep_chan_vld_1_0;
    wire [32:0] dep_chan_data_1_0;
    wire token_1_0;
    wire dep_chan_vld_2_0;
    wire [32:0] dep_chan_data_2_0;
    wire token_2_0;
    wire dep_chan_vld_3_0;
    wire [32:0] dep_chan_data_3_0;
    wire token_3_0;
    wire dep_chan_vld_4_0;
    wire [32:0] dep_chan_data_4_0;
    wire token_4_0;
    wire dep_chan_vld_5_0;
    wire [32:0] dep_chan_data_5_0;
    wire token_5_0;
    wire dep_chan_vld_7_0;
    wire [32:0] dep_chan_data_7_0;
    wire token_7_0;
    wire dep_chan_vld_10_0;
    wire [32:0] dep_chan_data_10_0;
    wire token_10_0;
    wire dep_chan_vld_11_0;
    wire [32:0] dep_chan_data_11_0;
    wire token_11_0;
    wire dep_chan_vld_12_0;
    wire [32:0] dep_chan_data_12_0;
    wire token_12_0;
    wire dep_chan_vld_13_0;
    wire [32:0] dep_chan_data_13_0;
    wire token_13_0;
    wire dep_chan_vld_17_0;
    wire [32:0] dep_chan_data_17_0;
    wire token_17_0;
    wire dep_chan_vld_18_0;
    wire [32:0] dep_chan_data_18_0;
    wire token_18_0;
    wire dep_chan_vld_19_0;
    wire [32:0] dep_chan_data_19_0;
    wire token_19_0;
    wire dep_chan_vld_21_0;
    wire [32:0] dep_chan_data_21_0;
    wire token_21_0;
    wire dep_chan_vld_23_0;
    wire [32:0] dep_chan_data_23_0;
    wire token_23_0;
    wire dep_chan_vld_24_0;
    wire [32:0] dep_chan_data_24_0;
    wire token_24_0;
    wire dep_chan_vld_25_0;
    wire [32:0] dep_chan_data_25_0;
    wire token_25_0;
    wire dep_chan_vld_26_0;
    wire [32:0] dep_chan_data_26_0;
    wire token_26_0;
    wire dep_chan_vld_27_0;
    wire [32:0] dep_chan_data_27_0;
    wire token_27_0;
    wire dep_chan_vld_28_0;
    wire [32:0] dep_chan_data_28_0;
    wire token_28_0;
    wire dep_chan_vld_29_0;
    wire [32:0] dep_chan_data_29_0;
    wire token_29_0;
    wire dep_chan_vld_30_0;
    wire [32:0] dep_chan_data_30_0;
    wire token_30_0;
    wire [11:0] proc_1_data_FIFO_blk;
    wire [11:0] proc_1_data_PIPO_blk;
    wire [11:0] proc_1_start_FIFO_blk;
    wire [11:0] proc_1_TLF_FIFO_blk;
    wire [11:0] proc_1_input_sync_blk;
    wire [11:0] proc_1_output_sync_blk;
    wire [11:0] proc_dep_vld_vec_1;
    reg [11:0] proc_dep_vld_vec_1_reg;
    wire [11:0] in_chan_dep_vld_vec_1;
    wire [395:0] in_chan_dep_data_vec_1;
    wire [11:0] token_in_vec_1;
    wire [11:0] out_chan_dep_vld_vec_1;
    wire [32:0] out_chan_dep_data_1;
    wire [11:0] token_out_vec_1;
    wire dl_detect_out_1;
    wire dep_chan_vld_0_1;
    wire [32:0] dep_chan_data_0_1;
    wire token_0_1;
    wire dep_chan_vld_2_1;
    wire [32:0] dep_chan_data_2_1;
    wire token_2_1;
    wire dep_chan_vld_3_1;
    wire [32:0] dep_chan_data_3_1;
    wire token_3_1;
    wire dep_chan_vld_4_1;
    wire [32:0] dep_chan_data_4_1;
    wire token_4_1;
    wire dep_chan_vld_7_1;
    wire [32:0] dep_chan_data_7_1;
    wire token_7_1;
    wire dep_chan_vld_10_1;
    wire [32:0] dep_chan_data_10_1;
    wire token_10_1;
    wire dep_chan_vld_11_1;
    wire [32:0] dep_chan_data_11_1;
    wire token_11_1;
    wire dep_chan_vld_12_1;
    wire [32:0] dep_chan_data_12_1;
    wire token_12_1;
    wire dep_chan_vld_13_1;
    wire [32:0] dep_chan_data_13_1;
    wire token_13_1;
    wire dep_chan_vld_17_1;
    wire [32:0] dep_chan_data_17_1;
    wire token_17_1;
    wire dep_chan_vld_24_1;
    wire [32:0] dep_chan_data_24_1;
    wire token_24_1;
    wire dep_chan_vld_28_1;
    wire [32:0] dep_chan_data_28_1;
    wire token_28_1;
    wire [2:0] proc_2_data_FIFO_blk;
    wire [2:0] proc_2_data_PIPO_blk;
    wire [2:0] proc_2_start_FIFO_blk;
    wire [2:0] proc_2_TLF_FIFO_blk;
    wire [2:0] proc_2_input_sync_blk;
    wire [2:0] proc_2_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_2;
    reg [2:0] proc_dep_vld_vec_2_reg;
    wire [2:0] in_chan_dep_vld_vec_2;
    wire [98:0] in_chan_dep_data_vec_2;
    wire [2:0] token_in_vec_2;
    wire [2:0] out_chan_dep_vld_vec_2;
    wire [32:0] out_chan_dep_data_2;
    wire [2:0] token_out_vec_2;
    wire dl_detect_out_2;
    wire dep_chan_vld_0_2;
    wire [32:0] dep_chan_data_0_2;
    wire token_0_2;
    wire dep_chan_vld_1_2;
    wire [32:0] dep_chan_data_1_2;
    wire token_1_2;
    wire dep_chan_vld_3_2;
    wire [32:0] dep_chan_data_3_2;
    wire token_3_2;
    wire [11:0] proc_3_data_FIFO_blk;
    wire [11:0] proc_3_data_PIPO_blk;
    wire [11:0] proc_3_start_FIFO_blk;
    wire [11:0] proc_3_TLF_FIFO_blk;
    wire [11:0] proc_3_input_sync_blk;
    wire [11:0] proc_3_output_sync_blk;
    wire [11:0] proc_dep_vld_vec_3;
    reg [11:0] proc_dep_vld_vec_3_reg;
    wire [11:0] in_chan_dep_vld_vec_3;
    wire [395:0] in_chan_dep_data_vec_3;
    wire [11:0] token_in_vec_3;
    wire [11:0] out_chan_dep_vld_vec_3;
    wire [32:0] out_chan_dep_data_3;
    wire [11:0] token_out_vec_3;
    wire dl_detect_out_3;
    wire dep_chan_vld_0_3;
    wire [32:0] dep_chan_data_0_3;
    wire token_0_3;
    wire dep_chan_vld_1_3;
    wire [32:0] dep_chan_data_1_3;
    wire token_1_3;
    wire dep_chan_vld_2_3;
    wire [32:0] dep_chan_data_2_3;
    wire token_2_3;
    wire dep_chan_vld_4_3;
    wire [32:0] dep_chan_data_4_3;
    wire token_4_3;
    wire dep_chan_vld_7_3;
    wire [32:0] dep_chan_data_7_3;
    wire token_7_3;
    wire dep_chan_vld_10_3;
    wire [32:0] dep_chan_data_10_3;
    wire token_10_3;
    wire dep_chan_vld_11_3;
    wire [32:0] dep_chan_data_11_3;
    wire token_11_3;
    wire dep_chan_vld_12_3;
    wire [32:0] dep_chan_data_12_3;
    wire token_12_3;
    wire dep_chan_vld_13_3;
    wire [32:0] dep_chan_data_13_3;
    wire token_13_3;
    wire dep_chan_vld_17_3;
    wire [32:0] dep_chan_data_17_3;
    wire token_17_3;
    wire dep_chan_vld_24_3;
    wire [32:0] dep_chan_data_24_3;
    wire token_24_3;
    wire dep_chan_vld_28_3;
    wire [32:0] dep_chan_data_28_3;
    wire token_28_3;
    wire [12:0] proc_4_data_FIFO_blk;
    wire [12:0] proc_4_data_PIPO_blk;
    wire [12:0] proc_4_start_FIFO_blk;
    wire [12:0] proc_4_TLF_FIFO_blk;
    wire [12:0] proc_4_input_sync_blk;
    wire [12:0] proc_4_output_sync_blk;
    wire [12:0] proc_dep_vld_vec_4;
    reg [12:0] proc_dep_vld_vec_4_reg;
    wire [12:0] in_chan_dep_vld_vec_4;
    wire [428:0] in_chan_dep_data_vec_4;
    wire [12:0] token_in_vec_4;
    wire [12:0] out_chan_dep_vld_vec_4;
    wire [32:0] out_chan_dep_data_4;
    wire [12:0] token_out_vec_4;
    wire dl_detect_out_4;
    wire dep_chan_vld_0_4;
    wire [32:0] dep_chan_data_0_4;
    wire token_0_4;
    wire dep_chan_vld_1_4;
    wire [32:0] dep_chan_data_1_4;
    wire token_1_4;
    wire dep_chan_vld_3_4;
    wire [32:0] dep_chan_data_3_4;
    wire token_3_4;
    wire dep_chan_vld_5_4;
    wire [32:0] dep_chan_data_5_4;
    wire token_5_4;
    wire dep_chan_vld_7_4;
    wire [32:0] dep_chan_data_7_4;
    wire token_7_4;
    wire dep_chan_vld_8_4;
    wire [32:0] dep_chan_data_8_4;
    wire token_8_4;
    wire dep_chan_vld_10_4;
    wire [32:0] dep_chan_data_10_4;
    wire token_10_4;
    wire dep_chan_vld_11_4;
    wire [32:0] dep_chan_data_11_4;
    wire token_11_4;
    wire dep_chan_vld_12_4;
    wire [32:0] dep_chan_data_12_4;
    wire token_12_4;
    wire dep_chan_vld_13_4;
    wire [32:0] dep_chan_data_13_4;
    wire token_13_4;
    wire dep_chan_vld_17_4;
    wire [32:0] dep_chan_data_17_4;
    wire token_17_4;
    wire dep_chan_vld_24_4;
    wire [32:0] dep_chan_data_24_4;
    wire token_24_4;
    wire dep_chan_vld_28_4;
    wire [32:0] dep_chan_data_28_4;
    wire token_28_4;
    wire [3:0] proc_5_data_FIFO_blk;
    wire [3:0] proc_5_data_PIPO_blk;
    wire [3:0] proc_5_start_FIFO_blk;
    wire [3:0] proc_5_TLF_FIFO_blk;
    wire [3:0] proc_5_input_sync_blk;
    wire [3:0] proc_5_output_sync_blk;
    wire [3:0] proc_dep_vld_vec_5;
    reg [3:0] proc_dep_vld_vec_5_reg;
    wire [3:0] in_chan_dep_vld_vec_5;
    wire [131:0] in_chan_dep_data_vec_5;
    wire [3:0] token_in_vec_5;
    wire [3:0] out_chan_dep_vld_vec_5;
    wire [32:0] out_chan_dep_data_5;
    wire [3:0] token_out_vec_5;
    wire dl_detect_out_5;
    wire dep_chan_vld_0_5;
    wire [32:0] dep_chan_data_0_5;
    wire token_0_5;
    wire dep_chan_vld_4_5;
    wire [32:0] dep_chan_data_4_5;
    wire token_4_5;
    wire dep_chan_vld_6_5;
    wire [32:0] dep_chan_data_6_5;
    wire token_6_5;
    wire dep_chan_vld_8_5;
    wire [32:0] dep_chan_data_8_5;
    wire token_8_5;
    wire [2:0] proc_6_data_FIFO_blk;
    wire [2:0] proc_6_data_PIPO_blk;
    wire [2:0] proc_6_start_FIFO_blk;
    wire [2:0] proc_6_TLF_FIFO_blk;
    wire [2:0] proc_6_input_sync_blk;
    wire [2:0] proc_6_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_6;
    reg [2:0] proc_dep_vld_vec_6_reg;
    wire [2:0] in_chan_dep_vld_vec_6;
    wire [98:0] in_chan_dep_data_vec_6;
    wire [2:0] token_in_vec_6;
    wire [2:0] out_chan_dep_vld_vec_6;
    wire [32:0] out_chan_dep_data_6;
    wire [2:0] token_out_vec_6;
    wire dl_detect_out_6;
    wire dep_chan_vld_5_6;
    wire [32:0] dep_chan_data_5_6;
    wire token_5_6;
    wire dep_chan_vld_7_6;
    wire [32:0] dep_chan_data_7_6;
    wire token_7_6;
    wire dep_chan_vld_8_6;
    wire [32:0] dep_chan_data_8_6;
    wire token_8_6;
    wire [13:0] proc_7_data_FIFO_blk;
    wire [13:0] proc_7_data_PIPO_blk;
    wire [13:0] proc_7_start_FIFO_blk;
    wire [13:0] proc_7_TLF_FIFO_blk;
    wire [13:0] proc_7_input_sync_blk;
    wire [13:0] proc_7_output_sync_blk;
    wire [13:0] proc_dep_vld_vec_7;
    reg [13:0] proc_dep_vld_vec_7_reg;
    wire [13:0] in_chan_dep_vld_vec_7;
    wire [461:0] in_chan_dep_data_vec_7;
    wire [13:0] token_in_vec_7;
    wire [13:0] out_chan_dep_vld_vec_7;
    wire [32:0] out_chan_dep_data_7;
    wire [13:0] token_out_vec_7;
    wire dl_detect_out_7;
    wire dep_chan_vld_0_7;
    wire [32:0] dep_chan_data_0_7;
    wire token_0_7;
    wire dep_chan_vld_1_7;
    wire [32:0] dep_chan_data_1_7;
    wire token_1_7;
    wire dep_chan_vld_3_7;
    wire [32:0] dep_chan_data_3_7;
    wire token_3_7;
    wire dep_chan_vld_4_7;
    wire [32:0] dep_chan_data_4_7;
    wire token_4_7;
    wire dep_chan_vld_6_7;
    wire [32:0] dep_chan_data_6_7;
    wire token_6_7;
    wire dep_chan_vld_10_7;
    wire [32:0] dep_chan_data_10_7;
    wire token_10_7;
    wire dep_chan_vld_11_7;
    wire [32:0] dep_chan_data_11_7;
    wire token_11_7;
    wire dep_chan_vld_12_7;
    wire [32:0] dep_chan_data_12_7;
    wire token_12_7;
    wire dep_chan_vld_13_7;
    wire [32:0] dep_chan_data_13_7;
    wire token_13_7;
    wire dep_chan_vld_17_7;
    wire [32:0] dep_chan_data_17_7;
    wire token_17_7;
    wire dep_chan_vld_24_7;
    wire [32:0] dep_chan_data_24_7;
    wire token_24_7;
    wire dep_chan_vld_28_7;
    wire [32:0] dep_chan_data_28_7;
    wire token_28_7;
    wire dep_chan_vld_31_7;
    wire [32:0] dep_chan_data_31_7;
    wire token_31_7;
    wire dep_chan_vld_32_7;
    wire [32:0] dep_chan_data_32_7;
    wire token_32_7;
    wire [3:0] proc_8_data_FIFO_blk;
    wire [3:0] proc_8_data_PIPO_blk;
    wire [3:0] proc_8_start_FIFO_blk;
    wire [3:0] proc_8_TLF_FIFO_blk;
    wire [3:0] proc_8_input_sync_blk;
    wire [3:0] proc_8_output_sync_blk;
    wire [3:0] proc_dep_vld_vec_8;
    reg [3:0] proc_dep_vld_vec_8_reg;
    wire [3:0] in_chan_dep_vld_vec_8;
    wire [131:0] in_chan_dep_data_vec_8;
    wire [3:0] token_in_vec_8;
    wire [3:0] out_chan_dep_vld_vec_8;
    wire [32:0] out_chan_dep_data_8;
    wire [3:0] token_out_vec_8;
    wire dl_detect_out_8;
    wire dep_chan_vld_4_8;
    wire [32:0] dep_chan_data_4_8;
    wire token_4_8;
    wire dep_chan_vld_5_8;
    wire [32:0] dep_chan_data_5_8;
    wire token_5_8;
    wire dep_chan_vld_6_8;
    wire [32:0] dep_chan_data_6_8;
    wire token_6_8;
    wire dep_chan_vld_9_8;
    wire [32:0] dep_chan_data_9_8;
    wire token_9_8;
    wire [2:0] proc_9_data_FIFO_blk;
    wire [2:0] proc_9_data_PIPO_blk;
    wire [2:0] proc_9_start_FIFO_blk;
    wire [2:0] proc_9_TLF_FIFO_blk;
    wire [2:0] proc_9_input_sync_blk;
    wire [2:0] proc_9_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_9;
    reg [2:0] proc_dep_vld_vec_9_reg;
    wire [2:0] in_chan_dep_vld_vec_9;
    wire [98:0] in_chan_dep_data_vec_9;
    wire [2:0] token_in_vec_9;
    wire [2:0] out_chan_dep_vld_vec_9;
    wire [32:0] out_chan_dep_data_9;
    wire [2:0] token_out_vec_9;
    wire dl_detect_out_9;
    wire dep_chan_vld_8_9;
    wire [32:0] dep_chan_data_8_9;
    wire token_8_9;
    wire dep_chan_vld_10_9;
    wire [32:0] dep_chan_data_10_9;
    wire token_10_9;
    wire dep_chan_vld_11_9;
    wire [32:0] dep_chan_data_11_9;
    wire token_11_9;
    wire [13:0] proc_10_data_FIFO_blk;
    wire [13:0] proc_10_data_PIPO_blk;
    wire [13:0] proc_10_start_FIFO_blk;
    wire [13:0] proc_10_TLF_FIFO_blk;
    wire [13:0] proc_10_input_sync_blk;
    wire [13:0] proc_10_output_sync_blk;
    wire [13:0] proc_dep_vld_vec_10;
    reg [13:0] proc_dep_vld_vec_10_reg;
    wire [13:0] in_chan_dep_vld_vec_10;
    wire [461:0] in_chan_dep_data_vec_10;
    wire [13:0] token_in_vec_10;
    wire [13:0] out_chan_dep_vld_vec_10;
    wire [32:0] out_chan_dep_data_10;
    wire [13:0] token_out_vec_10;
    wire dl_detect_out_10;
    wire dep_chan_vld_0_10;
    wire [32:0] dep_chan_data_0_10;
    wire token_0_10;
    wire dep_chan_vld_1_10;
    wire [32:0] dep_chan_data_1_10;
    wire token_1_10;
    wire dep_chan_vld_3_10;
    wire [32:0] dep_chan_data_3_10;
    wire token_3_10;
    wire dep_chan_vld_4_10;
    wire [32:0] dep_chan_data_4_10;
    wire token_4_10;
    wire dep_chan_vld_7_10;
    wire [32:0] dep_chan_data_7_10;
    wire token_7_10;
    wire dep_chan_vld_9_10;
    wire [32:0] dep_chan_data_9_10;
    wire token_9_10;
    wire dep_chan_vld_11_10;
    wire [32:0] dep_chan_data_11_10;
    wire token_11_10;
    wire dep_chan_vld_12_10;
    wire [32:0] dep_chan_data_12_10;
    wire token_12_10;
    wire dep_chan_vld_13_10;
    wire [32:0] dep_chan_data_13_10;
    wire token_13_10;
    wire dep_chan_vld_17_10;
    wire [32:0] dep_chan_data_17_10;
    wire token_17_10;
    wire dep_chan_vld_24_10;
    wire [32:0] dep_chan_data_24_10;
    wire token_24_10;
    wire dep_chan_vld_28_10;
    wire [32:0] dep_chan_data_28_10;
    wire token_28_10;
    wire dep_chan_vld_31_10;
    wire [32:0] dep_chan_data_31_10;
    wire token_31_10;
    wire dep_chan_vld_32_10;
    wire [32:0] dep_chan_data_32_10;
    wire token_32_10;
    wire [11:0] proc_11_data_FIFO_blk;
    wire [11:0] proc_11_data_PIPO_blk;
    wire [11:0] proc_11_start_FIFO_blk;
    wire [11:0] proc_11_TLF_FIFO_blk;
    wire [11:0] proc_11_input_sync_blk;
    wire [11:0] proc_11_output_sync_blk;
    wire [11:0] proc_dep_vld_vec_11;
    reg [11:0] proc_dep_vld_vec_11_reg;
    wire [11:0] in_chan_dep_vld_vec_11;
    wire [395:0] in_chan_dep_data_vec_11;
    wire [11:0] token_in_vec_11;
    wire [11:0] out_chan_dep_vld_vec_11;
    wire [32:0] out_chan_dep_data_11;
    wire [11:0] token_out_vec_11;
    wire dl_detect_out_11;
    wire dep_chan_vld_0_11;
    wire [32:0] dep_chan_data_0_11;
    wire token_0_11;
    wire dep_chan_vld_1_11;
    wire [32:0] dep_chan_data_1_11;
    wire token_1_11;
    wire dep_chan_vld_3_11;
    wire [32:0] dep_chan_data_3_11;
    wire token_3_11;
    wire dep_chan_vld_4_11;
    wire [32:0] dep_chan_data_4_11;
    wire token_4_11;
    wire dep_chan_vld_7_11;
    wire [32:0] dep_chan_data_7_11;
    wire token_7_11;
    wire dep_chan_vld_9_11;
    wire [32:0] dep_chan_data_9_11;
    wire token_9_11;
    wire dep_chan_vld_10_11;
    wire [32:0] dep_chan_data_10_11;
    wire token_10_11;
    wire dep_chan_vld_12_11;
    wire [32:0] dep_chan_data_12_11;
    wire token_12_11;
    wire dep_chan_vld_13_11;
    wire [32:0] dep_chan_data_13_11;
    wire token_13_11;
    wire dep_chan_vld_17_11;
    wire [32:0] dep_chan_data_17_11;
    wire token_17_11;
    wire dep_chan_vld_24_11;
    wire [32:0] dep_chan_data_24_11;
    wire token_24_11;
    wire dep_chan_vld_28_11;
    wire [32:0] dep_chan_data_28_11;
    wire token_28_11;
    wire [10:0] proc_12_data_FIFO_blk;
    wire [10:0] proc_12_data_PIPO_blk;
    wire [10:0] proc_12_start_FIFO_blk;
    wire [10:0] proc_12_TLF_FIFO_blk;
    wire [10:0] proc_12_input_sync_blk;
    wire [10:0] proc_12_output_sync_blk;
    wire [10:0] proc_dep_vld_vec_12;
    reg [10:0] proc_dep_vld_vec_12_reg;
    wire [10:0] in_chan_dep_vld_vec_12;
    wire [362:0] in_chan_dep_data_vec_12;
    wire [10:0] token_in_vec_12;
    wire [10:0] out_chan_dep_vld_vec_12;
    wire [32:0] out_chan_dep_data_12;
    wire [10:0] token_out_vec_12;
    wire dl_detect_out_12;
    wire dep_chan_vld_0_12;
    wire [32:0] dep_chan_data_0_12;
    wire token_0_12;
    wire dep_chan_vld_1_12;
    wire [32:0] dep_chan_data_1_12;
    wire token_1_12;
    wire dep_chan_vld_3_12;
    wire [32:0] dep_chan_data_3_12;
    wire token_3_12;
    wire dep_chan_vld_4_12;
    wire [32:0] dep_chan_data_4_12;
    wire token_4_12;
    wire dep_chan_vld_7_12;
    wire [32:0] dep_chan_data_7_12;
    wire token_7_12;
    wire dep_chan_vld_10_12;
    wire [32:0] dep_chan_data_10_12;
    wire token_10_12;
    wire dep_chan_vld_11_12;
    wire [32:0] dep_chan_data_11_12;
    wire token_11_12;
    wire dep_chan_vld_13_12;
    wire [32:0] dep_chan_data_13_12;
    wire token_13_12;
    wire dep_chan_vld_17_12;
    wire [32:0] dep_chan_data_17_12;
    wire token_17_12;
    wire dep_chan_vld_24_12;
    wire [32:0] dep_chan_data_24_12;
    wire token_24_12;
    wire dep_chan_vld_28_12;
    wire [32:0] dep_chan_data_28_12;
    wire token_28_12;
    wire [12:0] proc_13_data_FIFO_blk;
    wire [12:0] proc_13_data_PIPO_blk;
    wire [12:0] proc_13_start_FIFO_blk;
    wire [12:0] proc_13_TLF_FIFO_blk;
    wire [12:0] proc_13_input_sync_blk;
    wire [12:0] proc_13_output_sync_blk;
    wire [12:0] proc_dep_vld_vec_13;
    reg [12:0] proc_dep_vld_vec_13_reg;
    wire [12:0] in_chan_dep_vld_vec_13;
    wire [428:0] in_chan_dep_data_vec_13;
    wire [12:0] token_in_vec_13;
    wire [12:0] out_chan_dep_vld_vec_13;
    wire [32:0] out_chan_dep_data_13;
    wire [12:0] token_out_vec_13;
    wire dl_detect_out_13;
    wire dep_chan_vld_0_13;
    wire [32:0] dep_chan_data_0_13;
    wire token_0_13;
    wire dep_chan_vld_1_13;
    wire [32:0] dep_chan_data_1_13;
    wire token_1_13;
    wire dep_chan_vld_3_13;
    wire [32:0] dep_chan_data_3_13;
    wire token_3_13;
    wire dep_chan_vld_4_13;
    wire [32:0] dep_chan_data_4_13;
    wire token_4_13;
    wire dep_chan_vld_7_13;
    wire [32:0] dep_chan_data_7_13;
    wire token_7_13;
    wire dep_chan_vld_10_13;
    wire [32:0] dep_chan_data_10_13;
    wire token_10_13;
    wire dep_chan_vld_11_13;
    wire [32:0] dep_chan_data_11_13;
    wire token_11_13;
    wire dep_chan_vld_12_13;
    wire [32:0] dep_chan_data_12_13;
    wire token_12_13;
    wire dep_chan_vld_14_13;
    wire [32:0] dep_chan_data_14_13;
    wire token_14_13;
    wire dep_chan_vld_15_13;
    wire [32:0] dep_chan_data_15_13;
    wire token_15_13;
    wire dep_chan_vld_17_13;
    wire [32:0] dep_chan_data_17_13;
    wire token_17_13;
    wire dep_chan_vld_24_13;
    wire [32:0] dep_chan_data_24_13;
    wire token_24_13;
    wire dep_chan_vld_28_13;
    wire [32:0] dep_chan_data_28_13;
    wire token_28_13;
    wire [1:0] proc_14_data_FIFO_blk;
    wire [1:0] proc_14_data_PIPO_blk;
    wire [1:0] proc_14_start_FIFO_blk;
    wire [1:0] proc_14_TLF_FIFO_blk;
    wire [1:0] proc_14_input_sync_blk;
    wire [1:0] proc_14_output_sync_blk;
    wire [1:0] proc_dep_vld_vec_14;
    reg [1:0] proc_dep_vld_vec_14_reg;
    wire [1:0] in_chan_dep_vld_vec_14;
    wire [65:0] in_chan_dep_data_vec_14;
    wire [1:0] token_in_vec_14;
    wire [1:0] out_chan_dep_vld_vec_14;
    wire [32:0] out_chan_dep_data_14;
    wire [1:0] token_out_vec_14;
    wire dl_detect_out_14;
    wire dep_chan_vld_13_14;
    wire [32:0] dep_chan_data_13_14;
    wire token_13_14;
    wire dep_chan_vld_15_14;
    wire [32:0] dep_chan_data_15_14;
    wire token_15_14;
    wire [4:0] proc_15_data_FIFO_blk;
    wire [4:0] proc_15_data_PIPO_blk;
    wire [4:0] proc_15_start_FIFO_blk;
    wire [4:0] proc_15_TLF_FIFO_blk;
    wire [4:0] proc_15_input_sync_blk;
    wire [4:0] proc_15_output_sync_blk;
    wire [4:0] proc_dep_vld_vec_15;
    reg [4:0] proc_dep_vld_vec_15_reg;
    wire [4:0] in_chan_dep_vld_vec_15;
    wire [164:0] in_chan_dep_data_vec_15;
    wire [4:0] token_in_vec_15;
    wire [4:0] out_chan_dep_vld_vec_15;
    wire [32:0] out_chan_dep_data_15;
    wire [4:0] token_out_vec_15;
    wire dl_detect_out_15;
    wire dep_chan_vld_13_15;
    wire [32:0] dep_chan_data_13_15;
    wire token_13_15;
    wire dep_chan_vld_14_15;
    wire [32:0] dep_chan_data_14_15;
    wire token_14_15;
    wire dep_chan_vld_16_15;
    wire [32:0] dep_chan_data_16_15;
    wire token_16_15;
    wire dep_chan_vld_18_15;
    wire [32:0] dep_chan_data_18_15;
    wire token_18_15;
    wire dep_chan_vld_19_15;
    wire [32:0] dep_chan_data_19_15;
    wire token_19_15;
    wire [3:0] proc_16_data_FIFO_blk;
    wire [3:0] proc_16_data_PIPO_blk;
    wire [3:0] proc_16_start_FIFO_blk;
    wire [3:0] proc_16_TLF_FIFO_blk;
    wire [3:0] proc_16_input_sync_blk;
    wire [3:0] proc_16_output_sync_blk;
    wire [3:0] proc_dep_vld_vec_16;
    reg [3:0] proc_dep_vld_vec_16_reg;
    wire [3:0] in_chan_dep_vld_vec_16;
    wire [131:0] in_chan_dep_data_vec_16;
    wire [3:0] token_in_vec_16;
    wire [3:0] out_chan_dep_vld_vec_16;
    wire [32:0] out_chan_dep_data_16;
    wire [3:0] token_out_vec_16;
    wire dl_detect_out_16;
    wire dep_chan_vld_15_16;
    wire [32:0] dep_chan_data_15_16;
    wire token_15_16;
    wire dep_chan_vld_17_16;
    wire [32:0] dep_chan_data_17_16;
    wire token_17_16;
    wire dep_chan_vld_18_16;
    wire [32:0] dep_chan_data_18_16;
    wire token_18_16;
    wire dep_chan_vld_19_16;
    wire [32:0] dep_chan_data_19_16;
    wire token_19_16;
    wire [13:0] proc_17_data_FIFO_blk;
    wire [13:0] proc_17_data_PIPO_blk;
    wire [13:0] proc_17_start_FIFO_blk;
    wire [13:0] proc_17_TLF_FIFO_blk;
    wire [13:0] proc_17_input_sync_blk;
    wire [13:0] proc_17_output_sync_blk;
    wire [13:0] proc_dep_vld_vec_17;
    reg [13:0] proc_dep_vld_vec_17_reg;
    wire [13:0] in_chan_dep_vld_vec_17;
    wire [461:0] in_chan_dep_data_vec_17;
    wire [13:0] token_in_vec_17;
    wire [13:0] out_chan_dep_vld_vec_17;
    wire [32:0] out_chan_dep_data_17;
    wire [13:0] token_out_vec_17;
    wire dl_detect_out_17;
    wire dep_chan_vld_0_17;
    wire [32:0] dep_chan_data_0_17;
    wire token_0_17;
    wire dep_chan_vld_1_17;
    wire [32:0] dep_chan_data_1_17;
    wire token_1_17;
    wire dep_chan_vld_3_17;
    wire [32:0] dep_chan_data_3_17;
    wire token_3_17;
    wire dep_chan_vld_4_17;
    wire [32:0] dep_chan_data_4_17;
    wire token_4_17;
    wire dep_chan_vld_7_17;
    wire [32:0] dep_chan_data_7_17;
    wire token_7_17;
    wire dep_chan_vld_10_17;
    wire [32:0] dep_chan_data_10_17;
    wire token_10_17;
    wire dep_chan_vld_11_17;
    wire [32:0] dep_chan_data_11_17;
    wire token_11_17;
    wire dep_chan_vld_12_17;
    wire [32:0] dep_chan_data_12_17;
    wire token_12_17;
    wire dep_chan_vld_13_17;
    wire [32:0] dep_chan_data_13_17;
    wire token_13_17;
    wire dep_chan_vld_16_17;
    wire [32:0] dep_chan_data_16_17;
    wire token_16_17;
    wire dep_chan_vld_20_17;
    wire [32:0] dep_chan_data_20_17;
    wire token_20_17;
    wire dep_chan_vld_21_17;
    wire [32:0] dep_chan_data_21_17;
    wire token_21_17;
    wire dep_chan_vld_24_17;
    wire [32:0] dep_chan_data_24_17;
    wire token_24_17;
    wire dep_chan_vld_28_17;
    wire [32:0] dep_chan_data_28_17;
    wire token_28_17;
    wire [3:0] proc_18_data_FIFO_blk;
    wire [3:0] proc_18_data_PIPO_blk;
    wire [3:0] proc_18_start_FIFO_blk;
    wire [3:0] proc_18_TLF_FIFO_blk;
    wire [3:0] proc_18_input_sync_blk;
    wire [3:0] proc_18_output_sync_blk;
    wire [3:0] proc_dep_vld_vec_18;
    reg [3:0] proc_dep_vld_vec_18_reg;
    wire [3:0] in_chan_dep_vld_vec_18;
    wire [131:0] in_chan_dep_data_vec_18;
    wire [3:0] token_in_vec_18;
    wire [3:0] out_chan_dep_vld_vec_18;
    wire [32:0] out_chan_dep_data_18;
    wire [3:0] token_out_vec_18;
    wire dl_detect_out_18;
    wire dep_chan_vld_0_18;
    wire [32:0] dep_chan_data_0_18;
    wire token_0_18;
    wire dep_chan_vld_15_18;
    wire [32:0] dep_chan_data_15_18;
    wire token_15_18;
    wire dep_chan_vld_16_18;
    wire [32:0] dep_chan_data_16_18;
    wire token_16_18;
    wire dep_chan_vld_20_18;
    wire [32:0] dep_chan_data_20_18;
    wire token_20_18;
    wire [3:0] proc_19_data_FIFO_blk;
    wire [3:0] proc_19_data_PIPO_blk;
    wire [3:0] proc_19_start_FIFO_blk;
    wire [3:0] proc_19_TLF_FIFO_blk;
    wire [3:0] proc_19_input_sync_blk;
    wire [3:0] proc_19_output_sync_blk;
    wire [3:0] proc_dep_vld_vec_19;
    reg [3:0] proc_dep_vld_vec_19_reg;
    wire [3:0] in_chan_dep_vld_vec_19;
    wire [131:0] in_chan_dep_data_vec_19;
    wire [3:0] token_in_vec_19;
    wire [3:0] out_chan_dep_vld_vec_19;
    wire [32:0] out_chan_dep_data_19;
    wire [3:0] token_out_vec_19;
    wire dl_detect_out_19;
    wire dep_chan_vld_0_19;
    wire [32:0] dep_chan_data_0_19;
    wire token_0_19;
    wire dep_chan_vld_15_19;
    wire [32:0] dep_chan_data_15_19;
    wire token_15_19;
    wire dep_chan_vld_16_19;
    wire [32:0] dep_chan_data_16_19;
    wire token_16_19;
    wire dep_chan_vld_20_19;
    wire [32:0] dep_chan_data_20_19;
    wire token_20_19;
    wire [3:0] proc_20_data_FIFO_blk;
    wire [3:0] proc_20_data_PIPO_blk;
    wire [3:0] proc_20_start_FIFO_blk;
    wire [3:0] proc_20_TLF_FIFO_blk;
    wire [3:0] proc_20_input_sync_blk;
    wire [3:0] proc_20_output_sync_blk;
    wire [3:0] proc_dep_vld_vec_20;
    reg [3:0] proc_dep_vld_vec_20_reg;
    wire [3:0] in_chan_dep_vld_vec_20;
    wire [131:0] in_chan_dep_data_vec_20;
    wire [3:0] token_in_vec_20;
    wire [3:0] out_chan_dep_vld_vec_20;
    wire [32:0] out_chan_dep_data_20;
    wire [3:0] token_out_vec_20;
    wire dl_detect_out_20;
    wire dep_chan_vld_17_20;
    wire [32:0] dep_chan_data_17_20;
    wire token_17_20;
    wire dep_chan_vld_18_20;
    wire [32:0] dep_chan_data_18_20;
    wire token_18_20;
    wire dep_chan_vld_19_20;
    wire [32:0] dep_chan_data_19_20;
    wire token_19_20;
    wire dep_chan_vld_21_20;
    wire [32:0] dep_chan_data_21_20;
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
    wire [131:0] in_chan_dep_data_vec_21;
    wire [3:0] token_in_vec_21;
    wire [3:0] out_chan_dep_vld_vec_21;
    wire [32:0] out_chan_dep_data_21;
    wire [3:0] token_out_vec_21;
    wire dl_detect_out_21;
    wire dep_chan_vld_0_21;
    wire [32:0] dep_chan_data_0_21;
    wire token_0_21;
    wire dep_chan_vld_17_21;
    wire [32:0] dep_chan_data_17_21;
    wire token_17_21;
    wire dep_chan_vld_20_21;
    wire [32:0] dep_chan_data_20_21;
    wire token_20_21;
    wire dep_chan_vld_22_21;
    wire [32:0] dep_chan_data_22_21;
    wire token_22_21;
    wire [2:0] proc_22_data_FIFO_blk;
    wire [2:0] proc_22_data_PIPO_blk;
    wire [2:0] proc_22_start_FIFO_blk;
    wire [2:0] proc_22_TLF_FIFO_blk;
    wire [2:0] proc_22_input_sync_blk;
    wire [2:0] proc_22_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_22;
    reg [2:0] proc_dep_vld_vec_22_reg;
    wire [2:0] in_chan_dep_vld_vec_22;
    wire [98:0] in_chan_dep_data_vec_22;
    wire [2:0] token_in_vec_22;
    wire [2:0] out_chan_dep_vld_vec_22;
    wire [32:0] out_chan_dep_data_22;
    wire [2:0] token_out_vec_22;
    wire dl_detect_out_22;
    wire dep_chan_vld_21_22;
    wire [32:0] dep_chan_data_21_22;
    wire token_21_22;
    wire dep_chan_vld_23_22;
    wire [32:0] dep_chan_data_23_22;
    wire token_23_22;
    wire dep_chan_vld_27_22;
    wire [32:0] dep_chan_data_27_22;
    wire token_27_22;
    wire [2:0] proc_23_data_FIFO_blk;
    wire [2:0] proc_23_data_PIPO_blk;
    wire [2:0] proc_23_start_FIFO_blk;
    wire [2:0] proc_23_TLF_FIFO_blk;
    wire [2:0] proc_23_input_sync_blk;
    wire [2:0] proc_23_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_23;
    reg [2:0] proc_dep_vld_vec_23_reg;
    wire [2:0] in_chan_dep_vld_vec_23;
    wire [98:0] in_chan_dep_data_vec_23;
    wire [2:0] token_in_vec_23;
    wire [2:0] out_chan_dep_vld_vec_23;
    wire [32:0] out_chan_dep_data_23;
    wire [2:0] token_out_vec_23;
    wire dl_detect_out_23;
    wire dep_chan_vld_0_23;
    wire [32:0] dep_chan_data_0_23;
    wire token_0_23;
    wire dep_chan_vld_22_23;
    wire [32:0] dep_chan_data_22_23;
    wire token_22_23;
    wire dep_chan_vld_24_23;
    wire [32:0] dep_chan_data_24_23;
    wire token_24_23;
    wire [12:0] proc_24_data_FIFO_blk;
    wire [12:0] proc_24_data_PIPO_blk;
    wire [12:0] proc_24_start_FIFO_blk;
    wire [12:0] proc_24_TLF_FIFO_blk;
    wire [12:0] proc_24_input_sync_blk;
    wire [12:0] proc_24_output_sync_blk;
    wire [12:0] proc_dep_vld_vec_24;
    reg [12:0] proc_dep_vld_vec_24_reg;
    wire [12:0] in_chan_dep_vld_vec_24;
    wire [428:0] in_chan_dep_data_vec_24;
    wire [12:0] token_in_vec_24;
    wire [12:0] out_chan_dep_vld_vec_24;
    wire [32:0] out_chan_dep_data_24;
    wire [12:0] token_out_vec_24;
    wire dl_detect_out_24;
    wire dep_chan_vld_0_24;
    wire [32:0] dep_chan_data_0_24;
    wire token_0_24;
    wire dep_chan_vld_1_24;
    wire [32:0] dep_chan_data_1_24;
    wire token_1_24;
    wire dep_chan_vld_3_24;
    wire [32:0] dep_chan_data_3_24;
    wire token_3_24;
    wire dep_chan_vld_4_24;
    wire [32:0] dep_chan_data_4_24;
    wire token_4_24;
    wire dep_chan_vld_7_24;
    wire [32:0] dep_chan_data_7_24;
    wire token_7_24;
    wire dep_chan_vld_10_24;
    wire [32:0] dep_chan_data_10_24;
    wire token_10_24;
    wire dep_chan_vld_11_24;
    wire [32:0] dep_chan_data_11_24;
    wire token_11_24;
    wire dep_chan_vld_12_24;
    wire [32:0] dep_chan_data_12_24;
    wire token_12_24;
    wire dep_chan_vld_13_24;
    wire [32:0] dep_chan_data_13_24;
    wire token_13_24;
    wire dep_chan_vld_17_24;
    wire [32:0] dep_chan_data_17_24;
    wire token_17_24;
    wire dep_chan_vld_23_24;
    wire [32:0] dep_chan_data_23_24;
    wire token_23_24;
    wire dep_chan_vld_25_24;
    wire [32:0] dep_chan_data_25_24;
    wire token_25_24;
    wire dep_chan_vld_28_24;
    wire [32:0] dep_chan_data_28_24;
    wire token_28_24;
    wire [2:0] proc_25_data_FIFO_blk;
    wire [2:0] proc_25_data_PIPO_blk;
    wire [2:0] proc_25_start_FIFO_blk;
    wire [2:0] proc_25_TLF_FIFO_blk;
    wire [2:0] proc_25_input_sync_blk;
    wire [2:0] proc_25_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_25;
    reg [2:0] proc_dep_vld_vec_25_reg;
    wire [2:0] in_chan_dep_vld_vec_25;
    wire [98:0] in_chan_dep_data_vec_25;
    wire [2:0] token_in_vec_25;
    wire [2:0] out_chan_dep_vld_vec_25;
    wire [32:0] out_chan_dep_data_25;
    wire [2:0] token_out_vec_25;
    wire dl_detect_out_25;
    wire dep_chan_vld_0_25;
    wire [32:0] dep_chan_data_0_25;
    wire token_0_25;
    wire dep_chan_vld_24_25;
    wire [32:0] dep_chan_data_24_25;
    wire token_24_25;
    wire dep_chan_vld_26_25;
    wire [32:0] dep_chan_data_26_25;
    wire token_26_25;
    wire [2:0] proc_26_data_FIFO_blk;
    wire [2:0] proc_26_data_PIPO_blk;
    wire [2:0] proc_26_start_FIFO_blk;
    wire [2:0] proc_26_TLF_FIFO_blk;
    wire [2:0] proc_26_input_sync_blk;
    wire [2:0] proc_26_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_26;
    reg [2:0] proc_dep_vld_vec_26_reg;
    wire [2:0] in_chan_dep_vld_vec_26;
    wire [98:0] in_chan_dep_data_vec_26;
    wire [2:0] token_in_vec_26;
    wire [2:0] out_chan_dep_vld_vec_26;
    wire [32:0] out_chan_dep_data_26;
    wire [2:0] token_out_vec_26;
    wire dl_detect_out_26;
    wire dep_chan_vld_0_26;
    wire [32:0] dep_chan_data_0_26;
    wire token_0_26;
    wire dep_chan_vld_25_26;
    wire [32:0] dep_chan_data_25_26;
    wire token_25_26;
    wire dep_chan_vld_31_26;
    wire [32:0] dep_chan_data_31_26;
    wire token_31_26;
    wire [2:0] proc_27_data_FIFO_blk;
    wire [2:0] proc_27_data_PIPO_blk;
    wire [2:0] proc_27_start_FIFO_blk;
    wire [2:0] proc_27_TLF_FIFO_blk;
    wire [2:0] proc_27_input_sync_blk;
    wire [2:0] proc_27_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_27;
    reg [2:0] proc_dep_vld_vec_27_reg;
    wire [2:0] in_chan_dep_vld_vec_27;
    wire [98:0] in_chan_dep_data_vec_27;
    wire [2:0] token_in_vec_27;
    wire [2:0] out_chan_dep_vld_vec_27;
    wire [32:0] out_chan_dep_data_27;
    wire [2:0] token_out_vec_27;
    wire dl_detect_out_27;
    wire dep_chan_vld_0_27;
    wire [32:0] dep_chan_data_0_27;
    wire token_0_27;
    wire dep_chan_vld_22_27;
    wire [32:0] dep_chan_data_22_27;
    wire token_22_27;
    wire dep_chan_vld_28_27;
    wire [32:0] dep_chan_data_28_27;
    wire token_28_27;
    wire [12:0] proc_28_data_FIFO_blk;
    wire [12:0] proc_28_data_PIPO_blk;
    wire [12:0] proc_28_start_FIFO_blk;
    wire [12:0] proc_28_TLF_FIFO_blk;
    wire [12:0] proc_28_input_sync_blk;
    wire [12:0] proc_28_output_sync_blk;
    wire [12:0] proc_dep_vld_vec_28;
    reg [12:0] proc_dep_vld_vec_28_reg;
    wire [12:0] in_chan_dep_vld_vec_28;
    wire [428:0] in_chan_dep_data_vec_28;
    wire [12:0] token_in_vec_28;
    wire [12:0] out_chan_dep_vld_vec_28;
    wire [32:0] out_chan_dep_data_28;
    wire [12:0] token_out_vec_28;
    wire dl_detect_out_28;
    wire dep_chan_vld_0_28;
    wire [32:0] dep_chan_data_0_28;
    wire token_0_28;
    wire dep_chan_vld_1_28;
    wire [32:0] dep_chan_data_1_28;
    wire token_1_28;
    wire dep_chan_vld_3_28;
    wire [32:0] dep_chan_data_3_28;
    wire token_3_28;
    wire dep_chan_vld_4_28;
    wire [32:0] dep_chan_data_4_28;
    wire token_4_28;
    wire dep_chan_vld_7_28;
    wire [32:0] dep_chan_data_7_28;
    wire token_7_28;
    wire dep_chan_vld_10_28;
    wire [32:0] dep_chan_data_10_28;
    wire token_10_28;
    wire dep_chan_vld_11_28;
    wire [32:0] dep_chan_data_11_28;
    wire token_11_28;
    wire dep_chan_vld_12_28;
    wire [32:0] dep_chan_data_12_28;
    wire token_12_28;
    wire dep_chan_vld_13_28;
    wire [32:0] dep_chan_data_13_28;
    wire token_13_28;
    wire dep_chan_vld_17_28;
    wire [32:0] dep_chan_data_17_28;
    wire token_17_28;
    wire dep_chan_vld_24_28;
    wire [32:0] dep_chan_data_24_28;
    wire token_24_28;
    wire dep_chan_vld_27_28;
    wire [32:0] dep_chan_data_27_28;
    wire token_27_28;
    wire dep_chan_vld_29_28;
    wire [32:0] dep_chan_data_29_28;
    wire token_29_28;
    wire [2:0] proc_29_data_FIFO_blk;
    wire [2:0] proc_29_data_PIPO_blk;
    wire [2:0] proc_29_start_FIFO_blk;
    wire [2:0] proc_29_TLF_FIFO_blk;
    wire [2:0] proc_29_input_sync_blk;
    wire [2:0] proc_29_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_29;
    reg [2:0] proc_dep_vld_vec_29_reg;
    wire [2:0] in_chan_dep_vld_vec_29;
    wire [98:0] in_chan_dep_data_vec_29;
    wire [2:0] token_in_vec_29;
    wire [2:0] out_chan_dep_vld_vec_29;
    wire [32:0] out_chan_dep_data_29;
    wire [2:0] token_out_vec_29;
    wire dl_detect_out_29;
    wire dep_chan_vld_0_29;
    wire [32:0] dep_chan_data_0_29;
    wire token_0_29;
    wire dep_chan_vld_28_29;
    wire [32:0] dep_chan_data_28_29;
    wire token_28_29;
    wire dep_chan_vld_30_29;
    wire [32:0] dep_chan_data_30_29;
    wire token_30_29;
    wire [2:0] proc_30_data_FIFO_blk;
    wire [2:0] proc_30_data_PIPO_blk;
    wire [2:0] proc_30_start_FIFO_blk;
    wire [2:0] proc_30_TLF_FIFO_blk;
    wire [2:0] proc_30_input_sync_blk;
    wire [2:0] proc_30_output_sync_blk;
    wire [2:0] proc_dep_vld_vec_30;
    reg [2:0] proc_dep_vld_vec_30_reg;
    wire [2:0] in_chan_dep_vld_vec_30;
    wire [98:0] in_chan_dep_data_vec_30;
    wire [2:0] token_in_vec_30;
    wire [2:0] out_chan_dep_vld_vec_30;
    wire [32:0] out_chan_dep_data_30;
    wire [2:0] token_out_vec_30;
    wire dl_detect_out_30;
    wire dep_chan_vld_0_30;
    wire [32:0] dep_chan_data_0_30;
    wire token_0_30;
    wire dep_chan_vld_29_30;
    wire [32:0] dep_chan_data_29_30;
    wire token_29_30;
    wire dep_chan_vld_32_30;
    wire [32:0] dep_chan_data_32_30;
    wire token_32_30;
    wire [3:0] proc_31_data_FIFO_blk;
    wire [3:0] proc_31_data_PIPO_blk;
    wire [3:0] proc_31_start_FIFO_blk;
    wire [3:0] proc_31_TLF_FIFO_blk;
    wire [3:0] proc_31_input_sync_blk;
    wire [3:0] proc_31_output_sync_blk;
    wire [3:0] proc_dep_vld_vec_31;
    reg [3:0] proc_dep_vld_vec_31_reg;
    wire [3:0] in_chan_dep_vld_vec_31;
    wire [131:0] in_chan_dep_data_vec_31;
    wire [3:0] token_in_vec_31;
    wire [3:0] out_chan_dep_vld_vec_31;
    wire [32:0] out_chan_dep_data_31;
    wire [3:0] token_out_vec_31;
    wire dl_detect_out_31;
    wire dep_chan_vld_7_31;
    wire [32:0] dep_chan_data_7_31;
    wire token_7_31;
    wire dep_chan_vld_10_31;
    wire [32:0] dep_chan_data_10_31;
    wire token_10_31;
    wire dep_chan_vld_26_31;
    wire [32:0] dep_chan_data_26_31;
    wire token_26_31;
    wire dep_chan_vld_32_31;
    wire [32:0] dep_chan_data_32_31;
    wire token_32_31;
    wire [3:0] proc_32_data_FIFO_blk;
    wire [3:0] proc_32_data_PIPO_blk;
    wire [3:0] proc_32_start_FIFO_blk;
    wire [3:0] proc_32_TLF_FIFO_blk;
    wire [3:0] proc_32_input_sync_blk;
    wire [3:0] proc_32_output_sync_blk;
    wire [3:0] proc_dep_vld_vec_32;
    reg [3:0] proc_dep_vld_vec_32_reg;
    wire [3:0] in_chan_dep_vld_vec_32;
    wire [131:0] in_chan_dep_data_vec_32;
    wire [3:0] token_in_vec_32;
    wire [3:0] out_chan_dep_vld_vec_32;
    wire [32:0] out_chan_dep_data_32;
    wire [3:0] token_out_vec_32;
    wire dl_detect_out_32;
    wire dep_chan_vld_7_32;
    wire [32:0] dep_chan_data_7_32;
    wire token_7_32;
    wire dep_chan_vld_10_32;
    wire [32:0] dep_chan_data_10_32;
    wire token_10_32;
    wire dep_chan_vld_30_32;
    wire [32:0] dep_chan_data_30_32;
    wire token_30_32;
    wire dep_chan_vld_31_32;
    wire [32:0] dep_chan_data_31_32;
    wire token_31_32;
    wire [32:0] dl_in_vec;
    wire dl_detect_out;
    wire token_clear;
    reg [32:0] origin;

    reg ap_done_reg_0;// for module grp_top_pipeline_fu_456.top_stat_ae_i_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_0 <= 'b0;
        end
        else begin
            ap_done_reg_0 <= grp_top_pipeline_fu_456.top_stat_ae_i_U0.ap_done & ~grp_top_pipeline_fu_456.top_stat_ae_i_U0.ap_continue;
        end
    end

    reg ap_done_reg_1;// for module grp_top_pipeline_fu_456.top_stat_awb_i_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_1 <= 'b0;
        end
        else begin
            ap_done_reg_1 <= grp_top_pipeline_fu_456.top_stat_awb_i_U0.ap_done & ~grp_top_pipeline_fu_456.top_stat_awb_i_U0.ap_continue;
        end
    end

    reg ap_done_reg_2;// for module grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_2 <= 'b0;
        end
        else begin
            ap_done_reg_2 <= grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_U0.ap_done & ~grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_U0.ap_continue;
        end
    end

    reg ap_done_reg_3;// for module grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_6_U0
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            ap_done_reg_3 <= 'b0;
        end
        else begin
            ap_done_reg_3 <= grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_6_U0.ap_done & ~grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_6_U0.ap_continue;
        end
    end

reg [15:0] trans_in_cnt_0;// for process grp_top_pipeline_fu_456.entry_proc_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_0 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.entry_proc_U0.start_write == 1'b1) begin
        trans_in_cnt_0 <= trans_in_cnt_0 + 16'h1;
    end
    else begin
        trans_in_cnt_0 <= trans_in_cnt_0;
    end
end

reg [15:0] trans_out_cnt_0;// for process grp_top_pipeline_fu_456.entry_proc_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_0 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.entry_proc_U0.ap_done == 1'b1 && grp_top_pipeline_fu_456.entry_proc_U0.ap_continue == 1'b1) begin
        trans_out_cnt_0 <= trans_out_cnt_0 + 16'h1;
    end
    else begin
        trans_out_cnt_0 <= trans_out_cnt_0;
    end
end

reg [15:0] trans_in_cnt_1;// for process grp_top_pipeline_fu_456.top_dgain_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_1 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.top_dgain_i_U0.start_write == 1'b1) begin
        trans_in_cnt_1 <= trans_in_cnt_1 + 16'h1;
    end
    else begin
        trans_in_cnt_1 <= trans_in_cnt_1;
    end
end

reg [15:0] trans_out_cnt_1;// for process grp_top_pipeline_fu_456.top_dgain_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_1 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.top_dgain_i_U0.ap_done == 1'b1 && grp_top_pipeline_fu_456.top_dgain_i_U0.ap_continue == 1'b1) begin
        trans_out_cnt_1 <= trans_out_cnt_1 + 16'h1;
    end
    else begin
        trans_out_cnt_1 <= trans_out_cnt_1;
    end
end

reg [15:0] trans_in_cnt_2;// for process grp_top_pipeline_fu_456.top_bnr_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_2 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.top_bnr_i_U0.start_write == 1'b1) begin
        trans_in_cnt_2 <= trans_in_cnt_2 + 16'h1;
    end
    else begin
        trans_in_cnt_2 <= trans_in_cnt_2;
    end
end

reg [15:0] trans_out_cnt_2;// for process grp_top_pipeline_fu_456.top_bnr_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_2 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.top_bnr_i_U0.ap_done == 1'b1 && grp_top_pipeline_fu_456.top_bnr_i_U0.ap_continue == 1'b1) begin
        trans_out_cnt_2 <= trans_out_cnt_2 + 16'h1;
    end
    else begin
        trans_out_cnt_2 <= trans_out_cnt_2;
    end
end

reg [15:0] trans_in_cnt_3;// for process grp_top_pipeline_fu_456.top_demosaic_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_3 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.top_demosaic_i_U0.start_write == 1'b1) begin
        trans_in_cnt_3 <= trans_in_cnt_3 + 16'h1;
    end
    else begin
        trans_in_cnt_3 <= trans_in_cnt_3;
    end
end

reg [15:0] trans_out_cnt_3;// for process grp_top_pipeline_fu_456.top_demosaic_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_3 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.top_demosaic_i_U0.ap_done == 1'b1 && grp_top_pipeline_fu_456.top_demosaic_i_U0.ap_continue == 1'b1) begin
        trans_out_cnt_3 <= trans_out_cnt_3 + 16'h1;
    end
    else begin
        trans_out_cnt_3 <= trans_out_cnt_3;
    end
end

reg [15:0] trans_in_cnt_4;// for process grp_top_pipeline_fu_456.top_gamma_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_4 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.top_gamma_i_U0.start_write == 1'b1) begin
        trans_in_cnt_4 <= trans_in_cnt_4 + 16'h1;
    end
    else begin
        trans_in_cnt_4 <= trans_in_cnt_4;
    end
end

reg [15:0] trans_out_cnt_4;// for process grp_top_pipeline_fu_456.top_gamma_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_4 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.top_gamma_i_U0.ap_done == 1'b1 && grp_top_pipeline_fu_456.top_gamma_i_U0.ap_continue == 1'b1) begin
        trans_out_cnt_4 <= trans_out_cnt_4 + 16'h1;
    end
    else begin
        trans_out_cnt_4 <= trans_out_cnt_4;
    end
end

reg [15:0] trans_in_cnt_5;// for process grp_top_pipeline_fu_456.top_csc_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_5 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.top_csc_i_U0.start_write == 1'b1) begin
        trans_in_cnt_5 <= trans_in_cnt_5 + 16'h1;
    end
    else begin
        trans_in_cnt_5 <= trans_in_cnt_5;
    end
end

reg [15:0] trans_out_cnt_5;// for process grp_top_pipeline_fu_456.top_csc_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_5 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.top_csc_i_U0.ap_done == 1'b1 && grp_top_pipeline_fu_456.top_csc_i_U0.ap_continue == 1'b1) begin
        trans_out_cnt_5 <= trans_out_cnt_5 + 16'h1;
    end
    else begin
        trans_out_cnt_5 <= trans_out_cnt_5;
    end
end

reg [15:0] trans_in_cnt_6;// for process grp_top_pipeline_fu_456.top_ynr_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_6 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.top_ynr_i_U0.start_write == 1'b1) begin
        trans_in_cnt_6 <= trans_in_cnt_6 + 16'h1;
    end
    else begin
        trans_in_cnt_6 <= trans_in_cnt_6;
    end
end

reg [15:0] trans_out_cnt_6;// for process grp_top_pipeline_fu_456.top_ynr_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_6 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.top_ynr_i_U0.ap_done == 1'b1 && grp_top_pipeline_fu_456.top_ynr_i_U0.ap_continue == 1'b1) begin
        trans_out_cnt_6 <= trans_out_cnt_6 + 16'h1;
    end
    else begin
        trans_out_cnt_6 <= trans_out_cnt_6;
    end
end

reg [15:0] trans_in_cnt_7;// for process grp_top_pipeline_fu_456.top_ee_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_7 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.top_ee_i_U0.start_write == 1'b1) begin
        trans_in_cnt_7 <= trans_in_cnt_7 + 16'h1;
    end
    else begin
        trans_in_cnt_7 <= trans_in_cnt_7;
    end
end

reg [15:0] trans_out_cnt_7;// for process grp_top_pipeline_fu_456.top_ee_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_7 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.top_ee_i_U0.ap_done == 1'b1 && grp_top_pipeline_fu_456.top_ee_i_U0.ap_continue == 1'b1) begin
        trans_out_cnt_7 <= trans_out_cnt_7 + 16'h1;
    end
    else begin
        trans_out_cnt_7 <= trans_out_cnt_7;
    end
end

reg [15:0] trans_in_cnt_8;// for process grp_top_pipeline_fu_456.top_yuv444to422_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_8 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.top_yuv444to422_i_U0.start_write == 1'b1) begin
        trans_in_cnt_8 <= trans_in_cnt_8 + 16'h1;
    end
    else begin
        trans_in_cnt_8 <= trans_in_cnt_8;
    end
end

reg [15:0] trans_out_cnt_8;// for process grp_top_pipeline_fu_456.top_yuv444to422_i_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_8 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.top_yuv444to422_i_U0.ap_done == 1'b1 && grp_top_pipeline_fu_456.top_yuv444to422_i_U0.ap_continue == 1'b1) begin
        trans_out_cnt_8 <= trans_out_cnt_8 + 16'h1;
    end
    else begin
        trans_out_cnt_8 <= trans_out_cnt_8;
    end
end

reg [15:0] trans_in_cnt_9;// for process grp_top_pipeline_fu_456.top_yuv444to422_i_5_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_in_cnt_9 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.top_yuv444to422_i_5_U0.start_write == 1'b1) begin
        trans_in_cnt_9 <= trans_in_cnt_9 + 16'h1;
    end
    else begin
        trans_in_cnt_9 <= trans_in_cnt_9;
    end
end

reg [15:0] trans_out_cnt_9;// for process grp_top_pipeline_fu_456.top_yuv444to422_i_5_U0
always @(negedge dl_reset or posedge dl_clock) begin
    if (~dl_reset) begin
         trans_out_cnt_9 <= 16'h0;
    end
    else if (grp_top_pipeline_fu_456.top_yuv444to422_i_5_U0.ap_done == 1'b1 && grp_top_pipeline_fu_456.top_yuv444to422_i_5_U0.ap_continue == 1'b1) begin
        trans_out_cnt_9 <= trans_out_cnt_9 + 16'h1;
    end
    else begin
        trans_out_cnt_9 <= trans_out_cnt_9;
    end
end

    // Process: grp_top_pipeline_fu_456.entry_proc_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 0, 22, 22) cisp_lite_hls_deadlock_detect_unit_0 (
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

    assign proc_0_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.entry_proc_U0.bayer_c73_blk_n) | (~grp_top_pipeline_fu_456.entry_proc_U0.enable_c107_blk_n) | (~grp_top_pipeline_fu_456.entry_proc_U0.dpc_threshold_c_blk_n);
    assign proc_0_data_PIPO_blk[0] = 1'b0;
    assign proc_0_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_dpc_i_U0_U.if_full_n & grp_top_pipeline_fu_456.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_456.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_456.start_for_top_dpc_i_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[0] = 1'b0;
    assign proc_0_input_sync_blk[0] = 1'b0;
    assign proc_0_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_0[0] = dl_detect_out ? proc_dep_vld_vec_0_reg[0] : (proc_0_data_FIFO_blk[0] | proc_0_data_PIPO_blk[0] | proc_0_start_FIFO_blk[0] | proc_0_TLF_FIFO_blk[0] | proc_0_input_sync_blk[0] | proc_0_output_sync_blk[0]);
    assign proc_0_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.entry_proc_U0.dgain_gain_c_blk_n);
    assign proc_0_data_PIPO_blk[1] = 1'b0;
    assign proc_0_start_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_dgain_i_U0_U.if_full_n & grp_top_pipeline_fu_456.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_456.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_456.start_for_top_dgain_i_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[1] = 1'b0;
    assign proc_0_input_sync_blk[1] = 1'b0;
    assign proc_0_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_0[1] = dl_detect_out ? proc_dep_vld_vec_0_reg[1] : (proc_0_data_FIFO_blk[1] | proc_0_data_PIPO_blk[1] | proc_0_start_FIFO_blk[1] | proc_0_TLF_FIFO_blk[1] | proc_0_input_sync_blk[1] | proc_0_output_sync_blk[1]);
    assign proc_0_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.entry_proc_U0.ynr_cnr_level_c_blk_n);
    assign proc_0_data_PIPO_blk[2] = 1'b0;
    assign proc_0_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_cnr_i_1_U0_U.if_full_n & grp_top_pipeline_fu_456.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_456.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_456.start_for_top_cnr_i_1_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[2] = 1'b0;
    assign proc_0_input_sync_blk[2] = 1'b0;
    assign proc_0_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_0[2] = dl_detect_out ? proc_dep_vld_vec_0_reg[2] : (proc_0_data_FIFO_blk[2] | proc_0_data_PIPO_blk[2] | proc_0_start_FIFO_blk[2] | proc_0_TLF_FIFO_blk[2] | proc_0_input_sync_blk[2] | proc_0_output_sync_blk[2]);
    assign proc_0_data_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_456.entry_proc_U0.ynr_cnr_level_c108_blk_n);
    assign proc_0_data_PIPO_blk[3] = 1'b0;
    assign proc_0_start_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_cnr_i_U0_U.if_full_n & grp_top_pipeline_fu_456.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_456.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_456.start_for_top_cnr_i_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[3] = 1'b0;
    assign proc_0_input_sync_blk[3] = 1'b0;
    assign proc_0_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_0[3] = dl_detect_out ? proc_dep_vld_vec_0_reg[3] : (proc_0_data_FIFO_blk[3] | proc_0_data_PIPO_blk[3] | proc_0_start_FIFO_blk[3] | proc_0_TLF_FIFO_blk[3] | proc_0_input_sync_blk[3] | proc_0_output_sync_blk[3]);
    assign proc_0_data_FIFO_blk[4] = 1'b0 | (~grp_top_pipeline_fu_456.entry_proc_U0.ee_strength_c_blk_n);
    assign proc_0_data_PIPO_blk[4] = 1'b0;
    assign proc_0_start_FIFO_blk[4] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_ee_i_U0_U.if_full_n & grp_top_pipeline_fu_456.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_456.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_456.start_for_top_ee_i_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[4] = 1'b0;
    assign proc_0_input_sync_blk[4] = 1'b0;
    assign proc_0_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_0[4] = dl_detect_out ? proc_dep_vld_vec_0_reg[4] : (proc_0_data_FIFO_blk[4] | proc_0_data_PIPO_blk[4] | proc_0_start_FIFO_blk[4] | proc_0_TLF_FIFO_blk[4] | proc_0_input_sync_blk[4] | proc_0_output_sync_blk[4]);
    assign proc_0_data_FIFO_blk[5] = 1'b0 | (~grp_top_pipeline_fu_456.entry_proc_U0.vip_enable_c110_blk_n);
    assign proc_0_data_PIPO_blk[5] = 1'b0;
    assign proc_0_start_FIFO_blk[5] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_yuv2rgb_i_U0_U.if_full_n & grp_top_pipeline_fu_456.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_456.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_456.start_for_top_yuv2rgb_i_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[5] = 1'b0;
    assign proc_0_input_sync_blk[5] = 1'b0;
    assign proc_0_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_0[5] = dl_detect_out ? proc_dep_vld_vec_0_reg[5] : (proc_0_data_FIFO_blk[5] | proc_0_data_PIPO_blk[5] | proc_0_start_FIFO_blk[5] | proc_0_TLF_FIFO_blk[5] | proc_0_input_sync_blk[5] | proc_0_output_sync_blk[5]);
    assign proc_0_data_FIFO_blk[6] = 1'b0 | (~grp_top_pipeline_fu_456.entry_proc_U0.crop_width_c_blk_n) | (~grp_top_pipeline_fu_456.entry_proc_U0.crop_height_c_blk_n) | (~grp_top_pipeline_fu_456.entry_proc_U0.dscale_h_c_blk_n) | (~grp_top_pipeline_fu_456.entry_proc_U0.dscale_v_c_blk_n);
    assign proc_0_data_PIPO_blk[6] = 1'b0;
    assign proc_0_start_FIFO_blk[6] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_dscale_i_U0_U.if_full_n & grp_top_pipeline_fu_456.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_456.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_456.start_for_top_dscale_i_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[6] = 1'b0;
    assign proc_0_input_sync_blk[6] = 1'b0;
    assign proc_0_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_0[6] = dl_detect_out ? proc_dep_vld_vec_0_reg[6] : (proc_0_data_FIFO_blk[6] | proc_0_data_PIPO_blk[6] | proc_0_start_FIFO_blk[6] | proc_0_TLF_FIFO_blk[6] | proc_0_input_sync_blk[6] | proc_0_output_sync_blk[6]);
    assign proc_0_data_FIFO_blk[7] = 1'b0 | (~grp_top_pipeline_fu_456.entry_proc_U0.dscale_width_c111_blk_n) | (~grp_top_pipeline_fu_456.entry_proc_U0.dscale_height_c112_blk_n) | (~grp_top_pipeline_fu_456.entry_proc_U0.yuv444to422_mode_c_blk_n);
    assign proc_0_data_PIPO_blk[7] = 1'b0;
    assign proc_0_start_FIFO_blk[7] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_yuv444to422_i_U0_U.if_full_n & grp_top_pipeline_fu_456.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_456.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_456.start_for_top_yuv444to422_i_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[7] = 1'b0;
    assign proc_0_input_sync_blk[7] = 1'b0;
    assign proc_0_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_0[7] = dl_detect_out ? proc_dep_vld_vec_0_reg[7] : (proc_0_data_FIFO_blk[7] | proc_0_data_PIPO_blk[7] | proc_0_start_FIFO_blk[7] | proc_0_TLF_FIFO_blk[7] | proc_0_input_sync_blk[7] | proc_0_output_sync_blk[7]);
    assign proc_0_data_FIFO_blk[8] = 1'b0 | (~grp_top_pipeline_fu_456.entry_proc_U0.vip_enable_1_c114_blk_n);
    assign proc_0_data_PIPO_blk[8] = 1'b0;
    assign proc_0_start_FIFO_blk[8] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_yuv2rgb_i_2_U0_U.if_full_n & grp_top_pipeline_fu_456.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_456.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_456.start_for_top_yuv2rgb_i_2_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[8] = 1'b0;
    assign proc_0_input_sync_blk[8] = 1'b0;
    assign proc_0_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_0[8] = dl_detect_out ? proc_dep_vld_vec_0_reg[8] : (proc_0_data_FIFO_blk[8] | proc_0_data_PIPO_blk[8] | proc_0_start_FIFO_blk[8] | proc_0_TLF_FIFO_blk[8] | proc_0_input_sync_blk[8] | proc_0_output_sync_blk[8]);
    assign proc_0_data_FIFO_blk[9] = 1'b0 | (~grp_top_pipeline_fu_456.entry_proc_U0.crop_width_1_c_blk_n) | (~grp_top_pipeline_fu_456.entry_proc_U0.crop_height_1_c_blk_n) | (~grp_top_pipeline_fu_456.entry_proc_U0.dscale_h_1_c_blk_n) | (~grp_top_pipeline_fu_456.entry_proc_U0.dscale_v_1_c_blk_n);
    assign proc_0_data_PIPO_blk[9] = 1'b0;
    assign proc_0_start_FIFO_blk[9] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_dscale_i_4_U0_U.if_full_n & grp_top_pipeline_fu_456.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_456.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_456.start_for_top_dscale_i_4_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[9] = 1'b0;
    assign proc_0_input_sync_blk[9] = 1'b0;
    assign proc_0_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_0[9] = dl_detect_out ? proc_dep_vld_vec_0_reg[9] : (proc_0_data_FIFO_blk[9] | proc_0_data_PIPO_blk[9] | proc_0_start_FIFO_blk[9] | proc_0_TLF_FIFO_blk[9] | proc_0_input_sync_blk[9] | proc_0_output_sync_blk[9]);
    assign proc_0_data_FIFO_blk[10] = 1'b0 | (~grp_top_pipeline_fu_456.entry_proc_U0.dscale_width_1_c115_blk_n) | (~grp_top_pipeline_fu_456.entry_proc_U0.dscale_height_1_c116_blk_n) | (~grp_top_pipeline_fu_456.entry_proc_U0.yuv444to422_mode_1_c_blk_n);
    assign proc_0_data_PIPO_blk[10] = 1'b0;
    assign proc_0_start_FIFO_blk[10] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_yuv444to422_i_5_U0_U.if_full_n & grp_top_pipeline_fu_456.entry_proc_U0.ap_start & ~grp_top_pipeline_fu_456.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~grp_top_pipeline_fu_456.start_for_top_yuv444to422_i_5_U0_U.if_read);
    assign proc_0_TLF_FIFO_blk[10] = 1'b0;
    assign proc_0_input_sync_blk[10] = 1'b0;
    assign proc_0_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_0[10] = dl_detect_out ? proc_dep_vld_vec_0_reg[10] : (proc_0_data_FIFO_blk[10] | proc_0_data_PIPO_blk[10] | proc_0_start_FIFO_blk[10] | proc_0_TLF_FIFO_blk[10] | proc_0_input_sync_blk[10] | proc_0_output_sync_blk[10]);
    assign proc_0_data_FIFO_blk[11] = 1'b0;
    assign proc_0_data_PIPO_blk[11] = 1'b0;
    assign proc_0_start_FIFO_blk[11] = 1'b0;
    assign proc_0_TLF_FIFO_blk[11] = 1'b0;
    assign proc_0_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_456.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_0_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_0[11] = dl_detect_out ? proc_dep_vld_vec_0_reg[11] : (proc_0_data_FIFO_blk[11] | proc_0_data_PIPO_blk[11] | proc_0_start_FIFO_blk[11] | proc_0_TLF_FIFO_blk[11] | proc_0_input_sync_blk[11] | proc_0_output_sync_blk[11]);
    assign proc_0_data_FIFO_blk[12] = 1'b0;
    assign proc_0_data_PIPO_blk[12] = 1'b0;
    assign proc_0_start_FIFO_blk[12] = 1'b0;
    assign proc_0_TLF_FIFO_blk[12] = 1'b0;
    assign proc_0_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_456.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_0_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_0[12] = dl_detect_out ? proc_dep_vld_vec_0_reg[12] : (proc_0_data_FIFO_blk[12] | proc_0_data_PIPO_blk[12] | proc_0_start_FIFO_blk[12] | proc_0_TLF_FIFO_blk[12] | proc_0_input_sync_blk[12] | proc_0_output_sync_blk[12]);
    assign proc_0_data_FIFO_blk[13] = 1'b0;
    assign proc_0_data_PIPO_blk[13] = 1'b0;
    assign proc_0_start_FIFO_blk[13] = 1'b0;
    assign proc_0_TLF_FIFO_blk[13] = 1'b0;
    assign proc_0_input_sync_blk[13] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_456.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_0_output_sync_blk[13] = 1'b0;
    assign proc_dep_vld_vec_0[13] = dl_detect_out ? proc_dep_vld_vec_0_reg[13] : (proc_0_data_FIFO_blk[13] | proc_0_data_PIPO_blk[13] | proc_0_start_FIFO_blk[13] | proc_0_TLF_FIFO_blk[13] | proc_0_input_sync_blk[13] | proc_0_output_sync_blk[13]);
    assign proc_0_data_FIFO_blk[14] = 1'b0;
    assign proc_0_data_PIPO_blk[14] = 1'b0;
    assign proc_0_start_FIFO_blk[14] = 1'b0;
    assign proc_0_TLF_FIFO_blk[14] = 1'b0;
    assign proc_0_input_sync_blk[14] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_456.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_0_output_sync_blk[14] = 1'b0;
    assign proc_dep_vld_vec_0[14] = dl_detect_out ? proc_dep_vld_vec_0_reg[14] : (proc_0_data_FIFO_blk[14] | proc_0_data_PIPO_blk[14] | proc_0_start_FIFO_blk[14] | proc_0_TLF_FIFO_blk[14] | proc_0_input_sync_blk[14] | proc_0_output_sync_blk[14]);
    assign proc_0_data_FIFO_blk[15] = 1'b0;
    assign proc_0_data_PIPO_blk[15] = 1'b0;
    assign proc_0_start_FIFO_blk[15] = 1'b0;
    assign proc_0_TLF_FIFO_blk[15] = 1'b0;
    assign proc_0_input_sync_blk[15] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_456.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_0_output_sync_blk[15] = 1'b0;
    assign proc_dep_vld_vec_0[15] = dl_detect_out ? proc_dep_vld_vec_0_reg[15] : (proc_0_data_FIFO_blk[15] | proc_0_data_PIPO_blk[15] | proc_0_start_FIFO_blk[15] | proc_0_TLF_FIFO_blk[15] | proc_0_input_sync_blk[15] | proc_0_output_sync_blk[15]);
    assign proc_0_data_FIFO_blk[16] = 1'b0;
    assign proc_0_data_PIPO_blk[16] = 1'b0;
    assign proc_0_start_FIFO_blk[16] = 1'b0;
    assign proc_0_TLF_FIFO_blk[16] = 1'b0;
    assign proc_0_input_sync_blk[16] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_456.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_0_output_sync_blk[16] = 1'b0;
    assign proc_dep_vld_vec_0[16] = dl_detect_out ? proc_dep_vld_vec_0_reg[16] : (proc_0_data_FIFO_blk[16] | proc_0_data_PIPO_blk[16] | proc_0_start_FIFO_blk[16] | proc_0_TLF_FIFO_blk[16] | proc_0_input_sync_blk[16] | proc_0_output_sync_blk[16]);
    assign proc_0_data_FIFO_blk[17] = 1'b0;
    assign proc_0_data_PIPO_blk[17] = 1'b0;
    assign proc_0_start_FIFO_blk[17] = 1'b0;
    assign proc_0_TLF_FIFO_blk[17] = 1'b0;
    assign proc_0_input_sync_blk[17] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_456.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_0_output_sync_blk[17] = 1'b0;
    assign proc_dep_vld_vec_0[17] = dl_detect_out ? proc_dep_vld_vec_0_reg[17] : (proc_0_data_FIFO_blk[17] | proc_0_data_PIPO_blk[17] | proc_0_start_FIFO_blk[17] | proc_0_TLF_FIFO_blk[17] | proc_0_input_sync_blk[17] | proc_0_output_sync_blk[17]);
    assign proc_0_data_FIFO_blk[18] = 1'b0;
    assign proc_0_data_PIPO_blk[18] = 1'b0;
    assign proc_0_start_FIFO_blk[18] = 1'b0;
    assign proc_0_TLF_FIFO_blk[18] = 1'b0;
    assign proc_0_input_sync_blk[18] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_456.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_0_output_sync_blk[18] = 1'b0;
    assign proc_dep_vld_vec_0[18] = dl_detect_out ? proc_dep_vld_vec_0_reg[18] : (proc_0_data_FIFO_blk[18] | proc_0_data_PIPO_blk[18] | proc_0_start_FIFO_blk[18] | proc_0_TLF_FIFO_blk[18] | proc_0_input_sync_blk[18] | proc_0_output_sync_blk[18]);
    assign proc_0_data_FIFO_blk[19] = 1'b0;
    assign proc_0_data_PIPO_blk[19] = 1'b0;
    assign proc_0_start_FIFO_blk[19] = 1'b0;
    assign proc_0_TLF_FIFO_blk[19] = 1'b0;
    assign proc_0_input_sync_blk[19] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_456.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_0_output_sync_blk[19] = 1'b0;
    assign proc_dep_vld_vec_0[19] = dl_detect_out ? proc_dep_vld_vec_0_reg[19] : (proc_0_data_FIFO_blk[19] | proc_0_data_PIPO_blk[19] | proc_0_start_FIFO_blk[19] | proc_0_TLF_FIFO_blk[19] | proc_0_input_sync_blk[19] | proc_0_output_sync_blk[19]);
    assign proc_0_data_FIFO_blk[20] = 1'b0;
    assign proc_0_data_PIPO_blk[20] = 1'b0;
    assign proc_0_start_FIFO_blk[20] = 1'b0;
    assign proc_0_TLF_FIFO_blk[20] = 1'b0;
    assign proc_0_input_sync_blk[20] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_456.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_0_output_sync_blk[20] = 1'b0;
    assign proc_dep_vld_vec_0[20] = dl_detect_out ? proc_dep_vld_vec_0_reg[20] : (proc_0_data_FIFO_blk[20] | proc_0_data_PIPO_blk[20] | proc_0_start_FIFO_blk[20] | proc_0_TLF_FIFO_blk[20] | proc_0_input_sync_blk[20] | proc_0_output_sync_blk[20]);
    assign proc_0_data_FIFO_blk[21] = 1'b0;
    assign proc_0_data_PIPO_blk[21] = 1'b0;
    assign proc_0_start_FIFO_blk[21] = 1'b0;
    assign proc_0_TLF_FIFO_blk[21] = 1'b0;
    assign proc_0_input_sync_blk[21] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready & grp_top_pipeline_fu_456.entry_proc_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_0_output_sync_blk[21] = 1'b0;
    assign proc_dep_vld_vec_0[21] = dl_detect_out ? proc_dep_vld_vec_0_reg[21] : (proc_0_data_FIFO_blk[21] | proc_0_data_PIPO_blk[21] | proc_0_start_FIFO_blk[21] | proc_0_TLF_FIFO_blk[21] | proc_0_input_sync_blk[21] | proc_0_output_sync_blk[21]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_0_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_0_reg <= proc_dep_vld_vec_0;
        end
    end
    assign in_chan_dep_vld_vec_0[0] = dep_chan_vld_1_0;
    assign in_chan_dep_data_vec_0[32 : 0] = dep_chan_data_1_0;
    assign token_in_vec_0[0] = token_1_0;
    assign in_chan_dep_vld_vec_0[1] = dep_chan_vld_2_0;
    assign in_chan_dep_data_vec_0[65 : 33] = dep_chan_data_2_0;
    assign token_in_vec_0[1] = token_2_0;
    assign in_chan_dep_vld_vec_0[2] = dep_chan_vld_3_0;
    assign in_chan_dep_data_vec_0[98 : 66] = dep_chan_data_3_0;
    assign token_in_vec_0[2] = token_3_0;
    assign in_chan_dep_vld_vec_0[3] = dep_chan_vld_4_0;
    assign in_chan_dep_data_vec_0[131 : 99] = dep_chan_data_4_0;
    assign token_in_vec_0[3] = token_4_0;
    assign in_chan_dep_vld_vec_0[4] = dep_chan_vld_5_0;
    assign in_chan_dep_data_vec_0[164 : 132] = dep_chan_data_5_0;
    assign token_in_vec_0[4] = token_5_0;
    assign in_chan_dep_vld_vec_0[5] = dep_chan_vld_7_0;
    assign in_chan_dep_data_vec_0[197 : 165] = dep_chan_data_7_0;
    assign token_in_vec_0[5] = token_7_0;
    assign in_chan_dep_vld_vec_0[6] = dep_chan_vld_10_0;
    assign in_chan_dep_data_vec_0[230 : 198] = dep_chan_data_10_0;
    assign token_in_vec_0[6] = token_10_0;
    assign in_chan_dep_vld_vec_0[7] = dep_chan_vld_11_0;
    assign in_chan_dep_data_vec_0[263 : 231] = dep_chan_data_11_0;
    assign token_in_vec_0[7] = token_11_0;
    assign in_chan_dep_vld_vec_0[8] = dep_chan_vld_12_0;
    assign in_chan_dep_data_vec_0[296 : 264] = dep_chan_data_12_0;
    assign token_in_vec_0[8] = token_12_0;
    assign in_chan_dep_vld_vec_0[9] = dep_chan_vld_13_0;
    assign in_chan_dep_data_vec_0[329 : 297] = dep_chan_data_13_0;
    assign token_in_vec_0[9] = token_13_0;
    assign in_chan_dep_vld_vec_0[10] = dep_chan_vld_17_0;
    assign in_chan_dep_data_vec_0[362 : 330] = dep_chan_data_17_0;
    assign token_in_vec_0[10] = token_17_0;
    assign in_chan_dep_vld_vec_0[11] = dep_chan_vld_18_0;
    assign in_chan_dep_data_vec_0[395 : 363] = dep_chan_data_18_0;
    assign token_in_vec_0[11] = token_18_0;
    assign in_chan_dep_vld_vec_0[12] = dep_chan_vld_19_0;
    assign in_chan_dep_data_vec_0[428 : 396] = dep_chan_data_19_0;
    assign token_in_vec_0[12] = token_19_0;
    assign in_chan_dep_vld_vec_0[13] = dep_chan_vld_21_0;
    assign in_chan_dep_data_vec_0[461 : 429] = dep_chan_data_21_0;
    assign token_in_vec_0[13] = token_21_0;
    assign in_chan_dep_vld_vec_0[14] = dep_chan_vld_23_0;
    assign in_chan_dep_data_vec_0[494 : 462] = dep_chan_data_23_0;
    assign token_in_vec_0[14] = token_23_0;
    assign in_chan_dep_vld_vec_0[15] = dep_chan_vld_24_0;
    assign in_chan_dep_data_vec_0[527 : 495] = dep_chan_data_24_0;
    assign token_in_vec_0[15] = token_24_0;
    assign in_chan_dep_vld_vec_0[16] = dep_chan_vld_25_0;
    assign in_chan_dep_data_vec_0[560 : 528] = dep_chan_data_25_0;
    assign token_in_vec_0[16] = token_25_0;
    assign in_chan_dep_vld_vec_0[17] = dep_chan_vld_26_0;
    assign in_chan_dep_data_vec_0[593 : 561] = dep_chan_data_26_0;
    assign token_in_vec_0[17] = token_26_0;
    assign in_chan_dep_vld_vec_0[18] = dep_chan_vld_27_0;
    assign in_chan_dep_data_vec_0[626 : 594] = dep_chan_data_27_0;
    assign token_in_vec_0[18] = token_27_0;
    assign in_chan_dep_vld_vec_0[19] = dep_chan_vld_28_0;
    assign in_chan_dep_data_vec_0[659 : 627] = dep_chan_data_28_0;
    assign token_in_vec_0[19] = token_28_0;
    assign in_chan_dep_vld_vec_0[20] = dep_chan_vld_29_0;
    assign in_chan_dep_data_vec_0[692 : 660] = dep_chan_data_29_0;
    assign token_in_vec_0[20] = token_29_0;
    assign in_chan_dep_vld_vec_0[21] = dep_chan_vld_30_0;
    assign in_chan_dep_data_vec_0[725 : 693] = dep_chan_data_30_0;
    assign token_in_vec_0[21] = token_30_0;
    assign dep_chan_vld_0_2 = out_chan_dep_vld_vec_0[0];
    assign dep_chan_data_0_2 = out_chan_dep_data_0;
    assign token_0_2 = token_out_vec_0[0];
    assign dep_chan_vld_0_5 = out_chan_dep_vld_vec_0[1];
    assign dep_chan_data_0_5 = out_chan_dep_data_0;
    assign token_0_5 = token_out_vec_0[1];
    assign dep_chan_vld_0_19 = out_chan_dep_vld_vec_0[2];
    assign dep_chan_data_0_19 = out_chan_dep_data_0;
    assign token_0_19 = token_out_vec_0[2];
    assign dep_chan_vld_0_18 = out_chan_dep_vld_vec_0[3];
    assign dep_chan_data_0_18 = out_chan_dep_data_0;
    assign token_0_18 = token_out_vec_0[3];
    assign dep_chan_vld_0_21 = out_chan_dep_vld_vec_0[4];
    assign dep_chan_data_0_21 = out_chan_dep_data_0;
    assign token_0_21 = token_out_vec_0[4];
    assign dep_chan_vld_0_23 = out_chan_dep_vld_vec_0[5];
    assign dep_chan_data_0_23 = out_chan_dep_data_0;
    assign token_0_23 = token_out_vec_0[5];
    assign dep_chan_vld_0_25 = out_chan_dep_vld_vec_0[6];
    assign dep_chan_data_0_25 = out_chan_dep_data_0;
    assign token_0_25 = token_out_vec_0[6];
    assign dep_chan_vld_0_26 = out_chan_dep_vld_vec_0[7];
    assign dep_chan_data_0_26 = out_chan_dep_data_0;
    assign token_0_26 = token_out_vec_0[7];
    assign dep_chan_vld_0_27 = out_chan_dep_vld_vec_0[8];
    assign dep_chan_data_0_27 = out_chan_dep_data_0;
    assign token_0_27 = token_out_vec_0[8];
    assign dep_chan_vld_0_29 = out_chan_dep_vld_vec_0[9];
    assign dep_chan_data_0_29 = out_chan_dep_data_0;
    assign token_0_29 = token_out_vec_0[9];
    assign dep_chan_vld_0_30 = out_chan_dep_vld_vec_0[10];
    assign dep_chan_data_0_30 = out_chan_dep_data_0;
    assign token_0_30 = token_out_vec_0[10];
    assign dep_chan_vld_0_1 = out_chan_dep_vld_vec_0[11];
    assign dep_chan_data_0_1 = out_chan_dep_data_0;
    assign token_0_1 = token_out_vec_0[11];
    assign dep_chan_vld_0_3 = out_chan_dep_vld_vec_0[12];
    assign dep_chan_data_0_3 = out_chan_dep_data_0;
    assign token_0_3 = token_out_vec_0[12];
    assign dep_chan_vld_0_4 = out_chan_dep_vld_vec_0[13];
    assign dep_chan_data_0_4 = out_chan_dep_data_0;
    assign token_0_4 = token_out_vec_0[13];
    assign dep_chan_vld_0_7 = out_chan_dep_vld_vec_0[14];
    assign dep_chan_data_0_7 = out_chan_dep_data_0;
    assign token_0_7 = token_out_vec_0[14];
    assign dep_chan_vld_0_10 = out_chan_dep_vld_vec_0[15];
    assign dep_chan_data_0_10 = out_chan_dep_data_0;
    assign token_0_10 = token_out_vec_0[15];
    assign dep_chan_vld_0_11 = out_chan_dep_vld_vec_0[16];
    assign dep_chan_data_0_11 = out_chan_dep_data_0;
    assign token_0_11 = token_out_vec_0[16];
    assign dep_chan_vld_0_12 = out_chan_dep_vld_vec_0[17];
    assign dep_chan_data_0_12 = out_chan_dep_data_0;
    assign token_0_12 = token_out_vec_0[17];
    assign dep_chan_vld_0_13 = out_chan_dep_vld_vec_0[18];
    assign dep_chan_data_0_13 = out_chan_dep_data_0;
    assign token_0_13 = token_out_vec_0[18];
    assign dep_chan_vld_0_17 = out_chan_dep_vld_vec_0[19];
    assign dep_chan_data_0_17 = out_chan_dep_data_0;
    assign token_0_17 = token_out_vec_0[19];
    assign dep_chan_vld_0_24 = out_chan_dep_vld_vec_0[20];
    assign dep_chan_data_0_24 = out_chan_dep_data_0;
    assign token_0_24 = token_out_vec_0[20];
    assign dep_chan_vld_0_28 = out_chan_dep_vld_vec_0[21];
    assign dep_chan_data_0_28 = out_chan_dep_data_0;
    assign token_0_28 = token_out_vec_0[21];

    // Process: grp_top_pipeline_fu_456.top_axis_video_to_stream_12_1_4096_4096_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 1, 12, 12) cisp_lite_hls_deadlock_detect_unit_1 (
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

    assign proc_1_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_axis_video_to_stream_12_1_4096_4096_U0.grp_top_axis_video_to_stream_12_1_4096_4096_Pipeline_cols_loop_fu_112.strm_top_in28_blk_n) | (~grp_top_pipeline_fu_456.top_axis_video_to_stream_12_1_4096_4096_U0.width_c87_blk_n) | (~grp_top_pipeline_fu_456.top_axis_video_to_stream_12_1_4096_4096_U0.height_c101_blk_n);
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
    assign proc_1_input_sync_blk[1] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_456.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready);
    assign proc_1_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_1[1] = dl_detect_out ? proc_dep_vld_vec_1_reg[1] : (proc_1_data_FIFO_blk[1] | proc_1_data_PIPO_blk[1] | proc_1_start_FIFO_blk[1] | proc_1_TLF_FIFO_blk[1] | proc_1_input_sync_blk[1] | proc_1_output_sync_blk[1]);
    assign proc_1_data_FIFO_blk[2] = 1'b0;
    assign proc_1_data_PIPO_blk[2] = 1'b0;
    assign proc_1_start_FIFO_blk[2] = 1'b0;
    assign proc_1_TLF_FIFO_blk[2] = 1'b0;
    assign proc_1_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_456.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_1_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_1[2] = dl_detect_out ? proc_dep_vld_vec_1_reg[2] : (proc_1_data_FIFO_blk[2] | proc_1_data_PIPO_blk[2] | proc_1_start_FIFO_blk[2] | proc_1_TLF_FIFO_blk[2] | proc_1_input_sync_blk[2] | proc_1_output_sync_blk[2]);
    assign proc_1_data_FIFO_blk[3] = 1'b0;
    assign proc_1_data_PIPO_blk[3] = 1'b0;
    assign proc_1_start_FIFO_blk[3] = 1'b0;
    assign proc_1_TLF_FIFO_blk[3] = 1'b0;
    assign proc_1_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_456.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_1_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_1[3] = dl_detect_out ? proc_dep_vld_vec_1_reg[3] : (proc_1_data_FIFO_blk[3] | proc_1_data_PIPO_blk[3] | proc_1_start_FIFO_blk[3] | proc_1_TLF_FIFO_blk[3] | proc_1_input_sync_blk[3] | proc_1_output_sync_blk[3]);
    assign proc_1_data_FIFO_blk[4] = 1'b0;
    assign proc_1_data_PIPO_blk[4] = 1'b0;
    assign proc_1_start_FIFO_blk[4] = 1'b0;
    assign proc_1_TLF_FIFO_blk[4] = 1'b0;
    assign proc_1_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_456.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_1_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_1[4] = dl_detect_out ? proc_dep_vld_vec_1_reg[4] : (proc_1_data_FIFO_blk[4] | proc_1_data_PIPO_blk[4] | proc_1_start_FIFO_blk[4] | proc_1_TLF_FIFO_blk[4] | proc_1_input_sync_blk[4] | proc_1_output_sync_blk[4]);
    assign proc_1_data_FIFO_blk[5] = 1'b0;
    assign proc_1_data_PIPO_blk[5] = 1'b0;
    assign proc_1_start_FIFO_blk[5] = 1'b0;
    assign proc_1_TLF_FIFO_blk[5] = 1'b0;
    assign proc_1_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_456.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_1_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_1[5] = dl_detect_out ? proc_dep_vld_vec_1_reg[5] : (proc_1_data_FIFO_blk[5] | proc_1_data_PIPO_blk[5] | proc_1_start_FIFO_blk[5] | proc_1_TLF_FIFO_blk[5] | proc_1_input_sync_blk[5] | proc_1_output_sync_blk[5]);
    assign proc_1_data_FIFO_blk[6] = 1'b0;
    assign proc_1_data_PIPO_blk[6] = 1'b0;
    assign proc_1_start_FIFO_blk[6] = 1'b0;
    assign proc_1_TLF_FIFO_blk[6] = 1'b0;
    assign proc_1_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_456.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_1_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_1[6] = dl_detect_out ? proc_dep_vld_vec_1_reg[6] : (proc_1_data_FIFO_blk[6] | proc_1_data_PIPO_blk[6] | proc_1_start_FIFO_blk[6] | proc_1_TLF_FIFO_blk[6] | proc_1_input_sync_blk[6] | proc_1_output_sync_blk[6]);
    assign proc_1_data_FIFO_blk[7] = 1'b0;
    assign proc_1_data_PIPO_blk[7] = 1'b0;
    assign proc_1_start_FIFO_blk[7] = 1'b0;
    assign proc_1_TLF_FIFO_blk[7] = 1'b0;
    assign proc_1_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_456.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_1_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_1[7] = dl_detect_out ? proc_dep_vld_vec_1_reg[7] : (proc_1_data_FIFO_blk[7] | proc_1_data_PIPO_blk[7] | proc_1_start_FIFO_blk[7] | proc_1_TLF_FIFO_blk[7] | proc_1_input_sync_blk[7] | proc_1_output_sync_blk[7]);
    assign proc_1_data_FIFO_blk[8] = 1'b0;
    assign proc_1_data_PIPO_blk[8] = 1'b0;
    assign proc_1_start_FIFO_blk[8] = 1'b0;
    assign proc_1_TLF_FIFO_blk[8] = 1'b0;
    assign proc_1_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_456.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_1_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_1[8] = dl_detect_out ? proc_dep_vld_vec_1_reg[8] : (proc_1_data_FIFO_blk[8] | proc_1_data_PIPO_blk[8] | proc_1_start_FIFO_blk[8] | proc_1_TLF_FIFO_blk[8] | proc_1_input_sync_blk[8] | proc_1_output_sync_blk[8]);
    assign proc_1_data_FIFO_blk[9] = 1'b0;
    assign proc_1_data_PIPO_blk[9] = 1'b0;
    assign proc_1_start_FIFO_blk[9] = 1'b0;
    assign proc_1_TLF_FIFO_blk[9] = 1'b0;
    assign proc_1_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_456.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_1_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_1[9] = dl_detect_out ? proc_dep_vld_vec_1_reg[9] : (proc_1_data_FIFO_blk[9] | proc_1_data_PIPO_blk[9] | proc_1_start_FIFO_blk[9] | proc_1_TLF_FIFO_blk[9] | proc_1_input_sync_blk[9] | proc_1_output_sync_blk[9]);
    assign proc_1_data_FIFO_blk[10] = 1'b0;
    assign proc_1_data_PIPO_blk[10] = 1'b0;
    assign proc_1_start_FIFO_blk[10] = 1'b0;
    assign proc_1_TLF_FIFO_blk[10] = 1'b0;
    assign proc_1_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_456.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_1_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_1[10] = dl_detect_out ? proc_dep_vld_vec_1_reg[10] : (proc_1_data_FIFO_blk[10] | proc_1_data_PIPO_blk[10] | proc_1_start_FIFO_blk[10] | proc_1_TLF_FIFO_blk[10] | proc_1_input_sync_blk[10] | proc_1_output_sync_blk[10]);
    assign proc_1_data_FIFO_blk[11] = 1'b0;
    assign proc_1_data_PIPO_blk[11] = 1'b0;
    assign proc_1_start_FIFO_blk[11] = 1'b0;
    assign proc_1_TLF_FIFO_blk[11] = 1'b0;
    assign proc_1_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready & grp_top_pipeline_fu_456.top_axis_video_to_stream_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_1_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_1[11] = dl_detect_out ? proc_dep_vld_vec_1_reg[11] : (proc_1_data_FIFO_blk[11] | proc_1_data_PIPO_blk[11] | proc_1_start_FIFO_blk[11] | proc_1_TLF_FIFO_blk[11] | proc_1_input_sync_blk[11] | proc_1_output_sync_blk[11]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_1_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_1_reg <= proc_dep_vld_vec_1;
        end
    end
    assign in_chan_dep_vld_vec_1[0] = dep_chan_vld_0_1;
    assign in_chan_dep_data_vec_1[32 : 0] = dep_chan_data_0_1;
    assign token_in_vec_1[0] = token_0_1;
    assign in_chan_dep_vld_vec_1[1] = dep_chan_vld_2_1;
    assign in_chan_dep_data_vec_1[65 : 33] = dep_chan_data_2_1;
    assign token_in_vec_1[1] = token_2_1;
    assign in_chan_dep_vld_vec_1[2] = dep_chan_vld_3_1;
    assign in_chan_dep_data_vec_1[98 : 66] = dep_chan_data_3_1;
    assign token_in_vec_1[2] = token_3_1;
    assign in_chan_dep_vld_vec_1[3] = dep_chan_vld_4_1;
    assign in_chan_dep_data_vec_1[131 : 99] = dep_chan_data_4_1;
    assign token_in_vec_1[3] = token_4_1;
    assign in_chan_dep_vld_vec_1[4] = dep_chan_vld_7_1;
    assign in_chan_dep_data_vec_1[164 : 132] = dep_chan_data_7_1;
    assign token_in_vec_1[4] = token_7_1;
    assign in_chan_dep_vld_vec_1[5] = dep_chan_vld_10_1;
    assign in_chan_dep_data_vec_1[197 : 165] = dep_chan_data_10_1;
    assign token_in_vec_1[5] = token_10_1;
    assign in_chan_dep_vld_vec_1[6] = dep_chan_vld_11_1;
    assign in_chan_dep_data_vec_1[230 : 198] = dep_chan_data_11_1;
    assign token_in_vec_1[6] = token_11_1;
    assign in_chan_dep_vld_vec_1[7] = dep_chan_vld_12_1;
    assign in_chan_dep_data_vec_1[263 : 231] = dep_chan_data_12_1;
    assign token_in_vec_1[7] = token_12_1;
    assign in_chan_dep_vld_vec_1[8] = dep_chan_vld_13_1;
    assign in_chan_dep_data_vec_1[296 : 264] = dep_chan_data_13_1;
    assign token_in_vec_1[8] = token_13_1;
    assign in_chan_dep_vld_vec_1[9] = dep_chan_vld_17_1;
    assign in_chan_dep_data_vec_1[329 : 297] = dep_chan_data_17_1;
    assign token_in_vec_1[9] = token_17_1;
    assign in_chan_dep_vld_vec_1[10] = dep_chan_vld_24_1;
    assign in_chan_dep_data_vec_1[362 : 330] = dep_chan_data_24_1;
    assign token_in_vec_1[10] = token_24_1;
    assign in_chan_dep_vld_vec_1[11] = dep_chan_vld_28_1;
    assign in_chan_dep_data_vec_1[395 : 363] = dep_chan_data_28_1;
    assign token_in_vec_1[11] = token_28_1;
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
    assign dep_chan_vld_1_7 = out_chan_dep_vld_vec_1[4];
    assign dep_chan_data_1_7 = out_chan_dep_data_1;
    assign token_1_7 = token_out_vec_1[4];
    assign dep_chan_vld_1_10 = out_chan_dep_vld_vec_1[5];
    assign dep_chan_data_1_10 = out_chan_dep_data_1;
    assign token_1_10 = token_out_vec_1[5];
    assign dep_chan_vld_1_11 = out_chan_dep_vld_vec_1[6];
    assign dep_chan_data_1_11 = out_chan_dep_data_1;
    assign token_1_11 = token_out_vec_1[6];
    assign dep_chan_vld_1_12 = out_chan_dep_vld_vec_1[7];
    assign dep_chan_data_1_12 = out_chan_dep_data_1;
    assign token_1_12 = token_out_vec_1[7];
    assign dep_chan_vld_1_13 = out_chan_dep_vld_vec_1[8];
    assign dep_chan_data_1_13 = out_chan_dep_data_1;
    assign token_1_13 = token_out_vec_1[8];
    assign dep_chan_vld_1_17 = out_chan_dep_vld_vec_1[9];
    assign dep_chan_data_1_17 = out_chan_dep_data_1;
    assign token_1_17 = token_out_vec_1[9];
    assign dep_chan_vld_1_24 = out_chan_dep_vld_vec_1[10];
    assign dep_chan_data_1_24 = out_chan_dep_data_1;
    assign token_1_24 = token_out_vec_1[10];
    assign dep_chan_vld_1_28 = out_chan_dep_vld_vec_1[11];
    assign dep_chan_data_1_28 = out_chan_dep_data_1;
    assign token_1_28 = token_out_vec_1[11];

    // Process: grp_top_pipeline_fu_456.top_dpc_i_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 2, 3, 3) cisp_lite_hls_deadlock_detect_unit_2 (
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

    assign proc_2_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_dpc_i_U0.enable_blk_n) | (~grp_top_pipeline_fu_456.top_dpc_i_U0.bayer_blk_n) | (~grp_top_pipeline_fu_456.top_dpc_i_U0.dpc_threshold_blk_n);
    assign proc_2_data_PIPO_blk[0] = 1'b0;
    assign proc_2_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_dpc_i_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_dpc_i_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_dpc_i_U0_U.if_write);
    assign proc_2_TLF_FIFO_blk[0] = 1'b0;
    assign proc_2_input_sync_blk[0] = 1'b0;
    assign proc_2_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_2[0] = dl_detect_out ? proc_dep_vld_vec_2_reg[0] : (proc_2_data_FIFO_blk[0] | proc_2_data_PIPO_blk[0] | proc_2_start_FIFO_blk[0] | proc_2_TLF_FIFO_blk[0] | proc_2_input_sync_blk[0] | proc_2_output_sync_blk[0]);
    assign proc_2_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_dpc_i_U0.grp_top_strm_copy_12_1_4096_4096_s_fu_76.grp_top_strm_copy_12_1_4096_4096_Pipeline_cols_loop_fu_64.strm_bnr_out_i63_blk_n) | (~grp_top_pipeline_fu_456.top_dpc_i_U0.width_blk_n) | (~grp_top_pipeline_fu_456.top_dpc_i_U0.height_blk_n);
    assign proc_2_data_PIPO_blk[1] = 1'b0;
    assign proc_2_start_FIFO_blk[1] = 1'b0;
    assign proc_2_TLF_FIFO_blk[1] = 1'b0;
    assign proc_2_input_sync_blk[1] = 1'b0;
    assign proc_2_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_2[1] = dl_detect_out ? proc_dep_vld_vec_2_reg[1] : (proc_2_data_FIFO_blk[1] | proc_2_data_PIPO_blk[1] | proc_2_start_FIFO_blk[1] | proc_2_TLF_FIFO_blk[1] | proc_2_input_sync_blk[1] | proc_2_output_sync_blk[1]);
    assign proc_2_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_dpc_i_U0.grp_top_strm_copy_12_1_4096_4096_s_fu_76.grp_top_strm_copy_12_1_4096_4096_Pipeline_cols_loop_fu_64.strm_dgain_out_i7_blk_n);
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
    assign in_chan_dep_data_vec_2[32 : 0] = dep_chan_data_0_2;
    assign token_in_vec_2[0] = token_0_2;
    assign in_chan_dep_vld_vec_2[1] = dep_chan_vld_1_2;
    assign in_chan_dep_data_vec_2[65 : 33] = dep_chan_data_1_2;
    assign token_in_vec_2[1] = token_1_2;
    assign in_chan_dep_vld_vec_2[2] = dep_chan_vld_3_2;
    assign in_chan_dep_data_vec_2[98 : 66] = dep_chan_data_3_2;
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

    // Process: grp_top_pipeline_fu_456.top_blc_i_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 3, 12, 12) cisp_lite_hls_deadlock_detect_unit_3 (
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

    assign proc_3_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_blc_i_U0.grp_top_strm_copy_12_1_4096_4096_s_fu_72.grp_top_strm_copy_12_1_4096_4096_Pipeline_cols_loop_fu_64.strm_bnr_out_i63_blk_n);
    assign proc_3_data_PIPO_blk[0] = 1'b0;
    assign proc_3_start_FIFO_blk[0] = 1'b0;
    assign proc_3_TLF_FIFO_blk[0] = 1'b0;
    assign proc_3_input_sync_blk[0] = 1'b0;
    assign proc_3_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_3[0] = dl_detect_out ? proc_dep_vld_vec_3_reg[0] : (proc_3_data_FIFO_blk[0] | proc_3_data_PIPO_blk[0] | proc_3_start_FIFO_blk[0] | proc_3_TLF_FIFO_blk[0] | proc_3_input_sync_blk[0] | proc_3_output_sync_blk[0]);
    assign proc_3_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_blc_i_U0.grp_top_strm_copy_12_1_4096_4096_s_fu_72.grp_top_strm_copy_12_1_4096_4096_Pipeline_cols_loop_fu_64.strm_dgain_out_i7_blk_n);
    assign proc_3_data_PIPO_blk[1] = 1'b0;
    assign proc_3_start_FIFO_blk[1] = 1'b0;
    assign proc_3_TLF_FIFO_blk[1] = 1'b0;
    assign proc_3_input_sync_blk[1] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_456.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_3_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_3[1] = dl_detect_out ? proc_dep_vld_vec_3_reg[1] : (proc_3_data_FIFO_blk[1] | proc_3_data_PIPO_blk[1] | proc_3_start_FIFO_blk[1] | proc_3_TLF_FIFO_blk[1] | proc_3_input_sync_blk[1] | proc_3_output_sync_blk[1]);
    assign proc_3_data_FIFO_blk[2] = 1'b0;
    assign proc_3_data_PIPO_blk[2] = 1'b0;
    assign proc_3_start_FIFO_blk[2] = 1'b0;
    assign proc_3_TLF_FIFO_blk[2] = 1'b0;
    assign proc_3_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_456.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready);
    assign proc_3_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_3[2] = dl_detect_out ? proc_dep_vld_vec_3_reg[2] : (proc_3_data_FIFO_blk[2] | proc_3_data_PIPO_blk[2] | proc_3_start_FIFO_blk[2] | proc_3_TLF_FIFO_blk[2] | proc_3_input_sync_blk[2] | proc_3_output_sync_blk[2]);
    assign proc_3_data_FIFO_blk[3] = 1'b0;
    assign proc_3_data_PIPO_blk[3] = 1'b0;
    assign proc_3_start_FIFO_blk[3] = 1'b0;
    assign proc_3_TLF_FIFO_blk[3] = 1'b0;
    assign proc_3_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_456.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_3_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_3[3] = dl_detect_out ? proc_dep_vld_vec_3_reg[3] : (proc_3_data_FIFO_blk[3] | proc_3_data_PIPO_blk[3] | proc_3_start_FIFO_blk[3] | proc_3_TLF_FIFO_blk[3] | proc_3_input_sync_blk[3] | proc_3_output_sync_blk[3]);
    assign proc_3_data_FIFO_blk[4] = 1'b0;
    assign proc_3_data_PIPO_blk[4] = 1'b0;
    assign proc_3_start_FIFO_blk[4] = 1'b0;
    assign proc_3_TLF_FIFO_blk[4] = 1'b0;
    assign proc_3_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_456.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_3_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_3[4] = dl_detect_out ? proc_dep_vld_vec_3_reg[4] : (proc_3_data_FIFO_blk[4] | proc_3_data_PIPO_blk[4] | proc_3_start_FIFO_blk[4] | proc_3_TLF_FIFO_blk[4] | proc_3_input_sync_blk[4] | proc_3_output_sync_blk[4]);
    assign proc_3_data_FIFO_blk[5] = 1'b0;
    assign proc_3_data_PIPO_blk[5] = 1'b0;
    assign proc_3_start_FIFO_blk[5] = 1'b0;
    assign proc_3_TLF_FIFO_blk[5] = 1'b0;
    assign proc_3_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_456.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_3_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_3[5] = dl_detect_out ? proc_dep_vld_vec_3_reg[5] : (proc_3_data_FIFO_blk[5] | proc_3_data_PIPO_blk[5] | proc_3_start_FIFO_blk[5] | proc_3_TLF_FIFO_blk[5] | proc_3_input_sync_blk[5] | proc_3_output_sync_blk[5]);
    assign proc_3_data_FIFO_blk[6] = 1'b0;
    assign proc_3_data_PIPO_blk[6] = 1'b0;
    assign proc_3_start_FIFO_blk[6] = 1'b0;
    assign proc_3_TLF_FIFO_blk[6] = 1'b0;
    assign proc_3_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_456.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_3_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_3[6] = dl_detect_out ? proc_dep_vld_vec_3_reg[6] : (proc_3_data_FIFO_blk[6] | proc_3_data_PIPO_blk[6] | proc_3_start_FIFO_blk[6] | proc_3_TLF_FIFO_blk[6] | proc_3_input_sync_blk[6] | proc_3_output_sync_blk[6]);
    assign proc_3_data_FIFO_blk[7] = 1'b0;
    assign proc_3_data_PIPO_blk[7] = 1'b0;
    assign proc_3_start_FIFO_blk[7] = 1'b0;
    assign proc_3_TLF_FIFO_blk[7] = 1'b0;
    assign proc_3_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_456.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_3_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_3[7] = dl_detect_out ? proc_dep_vld_vec_3_reg[7] : (proc_3_data_FIFO_blk[7] | proc_3_data_PIPO_blk[7] | proc_3_start_FIFO_blk[7] | proc_3_TLF_FIFO_blk[7] | proc_3_input_sync_blk[7] | proc_3_output_sync_blk[7]);
    assign proc_3_data_FIFO_blk[8] = 1'b0;
    assign proc_3_data_PIPO_blk[8] = 1'b0;
    assign proc_3_start_FIFO_blk[8] = 1'b0;
    assign proc_3_TLF_FIFO_blk[8] = 1'b0;
    assign proc_3_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_456.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_3_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_3[8] = dl_detect_out ? proc_dep_vld_vec_3_reg[8] : (proc_3_data_FIFO_blk[8] | proc_3_data_PIPO_blk[8] | proc_3_start_FIFO_blk[8] | proc_3_TLF_FIFO_blk[8] | proc_3_input_sync_blk[8] | proc_3_output_sync_blk[8]);
    assign proc_3_data_FIFO_blk[9] = 1'b0;
    assign proc_3_data_PIPO_blk[9] = 1'b0;
    assign proc_3_start_FIFO_blk[9] = 1'b0;
    assign proc_3_TLF_FIFO_blk[9] = 1'b0;
    assign proc_3_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_456.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_3_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_3[9] = dl_detect_out ? proc_dep_vld_vec_3_reg[9] : (proc_3_data_FIFO_blk[9] | proc_3_data_PIPO_blk[9] | proc_3_start_FIFO_blk[9] | proc_3_TLF_FIFO_blk[9] | proc_3_input_sync_blk[9] | proc_3_output_sync_blk[9]);
    assign proc_3_data_FIFO_blk[10] = 1'b0;
    assign proc_3_data_PIPO_blk[10] = 1'b0;
    assign proc_3_start_FIFO_blk[10] = 1'b0;
    assign proc_3_TLF_FIFO_blk[10] = 1'b0;
    assign proc_3_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_456.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_3_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_3[10] = dl_detect_out ? proc_dep_vld_vec_3_reg[10] : (proc_3_data_FIFO_blk[10] | proc_3_data_PIPO_blk[10] | proc_3_start_FIFO_blk[10] | proc_3_TLF_FIFO_blk[10] | proc_3_input_sync_blk[10] | proc_3_output_sync_blk[10]);
    assign proc_3_data_FIFO_blk[11] = 1'b0;
    assign proc_3_data_PIPO_blk[11] = 1'b0;
    assign proc_3_start_FIFO_blk[11] = 1'b0;
    assign proc_3_TLF_FIFO_blk[11] = 1'b0;
    assign proc_3_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready & grp_top_pipeline_fu_456.top_blc_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_3_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_3[11] = dl_detect_out ? proc_dep_vld_vec_3_reg[11] : (proc_3_data_FIFO_blk[11] | proc_3_data_PIPO_blk[11] | proc_3_start_FIFO_blk[11] | proc_3_TLF_FIFO_blk[11] | proc_3_input_sync_blk[11] | proc_3_output_sync_blk[11]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_3_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_3_reg <= proc_dep_vld_vec_3;
        end
    end
    assign in_chan_dep_vld_vec_3[0] = dep_chan_vld_0_3;
    assign in_chan_dep_data_vec_3[32 : 0] = dep_chan_data_0_3;
    assign token_in_vec_3[0] = token_0_3;
    assign in_chan_dep_vld_vec_3[1] = dep_chan_vld_1_3;
    assign in_chan_dep_data_vec_3[65 : 33] = dep_chan_data_1_3;
    assign token_in_vec_3[1] = token_1_3;
    assign in_chan_dep_vld_vec_3[2] = dep_chan_vld_2_3;
    assign in_chan_dep_data_vec_3[98 : 66] = dep_chan_data_2_3;
    assign token_in_vec_3[2] = token_2_3;
    assign in_chan_dep_vld_vec_3[3] = dep_chan_vld_4_3;
    assign in_chan_dep_data_vec_3[131 : 99] = dep_chan_data_4_3;
    assign token_in_vec_3[3] = token_4_3;
    assign in_chan_dep_vld_vec_3[4] = dep_chan_vld_7_3;
    assign in_chan_dep_data_vec_3[164 : 132] = dep_chan_data_7_3;
    assign token_in_vec_3[4] = token_7_3;
    assign in_chan_dep_vld_vec_3[5] = dep_chan_vld_10_3;
    assign in_chan_dep_data_vec_3[197 : 165] = dep_chan_data_10_3;
    assign token_in_vec_3[5] = token_10_3;
    assign in_chan_dep_vld_vec_3[6] = dep_chan_vld_11_3;
    assign in_chan_dep_data_vec_3[230 : 198] = dep_chan_data_11_3;
    assign token_in_vec_3[6] = token_11_3;
    assign in_chan_dep_vld_vec_3[7] = dep_chan_vld_12_3;
    assign in_chan_dep_data_vec_3[263 : 231] = dep_chan_data_12_3;
    assign token_in_vec_3[7] = token_12_3;
    assign in_chan_dep_vld_vec_3[8] = dep_chan_vld_13_3;
    assign in_chan_dep_data_vec_3[296 : 264] = dep_chan_data_13_3;
    assign token_in_vec_3[8] = token_13_3;
    assign in_chan_dep_vld_vec_3[9] = dep_chan_vld_17_3;
    assign in_chan_dep_data_vec_3[329 : 297] = dep_chan_data_17_3;
    assign token_in_vec_3[9] = token_17_3;
    assign in_chan_dep_vld_vec_3[10] = dep_chan_vld_24_3;
    assign in_chan_dep_data_vec_3[362 : 330] = dep_chan_data_24_3;
    assign token_in_vec_3[10] = token_24_3;
    assign in_chan_dep_vld_vec_3[11] = dep_chan_vld_28_3;
    assign in_chan_dep_data_vec_3[395 : 363] = dep_chan_data_28_3;
    assign token_in_vec_3[11] = token_28_3;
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
    assign dep_chan_vld_3_7 = out_chan_dep_vld_vec_3[4];
    assign dep_chan_data_3_7 = out_chan_dep_data_3;
    assign token_3_7 = token_out_vec_3[4];
    assign dep_chan_vld_3_10 = out_chan_dep_vld_vec_3[5];
    assign dep_chan_data_3_10 = out_chan_dep_data_3;
    assign token_3_10 = token_out_vec_3[5];
    assign dep_chan_vld_3_11 = out_chan_dep_vld_vec_3[6];
    assign dep_chan_data_3_11 = out_chan_dep_data_3;
    assign token_3_11 = token_out_vec_3[6];
    assign dep_chan_vld_3_12 = out_chan_dep_vld_vec_3[7];
    assign dep_chan_data_3_12 = out_chan_dep_data_3;
    assign token_3_12 = token_out_vec_3[7];
    assign dep_chan_vld_3_13 = out_chan_dep_vld_vec_3[8];
    assign dep_chan_data_3_13 = out_chan_dep_data_3;
    assign token_3_13 = token_out_vec_3[8];
    assign dep_chan_vld_3_17 = out_chan_dep_vld_vec_3[9];
    assign dep_chan_data_3_17 = out_chan_dep_data_3;
    assign token_3_17 = token_out_vec_3[9];
    assign dep_chan_vld_3_24 = out_chan_dep_vld_vec_3[10];
    assign dep_chan_data_3_24 = out_chan_dep_data_3;
    assign token_3_24 = token_out_vec_3[10];
    assign dep_chan_vld_3_28 = out_chan_dep_vld_vec_3[11];
    assign dep_chan_data_3_28 = out_chan_dep_data_3;
    assign token_3_28 = token_out_vec_3[11];

    // Process: grp_top_pipeline_fu_456.top_bnr_i_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 4, 13, 13) cisp_lite_hls_deadlock_detect_unit_4 (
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

    assign proc_4_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_bnr_i_U0.grp_cisp_bnr_12_1_4096_4096_5_s_fu_146.grp_cisp_bnr_12_1_4096_4096_5_Pipeline_cols_loop_fu_444.strm_blc_out_i5_blk_n);
    assign proc_4_data_PIPO_blk[0] = 1'b0;
    assign proc_4_start_FIFO_blk[0] = 1'b0;
    assign proc_4_TLF_FIFO_blk[0] = 1'b0;
    assign proc_4_input_sync_blk[0] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_4_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_4[0] = dl_detect_out ? proc_dep_vld_vec_4_reg[0] : (proc_4_data_FIFO_blk[0] | proc_4_data_PIPO_blk[0] | proc_4_start_FIFO_blk[0] | proc_4_TLF_FIFO_blk[0] | proc_4_input_sync_blk[0] | proc_4_output_sync_blk[0]);
    assign proc_4_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_bnr_i_U0.grp_cisp_bnr_12_1_4096_4096_5_s_fu_146.grp_cisp_bnr_12_1_4096_4096_5_Pipeline_cols_loop_fu_444.strm_bnr_out_i6_blk_n) | (~grp_top_pipeline_fu_456.top_bnr_i_U0.width_c86_blk_n) | (~grp_top_pipeline_fu_456.top_bnr_i_U0.height_c100_blk_n) | (~grp_top_pipeline_fu_456.top_bnr_i_U0.enable_c106_blk_n);
    assign proc_4_data_PIPO_blk[1] = 1'b0;
    assign proc_4_start_FIFO_blk[1] = 1'b0;
    assign proc_4_TLF_FIFO_blk[1] = 1'b0;
    assign proc_4_input_sync_blk[1] = 1'b0;
    assign proc_4_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_4[1] = dl_detect_out ? proc_dep_vld_vec_4_reg[1] : (proc_4_data_FIFO_blk[1] | proc_4_data_PIPO_blk[1] | proc_4_start_FIFO_blk[1] | proc_4_TLF_FIFO_blk[1] | proc_4_input_sync_blk[1] | proc_4_output_sync_blk[1]);
    assign proc_4_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_bnr_i_U0.bayer_c_blk_n);
    assign proc_4_data_PIPO_blk[2] = 1'b0;
    assign proc_4_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_demosaic_i_U0_U.if_full_n & grp_top_pipeline_fu_456.top_bnr_i_U0.ap_start & ~grp_top_pipeline_fu_456.top_bnr_i_U0.real_start & (trans_in_cnt_2 == trans_out_cnt_2) & ~grp_top_pipeline_fu_456.start_for_top_demosaic_i_U0_U.if_read);
    assign proc_4_TLF_FIFO_blk[2] = 1'b0;
    assign proc_4_input_sync_blk[2] = 1'b0;
    assign proc_4_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_4[2] = dl_detect_out ? proc_dep_vld_vec_4_reg[2] : (proc_4_data_FIFO_blk[2] | proc_4_data_PIPO_blk[2] | proc_4_start_FIFO_blk[2] | proc_4_TLF_FIFO_blk[2] | proc_4_input_sync_blk[2] | proc_4_output_sync_blk[2]);
    assign proc_4_data_FIFO_blk[3] = 1'b0;
    assign proc_4_data_PIPO_blk[3] = 1'b0;
    assign proc_4_start_FIFO_blk[3] = 1'b0;
    assign proc_4_TLF_FIFO_blk[3] = 1'b0;
    assign proc_4_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready);
    assign proc_4_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_4[3] = dl_detect_out ? proc_dep_vld_vec_4_reg[3] : (proc_4_data_FIFO_blk[3] | proc_4_data_PIPO_blk[3] | proc_4_start_FIFO_blk[3] | proc_4_TLF_FIFO_blk[3] | proc_4_input_sync_blk[3] | proc_4_output_sync_blk[3]);
    assign proc_4_data_FIFO_blk[4] = 1'b0;
    assign proc_4_data_PIPO_blk[4] = 1'b0;
    assign proc_4_start_FIFO_blk[4] = 1'b0;
    assign proc_4_TLF_FIFO_blk[4] = 1'b0;
    assign proc_4_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_4_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_4[4] = dl_detect_out ? proc_dep_vld_vec_4_reg[4] : (proc_4_data_FIFO_blk[4] | proc_4_data_PIPO_blk[4] | proc_4_start_FIFO_blk[4] | proc_4_TLF_FIFO_blk[4] | proc_4_input_sync_blk[4] | proc_4_output_sync_blk[4]);
    assign proc_4_data_FIFO_blk[5] = 1'b0;
    assign proc_4_data_PIPO_blk[5] = 1'b0;
    assign proc_4_start_FIFO_blk[5] = 1'b0;
    assign proc_4_TLF_FIFO_blk[5] = 1'b0;
    assign proc_4_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_4_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_4[5] = dl_detect_out ? proc_dep_vld_vec_4_reg[5] : (proc_4_data_FIFO_blk[5] | proc_4_data_PIPO_blk[5] | proc_4_start_FIFO_blk[5] | proc_4_TLF_FIFO_blk[5] | proc_4_input_sync_blk[5] | proc_4_output_sync_blk[5]);
    assign proc_4_data_FIFO_blk[6] = 1'b0;
    assign proc_4_data_PIPO_blk[6] = 1'b0;
    assign proc_4_start_FIFO_blk[6] = 1'b0;
    assign proc_4_TLF_FIFO_blk[6] = 1'b0;
    assign proc_4_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_4_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_4[6] = dl_detect_out ? proc_dep_vld_vec_4_reg[6] : (proc_4_data_FIFO_blk[6] | proc_4_data_PIPO_blk[6] | proc_4_start_FIFO_blk[6] | proc_4_TLF_FIFO_blk[6] | proc_4_input_sync_blk[6] | proc_4_output_sync_blk[6]);
    assign proc_4_data_FIFO_blk[7] = 1'b0;
    assign proc_4_data_PIPO_blk[7] = 1'b0;
    assign proc_4_start_FIFO_blk[7] = 1'b0;
    assign proc_4_TLF_FIFO_blk[7] = 1'b0;
    assign proc_4_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_4_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_4[7] = dl_detect_out ? proc_dep_vld_vec_4_reg[7] : (proc_4_data_FIFO_blk[7] | proc_4_data_PIPO_blk[7] | proc_4_start_FIFO_blk[7] | proc_4_TLF_FIFO_blk[7] | proc_4_input_sync_blk[7] | proc_4_output_sync_blk[7]);
    assign proc_4_data_FIFO_blk[8] = 1'b0;
    assign proc_4_data_PIPO_blk[8] = 1'b0;
    assign proc_4_start_FIFO_blk[8] = 1'b0;
    assign proc_4_TLF_FIFO_blk[8] = 1'b0;
    assign proc_4_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_4_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_4[8] = dl_detect_out ? proc_dep_vld_vec_4_reg[8] : (proc_4_data_FIFO_blk[8] | proc_4_data_PIPO_blk[8] | proc_4_start_FIFO_blk[8] | proc_4_TLF_FIFO_blk[8] | proc_4_input_sync_blk[8] | proc_4_output_sync_blk[8]);
    assign proc_4_data_FIFO_blk[9] = 1'b0;
    assign proc_4_data_PIPO_blk[9] = 1'b0;
    assign proc_4_start_FIFO_blk[9] = 1'b0;
    assign proc_4_TLF_FIFO_blk[9] = 1'b0;
    assign proc_4_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_4_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_4[9] = dl_detect_out ? proc_dep_vld_vec_4_reg[9] : (proc_4_data_FIFO_blk[9] | proc_4_data_PIPO_blk[9] | proc_4_start_FIFO_blk[9] | proc_4_TLF_FIFO_blk[9] | proc_4_input_sync_blk[9] | proc_4_output_sync_blk[9]);
    assign proc_4_data_FIFO_blk[10] = 1'b0;
    assign proc_4_data_PIPO_blk[10] = 1'b0;
    assign proc_4_start_FIFO_blk[10] = 1'b0;
    assign proc_4_TLF_FIFO_blk[10] = 1'b0;
    assign proc_4_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_4_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_4[10] = dl_detect_out ? proc_dep_vld_vec_4_reg[10] : (proc_4_data_FIFO_blk[10] | proc_4_data_PIPO_blk[10] | proc_4_start_FIFO_blk[10] | proc_4_TLF_FIFO_blk[10] | proc_4_input_sync_blk[10] | proc_4_output_sync_blk[10]);
    assign proc_4_data_FIFO_blk[11] = 1'b0;
    assign proc_4_data_PIPO_blk[11] = 1'b0;
    assign proc_4_start_FIFO_blk[11] = 1'b0;
    assign proc_4_TLF_FIFO_blk[11] = 1'b0;
    assign proc_4_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_4_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_4[11] = dl_detect_out ? proc_dep_vld_vec_4_reg[11] : (proc_4_data_FIFO_blk[11] | proc_4_data_PIPO_blk[11] | proc_4_start_FIFO_blk[11] | proc_4_TLF_FIFO_blk[11] | proc_4_input_sync_blk[11] | proc_4_output_sync_blk[11]);
    assign proc_4_data_FIFO_blk[12] = 1'b0;
    assign proc_4_data_PIPO_blk[12] = 1'b0;
    assign proc_4_start_FIFO_blk[12] = 1'b0;
    assign proc_4_TLF_FIFO_blk[12] = 1'b0;
    assign proc_4_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_bnr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_4_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_4[12] = dl_detect_out ? proc_dep_vld_vec_4_reg[12] : (proc_4_data_FIFO_blk[12] | proc_4_data_PIPO_blk[12] | proc_4_start_FIFO_blk[12] | proc_4_TLF_FIFO_blk[12] | proc_4_input_sync_blk[12] | proc_4_output_sync_blk[12]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_4_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_4_reg <= proc_dep_vld_vec_4;
        end
    end
    assign in_chan_dep_vld_vec_4[0] = dep_chan_vld_0_4;
    assign in_chan_dep_data_vec_4[32 : 0] = dep_chan_data_0_4;
    assign token_in_vec_4[0] = token_0_4;
    assign in_chan_dep_vld_vec_4[1] = dep_chan_vld_1_4;
    assign in_chan_dep_data_vec_4[65 : 33] = dep_chan_data_1_4;
    assign token_in_vec_4[1] = token_1_4;
    assign in_chan_dep_vld_vec_4[2] = dep_chan_vld_3_4;
    assign in_chan_dep_data_vec_4[98 : 66] = dep_chan_data_3_4;
    assign token_in_vec_4[2] = token_3_4;
    assign in_chan_dep_vld_vec_4[3] = dep_chan_vld_5_4;
    assign in_chan_dep_data_vec_4[131 : 99] = dep_chan_data_5_4;
    assign token_in_vec_4[3] = token_5_4;
    assign in_chan_dep_vld_vec_4[4] = dep_chan_vld_7_4;
    assign in_chan_dep_data_vec_4[164 : 132] = dep_chan_data_7_4;
    assign token_in_vec_4[4] = token_7_4;
    assign in_chan_dep_vld_vec_4[5] = dep_chan_vld_8_4;
    assign in_chan_dep_data_vec_4[197 : 165] = dep_chan_data_8_4;
    assign token_in_vec_4[5] = token_8_4;
    assign in_chan_dep_vld_vec_4[6] = dep_chan_vld_10_4;
    assign in_chan_dep_data_vec_4[230 : 198] = dep_chan_data_10_4;
    assign token_in_vec_4[6] = token_10_4;
    assign in_chan_dep_vld_vec_4[7] = dep_chan_vld_11_4;
    assign in_chan_dep_data_vec_4[263 : 231] = dep_chan_data_11_4;
    assign token_in_vec_4[7] = token_11_4;
    assign in_chan_dep_vld_vec_4[8] = dep_chan_vld_12_4;
    assign in_chan_dep_data_vec_4[296 : 264] = dep_chan_data_12_4;
    assign token_in_vec_4[8] = token_12_4;
    assign in_chan_dep_vld_vec_4[9] = dep_chan_vld_13_4;
    assign in_chan_dep_data_vec_4[329 : 297] = dep_chan_data_13_4;
    assign token_in_vec_4[9] = token_13_4;
    assign in_chan_dep_vld_vec_4[10] = dep_chan_vld_17_4;
    assign in_chan_dep_data_vec_4[362 : 330] = dep_chan_data_17_4;
    assign token_in_vec_4[10] = token_17_4;
    assign in_chan_dep_vld_vec_4[11] = dep_chan_vld_24_4;
    assign in_chan_dep_data_vec_4[395 : 363] = dep_chan_data_24_4;
    assign token_in_vec_4[11] = token_24_4;
    assign in_chan_dep_vld_vec_4[12] = dep_chan_vld_28_4;
    assign in_chan_dep_data_vec_4[428 : 396] = dep_chan_data_28_4;
    assign token_in_vec_4[12] = token_28_4;
    assign dep_chan_vld_4_3 = out_chan_dep_vld_vec_4[0];
    assign dep_chan_data_4_3 = out_chan_dep_data_4;
    assign token_4_3 = token_out_vec_4[0];
    assign dep_chan_vld_4_5 = out_chan_dep_vld_vec_4[1];
    assign dep_chan_data_4_5 = out_chan_dep_data_4;
    assign token_4_5 = token_out_vec_4[1];
    assign dep_chan_vld_4_8 = out_chan_dep_vld_vec_4[2];
    assign dep_chan_data_4_8 = out_chan_dep_data_4;
    assign token_4_8 = token_out_vec_4[2];
    assign dep_chan_vld_4_0 = out_chan_dep_vld_vec_4[3];
    assign dep_chan_data_4_0 = out_chan_dep_data_4;
    assign token_4_0 = token_out_vec_4[3];
    assign dep_chan_vld_4_1 = out_chan_dep_vld_vec_4[4];
    assign dep_chan_data_4_1 = out_chan_dep_data_4;
    assign token_4_1 = token_out_vec_4[4];
    assign dep_chan_vld_4_7 = out_chan_dep_vld_vec_4[5];
    assign dep_chan_data_4_7 = out_chan_dep_data_4;
    assign token_4_7 = token_out_vec_4[5];
    assign dep_chan_vld_4_10 = out_chan_dep_vld_vec_4[6];
    assign dep_chan_data_4_10 = out_chan_dep_data_4;
    assign token_4_10 = token_out_vec_4[6];
    assign dep_chan_vld_4_11 = out_chan_dep_vld_vec_4[7];
    assign dep_chan_data_4_11 = out_chan_dep_data_4;
    assign token_4_11 = token_out_vec_4[7];
    assign dep_chan_vld_4_12 = out_chan_dep_vld_vec_4[8];
    assign dep_chan_data_4_12 = out_chan_dep_data_4;
    assign token_4_12 = token_out_vec_4[8];
    assign dep_chan_vld_4_13 = out_chan_dep_vld_vec_4[9];
    assign dep_chan_data_4_13 = out_chan_dep_data_4;
    assign token_4_13 = token_out_vec_4[9];
    assign dep_chan_vld_4_17 = out_chan_dep_vld_vec_4[10];
    assign dep_chan_data_4_17 = out_chan_dep_data_4;
    assign token_4_17 = token_out_vec_4[10];
    assign dep_chan_vld_4_24 = out_chan_dep_vld_vec_4[11];
    assign dep_chan_data_4_24 = out_chan_dep_data_4;
    assign token_4_24 = token_out_vec_4[11];
    assign dep_chan_vld_4_28 = out_chan_dep_vld_vec_4[12];
    assign dep_chan_data_4_28 = out_chan_dep_data_4;
    assign token_4_28 = token_out_vec_4[12];

    // Process: grp_top_pipeline_fu_456.top_dgain_i_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 5, 4, 4) cisp_lite_hls_deadlock_detect_unit_5 (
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

    assign proc_5_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_dgain_i_U0.enable_blk_n) | (~grp_top_pipeline_fu_456.top_dgain_i_U0.grp_top_strm_copy_12_1_4096_4096_s_fu_104.grp_top_strm_copy_12_1_4096_4096_Pipeline_cols_loop_fu_64.strm_bnr_out_i63_blk_n) | (~grp_top_pipeline_fu_456.top_dgain_i_U0.width_blk_n) | (~grp_top_pipeline_fu_456.top_dgain_i_U0.height_blk_n);
    assign proc_5_data_PIPO_blk[0] = 1'b0;
    assign proc_5_start_FIFO_blk[0] = 1'b0;
    assign proc_5_TLF_FIFO_blk[0] = 1'b0;
    assign proc_5_input_sync_blk[0] = 1'b0;
    assign proc_5_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_5[0] = dl_detect_out ? proc_dep_vld_vec_5_reg[0] : (proc_5_data_FIFO_blk[0] | proc_5_data_PIPO_blk[0] | proc_5_start_FIFO_blk[0] | proc_5_TLF_FIFO_blk[0] | proc_5_input_sync_blk[0] | proc_5_output_sync_blk[0]);
    assign proc_5_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_dgain_i_U0.grp_top_strm_copy_12_1_4096_4096_s_fu_104.grp_top_strm_copy_12_1_4096_4096_Pipeline_cols_loop_fu_64.strm_dgain_out_i7_blk_n) | (~grp_top_pipeline_fu_456.top_dgain_i_U0.width_c85_blk_n) | (~grp_top_pipeline_fu_456.top_dgain_i_U0.height_c99_blk_n);
    assign proc_5_data_PIPO_blk[1] = 1'b0;
    assign proc_5_start_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_strm_copy2_12_1_4096_4096_U0_U.if_full_n & grp_top_pipeline_fu_456.top_dgain_i_U0.ap_start & ~grp_top_pipeline_fu_456.top_dgain_i_U0.real_start & (trans_in_cnt_1 == trans_out_cnt_1) & ~grp_top_pipeline_fu_456.start_for_top_strm_copy2_12_1_4096_4096_U0_U.if_read);
    assign proc_5_TLF_FIFO_blk[1] = 1'b0;
    assign proc_5_input_sync_blk[1] = 1'b0;
    assign proc_5_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_5[1] = dl_detect_out ? proc_dep_vld_vec_5_reg[1] : (proc_5_data_FIFO_blk[1] | proc_5_data_PIPO_blk[1] | proc_5_start_FIFO_blk[1] | proc_5_TLF_FIFO_blk[1] | proc_5_input_sync_blk[1] | proc_5_output_sync_blk[1]);
    assign proc_5_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_dgain_i_U0.dgain_gain_blk_n);
    assign proc_5_data_PIPO_blk[2] = 1'b0;
    assign proc_5_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_dgain_i_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_dgain_i_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_dgain_i_U0_U.if_write);
    assign proc_5_TLF_FIFO_blk[2] = 1'b0;
    assign proc_5_input_sync_blk[2] = 1'b0;
    assign proc_5_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_5[2] = dl_detect_out ? proc_dep_vld_vec_5_reg[2] : (proc_5_data_FIFO_blk[2] | proc_5_data_PIPO_blk[2] | proc_5_start_FIFO_blk[2] | proc_5_TLF_FIFO_blk[2] | proc_5_input_sync_blk[2] | proc_5_output_sync_blk[2]);
    assign proc_5_data_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_456.top_dgain_i_U0.enable_c105_blk_n);
    assign proc_5_data_PIPO_blk[3] = 1'b0;
    assign proc_5_start_FIFO_blk[3] = 1'b0;
    assign proc_5_TLF_FIFO_blk[3] = 1'b0;
    assign proc_5_input_sync_blk[3] = 1'b0;
    assign proc_5_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_5[3] = dl_detect_out ? proc_dep_vld_vec_5_reg[3] : (proc_5_data_FIFO_blk[3] | proc_5_data_PIPO_blk[3] | proc_5_start_FIFO_blk[3] | proc_5_TLF_FIFO_blk[3] | proc_5_input_sync_blk[3] | proc_5_output_sync_blk[3]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_5_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_5_reg <= proc_dep_vld_vec_5;
        end
    end
    assign in_chan_dep_vld_vec_5[0] = dep_chan_vld_0_5;
    assign in_chan_dep_data_vec_5[32 : 0] = dep_chan_data_0_5;
    assign token_in_vec_5[0] = token_0_5;
    assign in_chan_dep_vld_vec_5[1] = dep_chan_vld_4_5;
    assign in_chan_dep_data_vec_5[65 : 33] = dep_chan_data_4_5;
    assign token_in_vec_5[1] = token_4_5;
    assign in_chan_dep_vld_vec_5[2] = dep_chan_vld_6_5;
    assign in_chan_dep_data_vec_5[98 : 66] = dep_chan_data_6_5;
    assign token_in_vec_5[2] = token_6_5;
    assign in_chan_dep_vld_vec_5[3] = dep_chan_vld_8_5;
    assign in_chan_dep_data_vec_5[131 : 99] = dep_chan_data_8_5;
    assign token_in_vec_5[3] = token_8_5;
    assign dep_chan_vld_5_4 = out_chan_dep_vld_vec_5[0];
    assign dep_chan_data_5_4 = out_chan_dep_data_5;
    assign token_5_4 = token_out_vec_5[0];
    assign dep_chan_vld_5_6 = out_chan_dep_vld_vec_5[1];
    assign dep_chan_data_5_6 = out_chan_dep_data_5;
    assign token_5_6 = token_out_vec_5[1];
    assign dep_chan_vld_5_0 = out_chan_dep_vld_vec_5[2];
    assign dep_chan_data_5_0 = out_chan_dep_data_5;
    assign token_5_0 = token_out_vec_5[2];
    assign dep_chan_vld_5_8 = out_chan_dep_vld_vec_5[3];
    assign dep_chan_data_5_8 = out_chan_dep_data_5;
    assign token_5_8 = token_out_vec_5[3];

    // Process: grp_top_pipeline_fu_456.top_strm_copy2_12_1_4096_4096_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 6, 3, 3) cisp_lite_hls_deadlock_detect_unit_6 (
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

    assign proc_6_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_copy2_12_1_4096_4096_U0.grp_top_strm_copy2_12_1_4096_4096_Pipeline_cols_loop_fu_98.strm_dgain_out_i7_blk_n) | (~grp_top_pipeline_fu_456.top_strm_copy2_12_1_4096_4096_U0.width_blk_n) | (~grp_top_pipeline_fu_456.top_strm_copy2_12_1_4096_4096_U0.height_blk_n);
    assign proc_6_data_PIPO_blk[0] = 1'b0;
    assign proc_6_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_strm_copy2_12_1_4096_4096_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_strm_copy2_12_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_strm_copy2_12_1_4096_4096_U0_U.if_write);
    assign proc_6_TLF_FIFO_blk[0] = 1'b0;
    assign proc_6_input_sync_blk[0] = 1'b0;
    assign proc_6_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_6[0] = dl_detect_out ? proc_dep_vld_vec_6_reg[0] : (proc_6_data_FIFO_blk[0] | proc_6_data_PIPO_blk[0] | proc_6_start_FIFO_blk[0] | proc_6_TLF_FIFO_blk[0] | proc_6_input_sync_blk[0] | proc_6_output_sync_blk[0]);
    assign proc_6_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_copy2_12_1_4096_4096_U0.grp_top_strm_copy2_12_1_4096_4096_Pipeline_cols_loop_fu_98.strm_dgain_out_copy_i8_blk_n) | (~grp_top_pipeline_fu_456.top_strm_copy2_12_1_4096_4096_U0.width_c84_blk_n) | (~grp_top_pipeline_fu_456.top_strm_copy2_12_1_4096_4096_U0.height_c98_blk_n);
    assign proc_6_data_PIPO_blk[1] = 1'b0;
    assign proc_6_start_FIFO_blk[1] = 1'b0;
    assign proc_6_TLF_FIFO_blk[1] = 1'b0;
    assign proc_6_input_sync_blk[1] = 1'b0;
    assign proc_6_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_6[1] = dl_detect_out ? proc_dep_vld_vec_6_reg[1] : (proc_6_data_FIFO_blk[1] | proc_6_data_PIPO_blk[1] | proc_6_start_FIFO_blk[1] | proc_6_TLF_FIFO_blk[1] | proc_6_input_sync_blk[1] | proc_6_output_sync_blk[1]);
    assign proc_6_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_copy2_12_1_4096_4096_U0.grp_top_strm_copy2_12_1_4096_4096_Pipeline_cols_loop_fu_98.strm_stat_ae_in_i9_blk_n);
    assign proc_6_data_PIPO_blk[2] = 1'b0;
    assign proc_6_start_FIFO_blk[2] = 1'b0;
    assign proc_6_TLF_FIFO_blk[2] = 1'b0;
    assign proc_6_input_sync_blk[2] = 1'b0;
    assign proc_6_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_6[2] = dl_detect_out ? proc_dep_vld_vec_6_reg[2] : (proc_6_data_FIFO_blk[2] | proc_6_data_PIPO_blk[2] | proc_6_start_FIFO_blk[2] | proc_6_TLF_FIFO_blk[2] | proc_6_input_sync_blk[2] | proc_6_output_sync_blk[2]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_6_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_6_reg <= proc_dep_vld_vec_6;
        end
    end
    assign in_chan_dep_vld_vec_6[0] = dep_chan_vld_5_6;
    assign in_chan_dep_data_vec_6[32 : 0] = dep_chan_data_5_6;
    assign token_in_vec_6[0] = token_5_6;
    assign in_chan_dep_vld_vec_6[1] = dep_chan_vld_7_6;
    assign in_chan_dep_data_vec_6[65 : 33] = dep_chan_data_7_6;
    assign token_in_vec_6[1] = token_7_6;
    assign in_chan_dep_vld_vec_6[2] = dep_chan_vld_8_6;
    assign in_chan_dep_data_vec_6[98 : 66] = dep_chan_data_8_6;
    assign token_in_vec_6[2] = token_8_6;
    assign dep_chan_vld_6_5 = out_chan_dep_vld_vec_6[0];
    assign dep_chan_data_6_5 = out_chan_dep_data_6;
    assign token_6_5 = token_out_vec_6[0];
    assign dep_chan_vld_6_8 = out_chan_dep_vld_vec_6[1];
    assign dep_chan_data_6_8 = out_chan_dep_data_6;
    assign token_6_8 = token_out_vec_6[1];
    assign dep_chan_vld_6_7 = out_chan_dep_vld_vec_6[2];
    assign dep_chan_data_6_7 = out_chan_dep_data_6;
    assign token_6_7 = token_out_vec_6[2];

    // Process: grp_top_pipeline_fu_456.top_stat_ae_i_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 7, 14, 14) cisp_lite_hls_deadlock_detect_unit_7 (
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

    assign proc_7_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_stat_ae_i_U0.grp_top_strm_null_12_1_4096_4096_s_fu_78.grp_top_strm_null_12_1_4096_4096_Pipeline_cols_loop_fu_62.strm_stat_ae_in_i9_blk_n);
    assign proc_7_data_PIPO_blk[0] = 1'b0;
    assign proc_7_start_FIFO_blk[0] = 1'b0;
    assign proc_7_TLF_FIFO_blk[0] = 1'b0;
    assign proc_7_input_sync_blk[0] = 1'b0;
    assign proc_7_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_7[0] = dl_detect_out ? proc_dep_vld_vec_7_reg[0] : (proc_7_data_FIFO_blk[0] | proc_7_data_PIPO_blk[0] | proc_7_start_FIFO_blk[0] | proc_7_TLF_FIFO_blk[0] | proc_7_input_sync_blk[0] | proc_7_output_sync_blk[0]);
    assign proc_7_data_FIFO_blk[1] = 1'b0;
    assign proc_7_data_PIPO_blk[1] = 1'b0;
    assign proc_7_start_FIFO_blk[1] = 1'b0;
    assign proc_7_TLF_FIFO_blk[1] = 1'b0;
    assign proc_7_input_sync_blk[1] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready);
    assign proc_7_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_7[1] = dl_detect_out ? proc_dep_vld_vec_7_reg[1] : (proc_7_data_FIFO_blk[1] | proc_7_data_PIPO_blk[1] | proc_7_start_FIFO_blk[1] | proc_7_TLF_FIFO_blk[1] | proc_7_input_sync_blk[1] | proc_7_output_sync_blk[1]);
    assign proc_7_data_FIFO_blk[2] = 1'b0;
    assign proc_7_data_PIPO_blk[2] = 1'b0;
    assign proc_7_start_FIFO_blk[2] = 1'b0;
    assign proc_7_TLF_FIFO_blk[2] = 1'b0;
    assign proc_7_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_7_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_7[2] = dl_detect_out ? proc_dep_vld_vec_7_reg[2] : (proc_7_data_FIFO_blk[2] | proc_7_data_PIPO_blk[2] | proc_7_start_FIFO_blk[2] | proc_7_TLF_FIFO_blk[2] | proc_7_input_sync_blk[2] | proc_7_output_sync_blk[2]);
    assign proc_7_data_FIFO_blk[3] = 1'b0;
    assign proc_7_data_PIPO_blk[3] = 1'b0;
    assign proc_7_start_FIFO_blk[3] = 1'b0;
    assign proc_7_TLF_FIFO_blk[3] = 1'b0;
    assign proc_7_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_7_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_7[3] = dl_detect_out ? proc_dep_vld_vec_7_reg[3] : (proc_7_data_FIFO_blk[3] | proc_7_data_PIPO_blk[3] | proc_7_start_FIFO_blk[3] | proc_7_TLF_FIFO_blk[3] | proc_7_input_sync_blk[3] | proc_7_output_sync_blk[3]);
    assign proc_7_data_FIFO_blk[4] = 1'b0;
    assign proc_7_data_PIPO_blk[4] = 1'b0;
    assign proc_7_start_FIFO_blk[4] = 1'b0;
    assign proc_7_TLF_FIFO_blk[4] = 1'b0;
    assign proc_7_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_7_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_7[4] = dl_detect_out ? proc_dep_vld_vec_7_reg[4] : (proc_7_data_FIFO_blk[4] | proc_7_data_PIPO_blk[4] | proc_7_start_FIFO_blk[4] | proc_7_TLF_FIFO_blk[4] | proc_7_input_sync_blk[4] | proc_7_output_sync_blk[4]);
    assign proc_7_data_FIFO_blk[5] = 1'b0;
    assign proc_7_data_PIPO_blk[5] = 1'b0;
    assign proc_7_start_FIFO_blk[5] = 1'b0;
    assign proc_7_TLF_FIFO_blk[5] = 1'b0;
    assign proc_7_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_7_output_sync_blk[5] = 1'b0 | (ap_done_reg_0 & grp_top_pipeline_fu_456.top_stat_ae_i_U0.ap_done & ~grp_top_pipeline_fu_456.top_stat_awb_i_U0.ap_done);
    assign proc_dep_vld_vec_7[5] = dl_detect_out ? proc_dep_vld_vec_7_reg[5] : (proc_7_data_FIFO_blk[5] | proc_7_data_PIPO_blk[5] | proc_7_start_FIFO_blk[5] | proc_7_TLF_FIFO_blk[5] | proc_7_input_sync_blk[5] | proc_7_output_sync_blk[5]);
    assign proc_7_data_FIFO_blk[6] = 1'b0;
    assign proc_7_data_PIPO_blk[6] = 1'b0;
    assign proc_7_start_FIFO_blk[6] = 1'b0;
    assign proc_7_TLF_FIFO_blk[6] = 1'b0;
    assign proc_7_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_7_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_7[6] = dl_detect_out ? proc_dep_vld_vec_7_reg[6] : (proc_7_data_FIFO_blk[6] | proc_7_data_PIPO_blk[6] | proc_7_start_FIFO_blk[6] | proc_7_TLF_FIFO_blk[6] | proc_7_input_sync_blk[6] | proc_7_output_sync_blk[6]);
    assign proc_7_data_FIFO_blk[7] = 1'b0;
    assign proc_7_data_PIPO_blk[7] = 1'b0;
    assign proc_7_start_FIFO_blk[7] = 1'b0;
    assign proc_7_TLF_FIFO_blk[7] = 1'b0;
    assign proc_7_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_7_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_7[7] = dl_detect_out ? proc_dep_vld_vec_7_reg[7] : (proc_7_data_FIFO_blk[7] | proc_7_data_PIPO_blk[7] | proc_7_start_FIFO_blk[7] | proc_7_TLF_FIFO_blk[7] | proc_7_input_sync_blk[7] | proc_7_output_sync_blk[7]);
    assign proc_7_data_FIFO_blk[8] = 1'b0;
    assign proc_7_data_PIPO_blk[8] = 1'b0;
    assign proc_7_start_FIFO_blk[8] = 1'b0;
    assign proc_7_TLF_FIFO_blk[8] = 1'b0;
    assign proc_7_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_7_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_7[8] = dl_detect_out ? proc_dep_vld_vec_7_reg[8] : (proc_7_data_FIFO_blk[8] | proc_7_data_PIPO_blk[8] | proc_7_start_FIFO_blk[8] | proc_7_TLF_FIFO_blk[8] | proc_7_input_sync_blk[8] | proc_7_output_sync_blk[8]);
    assign proc_7_data_FIFO_blk[9] = 1'b0;
    assign proc_7_data_PIPO_blk[9] = 1'b0;
    assign proc_7_start_FIFO_blk[9] = 1'b0;
    assign proc_7_TLF_FIFO_blk[9] = 1'b0;
    assign proc_7_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_7_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_7[9] = dl_detect_out ? proc_dep_vld_vec_7_reg[9] : (proc_7_data_FIFO_blk[9] | proc_7_data_PIPO_blk[9] | proc_7_start_FIFO_blk[9] | proc_7_TLF_FIFO_blk[9] | proc_7_input_sync_blk[9] | proc_7_output_sync_blk[9]);
    assign proc_7_data_FIFO_blk[10] = 1'b0;
    assign proc_7_data_PIPO_blk[10] = 1'b0;
    assign proc_7_start_FIFO_blk[10] = 1'b0;
    assign proc_7_TLF_FIFO_blk[10] = 1'b0;
    assign proc_7_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_7_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_7[10] = dl_detect_out ? proc_dep_vld_vec_7_reg[10] : (proc_7_data_FIFO_blk[10] | proc_7_data_PIPO_blk[10] | proc_7_start_FIFO_blk[10] | proc_7_TLF_FIFO_blk[10] | proc_7_input_sync_blk[10] | proc_7_output_sync_blk[10]);
    assign proc_7_data_FIFO_blk[11] = 1'b0;
    assign proc_7_data_PIPO_blk[11] = 1'b0;
    assign proc_7_start_FIFO_blk[11] = 1'b0;
    assign proc_7_TLF_FIFO_blk[11] = 1'b0;
    assign proc_7_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_ae_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_7_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_7[11] = dl_detect_out ? proc_dep_vld_vec_7_reg[11] : (proc_7_data_FIFO_blk[11] | proc_7_data_PIPO_blk[11] | proc_7_start_FIFO_blk[11] | proc_7_TLF_FIFO_blk[11] | proc_7_input_sync_blk[11] | proc_7_output_sync_blk[11]);
    assign proc_7_data_FIFO_blk[12] = 1'b0;
    assign proc_7_data_PIPO_blk[12] = 1'b0;
    assign proc_7_start_FIFO_blk[12] = 1'b0;
    assign proc_7_TLF_FIFO_blk[12] = 1'b0;
    assign proc_7_input_sync_blk[12] = 1'b0;
    assign proc_7_output_sync_blk[12] = 1'b0 | (ap_done_reg_0 & grp_top_pipeline_fu_456.top_stat_ae_i_U0.ap_done & ~grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_U0.ap_done);
    assign proc_dep_vld_vec_7[12] = dl_detect_out ? proc_dep_vld_vec_7_reg[12] : (proc_7_data_FIFO_blk[12] | proc_7_data_PIPO_blk[12] | proc_7_start_FIFO_blk[12] | proc_7_TLF_FIFO_blk[12] | proc_7_input_sync_blk[12] | proc_7_output_sync_blk[12]);
    assign proc_7_data_FIFO_blk[13] = 1'b0;
    assign proc_7_data_PIPO_blk[13] = 1'b0;
    assign proc_7_start_FIFO_blk[13] = 1'b0;
    assign proc_7_TLF_FIFO_blk[13] = 1'b0;
    assign proc_7_input_sync_blk[13] = 1'b0;
    assign proc_7_output_sync_blk[13] = 1'b0 | (ap_done_reg_0 & grp_top_pipeline_fu_456.top_stat_ae_i_U0.ap_done & ~grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_6_U0.ap_done);
    assign proc_dep_vld_vec_7[13] = dl_detect_out ? proc_dep_vld_vec_7_reg[13] : (proc_7_data_FIFO_blk[13] | proc_7_data_PIPO_blk[13] | proc_7_start_FIFO_blk[13] | proc_7_TLF_FIFO_blk[13] | proc_7_input_sync_blk[13] | proc_7_output_sync_blk[13]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_7_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_7_reg <= proc_dep_vld_vec_7;
        end
    end
    assign in_chan_dep_vld_vec_7[0] = dep_chan_vld_0_7;
    assign in_chan_dep_data_vec_7[32 : 0] = dep_chan_data_0_7;
    assign token_in_vec_7[0] = token_0_7;
    assign in_chan_dep_vld_vec_7[1] = dep_chan_vld_1_7;
    assign in_chan_dep_data_vec_7[65 : 33] = dep_chan_data_1_7;
    assign token_in_vec_7[1] = token_1_7;
    assign in_chan_dep_vld_vec_7[2] = dep_chan_vld_3_7;
    assign in_chan_dep_data_vec_7[98 : 66] = dep_chan_data_3_7;
    assign token_in_vec_7[2] = token_3_7;
    assign in_chan_dep_vld_vec_7[3] = dep_chan_vld_4_7;
    assign in_chan_dep_data_vec_7[131 : 99] = dep_chan_data_4_7;
    assign token_in_vec_7[3] = token_4_7;
    assign in_chan_dep_vld_vec_7[4] = dep_chan_vld_6_7;
    assign in_chan_dep_data_vec_7[164 : 132] = dep_chan_data_6_7;
    assign token_in_vec_7[4] = token_6_7;
    assign in_chan_dep_vld_vec_7[5] = dep_chan_vld_10_7;
    assign in_chan_dep_data_vec_7[197 : 165] = dep_chan_data_10_7;
    assign token_in_vec_7[5] = token_10_7;
    assign in_chan_dep_vld_vec_7[6] = dep_chan_vld_11_7;
    assign in_chan_dep_data_vec_7[230 : 198] = dep_chan_data_11_7;
    assign token_in_vec_7[6] = token_11_7;
    assign in_chan_dep_vld_vec_7[7] = dep_chan_vld_12_7;
    assign in_chan_dep_data_vec_7[263 : 231] = dep_chan_data_12_7;
    assign token_in_vec_7[7] = token_12_7;
    assign in_chan_dep_vld_vec_7[8] = dep_chan_vld_13_7;
    assign in_chan_dep_data_vec_7[296 : 264] = dep_chan_data_13_7;
    assign token_in_vec_7[8] = token_13_7;
    assign in_chan_dep_vld_vec_7[9] = dep_chan_vld_17_7;
    assign in_chan_dep_data_vec_7[329 : 297] = dep_chan_data_17_7;
    assign token_in_vec_7[9] = token_17_7;
    assign in_chan_dep_vld_vec_7[10] = dep_chan_vld_24_7;
    assign in_chan_dep_data_vec_7[362 : 330] = dep_chan_data_24_7;
    assign token_in_vec_7[10] = token_24_7;
    assign in_chan_dep_vld_vec_7[11] = dep_chan_vld_28_7;
    assign in_chan_dep_data_vec_7[395 : 363] = dep_chan_data_28_7;
    assign token_in_vec_7[11] = token_28_7;
    assign in_chan_dep_vld_vec_7[12] = dep_chan_vld_31_7;
    assign in_chan_dep_data_vec_7[428 : 396] = dep_chan_data_31_7;
    assign token_in_vec_7[12] = token_31_7;
    assign in_chan_dep_vld_vec_7[13] = dep_chan_vld_32_7;
    assign in_chan_dep_data_vec_7[461 : 429] = dep_chan_data_32_7;
    assign token_in_vec_7[13] = token_32_7;
    assign dep_chan_vld_7_6 = out_chan_dep_vld_vec_7[0];
    assign dep_chan_data_7_6 = out_chan_dep_data_7;
    assign token_7_6 = token_out_vec_7[0];
    assign dep_chan_vld_7_0 = out_chan_dep_vld_vec_7[1];
    assign dep_chan_data_7_0 = out_chan_dep_data_7;
    assign token_7_0 = token_out_vec_7[1];
    assign dep_chan_vld_7_1 = out_chan_dep_vld_vec_7[2];
    assign dep_chan_data_7_1 = out_chan_dep_data_7;
    assign token_7_1 = token_out_vec_7[2];
    assign dep_chan_vld_7_3 = out_chan_dep_vld_vec_7[3];
    assign dep_chan_data_7_3 = out_chan_dep_data_7;
    assign token_7_3 = token_out_vec_7[3];
    assign dep_chan_vld_7_4 = out_chan_dep_vld_vec_7[4];
    assign dep_chan_data_7_4 = out_chan_dep_data_7;
    assign token_7_4 = token_out_vec_7[4];
    assign dep_chan_vld_7_10 = out_chan_dep_vld_vec_7[5];
    assign dep_chan_data_7_10 = out_chan_dep_data_7;
    assign token_7_10 = token_out_vec_7[5];
    assign dep_chan_vld_7_11 = out_chan_dep_vld_vec_7[6];
    assign dep_chan_data_7_11 = out_chan_dep_data_7;
    assign token_7_11 = token_out_vec_7[6];
    assign dep_chan_vld_7_12 = out_chan_dep_vld_vec_7[7];
    assign dep_chan_data_7_12 = out_chan_dep_data_7;
    assign token_7_12 = token_out_vec_7[7];
    assign dep_chan_vld_7_13 = out_chan_dep_vld_vec_7[8];
    assign dep_chan_data_7_13 = out_chan_dep_data_7;
    assign token_7_13 = token_out_vec_7[8];
    assign dep_chan_vld_7_17 = out_chan_dep_vld_vec_7[9];
    assign dep_chan_data_7_17 = out_chan_dep_data_7;
    assign token_7_17 = token_out_vec_7[9];
    assign dep_chan_vld_7_24 = out_chan_dep_vld_vec_7[10];
    assign dep_chan_data_7_24 = out_chan_dep_data_7;
    assign token_7_24 = token_out_vec_7[10];
    assign dep_chan_vld_7_28 = out_chan_dep_vld_vec_7[11];
    assign dep_chan_data_7_28 = out_chan_dep_data_7;
    assign token_7_28 = token_out_vec_7[11];
    assign dep_chan_vld_7_31 = out_chan_dep_vld_vec_7[12];
    assign dep_chan_data_7_31 = out_chan_dep_data_7;
    assign token_7_31 = token_out_vec_7[12];
    assign dep_chan_vld_7_32 = out_chan_dep_vld_vec_7[13];
    assign dep_chan_data_7_32 = out_chan_dep_data_7;
    assign token_7_32 = token_out_vec_7[13];

    // Process: grp_top_pipeline_fu_456.top_demosaic_i_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 8, 4, 4) cisp_lite_hls_deadlock_detect_unit_8 (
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

    assign proc_8_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_demosaic_i_U0.enable_blk_n);
    assign proc_8_data_PIPO_blk[0] = 1'b0;
    assign proc_8_start_FIFO_blk[0] = 1'b0;
    assign proc_8_TLF_FIFO_blk[0] = 1'b0;
    assign proc_8_input_sync_blk[0] = 1'b0;
    assign proc_8_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_8[0] = dl_detect_out ? proc_dep_vld_vec_8_reg[0] : (proc_8_data_FIFO_blk[0] | proc_8_data_PIPO_blk[0] | proc_8_start_FIFO_blk[0] | proc_8_TLF_FIFO_blk[0] | proc_8_input_sync_blk[0] | proc_8_output_sync_blk[0]);
    assign proc_8_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_demosaic_i_U0.grp_cisp_demosaic_12_1_4096_4096_s_fu_104.grp_cisp_demosaic_12_1_4096_4096_Pipeline_kern_fill_right_half_last_row_loop_fu_900.strm_dgain_out_copy_i8_blk_n) | (~grp_top_pipeline_fu_456.top_demosaic_i_U0.width_blk_n) | (~grp_top_pipeline_fu_456.top_demosaic_i_U0.height_blk_n);
    assign proc_8_data_PIPO_blk[1] = 1'b0;
    assign proc_8_start_FIFO_blk[1] = 1'b0;
    assign proc_8_TLF_FIFO_blk[1] = 1'b0;
    assign proc_8_input_sync_blk[1] = 1'b0;
    assign proc_8_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_8[1] = dl_detect_out ? proc_dep_vld_vec_8_reg[1] : (proc_8_data_FIFO_blk[1] | proc_8_data_PIPO_blk[1] | proc_8_start_FIFO_blk[1] | proc_8_TLF_FIFO_blk[1] | proc_8_input_sync_blk[1] | proc_8_output_sync_blk[1]);
    assign proc_8_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_demosaic_i_U0.grp_cisp_demosaic_12_1_4096_4096_s_fu_104.grp_cisp_demosaic_12_1_4096_4096_Pipeline_cols_loop_fu_922.strm_demosaic_out_i10_blk_n) | (~grp_top_pipeline_fu_456.top_demosaic_i_U0.width_c83_blk_n) | (~grp_top_pipeline_fu_456.top_demosaic_i_U0.height_c97_blk_n);
    assign proc_8_data_PIPO_blk[2] = 1'b0;
    assign proc_8_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_strm_copy2_36_1_4096_4096_U0_U.if_full_n & grp_top_pipeline_fu_456.top_demosaic_i_U0.ap_start & ~grp_top_pipeline_fu_456.top_demosaic_i_U0.real_start & (trans_in_cnt_3 == trans_out_cnt_3) & ~grp_top_pipeline_fu_456.start_for_top_strm_copy2_36_1_4096_4096_U0_U.if_read);
    assign proc_8_TLF_FIFO_blk[2] = 1'b0;
    assign proc_8_input_sync_blk[2] = 1'b0;
    assign proc_8_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_8[2] = dl_detect_out ? proc_dep_vld_vec_8_reg[2] : (proc_8_data_FIFO_blk[2] | proc_8_data_PIPO_blk[2] | proc_8_start_FIFO_blk[2] | proc_8_TLF_FIFO_blk[2] | proc_8_input_sync_blk[2] | proc_8_output_sync_blk[2]);
    assign proc_8_data_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_456.top_demosaic_i_U0.bayer_blk_n);
    assign proc_8_data_PIPO_blk[3] = 1'b0;
    assign proc_8_start_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_demosaic_i_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_demosaic_i_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_demosaic_i_U0_U.if_write);
    assign proc_8_TLF_FIFO_blk[3] = 1'b0;
    assign proc_8_input_sync_blk[3] = 1'b0;
    assign proc_8_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_8[3] = dl_detect_out ? proc_dep_vld_vec_8_reg[3] : (proc_8_data_FIFO_blk[3] | proc_8_data_PIPO_blk[3] | proc_8_start_FIFO_blk[3] | proc_8_TLF_FIFO_blk[3] | proc_8_input_sync_blk[3] | proc_8_output_sync_blk[3]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_8_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_8_reg <= proc_dep_vld_vec_8;
        end
    end
    assign in_chan_dep_vld_vec_8[0] = dep_chan_vld_4_8;
    assign in_chan_dep_data_vec_8[32 : 0] = dep_chan_data_4_8;
    assign token_in_vec_8[0] = token_4_8;
    assign in_chan_dep_vld_vec_8[1] = dep_chan_vld_5_8;
    assign in_chan_dep_data_vec_8[65 : 33] = dep_chan_data_5_8;
    assign token_in_vec_8[1] = token_5_8;
    assign in_chan_dep_vld_vec_8[2] = dep_chan_vld_6_8;
    assign in_chan_dep_data_vec_8[98 : 66] = dep_chan_data_6_8;
    assign token_in_vec_8[2] = token_6_8;
    assign in_chan_dep_vld_vec_8[3] = dep_chan_vld_9_8;
    assign in_chan_dep_data_vec_8[131 : 99] = dep_chan_data_9_8;
    assign token_in_vec_8[3] = token_9_8;
    assign dep_chan_vld_8_5 = out_chan_dep_vld_vec_8[0];
    assign dep_chan_data_8_5 = out_chan_dep_data_8;
    assign token_8_5 = token_out_vec_8[0];
    assign dep_chan_vld_8_6 = out_chan_dep_vld_vec_8[1];
    assign dep_chan_data_8_6 = out_chan_dep_data_8;
    assign token_8_6 = token_out_vec_8[1];
    assign dep_chan_vld_8_9 = out_chan_dep_vld_vec_8[2];
    assign dep_chan_data_8_9 = out_chan_dep_data_8;
    assign token_8_9 = token_out_vec_8[2];
    assign dep_chan_vld_8_4 = out_chan_dep_vld_vec_8[3];
    assign dep_chan_data_8_4 = out_chan_dep_data_8;
    assign token_8_4 = token_out_vec_8[3];

    // Process: grp_top_pipeline_fu_456.top_strm_copy2_36_1_4096_4096_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 9, 3, 3) cisp_lite_hls_deadlock_detect_unit_9 (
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

    assign proc_9_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_copy2_36_1_4096_4096_U0.grp_top_strm_copy2_36_1_4096_4096_Pipeline_cols_loop_fu_76.strm_demosaic_out_i10_blk_n) | (~grp_top_pipeline_fu_456.top_strm_copy2_36_1_4096_4096_U0.width_blk_n) | (~grp_top_pipeline_fu_456.top_strm_copy2_36_1_4096_4096_U0.height_blk_n);
    assign proc_9_data_PIPO_blk[0] = 1'b0;
    assign proc_9_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_strm_copy2_36_1_4096_4096_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_strm_copy2_36_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_strm_copy2_36_1_4096_4096_U0_U.if_write);
    assign proc_9_TLF_FIFO_blk[0] = 1'b0;
    assign proc_9_input_sync_blk[0] = 1'b0;
    assign proc_9_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_9[0] = dl_detect_out ? proc_dep_vld_vec_9_reg[0] : (proc_9_data_FIFO_blk[0] | proc_9_data_PIPO_blk[0] | proc_9_start_FIFO_blk[0] | proc_9_TLF_FIFO_blk[0] | proc_9_input_sync_blk[0] | proc_9_output_sync_blk[0]);
    assign proc_9_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_copy2_36_1_4096_4096_U0.grp_top_strm_copy2_36_1_4096_4096_Pipeline_cols_loop_fu_76.strm_demosaic_out_copy_i11_blk_n);
    assign proc_9_data_PIPO_blk[1] = 1'b0;
    assign proc_9_start_FIFO_blk[1] = 1'b0;
    assign proc_9_TLF_FIFO_blk[1] = 1'b0;
    assign proc_9_input_sync_blk[1] = 1'b0;
    assign proc_9_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_9[1] = dl_detect_out ? proc_dep_vld_vec_9_reg[1] : (proc_9_data_FIFO_blk[1] | proc_9_data_PIPO_blk[1] | proc_9_start_FIFO_blk[1] | proc_9_TLF_FIFO_blk[1] | proc_9_input_sync_blk[1] | proc_9_output_sync_blk[1]);
    assign proc_9_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_copy2_36_1_4096_4096_U0.grp_top_strm_copy2_36_1_4096_4096_Pipeline_cols_loop_fu_76.strm_stat_awb_in_i12_blk_n);
    assign proc_9_data_PIPO_blk[2] = 1'b0;
    assign proc_9_start_FIFO_blk[2] = 1'b0;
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
    assign in_chan_dep_vld_vec_9[0] = dep_chan_vld_8_9;
    assign in_chan_dep_data_vec_9[32 : 0] = dep_chan_data_8_9;
    assign token_in_vec_9[0] = token_8_9;
    assign in_chan_dep_vld_vec_9[1] = dep_chan_vld_10_9;
    assign in_chan_dep_data_vec_9[65 : 33] = dep_chan_data_10_9;
    assign token_in_vec_9[1] = token_10_9;
    assign in_chan_dep_vld_vec_9[2] = dep_chan_vld_11_9;
    assign in_chan_dep_data_vec_9[98 : 66] = dep_chan_data_11_9;
    assign token_in_vec_9[2] = token_11_9;
    assign dep_chan_vld_9_8 = out_chan_dep_vld_vec_9[0];
    assign dep_chan_data_9_8 = out_chan_dep_data_9;
    assign token_9_8 = token_out_vec_9[0];
    assign dep_chan_vld_9_11 = out_chan_dep_vld_vec_9[1];
    assign dep_chan_data_9_11 = out_chan_dep_data_9;
    assign token_9_11 = token_out_vec_9[1];
    assign dep_chan_vld_9_10 = out_chan_dep_vld_vec_9[2];
    assign dep_chan_data_9_10 = out_chan_dep_data_9;
    assign token_9_10 = token_out_vec_9[2];

    // Process: grp_top_pipeline_fu_456.top_stat_awb_i_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 10, 14, 14) cisp_lite_hls_deadlock_detect_unit_10 (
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

    assign proc_10_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_stat_awb_i_U0.grp_top_strm_null_36_1_4096_4096_s_fu_70.grp_top_strm_null_36_1_4096_4096_Pipeline_cols_loop_fu_62.strm_stat_awb_in_i12_blk_n);
    assign proc_10_data_PIPO_blk[0] = 1'b0;
    assign proc_10_start_FIFO_blk[0] = 1'b0;
    assign proc_10_TLF_FIFO_blk[0] = 1'b0;
    assign proc_10_input_sync_blk[0] = 1'b0;
    assign proc_10_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_10[0] = dl_detect_out ? proc_dep_vld_vec_10_reg[0] : (proc_10_data_FIFO_blk[0] | proc_10_data_PIPO_blk[0] | proc_10_start_FIFO_blk[0] | proc_10_TLF_FIFO_blk[0] | proc_10_input_sync_blk[0] | proc_10_output_sync_blk[0]);
    assign proc_10_data_FIFO_blk[1] = 1'b0;
    assign proc_10_data_PIPO_blk[1] = 1'b0;
    assign proc_10_start_FIFO_blk[1] = 1'b0;
    assign proc_10_TLF_FIFO_blk[1] = 1'b0;
    assign proc_10_input_sync_blk[1] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready);
    assign proc_10_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_10[1] = dl_detect_out ? proc_dep_vld_vec_10_reg[1] : (proc_10_data_FIFO_blk[1] | proc_10_data_PIPO_blk[1] | proc_10_start_FIFO_blk[1] | proc_10_TLF_FIFO_blk[1] | proc_10_input_sync_blk[1] | proc_10_output_sync_blk[1]);
    assign proc_10_data_FIFO_blk[2] = 1'b0;
    assign proc_10_data_PIPO_blk[2] = 1'b0;
    assign proc_10_start_FIFO_blk[2] = 1'b0;
    assign proc_10_TLF_FIFO_blk[2] = 1'b0;
    assign proc_10_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_10_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_10[2] = dl_detect_out ? proc_dep_vld_vec_10_reg[2] : (proc_10_data_FIFO_blk[2] | proc_10_data_PIPO_blk[2] | proc_10_start_FIFO_blk[2] | proc_10_TLF_FIFO_blk[2] | proc_10_input_sync_blk[2] | proc_10_output_sync_blk[2]);
    assign proc_10_data_FIFO_blk[3] = 1'b0;
    assign proc_10_data_PIPO_blk[3] = 1'b0;
    assign proc_10_start_FIFO_blk[3] = 1'b0;
    assign proc_10_TLF_FIFO_blk[3] = 1'b0;
    assign proc_10_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_10_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_10[3] = dl_detect_out ? proc_dep_vld_vec_10_reg[3] : (proc_10_data_FIFO_blk[3] | proc_10_data_PIPO_blk[3] | proc_10_start_FIFO_blk[3] | proc_10_TLF_FIFO_blk[3] | proc_10_input_sync_blk[3] | proc_10_output_sync_blk[3]);
    assign proc_10_data_FIFO_blk[4] = 1'b0;
    assign proc_10_data_PIPO_blk[4] = 1'b0;
    assign proc_10_start_FIFO_blk[4] = 1'b0;
    assign proc_10_TLF_FIFO_blk[4] = 1'b0;
    assign proc_10_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_10_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_10[4] = dl_detect_out ? proc_dep_vld_vec_10_reg[4] : (proc_10_data_FIFO_blk[4] | proc_10_data_PIPO_blk[4] | proc_10_start_FIFO_blk[4] | proc_10_TLF_FIFO_blk[4] | proc_10_input_sync_blk[4] | proc_10_output_sync_blk[4]);
    assign proc_10_data_FIFO_blk[5] = 1'b0;
    assign proc_10_data_PIPO_blk[5] = 1'b0;
    assign proc_10_start_FIFO_blk[5] = 1'b0;
    assign proc_10_TLF_FIFO_blk[5] = 1'b0;
    assign proc_10_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_10_output_sync_blk[5] = 1'b0 | (ap_done_reg_1 & grp_top_pipeline_fu_456.top_stat_awb_i_U0.ap_done & ~grp_top_pipeline_fu_456.top_stat_ae_i_U0.ap_done);
    assign proc_dep_vld_vec_10[5] = dl_detect_out ? proc_dep_vld_vec_10_reg[5] : (proc_10_data_FIFO_blk[5] | proc_10_data_PIPO_blk[5] | proc_10_start_FIFO_blk[5] | proc_10_TLF_FIFO_blk[5] | proc_10_input_sync_blk[5] | proc_10_output_sync_blk[5]);
    assign proc_10_data_FIFO_blk[6] = 1'b0;
    assign proc_10_data_PIPO_blk[6] = 1'b0;
    assign proc_10_start_FIFO_blk[6] = 1'b0;
    assign proc_10_TLF_FIFO_blk[6] = 1'b0;
    assign proc_10_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_10_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_10[6] = dl_detect_out ? proc_dep_vld_vec_10_reg[6] : (proc_10_data_FIFO_blk[6] | proc_10_data_PIPO_blk[6] | proc_10_start_FIFO_blk[6] | proc_10_TLF_FIFO_blk[6] | proc_10_input_sync_blk[6] | proc_10_output_sync_blk[6]);
    assign proc_10_data_FIFO_blk[7] = 1'b0;
    assign proc_10_data_PIPO_blk[7] = 1'b0;
    assign proc_10_start_FIFO_blk[7] = 1'b0;
    assign proc_10_TLF_FIFO_blk[7] = 1'b0;
    assign proc_10_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_10_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_10[7] = dl_detect_out ? proc_dep_vld_vec_10_reg[7] : (proc_10_data_FIFO_blk[7] | proc_10_data_PIPO_blk[7] | proc_10_start_FIFO_blk[7] | proc_10_TLF_FIFO_blk[7] | proc_10_input_sync_blk[7] | proc_10_output_sync_blk[7]);
    assign proc_10_data_FIFO_blk[8] = 1'b0;
    assign proc_10_data_PIPO_blk[8] = 1'b0;
    assign proc_10_start_FIFO_blk[8] = 1'b0;
    assign proc_10_TLF_FIFO_blk[8] = 1'b0;
    assign proc_10_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_10_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_10[8] = dl_detect_out ? proc_dep_vld_vec_10_reg[8] : (proc_10_data_FIFO_blk[8] | proc_10_data_PIPO_blk[8] | proc_10_start_FIFO_blk[8] | proc_10_TLF_FIFO_blk[8] | proc_10_input_sync_blk[8] | proc_10_output_sync_blk[8]);
    assign proc_10_data_FIFO_blk[9] = 1'b0;
    assign proc_10_data_PIPO_blk[9] = 1'b0;
    assign proc_10_start_FIFO_blk[9] = 1'b0;
    assign proc_10_TLF_FIFO_blk[9] = 1'b0;
    assign proc_10_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_10_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_10[9] = dl_detect_out ? proc_dep_vld_vec_10_reg[9] : (proc_10_data_FIFO_blk[9] | proc_10_data_PIPO_blk[9] | proc_10_start_FIFO_blk[9] | proc_10_TLF_FIFO_blk[9] | proc_10_input_sync_blk[9] | proc_10_output_sync_blk[9]);
    assign proc_10_data_FIFO_blk[10] = 1'b0;
    assign proc_10_data_PIPO_blk[10] = 1'b0;
    assign proc_10_start_FIFO_blk[10] = 1'b0;
    assign proc_10_TLF_FIFO_blk[10] = 1'b0;
    assign proc_10_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_10_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_10[10] = dl_detect_out ? proc_dep_vld_vec_10_reg[10] : (proc_10_data_FIFO_blk[10] | proc_10_data_PIPO_blk[10] | proc_10_start_FIFO_blk[10] | proc_10_TLF_FIFO_blk[10] | proc_10_input_sync_blk[10] | proc_10_output_sync_blk[10]);
    assign proc_10_data_FIFO_blk[11] = 1'b0;
    assign proc_10_data_PIPO_blk[11] = 1'b0;
    assign proc_10_start_FIFO_blk[11] = 1'b0;
    assign proc_10_TLF_FIFO_blk[11] = 1'b0;
    assign proc_10_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_stat_awb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_10_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_10[11] = dl_detect_out ? proc_dep_vld_vec_10_reg[11] : (proc_10_data_FIFO_blk[11] | proc_10_data_PIPO_blk[11] | proc_10_start_FIFO_blk[11] | proc_10_TLF_FIFO_blk[11] | proc_10_input_sync_blk[11] | proc_10_output_sync_blk[11]);
    assign proc_10_data_FIFO_blk[12] = 1'b0;
    assign proc_10_data_PIPO_blk[12] = 1'b0;
    assign proc_10_start_FIFO_blk[12] = 1'b0;
    assign proc_10_TLF_FIFO_blk[12] = 1'b0;
    assign proc_10_input_sync_blk[12] = 1'b0;
    assign proc_10_output_sync_blk[12] = 1'b0 | (ap_done_reg_1 & grp_top_pipeline_fu_456.top_stat_awb_i_U0.ap_done & ~grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_U0.ap_done);
    assign proc_dep_vld_vec_10[12] = dl_detect_out ? proc_dep_vld_vec_10_reg[12] : (proc_10_data_FIFO_blk[12] | proc_10_data_PIPO_blk[12] | proc_10_start_FIFO_blk[12] | proc_10_TLF_FIFO_blk[12] | proc_10_input_sync_blk[12] | proc_10_output_sync_blk[12]);
    assign proc_10_data_FIFO_blk[13] = 1'b0;
    assign proc_10_data_PIPO_blk[13] = 1'b0;
    assign proc_10_start_FIFO_blk[13] = 1'b0;
    assign proc_10_TLF_FIFO_blk[13] = 1'b0;
    assign proc_10_input_sync_blk[13] = 1'b0;
    assign proc_10_output_sync_blk[13] = 1'b0 | (ap_done_reg_1 & grp_top_pipeline_fu_456.top_stat_awb_i_U0.ap_done & ~grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_6_U0.ap_done);
    assign proc_dep_vld_vec_10[13] = dl_detect_out ? proc_dep_vld_vec_10_reg[13] : (proc_10_data_FIFO_blk[13] | proc_10_data_PIPO_blk[13] | proc_10_start_FIFO_blk[13] | proc_10_TLF_FIFO_blk[13] | proc_10_input_sync_blk[13] | proc_10_output_sync_blk[13]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_10_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_10_reg <= proc_dep_vld_vec_10;
        end
    end
    assign in_chan_dep_vld_vec_10[0] = dep_chan_vld_0_10;
    assign in_chan_dep_data_vec_10[32 : 0] = dep_chan_data_0_10;
    assign token_in_vec_10[0] = token_0_10;
    assign in_chan_dep_vld_vec_10[1] = dep_chan_vld_1_10;
    assign in_chan_dep_data_vec_10[65 : 33] = dep_chan_data_1_10;
    assign token_in_vec_10[1] = token_1_10;
    assign in_chan_dep_vld_vec_10[2] = dep_chan_vld_3_10;
    assign in_chan_dep_data_vec_10[98 : 66] = dep_chan_data_3_10;
    assign token_in_vec_10[2] = token_3_10;
    assign in_chan_dep_vld_vec_10[3] = dep_chan_vld_4_10;
    assign in_chan_dep_data_vec_10[131 : 99] = dep_chan_data_4_10;
    assign token_in_vec_10[3] = token_4_10;
    assign in_chan_dep_vld_vec_10[4] = dep_chan_vld_7_10;
    assign in_chan_dep_data_vec_10[164 : 132] = dep_chan_data_7_10;
    assign token_in_vec_10[4] = token_7_10;
    assign in_chan_dep_vld_vec_10[5] = dep_chan_vld_9_10;
    assign in_chan_dep_data_vec_10[197 : 165] = dep_chan_data_9_10;
    assign token_in_vec_10[5] = token_9_10;
    assign in_chan_dep_vld_vec_10[6] = dep_chan_vld_11_10;
    assign in_chan_dep_data_vec_10[230 : 198] = dep_chan_data_11_10;
    assign token_in_vec_10[6] = token_11_10;
    assign in_chan_dep_vld_vec_10[7] = dep_chan_vld_12_10;
    assign in_chan_dep_data_vec_10[263 : 231] = dep_chan_data_12_10;
    assign token_in_vec_10[7] = token_12_10;
    assign in_chan_dep_vld_vec_10[8] = dep_chan_vld_13_10;
    assign in_chan_dep_data_vec_10[296 : 264] = dep_chan_data_13_10;
    assign token_in_vec_10[8] = token_13_10;
    assign in_chan_dep_vld_vec_10[9] = dep_chan_vld_17_10;
    assign in_chan_dep_data_vec_10[329 : 297] = dep_chan_data_17_10;
    assign token_in_vec_10[9] = token_17_10;
    assign in_chan_dep_vld_vec_10[10] = dep_chan_vld_24_10;
    assign in_chan_dep_data_vec_10[362 : 330] = dep_chan_data_24_10;
    assign token_in_vec_10[10] = token_24_10;
    assign in_chan_dep_vld_vec_10[11] = dep_chan_vld_28_10;
    assign in_chan_dep_data_vec_10[395 : 363] = dep_chan_data_28_10;
    assign token_in_vec_10[11] = token_28_10;
    assign in_chan_dep_vld_vec_10[12] = dep_chan_vld_31_10;
    assign in_chan_dep_data_vec_10[428 : 396] = dep_chan_data_31_10;
    assign token_in_vec_10[12] = token_31_10;
    assign in_chan_dep_vld_vec_10[13] = dep_chan_vld_32_10;
    assign in_chan_dep_data_vec_10[461 : 429] = dep_chan_data_32_10;
    assign token_in_vec_10[13] = token_32_10;
    assign dep_chan_vld_10_9 = out_chan_dep_vld_vec_10[0];
    assign dep_chan_data_10_9 = out_chan_dep_data_10;
    assign token_10_9 = token_out_vec_10[0];
    assign dep_chan_vld_10_0 = out_chan_dep_vld_vec_10[1];
    assign dep_chan_data_10_0 = out_chan_dep_data_10;
    assign token_10_0 = token_out_vec_10[1];
    assign dep_chan_vld_10_1 = out_chan_dep_vld_vec_10[2];
    assign dep_chan_data_10_1 = out_chan_dep_data_10;
    assign token_10_1 = token_out_vec_10[2];
    assign dep_chan_vld_10_3 = out_chan_dep_vld_vec_10[3];
    assign dep_chan_data_10_3 = out_chan_dep_data_10;
    assign token_10_3 = token_out_vec_10[3];
    assign dep_chan_vld_10_4 = out_chan_dep_vld_vec_10[4];
    assign dep_chan_data_10_4 = out_chan_dep_data_10;
    assign token_10_4 = token_out_vec_10[4];
    assign dep_chan_vld_10_7 = out_chan_dep_vld_vec_10[5];
    assign dep_chan_data_10_7 = out_chan_dep_data_10;
    assign token_10_7 = token_out_vec_10[5];
    assign dep_chan_vld_10_11 = out_chan_dep_vld_vec_10[6];
    assign dep_chan_data_10_11 = out_chan_dep_data_10;
    assign token_10_11 = token_out_vec_10[6];
    assign dep_chan_vld_10_12 = out_chan_dep_vld_vec_10[7];
    assign dep_chan_data_10_12 = out_chan_dep_data_10;
    assign token_10_12 = token_out_vec_10[7];
    assign dep_chan_vld_10_13 = out_chan_dep_vld_vec_10[8];
    assign dep_chan_data_10_13 = out_chan_dep_data_10;
    assign token_10_13 = token_out_vec_10[8];
    assign dep_chan_vld_10_17 = out_chan_dep_vld_vec_10[9];
    assign dep_chan_data_10_17 = out_chan_dep_data_10;
    assign token_10_17 = token_out_vec_10[9];
    assign dep_chan_vld_10_24 = out_chan_dep_vld_vec_10[10];
    assign dep_chan_data_10_24 = out_chan_dep_data_10;
    assign token_10_24 = token_out_vec_10[10];
    assign dep_chan_vld_10_28 = out_chan_dep_vld_vec_10[11];
    assign dep_chan_data_10_28 = out_chan_dep_data_10;
    assign token_10_28 = token_out_vec_10[11];
    assign dep_chan_vld_10_31 = out_chan_dep_vld_vec_10[12];
    assign dep_chan_data_10_31 = out_chan_dep_data_10;
    assign token_10_31 = token_out_vec_10[12];
    assign dep_chan_vld_10_32 = out_chan_dep_vld_vec_10[13];
    assign dep_chan_data_10_32 = out_chan_dep_data_10;
    assign token_10_32 = token_out_vec_10[13];

    // Process: grp_top_pipeline_fu_456.top_wb_i_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 11, 12, 12) cisp_lite_hls_deadlock_detect_unit_11 (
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

    assign proc_11_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_wb_i_U0.grp_top_strm_copy_36_1_4096_4096_s_fu_64.grp_top_strm_copy_36_1_4096_4096_Pipeline_cols_loop_fu_64.strm_ccm_out_i142_blk_n);
    assign proc_11_data_PIPO_blk[0] = 1'b0;
    assign proc_11_start_FIFO_blk[0] = 1'b0;
    assign proc_11_TLF_FIFO_blk[0] = 1'b0;
    assign proc_11_input_sync_blk[0] = 1'b0;
    assign proc_11_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_11[0] = dl_detect_out ? proc_dep_vld_vec_11_reg[0] : (proc_11_data_FIFO_blk[0] | proc_11_data_PIPO_blk[0] | proc_11_start_FIFO_blk[0] | proc_11_TLF_FIFO_blk[0] | proc_11_input_sync_blk[0] | proc_11_output_sync_blk[0]);
    assign proc_11_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_wb_i_U0.grp_top_strm_copy_36_1_4096_4096_s_fu_64.grp_top_strm_copy_36_1_4096_4096_Pipeline_cols_loop_fu_64.strm_gamma_out_i15_blk_n);
    assign proc_11_data_PIPO_blk[1] = 1'b0;
    assign proc_11_start_FIFO_blk[1] = 1'b0;
    assign proc_11_TLF_FIFO_blk[1] = 1'b0;
    assign proc_11_input_sync_blk[1] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_11_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_11[1] = dl_detect_out ? proc_dep_vld_vec_11_reg[1] : (proc_11_data_FIFO_blk[1] | proc_11_data_PIPO_blk[1] | proc_11_start_FIFO_blk[1] | proc_11_TLF_FIFO_blk[1] | proc_11_input_sync_blk[1] | proc_11_output_sync_blk[1]);
    assign proc_11_data_FIFO_blk[2] = 1'b0;
    assign proc_11_data_PIPO_blk[2] = 1'b0;
    assign proc_11_start_FIFO_blk[2] = 1'b0;
    assign proc_11_TLF_FIFO_blk[2] = 1'b0;
    assign proc_11_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready);
    assign proc_11_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_11[2] = dl_detect_out ? proc_dep_vld_vec_11_reg[2] : (proc_11_data_FIFO_blk[2] | proc_11_data_PIPO_blk[2] | proc_11_start_FIFO_blk[2] | proc_11_TLF_FIFO_blk[2] | proc_11_input_sync_blk[2] | proc_11_output_sync_blk[2]);
    assign proc_11_data_FIFO_blk[3] = 1'b0;
    assign proc_11_data_PIPO_blk[3] = 1'b0;
    assign proc_11_start_FIFO_blk[3] = 1'b0;
    assign proc_11_TLF_FIFO_blk[3] = 1'b0;
    assign proc_11_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_11_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_11[3] = dl_detect_out ? proc_dep_vld_vec_11_reg[3] : (proc_11_data_FIFO_blk[3] | proc_11_data_PIPO_blk[3] | proc_11_start_FIFO_blk[3] | proc_11_TLF_FIFO_blk[3] | proc_11_input_sync_blk[3] | proc_11_output_sync_blk[3]);
    assign proc_11_data_FIFO_blk[4] = 1'b0;
    assign proc_11_data_PIPO_blk[4] = 1'b0;
    assign proc_11_start_FIFO_blk[4] = 1'b0;
    assign proc_11_TLF_FIFO_blk[4] = 1'b0;
    assign proc_11_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_11_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_11[4] = dl_detect_out ? proc_dep_vld_vec_11_reg[4] : (proc_11_data_FIFO_blk[4] | proc_11_data_PIPO_blk[4] | proc_11_start_FIFO_blk[4] | proc_11_TLF_FIFO_blk[4] | proc_11_input_sync_blk[4] | proc_11_output_sync_blk[4]);
    assign proc_11_data_FIFO_blk[5] = 1'b0;
    assign proc_11_data_PIPO_blk[5] = 1'b0;
    assign proc_11_start_FIFO_blk[5] = 1'b0;
    assign proc_11_TLF_FIFO_blk[5] = 1'b0;
    assign proc_11_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_11_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_11[5] = dl_detect_out ? proc_dep_vld_vec_11_reg[5] : (proc_11_data_FIFO_blk[5] | proc_11_data_PIPO_blk[5] | proc_11_start_FIFO_blk[5] | proc_11_TLF_FIFO_blk[5] | proc_11_input_sync_blk[5] | proc_11_output_sync_blk[5]);
    assign proc_11_data_FIFO_blk[6] = 1'b0;
    assign proc_11_data_PIPO_blk[6] = 1'b0;
    assign proc_11_start_FIFO_blk[6] = 1'b0;
    assign proc_11_TLF_FIFO_blk[6] = 1'b0;
    assign proc_11_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_11_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_11[6] = dl_detect_out ? proc_dep_vld_vec_11_reg[6] : (proc_11_data_FIFO_blk[6] | proc_11_data_PIPO_blk[6] | proc_11_start_FIFO_blk[6] | proc_11_TLF_FIFO_blk[6] | proc_11_input_sync_blk[6] | proc_11_output_sync_blk[6]);
    assign proc_11_data_FIFO_blk[7] = 1'b0;
    assign proc_11_data_PIPO_blk[7] = 1'b0;
    assign proc_11_start_FIFO_blk[7] = 1'b0;
    assign proc_11_TLF_FIFO_blk[7] = 1'b0;
    assign proc_11_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_11_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_11[7] = dl_detect_out ? proc_dep_vld_vec_11_reg[7] : (proc_11_data_FIFO_blk[7] | proc_11_data_PIPO_blk[7] | proc_11_start_FIFO_blk[7] | proc_11_TLF_FIFO_blk[7] | proc_11_input_sync_blk[7] | proc_11_output_sync_blk[7]);
    assign proc_11_data_FIFO_blk[8] = 1'b0;
    assign proc_11_data_PIPO_blk[8] = 1'b0;
    assign proc_11_start_FIFO_blk[8] = 1'b0;
    assign proc_11_TLF_FIFO_blk[8] = 1'b0;
    assign proc_11_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_11_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_11[8] = dl_detect_out ? proc_dep_vld_vec_11_reg[8] : (proc_11_data_FIFO_blk[8] | proc_11_data_PIPO_blk[8] | proc_11_start_FIFO_blk[8] | proc_11_TLF_FIFO_blk[8] | proc_11_input_sync_blk[8] | proc_11_output_sync_blk[8]);
    assign proc_11_data_FIFO_blk[9] = 1'b0;
    assign proc_11_data_PIPO_blk[9] = 1'b0;
    assign proc_11_start_FIFO_blk[9] = 1'b0;
    assign proc_11_TLF_FIFO_blk[9] = 1'b0;
    assign proc_11_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_11_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_11[9] = dl_detect_out ? proc_dep_vld_vec_11_reg[9] : (proc_11_data_FIFO_blk[9] | proc_11_data_PIPO_blk[9] | proc_11_start_FIFO_blk[9] | proc_11_TLF_FIFO_blk[9] | proc_11_input_sync_blk[9] | proc_11_output_sync_blk[9]);
    assign proc_11_data_FIFO_blk[10] = 1'b0;
    assign proc_11_data_PIPO_blk[10] = 1'b0;
    assign proc_11_start_FIFO_blk[10] = 1'b0;
    assign proc_11_TLF_FIFO_blk[10] = 1'b0;
    assign proc_11_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_11_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_11[10] = dl_detect_out ? proc_dep_vld_vec_11_reg[10] : (proc_11_data_FIFO_blk[10] | proc_11_data_PIPO_blk[10] | proc_11_start_FIFO_blk[10] | proc_11_TLF_FIFO_blk[10] | proc_11_input_sync_blk[10] | proc_11_output_sync_blk[10]);
    assign proc_11_data_FIFO_blk[11] = 1'b0;
    assign proc_11_data_PIPO_blk[11] = 1'b0;
    assign proc_11_start_FIFO_blk[11] = 1'b0;
    assign proc_11_TLF_FIFO_blk[11] = 1'b0;
    assign proc_11_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready & grp_top_pipeline_fu_456.top_wb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_11_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_11[11] = dl_detect_out ? proc_dep_vld_vec_11_reg[11] : (proc_11_data_FIFO_blk[11] | proc_11_data_PIPO_blk[11] | proc_11_start_FIFO_blk[11] | proc_11_TLF_FIFO_blk[11] | proc_11_input_sync_blk[11] | proc_11_output_sync_blk[11]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_11_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_11_reg <= proc_dep_vld_vec_11;
        end
    end
    assign in_chan_dep_vld_vec_11[0] = dep_chan_vld_0_11;
    assign in_chan_dep_data_vec_11[32 : 0] = dep_chan_data_0_11;
    assign token_in_vec_11[0] = token_0_11;
    assign in_chan_dep_vld_vec_11[1] = dep_chan_vld_1_11;
    assign in_chan_dep_data_vec_11[65 : 33] = dep_chan_data_1_11;
    assign token_in_vec_11[1] = token_1_11;
    assign in_chan_dep_vld_vec_11[2] = dep_chan_vld_3_11;
    assign in_chan_dep_data_vec_11[98 : 66] = dep_chan_data_3_11;
    assign token_in_vec_11[2] = token_3_11;
    assign in_chan_dep_vld_vec_11[3] = dep_chan_vld_4_11;
    assign in_chan_dep_data_vec_11[131 : 99] = dep_chan_data_4_11;
    assign token_in_vec_11[3] = token_4_11;
    assign in_chan_dep_vld_vec_11[4] = dep_chan_vld_7_11;
    assign in_chan_dep_data_vec_11[164 : 132] = dep_chan_data_7_11;
    assign token_in_vec_11[4] = token_7_11;
    assign in_chan_dep_vld_vec_11[5] = dep_chan_vld_9_11;
    assign in_chan_dep_data_vec_11[197 : 165] = dep_chan_data_9_11;
    assign token_in_vec_11[5] = token_9_11;
    assign in_chan_dep_vld_vec_11[6] = dep_chan_vld_10_11;
    assign in_chan_dep_data_vec_11[230 : 198] = dep_chan_data_10_11;
    assign token_in_vec_11[6] = token_10_11;
    assign in_chan_dep_vld_vec_11[7] = dep_chan_vld_12_11;
    assign in_chan_dep_data_vec_11[263 : 231] = dep_chan_data_12_11;
    assign token_in_vec_11[7] = token_12_11;
    assign in_chan_dep_vld_vec_11[8] = dep_chan_vld_13_11;
    assign in_chan_dep_data_vec_11[296 : 264] = dep_chan_data_13_11;
    assign token_in_vec_11[8] = token_13_11;
    assign in_chan_dep_vld_vec_11[9] = dep_chan_vld_17_11;
    assign in_chan_dep_data_vec_11[329 : 297] = dep_chan_data_17_11;
    assign token_in_vec_11[9] = token_17_11;
    assign in_chan_dep_vld_vec_11[10] = dep_chan_vld_24_11;
    assign in_chan_dep_data_vec_11[362 : 330] = dep_chan_data_24_11;
    assign token_in_vec_11[10] = token_24_11;
    assign in_chan_dep_vld_vec_11[11] = dep_chan_vld_28_11;
    assign in_chan_dep_data_vec_11[395 : 363] = dep_chan_data_28_11;
    assign token_in_vec_11[11] = token_28_11;
    assign dep_chan_vld_11_9 = out_chan_dep_vld_vec_11[0];
    assign dep_chan_data_11_9 = out_chan_dep_data_11;
    assign token_11_9 = token_out_vec_11[0];
    assign dep_chan_vld_11_12 = out_chan_dep_vld_vec_11[1];
    assign dep_chan_data_11_12 = out_chan_dep_data_11;
    assign token_11_12 = token_out_vec_11[1];
    assign dep_chan_vld_11_0 = out_chan_dep_vld_vec_11[2];
    assign dep_chan_data_11_0 = out_chan_dep_data_11;
    assign token_11_0 = token_out_vec_11[2];
    assign dep_chan_vld_11_1 = out_chan_dep_vld_vec_11[3];
    assign dep_chan_data_11_1 = out_chan_dep_data_11;
    assign token_11_1 = token_out_vec_11[3];
    assign dep_chan_vld_11_3 = out_chan_dep_vld_vec_11[4];
    assign dep_chan_data_11_3 = out_chan_dep_data_11;
    assign token_11_3 = token_out_vec_11[4];
    assign dep_chan_vld_11_4 = out_chan_dep_vld_vec_11[5];
    assign dep_chan_data_11_4 = out_chan_dep_data_11;
    assign token_11_4 = token_out_vec_11[5];
    assign dep_chan_vld_11_7 = out_chan_dep_vld_vec_11[6];
    assign dep_chan_data_11_7 = out_chan_dep_data_11;
    assign token_11_7 = token_out_vec_11[6];
    assign dep_chan_vld_11_10 = out_chan_dep_vld_vec_11[7];
    assign dep_chan_data_11_10 = out_chan_dep_data_11;
    assign token_11_10 = token_out_vec_11[7];
    assign dep_chan_vld_11_13 = out_chan_dep_vld_vec_11[8];
    assign dep_chan_data_11_13 = out_chan_dep_data_11;
    assign token_11_13 = token_out_vec_11[8];
    assign dep_chan_vld_11_17 = out_chan_dep_vld_vec_11[9];
    assign dep_chan_data_11_17 = out_chan_dep_data_11;
    assign token_11_17 = token_out_vec_11[9];
    assign dep_chan_vld_11_24 = out_chan_dep_vld_vec_11[10];
    assign dep_chan_data_11_24 = out_chan_dep_data_11;
    assign token_11_24 = token_out_vec_11[10];
    assign dep_chan_vld_11_28 = out_chan_dep_vld_vec_11[11];
    assign dep_chan_data_11_28 = out_chan_dep_data_11;
    assign token_11_28 = token_out_vec_11[11];

    // Process: grp_top_pipeline_fu_456.top_ccm_i_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 12, 11, 11) cisp_lite_hls_deadlock_detect_unit_12 (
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

    assign proc_12_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_ccm_i_U0.grp_cisp_ccm_12_1_4096_4096_s_fu_78.grp_cisp_ccm_12_1_4096_4096_Pipeline_cols_loop_fu_154.strm_wb_out_i13_blk_n);
    assign proc_12_data_PIPO_blk[0] = 1'b0;
    assign proc_12_start_FIFO_blk[0] = 1'b0;
    assign proc_12_TLF_FIFO_blk[0] = 1'b0;
    assign proc_12_input_sync_blk[0] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_12_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_12[0] = dl_detect_out ? proc_dep_vld_vec_12_reg[0] : (proc_12_data_FIFO_blk[0] | proc_12_data_PIPO_blk[0] | proc_12_start_FIFO_blk[0] | proc_12_TLF_FIFO_blk[0] | proc_12_input_sync_blk[0] | proc_12_output_sync_blk[0]);
    assign proc_12_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_ccm_i_U0.grp_cisp_ccm_12_1_4096_4096_s_fu_78.grp_cisp_ccm_12_1_4096_4096_Pipeline_cols_loop_fu_154.strm_ccm_out_i14_blk_n);
    assign proc_12_data_PIPO_blk[1] = 1'b0;
    assign proc_12_start_FIFO_blk[1] = 1'b0;
    assign proc_12_TLF_FIFO_blk[1] = 1'b0;
    assign proc_12_input_sync_blk[1] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_12_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_12[1] = dl_detect_out ? proc_dep_vld_vec_12_reg[1] : (proc_12_data_FIFO_blk[1] | proc_12_data_PIPO_blk[1] | proc_12_start_FIFO_blk[1] | proc_12_TLF_FIFO_blk[1] | proc_12_input_sync_blk[1] | proc_12_output_sync_blk[1]);
    assign proc_12_data_FIFO_blk[2] = 1'b0;
    assign proc_12_data_PIPO_blk[2] = 1'b0;
    assign proc_12_start_FIFO_blk[2] = 1'b0;
    assign proc_12_TLF_FIFO_blk[2] = 1'b0;
    assign proc_12_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready);
    assign proc_12_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_12[2] = dl_detect_out ? proc_dep_vld_vec_12_reg[2] : (proc_12_data_FIFO_blk[2] | proc_12_data_PIPO_blk[2] | proc_12_start_FIFO_blk[2] | proc_12_TLF_FIFO_blk[2] | proc_12_input_sync_blk[2] | proc_12_output_sync_blk[2]);
    assign proc_12_data_FIFO_blk[3] = 1'b0;
    assign proc_12_data_PIPO_blk[3] = 1'b0;
    assign proc_12_start_FIFO_blk[3] = 1'b0;
    assign proc_12_TLF_FIFO_blk[3] = 1'b0;
    assign proc_12_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_12_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_12[3] = dl_detect_out ? proc_dep_vld_vec_12_reg[3] : (proc_12_data_FIFO_blk[3] | proc_12_data_PIPO_blk[3] | proc_12_start_FIFO_blk[3] | proc_12_TLF_FIFO_blk[3] | proc_12_input_sync_blk[3] | proc_12_output_sync_blk[3]);
    assign proc_12_data_FIFO_blk[4] = 1'b0;
    assign proc_12_data_PIPO_blk[4] = 1'b0;
    assign proc_12_start_FIFO_blk[4] = 1'b0;
    assign proc_12_TLF_FIFO_blk[4] = 1'b0;
    assign proc_12_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_12_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_12[4] = dl_detect_out ? proc_dep_vld_vec_12_reg[4] : (proc_12_data_FIFO_blk[4] | proc_12_data_PIPO_blk[4] | proc_12_start_FIFO_blk[4] | proc_12_TLF_FIFO_blk[4] | proc_12_input_sync_blk[4] | proc_12_output_sync_blk[4]);
    assign proc_12_data_FIFO_blk[5] = 1'b0;
    assign proc_12_data_PIPO_blk[5] = 1'b0;
    assign proc_12_start_FIFO_blk[5] = 1'b0;
    assign proc_12_TLF_FIFO_blk[5] = 1'b0;
    assign proc_12_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_12_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_12[5] = dl_detect_out ? proc_dep_vld_vec_12_reg[5] : (proc_12_data_FIFO_blk[5] | proc_12_data_PIPO_blk[5] | proc_12_start_FIFO_blk[5] | proc_12_TLF_FIFO_blk[5] | proc_12_input_sync_blk[5] | proc_12_output_sync_blk[5]);
    assign proc_12_data_FIFO_blk[6] = 1'b0;
    assign proc_12_data_PIPO_blk[6] = 1'b0;
    assign proc_12_start_FIFO_blk[6] = 1'b0;
    assign proc_12_TLF_FIFO_blk[6] = 1'b0;
    assign proc_12_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_12_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_12[6] = dl_detect_out ? proc_dep_vld_vec_12_reg[6] : (proc_12_data_FIFO_blk[6] | proc_12_data_PIPO_blk[6] | proc_12_start_FIFO_blk[6] | proc_12_TLF_FIFO_blk[6] | proc_12_input_sync_blk[6] | proc_12_output_sync_blk[6]);
    assign proc_12_data_FIFO_blk[7] = 1'b0;
    assign proc_12_data_PIPO_blk[7] = 1'b0;
    assign proc_12_start_FIFO_blk[7] = 1'b0;
    assign proc_12_TLF_FIFO_blk[7] = 1'b0;
    assign proc_12_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_12_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_12[7] = dl_detect_out ? proc_dep_vld_vec_12_reg[7] : (proc_12_data_FIFO_blk[7] | proc_12_data_PIPO_blk[7] | proc_12_start_FIFO_blk[7] | proc_12_TLF_FIFO_blk[7] | proc_12_input_sync_blk[7] | proc_12_output_sync_blk[7]);
    assign proc_12_data_FIFO_blk[8] = 1'b0;
    assign proc_12_data_PIPO_blk[8] = 1'b0;
    assign proc_12_start_FIFO_blk[8] = 1'b0;
    assign proc_12_TLF_FIFO_blk[8] = 1'b0;
    assign proc_12_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_12_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_12[8] = dl_detect_out ? proc_dep_vld_vec_12_reg[8] : (proc_12_data_FIFO_blk[8] | proc_12_data_PIPO_blk[8] | proc_12_start_FIFO_blk[8] | proc_12_TLF_FIFO_blk[8] | proc_12_input_sync_blk[8] | proc_12_output_sync_blk[8]);
    assign proc_12_data_FIFO_blk[9] = 1'b0;
    assign proc_12_data_PIPO_blk[9] = 1'b0;
    assign proc_12_start_FIFO_blk[9] = 1'b0;
    assign proc_12_TLF_FIFO_blk[9] = 1'b0;
    assign proc_12_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_12_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_12[9] = dl_detect_out ? proc_dep_vld_vec_12_reg[9] : (proc_12_data_FIFO_blk[9] | proc_12_data_PIPO_blk[9] | proc_12_start_FIFO_blk[9] | proc_12_TLF_FIFO_blk[9] | proc_12_input_sync_blk[9] | proc_12_output_sync_blk[9]);
    assign proc_12_data_FIFO_blk[10] = 1'b0;
    assign proc_12_data_PIPO_blk[10] = 1'b0;
    assign proc_12_start_FIFO_blk[10] = 1'b0;
    assign proc_12_TLF_FIFO_blk[10] = 1'b0;
    assign proc_12_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ccm_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_12_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_12[10] = dl_detect_out ? proc_dep_vld_vec_12_reg[10] : (proc_12_data_FIFO_blk[10] | proc_12_data_PIPO_blk[10] | proc_12_start_FIFO_blk[10] | proc_12_TLF_FIFO_blk[10] | proc_12_input_sync_blk[10] | proc_12_output_sync_blk[10]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_12_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_12_reg <= proc_dep_vld_vec_12;
        end
    end
    assign in_chan_dep_vld_vec_12[0] = dep_chan_vld_0_12;
    assign in_chan_dep_data_vec_12[32 : 0] = dep_chan_data_0_12;
    assign token_in_vec_12[0] = token_0_12;
    assign in_chan_dep_vld_vec_12[1] = dep_chan_vld_1_12;
    assign in_chan_dep_data_vec_12[65 : 33] = dep_chan_data_1_12;
    assign token_in_vec_12[1] = token_1_12;
    assign in_chan_dep_vld_vec_12[2] = dep_chan_vld_3_12;
    assign in_chan_dep_data_vec_12[98 : 66] = dep_chan_data_3_12;
    assign token_in_vec_12[2] = token_3_12;
    assign in_chan_dep_vld_vec_12[3] = dep_chan_vld_4_12;
    assign in_chan_dep_data_vec_12[131 : 99] = dep_chan_data_4_12;
    assign token_in_vec_12[3] = token_4_12;
    assign in_chan_dep_vld_vec_12[4] = dep_chan_vld_7_12;
    assign in_chan_dep_data_vec_12[164 : 132] = dep_chan_data_7_12;
    assign token_in_vec_12[4] = token_7_12;
    assign in_chan_dep_vld_vec_12[5] = dep_chan_vld_10_12;
    assign in_chan_dep_data_vec_12[197 : 165] = dep_chan_data_10_12;
    assign token_in_vec_12[5] = token_10_12;
    assign in_chan_dep_vld_vec_12[6] = dep_chan_vld_11_12;
    assign in_chan_dep_data_vec_12[230 : 198] = dep_chan_data_11_12;
    assign token_in_vec_12[6] = token_11_12;
    assign in_chan_dep_vld_vec_12[7] = dep_chan_vld_13_12;
    assign in_chan_dep_data_vec_12[263 : 231] = dep_chan_data_13_12;
    assign token_in_vec_12[7] = token_13_12;
    assign in_chan_dep_vld_vec_12[8] = dep_chan_vld_17_12;
    assign in_chan_dep_data_vec_12[296 : 264] = dep_chan_data_17_12;
    assign token_in_vec_12[8] = token_17_12;
    assign in_chan_dep_vld_vec_12[9] = dep_chan_vld_24_12;
    assign in_chan_dep_data_vec_12[329 : 297] = dep_chan_data_24_12;
    assign token_in_vec_12[9] = token_24_12;
    assign in_chan_dep_vld_vec_12[10] = dep_chan_vld_28_12;
    assign in_chan_dep_data_vec_12[362 : 330] = dep_chan_data_28_12;
    assign token_in_vec_12[10] = token_28_12;
    assign dep_chan_vld_12_11 = out_chan_dep_vld_vec_12[0];
    assign dep_chan_data_12_11 = out_chan_dep_data_12;
    assign token_12_11 = token_out_vec_12[0];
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
    assign dep_chan_vld_12_7 = out_chan_dep_vld_vec_12[6];
    assign dep_chan_data_12_7 = out_chan_dep_data_12;
    assign token_12_7 = token_out_vec_12[6];
    assign dep_chan_vld_12_10 = out_chan_dep_vld_vec_12[7];
    assign dep_chan_data_12_10 = out_chan_dep_data_12;
    assign token_12_10 = token_out_vec_12[7];
    assign dep_chan_vld_12_17 = out_chan_dep_vld_vec_12[8];
    assign dep_chan_data_12_17 = out_chan_dep_data_12;
    assign token_12_17 = token_out_vec_12[8];
    assign dep_chan_vld_12_24 = out_chan_dep_vld_vec_12[9];
    assign dep_chan_data_12_24 = out_chan_dep_data_12;
    assign token_12_24 = token_out_vec_12[9];
    assign dep_chan_vld_12_28 = out_chan_dep_vld_vec_12[10];
    assign dep_chan_data_12_28 = out_chan_dep_data_12;
    assign token_12_28 = token_out_vec_12[10];

    // Process: grp_top_pipeline_fu_456.top_gamma_i_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 13, 13, 13) cisp_lite_hls_deadlock_detect_unit_13 (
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

    assign proc_13_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_gamma_i_U0.grp_top_strm_copy_36_1_4096_4096_s_fu_108.grp_top_strm_copy_36_1_4096_4096_Pipeline_cols_loop_fu_64.strm_ccm_out_i142_blk_n);
    assign proc_13_data_PIPO_blk[0] = 1'b0;
    assign proc_13_start_FIFO_blk[0] = 1'b0;
    assign proc_13_TLF_FIFO_blk[0] = 1'b0;
    assign proc_13_input_sync_blk[0] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_456.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_13_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_13[0] = dl_detect_out ? proc_dep_vld_vec_13_reg[0] : (proc_13_data_FIFO_blk[0] | proc_13_data_PIPO_blk[0] | proc_13_start_FIFO_blk[0] | proc_13_TLF_FIFO_blk[0] | proc_13_input_sync_blk[0] | proc_13_output_sync_blk[0]);
    assign proc_13_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_gamma_i_U0.grp_top_strm_copy_36_1_4096_4096_s_fu_108.grp_top_strm_copy_36_1_4096_4096_Pipeline_cols_loop_fu_64.strm_gamma_out_i15_blk_n) | (~grp_top_pipeline_fu_456.top_gamma_i_U0.width_c82_blk_n) | (~grp_top_pipeline_fu_456.top_gamma_i_U0.height_c96_blk_n);
    assign proc_13_data_PIPO_blk[1] = 1'b0;
    assign proc_13_start_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_strm_chn_bits_cut_12_8_1_4096_4096_U0_U.if_full_n & grp_top_pipeline_fu_456.top_gamma_i_U0.ap_start & ~grp_top_pipeline_fu_456.top_gamma_i_U0.real_start & (trans_in_cnt_4 == trans_out_cnt_4) & ~grp_top_pipeline_fu_456.start_for_top_strm_chn_bits_cut_12_8_1_4096_4096_U0_U.if_read);
    assign proc_13_TLF_FIFO_blk[1] = 1'b0;
    assign proc_13_input_sync_blk[1] = 1'b0;
    assign proc_13_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_13[1] = dl_detect_out ? proc_dep_vld_vec_13_reg[1] : (proc_13_data_FIFO_blk[1] | proc_13_data_PIPO_blk[1] | proc_13_start_FIFO_blk[1] | proc_13_TLF_FIFO_blk[1] | proc_13_input_sync_blk[1] | proc_13_output_sync_blk[1]);
    assign proc_13_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_gamma_i_U0.enable_c104_blk_n);
    assign proc_13_data_PIPO_blk[2] = 1'b0;
    assign proc_13_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_csc_i_U0_U.if_full_n & grp_top_pipeline_fu_456.top_gamma_i_U0.ap_start & ~grp_top_pipeline_fu_456.top_gamma_i_U0.real_start & (trans_in_cnt_4 == trans_out_cnt_4) & ~grp_top_pipeline_fu_456.start_for_top_csc_i_U0_U.if_read);
    assign proc_13_TLF_FIFO_blk[2] = 1'b0;
    assign proc_13_input_sync_blk[2] = 1'b0;
    assign proc_13_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_13[2] = dl_detect_out ? proc_dep_vld_vec_13_reg[2] : (proc_13_data_FIFO_blk[2] | proc_13_data_PIPO_blk[2] | proc_13_start_FIFO_blk[2] | proc_13_TLF_FIFO_blk[2] | proc_13_input_sync_blk[2] | proc_13_output_sync_blk[2]);
    assign proc_13_data_FIFO_blk[3] = 1'b0;
    assign proc_13_data_PIPO_blk[3] = 1'b0;
    assign proc_13_start_FIFO_blk[3] = 1'b0;
    assign proc_13_TLF_FIFO_blk[3] = 1'b0;
    assign proc_13_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_456.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready);
    assign proc_13_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_13[3] = dl_detect_out ? proc_dep_vld_vec_13_reg[3] : (proc_13_data_FIFO_blk[3] | proc_13_data_PIPO_blk[3] | proc_13_start_FIFO_blk[3] | proc_13_TLF_FIFO_blk[3] | proc_13_input_sync_blk[3] | proc_13_output_sync_blk[3]);
    assign proc_13_data_FIFO_blk[4] = 1'b0;
    assign proc_13_data_PIPO_blk[4] = 1'b0;
    assign proc_13_start_FIFO_blk[4] = 1'b0;
    assign proc_13_TLF_FIFO_blk[4] = 1'b0;
    assign proc_13_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_456.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_13_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_13[4] = dl_detect_out ? proc_dep_vld_vec_13_reg[4] : (proc_13_data_FIFO_blk[4] | proc_13_data_PIPO_blk[4] | proc_13_start_FIFO_blk[4] | proc_13_TLF_FIFO_blk[4] | proc_13_input_sync_blk[4] | proc_13_output_sync_blk[4]);
    assign proc_13_data_FIFO_blk[5] = 1'b0;
    assign proc_13_data_PIPO_blk[5] = 1'b0;
    assign proc_13_start_FIFO_blk[5] = 1'b0;
    assign proc_13_TLF_FIFO_blk[5] = 1'b0;
    assign proc_13_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_456.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_13_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_13[5] = dl_detect_out ? proc_dep_vld_vec_13_reg[5] : (proc_13_data_FIFO_blk[5] | proc_13_data_PIPO_blk[5] | proc_13_start_FIFO_blk[5] | proc_13_TLF_FIFO_blk[5] | proc_13_input_sync_blk[5] | proc_13_output_sync_blk[5]);
    assign proc_13_data_FIFO_blk[6] = 1'b0;
    assign proc_13_data_PIPO_blk[6] = 1'b0;
    assign proc_13_start_FIFO_blk[6] = 1'b0;
    assign proc_13_TLF_FIFO_blk[6] = 1'b0;
    assign proc_13_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_456.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_13_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_13[6] = dl_detect_out ? proc_dep_vld_vec_13_reg[6] : (proc_13_data_FIFO_blk[6] | proc_13_data_PIPO_blk[6] | proc_13_start_FIFO_blk[6] | proc_13_TLF_FIFO_blk[6] | proc_13_input_sync_blk[6] | proc_13_output_sync_blk[6]);
    assign proc_13_data_FIFO_blk[7] = 1'b0;
    assign proc_13_data_PIPO_blk[7] = 1'b0;
    assign proc_13_start_FIFO_blk[7] = 1'b0;
    assign proc_13_TLF_FIFO_blk[7] = 1'b0;
    assign proc_13_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_456.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_13_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_13[7] = dl_detect_out ? proc_dep_vld_vec_13_reg[7] : (proc_13_data_FIFO_blk[7] | proc_13_data_PIPO_blk[7] | proc_13_start_FIFO_blk[7] | proc_13_TLF_FIFO_blk[7] | proc_13_input_sync_blk[7] | proc_13_output_sync_blk[7]);
    assign proc_13_data_FIFO_blk[8] = 1'b0;
    assign proc_13_data_PIPO_blk[8] = 1'b0;
    assign proc_13_start_FIFO_blk[8] = 1'b0;
    assign proc_13_TLF_FIFO_blk[8] = 1'b0;
    assign proc_13_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_456.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_13_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_13[8] = dl_detect_out ? proc_dep_vld_vec_13_reg[8] : (proc_13_data_FIFO_blk[8] | proc_13_data_PIPO_blk[8] | proc_13_start_FIFO_blk[8] | proc_13_TLF_FIFO_blk[8] | proc_13_input_sync_blk[8] | proc_13_output_sync_blk[8]);
    assign proc_13_data_FIFO_blk[9] = 1'b0;
    assign proc_13_data_PIPO_blk[9] = 1'b0;
    assign proc_13_start_FIFO_blk[9] = 1'b0;
    assign proc_13_TLF_FIFO_blk[9] = 1'b0;
    assign proc_13_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_456.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_13_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_13[9] = dl_detect_out ? proc_dep_vld_vec_13_reg[9] : (proc_13_data_FIFO_blk[9] | proc_13_data_PIPO_blk[9] | proc_13_start_FIFO_blk[9] | proc_13_TLF_FIFO_blk[9] | proc_13_input_sync_blk[9] | proc_13_output_sync_blk[9]);
    assign proc_13_data_FIFO_blk[10] = 1'b0;
    assign proc_13_data_PIPO_blk[10] = 1'b0;
    assign proc_13_start_FIFO_blk[10] = 1'b0;
    assign proc_13_TLF_FIFO_blk[10] = 1'b0;
    assign proc_13_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_456.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_13_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_13[10] = dl_detect_out ? proc_dep_vld_vec_13_reg[10] : (proc_13_data_FIFO_blk[10] | proc_13_data_PIPO_blk[10] | proc_13_start_FIFO_blk[10] | proc_13_TLF_FIFO_blk[10] | proc_13_input_sync_blk[10] | proc_13_output_sync_blk[10]);
    assign proc_13_data_FIFO_blk[11] = 1'b0;
    assign proc_13_data_PIPO_blk[11] = 1'b0;
    assign proc_13_start_FIFO_blk[11] = 1'b0;
    assign proc_13_TLF_FIFO_blk[11] = 1'b0;
    assign proc_13_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_456.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_13_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_13[11] = dl_detect_out ? proc_dep_vld_vec_13_reg[11] : (proc_13_data_FIFO_blk[11] | proc_13_data_PIPO_blk[11] | proc_13_start_FIFO_blk[11] | proc_13_TLF_FIFO_blk[11] | proc_13_input_sync_blk[11] | proc_13_output_sync_blk[11]);
    assign proc_13_data_FIFO_blk[12] = 1'b0;
    assign proc_13_data_PIPO_blk[12] = 1'b0;
    assign proc_13_start_FIFO_blk[12] = 1'b0;
    assign proc_13_TLF_FIFO_blk[12] = 1'b0;
    assign proc_13_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready & grp_top_pipeline_fu_456.top_gamma_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_13_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_13[12] = dl_detect_out ? proc_dep_vld_vec_13_reg[12] : (proc_13_data_FIFO_blk[12] | proc_13_data_PIPO_blk[12] | proc_13_start_FIFO_blk[12] | proc_13_TLF_FIFO_blk[12] | proc_13_input_sync_blk[12] | proc_13_output_sync_blk[12]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_13_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_13_reg <= proc_dep_vld_vec_13;
        end
    end
    assign in_chan_dep_vld_vec_13[0] = dep_chan_vld_0_13;
    assign in_chan_dep_data_vec_13[32 : 0] = dep_chan_data_0_13;
    assign token_in_vec_13[0] = token_0_13;
    assign in_chan_dep_vld_vec_13[1] = dep_chan_vld_1_13;
    assign in_chan_dep_data_vec_13[65 : 33] = dep_chan_data_1_13;
    assign token_in_vec_13[1] = token_1_13;
    assign in_chan_dep_vld_vec_13[2] = dep_chan_vld_3_13;
    assign in_chan_dep_data_vec_13[98 : 66] = dep_chan_data_3_13;
    assign token_in_vec_13[2] = token_3_13;
    assign in_chan_dep_vld_vec_13[3] = dep_chan_vld_4_13;
    assign in_chan_dep_data_vec_13[131 : 99] = dep_chan_data_4_13;
    assign token_in_vec_13[3] = token_4_13;
    assign in_chan_dep_vld_vec_13[4] = dep_chan_vld_7_13;
    assign in_chan_dep_data_vec_13[164 : 132] = dep_chan_data_7_13;
    assign token_in_vec_13[4] = token_7_13;
    assign in_chan_dep_vld_vec_13[5] = dep_chan_vld_10_13;
    assign in_chan_dep_data_vec_13[197 : 165] = dep_chan_data_10_13;
    assign token_in_vec_13[5] = token_10_13;
    assign in_chan_dep_vld_vec_13[6] = dep_chan_vld_11_13;
    assign in_chan_dep_data_vec_13[230 : 198] = dep_chan_data_11_13;
    assign token_in_vec_13[6] = token_11_13;
    assign in_chan_dep_vld_vec_13[7] = dep_chan_vld_12_13;
    assign in_chan_dep_data_vec_13[263 : 231] = dep_chan_data_12_13;
    assign token_in_vec_13[7] = token_12_13;
    assign in_chan_dep_vld_vec_13[8] = dep_chan_vld_14_13;
    assign in_chan_dep_data_vec_13[296 : 264] = dep_chan_data_14_13;
    assign token_in_vec_13[8] = token_14_13;
    assign in_chan_dep_vld_vec_13[9] = dep_chan_vld_15_13;
    assign in_chan_dep_data_vec_13[329 : 297] = dep_chan_data_15_13;
    assign token_in_vec_13[9] = token_15_13;
    assign in_chan_dep_vld_vec_13[10] = dep_chan_vld_17_13;
    assign in_chan_dep_data_vec_13[362 : 330] = dep_chan_data_17_13;
    assign token_in_vec_13[10] = token_17_13;
    assign in_chan_dep_vld_vec_13[11] = dep_chan_vld_24_13;
    assign in_chan_dep_data_vec_13[395 : 363] = dep_chan_data_24_13;
    assign token_in_vec_13[11] = token_24_13;
    assign in_chan_dep_vld_vec_13[12] = dep_chan_vld_28_13;
    assign in_chan_dep_data_vec_13[428 : 396] = dep_chan_data_28_13;
    assign token_in_vec_13[12] = token_28_13;
    assign dep_chan_vld_13_12 = out_chan_dep_vld_vec_13[0];
    assign dep_chan_data_13_12 = out_chan_dep_data_13;
    assign token_13_12 = token_out_vec_13[0];
    assign dep_chan_vld_13_14 = out_chan_dep_vld_vec_13[1];
    assign dep_chan_data_13_14 = out_chan_dep_data_13;
    assign token_13_14 = token_out_vec_13[1];
    assign dep_chan_vld_13_15 = out_chan_dep_vld_vec_13[2];
    assign dep_chan_data_13_15 = out_chan_dep_data_13;
    assign token_13_15 = token_out_vec_13[2];
    assign dep_chan_vld_13_0 = out_chan_dep_vld_vec_13[3];
    assign dep_chan_data_13_0 = out_chan_dep_data_13;
    assign token_13_0 = token_out_vec_13[3];
    assign dep_chan_vld_13_1 = out_chan_dep_vld_vec_13[4];
    assign dep_chan_data_13_1 = out_chan_dep_data_13;
    assign token_13_1 = token_out_vec_13[4];
    assign dep_chan_vld_13_3 = out_chan_dep_vld_vec_13[5];
    assign dep_chan_data_13_3 = out_chan_dep_data_13;
    assign token_13_3 = token_out_vec_13[5];
    assign dep_chan_vld_13_4 = out_chan_dep_vld_vec_13[6];
    assign dep_chan_data_13_4 = out_chan_dep_data_13;
    assign token_13_4 = token_out_vec_13[6];
    assign dep_chan_vld_13_7 = out_chan_dep_vld_vec_13[7];
    assign dep_chan_data_13_7 = out_chan_dep_data_13;
    assign token_13_7 = token_out_vec_13[7];
    assign dep_chan_vld_13_10 = out_chan_dep_vld_vec_13[8];
    assign dep_chan_data_13_10 = out_chan_dep_data_13;
    assign token_13_10 = token_out_vec_13[8];
    assign dep_chan_vld_13_11 = out_chan_dep_vld_vec_13[9];
    assign dep_chan_data_13_11 = out_chan_dep_data_13;
    assign token_13_11 = token_out_vec_13[9];
    assign dep_chan_vld_13_17 = out_chan_dep_vld_vec_13[10];
    assign dep_chan_data_13_17 = out_chan_dep_data_13;
    assign token_13_17 = token_out_vec_13[10];
    assign dep_chan_vld_13_24 = out_chan_dep_vld_vec_13[11];
    assign dep_chan_data_13_24 = out_chan_dep_data_13;
    assign token_13_24 = token_out_vec_13[11];
    assign dep_chan_vld_13_28 = out_chan_dep_vld_vec_13[12];
    assign dep_chan_data_13_28 = out_chan_dep_data_13;
    assign token_13_28 = token_out_vec_13[12];

    // Process: grp_top_pipeline_fu_456.top_strm_chn_bits_cut_12_8_1_4096_4096_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 14, 2, 2) cisp_lite_hls_deadlock_detect_unit_14 (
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

    assign proc_14_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_chn_bits_cut_12_8_1_4096_4096_U0.grp_top_strm_chn_bits_cut_12_8_1_4096_4096_Pipeline_cols_loop_fu_96.strm_gamma_out_i15_blk_n) | (~grp_top_pipeline_fu_456.top_strm_chn_bits_cut_12_8_1_4096_4096_U0.width_blk_n) | (~grp_top_pipeline_fu_456.top_strm_chn_bits_cut_12_8_1_4096_4096_U0.height_blk_n);
    assign proc_14_data_PIPO_blk[0] = 1'b0;
    assign proc_14_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_strm_chn_bits_cut_12_8_1_4096_4096_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_strm_chn_bits_cut_12_8_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_strm_chn_bits_cut_12_8_1_4096_4096_U0_U.if_write);
    assign proc_14_TLF_FIFO_blk[0] = 1'b0;
    assign proc_14_input_sync_blk[0] = 1'b0;
    assign proc_14_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_14[0] = dl_detect_out ? proc_dep_vld_vec_14_reg[0] : (proc_14_data_FIFO_blk[0] | proc_14_data_PIPO_blk[0] | proc_14_start_FIFO_blk[0] | proc_14_TLF_FIFO_blk[0] | proc_14_input_sync_blk[0] | proc_14_output_sync_blk[0]);
    assign proc_14_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_chn_bits_cut_12_8_1_4096_4096_U0.grp_top_strm_chn_bits_cut_12_8_1_4096_4096_Pipeline_cols_loop_fu_96.strm_ltm_out_i16_blk_n) | (~grp_top_pipeline_fu_456.top_strm_chn_bits_cut_12_8_1_4096_4096_U0.width_c81_blk_n) | (~grp_top_pipeline_fu_456.top_strm_chn_bits_cut_12_8_1_4096_4096_U0.height_c95_blk_n);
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
    assign in_chan_dep_data_vec_14[32 : 0] = dep_chan_data_13_14;
    assign token_in_vec_14[0] = token_13_14;
    assign in_chan_dep_vld_vec_14[1] = dep_chan_vld_15_14;
    assign in_chan_dep_data_vec_14[65 : 33] = dep_chan_data_15_14;
    assign token_in_vec_14[1] = token_15_14;
    assign dep_chan_vld_14_13 = out_chan_dep_vld_vec_14[0];
    assign dep_chan_data_14_13 = out_chan_dep_data_14;
    assign token_14_13 = token_out_vec_14[0];
    assign dep_chan_vld_14_15 = out_chan_dep_vld_vec_14[1];
    assign dep_chan_data_14_15 = out_chan_dep_data_14;
    assign token_14_15 = token_out_vec_14[1];

    // Process: grp_top_pipeline_fu_456.top_csc_i_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 15, 5, 5) cisp_lite_hls_deadlock_detect_unit_15 (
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

    assign proc_15_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_csc_i_U0.enable_blk_n);
    assign proc_15_data_PIPO_blk[0] = 1'b0;
    assign proc_15_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_csc_i_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_csc_i_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_csc_i_U0_U.if_write);
    assign proc_15_TLF_FIFO_blk[0] = 1'b0;
    assign proc_15_input_sync_blk[0] = 1'b0;
    assign proc_15_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_15[0] = dl_detect_out ? proc_dep_vld_vec_15_reg[0] : (proc_15_data_FIFO_blk[0] | proc_15_data_PIPO_blk[0] | proc_15_start_FIFO_blk[0] | proc_15_TLF_FIFO_blk[0] | proc_15_input_sync_blk[0] | proc_15_output_sync_blk[0]);
    assign proc_15_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_csc_i_U0.grp_cisp_csc_8_1_4096_4096_s_fu_116.grp_cisp_csc_8_1_4096_4096_Pipeline_cols_loop_fu_64.strm_ltm_out_i16_blk_n) | (~grp_top_pipeline_fu_456.top_csc_i_U0.width_blk_n) | (~grp_top_pipeline_fu_456.top_csc_i_U0.height_blk_n);
    assign proc_15_data_PIPO_blk[1] = 1'b0;
    assign proc_15_start_FIFO_blk[1] = 1'b0;
    assign proc_15_TLF_FIFO_blk[1] = 1'b0;
    assign proc_15_input_sync_blk[1] = 1'b0;
    assign proc_15_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_15[1] = dl_detect_out ? proc_dep_vld_vec_15_reg[1] : (proc_15_data_FIFO_blk[1] | proc_15_data_PIPO_blk[1] | proc_15_start_FIFO_blk[1] | proc_15_TLF_FIFO_blk[1] | proc_15_input_sync_blk[1] | proc_15_output_sync_blk[1]);
    assign proc_15_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_csc_i_U0.grp_cisp_csc_8_1_4096_4096_s_fu_116.grp_cisp_csc_8_1_4096_4096_Pipeline_cols_loop_fu_64.strm_csc_out_i17_blk_n) | (~grp_top_pipeline_fu_456.top_csc_i_U0.width_c80_blk_n) | (~grp_top_pipeline_fu_456.top_csc_i_U0.height_c94_blk_n);
    assign proc_15_data_PIPO_blk[2] = 1'b0;
    assign proc_15_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_strm_chn_split3_8_1_4096_4096_U0_U.if_full_n & grp_top_pipeline_fu_456.top_csc_i_U0.ap_start & ~grp_top_pipeline_fu_456.top_csc_i_U0.real_start & (trans_in_cnt_5 == trans_out_cnt_5) & ~grp_top_pipeline_fu_456.start_for_top_strm_chn_split3_8_1_4096_4096_U0_U.if_read);
    assign proc_15_TLF_FIFO_blk[2] = 1'b0;
    assign proc_15_input_sync_blk[2] = 1'b0;
    assign proc_15_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_15[2] = dl_detect_out ? proc_dep_vld_vec_15_reg[2] : (proc_15_data_FIFO_blk[2] | proc_15_data_PIPO_blk[2] | proc_15_start_FIFO_blk[2] | proc_15_TLF_FIFO_blk[2] | proc_15_input_sync_blk[2] | proc_15_output_sync_blk[2]);
    assign proc_15_data_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_456.top_csc_i_U0.enable_c102_blk_n);
    assign proc_15_data_PIPO_blk[3] = 1'b0;
    assign proc_15_start_FIFO_blk[3] = 1'b0;
    assign proc_15_TLF_FIFO_blk[3] = 1'b0;
    assign proc_15_input_sync_blk[3] = 1'b0;
    assign proc_15_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_15[3] = dl_detect_out ? proc_dep_vld_vec_15_reg[3] : (proc_15_data_FIFO_blk[3] | proc_15_data_PIPO_blk[3] | proc_15_start_FIFO_blk[3] | proc_15_TLF_FIFO_blk[3] | proc_15_input_sync_blk[3] | proc_15_output_sync_blk[3]);
    assign proc_15_data_FIFO_blk[4] = 1'b0 | (~grp_top_pipeline_fu_456.top_csc_i_U0.enable_c103_blk_n);
    assign proc_15_data_PIPO_blk[4] = 1'b0;
    assign proc_15_start_FIFO_blk[4] = 1'b0;
    assign proc_15_TLF_FIFO_blk[4] = 1'b0;
    assign proc_15_input_sync_blk[4] = 1'b0;
    assign proc_15_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_15[4] = dl_detect_out ? proc_dep_vld_vec_15_reg[4] : (proc_15_data_FIFO_blk[4] | proc_15_data_PIPO_blk[4] | proc_15_start_FIFO_blk[4] | proc_15_TLF_FIFO_blk[4] | proc_15_input_sync_blk[4] | proc_15_output_sync_blk[4]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_15_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_15_reg <= proc_dep_vld_vec_15;
        end
    end
    assign in_chan_dep_vld_vec_15[0] = dep_chan_vld_13_15;
    assign in_chan_dep_data_vec_15[32 : 0] = dep_chan_data_13_15;
    assign token_in_vec_15[0] = token_13_15;
    assign in_chan_dep_vld_vec_15[1] = dep_chan_vld_14_15;
    assign in_chan_dep_data_vec_15[65 : 33] = dep_chan_data_14_15;
    assign token_in_vec_15[1] = token_14_15;
    assign in_chan_dep_vld_vec_15[2] = dep_chan_vld_16_15;
    assign in_chan_dep_data_vec_15[98 : 66] = dep_chan_data_16_15;
    assign token_in_vec_15[2] = token_16_15;
    assign in_chan_dep_vld_vec_15[3] = dep_chan_vld_18_15;
    assign in_chan_dep_data_vec_15[131 : 99] = dep_chan_data_18_15;
    assign token_in_vec_15[3] = token_18_15;
    assign in_chan_dep_vld_vec_15[4] = dep_chan_vld_19_15;
    assign in_chan_dep_data_vec_15[164 : 132] = dep_chan_data_19_15;
    assign token_in_vec_15[4] = token_19_15;
    assign dep_chan_vld_15_13 = out_chan_dep_vld_vec_15[0];
    assign dep_chan_data_15_13 = out_chan_dep_data_15;
    assign token_15_13 = token_out_vec_15[0];
    assign dep_chan_vld_15_14 = out_chan_dep_vld_vec_15[1];
    assign dep_chan_data_15_14 = out_chan_dep_data_15;
    assign token_15_14 = token_out_vec_15[1];
    assign dep_chan_vld_15_16 = out_chan_dep_vld_vec_15[2];
    assign dep_chan_data_15_16 = out_chan_dep_data_15;
    assign token_15_16 = token_out_vec_15[2];
    assign dep_chan_vld_15_19 = out_chan_dep_vld_vec_15[3];
    assign dep_chan_data_15_19 = out_chan_dep_data_15;
    assign token_15_19 = token_out_vec_15[3];
    assign dep_chan_vld_15_18 = out_chan_dep_vld_vec_15[4];
    assign dep_chan_data_15_18 = out_chan_dep_data_15;
    assign token_15_18 = token_out_vec_15[4];

    // Process: grp_top_pipeline_fu_456.top_strm_chn_split3_8_1_4096_4096_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 16, 4, 4) cisp_lite_hls_deadlock_detect_unit_16 (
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

    assign proc_16_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_chn_split3_8_1_4096_4096_U0.grp_top_strm_chn_split3_8_1_4096_4096_Pipeline_cols_loop_fu_120.strm_csc_out_i17_blk_n) | (~grp_top_pipeline_fu_456.top_strm_chn_split3_8_1_4096_4096_U0.width_blk_n) | (~grp_top_pipeline_fu_456.top_strm_chn_split3_8_1_4096_4096_U0.height_blk_n);
    assign proc_16_data_PIPO_blk[0] = 1'b0;
    assign proc_16_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_strm_chn_split3_8_1_4096_4096_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_strm_chn_split3_8_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_strm_chn_split3_8_1_4096_4096_U0_U.if_write);
    assign proc_16_TLF_FIFO_blk[0] = 1'b0;
    assign proc_16_input_sync_blk[0] = 1'b0;
    assign proc_16_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_16[0] = dl_detect_out ? proc_dep_vld_vec_16_reg[0] : (proc_16_data_FIFO_blk[0] | proc_16_data_PIPO_blk[0] | proc_16_start_FIFO_blk[0] | proc_16_TLF_FIFO_blk[0] | proc_16_input_sync_blk[0] | proc_16_output_sync_blk[0]);
    assign proc_16_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_chn_split3_8_1_4096_4096_U0.grp_top_strm_chn_split3_8_1_4096_4096_Pipeline_cols_loop_fu_120.strm_csc_out_y_i18_blk_n);
    assign proc_16_data_PIPO_blk[1] = 1'b0;
    assign proc_16_start_FIFO_blk[1] = 1'b0;
    assign proc_16_TLF_FIFO_blk[1] = 1'b0;
    assign proc_16_input_sync_blk[1] = 1'b0;
    assign proc_16_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_16[1] = dl_detect_out ? proc_dep_vld_vec_16_reg[1] : (proc_16_data_FIFO_blk[1] | proc_16_data_PIPO_blk[1] | proc_16_start_FIFO_blk[1] | proc_16_TLF_FIFO_blk[1] | proc_16_input_sync_blk[1] | proc_16_output_sync_blk[1]);
    assign proc_16_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_chn_split3_8_1_4096_4096_U0.grp_top_strm_chn_split3_8_1_4096_4096_Pipeline_cols_loop_fu_120.strm_csc_out_u_i19_blk_n) | (~grp_top_pipeline_fu_456.top_strm_chn_split3_8_1_4096_4096_U0.width_c79_blk_n) | (~grp_top_pipeline_fu_456.top_strm_chn_split3_8_1_4096_4096_U0.height_c93_blk_n);
    assign proc_16_data_PIPO_blk[2] = 1'b0;
    assign proc_16_start_FIFO_blk[2] = 1'b0;
    assign proc_16_TLF_FIFO_blk[2] = 1'b0;
    assign proc_16_input_sync_blk[2] = 1'b0;
    assign proc_16_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_16[2] = dl_detect_out ? proc_dep_vld_vec_16_reg[2] : (proc_16_data_FIFO_blk[2] | proc_16_data_PIPO_blk[2] | proc_16_start_FIFO_blk[2] | proc_16_TLF_FIFO_blk[2] | proc_16_input_sync_blk[2] | proc_16_output_sync_blk[2]);
    assign proc_16_data_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_chn_split3_8_1_4096_4096_U0.grp_top_strm_chn_split3_8_1_4096_4096_Pipeline_cols_loop_fu_120.strm_csc_out_v_i20_blk_n) | (~grp_top_pipeline_fu_456.top_strm_chn_split3_8_1_4096_4096_U0.width_c78_blk_n) | (~grp_top_pipeline_fu_456.top_strm_chn_split3_8_1_4096_4096_U0.height_c92_blk_n);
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
    assign in_chan_dep_data_vec_16[32 : 0] = dep_chan_data_15_16;
    assign token_in_vec_16[0] = token_15_16;
    assign in_chan_dep_vld_vec_16[1] = dep_chan_vld_17_16;
    assign in_chan_dep_data_vec_16[65 : 33] = dep_chan_data_17_16;
    assign token_in_vec_16[1] = token_17_16;
    assign in_chan_dep_vld_vec_16[2] = dep_chan_vld_18_16;
    assign in_chan_dep_data_vec_16[98 : 66] = dep_chan_data_18_16;
    assign token_in_vec_16[2] = token_18_16;
    assign in_chan_dep_vld_vec_16[3] = dep_chan_vld_19_16;
    assign in_chan_dep_data_vec_16[131 : 99] = dep_chan_data_19_16;
    assign token_in_vec_16[3] = token_19_16;
    assign dep_chan_vld_16_15 = out_chan_dep_vld_vec_16[0];
    assign dep_chan_data_16_15 = out_chan_dep_data_16;
    assign token_16_15 = token_out_vec_16[0];
    assign dep_chan_vld_16_17 = out_chan_dep_vld_vec_16[1];
    assign dep_chan_data_16_17 = out_chan_dep_data_16;
    assign token_16_17 = token_out_vec_16[1];
    assign dep_chan_vld_16_18 = out_chan_dep_vld_vec_16[2];
    assign dep_chan_data_16_18 = out_chan_dep_data_16;
    assign token_16_18 = token_out_vec_16[2];
    assign dep_chan_vld_16_19 = out_chan_dep_vld_vec_16[3];
    assign dep_chan_data_16_19 = out_chan_dep_data_16;
    assign token_16_19 = token_out_vec_16[3];

    // Process: grp_top_pipeline_fu_456.top_ynr_i_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 17, 14, 14) cisp_lite_hls_deadlock_detect_unit_17 (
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

    assign proc_17_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_ynr_i_U0.grp_cisp_ynr_8_1_4096_4096_5_s_fu_124.grp_cisp_ynr_8_1_4096_4096_5_Pipeline_linebuffer_init_inner_loop_fu_1113.strm_csc_out_y_i18_blk_n);
    assign proc_17_data_PIPO_blk[0] = 1'b0;
    assign proc_17_start_FIFO_blk[0] = 1'b0;
    assign proc_17_TLF_FIFO_blk[0] = 1'b0;
    assign proc_17_input_sync_blk[0] = 1'b0;
    assign proc_17_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_17[0] = dl_detect_out ? proc_dep_vld_vec_17_reg[0] : (proc_17_data_FIFO_blk[0] | proc_17_data_PIPO_blk[0] | proc_17_start_FIFO_blk[0] | proc_17_TLF_FIFO_blk[0] | proc_17_input_sync_blk[0] | proc_17_output_sync_blk[0]);
    assign proc_17_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_ynr_i_U0.grp_cisp_ynr_8_1_4096_4096_5_s_fu_124.grp_cisp_ynr_8_1_4096_4096_5_Pipeline_cols_loop_fu_1263.strm_ynr_out_y_i21_blk_n) | (~grp_top_pipeline_fu_456.top_ynr_i_U0.width_c77_blk_n) | (~grp_top_pipeline_fu_456.top_ynr_i_U0.height_c91_blk_n);
    assign proc_17_data_PIPO_blk[1] = 1'b0;
    assign proc_17_start_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_strm_chn_merge3_8_1_4096_4096_U0_U.if_full_n & grp_top_pipeline_fu_456.top_ynr_i_U0.ap_start & ~grp_top_pipeline_fu_456.top_ynr_i_U0.real_start & (trans_in_cnt_6 == trans_out_cnt_6) & ~grp_top_pipeline_fu_456.start_for_top_strm_chn_merge3_8_1_4096_4096_U0_U.if_read);
    assign proc_17_TLF_FIFO_blk[1] = 1'b0;
    assign proc_17_input_sync_blk[1] = 1'b0;
    assign proc_17_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_17[1] = dl_detect_out ? proc_dep_vld_vec_17_reg[1] : (proc_17_data_FIFO_blk[1] | proc_17_data_PIPO_blk[1] | proc_17_start_FIFO_blk[1] | proc_17_TLF_FIFO_blk[1] | proc_17_input_sync_blk[1] | proc_17_output_sync_blk[1]);
    assign proc_17_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_ynr_i_U0.enable_c_blk_n);
    assign proc_17_data_PIPO_blk[2] = 1'b0;
    assign proc_17_start_FIFO_blk[2] = 1'b0;
    assign proc_17_TLF_FIFO_blk[2] = 1'b0;
    assign proc_17_input_sync_blk[2] = 1'b0;
    assign proc_17_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_17[2] = dl_detect_out ? proc_dep_vld_vec_17_reg[2] : (proc_17_data_FIFO_blk[2] | proc_17_data_PIPO_blk[2] | proc_17_start_FIFO_blk[2] | proc_17_TLF_FIFO_blk[2] | proc_17_input_sync_blk[2] | proc_17_output_sync_blk[2]);
    assign proc_17_data_FIFO_blk[3] = 1'b0;
    assign proc_17_data_PIPO_blk[3] = 1'b0;
    assign proc_17_start_FIFO_blk[3] = 1'b0;
    assign proc_17_TLF_FIFO_blk[3] = 1'b0;
    assign proc_17_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready);
    assign proc_17_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_17[3] = dl_detect_out ? proc_dep_vld_vec_17_reg[3] : (proc_17_data_FIFO_blk[3] | proc_17_data_PIPO_blk[3] | proc_17_start_FIFO_blk[3] | proc_17_TLF_FIFO_blk[3] | proc_17_input_sync_blk[3] | proc_17_output_sync_blk[3]);
    assign proc_17_data_FIFO_blk[4] = 1'b0;
    assign proc_17_data_PIPO_blk[4] = 1'b0;
    assign proc_17_start_FIFO_blk[4] = 1'b0;
    assign proc_17_TLF_FIFO_blk[4] = 1'b0;
    assign proc_17_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_17_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_17[4] = dl_detect_out ? proc_dep_vld_vec_17_reg[4] : (proc_17_data_FIFO_blk[4] | proc_17_data_PIPO_blk[4] | proc_17_start_FIFO_blk[4] | proc_17_TLF_FIFO_blk[4] | proc_17_input_sync_blk[4] | proc_17_output_sync_blk[4]);
    assign proc_17_data_FIFO_blk[5] = 1'b0;
    assign proc_17_data_PIPO_blk[5] = 1'b0;
    assign proc_17_start_FIFO_blk[5] = 1'b0;
    assign proc_17_TLF_FIFO_blk[5] = 1'b0;
    assign proc_17_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_17_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_17[5] = dl_detect_out ? proc_dep_vld_vec_17_reg[5] : (proc_17_data_FIFO_blk[5] | proc_17_data_PIPO_blk[5] | proc_17_start_FIFO_blk[5] | proc_17_TLF_FIFO_blk[5] | proc_17_input_sync_blk[5] | proc_17_output_sync_blk[5]);
    assign proc_17_data_FIFO_blk[6] = 1'b0;
    assign proc_17_data_PIPO_blk[6] = 1'b0;
    assign proc_17_start_FIFO_blk[6] = 1'b0;
    assign proc_17_TLF_FIFO_blk[6] = 1'b0;
    assign proc_17_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_17_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_17[6] = dl_detect_out ? proc_dep_vld_vec_17_reg[6] : (proc_17_data_FIFO_blk[6] | proc_17_data_PIPO_blk[6] | proc_17_start_FIFO_blk[6] | proc_17_TLF_FIFO_blk[6] | proc_17_input_sync_blk[6] | proc_17_output_sync_blk[6]);
    assign proc_17_data_FIFO_blk[7] = 1'b0;
    assign proc_17_data_PIPO_blk[7] = 1'b0;
    assign proc_17_start_FIFO_blk[7] = 1'b0;
    assign proc_17_TLF_FIFO_blk[7] = 1'b0;
    assign proc_17_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_17_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_17[7] = dl_detect_out ? proc_dep_vld_vec_17_reg[7] : (proc_17_data_FIFO_blk[7] | proc_17_data_PIPO_blk[7] | proc_17_start_FIFO_blk[7] | proc_17_TLF_FIFO_blk[7] | proc_17_input_sync_blk[7] | proc_17_output_sync_blk[7]);
    assign proc_17_data_FIFO_blk[8] = 1'b0;
    assign proc_17_data_PIPO_blk[8] = 1'b0;
    assign proc_17_start_FIFO_blk[8] = 1'b0;
    assign proc_17_TLF_FIFO_blk[8] = 1'b0;
    assign proc_17_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_17_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_17[8] = dl_detect_out ? proc_dep_vld_vec_17_reg[8] : (proc_17_data_FIFO_blk[8] | proc_17_data_PIPO_blk[8] | proc_17_start_FIFO_blk[8] | proc_17_TLF_FIFO_blk[8] | proc_17_input_sync_blk[8] | proc_17_output_sync_blk[8]);
    assign proc_17_data_FIFO_blk[9] = 1'b0;
    assign proc_17_data_PIPO_blk[9] = 1'b0;
    assign proc_17_start_FIFO_blk[9] = 1'b0;
    assign proc_17_TLF_FIFO_blk[9] = 1'b0;
    assign proc_17_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_17_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_17[9] = dl_detect_out ? proc_dep_vld_vec_17_reg[9] : (proc_17_data_FIFO_blk[9] | proc_17_data_PIPO_blk[9] | proc_17_start_FIFO_blk[9] | proc_17_TLF_FIFO_blk[9] | proc_17_input_sync_blk[9] | proc_17_output_sync_blk[9]);
    assign proc_17_data_FIFO_blk[10] = 1'b0;
    assign proc_17_data_PIPO_blk[10] = 1'b0;
    assign proc_17_start_FIFO_blk[10] = 1'b0;
    assign proc_17_TLF_FIFO_blk[10] = 1'b0;
    assign proc_17_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_17_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_17[10] = dl_detect_out ? proc_dep_vld_vec_17_reg[10] : (proc_17_data_FIFO_blk[10] | proc_17_data_PIPO_blk[10] | proc_17_start_FIFO_blk[10] | proc_17_TLF_FIFO_blk[10] | proc_17_input_sync_blk[10] | proc_17_output_sync_blk[10]);
    assign proc_17_data_FIFO_blk[11] = 1'b0;
    assign proc_17_data_PIPO_blk[11] = 1'b0;
    assign proc_17_start_FIFO_blk[11] = 1'b0;
    assign proc_17_TLF_FIFO_blk[11] = 1'b0;
    assign proc_17_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_17_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_17[11] = dl_detect_out ? proc_dep_vld_vec_17_reg[11] : (proc_17_data_FIFO_blk[11] | proc_17_data_PIPO_blk[11] | proc_17_start_FIFO_blk[11] | proc_17_TLF_FIFO_blk[11] | proc_17_input_sync_blk[11] | proc_17_output_sync_blk[11]);
    assign proc_17_data_FIFO_blk[12] = 1'b0;
    assign proc_17_data_PIPO_blk[12] = 1'b0;
    assign proc_17_start_FIFO_blk[12] = 1'b0;
    assign proc_17_TLF_FIFO_blk[12] = 1'b0;
    assign proc_17_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_17_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_17[12] = dl_detect_out ? proc_dep_vld_vec_17_reg[12] : (proc_17_data_FIFO_blk[12] | proc_17_data_PIPO_blk[12] | proc_17_start_FIFO_blk[12] | proc_17_TLF_FIFO_blk[12] | proc_17_input_sync_blk[12] | proc_17_output_sync_blk[12]);
    assign proc_17_data_FIFO_blk[13] = 1'b0;
    assign proc_17_data_PIPO_blk[13] = 1'b0;
    assign proc_17_start_FIFO_blk[13] = 1'b0;
    assign proc_17_TLF_FIFO_blk[13] = 1'b0;
    assign proc_17_input_sync_blk[13] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready & grp_top_pipeline_fu_456.top_ynr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_17_output_sync_blk[13] = 1'b0;
    assign proc_dep_vld_vec_17[13] = dl_detect_out ? proc_dep_vld_vec_17_reg[13] : (proc_17_data_FIFO_blk[13] | proc_17_data_PIPO_blk[13] | proc_17_start_FIFO_blk[13] | proc_17_TLF_FIFO_blk[13] | proc_17_input_sync_blk[13] | proc_17_output_sync_blk[13]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_17_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_17_reg <= proc_dep_vld_vec_17;
        end
    end
    assign in_chan_dep_vld_vec_17[0] = dep_chan_vld_0_17;
    assign in_chan_dep_data_vec_17[32 : 0] = dep_chan_data_0_17;
    assign token_in_vec_17[0] = token_0_17;
    assign in_chan_dep_vld_vec_17[1] = dep_chan_vld_1_17;
    assign in_chan_dep_data_vec_17[65 : 33] = dep_chan_data_1_17;
    assign token_in_vec_17[1] = token_1_17;
    assign in_chan_dep_vld_vec_17[2] = dep_chan_vld_3_17;
    assign in_chan_dep_data_vec_17[98 : 66] = dep_chan_data_3_17;
    assign token_in_vec_17[2] = token_3_17;
    assign in_chan_dep_vld_vec_17[3] = dep_chan_vld_4_17;
    assign in_chan_dep_data_vec_17[131 : 99] = dep_chan_data_4_17;
    assign token_in_vec_17[3] = token_4_17;
    assign in_chan_dep_vld_vec_17[4] = dep_chan_vld_7_17;
    assign in_chan_dep_data_vec_17[164 : 132] = dep_chan_data_7_17;
    assign token_in_vec_17[4] = token_7_17;
    assign in_chan_dep_vld_vec_17[5] = dep_chan_vld_10_17;
    assign in_chan_dep_data_vec_17[197 : 165] = dep_chan_data_10_17;
    assign token_in_vec_17[5] = token_10_17;
    assign in_chan_dep_vld_vec_17[6] = dep_chan_vld_11_17;
    assign in_chan_dep_data_vec_17[230 : 198] = dep_chan_data_11_17;
    assign token_in_vec_17[6] = token_11_17;
    assign in_chan_dep_vld_vec_17[7] = dep_chan_vld_12_17;
    assign in_chan_dep_data_vec_17[263 : 231] = dep_chan_data_12_17;
    assign token_in_vec_17[7] = token_12_17;
    assign in_chan_dep_vld_vec_17[8] = dep_chan_vld_13_17;
    assign in_chan_dep_data_vec_17[296 : 264] = dep_chan_data_13_17;
    assign token_in_vec_17[8] = token_13_17;
    assign in_chan_dep_vld_vec_17[9] = dep_chan_vld_16_17;
    assign in_chan_dep_data_vec_17[329 : 297] = dep_chan_data_16_17;
    assign token_in_vec_17[9] = token_16_17;
    assign in_chan_dep_vld_vec_17[10] = dep_chan_vld_20_17;
    assign in_chan_dep_data_vec_17[362 : 330] = dep_chan_data_20_17;
    assign token_in_vec_17[10] = token_20_17;
    assign in_chan_dep_vld_vec_17[11] = dep_chan_vld_21_17;
    assign in_chan_dep_data_vec_17[395 : 363] = dep_chan_data_21_17;
    assign token_in_vec_17[11] = token_21_17;
    assign in_chan_dep_vld_vec_17[12] = dep_chan_vld_24_17;
    assign in_chan_dep_data_vec_17[428 : 396] = dep_chan_data_24_17;
    assign token_in_vec_17[12] = token_24_17;
    assign in_chan_dep_vld_vec_17[13] = dep_chan_vld_28_17;
    assign in_chan_dep_data_vec_17[461 : 429] = dep_chan_data_28_17;
    assign token_in_vec_17[13] = token_28_17;
    assign dep_chan_vld_17_16 = out_chan_dep_vld_vec_17[0];
    assign dep_chan_data_17_16 = out_chan_dep_data_17;
    assign token_17_16 = token_out_vec_17[0];
    assign dep_chan_vld_17_20 = out_chan_dep_vld_vec_17[1];
    assign dep_chan_data_17_20 = out_chan_dep_data_17;
    assign token_17_20 = token_out_vec_17[1];
    assign dep_chan_vld_17_21 = out_chan_dep_vld_vec_17[2];
    assign dep_chan_data_17_21 = out_chan_dep_data_17;
    assign token_17_21 = token_out_vec_17[2];
    assign dep_chan_vld_17_0 = out_chan_dep_vld_vec_17[3];
    assign dep_chan_data_17_0 = out_chan_dep_data_17;
    assign token_17_0 = token_out_vec_17[3];
    assign dep_chan_vld_17_1 = out_chan_dep_vld_vec_17[4];
    assign dep_chan_data_17_1 = out_chan_dep_data_17;
    assign token_17_1 = token_out_vec_17[4];
    assign dep_chan_vld_17_3 = out_chan_dep_vld_vec_17[5];
    assign dep_chan_data_17_3 = out_chan_dep_data_17;
    assign token_17_3 = token_out_vec_17[5];
    assign dep_chan_vld_17_4 = out_chan_dep_vld_vec_17[6];
    assign dep_chan_data_17_4 = out_chan_dep_data_17;
    assign token_17_4 = token_out_vec_17[6];
    assign dep_chan_vld_17_7 = out_chan_dep_vld_vec_17[7];
    assign dep_chan_data_17_7 = out_chan_dep_data_17;
    assign token_17_7 = token_out_vec_17[7];
    assign dep_chan_vld_17_10 = out_chan_dep_vld_vec_17[8];
    assign dep_chan_data_17_10 = out_chan_dep_data_17;
    assign token_17_10 = token_out_vec_17[8];
    assign dep_chan_vld_17_11 = out_chan_dep_vld_vec_17[9];
    assign dep_chan_data_17_11 = out_chan_dep_data_17;
    assign token_17_11 = token_out_vec_17[9];
    assign dep_chan_vld_17_12 = out_chan_dep_vld_vec_17[10];
    assign dep_chan_data_17_12 = out_chan_dep_data_17;
    assign token_17_12 = token_out_vec_17[10];
    assign dep_chan_vld_17_13 = out_chan_dep_vld_vec_17[11];
    assign dep_chan_data_17_13 = out_chan_dep_data_17;
    assign token_17_13 = token_out_vec_17[11];
    assign dep_chan_vld_17_24 = out_chan_dep_vld_vec_17[12];
    assign dep_chan_data_17_24 = out_chan_dep_data_17;
    assign token_17_24 = token_out_vec_17[12];
    assign dep_chan_vld_17_28 = out_chan_dep_vld_vec_17[13];
    assign dep_chan_data_17_28 = out_chan_dep_data_17;
    assign token_17_28 = token_out_vec_17[13];

    // Process: grp_top_pipeline_fu_456.top_cnr_i_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 18, 4, 4) cisp_lite_hls_deadlock_detect_unit_18 (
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

    assign proc_18_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_cnr_i_U0.enable_blk_n);
    assign proc_18_data_PIPO_blk[0] = 1'b0;
    assign proc_18_start_FIFO_blk[0] = 1'b0;
    assign proc_18_TLF_FIFO_blk[0] = 1'b0;
    assign proc_18_input_sync_blk[0] = 1'b0;
    assign proc_18_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_18[0] = dl_detect_out ? proc_dep_vld_vec_18_reg[0] : (proc_18_data_FIFO_blk[0] | proc_18_data_PIPO_blk[0] | proc_18_start_FIFO_blk[0] | proc_18_TLF_FIFO_blk[0] | proc_18_input_sync_blk[0] | proc_18_output_sync_blk[0]);
    assign proc_18_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_cnr_i_U0.grp_top_strm_copy_8_1_4096_4096_s_fu_120.grp_top_strm_copy_8_1_4096_4096_Pipeline_cols_loop_fu_64.strm_csc_out_v_i20_blk_n) | (~grp_top_pipeline_fu_456.top_cnr_i_U0.width_blk_n) | (~grp_top_pipeline_fu_456.top_cnr_i_U0.height_blk_n);
    assign proc_18_data_PIPO_blk[1] = 1'b0;
    assign proc_18_start_FIFO_blk[1] = 1'b0;
    assign proc_18_TLF_FIFO_blk[1] = 1'b0;
    assign proc_18_input_sync_blk[1] = 1'b0;
    assign proc_18_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_18[1] = dl_detect_out ? proc_dep_vld_vec_18_reg[1] : (proc_18_data_FIFO_blk[1] | proc_18_data_PIPO_blk[1] | proc_18_start_FIFO_blk[1] | proc_18_TLF_FIFO_blk[1] | proc_18_input_sync_blk[1] | proc_18_output_sync_blk[1]);
    assign proc_18_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_cnr_i_U0.grp_top_strm_copy_8_1_4096_4096_s_fu_120.grp_top_strm_copy_8_1_4096_4096_Pipeline_cols_loop_fu_64.strm_cnr_out_v_i23_blk_n);
    assign proc_18_data_PIPO_blk[2] = 1'b0;
    assign proc_18_start_FIFO_blk[2] = 1'b0;
    assign proc_18_TLF_FIFO_blk[2] = 1'b0;
    assign proc_18_input_sync_blk[2] = 1'b0;
    assign proc_18_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_18[2] = dl_detect_out ? proc_dep_vld_vec_18_reg[2] : (proc_18_data_FIFO_blk[2] | proc_18_data_PIPO_blk[2] | proc_18_start_FIFO_blk[2] | proc_18_TLF_FIFO_blk[2] | proc_18_input_sync_blk[2] | proc_18_output_sync_blk[2]);
    assign proc_18_data_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_456.top_cnr_i_U0.ynr_cnr_level_blk_n);
    assign proc_18_data_PIPO_blk[3] = 1'b0;
    assign proc_18_start_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_cnr_i_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_cnr_i_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_cnr_i_U0_U.if_write);
    assign proc_18_TLF_FIFO_blk[3] = 1'b0;
    assign proc_18_input_sync_blk[3] = 1'b0;
    assign proc_18_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_18[3] = dl_detect_out ? proc_dep_vld_vec_18_reg[3] : (proc_18_data_FIFO_blk[3] | proc_18_data_PIPO_blk[3] | proc_18_start_FIFO_blk[3] | proc_18_TLF_FIFO_blk[3] | proc_18_input_sync_blk[3] | proc_18_output_sync_blk[3]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_18_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_18_reg <= proc_dep_vld_vec_18;
        end
    end
    assign in_chan_dep_vld_vec_18[0] = dep_chan_vld_0_18;
    assign in_chan_dep_data_vec_18[32 : 0] = dep_chan_data_0_18;
    assign token_in_vec_18[0] = token_0_18;
    assign in_chan_dep_vld_vec_18[1] = dep_chan_vld_15_18;
    assign in_chan_dep_data_vec_18[65 : 33] = dep_chan_data_15_18;
    assign token_in_vec_18[1] = token_15_18;
    assign in_chan_dep_vld_vec_18[2] = dep_chan_vld_16_18;
    assign in_chan_dep_data_vec_18[98 : 66] = dep_chan_data_16_18;
    assign token_in_vec_18[2] = token_16_18;
    assign in_chan_dep_vld_vec_18[3] = dep_chan_vld_20_18;
    assign in_chan_dep_data_vec_18[131 : 99] = dep_chan_data_20_18;
    assign token_in_vec_18[3] = token_20_18;
    assign dep_chan_vld_18_15 = out_chan_dep_vld_vec_18[0];
    assign dep_chan_data_18_15 = out_chan_dep_data_18;
    assign token_18_15 = token_out_vec_18[0];
    assign dep_chan_vld_18_16 = out_chan_dep_vld_vec_18[1];
    assign dep_chan_data_18_16 = out_chan_dep_data_18;
    assign token_18_16 = token_out_vec_18[1];
    assign dep_chan_vld_18_20 = out_chan_dep_vld_vec_18[2];
    assign dep_chan_data_18_20 = out_chan_dep_data_18;
    assign token_18_20 = token_out_vec_18[2];
    assign dep_chan_vld_18_0 = out_chan_dep_vld_vec_18[3];
    assign dep_chan_data_18_0 = out_chan_dep_data_18;
    assign token_18_0 = token_out_vec_18[3];

    // Process: grp_top_pipeline_fu_456.top_cnr_i_1_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 19, 4, 4) cisp_lite_hls_deadlock_detect_unit_19 (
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

    assign proc_19_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_cnr_i_1_U0.enable_blk_n);
    assign proc_19_data_PIPO_blk[0] = 1'b0;
    assign proc_19_start_FIFO_blk[0] = 1'b0;
    assign proc_19_TLF_FIFO_blk[0] = 1'b0;
    assign proc_19_input_sync_blk[0] = 1'b0;
    assign proc_19_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_19[0] = dl_detect_out ? proc_dep_vld_vec_19_reg[0] : (proc_19_data_FIFO_blk[0] | proc_19_data_PIPO_blk[0] | proc_19_start_FIFO_blk[0] | proc_19_TLF_FIFO_blk[0] | proc_19_input_sync_blk[0] | proc_19_output_sync_blk[0]);
    assign proc_19_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_cnr_i_1_U0.grp_top_strm_copy_8_1_4096_4096_s_fu_120.grp_top_strm_copy_8_1_4096_4096_Pipeline_cols_loop_fu_64.strm_csc_out_v_i20_blk_n) | (~grp_top_pipeline_fu_456.top_cnr_i_1_U0.width_blk_n) | (~grp_top_pipeline_fu_456.top_cnr_i_1_U0.height_blk_n);
    assign proc_19_data_PIPO_blk[1] = 1'b0;
    assign proc_19_start_FIFO_blk[1] = 1'b0;
    assign proc_19_TLF_FIFO_blk[1] = 1'b0;
    assign proc_19_input_sync_blk[1] = 1'b0;
    assign proc_19_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_19[1] = dl_detect_out ? proc_dep_vld_vec_19_reg[1] : (proc_19_data_FIFO_blk[1] | proc_19_data_PIPO_blk[1] | proc_19_start_FIFO_blk[1] | proc_19_TLF_FIFO_blk[1] | proc_19_input_sync_blk[1] | proc_19_output_sync_blk[1]);
    assign proc_19_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_cnr_i_1_U0.grp_top_strm_copy_8_1_4096_4096_s_fu_120.grp_top_strm_copy_8_1_4096_4096_Pipeline_cols_loop_fu_64.strm_cnr_out_v_i23_blk_n);
    assign proc_19_data_PIPO_blk[2] = 1'b0;
    assign proc_19_start_FIFO_blk[2] = 1'b0;
    assign proc_19_TLF_FIFO_blk[2] = 1'b0;
    assign proc_19_input_sync_blk[2] = 1'b0;
    assign proc_19_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_19[2] = dl_detect_out ? proc_dep_vld_vec_19_reg[2] : (proc_19_data_FIFO_blk[2] | proc_19_data_PIPO_blk[2] | proc_19_start_FIFO_blk[2] | proc_19_TLF_FIFO_blk[2] | proc_19_input_sync_blk[2] | proc_19_output_sync_blk[2]);
    assign proc_19_data_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_456.top_cnr_i_1_U0.ynr_cnr_level_blk_n);
    assign proc_19_data_PIPO_blk[3] = 1'b0;
    assign proc_19_start_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_cnr_i_1_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_cnr_i_1_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_cnr_i_1_U0_U.if_write);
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
    assign in_chan_dep_data_vec_19[32 : 0] = dep_chan_data_0_19;
    assign token_in_vec_19[0] = token_0_19;
    assign in_chan_dep_vld_vec_19[1] = dep_chan_vld_15_19;
    assign in_chan_dep_data_vec_19[65 : 33] = dep_chan_data_15_19;
    assign token_in_vec_19[1] = token_15_19;
    assign in_chan_dep_vld_vec_19[2] = dep_chan_vld_16_19;
    assign in_chan_dep_data_vec_19[98 : 66] = dep_chan_data_16_19;
    assign token_in_vec_19[2] = token_16_19;
    assign in_chan_dep_vld_vec_19[3] = dep_chan_vld_20_19;
    assign in_chan_dep_data_vec_19[131 : 99] = dep_chan_data_20_19;
    assign token_in_vec_19[3] = token_20_19;
    assign dep_chan_vld_19_15 = out_chan_dep_vld_vec_19[0];
    assign dep_chan_data_19_15 = out_chan_dep_data_19;
    assign token_19_15 = token_out_vec_19[0];
    assign dep_chan_vld_19_16 = out_chan_dep_vld_vec_19[1];
    assign dep_chan_data_19_16 = out_chan_dep_data_19;
    assign token_19_16 = token_out_vec_19[1];
    assign dep_chan_vld_19_20 = out_chan_dep_vld_vec_19[2];
    assign dep_chan_data_19_20 = out_chan_dep_data_19;
    assign token_19_20 = token_out_vec_19[2];
    assign dep_chan_vld_19_0 = out_chan_dep_vld_vec_19[3];
    assign dep_chan_data_19_0 = out_chan_dep_data_19;
    assign token_19_0 = token_out_vec_19[3];

    // Process: grp_top_pipeline_fu_456.top_strm_chn_merge3_8_1_4096_4096_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 20, 4, 4) cisp_lite_hls_deadlock_detect_unit_20 (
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

    assign proc_20_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_chn_merge3_8_1_4096_4096_U0.grp_top_strm_chn_merge3_8_1_4096_4096_Pipeline_cols_loop_fu_98.strm_ynr_out_y_i21_blk_n) | (~grp_top_pipeline_fu_456.top_strm_chn_merge3_8_1_4096_4096_U0.width_blk_n) | (~grp_top_pipeline_fu_456.top_strm_chn_merge3_8_1_4096_4096_U0.height_blk_n);
    assign proc_20_data_PIPO_blk[0] = 1'b0;
    assign proc_20_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_strm_chn_merge3_8_1_4096_4096_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_strm_chn_merge3_8_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_strm_chn_merge3_8_1_4096_4096_U0_U.if_write);
    assign proc_20_TLF_FIFO_blk[0] = 1'b0;
    assign proc_20_input_sync_blk[0] = 1'b0;
    assign proc_20_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_20[0] = dl_detect_out ? proc_dep_vld_vec_20_reg[0] : (proc_20_data_FIFO_blk[0] | proc_20_data_PIPO_blk[0] | proc_20_start_FIFO_blk[0] | proc_20_TLF_FIFO_blk[0] | proc_20_input_sync_blk[0] | proc_20_output_sync_blk[0]);
    assign proc_20_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_chn_merge3_8_1_4096_4096_U0.grp_top_strm_chn_merge3_8_1_4096_4096_Pipeline_cols_loop_fu_98.strm_cnr_out_u_i22_blk_n);
    assign proc_20_data_PIPO_blk[1] = 1'b0;
    assign proc_20_start_FIFO_blk[1] = 1'b0;
    assign proc_20_TLF_FIFO_blk[1] = 1'b0;
    assign proc_20_input_sync_blk[1] = 1'b0;
    assign proc_20_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_20[1] = dl_detect_out ? proc_dep_vld_vec_20_reg[1] : (proc_20_data_FIFO_blk[1] | proc_20_data_PIPO_blk[1] | proc_20_start_FIFO_blk[1] | proc_20_TLF_FIFO_blk[1] | proc_20_input_sync_blk[1] | proc_20_output_sync_blk[1]);
    assign proc_20_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_chn_merge3_8_1_4096_4096_U0.grp_top_strm_chn_merge3_8_1_4096_4096_Pipeline_cols_loop_fu_98.strm_cnr_out_v_i23_blk_n);
    assign proc_20_data_PIPO_blk[2] = 1'b0;
    assign proc_20_start_FIFO_blk[2] = 1'b0;
    assign proc_20_TLF_FIFO_blk[2] = 1'b0;
    assign proc_20_input_sync_blk[2] = 1'b0;
    assign proc_20_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_20[2] = dl_detect_out ? proc_dep_vld_vec_20_reg[2] : (proc_20_data_FIFO_blk[2] | proc_20_data_PIPO_blk[2] | proc_20_start_FIFO_blk[2] | proc_20_TLF_FIFO_blk[2] | proc_20_input_sync_blk[2] | proc_20_output_sync_blk[2]);
    assign proc_20_data_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_chn_merge3_8_1_4096_4096_U0.grp_top_strm_chn_merge3_8_1_4096_4096_Pipeline_cols_loop_fu_98.strm_yuv_merge_out_i24_blk_n) | (~grp_top_pipeline_fu_456.top_strm_chn_merge3_8_1_4096_4096_U0.width_c76_blk_n) | (~grp_top_pipeline_fu_456.top_strm_chn_merge3_8_1_4096_4096_U0.height_c90_blk_n);
    assign proc_20_data_PIPO_blk[3] = 1'b0;
    assign proc_20_start_FIFO_blk[3] = 1'b0;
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
    assign in_chan_dep_vld_vec_20[0] = dep_chan_vld_17_20;
    assign in_chan_dep_data_vec_20[32 : 0] = dep_chan_data_17_20;
    assign token_in_vec_20[0] = token_17_20;
    assign in_chan_dep_vld_vec_20[1] = dep_chan_vld_18_20;
    assign in_chan_dep_data_vec_20[65 : 33] = dep_chan_data_18_20;
    assign token_in_vec_20[1] = token_18_20;
    assign in_chan_dep_vld_vec_20[2] = dep_chan_vld_19_20;
    assign in_chan_dep_data_vec_20[98 : 66] = dep_chan_data_19_20;
    assign token_in_vec_20[2] = token_19_20;
    assign in_chan_dep_vld_vec_20[3] = dep_chan_vld_21_20;
    assign in_chan_dep_data_vec_20[131 : 99] = dep_chan_data_21_20;
    assign token_in_vec_20[3] = token_21_20;
    assign dep_chan_vld_20_17 = out_chan_dep_vld_vec_20[0];
    assign dep_chan_data_20_17 = out_chan_dep_data_20;
    assign token_20_17 = token_out_vec_20[0];
    assign dep_chan_vld_20_18 = out_chan_dep_vld_vec_20[1];
    assign dep_chan_data_20_18 = out_chan_dep_data_20;
    assign token_20_18 = token_out_vec_20[1];
    assign dep_chan_vld_20_19 = out_chan_dep_vld_vec_20[2];
    assign dep_chan_data_20_19 = out_chan_dep_data_20;
    assign token_20_19 = token_out_vec_20[2];
    assign dep_chan_vld_20_21 = out_chan_dep_vld_vec_20[3];
    assign dep_chan_data_20_21 = out_chan_dep_data_20;
    assign token_20_21 = token_out_vec_20[3];

    // Process: grp_top_pipeline_fu_456.top_ee_i_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 21, 4, 4) cisp_lite_hls_deadlock_detect_unit_21 (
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

    assign proc_21_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_ee_i_U0.enable_blk_n);
    assign proc_21_data_PIPO_blk[0] = 1'b0;
    assign proc_21_start_FIFO_blk[0] = 1'b0;
    assign proc_21_TLF_FIFO_blk[0] = 1'b0;
    assign proc_21_input_sync_blk[0] = 1'b0;
    assign proc_21_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_21[0] = dl_detect_out ? proc_dep_vld_vec_21_reg[0] : (proc_21_data_FIFO_blk[0] | proc_21_data_PIPO_blk[0] | proc_21_start_FIFO_blk[0] | proc_21_TLF_FIFO_blk[0] | proc_21_input_sync_blk[0] | proc_21_output_sync_blk[0]);
    assign proc_21_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_ee_i_U0.grp_cisp_ee_8_1_4096_4096_s_fu_104.grp_cisp_ee_8_1_4096_4096_Pipeline_cols_loop_fu_251.strm_yuv_merge_out_i24_blk_n) | (~grp_top_pipeline_fu_456.top_ee_i_U0.width_blk_n) | (~grp_top_pipeline_fu_456.top_ee_i_U0.height_blk_n);
    assign proc_21_data_PIPO_blk[1] = 1'b0;
    assign proc_21_start_FIFO_blk[1] = 1'b0;
    assign proc_21_TLF_FIFO_blk[1] = 1'b0;
    assign proc_21_input_sync_blk[1] = 1'b0;
    assign proc_21_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_21[1] = dl_detect_out ? proc_dep_vld_vec_21_reg[1] : (proc_21_data_FIFO_blk[1] | proc_21_data_PIPO_blk[1] | proc_21_start_FIFO_blk[1] | proc_21_TLF_FIFO_blk[1] | proc_21_input_sync_blk[1] | proc_21_output_sync_blk[1]);
    assign proc_21_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_ee_i_U0.grp_cisp_ee_8_1_4096_4096_s_fu_104.grp_cisp_ee_8_1_4096_4096_Pipeline_cols_loop_fu_251.strm_isp_out29_blk_n) | (~grp_top_pipeline_fu_456.top_ee_i_U0.width_c75_blk_n) | (~grp_top_pipeline_fu_456.top_ee_i_U0.height_c89_blk_n);
    assign proc_21_data_PIPO_blk[2] = 1'b0;
    assign proc_21_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_strm_copy2_24_1_4096_4096_U0_U.if_full_n & grp_top_pipeline_fu_456.top_ee_i_U0.ap_start & ~grp_top_pipeline_fu_456.top_ee_i_U0.real_start & (trans_in_cnt_7 == trans_out_cnt_7) & ~grp_top_pipeline_fu_456.start_for_top_strm_copy2_24_1_4096_4096_U0_U.if_read);
    assign proc_21_TLF_FIFO_blk[2] = 1'b0;
    assign proc_21_input_sync_blk[2] = 1'b0;
    assign proc_21_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_21[2] = dl_detect_out ? proc_dep_vld_vec_21_reg[2] : (proc_21_data_FIFO_blk[2] | proc_21_data_PIPO_blk[2] | proc_21_start_FIFO_blk[2] | proc_21_TLF_FIFO_blk[2] | proc_21_input_sync_blk[2] | proc_21_output_sync_blk[2]);
    assign proc_21_data_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_456.top_ee_i_U0.ee_strength_blk_n);
    assign proc_21_data_PIPO_blk[3] = 1'b0;
    assign proc_21_start_FIFO_blk[3] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_ee_i_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_ee_i_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_ee_i_U0_U.if_write);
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
    assign in_chan_dep_vld_vec_21[0] = dep_chan_vld_0_21;
    assign in_chan_dep_data_vec_21[32 : 0] = dep_chan_data_0_21;
    assign token_in_vec_21[0] = token_0_21;
    assign in_chan_dep_vld_vec_21[1] = dep_chan_vld_17_21;
    assign in_chan_dep_data_vec_21[65 : 33] = dep_chan_data_17_21;
    assign token_in_vec_21[1] = token_17_21;
    assign in_chan_dep_vld_vec_21[2] = dep_chan_vld_20_21;
    assign in_chan_dep_data_vec_21[98 : 66] = dep_chan_data_20_21;
    assign token_in_vec_21[2] = token_20_21;
    assign in_chan_dep_vld_vec_21[3] = dep_chan_vld_22_21;
    assign in_chan_dep_data_vec_21[131 : 99] = dep_chan_data_22_21;
    assign token_in_vec_21[3] = token_22_21;
    assign dep_chan_vld_21_17 = out_chan_dep_vld_vec_21[0];
    assign dep_chan_data_21_17 = out_chan_dep_data_21;
    assign token_21_17 = token_out_vec_21[0];
    assign dep_chan_vld_21_20 = out_chan_dep_vld_vec_21[1];
    assign dep_chan_data_21_20 = out_chan_dep_data_21;
    assign token_21_20 = token_out_vec_21[1];
    assign dep_chan_vld_21_22 = out_chan_dep_vld_vec_21[2];
    assign dep_chan_data_21_22 = out_chan_dep_data_21;
    assign token_21_22 = token_out_vec_21[2];
    assign dep_chan_vld_21_0 = out_chan_dep_vld_vec_21[3];
    assign dep_chan_data_21_0 = out_chan_dep_data_21;
    assign token_21_0 = token_out_vec_21[3];

    // Process: grp_top_pipeline_fu_456.top_strm_copy2_24_1_4096_4096_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 22, 3, 3) cisp_lite_hls_deadlock_detect_unit_22 (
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

    assign proc_22_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_copy2_24_1_4096_4096_U0.grp_top_strm_copy2_24_1_4096_4096_Pipeline_cols_loop_fu_118.strm_isp_out29_blk_n) | (~grp_top_pipeline_fu_456.top_strm_copy2_24_1_4096_4096_U0.width_blk_n) | (~grp_top_pipeline_fu_456.top_strm_copy2_24_1_4096_4096_U0.height_blk_n);
    assign proc_22_data_PIPO_blk[0] = 1'b0;
    assign proc_22_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_strm_copy2_24_1_4096_4096_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_strm_copy2_24_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_strm_copy2_24_1_4096_4096_U0_U.if_write);
    assign proc_22_TLF_FIFO_blk[0] = 1'b0;
    assign proc_22_input_sync_blk[0] = 1'b0;
    assign proc_22_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_22[0] = dl_detect_out ? proc_dep_vld_vec_22_reg[0] : (proc_22_data_FIFO_blk[0] | proc_22_data_PIPO_blk[0] | proc_22_start_FIFO_blk[0] | proc_22_TLF_FIFO_blk[0] | proc_22_input_sync_blk[0] | proc_22_output_sync_blk[0]);
    assign proc_22_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_copy2_24_1_4096_4096_U0.grp_top_strm_copy2_24_1_4096_4096_Pipeline_cols_loop_fu_118.strm_vip_in30_blk_n) | (~grp_top_pipeline_fu_456.top_strm_copy2_24_1_4096_4096_U0.width_c74_blk_n) | (~grp_top_pipeline_fu_456.top_strm_copy2_24_1_4096_4096_U0.height_c88_blk_n);
    assign proc_22_data_PIPO_blk[1] = 1'b0;
    assign proc_22_start_FIFO_blk[1] = 1'b0;
    assign proc_22_TLF_FIFO_blk[1] = 1'b0;
    assign proc_22_input_sync_blk[1] = 1'b0;
    assign proc_22_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_22[1] = dl_detect_out ? proc_dep_vld_vec_22_reg[1] : (proc_22_data_FIFO_blk[1] | proc_22_data_PIPO_blk[1] | proc_22_start_FIFO_blk[1] | proc_22_TLF_FIFO_blk[1] | proc_22_input_sync_blk[1] | proc_22_output_sync_blk[1]);
    assign proc_22_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_copy2_24_1_4096_4096_U0.grp_top_strm_copy2_24_1_4096_4096_Pipeline_cols_loop_fu_118.strm_vip_in_131_blk_n) | (~grp_top_pipeline_fu_456.top_strm_copy2_24_1_4096_4096_U0.width_c_blk_n) | (~grp_top_pipeline_fu_456.top_strm_copy2_24_1_4096_4096_U0.height_c_blk_n);
    assign proc_22_data_PIPO_blk[2] = 1'b0;
    assign proc_22_start_FIFO_blk[2] = 1'b0;
    assign proc_22_TLF_FIFO_blk[2] = 1'b0;
    assign proc_22_input_sync_blk[2] = 1'b0;
    assign proc_22_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_22[2] = dl_detect_out ? proc_dep_vld_vec_22_reg[2] : (proc_22_data_FIFO_blk[2] | proc_22_data_PIPO_blk[2] | proc_22_start_FIFO_blk[2] | proc_22_TLF_FIFO_blk[2] | proc_22_input_sync_blk[2] | proc_22_output_sync_blk[2]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_22_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_22_reg <= proc_dep_vld_vec_22;
        end
    end
    assign in_chan_dep_vld_vec_22[0] = dep_chan_vld_21_22;
    assign in_chan_dep_data_vec_22[32 : 0] = dep_chan_data_21_22;
    assign token_in_vec_22[0] = token_21_22;
    assign in_chan_dep_vld_vec_22[1] = dep_chan_vld_23_22;
    assign in_chan_dep_data_vec_22[65 : 33] = dep_chan_data_23_22;
    assign token_in_vec_22[1] = token_23_22;
    assign in_chan_dep_vld_vec_22[2] = dep_chan_vld_27_22;
    assign in_chan_dep_data_vec_22[98 : 66] = dep_chan_data_27_22;
    assign token_in_vec_22[2] = token_27_22;
    assign dep_chan_vld_22_21 = out_chan_dep_vld_vec_22[0];
    assign dep_chan_data_22_21 = out_chan_dep_data_22;
    assign token_22_21 = token_out_vec_22[0];
    assign dep_chan_vld_22_23 = out_chan_dep_vld_vec_22[1];
    assign dep_chan_data_22_23 = out_chan_dep_data_22;
    assign token_22_23 = token_out_vec_22[1];
    assign dep_chan_vld_22_27 = out_chan_dep_vld_vec_22[2];
    assign dep_chan_data_22_27 = out_chan_dep_data_22;
    assign token_22_27 = token_out_vec_22[2];

    // Process: grp_top_pipeline_fu_456.top_yuv2rgb_i_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 23, 3, 3) cisp_lite_hls_deadlock_detect_unit_23 (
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

    assign proc_23_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_yuv2rgb_i_U0.vip_enable_blk_n);
    assign proc_23_data_PIPO_blk[0] = 1'b0;
    assign proc_23_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_yuv2rgb_i_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_yuv2rgb_i_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_yuv2rgb_i_U0_U.if_write);
    assign proc_23_TLF_FIFO_blk[0] = 1'b0;
    assign proc_23_input_sync_blk[0] = 1'b0;
    assign proc_23_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_23[0] = dl_detect_out ? proc_dep_vld_vec_23_reg[0] : (proc_23_data_FIFO_blk[0] | proc_23_data_PIPO_blk[0] | proc_23_start_FIFO_blk[0] | proc_23_TLF_FIFO_blk[0] | proc_23_input_sync_blk[0] | proc_23_output_sync_blk[0]);
    assign proc_23_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_yuv2rgb_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_56.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_dscale_out_i276_blk_n) | (~grp_top_pipeline_fu_456.top_yuv2rgb_i_U0.width_blk_n) | (~grp_top_pipeline_fu_456.top_yuv2rgb_i_U0.height_blk_n);
    assign proc_23_data_PIPO_blk[1] = 1'b0;
    assign proc_23_start_FIFO_blk[1] = 1'b0;
    assign proc_23_TLF_FIFO_blk[1] = 1'b0;
    assign proc_23_input_sync_blk[1] = 1'b0;
    assign proc_23_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_23[1] = dl_detect_out ? proc_dep_vld_vec_23_reg[1] : (proc_23_data_FIFO_blk[1] | proc_23_data_PIPO_blk[1] | proc_23_start_FIFO_blk[1] | proc_23_TLF_FIFO_blk[1] | proc_23_input_sync_blk[1] | proc_23_output_sync_blk[1]);
    assign proc_23_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_yuv2rgb_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_56.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_vip_out_133_blk_n);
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
    assign in_chan_dep_vld_vec_23[0] = dep_chan_vld_0_23;
    assign in_chan_dep_data_vec_23[32 : 0] = dep_chan_data_0_23;
    assign token_in_vec_23[0] = token_0_23;
    assign in_chan_dep_vld_vec_23[1] = dep_chan_vld_22_23;
    assign in_chan_dep_data_vec_23[65 : 33] = dep_chan_data_22_23;
    assign token_in_vec_23[1] = token_22_23;
    assign in_chan_dep_vld_vec_23[2] = dep_chan_vld_24_23;
    assign in_chan_dep_data_vec_23[98 : 66] = dep_chan_data_24_23;
    assign token_in_vec_23[2] = token_24_23;
    assign dep_chan_vld_23_0 = out_chan_dep_vld_vec_23[0];
    assign dep_chan_data_23_0 = out_chan_dep_data_23;
    assign token_23_0 = token_out_vec_23[0];
    assign dep_chan_vld_23_22 = out_chan_dep_vld_vec_23[1];
    assign dep_chan_data_23_22 = out_chan_dep_data_23;
    assign token_23_22 = token_out_vec_23[1];
    assign dep_chan_vld_23_24 = out_chan_dep_vld_vec_23[2];
    assign dep_chan_data_23_24 = out_chan_dep_data_23;
    assign token_23_24 = token_out_vec_23[2];

    // Process: grp_top_pipeline_fu_456.top_crop_i_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 24, 13, 13) cisp_lite_hls_deadlock_detect_unit_24 (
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

    assign proc_24_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_crop_i_U0.grp_cvip_crop_24_1_4096_4096_s_fu_96.grp_cvip_crop_24_1_4096_4096_Pipeline_cols_loop_fu_127.strm_yuv2rgb_out_i25_blk_n);
    assign proc_24_data_PIPO_blk[0] = 1'b0;
    assign proc_24_start_FIFO_blk[0] = 1'b0;
    assign proc_24_TLF_FIFO_blk[0] = 1'b0;
    assign proc_24_input_sync_blk[0] = 1'b0;
    assign proc_24_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_24[0] = dl_detect_out ? proc_dep_vld_vec_24_reg[0] : (proc_24_data_FIFO_blk[0] | proc_24_data_PIPO_blk[0] | proc_24_start_FIFO_blk[0] | proc_24_TLF_FIFO_blk[0] | proc_24_input_sync_blk[0] | proc_24_output_sync_blk[0]);
    assign proc_24_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_crop_i_U0.grp_cvip_crop_24_1_4096_4096_s_fu_96.grp_cvip_crop_24_1_4096_4096_Pipeline_cols_loop_fu_127.strm_crop_out_i26_blk_n) | (~grp_top_pipeline_fu_456.top_crop_i_U0.vip_enable_c109_blk_n);
    assign proc_24_data_PIPO_blk[1] = 1'b0;
    assign proc_24_start_FIFO_blk[1] = 1'b0;
    assign proc_24_TLF_FIFO_blk[1] = 1'b0;
    assign proc_24_input_sync_blk[1] = 1'b0;
    assign proc_24_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_24[1] = dl_detect_out ? proc_dep_vld_vec_24_reg[1] : (proc_24_data_FIFO_blk[1] | proc_24_data_PIPO_blk[1] | proc_24_start_FIFO_blk[1] | proc_24_TLF_FIFO_blk[1] | proc_24_input_sync_blk[1] | proc_24_output_sync_blk[1]);
    assign proc_24_data_FIFO_blk[2] = 1'b0;
    assign proc_24_data_PIPO_blk[2] = 1'b0;
    assign proc_24_start_FIFO_blk[2] = 1'b0;
    assign proc_24_TLF_FIFO_blk[2] = 1'b0;
    assign proc_24_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready);
    assign proc_24_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_24[2] = dl_detect_out ? proc_dep_vld_vec_24_reg[2] : (proc_24_data_FIFO_blk[2] | proc_24_data_PIPO_blk[2] | proc_24_start_FIFO_blk[2] | proc_24_TLF_FIFO_blk[2] | proc_24_input_sync_blk[2] | proc_24_output_sync_blk[2]);
    assign proc_24_data_FIFO_blk[3] = 1'b0;
    assign proc_24_data_PIPO_blk[3] = 1'b0;
    assign proc_24_start_FIFO_blk[3] = 1'b0;
    assign proc_24_TLF_FIFO_blk[3] = 1'b0;
    assign proc_24_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_24_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_24[3] = dl_detect_out ? proc_dep_vld_vec_24_reg[3] : (proc_24_data_FIFO_blk[3] | proc_24_data_PIPO_blk[3] | proc_24_start_FIFO_blk[3] | proc_24_TLF_FIFO_blk[3] | proc_24_input_sync_blk[3] | proc_24_output_sync_blk[3]);
    assign proc_24_data_FIFO_blk[4] = 1'b0;
    assign proc_24_data_PIPO_blk[4] = 1'b0;
    assign proc_24_start_FIFO_blk[4] = 1'b0;
    assign proc_24_TLF_FIFO_blk[4] = 1'b0;
    assign proc_24_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_24_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_24[4] = dl_detect_out ? proc_dep_vld_vec_24_reg[4] : (proc_24_data_FIFO_blk[4] | proc_24_data_PIPO_blk[4] | proc_24_start_FIFO_blk[4] | proc_24_TLF_FIFO_blk[4] | proc_24_input_sync_blk[4] | proc_24_output_sync_blk[4]);
    assign proc_24_data_FIFO_blk[5] = 1'b0;
    assign proc_24_data_PIPO_blk[5] = 1'b0;
    assign proc_24_start_FIFO_blk[5] = 1'b0;
    assign proc_24_TLF_FIFO_blk[5] = 1'b0;
    assign proc_24_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_24_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_24[5] = dl_detect_out ? proc_dep_vld_vec_24_reg[5] : (proc_24_data_FIFO_blk[5] | proc_24_data_PIPO_blk[5] | proc_24_start_FIFO_blk[5] | proc_24_TLF_FIFO_blk[5] | proc_24_input_sync_blk[5] | proc_24_output_sync_blk[5]);
    assign proc_24_data_FIFO_blk[6] = 1'b0;
    assign proc_24_data_PIPO_blk[6] = 1'b0;
    assign proc_24_start_FIFO_blk[6] = 1'b0;
    assign proc_24_TLF_FIFO_blk[6] = 1'b0;
    assign proc_24_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_24_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_24[6] = dl_detect_out ? proc_dep_vld_vec_24_reg[6] : (proc_24_data_FIFO_blk[6] | proc_24_data_PIPO_blk[6] | proc_24_start_FIFO_blk[6] | proc_24_TLF_FIFO_blk[6] | proc_24_input_sync_blk[6] | proc_24_output_sync_blk[6]);
    assign proc_24_data_FIFO_blk[7] = 1'b0;
    assign proc_24_data_PIPO_blk[7] = 1'b0;
    assign proc_24_start_FIFO_blk[7] = 1'b0;
    assign proc_24_TLF_FIFO_blk[7] = 1'b0;
    assign proc_24_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_24_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_24[7] = dl_detect_out ? proc_dep_vld_vec_24_reg[7] : (proc_24_data_FIFO_blk[7] | proc_24_data_PIPO_blk[7] | proc_24_start_FIFO_blk[7] | proc_24_TLF_FIFO_blk[7] | proc_24_input_sync_blk[7] | proc_24_output_sync_blk[7]);
    assign proc_24_data_FIFO_blk[8] = 1'b0;
    assign proc_24_data_PIPO_blk[8] = 1'b0;
    assign proc_24_start_FIFO_blk[8] = 1'b0;
    assign proc_24_TLF_FIFO_blk[8] = 1'b0;
    assign proc_24_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_24_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_24[8] = dl_detect_out ? proc_dep_vld_vec_24_reg[8] : (proc_24_data_FIFO_blk[8] | proc_24_data_PIPO_blk[8] | proc_24_start_FIFO_blk[8] | proc_24_TLF_FIFO_blk[8] | proc_24_input_sync_blk[8] | proc_24_output_sync_blk[8]);
    assign proc_24_data_FIFO_blk[9] = 1'b0;
    assign proc_24_data_PIPO_blk[9] = 1'b0;
    assign proc_24_start_FIFO_blk[9] = 1'b0;
    assign proc_24_TLF_FIFO_blk[9] = 1'b0;
    assign proc_24_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_24_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_24[9] = dl_detect_out ? proc_dep_vld_vec_24_reg[9] : (proc_24_data_FIFO_blk[9] | proc_24_data_PIPO_blk[9] | proc_24_start_FIFO_blk[9] | proc_24_TLF_FIFO_blk[9] | proc_24_input_sync_blk[9] | proc_24_output_sync_blk[9]);
    assign proc_24_data_FIFO_blk[10] = 1'b0;
    assign proc_24_data_PIPO_blk[10] = 1'b0;
    assign proc_24_start_FIFO_blk[10] = 1'b0;
    assign proc_24_TLF_FIFO_blk[10] = 1'b0;
    assign proc_24_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_24_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_24[10] = dl_detect_out ? proc_dep_vld_vec_24_reg[10] : (proc_24_data_FIFO_blk[10] | proc_24_data_PIPO_blk[10] | proc_24_start_FIFO_blk[10] | proc_24_TLF_FIFO_blk[10] | proc_24_input_sync_blk[10] | proc_24_output_sync_blk[10]);
    assign proc_24_data_FIFO_blk[11] = 1'b0;
    assign proc_24_data_PIPO_blk[11] = 1'b0;
    assign proc_24_start_FIFO_blk[11] = 1'b0;
    assign proc_24_TLF_FIFO_blk[11] = 1'b0;
    assign proc_24_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_24_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_24[11] = dl_detect_out ? proc_dep_vld_vec_24_reg[11] : (proc_24_data_FIFO_blk[11] | proc_24_data_PIPO_blk[11] | proc_24_start_FIFO_blk[11] | proc_24_TLF_FIFO_blk[11] | proc_24_input_sync_blk[11] | proc_24_output_sync_blk[11]);
    assign proc_24_data_FIFO_blk[12] = 1'b0;
    assign proc_24_data_PIPO_blk[12] = 1'b0;
    assign proc_24_start_FIFO_blk[12] = 1'b0;
    assign proc_24_TLF_FIFO_blk[12] = 1'b0;
    assign proc_24_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready);
    assign proc_24_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_24[12] = dl_detect_out ? proc_dep_vld_vec_24_reg[12] : (proc_24_data_FIFO_blk[12] | proc_24_data_PIPO_blk[12] | proc_24_start_FIFO_blk[12] | proc_24_TLF_FIFO_blk[12] | proc_24_input_sync_blk[12] | proc_24_output_sync_blk[12]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_24_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_24_reg <= proc_dep_vld_vec_24;
        end
    end
    assign in_chan_dep_vld_vec_24[0] = dep_chan_vld_0_24;
    assign in_chan_dep_data_vec_24[32 : 0] = dep_chan_data_0_24;
    assign token_in_vec_24[0] = token_0_24;
    assign in_chan_dep_vld_vec_24[1] = dep_chan_vld_1_24;
    assign in_chan_dep_data_vec_24[65 : 33] = dep_chan_data_1_24;
    assign token_in_vec_24[1] = token_1_24;
    assign in_chan_dep_vld_vec_24[2] = dep_chan_vld_3_24;
    assign in_chan_dep_data_vec_24[98 : 66] = dep_chan_data_3_24;
    assign token_in_vec_24[2] = token_3_24;
    assign in_chan_dep_vld_vec_24[3] = dep_chan_vld_4_24;
    assign in_chan_dep_data_vec_24[131 : 99] = dep_chan_data_4_24;
    assign token_in_vec_24[3] = token_4_24;
    assign in_chan_dep_vld_vec_24[4] = dep_chan_vld_7_24;
    assign in_chan_dep_data_vec_24[164 : 132] = dep_chan_data_7_24;
    assign token_in_vec_24[4] = token_7_24;
    assign in_chan_dep_vld_vec_24[5] = dep_chan_vld_10_24;
    assign in_chan_dep_data_vec_24[197 : 165] = dep_chan_data_10_24;
    assign token_in_vec_24[5] = token_10_24;
    assign in_chan_dep_vld_vec_24[6] = dep_chan_vld_11_24;
    assign in_chan_dep_data_vec_24[230 : 198] = dep_chan_data_11_24;
    assign token_in_vec_24[6] = token_11_24;
    assign in_chan_dep_vld_vec_24[7] = dep_chan_vld_12_24;
    assign in_chan_dep_data_vec_24[263 : 231] = dep_chan_data_12_24;
    assign token_in_vec_24[7] = token_12_24;
    assign in_chan_dep_vld_vec_24[8] = dep_chan_vld_13_24;
    assign in_chan_dep_data_vec_24[296 : 264] = dep_chan_data_13_24;
    assign token_in_vec_24[8] = token_13_24;
    assign in_chan_dep_vld_vec_24[9] = dep_chan_vld_17_24;
    assign in_chan_dep_data_vec_24[329 : 297] = dep_chan_data_17_24;
    assign token_in_vec_24[9] = token_17_24;
    assign in_chan_dep_vld_vec_24[10] = dep_chan_vld_23_24;
    assign in_chan_dep_data_vec_24[362 : 330] = dep_chan_data_23_24;
    assign token_in_vec_24[10] = token_23_24;
    assign in_chan_dep_vld_vec_24[11] = dep_chan_vld_25_24;
    assign in_chan_dep_data_vec_24[395 : 363] = dep_chan_data_25_24;
    assign token_in_vec_24[11] = token_25_24;
    assign in_chan_dep_vld_vec_24[12] = dep_chan_vld_28_24;
    assign in_chan_dep_data_vec_24[428 : 396] = dep_chan_data_28_24;
    assign token_in_vec_24[12] = token_28_24;
    assign dep_chan_vld_24_23 = out_chan_dep_vld_vec_24[0];
    assign dep_chan_data_24_23 = out_chan_dep_data_24;
    assign token_24_23 = token_out_vec_24[0];
    assign dep_chan_vld_24_25 = out_chan_dep_vld_vec_24[1];
    assign dep_chan_data_24_25 = out_chan_dep_data_24;
    assign token_24_25 = token_out_vec_24[1];
    assign dep_chan_vld_24_0 = out_chan_dep_vld_vec_24[2];
    assign dep_chan_data_24_0 = out_chan_dep_data_24;
    assign token_24_0 = token_out_vec_24[2];
    assign dep_chan_vld_24_1 = out_chan_dep_vld_vec_24[3];
    assign dep_chan_data_24_1 = out_chan_dep_data_24;
    assign token_24_1 = token_out_vec_24[3];
    assign dep_chan_vld_24_3 = out_chan_dep_vld_vec_24[4];
    assign dep_chan_data_24_3 = out_chan_dep_data_24;
    assign token_24_3 = token_out_vec_24[4];
    assign dep_chan_vld_24_4 = out_chan_dep_vld_vec_24[5];
    assign dep_chan_data_24_4 = out_chan_dep_data_24;
    assign token_24_4 = token_out_vec_24[5];
    assign dep_chan_vld_24_7 = out_chan_dep_vld_vec_24[6];
    assign dep_chan_data_24_7 = out_chan_dep_data_24;
    assign token_24_7 = token_out_vec_24[6];
    assign dep_chan_vld_24_10 = out_chan_dep_vld_vec_24[7];
    assign dep_chan_data_24_10 = out_chan_dep_data_24;
    assign token_24_10 = token_out_vec_24[7];
    assign dep_chan_vld_24_11 = out_chan_dep_vld_vec_24[8];
    assign dep_chan_data_24_11 = out_chan_dep_data_24;
    assign token_24_11 = token_out_vec_24[8];
    assign dep_chan_vld_24_12 = out_chan_dep_vld_vec_24[9];
    assign dep_chan_data_24_12 = out_chan_dep_data_24;
    assign token_24_12 = token_out_vec_24[9];
    assign dep_chan_vld_24_13 = out_chan_dep_vld_vec_24[10];
    assign dep_chan_data_24_13 = out_chan_dep_data_24;
    assign token_24_13 = token_out_vec_24[10];
    assign dep_chan_vld_24_17 = out_chan_dep_vld_vec_24[11];
    assign dep_chan_data_24_17 = out_chan_dep_data_24;
    assign token_24_17 = token_out_vec_24[11];
    assign dep_chan_vld_24_28 = out_chan_dep_vld_vec_24[12];
    assign dep_chan_data_24_28 = out_chan_dep_data_24;
    assign token_24_28 = token_out_vec_24[12];

    // Process: grp_top_pipeline_fu_456.top_dscale_i_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 25, 3, 3) cisp_lite_hls_deadlock_detect_unit_25 (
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

    assign proc_25_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_dscale_i_U0.vip_enable_blk_n) | (~grp_top_pipeline_fu_456.top_dscale_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_88.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_dscale_out_i276_blk_n);
    assign proc_25_data_PIPO_blk[0] = 1'b0;
    assign proc_25_start_FIFO_blk[0] = 1'b0;
    assign proc_25_TLF_FIFO_blk[0] = 1'b0;
    assign proc_25_input_sync_blk[0] = 1'b0;
    assign proc_25_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_25[0] = dl_detect_out ? proc_dep_vld_vec_25_reg[0] : (proc_25_data_FIFO_blk[0] | proc_25_data_PIPO_blk[0] | proc_25_start_FIFO_blk[0] | proc_25_TLF_FIFO_blk[0] | proc_25_input_sync_blk[0] | proc_25_output_sync_blk[0]);
    assign proc_25_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_dscale_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_88.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_vip_out_133_blk_n) | (~grp_top_pipeline_fu_456.top_dscale_i_U0.vip_enable_c_blk_n);
    assign proc_25_data_PIPO_blk[1] = 1'b0;
    assign proc_25_start_FIFO_blk[1] = 1'b0;
    assign proc_25_TLF_FIFO_blk[1] = 1'b0;
    assign proc_25_input_sync_blk[1] = 1'b0;
    assign proc_25_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_25[1] = dl_detect_out ? proc_dep_vld_vec_25_reg[1] : (proc_25_data_FIFO_blk[1] | proc_25_data_PIPO_blk[1] | proc_25_start_FIFO_blk[1] | proc_25_TLF_FIFO_blk[1] | proc_25_input_sync_blk[1] | proc_25_output_sync_blk[1]);
    assign proc_25_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_dscale_i_U0.crop_width_blk_n) | (~grp_top_pipeline_fu_456.top_dscale_i_U0.crop_height_blk_n) | (~grp_top_pipeline_fu_456.top_dscale_i_U0.dscale_h_blk_n) | (~grp_top_pipeline_fu_456.top_dscale_i_U0.dscale_v_blk_n);
    assign proc_25_data_PIPO_blk[2] = 1'b0;
    assign proc_25_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_dscale_i_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_dscale_i_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_dscale_i_U0_U.if_write);
    assign proc_25_TLF_FIFO_blk[2] = 1'b0;
    assign proc_25_input_sync_blk[2] = 1'b0;
    assign proc_25_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_25[2] = dl_detect_out ? proc_dep_vld_vec_25_reg[2] : (proc_25_data_FIFO_blk[2] | proc_25_data_PIPO_blk[2] | proc_25_start_FIFO_blk[2] | proc_25_TLF_FIFO_blk[2] | proc_25_input_sync_blk[2] | proc_25_output_sync_blk[2]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_25_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_25_reg <= proc_dep_vld_vec_25;
        end
    end
    assign in_chan_dep_vld_vec_25[0] = dep_chan_vld_0_25;
    assign in_chan_dep_data_vec_25[32 : 0] = dep_chan_data_0_25;
    assign token_in_vec_25[0] = token_0_25;
    assign in_chan_dep_vld_vec_25[1] = dep_chan_vld_24_25;
    assign in_chan_dep_data_vec_25[65 : 33] = dep_chan_data_24_25;
    assign token_in_vec_25[1] = token_24_25;
    assign in_chan_dep_vld_vec_25[2] = dep_chan_vld_26_25;
    assign in_chan_dep_data_vec_25[98 : 66] = dep_chan_data_26_25;
    assign token_in_vec_25[2] = token_26_25;
    assign dep_chan_vld_25_24 = out_chan_dep_vld_vec_25[0];
    assign dep_chan_data_25_24 = out_chan_dep_data_25;
    assign token_25_24 = token_out_vec_25[0];
    assign dep_chan_vld_25_26 = out_chan_dep_vld_vec_25[1];
    assign dep_chan_data_25_26 = out_chan_dep_data_25;
    assign token_25_26 = token_out_vec_25[1];
    assign dep_chan_vld_25_0 = out_chan_dep_vld_vec_25[2];
    assign dep_chan_data_25_0 = out_chan_dep_data_25;
    assign token_25_0 = token_out_vec_25[2];

    // Process: grp_top_pipeline_fu_456.top_yuv444to422_i_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 26, 3, 3) cisp_lite_hls_deadlock_detect_unit_26 (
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

    assign proc_26_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_yuv444to422_i_U0.vip_enable_blk_n) | (~grp_top_pipeline_fu_456.top_yuv444to422_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_92.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_dscale_out_i276_blk_n);
    assign proc_26_data_PIPO_blk[0] = 1'b0;
    assign proc_26_start_FIFO_blk[0] = 1'b0;
    assign proc_26_TLF_FIFO_blk[0] = 1'b0;
    assign proc_26_input_sync_blk[0] = 1'b0;
    assign proc_26_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_26[0] = dl_detect_out ? proc_dep_vld_vec_26_reg[0] : (proc_26_data_FIFO_blk[0] | proc_26_data_PIPO_blk[0] | proc_26_start_FIFO_blk[0] | proc_26_TLF_FIFO_blk[0] | proc_26_input_sync_blk[0] | proc_26_output_sync_blk[0]);
    assign proc_26_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_yuv444to422_i_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_92.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_vip_out_133_blk_n) | (~grp_top_pipeline_fu_456.top_yuv444to422_i_U0.dscale_width_c_blk_n) | (~grp_top_pipeline_fu_456.top_yuv444to422_i_U0.dscale_height_c_blk_n);
    assign proc_26_data_PIPO_blk[1] = 1'b0;
    assign proc_26_start_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_strm_to_axis_video_8_1_4096_4096_U0_U.if_full_n & grp_top_pipeline_fu_456.top_yuv444to422_i_U0.ap_start & ~grp_top_pipeline_fu_456.top_yuv444to422_i_U0.real_start & (trans_in_cnt_8 == trans_out_cnt_8) & ~grp_top_pipeline_fu_456.start_for_top_strm_to_axis_video_8_1_4096_4096_U0_U.if_read);
    assign proc_26_TLF_FIFO_blk[1] = 1'b0;
    assign proc_26_input_sync_blk[1] = 1'b0;
    assign proc_26_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_26[1] = dl_detect_out ? proc_dep_vld_vec_26_reg[1] : (proc_26_data_FIFO_blk[1] | proc_26_data_PIPO_blk[1] | proc_26_start_FIFO_blk[1] | proc_26_TLF_FIFO_blk[1] | proc_26_input_sync_blk[1] | proc_26_output_sync_blk[1]);
    assign proc_26_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_yuv444to422_i_U0.dscale_width_blk_n) | (~grp_top_pipeline_fu_456.top_yuv444to422_i_U0.dscale_height_blk_n) | (~grp_top_pipeline_fu_456.top_yuv444to422_i_U0.yuv444to422_mode_blk_n);
    assign proc_26_data_PIPO_blk[2] = 1'b0;
    assign proc_26_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_yuv444to422_i_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_yuv444to422_i_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_yuv444to422_i_U0_U.if_write);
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
    assign in_chan_dep_data_vec_26[32 : 0] = dep_chan_data_0_26;
    assign token_in_vec_26[0] = token_0_26;
    assign in_chan_dep_vld_vec_26[1] = dep_chan_vld_25_26;
    assign in_chan_dep_data_vec_26[65 : 33] = dep_chan_data_25_26;
    assign token_in_vec_26[1] = token_25_26;
    assign in_chan_dep_vld_vec_26[2] = dep_chan_vld_31_26;
    assign in_chan_dep_data_vec_26[98 : 66] = dep_chan_data_31_26;
    assign token_in_vec_26[2] = token_31_26;
    assign dep_chan_vld_26_25 = out_chan_dep_vld_vec_26[0];
    assign dep_chan_data_26_25 = out_chan_dep_data_26;
    assign token_26_25 = token_out_vec_26[0];
    assign dep_chan_vld_26_31 = out_chan_dep_vld_vec_26[1];
    assign dep_chan_data_26_31 = out_chan_dep_data_26;
    assign token_26_31 = token_out_vec_26[1];
    assign dep_chan_vld_26_0 = out_chan_dep_vld_vec_26[2];
    assign dep_chan_data_26_0 = out_chan_dep_data_26;
    assign token_26_0 = token_out_vec_26[2];

    // Process: grp_top_pipeline_fu_456.top_yuv2rgb_i_2_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 27, 3, 3) cisp_lite_hls_deadlock_detect_unit_27 (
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

    assign proc_27_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_yuv2rgb_i_2_U0.vip_enable_1_blk_n);
    assign proc_27_data_PIPO_blk[0] = 1'b0;
    assign proc_27_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_yuv2rgb_i_2_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_yuv2rgb_i_2_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_yuv2rgb_i_2_U0_U.if_write);
    assign proc_27_TLF_FIFO_blk[0] = 1'b0;
    assign proc_27_input_sync_blk[0] = 1'b0;
    assign proc_27_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_27[0] = dl_detect_out ? proc_dep_vld_vec_27_reg[0] : (proc_27_data_FIFO_blk[0] | proc_27_data_PIPO_blk[0] | proc_27_start_FIFO_blk[0] | proc_27_TLF_FIFO_blk[0] | proc_27_input_sync_blk[0] | proc_27_output_sync_blk[0]);
    assign proc_27_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_yuv2rgb_i_2_U0.grp_cvip_yuv2rgb_8_1_4096_4096_s_fu_68.grp_cvip_yuv2rgb_8_1_4096_4096_Pipeline_cols_loop_fu_64.strm_vip_in_131_blk_n) | (~grp_top_pipeline_fu_456.top_yuv2rgb_i_2_U0.width_blk_n) | (~grp_top_pipeline_fu_456.top_yuv2rgb_i_2_U0.height_blk_n);
    assign proc_27_data_PIPO_blk[1] = 1'b0;
    assign proc_27_start_FIFO_blk[1] = 1'b0;
    assign proc_27_TLF_FIFO_blk[1] = 1'b0;
    assign proc_27_input_sync_blk[1] = 1'b0;
    assign proc_27_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_27[1] = dl_detect_out ? proc_dep_vld_vec_27_reg[1] : (proc_27_data_FIFO_blk[1] | proc_27_data_PIPO_blk[1] | proc_27_start_FIFO_blk[1] | proc_27_TLF_FIFO_blk[1] | proc_27_input_sync_blk[1] | proc_27_output_sync_blk[1]);
    assign proc_27_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_yuv2rgb_i_2_U0.grp_cvip_yuv2rgb_8_1_4096_4096_s_fu_68.grp_cvip_yuv2rgb_8_1_4096_4096_Pipeline_cols_loop_fu_64.strm_yuv2rgb_out_i25_blk_n);
    assign proc_27_data_PIPO_blk[2] = 1'b0;
    assign proc_27_start_FIFO_blk[2] = 1'b0;
    assign proc_27_TLF_FIFO_blk[2] = 1'b0;
    assign proc_27_input_sync_blk[2] = 1'b0;
    assign proc_27_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_27[2] = dl_detect_out ? proc_dep_vld_vec_27_reg[2] : (proc_27_data_FIFO_blk[2] | proc_27_data_PIPO_blk[2] | proc_27_start_FIFO_blk[2] | proc_27_TLF_FIFO_blk[2] | proc_27_input_sync_blk[2] | proc_27_output_sync_blk[2]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_27_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_27_reg <= proc_dep_vld_vec_27;
        end
    end
    assign in_chan_dep_vld_vec_27[0] = dep_chan_vld_0_27;
    assign in_chan_dep_data_vec_27[32 : 0] = dep_chan_data_0_27;
    assign token_in_vec_27[0] = token_0_27;
    assign in_chan_dep_vld_vec_27[1] = dep_chan_vld_22_27;
    assign in_chan_dep_data_vec_27[65 : 33] = dep_chan_data_22_27;
    assign token_in_vec_27[1] = token_22_27;
    assign in_chan_dep_vld_vec_27[2] = dep_chan_vld_28_27;
    assign in_chan_dep_data_vec_27[98 : 66] = dep_chan_data_28_27;
    assign token_in_vec_27[2] = token_28_27;
    assign dep_chan_vld_27_0 = out_chan_dep_vld_vec_27[0];
    assign dep_chan_data_27_0 = out_chan_dep_data_27;
    assign token_27_0 = token_out_vec_27[0];
    assign dep_chan_vld_27_22 = out_chan_dep_vld_vec_27[1];
    assign dep_chan_data_27_22 = out_chan_dep_data_27;
    assign token_27_22 = token_out_vec_27[1];
    assign dep_chan_vld_27_28 = out_chan_dep_vld_vec_27[2];
    assign dep_chan_data_27_28 = out_chan_dep_data_27;
    assign token_27_28 = token_out_vec_27[2];

    // Process: grp_top_pipeline_fu_456.top_crop_i_3_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 28, 13, 13) cisp_lite_hls_deadlock_detect_unit_28 (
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

    assign proc_28_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_crop_i_3_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_84.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_dscale_out_i276_blk_n);
    assign proc_28_data_PIPO_blk[0] = 1'b0;
    assign proc_28_start_FIFO_blk[0] = 1'b0;
    assign proc_28_TLF_FIFO_blk[0] = 1'b0;
    assign proc_28_input_sync_blk[0] = 1'b0;
    assign proc_28_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_28[0] = dl_detect_out ? proc_dep_vld_vec_28_reg[0] : (proc_28_data_FIFO_blk[0] | proc_28_data_PIPO_blk[0] | proc_28_start_FIFO_blk[0] | proc_28_TLF_FIFO_blk[0] | proc_28_input_sync_blk[0] | proc_28_output_sync_blk[0]);
    assign proc_28_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_crop_i_3_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_84.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_vip_out_133_blk_n) | (~grp_top_pipeline_fu_456.top_crop_i_3_U0.vip_enable_1_c113_blk_n);
    assign proc_28_data_PIPO_blk[1] = 1'b0;
    assign proc_28_start_FIFO_blk[1] = 1'b0;
    assign proc_28_TLF_FIFO_blk[1] = 1'b0;
    assign proc_28_input_sync_blk[1] = 1'b0;
    assign proc_28_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_28[1] = dl_detect_out ? proc_dep_vld_vec_28_reg[1] : (proc_28_data_FIFO_blk[1] | proc_28_data_PIPO_blk[1] | proc_28_start_FIFO_blk[1] | proc_28_TLF_FIFO_blk[1] | proc_28_input_sync_blk[1] | proc_28_output_sync_blk[1]);
    assign proc_28_data_FIFO_blk[2] = 1'b0;
    assign proc_28_data_PIPO_blk[2] = 1'b0;
    assign proc_28_start_FIFO_blk[2] = 1'b0;
    assign proc_28_TLF_FIFO_blk[2] = 1'b0;
    assign proc_28_input_sync_blk[2] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_entry_proc_U0_ap_ready);
    assign proc_28_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_28[2] = dl_detect_out ? proc_dep_vld_vec_28_reg[2] : (proc_28_data_FIFO_blk[2] | proc_28_data_PIPO_blk[2] | proc_28_start_FIFO_blk[2] | proc_28_TLF_FIFO_blk[2] | proc_28_input_sync_blk[2] | proc_28_output_sync_blk[2]);
    assign proc_28_data_FIFO_blk[3] = 1'b0;
    assign proc_28_data_PIPO_blk[3] = 1'b0;
    assign proc_28_start_FIFO_blk[3] = 1'b0;
    assign proc_28_TLF_FIFO_blk[3] = 1'b0;
    assign proc_28_input_sync_blk[3] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_axis_video_to_stream_12_1_4096_4096_U0_ap_ready);
    assign proc_28_output_sync_blk[3] = 1'b0;
    assign proc_dep_vld_vec_28[3] = dl_detect_out ? proc_dep_vld_vec_28_reg[3] : (proc_28_data_FIFO_blk[3] | proc_28_data_PIPO_blk[3] | proc_28_start_FIFO_blk[3] | proc_28_TLF_FIFO_blk[3] | proc_28_input_sync_blk[3] | proc_28_output_sync_blk[3]);
    assign proc_28_data_FIFO_blk[4] = 1'b0;
    assign proc_28_data_PIPO_blk[4] = 1'b0;
    assign proc_28_start_FIFO_blk[4] = 1'b0;
    assign proc_28_TLF_FIFO_blk[4] = 1'b0;
    assign proc_28_input_sync_blk[4] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_blc_i_U0_ap_ready);
    assign proc_28_output_sync_blk[4] = 1'b0;
    assign proc_dep_vld_vec_28[4] = dl_detect_out ? proc_dep_vld_vec_28_reg[4] : (proc_28_data_FIFO_blk[4] | proc_28_data_PIPO_blk[4] | proc_28_start_FIFO_blk[4] | proc_28_TLF_FIFO_blk[4] | proc_28_input_sync_blk[4] | proc_28_output_sync_blk[4]);
    assign proc_28_data_FIFO_blk[5] = 1'b0;
    assign proc_28_data_PIPO_blk[5] = 1'b0;
    assign proc_28_start_FIFO_blk[5] = 1'b0;
    assign proc_28_TLF_FIFO_blk[5] = 1'b0;
    assign proc_28_input_sync_blk[5] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_bnr_i_U0_ap_ready);
    assign proc_28_output_sync_blk[5] = 1'b0;
    assign proc_dep_vld_vec_28[5] = dl_detect_out ? proc_dep_vld_vec_28_reg[5] : (proc_28_data_FIFO_blk[5] | proc_28_data_PIPO_blk[5] | proc_28_start_FIFO_blk[5] | proc_28_TLF_FIFO_blk[5] | proc_28_input_sync_blk[5] | proc_28_output_sync_blk[5]);
    assign proc_28_data_FIFO_blk[6] = 1'b0;
    assign proc_28_data_PIPO_blk[6] = 1'b0;
    assign proc_28_start_FIFO_blk[6] = 1'b0;
    assign proc_28_TLF_FIFO_blk[6] = 1'b0;
    assign proc_28_input_sync_blk[6] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_ae_i_U0_ap_ready);
    assign proc_28_output_sync_blk[6] = 1'b0;
    assign proc_dep_vld_vec_28[6] = dl_detect_out ? proc_dep_vld_vec_28_reg[6] : (proc_28_data_FIFO_blk[6] | proc_28_data_PIPO_blk[6] | proc_28_start_FIFO_blk[6] | proc_28_TLF_FIFO_blk[6] | proc_28_input_sync_blk[6] | proc_28_output_sync_blk[6]);
    assign proc_28_data_FIFO_blk[7] = 1'b0;
    assign proc_28_data_PIPO_blk[7] = 1'b0;
    assign proc_28_start_FIFO_blk[7] = 1'b0;
    assign proc_28_TLF_FIFO_blk[7] = 1'b0;
    assign proc_28_input_sync_blk[7] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_stat_awb_i_U0_ap_ready);
    assign proc_28_output_sync_blk[7] = 1'b0;
    assign proc_dep_vld_vec_28[7] = dl_detect_out ? proc_dep_vld_vec_28_reg[7] : (proc_28_data_FIFO_blk[7] | proc_28_data_PIPO_blk[7] | proc_28_start_FIFO_blk[7] | proc_28_TLF_FIFO_blk[7] | proc_28_input_sync_blk[7] | proc_28_output_sync_blk[7]);
    assign proc_28_data_FIFO_blk[8] = 1'b0;
    assign proc_28_data_PIPO_blk[8] = 1'b0;
    assign proc_28_start_FIFO_blk[8] = 1'b0;
    assign proc_28_TLF_FIFO_blk[8] = 1'b0;
    assign proc_28_input_sync_blk[8] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_wb_i_U0_ap_ready);
    assign proc_28_output_sync_blk[8] = 1'b0;
    assign proc_dep_vld_vec_28[8] = dl_detect_out ? proc_dep_vld_vec_28_reg[8] : (proc_28_data_FIFO_blk[8] | proc_28_data_PIPO_blk[8] | proc_28_start_FIFO_blk[8] | proc_28_TLF_FIFO_blk[8] | proc_28_input_sync_blk[8] | proc_28_output_sync_blk[8]);
    assign proc_28_data_FIFO_blk[9] = 1'b0;
    assign proc_28_data_PIPO_blk[9] = 1'b0;
    assign proc_28_start_FIFO_blk[9] = 1'b0;
    assign proc_28_TLF_FIFO_blk[9] = 1'b0;
    assign proc_28_input_sync_blk[9] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ccm_i_U0_ap_ready);
    assign proc_28_output_sync_blk[9] = 1'b0;
    assign proc_dep_vld_vec_28[9] = dl_detect_out ? proc_dep_vld_vec_28_reg[9] : (proc_28_data_FIFO_blk[9] | proc_28_data_PIPO_blk[9] | proc_28_start_FIFO_blk[9] | proc_28_TLF_FIFO_blk[9] | proc_28_input_sync_blk[9] | proc_28_output_sync_blk[9]);
    assign proc_28_data_FIFO_blk[10] = 1'b0;
    assign proc_28_data_PIPO_blk[10] = 1'b0;
    assign proc_28_start_FIFO_blk[10] = 1'b0;
    assign proc_28_TLF_FIFO_blk[10] = 1'b0;
    assign proc_28_input_sync_blk[10] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_gamma_i_U0_ap_ready);
    assign proc_28_output_sync_blk[10] = 1'b0;
    assign proc_dep_vld_vec_28[10] = dl_detect_out ? proc_dep_vld_vec_28_reg[10] : (proc_28_data_FIFO_blk[10] | proc_28_data_PIPO_blk[10] | proc_28_start_FIFO_blk[10] | proc_28_TLF_FIFO_blk[10] | proc_28_input_sync_blk[10] | proc_28_output_sync_blk[10]);
    assign proc_28_data_FIFO_blk[11] = 1'b0;
    assign proc_28_data_PIPO_blk[11] = 1'b0;
    assign proc_28_start_FIFO_blk[11] = 1'b0;
    assign proc_28_TLF_FIFO_blk[11] = 1'b0;
    assign proc_28_input_sync_blk[11] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_ynr_i_U0_ap_ready);
    assign proc_28_output_sync_blk[11] = 1'b0;
    assign proc_dep_vld_vec_28[11] = dl_detect_out ? proc_dep_vld_vec_28_reg[11] : (proc_28_data_FIFO_blk[11] | proc_28_data_PIPO_blk[11] | proc_28_start_FIFO_blk[11] | proc_28_TLF_FIFO_blk[11] | proc_28_input_sync_blk[11] | proc_28_output_sync_blk[11]);
    assign proc_28_data_FIFO_blk[12] = 1'b0;
    assign proc_28_data_PIPO_blk[12] = 1'b0;
    assign proc_28_start_FIFO_blk[12] = 1'b0;
    assign proc_28_TLF_FIFO_blk[12] = 1'b0;
    assign proc_28_input_sync_blk[12] = 1'b0 | (grp_top_pipeline_fu_456.ap_sync_top_crop_i_3_U0_ap_ready & grp_top_pipeline_fu_456.top_crop_i_3_U0.ap_idle & ~grp_top_pipeline_fu_456.ap_sync_top_crop_i_U0_ap_ready);
    assign proc_28_output_sync_blk[12] = 1'b0;
    assign proc_dep_vld_vec_28[12] = dl_detect_out ? proc_dep_vld_vec_28_reg[12] : (proc_28_data_FIFO_blk[12] | proc_28_data_PIPO_blk[12] | proc_28_start_FIFO_blk[12] | proc_28_TLF_FIFO_blk[12] | proc_28_input_sync_blk[12] | proc_28_output_sync_blk[12]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_28_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_28_reg <= proc_dep_vld_vec_28;
        end
    end
    assign in_chan_dep_vld_vec_28[0] = dep_chan_vld_0_28;
    assign in_chan_dep_data_vec_28[32 : 0] = dep_chan_data_0_28;
    assign token_in_vec_28[0] = token_0_28;
    assign in_chan_dep_vld_vec_28[1] = dep_chan_vld_1_28;
    assign in_chan_dep_data_vec_28[65 : 33] = dep_chan_data_1_28;
    assign token_in_vec_28[1] = token_1_28;
    assign in_chan_dep_vld_vec_28[2] = dep_chan_vld_3_28;
    assign in_chan_dep_data_vec_28[98 : 66] = dep_chan_data_3_28;
    assign token_in_vec_28[2] = token_3_28;
    assign in_chan_dep_vld_vec_28[3] = dep_chan_vld_4_28;
    assign in_chan_dep_data_vec_28[131 : 99] = dep_chan_data_4_28;
    assign token_in_vec_28[3] = token_4_28;
    assign in_chan_dep_vld_vec_28[4] = dep_chan_vld_7_28;
    assign in_chan_dep_data_vec_28[164 : 132] = dep_chan_data_7_28;
    assign token_in_vec_28[4] = token_7_28;
    assign in_chan_dep_vld_vec_28[5] = dep_chan_vld_10_28;
    assign in_chan_dep_data_vec_28[197 : 165] = dep_chan_data_10_28;
    assign token_in_vec_28[5] = token_10_28;
    assign in_chan_dep_vld_vec_28[6] = dep_chan_vld_11_28;
    assign in_chan_dep_data_vec_28[230 : 198] = dep_chan_data_11_28;
    assign token_in_vec_28[6] = token_11_28;
    assign in_chan_dep_vld_vec_28[7] = dep_chan_vld_12_28;
    assign in_chan_dep_data_vec_28[263 : 231] = dep_chan_data_12_28;
    assign token_in_vec_28[7] = token_12_28;
    assign in_chan_dep_vld_vec_28[8] = dep_chan_vld_13_28;
    assign in_chan_dep_data_vec_28[296 : 264] = dep_chan_data_13_28;
    assign token_in_vec_28[8] = token_13_28;
    assign in_chan_dep_vld_vec_28[9] = dep_chan_vld_17_28;
    assign in_chan_dep_data_vec_28[329 : 297] = dep_chan_data_17_28;
    assign token_in_vec_28[9] = token_17_28;
    assign in_chan_dep_vld_vec_28[10] = dep_chan_vld_24_28;
    assign in_chan_dep_data_vec_28[362 : 330] = dep_chan_data_24_28;
    assign token_in_vec_28[10] = token_24_28;
    assign in_chan_dep_vld_vec_28[11] = dep_chan_vld_27_28;
    assign in_chan_dep_data_vec_28[395 : 363] = dep_chan_data_27_28;
    assign token_in_vec_28[11] = token_27_28;
    assign in_chan_dep_vld_vec_28[12] = dep_chan_vld_29_28;
    assign in_chan_dep_data_vec_28[428 : 396] = dep_chan_data_29_28;
    assign token_in_vec_28[12] = token_29_28;
    assign dep_chan_vld_28_27 = out_chan_dep_vld_vec_28[0];
    assign dep_chan_data_28_27 = out_chan_dep_data_28;
    assign token_28_27 = token_out_vec_28[0];
    assign dep_chan_vld_28_29 = out_chan_dep_vld_vec_28[1];
    assign dep_chan_data_28_29 = out_chan_dep_data_28;
    assign token_28_29 = token_out_vec_28[1];
    assign dep_chan_vld_28_0 = out_chan_dep_vld_vec_28[2];
    assign dep_chan_data_28_0 = out_chan_dep_data_28;
    assign token_28_0 = token_out_vec_28[2];
    assign dep_chan_vld_28_1 = out_chan_dep_vld_vec_28[3];
    assign dep_chan_data_28_1 = out_chan_dep_data_28;
    assign token_28_1 = token_out_vec_28[3];
    assign dep_chan_vld_28_3 = out_chan_dep_vld_vec_28[4];
    assign dep_chan_data_28_3 = out_chan_dep_data_28;
    assign token_28_3 = token_out_vec_28[4];
    assign dep_chan_vld_28_4 = out_chan_dep_vld_vec_28[5];
    assign dep_chan_data_28_4 = out_chan_dep_data_28;
    assign token_28_4 = token_out_vec_28[5];
    assign dep_chan_vld_28_7 = out_chan_dep_vld_vec_28[6];
    assign dep_chan_data_28_7 = out_chan_dep_data_28;
    assign token_28_7 = token_out_vec_28[6];
    assign dep_chan_vld_28_10 = out_chan_dep_vld_vec_28[7];
    assign dep_chan_data_28_10 = out_chan_dep_data_28;
    assign token_28_10 = token_out_vec_28[7];
    assign dep_chan_vld_28_11 = out_chan_dep_vld_vec_28[8];
    assign dep_chan_data_28_11 = out_chan_dep_data_28;
    assign token_28_11 = token_out_vec_28[8];
    assign dep_chan_vld_28_12 = out_chan_dep_vld_vec_28[9];
    assign dep_chan_data_28_12 = out_chan_dep_data_28;
    assign token_28_12 = token_out_vec_28[9];
    assign dep_chan_vld_28_13 = out_chan_dep_vld_vec_28[10];
    assign dep_chan_data_28_13 = out_chan_dep_data_28;
    assign token_28_13 = token_out_vec_28[10];
    assign dep_chan_vld_28_17 = out_chan_dep_vld_vec_28[11];
    assign dep_chan_data_28_17 = out_chan_dep_data_28;
    assign token_28_17 = token_out_vec_28[11];
    assign dep_chan_vld_28_24 = out_chan_dep_vld_vec_28[12];
    assign dep_chan_data_28_24 = out_chan_dep_data_28;
    assign token_28_24 = token_out_vec_28[12];

    // Process: grp_top_pipeline_fu_456.top_dscale_i_4_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 29, 3, 3) cisp_lite_hls_deadlock_detect_unit_29 (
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

    assign proc_29_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_dscale_i_4_U0.vip_enable_1_blk_n) | (~grp_top_pipeline_fu_456.top_dscale_i_4_U0.grp_cvip_dscale_24_1_4096_4096_s_fu_100.grp_cvip_dscale_24_1_4096_4096_Pipeline_cols_loop_fu_98.strm_crop_out_i26_blk_n);
    assign proc_29_data_PIPO_blk[0] = 1'b0;
    assign proc_29_start_FIFO_blk[0] = 1'b0;
    assign proc_29_TLF_FIFO_blk[0] = 1'b0;
    assign proc_29_input_sync_blk[0] = 1'b0;
    assign proc_29_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_29[0] = dl_detect_out ? proc_dep_vld_vec_29_reg[0] : (proc_29_data_FIFO_blk[0] | proc_29_data_PIPO_blk[0] | proc_29_start_FIFO_blk[0] | proc_29_TLF_FIFO_blk[0] | proc_29_input_sync_blk[0] | proc_29_output_sync_blk[0]);
    assign proc_29_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_dscale_i_4_U0.grp_cvip_dscale_24_1_4096_4096_s_fu_100.grp_cvip_dscale_24_1_4096_4096_Pipeline_cols_loop_fu_98.strm_dscale_out_i27_blk_n) | (~grp_top_pipeline_fu_456.top_dscale_i_4_U0.vip_enable_1_c_blk_n);
    assign proc_29_data_PIPO_blk[1] = 1'b0;
    assign proc_29_start_FIFO_blk[1] = 1'b0;
    assign proc_29_TLF_FIFO_blk[1] = 1'b0;
    assign proc_29_input_sync_blk[1] = 1'b0;
    assign proc_29_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_29[1] = dl_detect_out ? proc_dep_vld_vec_29_reg[1] : (proc_29_data_FIFO_blk[1] | proc_29_data_PIPO_blk[1] | proc_29_start_FIFO_blk[1] | proc_29_TLF_FIFO_blk[1] | proc_29_input_sync_blk[1] | proc_29_output_sync_blk[1]);
    assign proc_29_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_dscale_i_4_U0.crop_width_1_blk_n) | (~grp_top_pipeline_fu_456.top_dscale_i_4_U0.crop_height_1_blk_n) | (~grp_top_pipeline_fu_456.top_dscale_i_4_U0.dscale_h_1_blk_n) | (~grp_top_pipeline_fu_456.top_dscale_i_4_U0.dscale_v_1_blk_n);
    assign proc_29_data_PIPO_blk[2] = 1'b0;
    assign proc_29_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_dscale_i_4_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_dscale_i_4_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_dscale_i_4_U0_U.if_write);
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
    assign in_chan_dep_data_vec_29[32 : 0] = dep_chan_data_0_29;
    assign token_in_vec_29[0] = token_0_29;
    assign in_chan_dep_vld_vec_29[1] = dep_chan_vld_28_29;
    assign in_chan_dep_data_vec_29[65 : 33] = dep_chan_data_28_29;
    assign token_in_vec_29[1] = token_28_29;
    assign in_chan_dep_vld_vec_29[2] = dep_chan_vld_30_29;
    assign in_chan_dep_data_vec_29[98 : 66] = dep_chan_data_30_29;
    assign token_in_vec_29[2] = token_30_29;
    assign dep_chan_vld_29_28 = out_chan_dep_vld_vec_29[0];
    assign dep_chan_data_29_28 = out_chan_dep_data_29;
    assign token_29_28 = token_out_vec_29[0];
    assign dep_chan_vld_29_30 = out_chan_dep_vld_vec_29[1];
    assign dep_chan_data_29_30 = out_chan_dep_data_29;
    assign token_29_30 = token_out_vec_29[1];
    assign dep_chan_vld_29_0 = out_chan_dep_vld_vec_29[2];
    assign dep_chan_data_29_0 = out_chan_dep_data_29;
    assign token_29_0 = token_out_vec_29[2];

    // Process: grp_top_pipeline_fu_456.top_yuv444to422_i_5_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 30, 3, 3) cisp_lite_hls_deadlock_detect_unit_30 (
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

    assign proc_30_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_yuv444to422_i_5_U0.vip_enable_1_blk_n) | (~grp_top_pipeline_fu_456.top_yuv444to422_i_5_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_92.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_dscale_out_i276_blk_n);
    assign proc_30_data_PIPO_blk[0] = 1'b0;
    assign proc_30_start_FIFO_blk[0] = 1'b0;
    assign proc_30_TLF_FIFO_blk[0] = 1'b0;
    assign proc_30_input_sync_blk[0] = 1'b0;
    assign proc_30_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_30[0] = dl_detect_out ? proc_dep_vld_vec_30_reg[0] : (proc_30_data_FIFO_blk[0] | proc_30_data_PIPO_blk[0] | proc_30_start_FIFO_blk[0] | proc_30_TLF_FIFO_blk[0] | proc_30_input_sync_blk[0] | proc_30_output_sync_blk[0]);
    assign proc_30_data_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.top_yuv444to422_i_5_U0.grp_top_strm_copy_24_1_4096_4096_s_fu_92.grp_top_strm_copy_24_1_4096_4096_Pipeline_cols_loop_fu_64.strm_vip_out_133_blk_n) | (~grp_top_pipeline_fu_456.top_yuv444to422_i_5_U0.dscale_width_1_c_blk_n) | (~grp_top_pipeline_fu_456.top_yuv444to422_i_5_U0.dscale_height_1_c_blk_n);
    assign proc_30_data_PIPO_blk[1] = 1'b0;
    assign proc_30_start_FIFO_blk[1] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_strm_to_axis_video_8_1_4096_4096_6_U0_U.if_full_n & grp_top_pipeline_fu_456.top_yuv444to422_i_5_U0.ap_start & ~grp_top_pipeline_fu_456.top_yuv444to422_i_5_U0.real_start & (trans_in_cnt_9 == trans_out_cnt_9) & ~grp_top_pipeline_fu_456.start_for_top_strm_to_axis_video_8_1_4096_4096_6_U0_U.if_read);
    assign proc_30_TLF_FIFO_blk[1] = 1'b0;
    assign proc_30_input_sync_blk[1] = 1'b0;
    assign proc_30_output_sync_blk[1] = 1'b0;
    assign proc_dep_vld_vec_30[1] = dl_detect_out ? proc_dep_vld_vec_30_reg[1] : (proc_30_data_FIFO_blk[1] | proc_30_data_PIPO_blk[1] | proc_30_start_FIFO_blk[1] | proc_30_TLF_FIFO_blk[1] | proc_30_input_sync_blk[1] | proc_30_output_sync_blk[1]);
    assign proc_30_data_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.top_yuv444to422_i_5_U0.dscale_width_1_blk_n) | (~grp_top_pipeline_fu_456.top_yuv444to422_i_5_U0.dscale_height_1_blk_n) | (~grp_top_pipeline_fu_456.top_yuv444to422_i_5_U0.yuv444to422_mode_1_blk_n);
    assign proc_30_data_PIPO_blk[2] = 1'b0;
    assign proc_30_start_FIFO_blk[2] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_yuv444to422_i_5_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_yuv444to422_i_5_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_yuv444to422_i_5_U0_U.if_write);
    assign proc_30_TLF_FIFO_blk[2] = 1'b0;
    assign proc_30_input_sync_blk[2] = 1'b0;
    assign proc_30_output_sync_blk[2] = 1'b0;
    assign proc_dep_vld_vec_30[2] = dl_detect_out ? proc_dep_vld_vec_30_reg[2] : (proc_30_data_FIFO_blk[2] | proc_30_data_PIPO_blk[2] | proc_30_start_FIFO_blk[2] | proc_30_TLF_FIFO_blk[2] | proc_30_input_sync_blk[2] | proc_30_output_sync_blk[2]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_30_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_30_reg <= proc_dep_vld_vec_30;
        end
    end
    assign in_chan_dep_vld_vec_30[0] = dep_chan_vld_0_30;
    assign in_chan_dep_data_vec_30[32 : 0] = dep_chan_data_0_30;
    assign token_in_vec_30[0] = token_0_30;
    assign in_chan_dep_vld_vec_30[1] = dep_chan_vld_29_30;
    assign in_chan_dep_data_vec_30[65 : 33] = dep_chan_data_29_30;
    assign token_in_vec_30[1] = token_29_30;
    assign in_chan_dep_vld_vec_30[2] = dep_chan_vld_32_30;
    assign in_chan_dep_data_vec_30[98 : 66] = dep_chan_data_32_30;
    assign token_in_vec_30[2] = token_32_30;
    assign dep_chan_vld_30_29 = out_chan_dep_vld_vec_30[0];
    assign dep_chan_data_30_29 = out_chan_dep_data_30;
    assign token_30_29 = token_out_vec_30[0];
    assign dep_chan_vld_30_32 = out_chan_dep_vld_vec_30[1];
    assign dep_chan_data_30_32 = out_chan_dep_data_30;
    assign token_30_32 = token_out_vec_30[1];
    assign dep_chan_vld_30_0 = out_chan_dep_vld_vec_30[2];
    assign dep_chan_data_30_0 = out_chan_dep_data_30;
    assign token_30_0 = token_out_vec_30[2];

    // Process: grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 31, 4, 4) cisp_lite_hls_deadlock_detect_unit_31 (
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

    assign proc_31_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_U0.grp_top_strm_to_axis_video_8_1_4096_4096_Pipeline_cols_loop_fu_90.strm_vip_out32_blk_n) | (~grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_U0.width_blk_n) | (~grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_U0.height_blk_n);
    assign proc_31_data_PIPO_blk[0] = 1'b0;
    assign proc_31_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_strm_to_axis_video_8_1_4096_4096_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_strm_to_axis_video_8_1_4096_4096_U0_U.if_write);
    assign proc_31_TLF_FIFO_blk[0] = 1'b0;
    assign proc_31_input_sync_blk[0] = 1'b0;
    assign proc_31_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_31[0] = dl_detect_out ? proc_dep_vld_vec_31_reg[0] : (proc_31_data_FIFO_blk[0] | proc_31_data_PIPO_blk[0] | proc_31_start_FIFO_blk[0] | proc_31_TLF_FIFO_blk[0] | proc_31_input_sync_blk[0] | proc_31_output_sync_blk[0]);
    assign proc_31_data_FIFO_blk[1] = 1'b0;
    assign proc_31_data_PIPO_blk[1] = 1'b0;
    assign proc_31_start_FIFO_blk[1] = 1'b0;
    assign proc_31_TLF_FIFO_blk[1] = 1'b0;
    assign proc_31_input_sync_blk[1] = 1'b0;
    assign proc_31_output_sync_blk[1] = 1'b0 | (ap_done_reg_2 & grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_U0.ap_done & ~grp_top_pipeline_fu_456.top_stat_ae_i_U0.ap_done);
    assign proc_dep_vld_vec_31[1] = dl_detect_out ? proc_dep_vld_vec_31_reg[1] : (proc_31_data_FIFO_blk[1] | proc_31_data_PIPO_blk[1] | proc_31_start_FIFO_blk[1] | proc_31_TLF_FIFO_blk[1] | proc_31_input_sync_blk[1] | proc_31_output_sync_blk[1]);
    assign proc_31_data_FIFO_blk[2] = 1'b0;
    assign proc_31_data_PIPO_blk[2] = 1'b0;
    assign proc_31_start_FIFO_blk[2] = 1'b0;
    assign proc_31_TLF_FIFO_blk[2] = 1'b0;
    assign proc_31_input_sync_blk[2] = 1'b0;
    assign proc_31_output_sync_blk[2] = 1'b0 | (ap_done_reg_2 & grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_U0.ap_done & ~grp_top_pipeline_fu_456.top_stat_awb_i_U0.ap_done);
    assign proc_dep_vld_vec_31[2] = dl_detect_out ? proc_dep_vld_vec_31_reg[2] : (proc_31_data_FIFO_blk[2] | proc_31_data_PIPO_blk[2] | proc_31_start_FIFO_blk[2] | proc_31_TLF_FIFO_blk[2] | proc_31_input_sync_blk[2] | proc_31_output_sync_blk[2]);
    assign proc_31_data_FIFO_blk[3] = 1'b0;
    assign proc_31_data_PIPO_blk[3] = 1'b0;
    assign proc_31_start_FIFO_blk[3] = 1'b0;
    assign proc_31_TLF_FIFO_blk[3] = 1'b0;
    assign proc_31_input_sync_blk[3] = 1'b0;
    assign proc_31_output_sync_blk[3] = 1'b0 | (ap_done_reg_2 & grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_U0.ap_done & ~grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_6_U0.ap_done);
    assign proc_dep_vld_vec_31[3] = dl_detect_out ? proc_dep_vld_vec_31_reg[3] : (proc_31_data_FIFO_blk[3] | proc_31_data_PIPO_blk[3] | proc_31_start_FIFO_blk[3] | proc_31_TLF_FIFO_blk[3] | proc_31_input_sync_blk[3] | proc_31_output_sync_blk[3]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_31_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_31_reg <= proc_dep_vld_vec_31;
        end
    end
    assign in_chan_dep_vld_vec_31[0] = dep_chan_vld_7_31;
    assign in_chan_dep_data_vec_31[32 : 0] = dep_chan_data_7_31;
    assign token_in_vec_31[0] = token_7_31;
    assign in_chan_dep_vld_vec_31[1] = dep_chan_vld_10_31;
    assign in_chan_dep_data_vec_31[65 : 33] = dep_chan_data_10_31;
    assign token_in_vec_31[1] = token_10_31;
    assign in_chan_dep_vld_vec_31[2] = dep_chan_vld_26_31;
    assign in_chan_dep_data_vec_31[98 : 66] = dep_chan_data_26_31;
    assign token_in_vec_31[2] = token_26_31;
    assign in_chan_dep_vld_vec_31[3] = dep_chan_vld_32_31;
    assign in_chan_dep_data_vec_31[131 : 99] = dep_chan_data_32_31;
    assign token_in_vec_31[3] = token_32_31;
    assign dep_chan_vld_31_26 = out_chan_dep_vld_vec_31[0];
    assign dep_chan_data_31_26 = out_chan_dep_data_31;
    assign token_31_26 = token_out_vec_31[0];
    assign dep_chan_vld_31_7 = out_chan_dep_vld_vec_31[1];
    assign dep_chan_data_31_7 = out_chan_dep_data_31;
    assign token_31_7 = token_out_vec_31[1];
    assign dep_chan_vld_31_10 = out_chan_dep_vld_vec_31[2];
    assign dep_chan_data_31_10 = out_chan_dep_data_31;
    assign token_31_10 = token_out_vec_31[2];
    assign dep_chan_vld_31_32 = out_chan_dep_vld_vec_31[3];
    assign dep_chan_data_31_32 = out_chan_dep_data_31;
    assign token_31_32 = token_out_vec_31[3];

    // Process: grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_6_U0
    cisp_lite_hls_deadlock_detect_unit #(33, 32, 4, 4) cisp_lite_hls_deadlock_detect_unit_32 (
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

    assign proc_32_data_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_6_U0.grp_top_strm_to_axis_video_8_1_4096_4096_6_Pipeline_cols_loop_fu_90.strm_vip_out_133_blk_n) | (~grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_6_U0.width_blk_n) | (~grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_6_U0.height_blk_n);
    assign proc_32_data_PIPO_blk[0] = 1'b0;
    assign proc_32_start_FIFO_blk[0] = 1'b0 | (~grp_top_pipeline_fu_456.start_for_top_strm_to_axis_video_8_1_4096_4096_6_U0_U.if_empty_n & grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_6_U0.ap_idle & ~grp_top_pipeline_fu_456.start_for_top_strm_to_axis_video_8_1_4096_4096_6_U0_U.if_write);
    assign proc_32_TLF_FIFO_blk[0] = 1'b0;
    assign proc_32_input_sync_blk[0] = 1'b0;
    assign proc_32_output_sync_blk[0] = 1'b0;
    assign proc_dep_vld_vec_32[0] = dl_detect_out ? proc_dep_vld_vec_32_reg[0] : (proc_32_data_FIFO_blk[0] | proc_32_data_PIPO_blk[0] | proc_32_start_FIFO_blk[0] | proc_32_TLF_FIFO_blk[0] | proc_32_input_sync_blk[0] | proc_32_output_sync_blk[0]);
    assign proc_32_data_FIFO_blk[1] = 1'b0;
    assign proc_32_data_PIPO_blk[1] = 1'b0;
    assign proc_32_start_FIFO_blk[1] = 1'b0;
    assign proc_32_TLF_FIFO_blk[1] = 1'b0;
    assign proc_32_input_sync_blk[1] = 1'b0;
    assign proc_32_output_sync_blk[1] = 1'b0 | (ap_done_reg_3 & grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_6_U0.ap_done & ~grp_top_pipeline_fu_456.top_stat_ae_i_U0.ap_done);
    assign proc_dep_vld_vec_32[1] = dl_detect_out ? proc_dep_vld_vec_32_reg[1] : (proc_32_data_FIFO_blk[1] | proc_32_data_PIPO_blk[1] | proc_32_start_FIFO_blk[1] | proc_32_TLF_FIFO_blk[1] | proc_32_input_sync_blk[1] | proc_32_output_sync_blk[1]);
    assign proc_32_data_FIFO_blk[2] = 1'b0;
    assign proc_32_data_PIPO_blk[2] = 1'b0;
    assign proc_32_start_FIFO_blk[2] = 1'b0;
    assign proc_32_TLF_FIFO_blk[2] = 1'b0;
    assign proc_32_input_sync_blk[2] = 1'b0;
    assign proc_32_output_sync_blk[2] = 1'b0 | (ap_done_reg_3 & grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_6_U0.ap_done & ~grp_top_pipeline_fu_456.top_stat_awb_i_U0.ap_done);
    assign proc_dep_vld_vec_32[2] = dl_detect_out ? proc_dep_vld_vec_32_reg[2] : (proc_32_data_FIFO_blk[2] | proc_32_data_PIPO_blk[2] | proc_32_start_FIFO_blk[2] | proc_32_TLF_FIFO_blk[2] | proc_32_input_sync_blk[2] | proc_32_output_sync_blk[2]);
    assign proc_32_data_FIFO_blk[3] = 1'b0;
    assign proc_32_data_PIPO_blk[3] = 1'b0;
    assign proc_32_start_FIFO_blk[3] = 1'b0;
    assign proc_32_TLF_FIFO_blk[3] = 1'b0;
    assign proc_32_input_sync_blk[3] = 1'b0;
    assign proc_32_output_sync_blk[3] = 1'b0 | (ap_done_reg_3 & grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_6_U0.ap_done & ~grp_top_pipeline_fu_456.top_strm_to_axis_video_8_1_4096_4096_U0.ap_done);
    assign proc_dep_vld_vec_32[3] = dl_detect_out ? proc_dep_vld_vec_32_reg[3] : (proc_32_data_FIFO_blk[3] | proc_32_data_PIPO_blk[3] | proc_32_start_FIFO_blk[3] | proc_32_TLF_FIFO_blk[3] | proc_32_input_sync_blk[3] | proc_32_output_sync_blk[3]);
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            proc_dep_vld_vec_32_reg <= 'b0;
        end
        else begin
            proc_dep_vld_vec_32_reg <= proc_dep_vld_vec_32;
        end
    end
    assign in_chan_dep_vld_vec_32[0] = dep_chan_vld_7_32;
    assign in_chan_dep_data_vec_32[32 : 0] = dep_chan_data_7_32;
    assign token_in_vec_32[0] = token_7_32;
    assign in_chan_dep_vld_vec_32[1] = dep_chan_vld_10_32;
    assign in_chan_dep_data_vec_32[65 : 33] = dep_chan_data_10_32;
    assign token_in_vec_32[1] = token_10_32;
    assign in_chan_dep_vld_vec_32[2] = dep_chan_vld_30_32;
    assign in_chan_dep_data_vec_32[98 : 66] = dep_chan_data_30_32;
    assign token_in_vec_32[2] = token_30_32;
    assign in_chan_dep_vld_vec_32[3] = dep_chan_vld_31_32;
    assign in_chan_dep_data_vec_32[131 : 99] = dep_chan_data_31_32;
    assign token_in_vec_32[3] = token_31_32;
    assign dep_chan_vld_32_30 = out_chan_dep_vld_vec_32[0];
    assign dep_chan_data_32_30 = out_chan_dep_data_32;
    assign token_32_30 = token_out_vec_32[0];
    assign dep_chan_vld_32_7 = out_chan_dep_vld_vec_32[1];
    assign dep_chan_data_32_7 = out_chan_dep_data_32;
    assign token_32_7 = token_out_vec_32[1];
    assign dep_chan_vld_32_10 = out_chan_dep_vld_vec_32[2];
    assign dep_chan_data_32_10 = out_chan_dep_data_32;
    assign token_32_10 = token_out_vec_32[2];
    assign dep_chan_vld_32_31 = out_chan_dep_vld_vec_32[3];
    assign dep_chan_data_32_31 = out_chan_dep_data_32;
    assign token_32_31 = token_out_vec_32[3];


`include "cisp_lite_hls_deadlock_report_unit.vh"
