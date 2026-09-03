# CISP-Lite FPGA

基于 **AMD/Xilinx Kria KV260** 的 CISP-Lite ISP 演示硬件工程。

配套 Linux 软件栈：[cisp_lite_linux](https://gitee.com/bxinquan/cisp_lite_linux)

## 简介

本仓库提供 KV260 上的 FPGA/PL 工程，包含：

- 自定义 IP：`cisp_lite`（轻量级 ISP）、`mipi_rx_to_video`、`video_to_axis`
- Vivado Block Design：双路 MIPI 采集 + DDR 帧缓存 + CISP-Lite（Long / Short 双 AXIS 输入）+ 双路 Frame Buffer 输出
- Vitis 工程：PS 侧相关工程文件

设计目标最高 **4K@60FPS**，已在 KV260 上验证 **4K@30FPS**。

## 硬件拓扑（概要）

采集侧仍是双路 MIPI（IAS1 / RPi CSI），各自写入 DDR，同一时刻只用一路 Sensor。HDR 时由该路 Sensor 交替输出 Long / Short 帧，CamIF Writer ping-pong 写入两块 RAW buffer。

HDR 时从 DDR 读出 Short RAW，送入 CISP-Lite 的 `s_axis_video_s`。SDR 时只启动 `cisp_rd`，短帧通路不跑。

```text
AR1335 ──► MIPI-RX (IAS1) ──► FrameBuf Writer ──┐
                                                │
IMX219 ──► MIPI-RX (RPi)  ──► FrameBuf Writer ──┤
                                                ▼
                                               DDR
                                    ├─ raw_buf     Long / SDR RAW
                                    └─ raw_s_buf   Short RAW（HDR）

DDR ──► FrameBuf Reader (cisp_rd)    ──► s_axis_video    ─┐
                                                          ├──► CISP-Lite
DDR ──► FrameBuf Reader (cisp_rd_s)  ──► s_axis_video_s ─┘
                                                          │
                             ┌────────────────────────────┘
                             ├─ m_axis_video   ─► FrameBuf Writer (CHN0, 显示)
                             └─ m_axis_video_1 ─► FrameBuf Writer (CHN1, 全分辨率)
```

CISP-Lite 内部前级为双 RAW 通路，在 HDR 处合并为 16-bit 线性后再走后续模块：

```text
Long :  s_axis_video   → DPC   → BLC   ─┐
                                        ├─ HDR(12→16)
Short:  s_axis_video_s → DPC_S → BLC_S ─┘
        → BNR → DGAIN → LSC → Demosaic → WB → CCM → DRC(16→8) → GAMMA → CSC → VIP
```

`hdr_en=0` 时 HDR 走 bypass（12-bit 直通），DRC 关闭。`hdr_en=1` 时打开 HDR merge 与 DRC，AE 按 Long 帧统计，Short 曝光由 `hdr_ratio`（U8.8）推导。

## 仓库结构

```text
cisp_lite_fpga/
├── cisp_lite_kv260_vivado/   # Vivado 工程
│   ├── cisp_lite_kv260.xpr
│   ├── cisp_lite_kv260.srcs/ # BD、约束等
│   ├── xil_ip_repo/          # 自定义 IP
│   │   ├── cisp_lite_1.0/
│   │   ├── mipi_rx_to_video_1.0/
│   │   └── video_to_axis_1.0/
│   └── LICENSE
└── cisp_lite_kv260_vitis/    # Vitis 工程
```

## 环境要求

| 项目 | 说明 |
|------|------|
| 开发板 | Kria KV260 |
| 工具 | Vivado / Vitis（建议与工程创建版本一致，如 2022.1） |
| Sensor | AR1335（IAS1）、IMX219（RPi CSI，可选） |

## 使用说明

1. 用 Vivado 打开 `cisp_lite_kv260_vivado/cisp_lite_kv260.xpr`
2. 确认 `xil_ip_repo` 已加入 IP Repository
3. 打开 Block Design，按需综合 / 实现 / 生成 bitstream
4. 导出硬件（XSA）后，可用 Vitis 打开 `cisp_lite_kv260_vitis` 工程
5. 与 Linux 软件栈联调时，将 bitstream / DTBO 等产物配合 [cisp_lite_linux](https://gitee.com/bxinquan/cisp_lite_linux) 使用

## 相关链接

- Linux 软件栈：https://gitee.com/bxinquan/cisp_lite_linux
- 演示视频：https://www.bilibili.com/video/BV1vjADzsEGn

## License

见 `cisp_lite_kv260_vivado/LICENSE`（MIT）。

Copyright (c) bxinquan
