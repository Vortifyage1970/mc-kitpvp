# 附魔师 / 里·附魔师：实现说明 + 参数化设计

> 版本：2026-11-30（线上 `3d02ccf4`，43 职业）
> 范围：**说明与设计，不含代码改动**。第 3 节是「大改数值/实现」要用的参数化骨架。
> 代码即事实；本文按实际读代码写出，与卡片、`06` 若有出入以本文为准并反馈修正。

---

## 0. 一句话概括

| | 附魔师（kit 15） | 里·附魔师（kit 99） |
|---|---|---|
| 核心 | 两条被动充能线（打人→剑 / 挨打→甲），**纯成长** | 用血换抽卡（单抽 3 血 / 十连 20 血），抽到蓄力或奖品 |
| 成长单位 | 3 点 → 1 级，**11 级封顶**（剑、甲各自） | 同左（复用同一套 `ench_sw/ap/sword/armor` 分数） |
| 长线补偿 | 手拿《神学大全》40 秒 = 两条各 +1 级 | 大奖「坐杀博徒」60 秒内每 2 秒白抽 |
| 文件量 | 64 个函数（`skill/enchanter/`） | 36 个函数（`skill/tainted_enchanter/`）+ 82 个 `skill/tainted_enchanter/fx/*` 演出 |
| HUD | 8 槽 × 2 条 bossbar | 8 槽 × 3 条（多一条保底计数） |

两者**共用** `kitpvp.ench_sw / ench_ap / ench_sword / ench_armor / ench_sw_fill / ench_ap_fill / ench_pity / ench_slot / ench_lv` 这套分数，靠 `kitpvp.kit` 闸门区分。

---

## 1. 附魔师（kit 15）

### 1.1 装备与初始
`kit/enchanter.mcfunction`：金头盔/胸/腿/靴（`Unbreakable`、`KitEnch`、`Trim: emerald/vex`）、
金剑（`hotbar.0`，4 伤 / 攻速 1.6）、熟牛肉 24、书《神学大全》（`hotbar.2`，`KitBook`）。
`attribute max_health 20`、`movement_speed 0.1`；`kit=15`、`selected`、`alive=1`、`lives=3`；
初始化 13 个 `ench_*` 分数、杀掉残留 `ench_bench`、`assign_slot`、`name_refresh`。

### 1.2 两条充能线（事件驱动，非每刻）

| 事件来源 | 落点 | 分数变化 |
|---|---|---|
| 剑**打中玩家**（advancement `player/ench_hit`） | `skill/enchanter/ench_hit` | 每次 `ench_sw_fill +60`（= **0.2 点**） |
| **被玩家打中**（`player/ench_hurt`） | `skill/enchanter/ench_hurt` | 每次 `ench_ap_fill +60`（= **0.2 点**） |

- `ench_*_fill` 满 **300 格 = 1 点**（`fill_sw` / `fill_ap`，只扣 300 不丢零头）；3 点 = 1 级。
  ⇒ **5 次命中 = 1 点，15 次命中 = 1 级**。
- advancement 判据是「玩家伤害玩家」（`advancements/player/ench_hit|hurt.json`），**对召唤物/怪物不生效**；
  两个函数都先 `advancement revoke`，没有额外冷却计时器（连点就是按命中次数算）。
- 满级后 `ench_sword/armor matches ..10` 不再涨 fill。
- **里·附魔师（kit 99）不吃这两条线**：`ench_hit/hurt` 里只有 `kit matches 15` 的分支，99 只能靠抽卡。

### 1.3 升级路径

```
ench_check
├─ ench_ap >= 3 → up_armor → up_armor_do（未满级）
│                               ├─ 1..7 级   → roll_all_armor（四件全掷）
│                               ├─ 8 级      → roll_head_chest
│                               ├─ 9 级      → roll_legs_feet
│                               ├─ 10 级     → roll_head_legs
│                               └─ 11 级     → roll_chest_feet
└─ ench_sw >= 3 → up_sword
                 ├─ 剑在主手 → sw_roll（当场掷一次剑附魔）
                 └─ 剑不在手 → sw_queue（等级 +1、ench_pending +1，等剑回手补掷）
```

- **封顶**：`matches ..10` 表示 0..10 可升，即**最多 11 级**；满了把蓄力钉在 3、不再涨。
- **补掷**：`tick/ench` 每刻跑 `sw_pending_apply`；剑一回主手 → `sw_pending_one` → `roll_sword`。
  全程**不搬动玩家物品**（早期「寄存到盔甲架」的 `sw_in/out_1..37` 是死代码，2026-11-30 已删 77 个文件）。
- **保底**：`sw_roll` 里 `ench_pity >= 3` 时强制 `#ench_r = 0`（必出锋利）。

### 1.4 随机附魔权重（写死在 `roll_*` 的区间里，满 128）

| 目标 | 选项与权重 |
|---|---|
| 剑（`sw_roll`） | 锋利 45 / 火焰附加 12 / 击退 22 / 横扫之刃 12 / 亡灵杀手 22 / 攻速 15 |
| 胸甲（`roll_chest`） | 保护 28 / 弹射保护 32 / 荆棘 6 / 火焰保护 31 / 爆炸保护 31 |
| 头、腿、脚、靴 | 各自 5 选 1（保护类为主 + 该部位专属：水下呼吸 / 深海探索者 / 摔落保护 / 冰霜行者 / 灵魂疾行 / 荆棘） |

每件装备的每条附魔由**一个 `apply_*.mcfunction`** 负责（共 **29 个**），文件内按「当前等级 +1」逐个 `data modify` 到 1..12 级的固定写法，
等级上限也写死在各文件里 → **这是"改数值最痛"的地方**。

### 1.5 《神学大全》
`book_passive`（每刻，大厅也生效）→ `book_hold`：
- 主手是书：生命恢复 I（`regeneration 2 0`，2 秒续一次）、**缓慢 II**（`slowness 1 1`，amplifier 1 = −30% 移速）、
  每 80 刻给一次 2 秒发光（闪烁）、每 2 秒翻书声（`book_page`）、粒子（`book_fx`）。
- 充能：每刻 +1 格、每 8 刻再 +1 格 ⇒ **每刻 9/8 格**；900 格 = 3 点 = 1 级 ⇒ **800 刻（40 秒）1 级**。
- 收手即 `ench_book_t = 0`（进度与闪烁相位都重算）。

### 1.6 HUD（8 槽）
`assign_slot`：抢占 1..8 中第一个没被别的 `kit=15` 玩家占用的槽（**不要用 etid 取模**，玩家的 etid 每局清 0）。
`hud` 只清「没人占」的槽；`hud_show` 给有人占的槽原地写值（避免重播出现动画）。
`hud_calc`：值 = 点数 × 300 + 小数进度，**上限 900**（满 11 级直接钉 900）。
`name_refresh`：8 槽 × 12 级 × 2 栏 = **96 行**（全部铺开，改上限要重铺）。

---

## 2. 里·附魔师（kit 99）

### 2.1 装备与三件套
金套（`Trim: redstone/vex`）+ 金剑 + 牛肉 32 +
「单抽」`camel_spawn_egg{KitLiSingle}` + 「十连」`panda_spawn_egg{KitLiTen}`；
另有抽卡产出的**领域蛋（蝙蝠蛋）**与**赌徒之蛋（海龟蛋）**。

> ⚠ **共享刷怪蛋**：蝙蝠蛋同时被太阳的「太阳黑子」占用（`kitpvp.ench_domain_used` vs `kitpvp.sun_spot_used`），
> 靠各自 `kit` 闸门分流；`check.py` 会给出「共用刷怪蛋」提示，属人工确认项。

### 2.2 抽卡概率模型（`pull.mcfunction`）

```
先掷 13 位 r = 0..8191
  阈值 T：基础 49 → 命中 0..48 即大奖（49/8192 = 0.598% ≈ 0.6%）
  保底曲线：pity p ∈ [70,89] → T = 49 + (p−70) × 407；p ≥ 90 → T = 8192（必出）
命中 → pull_jackpot（领域，见 2.4）；pity 归 0
未中 → pity +1
  再掷 10 位 r4 = 0..1023：r4 ≤ 101 → 四星（102/1024 = 9.96% ≈ 10%）
  否则 → 三星蓄力（2 位 = 4 档等概率：+0.05 / +0.10 / +0.15 / +0.20 点，剑与甲同时加）
```

### 2.3 奖池
- **四星**（`pull_four`）：5 个奖品**等概率**（`%= 5`）——随机魂石 / 阴兵 / 护林员 / 宇航员 / 伤害吸收 20 点（`absorption 200 4`，10 秒）。
- **大奖**（`pull_jackpot`）：开「坐杀博徒」60 秒；已在领域内则**续时** 60 秒。
- **三星**（`pull_charge`）：只加蓄力，走与附魔师同一套升级路径。

### 2.4 领域「坐杀博徒」（`start` / `tick_domain` / `end`）
- 60 秒（1200 刻）：速度 II、急迫 II、生命回复 I；每 40 刻（2 秒）**白抽一次**（`dom_pull` → `pull`，不扣血）。
- `ench_domain_cd` 也是 1200 刻；「赌徒之蛋」（`redraw`，海龟蛋）→ `ench_domain_ready = 1`，让下一次领域**不吃冷却**。

### 2.5 两张蛋的冷却与成本
| 动作 | 成本 | 冷却 | 实现 |
|---|---|---|---|
| 单抽 | `damage @s 3 minecraft:magic` | 20 刻（1 秒） | `single_draw` |
| 十连 | `damage @s 20 minecraft:magic` | 100 刻（5 秒），连跑 10 次 `pull` | `ten_draw` |

蛋用掉后 `single_use` / `ten_use` 会杀掉刷出来的骆驼 / 熊猫并**补回同一张蛋**（所以是「无限次、有冷却」而非消耗品）。

### 2.6 HUD（8 槽 × 3 条 = 24 个 bossbar）
`tainted_enchanter/hud`：剑 / 甲 两条进度 + 一条**保底计数**（`li_p1..p8`，「已连抽 N 抽」，
`pity_name_1..8` 各 3 个断点 20 / 70 / 90 换文案 → **16 份重复**）。

### 2.7 清理
`clear_player` 调 `tainted_enchanter/cleanup_one`（摘临时属性修饰符、清 `ench_tmp`、断开 bossbar 绑定）；
`game/reset` 把 24 条 bossbar 全部解绑并归零。

---

## 3. 参数化设计（供「大改数值」用，**尚未实现**）

### 3.1 目标

现在改一个数要动很多文件（见 3.4 的痛表）。做法：**一个 spec 字典 → 一个生成器 → 覆盖所有重复项**，
`check.py` 之后再跑一遍，保证生成物与线上逐字节一致（先做「等值搬家」，再换数值）。

### 3.2 spec 结构（草案）

```python
ENCH = dict(
    kit_id=15,
    cap=11,                     # 剑/甲各自的最高等级（决定所有 matches ..cap-1 与 HUD 满值）
    points_per_level=3,         # 每级需要的点数（ench_sw/ap 阈值）
    fill_per_point=300,         # 每点需要的格子（fill_sw/ap 的 300）；书每刻 9/8 格、命中 60 格
    fill_per_hit=60,            # 命中/被击每次加多少格（×300 = 0.2 点）
    book=dict(ticks_per_level=800, ticks_per_point=300, glow_period=80,
              page_every=40, regen_amp=0, slow_amp=1),
    sword_weights={             # 合计 128，生成 sw_roll 的区间
        "sharpness": 45, "fire_aspect": 12, "knockback": 22,
        "sweeping": 12, "smite": 22, "speed": 15},
    armor_weights={             # 每部位一张，合计 128
        "chest": {"protection": 28, "projectile_protection": 32,
                  "thorns": 6, "fire_protection": 31, "blast_protection": 31},
        "head": {...}, "legs": {...}, "feet": {...}},
    armor_schedule=[4,4,4,4,4,4,4,2,2,2,2],   # 每级强化几件（4=四件全升）
    armor_pairs=["head_chest","legs_feet","head_legs","chest_feet"],
    pity_after=3,               # 连续几次没出锋利就保底
    enchant_level_cap={         # 每条附魔的最高等级（决定 apply_* 的 data modify 行数）
        "protection": 4, "sharpness": 5, "thorns": 3, ...},
)

LI = dict(
    kit_id=99,
    jackpot=dict(bits=13, base=49, pity_start=70, pity_step=407, pity_guarantee=90),
    four_star=dict(bits=10, threshold=102),
    charge_steps=[15,30,45,60],     # 对应 +0.05/+0.10/+0.15/+0.20 点（×300 格）
    charge_labels=["0.05","0.1","0.15","0.2"],
    draw=dict(single=dict(cost=3, cd=20), ten=dict(cost=20, cd=100, times=10)),
    domain=dict(ticks=1200, auto_pull_every=40, speed=1, haste=1, regen=0),
    four_pool=["soul","ghost","forester","astro","absorb"],
)
```

### 3.3 生成器会产出的文件（对应关系）

| 生成物 | 来源字段 | 现在手写行数 |
|---|---|---|
| `roll_sword` / `roll_chest|head|legs|feet` 的权重区间 | `*_weights` | 6 + 5×4 段 |
| `roll_all_armor` / `roll_head_chest` … 4 个 | `armor_schedule` / `armor_pairs` | 5 个文件 |
| `apply_*.mcfunction`（29 个） | `enchant_level_cap` | 每文件 4~14 行 |
| `book_hold` 的 9/8 节拍与封顶判断 | `book.*`、`cap` | 1 文件 20+ 行 |
| `up_armor_do` 的分级 → 部位映射 | `armor_schedule` | 1 文件 |
| `name_refresh`（8 槽 × (cap+1) × 2） | `cap` | **96 行**（cap=11） |
| `hud_calc` 的 ×300 与 900 上限 | `book.ticks_per_point`、`cap` | 1 文件 |
| 卡面 `kit/info/enchanter.mcfunction` 的数字 | 全部 | 手写 |
| `pull` 的 8192/49/102/407/90 | `LI.jackpot/four_star` | 1 文件 |
| `pull_charge` 的 4 档 | `LI.charge_steps` | 1 文件 |
| `pity_name_*`（8 份 × 3 断点） | `LI.jackpot` | **16 份重复** |
| `single_draw` / `ten_draw` 的成本与冷却 | `LI.draw` | 2 文件 |
| `start` / `tick_domain` 的时长与白抽间隔 | `LI.domain` | 3 文件 |
| `tainted_enchanter/hud*`、load 的 24 条 bossbar | 槽数 8 | load 里 24 组 |

### 3.4 现状「改一个数要动几处」（这就是要参数化的理由）

| 想改的东西 | 现在要动 |
|---|---|
| 封顶 11 → 13 级 | **26 处** `matches ..10` + `name_refresh` 96 行重铺 + HUD 上限 |
| 每级 3 点 → 5 点 | 2 处阈值 + 卡面 + `ench_check` 注释 |
| 书 40 秒 → 25 秒 | `book_hold` 的 9/8 节拍（1 处逻辑 + 注释）+ 卡面 |
| 剑附魔概率 | `sw_roll` 6 段区间（要重算边界） |
| 某条附魔最高等级 | 对应 `apply_*.mcfunction` 的行数 |
| 大奖 0.6% → 1% | `pull` 的 `49`（=base）+ 保底曲线 `407` + `pity_name` 显示 |
| 四星 10% → 15% | `pull` 的 `102` |
| 单抽/十连成本/冷却 | `single_draw`/`ten_draw` + 卡面 |

### 3.5 落地步骤（等机制定下来再做）

1. 写 `tools/gen_enchanter.py`，把上表 3.3 全部改为生成；
2. **等值搬家自检**：生成到临时目录 → 与 `src` 逐字节 diff，必须 0 差异（否则不动线上）；
3. 之后每次调平衡：改 spec → 生成 → `check.py` + `smoke.py` → 部署；
4. `06`/卡面数字也由同一份 spec 生成，避免「代码改了卡片没改」。

---

## 4. 1.20.1 约束与坑（改实现时必看）

| 约束 | 说明 |
|---|---|
| 无 `/return`、无宏、无函数参数 | 流程只能靠 `execute if/unless` 链；上限固定时要铺行（这也是 96 行 `name_refresh` 的由来） |
| `matches` 只吃字面量/范围 | **不能写逗号列表**；写成逗号会让**整份函数静默不加载** |
| `data modify` 不能做算术 | 附魔等级只能「逐级 `set value Ns`」铺行；`#ench_lv` 先 `data get` 再 `+1` |
| `store result` 取的是命令返回值 | `clear ... 0` / `data get ... 100` 都靠这个 |
| 每刻车道敏感 | 2 核服务器；HUD 已加「场上真有该职业才跑」的闸门，别再加无条件 40/64 条 |
| 物品 NBT 手术要借临时实体 | `apply_*` 借 `kitpvp.ench_bench` 盔甲架改 `ArmorItems[3].tag.Enchantments`，**必须**在 `reset_entities` 里（已自动） |
| bossbar 槽位不要用 `etid` 取模 | 玩家 `etid` 每局清 0，两人会同槽互相踢；用「抢占空槽」 |
| `damage ... minecraft:magic` | 抽卡掉血用它（不吃护甲、不吃无敌帧之外的减免）；注意别和死亡结算打架 |
| 属性修饰符 | 剑攻速、临时强化都是 `attribute ... modifier`，**换职业/死亡必须摘**（`clear_player` 里 12 条 `c1..cc`） |

---

## 5. 待定 & 后续

1. **机制层级**：完全保持（3 点/级、11 级、书 40 秒、抽卡 3 档结构）？还是要动结构（等级数、充能方式、奖池种类）？
2. 你给一套新数值（可以只给几项），我按 3.5 做：先等值生成器自检 → 再换数值 → 部署。
3. 现有可复用生成器：`tools/gen_cards.py`（34 张卡）、`tools/gen_chaos.py`、`tools/gen_cleanup.py`、`tools/gen_structure.py`；
   新增 `gen_enchanter.py` 时沿用同样的「spec → 文件 → check」模式。

---

## 6. 2026-11-30 改版记录（表·附魔师）

本次已落地，与上文 1.x 的旧描述冲突处**以本节为准**：
- 去掉打人/挨打充能（`advancements/player/ench_hit|hurt.json` 与 `skill/enchanter/ench_hit|hurt` 已删）；
- 书成为唯一成长来源，且**大厅不生效**；开局预置半级（`bk_half`）；
- 缓慢改为 `movement_speed` 属性修饰符（主手 −35% / 副手 −10%，UUID `…b001`/`…b003`），主手另加 `attack_damage +1`（`…b002`）；
- 升级走**单一 `bk_lv` + 周期计时**（主手 15/25/40 秒，副手翻倍；半径 6/14 格判定用 `distance=0.5..N` 排除自己）；
- 1~9 级每级剑+四甲各 +1；9 级后每级随机 1 件（`bk_lv % 5`）；
- 剑池去「攻速」，其 15 权重平分给击退/火焰附加（击退 30 / 火附 19）；
- 护甲池（每槽 128）：胸 四保护各 29 + 荆棘 12；腿 四保护各 28 + 荆棘 8 + 迅捷潜行 8；
  头 四保护各 26 + 荆棘 8 + 水下呼吸 12 + 水下速掘 4；
  靴 四保护各 24 + 荆棘 8 + 深海探索者/摔落保护/冰霜行者/灵魂疾行 各 6（部位专属附魔**保留**）；
  迅捷潜行上限 3 级、水下速掘上限 1 级（原版语义，超出无效果所以不再滚）。
- HUD 改单条 `bk_s1..8`；标题用 score 组件显示等级与进度（bossbar `value` 不支持分数）；
- 诗：`skill/book15/levelup.mcfunction` 里一行 `tellraw`，占位「〔诗 · 第 N 级 · 待填〕」，等车主填。

### 2026-12-01 修复（表·附魔师）

1. **不拿书时特效鬼畜**：`bk_sfx` 原先每 tick 被归零、而播报条件写的是 `matches 0` → 每 tick 播一次。
   改成：只有拿着书才累加，`matches 40..` 时播一次并归零；不拿书时静默归零。
2. **HUD 切书归零 / 与进度不同步**：原 `bk_acc` 在两手都没有书时被清零（切手瞬间掉 0），
   且周期放在全局 `#bk_th`（两名附魔师互相覆盖）。改成：进度**不清零只暂停**，周期存**玩家自己的 `bk_th`**，
   进度条固定以 **800 刻为满条**（统一刻度），标题给精确 `bk_acc / bk_th 刻`。
3. **职业列表位置/颜色不统一**：`附魔师` / `里·附魔师` 原先被追加在 `[返回]` 之后、缺描述节点、颜色也不对。
   改成插在 `[xx职业随机]` 之前，颜色与同列表一致（表 = green / 里 = dark_green），并补上描述节点。
4. **剑附魔附到《神学大全》上**：`apply_sword_*` 取的是 `weapon.mainhand`，而升级时手上正是书。
   新增 `skill/book15/sw_*.mcfunction`（5 个）改为对 **`hotbar.0`** 开刀；`roll_sword` 改调它们，
   并在剑不在第 1 格时用 actionbar 提示「这一发剑附魔作废」。
5. 顺带：升级加上「必须拿着书」的闸门（否则收起书后进度仍会按旧周期一路升级）。

### 2026-12-01 二次修复（表·附魔师）

1. **剑附魔完全失效**：`/data` **不允许改玩家 NBT**（`data modify entity @s Inventory[...]` 报
   `Unable to modify player data`）。改回「临时盔甲架 + `item replace`」手术，并做成前 9 格扫描：
   `sw_find` 逐格拷到台面、用 `ArmorItems[3].tag.KitEnch` 判定（NBT 路径不能写 `ArmorItems[3]{...}`，
   会报 Invalid NBT path），命中记 `#sw_slot`；`sw_do_*` 在台面上加附魔；`sw_put` 放回原格并清台。
2. **HUD 条不涨**：bar `max` 是 800，却写进 0..100 的百分比 → 只亮 1/8。改成 `max 100` + 百分比。
3. **改成统一进度值**（按车主的要求）：`bk_acc` 不再存刻数，而是 **千分之一级** 0..100000；
   每刻 `+= 100000/周期`（主手 300/500/800、副手翻倍），到 100000 升级并扣掉；
   开局半级补偿 = 直接置 **50000**。这样换手只有涨速变化，进度条连续推进、不会跳/归零。
4. **附魔播报英文**：tellraw 里塞的是附魔 id（sharpness…），改成中文（锋利/火焰附加/击退/横扫之刃/亡灵杀手）。

### 2026-12-01 里·附魔师改版

- **物品**：熟牛肉 ×32 → **金胡萝卜 ×24**。
- **抽卡概率**：基础 **0.6%**；前 73 抽恒为 0.6%；**第 74 抽起每抽 +6%**（74→6.6%，75→12.6% …）；**第 90 抽必出**。
  实现：`#li_pm` 存千分比概率（6 起，p≥73 时 `6+(p−72)*60`），乘 1024/1000 换成 0..1024 阈值 `#li_t`，
  掷 10 位（0..1023）比较，`#li_t` 夹到 1025 保证第 90 抽必中；中奖即 `li_pity=0`。
- **十连冷却**：15 秒 → **10 秒**（`li_ten_cd` 200 刻）。
- **领域（坐杀博徒）**：删掉速度 II / 急迫 II，改 **生命恢复 IV**（不自动抽卡、不给伤害吸收、不显示倒计时）。
- **HUD**：从「双条等级 + 保底条」改成**一条「抽卡保底 N / 90」**（`li_s1..8`，value = pity/90×100，5% 步进），
  `li_a*` / `li_p*` 全部解绑。
- 表·附魔师：主手生命恢复时长 2 秒 → **1 秒**。

### 2026-12-01 三次修复

- **里·附魔师抽卡冷却改共享**（参考渔夫的令牌模式）：单一 `kitpvp.li_cd`（单抽写 20 刻、十连写 200 刻），
  冷却中 `clear_eggs` 把**两个蛋一起清掉**，冷却结束 `give_eggs` 幂等补回两个蛋。
  旧的 `li_single_cd` / `li_ten_cd` 已删除。
- **去掉冷却「多少刻」的 actionbar**：它其实是在 `single_use` 里、**排在抽卡之后**打印的，
  会把 `pull_charge/four` 的结果 actionbar 顶掉 → 看着"抽中什么都不显示"。现在冷却静默。
- **表·附魔师剑附魔改成排队制**（和里·附魔师一致）：`roll_sword` 只 `bk_sw_pending += 1`，
  每刻 `sw_pending_apply` 检查主手是不是金剑，是才 `sw_pending_one` → `sw_roll_one`（原剑池权重）→
  `skill/enchanter/apply_sword_*`（主手版）。原「背包格子扫描」那套 `sw_find/sw_put/sw_do_*` 已删除。

### 2026-12-01 护甲附魔合并 + 里·附魔师共用表池

- 原来的 `apply_<部位>_<附魔>`（27 个）合并成 **`skill/enchanter/en_<附魔>`（12 个）**：
  部位不再各写一份，而是由 `#ench_part`（1 头 / 2 胸 / 3 腿 / 4 靴）在文件里 4 分支选**拷贝来源与放回目标**，
  台面永远是「临时盔甲架头上」那一件 → 等级表每附魔只写一次。
- `skill/book15/roll_{head,chest,legs,feet}` 现在承担**两职业共用**的护甲池（表的权重），
  里的 `roll_chest/head/legs/feet` 已删除，`roll_all_armor` / `roll_head_chest` / … 直接调表池。
- 净减少 31 个文件、新增 12 个（净 −19）；`skill/enchanter` 46 个文件，`skill/book15` 35 个。
- 上限按附魔区分：水下速掘 1、迅捷潜行 3，其余 12（超出不再滚）。

### 2026-12-01 里·附魔师领域音乐 + 歌词

- 音乐来自 NBS 导出的数据包 `all my people`（323 个 `notes/*` + 1150 个 `tree/*`），
  已拷进 `skill/../music/all_my_people`（即 `kitpvp:music/all_my_people`），
  `load` 建 objective/速度，`tick` 每刻推进；播放按玩家私有（`play` 只给施法者上 tag），
  音符用 `playsound ... @s ^0 ^ ^`，因此**只有施法者能听到**。
- 领域展开：`stop → play → 歌词 start`（先 stop 是为了把 `nbs_allmypeopl` 归零，保证每次从头）；
  领域结束：`stop`；**领域内抽到大奖（续时）也会 stop→play，音乐和歌词从头播**。
- 歌词：`lyric/{start,stop,tick,dispatch}.mcfunction` + `tools/gen_lyrics.py`。
  歌词文件 `lyrics/all_my_people.txt` 按 `[mm:ss.mmm] 歌词` 写，跑生成器编译成按刻派发的 `dispatch`。
- 注意：NBS 导出里的 `playsound minecraft:Tempo Changer` 是非法音效 id（1.20.1 不存在），
  已删掉这一行，否则整份 `notes/0` 加载失败。
### 2026-12-01 歌词改 tellraw（对齐 rumbling / 雨爱）

- 时间轴不再用「每刻 dispatch + actionbar」，改成 **schedule 链 + tellraw**（与 music/rumbling_lyric、雨爱同一套写法）：
  lyric/ev_001..ev_NNN 每条一条 	ellraw @a[tag=kitpvp.amp_lyric] 并 schedule 下一句；
  start = 摘旧 tag → 清旧链 → 认领 → 排第一句；clear = schedule clear 全部；stop = clear + 摘 tag。
- 用 	ag=kitpvp.amp_lyric 过滤，所以歌词只给施法者看（tellraw @a[tag=...] 在调度里也能正确命中）。
- 	ools/gen_lyrics.py 输出这套结构；改 lyrics/all_my_people.txt 后重跑即可。
- debug 菜单新增 [all my people] 一键播放（debug/music_amp），并已加入 debug/music_stop 的全停列表。

### 2026-12-01 音乐速度校准

- 曲包共 **164080** 个 position 单位，时长 = `164080 / (speed × 20)` 秒。
  包默认 `speed=120` → **68.4 秒**（车主反馈偏慢）；现覆盖为 `speed=141` → **58.2 秒**。
- 想再调：改 `load.mcfunction` 里 `scoreboard players set speed nbs_allmypeopl <N>`，
  参考：136→60.3s、141→58.2s、150→54.7s、160→51.3s、200→41.0s。
- 歌词时间戳按「歌开始后第几秒」（真实时间，20 刻/秒）写，所以换速度后
  **歌词要按新的实际听感重新对时间**（`lyrics/all_my_people.txt` 里改）。
