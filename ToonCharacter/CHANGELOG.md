# ToonCharacter 修改记录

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
├── STM/Art/Dimcirui/Noelle/*.tex  ← 诺艾尔贴图（ALBD/MCAP）
├── STM/Art/Model/Character/ch03/060/000/2/ch03_032_0012.mdf2.45  ← 测试用 MDF
├── report.json  ← Workbench 导出报告
├── files/  ← 中间产物（每个 shader 的 .ll / _orig.dxbc / _toon.dxbc）
└── docs/
    ├── 01_MMTR_MDF_修改过程总结.md
    └── 02_贴图到MDF映射指南.md
```
