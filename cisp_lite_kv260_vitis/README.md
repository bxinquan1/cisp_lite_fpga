# CISP-Lite KV260 Vitis 工程

Vitis Classic **2022.1** 工程（Eclipse 工作区）。仓库只跟踪源码与工程描述，不跟踪 `.metadata` 和编译产物。clone 后不能当“已有工作区”直接打开，需要先 Import，再 Generate Platform。

工具版本请与工程一致（2022.1）。

## 目录

```text
cisp_lite_kv260_vitis/
├── cisp_lite_kv260/              # 应用（PS standalone）
│   └── src/
├── cisp_lite_kv260_system/       # System 工程
├── cisp_lite_kv260_wrapper/      # Platform
│   ├── platform.spr
│   ├── platform.tcl
│   ├── resources/                # QEMU 参数，Generate 时需要
│   ├── zynqmp_fsbl/              # FSBL 应用源（不含 BSP）
│   └── zynqmp_pmufw/             # PMUFW 应用源（不含 BSP）
├── cisp_lite_kv260_wrapper.xsa   # 硬件交接（含 bitstream）
├── .gitignore
├── readme.md                     # 本文件
└── update.md                     # 本次 Git 清理说明
```

三个 Eclipse 工程：`cisp_lite_kv260_wrapper`（Platform）、`cisp_lite_kv260`（应用）、`cisp_lite_kv260_system`。

## 导入

Vitis 2022.1 **没有** `File → Import → General → Existing Projects into Workspace`。

1. 启动 Vitis 2022.1，工作区选本目录 `cisp_lite_kv260_vitis`（会新建空的 `.metadata/`，已被忽略）。
2. **File → Import**（文件 → 导入）。
3. 选择 **Eclipse workspace or zip file**（Eclipse 工作空间或 zip 文件），Next。
4. **Select root directory** 指向：

   `...\cisp_lite_fpga\cisp_lite_kv260_vitis`
5. 勾选：
   - `cisp_lite_kv260_wrapper`
   - `cisp_lite_kv260`
   - `cisp_lite_kv260_system`
6. **不要勾选** *Copy projects into workspace*。
7. Finish。Explorer 中应出现上述三个工程。

也可在 **Xilinx → XSCT Console** 中执行（路径按本机修改）：

```tcl
setws {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis}
importprojects {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis}
```

## Generate Platform

应用依赖 `cisp_lite_kv260_wrapper/export/.../cisp_lite_kv260_wrapper.xpfm`，clone 后该目录不存在，必须先生成 Platform。

1. 右键 **`cisp_lite_kv260_wrapper`** → **Update Hardware Specification**。
2. 选择本目录下的：

   `cisp_lite_kv260_wrapper.xsa`
3. 右键 **`cisp_lite_kv260_wrapper`** → **Build Project**（或 **Generate Platform**）。

成功标志：Console 无 error，并生成：

- `cisp_lite_kv260_wrapper/export/cisp_lite_kv260_wrapper/cisp_lite_kv260_wrapper.xpfm`
- `zynqmp_fsbl/zynqmp_fsbl_bsp/`、`zynqmp_pmufw/zynqmp_pmufw_bsp/`、`psu_cortexa53_0/`（BSP，已忽略）

XSCT：

```tcl
platform active cisp_lite_kv260_wrapper
platform config -updatehw {D:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper.xsa}
platform generate
```

不要执行现成的 `platform.tcl`（其中含本机历史路径和重复操作）。

## 编译应用

1. Platform 生成成功后，右键 **`cisp_lite_kv260`** → **Build Project**。
2. 产物：`cisp_lite_kv260/Debug/cisp_lite_kv260.elf`。

也可编 System 工程 `cisp_lite_kv260_system`（会带上应用）。

## 下载运行（Launch Hardware）

板卡上电、JTAG（KV260 上为 USB 线 `X-MLCC-01`）连好后：

1. 确认应用已编译出 `Debug/cisp_lite_kv260.elf`。
2. 右键 **`cisp_lite_kv260` → Run As → Launch Hardware (Single Application Debug)**。
3. Debug Configuration 中确认：
   - Target 为板卡 JTAG，不要用本机 **Local**
   - **Reset entire system** 勾选
   - **Program FPGA** 勾选，bitstream 为 `_ide/bitstream/cisp_lite_kv260_wrapper.bit`（Generate Platform 后会自动拷贝）
   - **Run psu_init** / PS initialization 勾选，脚本为 `_ide/psinit/psu_init.tcl`
   - **不要**在未初始化 PS 的情况下直接 Download ELF

ZynqMP 在 `rst -system` 之后必须先跑 **psu_init**（或先跑 FSBL）初始化 DDR，再 `dow` 应用。否则会出现：

```text
Memory write error at 0x0. Cortex-A53 #0: EDITR not ready
```

`Debugger_cisp_lite_kv260-Default.launch` 和 `psu_init.tcl` 已纳入仓库；bitstream 仍忽略，Generate Platform 后会重新生成。

硬件更新后：在 Vivado 重新 Export Hardware（含 bitstream），覆盖本目录的 `cisp_lite_kv260_wrapper.xsa`，再 Update Hardware Specification 并 Generate Platform，然后重新编译应用。

## 常见问题

| 现象 | 处理 |
|------|------|
| Explorer 为空 | 未 Import；按上面步骤导入，不要指望自动扫描 |
| `qemu_args.txt do not exist` | `resources/` 必须在仓库中；不要删除 |
| `cannot open linker script file lscript.ld` | FSBL/PMUFW 应用源（含 `lscript.ld`）必须在仓库中；只忽略 `*_bsp/` |
| 找不到 `.xpfm` | 尚未 Generate Platform，或 Generate 失败 |
| 右键没有 Generate Platform | 要点 Platform 工程 `cisp_lite_kv260_wrapper`，不要点应用 |
| 换盘符 / 换路径后 Platform 红叉 | `.prj` 里曾写绝对路径；对 wrapper 再做一次 Update Hardware 指向当前 XSA |
| `EDITR not ready` / Launch Hardware 失败 | 须先 psu_init（或 FSBL）再下载 ELF；见上文「下载运行」 |
| 工作区被占用 | 同时只能有一个 Vitis/XSCT 打开该目录 |

Generate / Build 产生的文件由 `.gitignore` 忽略，无需提交。
