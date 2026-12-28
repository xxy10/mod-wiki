# Gold Film VFX — 使用说明

> 状态触发式自定义武器特效骨架（怪物猎人：荒野 / REFramework）
> 纳刀/拔刀状态机 + 自定义生命周期光柱特效，纯加法架构，与其他特效 mod 天然共存

---

## 一、这是什么

给太刀加"状态触发特效"的 REFramework 脚本骨架：

- **状态机**：轮询拔刀状态（`_IsWeaponOn`），纳刀/拔刀切换时自动挂载/卸载对应特效组；
- **光效示例**：纳刀动作（特殊納刀/居合）开始时出现，与红刃时那道流动光柱同款、挂在武器上、满强度不缩放；处在纳刀状态期间保持显示，状态翻回收刀 0.35 秒后消失；拔刀或大居合发动 1 秒后消失；
- **触发条件（已定）**：纳刀动作触发，不看刃色（白/黄/红）；
- **每武器门控**：按装备武器模型名判定（当前绑定 `it0300_0025_0`，比对时去掉尾部 `_0/_1` 部件号），只有这把武器触发；UI 的 `Gate:` 行实时显示、`Weapon:` 行显示当前武器模型名，可手动关闭；
- **纯加法架构**：只创建自己的 GameObject（挂在武器 transform 下），不 hook 游戏特效调用、不替换任何原版效果槽——与原版特效、VFX Unleashed 等其他 mod **天然共存**。

架构参照：`blade_prop.lua`（挂载 API）、`hcl_ryujin.lua`（状态机/卫生规则）、VFX Unleashed（动作轮询），均为已逆向验证的实现。

## 二、安装

1. 前提：已装 REFramework（版本匹配当前游戏 build）；
2. 把 `reframework/autorun/gold_film_vfx.lua` 复制到游戏的 `reframework/autorun/` 目录；
   把 `natives/` 整个目录并入游戏根目录（光柱 efx 走 loose natives，缺了它只会 `efx holder failed`，不崩）；
3. 进游戏 → REFramework 菜单 → `Gold Film VFX`（测试版脚本加载后 `Enable` 默认已勾选，可直接用；取消勾选即卸载全部特效）。

## 三、快速验证流程（强烈建议先走一遍）

**先验证机制，再迭代观感**：

1. **光柱资产 = 红刃原生流光**：`EFX_PILLAR` 指向 `Art/vfx/effecteditor/GoldFilmVFX/red_flow_00.efx`（游戏里 `weapon/it03/11_it03_000.efx` 的副本，即武器红刃时那道流动光柱本身；副本放私有路径，避免和游戏自己驱动的实例抢资源），loose natives 放在 `natives/stm/Art/vfx/effecteditor/GoldFilmVFX/`，通过 `via.effect.EffectPlayer` 播放；副本里 `Flower`/`FlowerDecal`/`SneeuwvlokDecal` 花瓣、`Light1`/`Light2` 光带、以及**两条大壳 `Mesh01`（Abigail000，3m 长，就是用户一直要求删掉的“大块片”）的 Spawn 全部清零**；星芒 `Mesh02B`/`Mesh02G` 保留（见 §六）；
2. 脚本加载后 UI 里 **Enable 默认已勾选**（测试版），进任务/训练场后自动等待本地猎人；拔刀/纳刀，观察 UI 里 `State:` 行随动作切换；
3. 纳刀动作（249）结束时进入居合姿态（护手白闪那一刻，刀还在手上）→ 光效满强度出现，跟随武器；**整段居合姿态期间保持显示**；武器真正收到背后（状态翻到 sheathed = 收刀）→ **立即消失**；姿态中直接居合拔刀（小居合 243 / 大居合 252/263/264/265）→ 1s 后消失；
4. UI 里有 `Pillar: <phase>` 实时相位显示（play/idle），可直接确认判定分支走对了；
   `Gate:` 行同时显示门控结果（`own weapon` / `other weapon (blocked)` / `unknown (allowed)`）；
5. 排障按钮：`Test: spawn light pillar` 直接生成一次光柱（不依赖纳刀触发）；`Log weapon parts` 把 `Wp_Parent` / `WpSub_Parent` 的子节点、世界坐标、`get_Weapon` 骨骼名写进 REF 日志；`Dump live FX` 列举角色下所有 `via.effect.EffectPlayer` 的节点名/世界坐标/资源路径（用于对照游戏自己的红刃实例）；
6. REF 日志里按顺序找 `[GoldFilmVFX]` 行即可定位断点：
   `script loaded` → `hunter acquired` → `weapon=…` → `gate=…` → `state -> …` → `sheathe motion 20/249 (armed, waiting for iai stance)` → `iai stance entered at <bank>/<id> -> pillar trigger`（或备用 `stance timer -> pillar trigger`）→ `efx spawned …`；收刀 `stowed -> pillar hide (immediate)`；居合拔刀 `stance left at <bank>/<id> -> pillar end scheduled (+1.0s)` → `pillar end (hidden, instance kept)`；哪一步没有，问题就在哪一步；
   后续刀身光膜 / 星芒做成 efx 后按同样的 `spawn_efx` 挂到 `MOUNTS`。

## 四、光效时间轴（当前默认参数）

**触发 = 纳刀动作(249)结束、进入居合姿态的瞬间**（护手白闪，刀还在手上），不是动作开始、也不是收刀完成。游戏里的顺序（REF 日志实证）：`bank20/249` 纳刀动作（约 1.3s）→ 居合姿态（`_IsWeaponOn` 仍为 true，可按住/接居合拔刀）→ 收刀（`_IsWeaponOn` 翻 false）。触发取"249 之后第一次动作切换"；若等不到切换，用 `stance_delay` 计时兜底。光效挂在 `character:get_Weapon()` 的 GameObject 变换上，播放期间**不做任何缩放动画**，显式 identity 旋转对正刀身。`Wp_Parent` 名字只作兜底——实测它是另一个挂点（离武器约 0.5m、朝向不同，且会把原版 mod 的螺旋壳模型一起带出来），不能替换 `get_Weapon`。

```
249 纳刀动作      进入居合姿态（白闪）                     收刀（收到背后）
   |── ~1.3s ──|──────── 姿态内持续显示 ────────| 立即隐藏
                                                └ 姿态内居合拔刀 → +1.0s
```

| 参数 | 值 | 含义 |
|---|---|---|
| `stance_delay` | 0.90s | 249 之后多久触发（护手白闪时刻；0.90 为 2026-11-19 实机调定值，UI `appear delay` 可调） |
| `end_delay` | 1.00s | 姿态内居合拔刀（小居合 243 / 大居合 252/263/264/265）/ 离开姿态后再保留的时间；UI `hide delay (iai draw)` 0–5s 可调 |
| `cooldown` | 1.00s | 两次触发最小间隔 |
| `offset` | (0,0,0.20) | 武器空间平移（米）；+Z 指向刀尖，0.20 为 2026-11-19 实机 UI 校准值，UI 三条拖拽条可微调 |
| `rot` | (0,0,0) | 武器空间旋转（度），identity 已对正刀身，UI 可微调 |

姿态内光柱常驻；收刀（状态翻 sheathed）立即 `set_DrawSelf(false)` 隐藏（不 Kill、不销毁、不缩放）；下一次进入姿态 `set_DrawSelf(true)` + `Start` 重放同一实例。`SHEATHE_MOTIONS` = `{ ["249"]=true }`（bank 20，触发锚点）。

## 五、配置指南（都在脚本顶部）

| 配置项 | 说明 |
|---|---|
| `EFX_PILLAR` | 光柱用的 EFX 资源路径（当前 = `GoldFilmVFX/red_flow_00.efx`，即 `11_it03_000.efx` 的副本；loose natives 需一并安装） |
| `MOUNTS.sheathed / .drawn` | 每状态的特效组：`{name, efx, part, joint}`；当前为空（网格挂载已停用，见下） |
| `GATE_WEAPON` | 每武器门控绑定的武器模型名（当前 `it0300_0025_0`；尾部 `_0/_1` 不参与比较；`nil` = 任意武器）；UI 勾选 `Only own weapon`，关掉即不再判断 |
| `PILLAR.*` | 光柱时间轴参数（上表）＋ `rot={x,y,z}` 朝向校准（度，UI 滑条实时调，定下后手动写回） |
| `POLL_SECONDS` | 状态轮询间隔；`0` = 每帧（推荐，触发跟手） |
| `SHEATHE_MOTIONS` | 纳刀动作 ID 表（bank 20 的 `249` = 特殊納刀起始帧；v0.18 起仅用于日志，触发看状态沿） |
| `GATE_WEAPON` | 每武器门控绑定的武器模型名（当前 `it0300_0025_0`；尾部 `_0/_1` 不参与比较；`nil` = 任意武器）；UI 勾选 `Only own weapon`，关掉即不再判断 |

## 六、上线前 TODO 与设计决定

**已决定（2026-11-18）**

- **触发条件**：任意纳刀都触发光柱，不判断刃色（白/黄/红），也不限定特殊纳刀——红刃闸和 motion 249 闸**不做**；
- **每武器门控**：按装备武器模型名判定，绑定 `it0300_0025_0`——`Wp_Parent` / `WpSub_Parent` 下找 `itXXXX_XXXX[_n]` 名字，去掉尾部部件号后比较。反射未就绪（找不到武器部件）按 unknown 放行，不会静默吞掉特效。UI 可关闭该闸；`Weapon:` 行显示当前武器模型名，换武器后对照即可改绑定。此前用 `Guard_Star` 骨骼做闸的方案已废弃：全 `natives` 搜过，没有任何武器带这根骨骼。
- **特效介质改为 EFX（2026-11-18）**：`via.render.Mesh` 对 EFX 专用网格（`Abigail000`、`11_collab01_pm_200_beam`）调用 `setMesh` 必抛异常，反复生成后导致游戏崩溃；改用 `via.effect.EffectPlayer` 播放 EFX（MotionVfxLive 同款已验证路径）。原网格挂载代码已移除，`MOUNTS` 暂为空；刀身光膜/星芒后续也按 EFX 方式挂载。
- **EFX 可见性三要素（2026-11-18 实机验证）**：只建 GameObject + `set_Action(Start)` 不会显示；必须显式 `set_LocalPosition(0,0,0)`、`set_LocalScale(1,1,1)`、`set_PlaySpeed(1.0)`，且不要调用 GameObject 的 `.ctor()`（有重置 transform 的风险）。补齐后同一 efx 立即在部件原点可见。EFX 以 0 尺寸生成会永久不可见，因此出场始终是 scale 1。
- **挂载点与收尾（2026-11-19 v0.13）**：挂载点 = `character:get_Weapon()` 的 GameObject 变换（MotionVfxLive 预览同款权威武器对象），名字搜 `Wp_Parent` 仅作兜底、不挂骨骼；生命周期内**不做缩放**，结束时 `set_DrawSelf(false)` 隐藏，下一次纳刀 `set_DrawSelf(true)` + `Start` 重放同一实例（不销毁重建）。
- **重复触发修复（v0.13）**：`special_sheathe_seen` 以前每帧被 `drawn` 清零，导致 249 触发后收刀翻转又补触发一次（在武器已上背时补放）。现只在拔刀上升沿清除。
- **挂载点回退（2026-11-19 v0.16）**：v0.15 曾把挂载改到名字搜出的 `Wp_Parent` 以修柄端偏移，结果实机同时出现**方向错误 + 多一个原版 mod 的螺旋壳模型**，已回退为 `get_Weapon`（+ 显式 identity 旋转，即 v0.14 用户确认“方向对了”的组合）。柄端残余偏移改用 `PILLAR.offset` 微调解决（UI `off X/Y/Z`）。生命周期同时改为：纳刀状态内保持显示，状态翻到收刀态后 `grace` 0.35s 隐藏；拔刀/大居合后 `end_delay` 1.0s 隐藏。
- **v0.17（2026-11-19）**：① 实机确认整体仍偏刀柄（星芒/光柱始端都挤在柄上），`PILLAR.offset.z` 默认改为 **0.60**（`get_Weapon` 枢轴与武器节点相差约 0.6m；v191→v192 已证实 +Z 指向刀尖）；② 小居合后光柱不消失 = 该动作既不在 `IAI_DRAW_MOTIONS` 里也不产生状态沿，新增 `max_life = 6.0s` 兜底强制隐藏，并在播放期间把每次动作切换写进日志（`motion <bank>/<id> (pillar playing)`），用于补全漏判 ID。
- **v0.18（2026-11-19）**：① 实机 UI 校准 `PILLAR.offset.z` = **0.20**（0.60 过头），已写回默认值；② 触发改为 `_IsWeaponOn` 下降沿（当时误判为白闪时刻）；③ 生命周期 = 收刀期间持续显示。**实机否决**：`_IsWeaponOn` 要到居合姿态结束才翻 false，结果光柱只在武器已经收到背后时出现，握持（姿态）期间完全看不到。
- **v0.20（2026-11-20，最新）**：在 `appear delay` 下新增 `hide delay (iai draw)`（0–5s，步 0.02），直接改 `PILLAR.end_delay`，日志 `pillar end_delay = X.XXs`；其余触发/挂点/偏移未动。
- **v0.19（2026-11-19）**：按实机时序重做窗口——日志证明 `249`（约 1.3s）→ **居合姿态（`_IsWeaponOn` 仍 true，白闪在这里）** → 收刀（翻 false）。触发 = 249 之后第一次动作切换（即进入姿态、白闪），等不到切换时 `stance_delay` 计时兜底；**实机把 `appear delay` 调到 0.90 正好对上白闪，已写回默认**；姿态内常驻；**收刀翻 sheathed → 立即隐藏**；姿态内居合拔刀（小居合 **243** 实测、大居合 252/263/264/265）或任何离开姿态的动作 → `end_delay` 1s 后隐藏。`IAI_DRAW_MOTIONS` 补入 `243`（仅日志）。

**剩余**

1. **光柱资产（2026-11-19 最终）**：用户要求 = 游戏里红刃时那道流动光柱绑到纳刀，并且**两条大壳必须删掉，不是改色**。现用 `weapon/it03/11_it03_000.efx` 的副本 `GoldFilmVFX/red_flow_00.efx`（**16,613 B，md5 `4406b25c`**）。相对原 efx（md5 `07110647`，备份 `_backup/red_flow_00_orig_07110647.efx.5571972`）的改动：
   - **`Mesh01` / `Spawn` / `SpawnNum.X,Y`：1,1 → 0,0** —— 这就是那两条 3m 长的大壳（`Abigail000.mesh`，2 个 part）。它此前被 `TypeMesh.Color` = `64C87DFF` 染色（EFX 颜色是 **AABBGGRR**：A=0x64 39%、RGB(255,125,200) 品红粉），是“粉色的片”的真正来源；按要求直接删掉，不是改色；
   - `W61_MuzzleGlow`（刀柄处泛光）：`Color`/`ColorRange` = `BFFF00FF`（75% 品红）→ `BF64C8FF`（75% 金），去掉紫粉光晕；
   - 三个小粉花瓣 `Flower`（1,1）、`FlowerDecal`（4,4）、`SneeuwvlokDecal`（1,1）→ SpawnNum 0,0；
   - 两条光带 `Light1`（`32C87DFF` = 20% 品红）、`Light2`（`32FFC864` = 20% 冰蓝），SpawnNum 1,1 → 0,0；
   - `Mesh02B`（`w54_card_xz` 星形卡 ×2，`FFA0D2FF` = RGB(255,210,160) 暖金，SpawnNum 2,2）与 `Mesh02G`（`w54_star_c` 星壳 ×2，`EB6EC8FF` = RGB(255,200,110) 金，SpawnNum 1,1）保留——**刀尖星芒**；
   - `W61_Beam1/2` 保持原激光材质（亮、但穿透模型，见 §八）。

   现在 efx 里会出画面的只剩：`W61_Beam1/2`（金色光柱）、`W61_MuzzleGlow`（金色泛光）、`Mesh02B`/`Mesh02G`（星芒）。粒子池不动。备份链：`b34e9490`（壳改金版）→ `_backup/red_flow_00_b34e9490_gold_shell.efx.5571972`；`fa3a1c41`（误删星芒版）→ `_backup/red_flow_00_fa3a1c41_starsoff.efx.5571972`；`961df24f`（换材质实验）→ `_backup/red_flow_00_961df24f_beamdepth_mesh02b_off.efx.5571972`；`581bc39d`（清花瓣+光带）→ `_backup/red_flow_00_581bc39d_pre_depthswap.efx.5571972`；`f3da52bd`（只清花瓣）→ `_backup/red_flow_00_trim3_flowers_f3da52bd.efx.5571972`。游戏自己的 `11_it03_000.efx`（红刃时用）没有动。**不要**直接用 `11_it03_002.efx`（= 登龙招式特效）。自制金色 billboard 柱 `gold_pillar_00.efx` 已被用户否决，仅留档；
2. **刀身光膜 / 星芒**：做成 EFX 后用同一个 `spawn_efx` 挂到 `MOUNTS`；
3. （可选）**小居合动作 ID 编目**：训练场拔一次小居合记录 motion ID，加显式分支（当前 else 分支已正确处理）；
4. （以后）**红刃字段探查**：`Gauge`/`Spirit`/`Kijin` 字段白/黄/红三态记录——仅作以后做条件特效时参考，不再阻塞上线。

## 七、共存规则（重要）

| 规则 | 原因 |
|---|---|
| 只加不删：不 hook 游戏特效调用、不替换原版效果槽 | 与原版特效/其他脚本 mod 零冲突 |
| 自制资产放私有命名空间路径（如 `107/`、`vfx_xxx_` 前缀） | 避免覆盖原版或其他 mod 的文件 |
| 所有运行时对象带 `PREFIX` 前缀命名 | 热重载后可扫描清理残留 |

## 八、故障排查

| 症状 | 排查 |
|---|---|
| 菜单里没有 "Gold Film VFX" | REF 控制台看 Lua 报错（语法/路径） |
| 日志里没有 `[GoldFilmVFX] script loaded` | 脚本没被 REF 加载（放错目录/未重启脚本） |
| 有 `script loaded` 但没有 `hunter acquired` | 还没进任务/训练场，或取角色失败（看 REF 有没有 Lua 报错） |
| `gate=blocked` / UI `other weapon (blocked)` | 不是这把武器；对照 UI `Weapon:` 与 `GATE_WEAPON`，或先关掉门控 |
| 有 `iai stance entered at … -> pillar trigger` 但看不到 | 看紧随其后的 `efx spawned …` / `efx unavailable` / `efx start failed` 行；`efx spawned` 之后仍不可见 = EFX 本身没内容或挂点太偏，用 `Test: spawn light pillar` 对照验证 |
| 光柱出现在人物背部/身上，不在刀上 | 挂载点应为 `get_Weapon`（日志 `pillar mount=get_Weapon`）；若看到 `pillar mount=Wp_Parent` 说明取了兜底路径，用 `Log weapon parts` 核对武器节点在哪一侧 |
| 光柱会缩小 | 不应该再出现——v0.11 起没有任何缩放动画，结束时只 `set_DrawSelf(false)`；若仍看到缩小，确认游戏内加载的是 v0.11（看日志 `script loaded v0.11`） |
| 光柱穿过人物/怪物模型显示 | 已知限制：`W61_Beam1/2` 用 `VFX_Transparent_Unique_Laser`（激光材质，不做深度测试），所以会画在遮挡物前面。试过换普通透明材质（有遮挡）但光柱几乎不可见，已撤回。要真正兼顾只能重做光柱资产 |
| 还有粉色花瓣/碎片 | 游戏内 `red_flow_00` 还是旧副本。核对 `natives/.../GoldFilmVFX/red_flow_00.efx.5571972` 的 md5 应为 `4406b25c`（16,613 B）；`Flower`/`FlowerDecal`/`SneeuwvlokDecal` 三条 SpawnNum 都是 0,0 |
| 还有大块粉色片 | 来源是 `Mesh01`（`Abigail000.mesh` 3m 长壳 ×2 part）——当前版本已直接删掉（SpawnNum 0,0）。核对 md5 应为 `4406b25c` |
| 刀尖星芒消失 | `Mesh02B`（SpawnNum 2,2）/`Mesh02G`（SpawnNum 1,1）被误关过。当前版本应分别是 2,2 与 1,1，md5 `4406b25c` |
| 特效完全不出现 | REF 日志搜 `[GoldFilmVFX]`：`efx unavailable` = 资源路径不存在；`part not found` = `Wp_Parent`/`WpSub_Parent` 没找到；`joint missing` = 骨骼不存在（会退回部件原点，不是致命错误） |
| 游戏崩溃 | 历史上 `via.render.Mesh` 生成 `Abigail000` / beam 网格会崩，该路径已移除；若仍崩，先禁用本脚本确认是否本 mod 引起，再看崩溃时间点前最后一条 `[GoldFilmVFX]` |
| 光柱不触发 | 先看 `Gate:` 是否 `blocked`；再看 `State:` 是否有翻转、`Pillar:` 相位卡在哪 |
| 换区后残留/失效 | 正常——脚本会 `remove_stale` 自愈；确认 `PREFIX` 没被改动 |
| 纳刀不触发 | 日志应有 `sheathe motion 20/249 (armed, waiting for iai stance)`，随后 `iai stance entered at <bank>/<id> -> pillar trigger` 或 `stance timer -> pillar trigger`；都没有说明 249 没被识别或状态不是 drawn |
| 收刀时光柱还挂在背后 | 不应该再出现——收刀（状态翻 sheathed）会立即隐藏，日志有 `stowed -> pillar hide (immediate)`；若仍挂在背后，确认游戏里加载的是当前版本（看 `script loaded v0.20`） |
| 姿态内居合拔刀后超过 1s 才消失 | 看日志 `stance left at <bank>/<id> -> pillar end scheduled (+1.0s)`；若姿态动作 ID 在同一姿态内来回跳，会出现这条日志，把该 ID 告诉我（`stance key ->` 行记录了姿态本体） |

## 九、相关文件（本工作区）

| 文件 | 内容 |
|---|---|
| `reframework/autorun/gold_film_vfx.lua` | 脚本源（与游戏 `reframework/autorun/` 内的部署副本逐字节一致） |
| `natives/stm/Art/vfx/effecteditor/GoldFilmVFX/red_flow_00.efx.5571972` | 红刃流光副本（16,613 B / md5 `4406b25c`；`Mesh01` 大壳已删 Spawn 0,0；花瓣与 `Light1/2` Spawn 0,0；`W61_MuzzleGlow` 改金 `BF64C8FF`；`Mesh02B` 2,2、`Mesh02G` 1,1 保留） |
| `_backup/red_flow_00_orig_07110647.efx.5571972` | 未裁剪的原副本（16,613 B / md5 `07110647`），回滚用 |
| `_backup/red_flow_00_b34e9490_gold_shell.efx.5571972` | 大壳改金（未删）的版本，留档 |
| `_backup/red_flow_00_trim3_flowers_f3da52bd.efx.5571972` | 只清花瓣的 6 字节版（md5 `f3da52bd`），对照用 |
| `_backup/red_flow_00_581bc39d_pre_depthswap.efx.5571972` | 清花瓣+光带的版本（md5 `581bc39d`），对照用 |
| `_backup/red_flow_00_961df24f_beamdepth_mesh02b_off.efx.5571972` | 光柱换材质 + Mesh02B 关闭的失败实验（md5 `961df24f`），仅留档 |
| `_backup/red_flow_00_fa3a1c41_starsoff.efx.5571972` | 误删星芒的版本（md5 `fa3a1c41`），仅留档 |
| `_backup/beam_depth.mdf2.45` | 遮挡实验用的私有材质（md5 `5a196b7c`），不再引用 |
| `natives/stm/Art/vfx/effecteditor/GoldFilmVFX/gold_pillar_00.efx.5571972` | 已否决的金色 billboard 柱，仅留档，不装入游戏 |

## 十、版本风险备忘

- EFX 版本号：`5571972`——游戏大版本若 bump 格式，自制 efx 需重导出；
- 动作 ID（249/252/263/264/265 等）为当前版本编号，标题更新可能挪动；
- 以上失效均为"软失败"（少效果不崩游戏），更新后先看 REF 日志定位。
