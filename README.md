# CISP-Lite FPGA

基于 **AMD/Xilinx Kria KV260** 的 CISP-Lite ISP 演示硬件工程。

配套 Linux 软件栈：[cisp_lite_linux](https://github.com/bxinquan1/cisp_lite_linux)

## 简介

本仓库提供 KV260 上的 FPGA/PL 工程，包含：

- 自定义 IP：`cisp_lite`（轻量级 ISP）、`mipi_rx_to_video`、`video_to_axis`
- Vivado Block Design：双路 MIPI 采集 + DDR 帧缓存 + CISP-Lite + 双路 Frame Buffer 输出，另有一路时域降噪参考帧读写
- Vitis 工程：PS standalone 演示（采集、3A、显示）

当前 KV260 上的实时通路是 **4K@30FPS** 采集、缩放到 **1080p** 显示。AR1335 另外备有 **2048×1536@30** 和 **1920×1080@60**。

## 硬件拓扑（概要）

采集侧是双路 MIPI（IAS1 / RPi CSI），各自写入 DDR，同一时刻只用一路 Sensor。HDR 时由该路 Sensor 交替输出 Long / Short 帧，CamIF Writer ping-pong 写入两块 RAW buffer。SDR 时只启动 `cisp_rd`，短帧通路不跑。

时域降噪默认打开：CSC 之后从 DDR 读上一帧 YUV，TDN 后再写回，供下一帧使用。

```text
AR1335 ──► MIPI-RX (IAS1) ──► FrameBuf Writer ──┐
                                                │
IMX219 ──► MIPI-RX (RPi)  ──► FrameBuf Writer ──┤
OV5647                                          ▼
                                               DDR
                                    ├─ raw_buf      Long / SDR RAW
                                    ├─ raw_s_buf    Short RAW（HDR）
                                    └─ tdn_buf      上一帧 YUV

DDR ──► FrameBuf Reader (cisp_rd)    ──► s_axis_video     ─┐
DDR ──► FrameBuf Reader (cisp_rd_s)  ──► s_axis_video_s   ─┼──► CISP-Lite
DDR ──► FrameBuf Reader (tdn_rd)     ──► s_axis_tdn_ref   ─┘
                                                          │
                             ┌────────────────────────────┤
                             ├─ m_axis_video    ─► FrameBuf Writer (CHN0, 显示 1080p)
                             ├─ m_axis_video_1  ─► FrameBuf Writer (CHN1, 全分辨率)
                             └─ m_axis_tdn_ref  ─► FrameBuf Writer (tdn_wr)
```

CISP-Lite 内部前级为双 RAW 通路，HDR 处合并为 16-bit 线性，DRC 压回 8-bit 后再走 YUV 与双路 VIP：

```text
Long :  s_axis_video   → DPC   → BLC   ─┐
                                        ├─ HDR(12→16) → BNR → DGAIN → LSC → Demosaic
Short:  s_axis_video_s → DPC_S → BLC_S ─┘                              │
                                                                       ▼
                              WB → CCM → DRC(16→8) → GAMMA → CSC → TDN → YNR/CNR → EE
                                                                       │
                                          ┌────────────────────────────┴──────────────┐
                                          ▼                                           ▼
                                     VIP CHN0                                    VIP CHN1
                          YUV2RGB → CROP → DSCALE → OSD → 444TO422     （同左，独立配置）
```

统计从主通路旁路取出：AE 在 Long 帧 BLC 之后（12-bit），AWB 在 Demosaic 之后，AF 在 CSC 之后。

`hdr_en=0` 时 HDR 走 bypass（12-bit 直通），DRC 关闭。`hdr_en=1` 时打开 HDR merge 与 DRC，AE 按 Long 帧统计，Short 曝光由 `hdr_ratio`（U8.8）推导。`tdn_en=0` 时 TDN 直通，参考帧通路仍可按复位脚关掉。

Standalone 默认：`hdr_en = 0`，`tdn_en = 1`。Sensor 与分辨率在 `cisp_lite_kv260_vitis/cisp_lite_kv260/src/hw_config.h` 里选，当前是 AR1335 **3840×2160**，显示 **1920×1080**。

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
└── cisp_lite_kv260_vitis/    # Vitis 工程，导入与下载见其 README
```

## 环境要求

| 项目 | 说明 |
|------|------|
| 开发板 | Kria KV260 |
| 工具 | Vivado / Vitis **2022.1** |
| Sensor | AR1335（IAS1，默认）；IMX219、OV5647（RPi CSI，编译期切换） |

## 使用说明

1. 用 Vivado 2022.1 打开 `cisp_lite_kv260_vivado/cisp_lite_kv260.xpr`
2. 确认 `xil_ip_repo` 已加入 IP Repository
3. 打开 Block Design，按需综合 / 实现 / 生成 bitstream，导出含 bitstream 的 XSA
4. 按 [cisp_lite_kv260_vitis/README.md](cisp_lite_kv260_vitis/README.md) 导入 Vitis 工程、Generate Platform，再编译并 Launch Hardware
5. 与 Linux 联调时，bitstream / DTBO 配合 [cisp_lite_linux](https://gitee.com/bxinquan/cisp_lite_linux) 使用

## 相关链接

- Linux 软件栈：https://gitee.com/bxinquan/cisp_lite_linux
- 演示视频：https://www.bilibili.com/video/BV1vjADzsEGn

## License

见 `cisp_lite_kv260_vivado/LICENSE`（MIT）。

Copyright (c) bxinquan
