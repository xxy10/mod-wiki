# 贴图到 MDF 映射指南（诺艾尔 MMD 模型 → ToonCharacter 材质）

模型：`F:\liangyh\诺艾尔_by_happiness_a04af983acd8adafced7a7e606c84117`
适用材质：`ToonCharacter.mmtr`（由 `MKCustomStocking.mmtr` 改名而来），对应 MDF 材质 `ToonChar`（原名 `Stocking`）。
MDF 贴图槽总数：24 个；属性总数：194 个。

---

## 1. 源模型贴图清单（PMX 解析 + 文件检查）

PMX 共 23 个材质、12 张纹理引用（不含作者另附的 `noelle/`、`sp.png`、`mc3.png`）。

| 文件 | 尺寸 / 模式 | 内容 | PMX 中使用情况 |
|---|---|---|---|
| `Texture/脸.jpg` | 2048² RGB | 脸部 Albedo（含眼、眉、嘴） | 面、面1、眼白、眉、口齿、睫、二重 |
| `Texture/头发.jpg` | 2048² RGB | 头发 + 头饰 + 金属件 + 玫瑰 图集 | 眼睛、头发、玫瑰、头饰、肩甲、领巾 |
| `Texture/衣服.jpg` | 2048² RGB | 衣服 + 皮肤 + 靴 + 裙 图集 | 皮肤、靴、靴子蝴蝶结、下半身、裙子、衣服、裙饰、神之眼 |
| `Texture/裙.png` | 2048² RGB | 纯品红色块 | 裙子+ |
| `Texture/表情.png` | 1181² RGBA（alpha 稀少） | 表情/眼口眉贴纸图集 | 表情（透明叠加） |
| `sph/skin_s2.bmp` | 512² RGB | sphere / matcap（柔和肤色球） | 面、面1、皮肤、表情 |
| `sph/5836636.png` | 512² RGB | sphere / matcap（高对比反射球） | 眼睛 |
| `sph/s_02.png` | 256² RGB | sphere / matcap（弱灰球） | 头发、玫瑰、下半身、裙子、衣服、裙饰、领巾、裙子+ |
| `sph/eqvilo1vaaatvqe.png` | 512² RGB | sphere / matcap（金属高光球） | 头饰、靴、靴子蝴蝶结、肩甲、神之眼 |
| `Texture/mc3.png` | 512² RGB | 暗色 sphere / matcap（低亮度球） | PMX 未引用（可当深色 matcap） |
| `toon/toon_skin.bmp` | 32² RGB | MMD toon 渐变（肤色） | 面、面1、皮肤、表情 |
| `toon/toon_defo2.bmp` | 16² RGB | MMD toon 渐变（通用） | 眼睛、头发、头饰、衣服类等 |
| `Texture/toon.png` | 800² RGB | MMD toon 渐变（白→浅蓝） | 衣服 |
| `Texture/sp.png` | 2048² RGBA（alpha 几乎全 0） | 闪光/粒子图集 | PMX 未引用 |
| `noelle/Avatar_Girl_Tex_FaceLightmap.png` | 1024² 灰度 | 脸部光照/阴影遮罩 | 附加（PMX 未引用） |
| `noelle/Avatar_Girl_Claymore_Noel_Tex_Body_Lightmap.png` | 1024² RGBA 分通道掩码 | 身体区域掩码 | 附加 |
| `noelle/Avatar_Girl_Claymore_Noel_Tex_Hair_Lightmap.png` | 1024² RGBA 分通道掩码 | 头发区域掩码 | 附加 |
| `noelle/Avatar_Girl_Claymore_Noel_Tex_Body_Shadow_Ramp.png` | 256×20 RGB | 渐变 ramp（身体） | 附加；非 2 的幂 |
| `noelle/Avatar_Girl_Claymore_Noel_Tex_Hair_Shadow_Ramp.png` | 256×20 RGB | 渐变 ramp（头发） | 附加；非 2 的幂 |
| `noelle/Avatar_Tex_Face_Shadow.png` | 512² RGBA | 脸部阴影遮罩 | 附加 |
| `noelle/Avatar_Tex_MetalMap.png` | 256² 灰度 | 金属度遮罩 | 附加 |

---

## 2. 需要修改的贴图槽位（其余 19 个槽保持模板默认，不动）

| # | 槽位名 | 当前值（默认） | 改为 | 说明 |
|---|---|---|---|---|
| 4 | `NormalRoughnessOcclusionMap` | `MK_MODS/Airi/Public/nrro180.tex` | `systems/rendering/NullNormalRoughnessOcclusion.tex`（方案 A）或 `Art/Dimcirui/Noelle/noelle_body_NRRO.tex`（方案 B） | MMD 无法线图；方案 A 填引擎空 NRRO，靠 `RoughnessParam` 控制；方案 B 自己打包 |
| 7 | `BaseAlphaMap` | `MK_MODS/Airi/Public/Black_albd.tex` | `Art/Dimcirui/Noelle/noelle_{face,hair,cloth,expr,skirt}_ALBD.tex` | **核心**：Albedo RGB + alpha A；按材质组分别填 |
| 21 | `Matcap1_Texture` | `MK_MODS/Airi/Matcap/matcap7.tex` | `Art/Dimcirui/Noelle/noelle_{skin,eye,cloth,metal}_MCAP.tex` | MMD sphere map 转 matcap |
| 23 | `Matcap_Mask` | `systems/rendering/NullWhite.tex` | `Art/Dimcirui/Noelle/noelle_metal_MASK.tex`（可选） | 金属区域 matcap 遮罩；不用金属遮罩就保持 NullWhite |
| 5 | `EmissiveMap` | `MasterMaterial/Textures/NullBlack_Alpha_MSK4.tex` | `Art/Dimcirui/Noelle/noelle_emissive_EMI.tex`（可选） | 仅神之眼/眼睛高光等发光部分；不需要就保持 NullBlack |

> 只列**需要改动**的槽位。槽位 0/1/2/3/6/8/9/10–17/18/19/20/22 全部保持模板默认值不动（特效/细节层开关均为 0，引擎公共噪声图不动）。默认值详见 `report.json` 或用 `workbench_list kind=textures` 查询。

## 3. 逐贴图处理与落位

### 3.1 Albedo → `BaseAlphaMap`（slot 7）

| 源文件 | 目标材质 | 处理步骤 | MDF 槽位 |
|---|---|---|---|
| `Texture/脸.jpg` | 面、面1、眼白、眉、口齿、睫、二重 | JPG→PNG/TGA；**补 alpha=255**；2048²（可降 1024²） | BaseAlphaMap (7) |
| `Texture/头发.jpg` | 眼睛、头发、玫瑰、头饰、肩甲、领巾 | 同上 | BaseAlphaMap (7) |
| `Texture/衣服.jpg` | 皮肤、靴、靴子蝴蝶结、下半身、裙子、衣服、裙饰、神之眼 | 同上 | BaseAlphaMap (7) |
| `Texture/裙.png` | 裙子+ | 直接转（纯品红） | BaseAlphaMap (7) |
| `Texture/表情.png` | 表情（独立材质） | **1181² → 1024²**（补到 2 的幂），**保留 alpha** | BaseAlphaMap (7)（alpha 作为透明/裁切） |

处理规范：

- 尺寸必须 2 的幂；大图建议 2048² 或 1024²（按显存预算）。
- BaseAlphaMap 语义 = RGB 基础色 + A 透明度；不使用透明的材质把 A 填满 255。
- 色彩空间：sRGB。
- 如果是 JPG，建议先存无损 PNG 再转 `.tex`，避免二次压缩。
- 透明材质（表情）：`AlphaAdjust` 保持 1.0；按需要把 `AlphaTest_Ref` 调 0.5（裁切）或依赖 alpha blend；双面/混合模式若需要可在材质 flags 里处理。

### 3.2 法线/粗糙度/遮蔽 → `NormalRoughnessOcclusionMap`（slot 4）

MMD 模型**没有法线贴图**，两种方案：

- **方案 A（推荐，省事）**：slot 4 填 `systems/rendering/NullNormalRoughnessOcclusion.tex`，靠标量 `RoughnessParam = 0.9`（已改）、`SSSParam = 0` 控制。
- **方案 B（要细节）**：按原 UV 生成一张 2048²/1024² 的 NRRO 打包图（线性空间，BC7）：
  - **R = 法线 X = 0.5（128）**
  - **G = 法线 Y = 0.5（128）**（平面法线；若要描边/细节可转法线图放 RG）
  - **B = 粗糙度**：默认 0.85~0.9；金属处可更低（用 `MetalMap.png` 调制：亮→低粗糙度）
  - **A = 遮蔽**：255；可用 `FaceLightmap`/`Body_Lightmap`/`Hair_Lightmap` 的灰度通道作为 AO

### 3.3 Matcap → `Matcap1_Texture`（slot 21）

MMD 的 `sph/` 球体贴图与 matcap 同源，可**直接作为 Matcap1_Texture**；尺寸已是 2 的幂（256/512），转 sRGB `.tex` 即可；若发现上下颠倒翻转 V。

| 源文件 | 放到哪个材质 | 说明 |
|---|---|---|
| `sph/skin_s2.bmp` | 脸/面1/眼白/眉/口齿/睫/二重/皮肤/表情 | 柔和肤色球 |
| `sph/5836636.png` | 眼睛 | 高对比反射球 |
| `sph/s_02.png` | 头发/玫瑰/下半身/裙子/衣服/裙饰/领巾/裙子+ | 弱灰球 |
| `sph/eqvilo1vaaatvqe.png` | 头饰/靴/靴子蝴蝶结/肩甲/神之眼 | 金属高光球 |
| `Texture/mc3.png` | （可选）深色布料/袜子 | 暗色球 |

配套参数（见第 5 节）：`UseMatcap1=1`、`Matcap1_Blend`、`Matcap1_BlendMode`（MMD 加法球用加算模式、乘法球用乘算模式）、`Matcap1_MainStrength`、`Matcap1_EnableLighting`；`UseMatcap2=0`、`Matcap2_Texture=NullWhite`、`Matcap_Mask=NullWhite`（或掩码）。

### 3.4 toon 渐变（无直接槽位）

| 源文件 | 处理 |
|---|---|
| `toon/toon_skin.bmp`、`toon/toon_defo2.bmp`、`Texture/toon.png` | 本 MMTR 的 24 个槽位里**没有 ramp 槽**，无法直接填。替代：用已打的三渲二 shader 亮度分阶（`toon_patch.py` 的 `LEVELS=5`）+ `UseLightingLimit=1 / LightMinLimit=0.55` 实现硬阶效果；或把渐变烘焙进 albedo。`toon.png` 800² → 如需使用缩到 512²。 |
| `noelle/…_Shadow_Ramp.png` (256×20) | 同上，无槽位；仅作分阶阈值参考；非 2 的幂，不建议直接转 |

### 3.5 Genshin 附加贴图（`noelle/` 目录，PMX 未引用）

| 源文件 | 建议去向 |
|---|---|
| `Avatar_Girl_Tex_FaceLightmap.png`（1024² 灰度） | NRRO 的 **A 通道**（AO） / 或 `DetailMaskMap`（9） |
| `Avatar_Tex_Face_Shadow.png`（512² 遮罩） | NRRO 的 **A 通道**，或 `Matcap_Mask`（23）做脸部 matcap 限制 |
| `Body_Lightmap.png` / `Hair_Lightmap.png`（RGB 掩码） | 用于生成 NRRO 的 B（粗糙度）/A（遮蔽），或作为 `Matcap_Mask`（23） |
| `Avatar_Tex_MetalMap.png`（256² 灰度） | `Matcap_Mask`（23）金属遮罩；或调制 NRRO 的 B（金属→粗糙度低） |
| `Body_Shadow_Ramp.png` / `Hair_Shadow_Ramp.png`（256×20） | 无槽位，仅参考 |

### 3.6 特效图

| 源文件 | 处理 |
|---|---|
| `Texture/sp.png`（2048²，alpha 几乎全 0） | PMX 未引用；**不用**（若做发光特效可试放 `EmissiveMap` 5 / `FxMap` 6，当前参数下无效果） |
| `Texture/mc3.png` | 当深色 matcap 放入 `Matcap1_Texture`（21） |

---

## 4. 按 PMX 材质组汇总（直接照抄填 MDF）

| PMX 材质组（面数） | BaseAlphaMap(7) | NormalRoughnessOcclusionMap(4) | Matcap1_Texture(21) | Matcap_Mask(23) | EmissiveMap(5) |
|---|---|---|---|---|---|
| 面、面1 (4680, 264) | 脸.jpg | 方案A Null / 方案B 生成的 NRRO | skin_s2.bmp | NullWhite | — |
| 眼睛 (600) | 头发.jpg | 同上（可给金属低粗糙度） | 5836636.png | NullWhite | 可选 |
| 皮肤 (2472) | 衣服.jpg | 同上 | skin_s2.bmp | NullWhite | — |
| 眼白、眉、口齿、睫、二重 (468/156/1392/1308/192) | 脸.jpg | 同上 | skin_s2.bmp 或 NullWhite | NullWhite | — |
| 头发、玫瑰、头饰、肩甲、领巾 (6915/2664/1002/1356/378) | 头发.jpg | 同上 | 头发/玫瑰/领巾: s_02.png；头饰/肩甲: eqvilo…png | MetalMap（可选） | — |
| 靴、靴子蝴蝶结、下半身、裙子、衣服、裙饰、神之眼 (5910/816/2376/2592/19965/3876/408) | 衣服.jpg | 同上 | 靴/蝴蝶结/神之眼: eqvilo…png；其余: s_02.png | MetalMap（可选） | 神之眼可选 |
| 表情 (1326) | 表情.png（保留 alpha） | 同上 | skin_s2.bmp | NullWhite | — |
| 裙子+ (1602) | 裙.png | 同上 | s_02.png | NullWhite | — |

> 多材质落地：每个 PMX 材质组 → 目标 MDF 里的一个 material index（同一 `MaterialShader/Variation/ToonCharacter.mmtr` 作为 master），各自填上表的贴图槽；合并材质时可以按相同贴图组合并（例如面/眉/口齿/睫可共用同一组）。

---

## 5. 相关 MDF 参数对照

| 参数 | 当前值（模板/已改） | 三渲二建议 | 说明 |
|---|---|---|---|
| `UseLightingLimit` | 1.0（已改） | 1.0 | 开启光照上下限 |
| `LightMinLimit` | 0.55（已改） | 0.5~0.7 | 抬高阴影下限 → 平涂 |
| `LightMaxLimit` | 1.0 | 1.0 | 上限 |
| `RoughnessParam` | 0.9（已改） | 0.9~1.0 | 消高光（配合 NRRO B 通道） |
| `SSSParam` | 0.0 | 0.0 | 关闭次表面散射 |
| `UseMatcap1` | 1.0 | 1.0 | 启用 Matcap 1 |
| `Matcap1_Blend` | 1.0 | 0.5~1.0 | Matcap 整体强度 |
| `Matcap1_BlendMode` | 0.0 | 按 MMD sphere 加法/乘法选 | 混合方式 |
| `Matcap1_MainStrength` | 0.0 | 0 = 保留 matcap 自身颜色；>0 会混入基础色 | 见踩蘑菇原作者帖说明 |
| `Matcap1_EnableLighting` | 0.88 | 0.5~1.0（纯平涂可 0） | Matcap 是否参考游戏受光 |
| `Matcap1_Perspective` / `Matcap1_ZRotCancel` | 1.0 / 1.0 | 开关项（0/1） | 只影响对应 matcap 投影 |
| `UseMatcap2` | 0.0 | 0.0 | 第二层 matcap，按需开 |
| `UseFresnelAlpha` | 1.0 | 1.0 | Fresnel 参与透明度（原黑丝透明效果） |
| `Fresnel_Intensity` / `Sharpness` / `Width` | 0.32 / 0.21 / 1.0 | 按需 | 边缘光/透明边缘 |
| `AlphaAdjust` | 1.0 | 1.0 | 整体透明度 |
| `AlphaTest_Ref` | 0.1 | 透明/裁切材质 0.5 左右 | 表情/头发等 |
| `UseDetail` | 1.0 | 1.0（但下面四个为 0） | 细节层总开关 |
| `Use_R` / `Use_G` / `Use_B` / `Use_A` | 0 / 0 / 0 / 0 | 0 | 四个细节层各自开关（诺艾尔不用） |
| `Use_Basecolor_to_Emissive` | 0.0 | 0.0 | 不需要 |
| `UseBaseColorFilm` | 0.0 | 0.0 | 不需要 |

---

## 6. 文件命名 / 路径约定（荒野 RE Engine）

- 磁盘路径：`natives/STM/Art/Dimcirui/Noelle/<文件名>.tex.<版本号>`
  - 例：`natives/STM/Art/Dimcirui/Noelle/noelle_face_ALBD.tex.241106027`
  - 版本号可沿用现有 mod 的 `.241106027`（与当前游戏包版本一致）。
- MDF 中写的路径：相对 `natives/STM/`，**不带数字版本后缀**，例如：
  - `Art/Dimcirui/Noelle/noelle_face_ALBD.tex`
- 建议命名：

| 用途 | 建议文件名 |
|---|---|
| 脸 Albedo | `noelle_face_ALBD.tex` |
| 头发 Albedo | `noelle_hair_ALBD.tex` |
| 衣服 Albedo | `noelle_cloth_ALBD.tex` |
| 表情（带 alpha） | `noelle_expr_ALBD.tex` |
| 裙子纯色 | `noelle_skirt_ALBD.tex` |
| NRRO（法线/粗糙/遮蔽） | `noelle_body_NRRO.tex`、`noelle_face_NRRO.tex`… |
| Matcap | `noelle_skin_MCAP.tex`、`noelle_eye_MCAP.tex`、`noelle_cloth_MCAP.tex`、`noelle_metal_MCAP.tex`、`noelle_dark_MCAP.tex` |
| 金属遮罩 | `noelle_metal_MASK.tex` |

- 压缩建议：Albedo / Emissive / Matcap → BC7（或 BC1）sRGB；NRRO / 遮罩 → 线性 BC7/BC4；生成 mipmap。
- 转换工具：使用支持 Monster Hunter Wilds 的 RE Engine `.tex` 打包工具（把 PNG/TGA 转成 `.tex` 并写版本号后缀）。

---

## 7. 用 MCP 写入 MDF 的示例

```json
{
  "actions": [
    {"action":"set_texture","material_index":0,"slot":7,"path":"Art/Dimcirui/Noelle/noelle_face_ALBD.tex"},
    {"action":"set_texture","material_index":0,"slot":4,"path":"systems/rendering/NullNormalRoughnessOcclusion.tex"},
    {"action":"set_texture","material_index":0,"slot":21,"path":"Art/Dimcirui/Noelle/noelle_skin_MCAP.tex"}
  ]
}
```

调用链：`workbench_configure(dxc_path)` → `workbench_open(mmtr_path=ToonCharacter.mmtr.240906211, mdf_path=…mdf2.45, material_index=0)` → `workbench_edit_mdf(actions)` → `workbench_export(mmtr_path=…, mdf_path=…, report_path=…)`。
（每个 MCP 连接独立内存；导出目录需预先存在；`set_texture` 的 `slot` 就是上文的 0–23 编号。）

---

## 8. 尚未完成 / 待确认

- 上表是**映射方案**，还没有实际转换 `.tex` 文件、也没把贴图路径写入 MDF（需要你先按第 6 节把 PNG 转成 `.tex` 并放到 `natives/STM/Art/Dimcirui/Noelle/`；或者把转换后的路径发我，我用 MCP 批量写进 MDF）。
- 本模型没有法线贴图：走方案 B 生成的 NRRO 通道约定（R/G 法线、B 粗糙度、A 遮蔽）基于槽名 `NormalRoughnessOcclusionMap` 推断，首次进游戏需检查方向/通道是否正确。
- MMD 表情 morph 在荒野里没有等价机制；`表情.png` 只能作为静态贴图/裁切用。
- 多材质拆分（一个 MDF 内多个 material index）还未实际建立，需要按你的目标防具 MDF 的材质数量和 mesh 分区来定。
