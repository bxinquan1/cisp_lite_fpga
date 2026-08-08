# CISP-Lite FPGA

基于 **AMD/Xilinx Kria KV260** 的 CISP-Lite ISP 演示硬件工程。

配套 Linux 软件栈：[cisp_lite_linux](https://gitee.com/bxinquan/cisp_lite_linux)

## 简介

本仓库提供 KV260 上的 FPGA/PL 工程，包含：

- 自定义 IP：`cisp_lite`（轻量级 ISP）、`mipi_rx_to_video`、`video_to_axis`
- Vivado Block Design：双路 MIPI 采集 + CISP-Lite + Frame Buffer 通路
- Vitis 工程：PS 侧相关工程文件

设计目标最高 **4K@60FPS**，已在 KV260 上验证 **4K@30FPS**。

## 硬件拓扑（概要）

```text
AR1335 ──► MIPI-RX (IAS1) ──► FrameBuf Writer ──┐
                                                ├──► DDR
IMX219 ──► MIPI-RX (RPi)  ──► FrameBuf Writer ──┘
                                                   │
                         FrameBuf Reader ◄─────────┤
                              │                    │
                         CISP-Lite                 │
                         ├─ CHN0 ─► FrameBuf Writer ┤
                         └─ CHN1 ─► FrameBuf Writer ┘
```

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
