# 需要人工 review 的函数清单

判据：**先按「机械赋值占比 ≥70%」剔除**（`scoreboard players set ... <数字>` 这类表，
如 `load` / `player/join` / `clear_player` / `kit/random*`，看也没多少信息量）；
剩下的按「分支数 + data modify/store result 次数 + scoreboard operation +
schedule/advancement/ride 加分」排序。

## 一、优先 review（有真正的判定/状态推进逻辑）

| 逻辑分 | 命令行 | 分支 | 最深嵌套 | 文件 | 用到的机制 |
|---|---|---|---|---|---|
| 70 | 210 | 1 | 1 | `util/clear_player.mcfunction` | sb_op、ride/Passengers |
| 55 | 76 | 55 | 1 | `tick/slow2.mcfunction` | — |
| 40 | 46 | 40 | 1 | `skill/enderman/portal_tick.mcfunction` | — |
| 40 | 45 | 40 | 1 | `skill/enderman/portal_ray.mcfunction` | predicate |
| 36 | 42 | 24 | 1 | `skill/enderman/portal_place.mcfunction` | data_modify、store_result、sb_op、summon+NBT |
| 30 | 77 | 25 | 1 | `tick/kits_d.mcfunction` | store_result、sb_op |
| 24 | 33 | 22 | 1 | `tick/kits_b.mcfunction` | sb_op |
| 24 | 18 | 12 | 1 | `skill/zhanshishi/check_worm.mcfunction` | store_result |
| 24 | 18 | 12 | 1 | `skill/zhanshishi/check_poison.mcfunction` | store_result |
| 24 | 18 | 12 | 1 | `skill/zhanshishi/check_hook.mcfunction` | store_result |
| 24 | 18 | 12 | 1 | `skill/zhanshishi/check_float.mcfunction` | store_result |
| 24 | 18 | 12 | 1 | `skill/zhanshishi/check_boom.mcfunction` | store_result |
| 19 | 42 | 18 | 1 | `tick/kits_e.mcfunction` | sb_op |
| 18 | 16 | 4 | 1 | `skill/tainted_farmer/wave_stone.mcfunction` | store_result、sb_op |
| 18 | 15 | 4 | 1 | `skill/tainted_farmer/wave_wood.mcfunction` | store_result、sb_op |
| 16 | 18 | 16 | 1 | `skill/arsonist/place.mcfunction` | — |
| 16 | 17 | 0 | 2 | `tick/burger.mcfunction` | store_result |
| 13 | 18 | 6 | 1 | `skill/zhanshishi/trigger_worm.mcfunction` | sb_op、summon+NBT |
| 12 | 25 | 9 | 1 | `game/end.mcfunction` | schedule |
| 12 | 11 | 0 | 1 | `skill/zhanshishi/refill_worm.mcfunction` | store_result |
| 12 | 11 | 0 | 1 | `skill/zhanshishi/refill_hook.mcfunction` | store_result |
| 12 | 9 | 0 | 1 | `skill/zhanshishi/refill_boom.mcfunction` | store_result |

## 二、次一级（规模小但仍有分支/状态）

| 逻辑分 | 命令行 | 分支 | 文件 |
|---|---|---|---|
| 11 | 15 | 8 | `map/desert/distribute.mcfunction` |
| 11 | 12 | 11 | `tick/slow4.mcfunction` |
| 11 | 8 | 4 | `skill/earth/dominion_firework.mcfunction` |
| 10 | 10 | 0 | `skill/zhanshishi/scan_fallback.mcfunction` |
| 9 | 28 | 5 | `tick/kits_f.mcfunction` |
| 9 | 26 | 6 | `skill/earth/link.mcfunction` |
| 9 | 8 | 6 | `game/timer_tick.mcfunction` |
| 8 | 31 | 0 | `kit/zhanshishi.mcfunction` |
| 8 | 14 | 8 | `map/toronto/distribute.mcfunction` |
| 8 | 14 | 8 | `map/mansion/distribute.mcfunction` |
| 8 | 14 | 8 | `map/earth/distribute.mcfunction` |
| 8 | 14 | 8 | `map/arena/distribute.mcfunction` |
| 8 | 12 | 6 | `skill/zhanshishi/team_maintain.mcfunction` |
| 8 | 12 | 0 | `skill/alchemist/give_splash.mcfunction` |
| 8 | 12 | 0 | `skill/alchemist/give_elixir.mcfunction` |
| 8 | 10 | 7 | `skill/tainted_archer/team_slot.mcfunction` |
| 8 | 8 | 8 | `skill/burger/assign_slot.mcfunction` |
| 7 | 25 | 5 | `tick/kits_a.mcfunction` |
| 7 | 22 | 3 | `skill/tainted_archer/turret_fire.mcfunction` |
| 7 | 13 | 7 | `map/ocean/distribute.mcfunction` |
| 7 | 10 | 5 | `skill/pirate/reload.mcfunction` |
| 6 | 12 | 6 | `map/cobblestone/distribute.mcfunction` |
| 6 | 8 | 6 | `skill/zhanshishi/assign_slot.mcfunction` |
| 6 | 7 | 2 | `skill/civil/auto.mcfunction` |
| 6 | 6 | 5 | `skill/bomber/dispatch.mcfunction` |

---

共 639 个非机械函数进入评估：优先 22，次一级 25。

**建议阅读顺序**：先 `tick/slow2`（幂等判定的总闸门）→ `game/end`（结算时序）→
`skill/dispatch` + 各 `*/dispatch`（触发分流）→ `skill/zhanshishi/*`（掉落物归属）→
`skill/enderman/portal_*`（射线检测）→ `skill/tainted_farmer/wave_*`（召唤波次）。

## 三、按子系统的导读（建议按这个顺序看）

| 子系统 | 先看这些 | 重点确认什么 |
|---|---|---|
| **tick 分层** | `tick.mcfunction`、`tick/slow2`、`tick/slow4` | 每刻车道是否混进了递减计时器；slow2/slow4 里是否只有幂等判定 |
| **结算时序** | `game/end` → `game/reset` → `game/wolf_sweep` | 顺序（先清谁、后清谁）、`schedule 200t` 会不会叠、平局/掉线分支 |
| **触发分流** | `skill/dispatch`、`skill/*/dispatch`、`tick/kits_a..f` 里的 `*_used > *_last` | 快照首行是否无条件推进；共用刷怪蛋是否按 tag/名字分流 |
| **掉落物归属** | `skill/zhanshishi/check_*` / `trigger_*` / `drop_*` / `scan_fallback` | `KitTrapOwner` 比对、自己捡=回收 vs 别人捡=触发、清理早于判定 |
| **射线/传送门** | `skill/enderman/portal_place` / `portal_ray` / `portal_tick` | 射线步进步长与最大距离、门坐标去重、跨维度残留 |
| **召唤波次** | `skill/tainted_farmer/wave_stone` / `wave_wood` / `rise_*` | 波次计时与 `#tf_wave` 的互斥、召唤物归属队伍 |
| **魂石（一次性道具）** | `skill/soul/*`（尤其 `sun_apply`、`use_mercury`、`li_apply`） | 排除施法者靠 `@s` 而不是"离载体最近"；载体生物会跑会飞 |
| **队槽** | `util/team_index` / `team_join`（生成） + 各 `team_maintain` | 只在 `#steam==0` 时分配新槽；别给已在队里的玩家重新 `team join` |
| **Bossbar** | `skill/enchanter/hud`、`skill/burger/*` | 每刻开销、槽位是否会撞（多人同职业） |
| **地图** | `map/*/restore` / `distribute` / `pass` / `spawn_*` | `place template` 原点、出生点不重复、人数 > 出生点数时的兜底 |

> `util/clear_player`（210 行）虽然几乎全是机械赋值，但它定义"换职业时身上会带走什么"，
> **加新职业/新道具时要回来改**，属于必看清单里的例外。
