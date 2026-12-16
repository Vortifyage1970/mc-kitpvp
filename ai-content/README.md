# 开发资料索引

本项目运行在 Minecraft Java 1.20.1。部署目录是 [src](../src/)，职业与地图编号查 [kits.csv](../tools/kits.csv) 和 [maps.csv](../tools/maps.csv)。生成文件修改方式见 [开发指南](../CONTRIBUTING.md)。

## 按任务选读

| 任务 | 对应资料 |
|---|---|
| 确认语法 | [00 版本约定](00-version.md)、[02 命令参考](02-available-functions-1.20.1.md) |
| 查找函数 | [01 自动生成的文件索引](01-file-structure.md)，也可直接搜索 src |
| 了解设计 | [03 项目设计](03-project-spec.md)、[04 已知问题和经验](04-hazards-reminder.md) |
| 编写技能 | [05 实现范式](05-skill-patterns.md)、[06 职业设计和进度](06-kit-registry.md) |
| 查询状态 | [07 计分板和标签](07-objective-tags.md)、[逐玩家计数同步](../src/data/kitpvp/functions/player/sync_usage.mcfunction) |

## 当前实现

- 新职业通过 `tools/new_kit.py` 注册，随机池与装备分发由 CSV 生成。旧文档中手改分发和随机池的步骤已过时。
- 地图模板原件放在 [map_sources](../map_sources/)。更新后执行 `python tools build --install`。复原时先放置地图，再清理掉落物。
- `game/start`、`game/end` 检查回合状态。`game/reset` 在安排补扫前取消旧任务。
- 切换职业时先释放 HUD 槽位，再同步技能计数。`tick/slow2` 空服跳过，独立实体的计时和清理留在每刻函数中。

## 历史资料

[上次交接和审查](archive/reviews/)记录当时的状态。[1.12.2 资料](archive/v112/)用于查旧版设计。[文案报告快照](archive/reports/)保留旧版行号。查当前文案请运行 `python tools text`，报告写到 `out/reports/`。

`tools/ai.py` 默认读本页、00 和 03。可在终端助手中用 `/read ai-content/05-skill-patterns.md` 补充资料。设置环境变量 `KITPVP_AI_CONTEXT=full` 可加载本目录顶层所有 Markdown。历史资料仅按路径手动读取。
