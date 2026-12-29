# ToonCharacter 修改记录

---

## v3.1 — 2026-12-29：贴图目录去掉 Dimcirui 层

### 修改内容
| 项 | 修改前 | 修改后 |
|---|---|---|
| 贴图目录 | `STM/Art/Dimcirui/Noelle/*.tex.241106027` | `STM/Art/Noelle/*.tex.241106027`（`git mv`，保留历史；`Dimcirui/` 目录已删除） |
| MDF 贴图路径（3 个文件 × 6 处：body/face/hair 各 slot 7 BaseAlphaMap、slot 21 Matcap1_Texture） | `Art/Dimcirui/Noelle/noelle_*.tex` | `Art/Noelle/noelle_*.tex` |
| 文档 02 / CHANGELOG 中的路径 | `Art/Dimcirui/Noelle/` | `Art/Noelle/` |

涉及的 MDF：`STM/Art/Model/Character/ch03/060/000/2/ch03_032_0012.mdf2.45`、`_test_variants/A_type17_author_flags/...`、`_test_variants/B_type0_opaque_gbuffer/...`。`ch03_060_0002.mdf2.45` 不引用这些贴图，未改。

### 方式
- 没用 Workbench 的 `set_texture` + 导出：它会把新字符串追加进字符串表、旧的 `Dimcirui` 字符串残留为孤儿数据（文件 50,006 → 50,394 字节）。
- 改为从 git 原版做 **UTF-16LE 原地等长替换**：写入更短的新路径，剩余字节补 0；文件大小不变（50,006），只有 218 字节变化，文件内不再含 `Dimcirui`。

### 验证
- 三个 MDF 用 Workbench 重开：每个材质 24 个贴图槽，slot 7 / 21 解析为 `Art/Noelle/...`，`STM/Art/Noelle/` 下 5 个 `.tex` 文件都存在；`shader_type` / flags 等其它设置不变。

### 文件哈希（更新后）
| 文件 | 大小 | SHA256 |
|---|---|---|
| `STM/Art/Model/Character/ch03/060/000/2/ch03_032_0012.mdf2.45` | 50,006 | `587d53cbaa48d982d14483b752a5cdbc41c42675925a5fb10d679eacd7012573` |
| `_test_variants/A_type17_author_flags/.../ch03_032_0012.mdf2.45` | 50,006 | `39aebd812d58d2ad87b451ccb18739dfdfe77e2c4511b5f1dfb9ce413eed1202` |
| `_test_variants/B_type0_opaque_gbuffer/.../ch03_032_0012.mdf2.45` | 50,006 | `d06bfa62dfda7ab7a598ac2d3d0e68975c771febf274693789d241d04bdf8a83` |

---

## v3 — 2026-12-29：补丁经典 Forward PS（shader_type=17 真正走的路径）

### 问题
复查"现在是否能正常显示"时发现 v2 的修复对实际测试的材质不起作用：
- 实测用的 `ch03_032_0012.mdf2.45`（body/face/hair）仍是 `shader_type=17`，v2 的 `shader_type=0` 只改在 `ch03_060_0002.mdf2.45` 上。
- 逐 PS 分析（全部 387 个 PS 反汇编 + `material_usage.shader_input_reads`）发现：`shader_type=17` 走的是**经典 Forward 路径**（`ForwardStatic/Skinning`、`DirectForward*`、`A*`、`TS*`、`ATS*`、`OutdoorForward*`，入口 `PS_Forward`），而不是 v1/v2 打补丁的 `GBufferVisibility` / `FowardVisibility`。
- 原作者的 matcap / 菲涅尔 / `UseLightingLimit` / `LightMinLimit` 逻辑也只在这 40 个经典 Forward PS 里（参数偏移 936–1312、贴图索引 1396/1400/1404 只有它们读）；Visibility PS 读参数只到偏移 928。
- 对 v2 根因描述的修正：透明不是"FowardVisibility alpha blend"，`PS_Forward` 的 SV_Target0.a 恒为 1.0；尾部 `opacity = AlphaAdjust(×Fresnel) × saturate(BaseAlphaMap.a)` 直接缩放主颜色项，Clip 变体在 opacity 为 0 时 discard → **ALBD alpha 通道是关键**。

### 修改内容
| 项 | 修改 |
|---|---|
| MMTR shader 71–78 / 272–279 / 478–485 / 641–648 / 741–748（40 个 `PS_Forward`） | 最终 SV_Target0 的 RGB 前插入 5 阶亮度分阶（与 v1 相同算法，`LEVELS=5`），alpha 与 SV_Target1 不动 |
| MMTR 10 个 Visibility PS | 保留 v2 补丁不动 |
| MDF | **不改**；另建 `_test_variants/A_type17_author_flags`（`shader_type=17` + flags `0x09000099`）和 `_test_variants/B_type0_opaque_gbuffer`（`shader_type=0` + flags `0x88000099`）供实机 A/B |
| 文档 | 新增 `04_渲染路径与验证结论.md` |

### 验证
- 40 个新补丁 shader 全部 `dxv: Validation succeeded`；v3 MMTR 中 50 个补丁 shader（10 + 40）逐字节确认存在。
- 两个测试 MDF 导出后重开，`shader_type` / flags 与预期一致。
- **未做游戏内验证**；`associated_layout` 校验超过核心 300 秒上限未能完成；ALBD `.tex`（新版逐 mip 压缩格式）alpha 值离线无法读取。

### 文件哈希
| 文件 | 大小 | SHA256 |
|---|---|---|
| `ToonCharacter.mmtr.240906211`（v3） | 26,376,676 | `f1df9bfc405c15612ad505bad3bb98466ad92e201ee107ca0386f3d8ee467119` |
| `_test_variants/A_type17_author_flags/.../ch03_032_0012.mdf2.45` | 50,006 | `ffcb39636395ed46cfe9a56b74b742e60aa42ab4951bf7e801e321cca8af58de` |
| `_test_variants/B_type0_opaque_gbuffer/.../ch03_032_0012.mdf2.45` | 50,006 | `6152c9c2d9e734613e63fa69d41c7ad896b1477a8621b3faa62aa3b767d62f6c` |

---

## v2 — 2026-12-29：修复透明 + 补丁 GBuffer PS

### 问题
- 在游戏中使用 ToonCharacter 材质时人物变成透明。

### 根因
MDF 材质 flags `0x09000099`（bit24 = Forward 透明路径、无 bit31）导致整个角色走 `FowardVisibility` 前向 alpha blend 渲染：
- MKCustomStocking 原本设计为"贴在皮肤上的半透明黑丝叠加"。
- `BaseAlphaMap` 仍指向原作者贴图 `MK_MODS/Airi/Public/Black_albd.tex`（黑色，alpha 很低）。
- 没有 bit31 → 不进 GBuffer 不透明路径，深度/遮挡异常。

| 对比 | flags | bit31 | bit24 | 渲染路径 |
|---|---|---|---|---|
| MKStocking（修复前） | `0x09000099` | ✗ | ✓ | Forward 透明（前向 alpha blend） |
| 正常防具 body | `0x88000099` | ✓ | ✗ | GBuffer 不透明（延迟渲染） |

### 修改内容

| 文件/项 | 修改前 | 修改后 |
|---|---|---|
| MDF `flags_a` | `0x09000099` | **`0x88000099`**（bit31 GBuffer 不透明，去 bit24） |
| MDF `shader_type` | `17` | **`0`**（与正常防具一致） |
| MMTR shader 1/203/409/609/709（GBufferVisibility PS） | 原始 | **MRT0 亮度分阶补丁**（只改 MRT0 albedo RGB，MRT1–4 法线/材质参数不动） |
| MMTR shader 2/204/410/610/710（FowardVisibility PS） | 原始 | 亮度分阶补丁（保留，半透明排序时仍会走前向） |
| MDF 调参 | — | `UseLightingLimit=1, LightMinLimit=0.55, LightMaxLimit=1.0, RoughnessParam=0.9, SSSParam=0` |
| MMTR master | `MaterialShader/Variation/ToonCharacter.mmtr` | 不变 |
| MDF 材质名 | `Stocking` → `ToonChar`（v1 已改，保留） | — |

### GBuffer PS 补丁说明
GBufferVisibility PS 输出 5 个 MRT（G-buffer 数据），只对 **MRT0**（albedo 目标）的 RGB 做亮度分阶（dot3 亮度 → sqrt 近似 gamma → 5 阶 posterize → 乘回 RGB）。MRT1–4（法线/粗糙度/金属度/自发光）不动，否则会破坏延迟光照。

### 验证
- 10 个 shader 全部 `dxv: Validation succeeded`，`interface_chunk_differences: []`，`reflection_differences: []`。
- 最终 MMTR 逐字节搜索确认 10 个补丁 shader 都在。
- 重开验证：`name=ToonChar, shader_type=0, flags=0x88000099, master=MaterialShader/Variation/ToonCharacter.mmtr`。
- **未做游戏内验证（需要实机测试）。**

### 文件哈希
| 文件 | 大小 | SHA256 |
|---|---|---|
| `ToonCharacter.mmtr.240906211` | 26,367,536 | `77290575cb17021e5a1fe3fd37ebb2047e5aa53457b01073c11c3d988598ff55` |
| `ch03_060_0002.mdf2.45` | 15,884 | `bf69f7e99adc23d1a77911f7e407a18dbce13535bda0025ec6a106072f722502` |

### 注意事项
- GBuffer 延迟渲染路径下，亮度分阶打在 albedo（MRT0）上，最终颜色由引擎延迟光照 pass 合成。如果分阶效果在延迟光照后变弱/不可见，可能需要把补丁移到延迟光照合成 pass 或只用 `UseLightingLimit` 调平方案。
- 如果 GBuffer 路径下自定义 matcap/fresnel 不生效（这些逻辑可能只在前向 PS 中），需要另行处理。

---

## v1 — 2026-12-28：初版三渲二材质

### 修改内容
1. MMTR 改名：`MKCustomStocking.mmtr` → `ToonCharacter.mmtr`，master 路径同步改。
2. MDF 材质名：`Stocking` → `ToonChar`（name_hash murmur3 更新）。
3. 5 个前向 PS（2/204/410/610/710）亮度分阶补丁。
4. MDF 参数：`UseLightingLimit=1, LightMinLimit=0.55, RoughnessParam=0.9`。
5. 文档两份（`docs/01_MMTR_MDF_修改过程总结.md`、`docs/02_贴图到MDF映射指南.md`）。

### 技术路线
- 因前向 PS 使用 64-bit integer（入口 flags bit20 = `0x100000`）不在工具重建白名单内，无法自动重建 HLSL。
- 绕行：导出 DXIL 反汇编（LLVM IR 文本）→ Python 编辑 IR → `IDxcAssembler`（ctypes 调 `dxcompiler.dll` COM API）组装回 DXBC → DXIL chunk 移植回原 DXBC 容器（保持 STAT/反射一致）→ `workbench_replace_shader` 替换。

### 已知问题（v1）
- 材质 flags `0x09000099` 走前向透明路径 → 人物在游戏中透明（v2 修复）。

---

## 目录结构说明

```
ToonCharacter/
├── STM/MaterialShader/Variation/ToonCharacter.mmtr.240906211  ← MMTR（已补丁）
├── STM/Art/Model/Character/ch03/060/000/2/ch03_060_0002.mdf2.45  ← MDF（已改 flags/参数/名）
├── STM/Art/Noelle/*.tex  ← 诺艾尔贴图（ALBD/MCAP）
├── STM/Art/Model/Character/ch03/060/000/2/ch03_032_0012.mdf2.45  ← 测试用 MDF
├── report.json  ← Workbench 导出报告
├── files/  ← 中间产物（每个 shader 的 .ll / _orig.dxbc / _toon.dxbc）
└── docs/
    ├── 01_MMTR_MDF_修改过程总结.md
    └── 02_贴图到MDF映射指南.md
```
