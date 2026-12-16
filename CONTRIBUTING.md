# 参与开发

在仓库根目录使用 Python 3.10+。查看 [项目概览](README.md)、[资料索引](ai-content/README.md) 和 [工具说明](tools/README.md)。数据包运行于 Minecraft Java 1.20.1。

## 修改入口

| 想改什么 | 修改及生成方式 |
|---|---|
| 新职业 | `python tools/new_kit.py --help` 查看参数。脚手架会更新菜单、职业表并运行检查。补齐装备与技能后再检查。 |
| 职业编号和池顺序 | 编辑 [kits.csv](tools/kits.csv)，运行 `python tools/kit_registry.py --write`，同步菜单与职业文件。 |
| 地图编号、出生点数、复原范围 | 编辑 [maps.csv](tools/maps.csv)，运行 `python tools/map_registry.py --write`。地图目录内维护出生点与复原逻辑，另同步菜单。 |
| 地图模板 | 编辑 [map_sources](map_sources/) 与 restore 中生成区以外的命令，运行 `python tools build --install`。 |
| 召唤物、刷怪蛋、实体标签 | 运行 `python tools/gen_cleanup.py`，核对清理范围和装饰保护。 |
| 新队伍 | 修改 `tools/gen_team_files.py` 的 FAMILIES 并运行 `python tools/gen_team_files.py --write`，同步 load 和 soul/earth_step。 |
| 新增或删除函数 | `python tools index` 刷新文件索引。 |
| 职业卡片 | 先确认卡片是否由 `tools/gen_cards.py` 维护。生成后检查差异，保留手写卡片。 |

## 按改动选择验证

- 文档、工具和输出目录调整时，验证相关路径、命令和输出。
- 数据包逻辑改动先用 `python tools check` 检查引用、计分板、清场和生成文件。
- 改职业、回合或 tick 调度时，可用 `python tools test` 运行隔离服核心回归。涉及地图复原时加 `--maps`。
- 改地图生成逻辑时，用 `python tools build --check` 比对生成结果和 src。需要测压缩包时先构建，再执行 `python tools test --maps --lowmem`。

## 代码约定（摘要）

- 1.20.1 红线：没有 `return` / `tick` / `random` 命令，没有宏，没有函数参数，物品用旧版 NBT 写法。
- `matches` 只吃字面量与范围，**不要写逗号列表**（会让整份函数加载失败）。
- 统计判据写法：`minecraft.used:minecraft.<物品>`，**冒号形式在函数里不合法**。
- 每刻车道（`tick/kits_*`）保持精简，能放 `slow2` / `slow4` 就别放每刻。
- 新技能优先照 `05-skill-patterns.md` 里的现成范式（`dispatch` / `cast` / `fire` 三段式等）。

## 分支与上线

功能改动在独立分支提交，按可回滚的范围拆分。合并前记录相关检查结果。`git push origin main` 只更新 GitHub。`git push deploy main` 会同步 src 并触发正式服重载，可能重置对局。纯文档和工具改动无需重载。

需要回退时，按从新到旧的顺序执行 `git revert <提交>`，检查后再推送相应远端。Git 不管理 out 下的本地文件。
