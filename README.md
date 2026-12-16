# MC 职业战争

和几个同学一起做、一起玩的 Minecraft 职业战争数据包。

## 这是什么

纯数据包实现的职业 PVP。玩家在大厅选职业、选地图，进入地图后各自为战，
每人若干条命，打到只剩一人。

- 版本：Minecraft Java Edition **1.20.1**（pack_format 15）
- 形式：纯数据包，无模组、无插件
- 人数：3～6 人小规模联机
- 职业目标为 79 个（不含混沌），另加若干混沌职业。当前全职业池包含 47 个职业，详见[职业注册表](tools/kits.csv)。

## 玩法

1. 进大厅 → 选职业（也可随机）、选地图（沙漠 / 雪原 / 地球 / 豪宅 / 君士坦丁堡 / 多伦多 / 海洋 / 矿井 / 祭坛）
2. 右键钓竿准备，全员就绪后开局
3. 每人 3 条命（个别职业特殊），传送到地图出生点各自为战
4. 开局 8 分钟后进入**突然死亡**：存活玩家按剩余命数拿一次性"魂石"——3 命 45 秒 / 2 命 35 秒 / 1 命 25 秒
5. 只剩 1 人获胜；幸存者归零且场上还有旁观者时判平局（最后两人同刻互杀就是这种情况），全员掉线不结算

## 已完成

| 内容 | 状态 |
|---|---|
| 主大厅（选职业 / 选地图 / 准备 / 讲台传送） | 可用 |
| 开局 / 结算 / 重置 | 可用 |
| 突然死亡 + 魂石（23 种，随机发放） | 可用 |
| 职业技能：主动 / 自动 / 触发器 / 投掷类 / 蓄力类 | 可用 |
| 职业 47 / 地图 9 | 开发中 |
| 地图复原 | 可用（9 张地图各用 `place template` 回滚） |

## 安装

1. 打开数据包所对应的地图
2. 把本仓库 `src/` 下的 `data/` 文件夹和 `pack.mcmeta` 一起放进
   `saves/<你的世界>/datapacks/kitpvp/`
3. 目录长这样：

```
saves/<世界>/datapacks/kitpvp/
├─ pack.mcmeta
└─ data/
   ├─ kitpvp/
   └─ minecraft/
```

4. 进游戏执行 `/reload`

## 目录结构

```
src/
├─ pack.mcmeta
└─ data/
   ├─ kitpvp/
   │  ├─ advancements/   触发器（拾取 / 受击 / 讲台）
   │  ├─ functions/      所有逻辑
   │  │  ├─ tick.mcfunction  每刻入口：按顺序调 tick/* 各模块（模块内是原顺序，零行为变化）
   │  │  ├─ tick/           life / lobby / kits_a..f / player / world + slow2(每 2 刻) / slow4(每 4 刻)
   │  │  ├─ load / tick  加载与每刻钩子
   │  │  ├─ lobby/       主大厅
   │  │  ├─ kit/         职业定义（info 卡片 / list 列表）
   │  │  ├─ skill/       职业技能（soul/ 魂石）
   │  │  ├─ game/        开局 / 结算 / 重置 / 倒计时 / 突然死亡
   │  │  ├─ player/      接入 / 死亡 / 重生 / 无敌
   │  │  ├─ map/         地图与出生点
   │  │  ├─ summon/      召唤物
   │  │  ├─ music/       音符盒演奏（yu_ai，手动触发）
   │  │  ├─ util/        通用工具
   │  │  └─ debug/       调试命令
   │  ├─ predicates/     随机判定
   │  └─ tags/
   └─ minecraft/tags/functions/   load.json / tick.json
```

## 开发

从 [开发指南](CONTRIBUTING.md)、[工具说明](tools/README.md) 或 [资料索引](ai-content/README.md) 开始。在项目根目录运行 `python tools --help` 可查看命令。

| 位置 | 用途 |
|---|---|
| [src](src/) | 可直接安装的数据包，默认使用低内存地图 |
| [map_sources](map_sources/) | 完整地图模板，更新方式见[构建说明](tools/README.md#地图复原和堆占用对照) |
| [职业表](tools/kits.csv) 和 [地图表](tools/maps.csv) | 编号、分类和随机池 |
| `out/` | 本地 ZIP、报告、临时文件和旧实验，不随仓库分发 |

## 说明

本项目仅供朋友之间自娱自乐，不保证平衡性与兼容性。
