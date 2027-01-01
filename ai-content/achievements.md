# 个性化成就系统（KitProfile）

> 2026-12-31 建。数据包成就事件 → 插件计数/发奖；皮肤用「盔甲纹饰」实现。

## 结构

- 目录：`plugins/KitProfile/config.yml`（items / names / achievements / trims / kits）
- 事件通道：数据包 `advancement grant @s only kitpvp:profile/ev/<事件>`，插件每 10 刻轮询，
  读到就撤销判据再处理，所以同一个可反复触发。
- 生命周期：`profile/begin`（开局）、`profile/life`（真实扣命）、`profile/end`（结算）。
- 加新事件：新建 `advancements/profile/ev/<事件>.json`（impossible 判据）+ 触发点 grant + config 里写 goal。
  **插件自动发现 `kitpvp:profile/` 下的成就，不用改 Java。**

## 现有成就

| 编号 | 名称 | 事件 | scope | target | 奖励 |
|---|---|---|---|---|---|
| A01 | 初来乍到 | match_played | lifetime | 1 | 称号 新人 |
| A02 | 初战告捷 | match_win | lifetime | 1 | 皮肤 战士·金色哨兵 |
| A03 | 渐入佳境 | match_win | lifetime | 10 | 称号 常胜将军 |
| A04 | 身经百战 | match_played | lifetime | 100 | 称号 老东西 |
| A05 | 博采众长 | win_kit | lifetime | 10 | 称号 多面手 |
| A06 | 职业战争 | win_kit | lifetime | 40 | 皮肤 混沌战士·职业战争 |
| A07 | 毫发无损 | flawless_win | lifetime | 1 | 称号 完美主义者 |
| A08 | 绝境翻盘 | comeback_win | lifetime | 1 | 称号 逆转裁判 |
| — | 以牙还牙 | thorns_kill | lifetime | 1 | 称号 碰瓷 |
| — | 一击脱离 | vanish_kill | lifetime | 1 | 皮肤 刺客·夜行者 |
| — | 嗜血 | werewolf_life_kill3 | life | 3 | 称号 饿狼 |
| — | 我无 | fighter_grow5 | round | 1 | 称号 我无 |
| — | 替身攻击 | puppet_kill | lifetime | 1 | 称号 替身使者 |
| B16 | 麦门 | burger_spawn3 | round | 3 | 皮肤 汉堡小子·金牌店长 |

`win_kit` 是特例：按 **去重后的职业数** 判定（插件 `kitwins` 表），不是按胜场次数。

## 皮肤

插件按 `kitpvp.kit` 分数判断「这套皮肤属于当前职业」，在开局（begin）和换装时给四件护甲写
`Trim{材质,图案}`。纹饰表在 config 的 `trims`，格式 `物品id|材质|图案|(可选)替换头盔的头颅名`。

## 触发点

| 事件 | 位置 |
|---|---|
| match_played / match_win / flawless_win / comeback_win / win_kit | `game/end_impl` → `profile/win` |
| thorns_kill | `player/on_death` → `profile/thorns`（4 格内有存活的地球 / 里·坦克） |
| vanish_kill | `player/assassin_kill` 成就 → `skill/assassin/kill`（需 `assassin_hidden`） |
| werewolf_life_kill3 | `skill/werewolf/feed`（每次击杀 +1，死了清零 = scope life） |
| fighter_grow5 | `skill/fighter/power`（growth==5 进入强化） |
| puppet_kill | `skill/puppeteer/credit`（记在倒下的主人头上） |
| burger_spawn3 | `skill/burger/summon`（每次召出汉堡兽 +1，按局） |

## 已知近似 / 待定

- `thorns_kill` 用「贴身 + 带荆棘职业」判定，不是真正的伤害来源归因（原版不给荆棘击杀归因）。正常近战误判率很低，但理论上存在。
- A06 的「下界合金黑金」目前只是给现有护甲上 **金色纹饰**；若要把护甲材质也换成下界合金，需要改职业装备，会影响护甲值。
- 「汉堡兽同步调整」的具体需求待确认（是否让汉堡兽也套同款外观/头顶）。

## PVE 成就（竞技场 I）

| 编号 | 名称 | 条件 | 奖励 |
|---|---|---|---|
| P01 | 挑战者 | 通关第一波 | 称号 挑战者 |
| P02 | 诏安 | 任意职业通关 | 里·农夫皮肤「诏安」（紫水晶 silence 纹饰） |
| P03 | 鹦鹉操术 | 用冥王星通关 | 称号 鹦鹉操术 |
| P04 | 屠夫 | 用里幽灵通关 | 称号 屠夫 |
| P05 | 炸弹人 | 用表 / 里炸弹兵通关 | 称号 炸弹人 |
| P06 | 知识分子 | 用附魔师通关 | 称号 知识分子 |
| P07 | Chell | 用表 / 里末影人通关 | 称号 Chell |
| P08 | 非人类 | 任意职业**单人**通关 | 音乐盒「非人类」（LuckPerms 授权） |
| P09 | 疾跑者 | 在 8 分钟内通关竞技场 I（单人 / 组队均可） | 音乐盒「Operation Blade」（LuckPerms 授权） |

PVE 里在 `pve/enter_one` 发 `profile/begin`、`pve/return_lobby` 发 `profile/end`，所以不打 PVP 也能积累成就。

**P09 疾跑者** 不是数据包事件：通关用时由插件 `result()` 计算（`Run.started` 到 `pve_clear` 的秒数），
`won && seconds <= 480` 时由插件直接触发 `pve_clear_fast` 事件。

**命令型奖励**：`achievements.<id>.commands` 支持控制台命令，`%player%` / `%uuid%` 会被替换。
P08 就是靠它执行 `lp user %player% permission set kitpvp.music.inhuman true`。

## 管理命令

```
/kitprofile progress <玩家> <成就id> <数值>   # 直接写进度，到目标自动发奖
/kitprofile grant <玩家> <物品id>            # 直接发外观
/kitprofile show <玩家>                      # 查进度/解锁/穿戴
```


## 隐藏成就（管理员手动发放）

| id | 名称 | 条件（描述） | 奖励 | only |
|---|---|---|---|---|
| h01_game_author | 游戏作者 | 不断完善职业战争数据包 | 音乐盒·伊弉諾物質 + 称号「1⑨70」 | Vortifyage1970 |
| h02_test_branch | 测试分支 | 设计出地球生灵讲解石 | 音乐盒·花に亡霊 + 称号「鸡兄弟」 | Chicken_brothers |

`hidden: true` 的成就不出现在 `/personal goals`、各分类列表和总数里，不出现在外观的"解锁来源"里；
`only: [名字]` 是硬限制，`event` / `winKit` / `/kitprofile progress` 对名单外的玩家一律拒绝。
`event` 用的是 `manual_game_author` / `manual_test_branch`，没有任何数据包事件会触发，只能由管理员：

```
/kitprofile progress <玩家> h01_game_author 1
/kitprofile progress <玩家> h02_test_branch 1
```

## 音乐盒曲目（`kitpvp.box` 分数 = 曲目 id）

| id | key | 曲名 | 解锁 |
|---|---|---|---|
| 1 | winning | Laura Shigihara - Winning | 默认 |
| 2 | inhuman | ISOxo - 非人类 | `kitpvp.music.inhuman`（P08 非人类） |
| 3 | izanagi | 上海アリス幻楽団 - 伊弉諾物質 | `kitpvp.music.izanagi`（legacy / h01） |
| 4 | stattrak | 非人类（StatTrak™） | `kitpvp.music.stattrak`（legacy） |
| 5 | hana_bourei | ヨルシカ - 花に亡霊 | `kitpvp.music.hana_bourei`（h02 测试分支） |
| 6 | bad_apple | Alstroemeria Records - Bad Apple!! | `kitpvp.music.bad_apple`（a05 博采众长） |
| 7 | blade | 塞壬唱片-MSR / 陈雪燃 - Operation Blade | `kitpvp.music.blade`（p09 疾跑者） |

花に亡霊的音源来自 `out/Hana_Bourei` 的 NBS 导出，函数放在主包的 `mvpmusic/hana_bourei/`
（namespace `kitpvp`，未改导出里的引用）；`load`/`tick` 由 `kitpvp:load` / `kitpvp:tick` 调用。
