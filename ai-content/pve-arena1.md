# 试炼 · 尸潮（PVE 竞技场 I）

> 2026-12-18。手建竞技场（`map_sources/trial_arena1-0c3011d3.nbt`，作者 Vortifyage1970）上的 8 波防守模式。
> 入口在 debug 下：`/function kitpvp:debug/on` → `▶ pve`，或直接 `/function kitpvp:pve/start`。

## 场地

| 项 | 值 |
|---|---|
| 结构方块 | `992 47 992`（模板本地 `(0,0,0)`，48³，作者已核对） |
| 地面 | 本地 y=2 → 世界 **y=49**（站人脚底 y=50） |
| 可走范围 | 世界 X 994–1008 / Z 993–1007（本地 X 2–16 / Z 1–15） |
| 天花板 | 本地 y=10 → 世界 y=57（净空 7 格） |
| 中央障碍 | 本地 X 6–10 / Z 6–10（5×5 实心台，绕柱子打） |
| 开口 | 本地 z=17（世界 z=1009）没有地板，跑出去会掉下去 —— `pve/leash` 会把怪拉回来 |

## 开一局

1. 所有人先在大厅**选职业**（装备、技能照常）。
2. 房主（op）把大家拉进队列：
   ```
   /execute as @a run function kitpvp:pve/join
   ```
   只拉自己就是 `/function kitpvp:pve/join`。
3. 开打：`/function kitpvp:pve/start`。
4. 中途退出：`/function kitpvp:pve/leave`；房主想直接收场：`/function kitpvp:pve/end`。

> 为什么用 `execute as @a run ...`：`/function` 需要 op，普通玩家按不了菜单里的按钮。

## 八波

| 波 | 名字 | 内容 |
|---:|---|---|
| 1 | 尸潮 | 6 僵尸 |
| 2 | 骸骨与亡灵 | 4 僵尸 + 3 骷髅弓手 |
| 3 | 板砖队 | 4 板砖哥（击退 X）+ 2 骷髅 |
| 4 | 爆破组 | 3 大炸弹（0.5 秒引信，出生即警告）+ 4 僵尸 |
| 5 | 重装推进 | 2 斧头哥（25 血）+ 3 骷髅 + 1 发射器 |
| 6 | 草丛里的东西 | 2 可疑草丛（隐身）+ 3 僵尸 + 2 板砖哥 |
| 7 | 小首领 | 1 起义领袖（20 血，力量 II/速度 I）+ 4 僵尸 + 2 骷髅 |
| 8 | 首领 | 1 首领（100 血，+抗性 I）+ 2 斧头哥 + 3 骷髅 |

- 每波清空后有 **15 秒**准备时间（回血 + 饱食），然后自动下一波。
- 战斗阶段 bossbar 显示「第 N / 8 波 · 剩余 M 只」。
- 全员阵亡 → 失败（显示止步第几波）；八波清完 → 通关。
- 死亡 = **出局观战**（旁观模式），不扣命、不回大厅，等队友打完。

## 刷新点

6 个固定点轮流用（本地坐标，世界 = (992,47,992) + 本地，y 固定 50）：

| # | 世界坐标 |
|---:|---|
| 1 | `996 50 995` |
| 2 | `1006 50 995` |
| 3 | `996 50 1005` |
| 4 | `1006 50 1005` |
| 5 | `1001 50 994` |
| 6 | `1001 50 1006` |

玩家出生点：`995.5 50 994.5`（面朝 +Z）。要改就改 `pve/enter_one` 与 `pve/spawn_one`。

## 文件

```
pve/join · leave · start · start_go · enter_one · exit_one
pve/tick   状态机（每刻，由 tick.mcfunction 在 #pve≠0 时调用）
pve/count · hud · leash
pve/wave_start · wave_clear · win · lose · end · on_death
pve/wave/1..8 · pve/mob/*（9 种）
debug/pve   菜单
```

分数：`#pve`（0 空闲 / 1 战斗 / 2 准备）、`#pve_wave`、`#pve_timer`、`#pve_left`、`#pve_spot`、`#pve_top`、`#pve_type`；
玩家 `kitpvp.pve`。标签：`kitpvp.pve_mob`（敌人）、`kitpvp.in_pve`、`kitpvp.pve_fighting`、`kitpvp.pve_dead`。

## 已知边界

- **没在真人环境跑过完整一局**：测试服只验证了「函数加载 / 每波召唤数量 / 计数 / 清波转场 / 通关收场 / 清场」，没有真人执行选职业与死亡流程。
- 结算（`game/reset`）时 PVE 玩家不会被拉回大厅，但会被 `clear_player` 清背包；若正好撞上普通对局结算，需要重新选职业。
- `pve/lose` 有 `#pve_top >= 1` 守卫：没人进场时不会误判失败。
