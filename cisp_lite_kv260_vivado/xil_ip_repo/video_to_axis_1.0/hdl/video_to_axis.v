`timescale 1ns / 1ps

/* Full/True Dual-Port RAM */
module full_dp_ram
#(
    parameter DW = 8,
    parameter AW = 4,
    parameter SZ = 2**AW
)
(
    input           clk_a,
    input           wen_a,
    input           ren_a,
    input  [AW-1:0] addr_a,
    input  [DW-1:0] wdata_a,
    output [DW-1:0] rdata_a,
    input           clk_b,
    input           wen_b,
    input           ren_b,
    input  [AW-1:0] addr_b,
    input  [DW-1:0] wdata_b,
    output [DW-1:0] rdata_b
);
    reg [DW-1:0] mem [SZ-1:0];
    reg [DW-1:0] q_a;
    always @ (posedge clk_a) begin
        if (wen_a) begin
            mem[addr_a] <= wdata_a;
        end
        if (ren_a) begin
            q_a <= mem[addr_a];
        end
    end
    reg [DW-1:0] q_b;
    always @ (posedge clk_b) begin
        if (wen_b) begin
            mem[addr_b] <= wdata_b;
        end
        if (ren_b) begin
            q_b <= mem[addr_b];
        end
    end
    assign rdata_a = q_a;
    assign rdata_b = q_b;
endmodule

/* Independent clock FIFO */
module async_fifo
#(
    parameter DW = 8,
    parameter AW = 4
)
(
    input           wclk,
    input           rclk,
    input           wrstn,
    input           rrstn,
    input           wen,
    input [DW-1:0]  wdata,
    output          wfull,
    input           ren,
    output [DW-1:0] rdata,
    output          rempty
);

    reg [AW:0] waddr;
    reg [AW:0] raddr;

    //sync_w2r
    wire [AW:0] wptr = waddr ^ {1'b0, waddr[AW:1]}; //Gray Code
    reg  [AW:0] w2r_wptr1, w2r_wptr2;
    always @ (posedge rclk or negedge rrstn) begin
        if (!rrstn) begin
            w2r_wptr1 <= 0;
            w2r_wptr2 <= 0;
        end
        else begin
            w2r_wptr1 <= wptr;
            w2r_wptr2 <= w2r_wptr1;
        end
    end

    //sync_r2w
    wire [AW:0] rptr = raddr ^ {1'b0, raddr[AW:1]}; //Gray Code
    reg  [AW:0] r2w_rptr1, r2w_rptr2;
    always @ (posedge wclk or negedge wrstn) begin
        if (!wrstn) begin
            r2w_rptr1 <= 0;
            r2w_rptr2 <= 0;
        end
        else begin
            r2w_rptr1 <= rptr;
            r2w_rptr2 <= r2w_rptr1;
        end
    end

    //status
    assign rempty = (w2r_wptr2 == rptr);
    assign wfull  = (wptr == {~r2w_rptr2[AW:AW-1], r2w_rptr2[AW-2:0]});

    wire wr_flag = !wfull & wen;
    wire rd_flag = !rempty & ren;

    always @ (posedge wclk or negedge wrstn) begin
        if (!wrstn)
            waddr <= 0;
        else if (wr_flag)
            waddr <= waddr + 1'b1;
        else
            waddr <= waddr;
    end

    always @ (posedge rclk or negedge rrstn) begin
        if (!rrstn)
            raddr <= 0;
        else if (rd_flag)
            raddr <= raddr + 1'b1;
        else
            raddr <= raddr;
    end

    full_dp_ram #(
            .DW          (DW),
            .AW          (AW)
        ) ram (
            .clk_a       (wclk),
            .wen_a       (wr_flag),
            .ren_a       (1'b0),
            .addr_a      (waddr[AW-1:0]),
            .wdata_a     (wdata),
            .rdata_a     (),
            .clk_b       (rclk),
            .wen_b       (1'b0),
            .ren_b       (rd_flag),
            .addr_b      (raddr[AW-1:0]),
            .wdata_b     (0),
            .rdata_b     (rdata)
        );

endmodule

module video_to_axis
#(
	parameter DATA_BITS = 8,
	parameter ADDR_BITS = 10
)
(
	input                  vid_clk,
	input                  vid_rstn,
	input                  vid_ce,
	input                  vid_vsync,
	input                  vid_active_video,
	input  [DATA_BITS-1:0] vid_data,
	
	input                  aclk,
	input                  aresetn,
	output [DATA_BITS-1:0] m_axis_tdata,
	output                 m_axis_tvalid,
	input                  m_axis_tready,
	output                 m_axis_tlast,
	output                 m_axis_tuser,

	output                 overflow
);

	reg [DATA_BITS-1:0] prev_data;
	reg prev_vsync, prev_active_video;
	always @ (posedge vid_clk or negedge vid_rstn) begin
		if (!vid_rstn) begin
			prev_data         <= 0;
			prev_vsync        <= 0;
			prev_active_video <= 0;
		end
		else if (!vid_ce) begin
			prev_data         <= prev_data;
			prev_vsync        <= prev_vsync;
			prev_active_video <= prev_active_video;
		end
		else begin
			prev_data         <= vid_data;
			prev_vsync        <= vid_vsync;
			prev_active_video <= vid_active_video;
		end
	end
	
	wire last = ~vid_active_video & prev_active_video;

	reg frmsync;
	always @ (posedge vid_clk or negedge vid_rstn) begin
		if (!vid_rstn)
			frmsync <= 0;
		else if (!vid_ce)
			frmsync <= frmsync;
		else if (vid_vsync ^ prev_vsync)
			frmsync <= 1;
		else if (prev_active_video)
			frmsync <= 0;
		else
			frmsync <= frmsync;
	end

	reg  tvalid;
	wire rempty;
	wire rd_flag = ~tvalid | m_axis_tready;

	always @ (posedge aclk or negedge aresetn) begin
		if (!aresetn)
			tvalid <= 0;
		else
			tvalid <= rd_flag ? ~rempty : tvalid;
	end
	
	assign m_axis_tvalid = tvalid;

	async_fifo
		#(
			.DW         (DATA_BITS+2),
			.AW         (ADDR_BITS)
		)
		fifo
		(
			.wclk       (vid_clk),
			.rclk       (aclk),
			.wrstn      (vid_rstn),
			.rrstn      (aresetn),
			.wen        (prev_active_video & vid_ce),
			.wdata      ({frmsync, last, prev_data}),
			.wfull      (overflow),
			.ren        (rd_flag),
			.rdata      ({m_axis_tuser, m_axis_tlast, m_axis_tdata}),
			.rempty     (rempty)
		);
endmodule
