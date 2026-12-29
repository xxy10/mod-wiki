# MMTR / MDF 修改过程总结（三渲二 ToonCharacter 材质）

日期：2026-12-28
工具：MMTR-Workbench 0.4.5（MCP stdio）+ DXC 2026_11_26 + 自写 DXIL 编辑/组装脚本

> **后续更新**：本文记录的是 v1。v2 补丁了 GBufferVisibility PS（第 3.3 节"未修改"已过时），v3 又补丁了 `shader_type=17` 真正执行的 40 个经典 Forward PS；渲染路径分析与最终验证状态见 `04_渲染路径与验证结论.md`，改动明细见 `CHANGELOG.md`。

---

## 1. 输入与输出

| | 路径 |
|---|---|
| 源 MMTR | `F:\liangyh\黑丝材质-26-12-04\STM\MaterialShader\Variation\MKCustomStocking.mmtr.240906211` |
| 源 MDF | `F:\liangyh\黑丝材质-26-12-04\STM\Art\Model\Character\ch03\060\000\2\ch03_060_0002.mdf2.45` |
| 输出 MMTR | `F:\liangyh\ToonCharacter\STM\MaterialShader\Variation\ToonCharacter.mmtr.240906211` |
| 输出 MDF | `F:\liangyh\ToonCharacter\STM\Art\Model\Character\ch03\060\000\2\ch03_060_0002.mdf2.45` |
| 导出报告 | `F:\liangyh\ToonCharacter\report.json` |

输出文件 SHA256：

| 文件 | 大小 | SHA256 |
|---|---|---|
| `ToonCharacter.mmtr.240906211` | 26,366,380 | `ca867396c4cb18f2cb3af586981a4e4d0095787f026e1cff0948c0bfc0e664a7` |
| `ch03_060_0002.mdf2.45` | 15,884 | `fed723aa63f74c6b4368a560600f02e3fbd0e2f6c9d2d6cf9e0841b8bcc7c1e1` |

> 说明：report.json 里记录的 MDF sha256（`0aabd5…`）是导出时（材质改名之前）的值；上表是最终文件哈希。

---

## 2. 命名变更（全部为 ASCII 英文字符）

| 项 | 修改前 | 修改后 | 方式 |
|---|---|---|---|
| MMTR master 路径 | `MaterialShader/Variation/MKCustomStocking.mmtr` | `MaterialShader/Variation/ToonCharacter.mmtr` | `workbench_set_master` |
| MMTR 文件名 | `MKCustomStocking.mmtr.240906211` | `ToonCharacter.mmtr.240906211` | `workbench_export` 导出到新文件名 |
| MDF 材质名 | `Stocking` | `ToonChar` | 导出后二进制原地替换（8 字符同长） |
| MDF 材质名 hash | `0xba308732` | `0x16b2f9af` | `murmur3_x86_32(name.encode('utf-16-le'), 0xffffffff)` |

注意事项：

- `Stocking` 正好 8 个 ASCII 字符、UTF-16LE+空终止符共 18 字节，与 `Stocking` 后紧跟的 master 字符串相邻；因此新名只能用 **≤ 8 字符且等长/更短** 的 ASCII 名（`ToonChar` 8 字符，刚好原位写入，不移动后续数据）。
- 改名只改 MDF 头部 name 指针指向的字符串（文件偏移 5680）和 `name_hash`（头偏移 +8），其余数据不变。
- MDF 文件名（`ch03_060_0002.mdf2.45`）和游戏内相对路径没有改，仍绑定该防具 mesh 路径。
- `name_hash` 是引擎用来和 mesh 材质槽匹配的候选值之一：如果目标 mesh 按材质名/哈希绑定，需要在 mesh 侧把材质名一起改成 `ToonChar`；若仅按顺序绑定则不受影响。

---

## 3. 修改清单

### 3.1 Shader 修改：5 个前向渲染 PS 插入三渲二亮度分阶

前向渲染通道 `FowardVisibility`（注意引擎里就是拼作 "Foward"）在 5 个渲染组里各有一个前向 PS，入口函数均为 `PS_VisibleForward`（Shader Model 6.2）：

| Shader index | Pass | 原始大小 | 修改后大小 | 新文件 SHA256 |
|---|---|---|---|---|
| 2 | FowardVisibility (group 0) | 86,204 | 86,432 | `ad8b6446b4cadb1886846586cf49554522992f7f2afbc48a741cdb07d929f349` |
| 204 | FowardVisibility (group 1) | 86,964 | 87,192 | `1bbf220d8c601043679a15132494e15e558d28ff28f6479d39c344f44dfb6f19` |
| 410 | FowardVisibility (group 2) | 87,152 | 87,380 | `5abd581b0601634bd5f985486a6df47bfc7d66a0f164b128853870a3f5a5911a` |
| 610 | FowardVisibility (group 3) | 87,516 | 87,744 | `d6274fe7b81edbe28692ff0af259df5d1f9cc7ea1fed3b7d40393d2b67ca1017` |
| 710 | FowardVisibility (group 4) | 88,152 | 88,376 | `f85d118711baec17d394d3df9d9397b51f57e0522844ead8ac76d22277c77891` |

接口校验结果（每个 shader 都相同）：

- `interface_chunk_differences: []`
- `reflection_differences: []`
- `expert_override: false`（不需要专家模式）
- `dxc_disassembly_ok: true`
- 隔离 DXC 重编译 + `dxv.exe` 校验：`Validation succeeded.`

**插入位置**：函数最后一条分支里、最终 `storeOutput.f32` 之前（原 IR 的第 10167 行附近）。

**插入逻辑（伪代码）**：

```hlsl
// 输入：最终线性 HDR 颜色 rgb（即原 storeOutput 的 3 个寄存器值）
float L      = dot(rgb, float3(0.2126, 0.7152, 0.0722));   // 亮度
float Lc     = max(L, 1e-4);                              // 防除零
float Lg     = sqrt(L);                                   // 近似 gamma 感知
float band_g = Lg - frac(Lg * LEVELS) / LEVELS;           // floor(Lg*N)/N
float band   = band_g * band_g;                           // 回到线性
float ratio  = band / Lc;
rgb_out      = rgb * ratio;                               // 保持色相，仅量化亮度
// alpha 通道不变（原样输出）
```

对应 DXIL 指令（`dx.op` 操作码）：

| 操作 | 指令 | opcode |
|---|---|---|
| 亮度点积 | `@dx.op.dot3.f32(i32 55, …)` | 55 |
| `max(L, eps)` | `@dx.op.binary.f32(i32 35, …)` | 35 = FMax |
| `sqrt` | `@dx.op.unary.f32(i32 24, …)` | 24 = Sqrt |
| `frac` | `@dx.op.unary.f32(i32 22, …)` | 22 = Frc |
| 减乘除 | `fsub` / `fmul` / `fdiv`（fast） | — |

**可调参数**：`LEVELS`（当前 `5.0`，写在 `toon_patch.py` 顶部）。数值越小越硬派（3 = 强卡通），越大越细腻（6~8）。重跑 `toon_patch.py` 即可重新生成并导出。

### 3.2 MDF 参数修改（调平光照 / 配合三渲二）

| 属性 | 修改前 | 修改后 | 状态 |
|---|---|---|---|
| `UseLightingLimit` | 0.0 | **1.0** | 已改（开启光照上下限） |
| `LightMinLimit` | 0.05 | **0.55** | 已改（提高阴影下限 = 压平明暗差） |
| `LightMaxLimit` | 1.0 | 1.0 | 原值已是目标值，未写 |
| `RoughnessParam` | 0.8 | **0.9** | 已改（压掉高光） |
| `SSSParam` | 0.0 | 0.0 | 原值已是目标值，未写 |
| `material.master` | `MaterialShader/Variation/MKCustomStocking.mmtr` | **`MaterialShader/Variation/ToonCharacter.mmtr`** | 已改（`workbench_set_master`） |
| `material.name` | `Stocking` | **`ToonChar`** | 导出后二进制改名（附 hash） |

其余 189 个 MDF 属性、24 个贴图槽、flags 全部保持原值。

### 3.3 未修改项

- 5 个 `GBufferVisibility` PS（shader 1/203/409/609/709）没有改：它们输出的是 GBuffer 数据（不是最终颜色），不能做颜色量化。
- 其余 810 个 shader（阴影、深度、骨骼预处理 CS、实例化变体等）保持原字节。
- MDF 的 24 个贴图路径保持原值（等贴图转换完成后再按 `02_贴图到MDF映射指南.md` 写入）。

---

## 4. 修改过程（工具链与步骤）

### 4.1 为什么不能直接重建 HLSL

- `workbench_read_shader` 对 5 个前向 PS 重建 HLSL 时全部报错：`尚不支持此入口属性或阶段行为标志。`
- 原因在 `mmtr_editor/reconstruct.py`：入口属性白名单 `allowed = 16|32|256|(1<<19)|8388608|(1<<24)|(1<<30)`（PS 另加 8），而前向 PS 的入口 flags = `0x180138`，含不在白名单里的 **bit 20（`0x100000` = 64-bit integer 操作）**（PS DXIL 头也注明需要 `64-Bit integer`、`Wave level operations`、`Minimum-precision data types`）。
- 全量扫描 815 个 shader：492 个可重建（383 VS + 109 PS），278 个 PS 失败，45 个 CS/MS 跳过。5 个前向 PS 都在失败集合里。

### 4.2 绕行方案：直接编辑 DXIL 反汇编（LLVM IR 文本）再组装

1. **导出**：MCP 调 `workbench_export_shader`（format=`dxil` 导出 LLVM IR 文本 `.ll`，format=`dxbc` 导出原始 DXBC）。前向 PS 的 IR 约 572–605 KB / 1 万多行。
2. **改 IR**：`toon_patch.py` 找最后一组 `storeOutput.f32(i32 5, 0, 0, i8 0..3, float %x)`，在其前插入 12 行亮度分阶指令并替换 3 个输出寄存器：
   - 浮点常量必须写成 **float32 可精确表示的 LLVM hex 格式**（如 `0x3FCB367A00000000`）；`fmul` 指令里常量前不能带 `float` 类型前缀（`call` 参数里才需要）。
3. **组装 IR→DXBC**：官方 DXC 2026 已不提供 `dxa.exe`，改为 Python ctypes 直接调用 `dxcompiler.dll` 的 **`IDxcAssembler` COM 接口**（`CLSID_DxcAssembler {d728db68-f903-4f80-94cd-dccf76ec7151}` / `IID_IDxcAssembler {091f7a26-1c1f-4948-904b-e6e3a8a771d5}`；`AssembleToContainer` 是 vtable 第 4 项；自己实现最小 `IDxcBlob`，QI 必须正确写入指针、只接受 `IDxcBlob`/`IUnknown`）。
4. **容器移植**：IDxcAssembler 产出的容器里 STAT chunk 与原版不同，直接 `workbench_replace_shader` 会报 `接口或资源反射不同：资源绑定反射, 常量缓冲反射布局, 结构化缓冲反射布局`。做法是**只取组装结果的 DXIL chunk**，替换回原 DXBC 容器的 DXIL chunk（保留原 SFI0/ISG1/OSG1/PSV0/HASH/STAT 与 header checksum），重建偏移。
5. **校验**：`dxv.exe psN_toon.dxbc` → `Validation succeeded.`
6. **替换进 MMTR**：MCP `workbench_replace_shader(index=N, path=…)`（不带 expert 即通过，接口/反射差异为空）。
7. **调 MDF 参数**：MCP `workbench_edit_mdf` 批量 `set_property`（见 3.2）。
8. **改 master**：MCP `workbench_set_master(material_index=0, path="MaterialShader/Variation/ToonCharacter.mmtr")`。
9. **导出**：MCP `workbench_export` → 新 MMTR + 新 MDF + report.json。
10. **材质改名**：导出后脚本原地把 MDF 偏移 5680 的 `Stocking` 改成 `ToonChar`、更新 `name_hash`，再用 MCP 重新打开验证解析通过（`workbench_list materials` 显示 `ToonChar` + `mmtr_linked: true`）。

### 4.3 脚本与中间产物

| 文件 | 用途 |
|---|---|
| `mcp_call.py` | stdio MCP 客户端（`mmtr-core.exe --mcp`）；支持批量调用并把每次结果存到 `mcp_out/` |
| `dxil_asm.py` | `IDxcAssembler` ctypes 封装：`.ll` 文本 → DXBC 容器 |
| `toon_patch.py` | 导出 5 个前向 PS → IR 插入亮度分阶 → 组装 → 移植 chunk → dxv → 替换 → 改 MDF 参数 → 导出（`LEVELS=5.0` 可调） |
| `F:\liangyh\toon_demo_shader\files\ps{2,204,410,610,710}.ll` / `_orig.dxbc` / `_toon.ll` / `_toon.dxbc` | 每个 shader 的原始 IR、原始 DXBC、改后 IR、改后 DXBC |
| `dxc_full\bin\x64\{dxc.exe, dxcompiler.dll, dxil.dll, dxv.exe}` | 官方 DXC v1.10.2611（用于 dxv 校验；dxcompiler.dll 用的是 `F:\liangyh\dxc_2026_11_26\bin\x64\dxcompiler.dll`） |

### 4.4 工具调用要点

- 每个 MCP 连接是独立进程、独立内存文档：一次脚本运行内必须完成 `configure → open → 编辑 → export`。
- DXC 路径用正斜杠或双反斜杠字符串，避免之前 `\u202a` 不可见字符问题。
- `workbench_validate(scope="associated_layout")` 逐 shader 编译极慢（815 shader 超过 300 秒核心上限会超时），导出只做 metadata 接口校验，本次没有依赖它。
- 导出目标目录必须预先存在。

---

## 5. 验证与限制

**已验证**：

- 5 个 shader：`interface_chunk_differences: []`、`reflection_differences: []`、`expert_override: false`；`dxv.exe` 全部 `Validation succeeded.`
- 导出报告：`mmtr.reparse_valid: true`、`mdf.reparse_valid: true`、`changed_shaders` 5 个。
- 用 MCP 重新打开 `ToonCharacter.mmtr.240906211` + 改名后的 MDF：MMTR 815 shader、MDF 1 个材质，`name: ToonChar`、`master: MaterialShader/Variation/ToonCharacter.mmtr`、`mmtr_linked: true`。

**未完成 / 风险**：

- 本机没有安装游戏，**未做游戏内实机验证**（画面效果、报错需你进游戏确认）。
- 这次的三渲二是“最终颜色亮度分阶（posterize）”，不是真正的 N·L ramp；如要更正统的“明暗交界线”需要在 IR 里定位 diffuse/lighting 累加项再量化（尚未做）。
- MDF 材质名 `Stocking → ToonChar` 是导出后二进制补丁，Workbench 的 MDF 编辑器不感知该改动（重新打开能正常解析）；如果游戏内 mesh 材质名哈希绑定 `Stocking`，需要同步改 mesh 或用回原名。
- 结果依赖游戏版本（MMTR 版本 `240906211` / 游戏支持表里 Wilds 对应 `240906211` 或 `250206176`，若游戏更新需重新验证）。

---

## 6. 复现 / 调整方法

1. 改 `toon_patch.py` 顶部 `LEVELS = 5.0` → 重跑 `python toon_patch.py`（会重新导出到 `F:/liangyh/toon_demo_shader`）。
2. 想要“正式版”文件（改名 + set_master + 材质改名）：见本次流程（脚本中 `workbench_set_master` + 导出后 MDF 改名 5680 偏移 + hash 更新）。
3. 更换材质贴图 / 调参用 MCP `workbench_edit_mdf`（`set_property` / `set_texture`），或直接改 `toon_patch.py` 的 `edit_mdf` actions 列表。
