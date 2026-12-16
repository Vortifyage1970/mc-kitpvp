# 开发工具

在仓库根目录运行 `python tools --help`。常用工具只依赖 Python 3.10+ 标准库。统一入口为 `tools/__main__.py`。构建和报告分别调用 `build_lowmem.py`、`text_report.py`，各脚本也可直接运行。

| 命令 | 用途与副作用 |
|---|---|
| `python tools check` | 校验队伍映射，再运行 check.py，不改写数据包 |
| `python tools test` | 在临时世界验证职业、HUD、独立实体、冷却和回合切换 |
| `python tools test --maps` | 额外检查九张地图复原、掉落物、挂饰和堆占用 |
| `python tools build` | 从完整模板生成 `out/kitpvp-lowmem.zip`，不修改 src |
| `python tools build --full` | 生成 `out/kitpvp-full.zip` |
| `python tools build --check` | 比对当前低内存模板，不写 ZIP |
| `python tools build --install` | 更新 src 中的地图模板和生成区，同时打包 |
| `python tools index` | 重建 [文件索引](../ai-content/01-file-structure.md) |
| `python tools text` | 从当前数据包生成 `out/reports/` 下的 Markdown 和 CSV |

`python tools test --lowmem` 读取已有低内存 ZIP，可与 `--maps` 组合。默认测试读取 src。`build`、`check` 和 `test` 不互相触发，也不推送或部署。

## 一、静态检查

| 脚本 | 作用 |
|---|---|
| `check.py` | 一次性体检：函数引用断链、`tellraw`/`title` 内联 JSON、`place template` 模板是否存在、`summon` 单实体参数、`scoreboard objectives` 判据合法性、清场覆盖、1.20.1 已删物品 id、注释统计……**任何一条 FAIL 都不要提交** |
| `invariants.py` | `check.py` 的实现主体（不变量 + 规则），被 `check.py` 调用；单独跑也能看细节 |

常见失败的含义：

- `函数引用断链` —— 拼错函数名，或删了文件没删调用。
- `行内 JSON 解析失败` —— `tellraw` 少个括号/引号，**整份 function 会静默不加载**。
- `place template 模板不存在` —— `structures/` 里没有对应 `.nbt`。
- `criterion 不合法` —— 写成 `minecraft.used:minecraft:minecraft:xxx`（前缀重复）。

## 二、无头服测试

在 PowerShell 配置本地测试环境，路径换成实际安装位置。

```powershell
$env:MC_TEST_SERVER = 'D:\mc-test-server'
$env:MC_JAVA = 'C:\path\to\java.exe'
python tools test
```

`bench_restore.py` 只复制测试目录中的 server.jar 和已接受许可的 eula.txt。在 `out/tmp/` 创建临时超平坦世界，随机端口只监听本机，完成后自动关服并移除临时世界。地图堆占用测试另需同一 JDK 的 jcmd。

`smoke.py` 是另一条手动调试路径，会同步数据包到指定的测试服并执行 reload。只对独立测试服使用。需要配置 RCON，参数见 `rcon.py`。传 `--keep` 可保留测试服供手动检查。

### 地图复原和堆占用对照

完整模板在 [map_sources](../map_sources/)。默认部署 src。更新模板后使用 `python tools build --install`，可用 `--check` 核对。需要完整地图版本时用 `--full`。同一世界只安装其中一个版本。

构建时只处理完整的 48³ 单调色板无实体模板。按 8×8 列找顶部连续至少 8 层的纯空气，保留底层。把这些空气的复原移到对应 place template 之前的 fill 指令，保留所有非空气记录、缺失格、容器数据、原有拼块顺序和源文件。低内存版必须走整张图的 restore，单独放置一个压缩后的模板不能清除这些位置。

测试先检查大厅、结算、强制重置和过期回调，再依次加载九张图，在豪宅、地球做重复复原和额外箱子掉物回归。豪宅、矿井、沙漠每次复原后等至少 120 游戏刻，检查挂饰数量和对应掉落物。比较最后一张图释放强加载、等待 6 秒后的 post-GC 数字与 reload 后的数字。强制 GC 只用于临时服测量，数值不代表进程总内存或线上峰值。命令旁的秒数包含本地通信耗时，不能当作 MSPT。测试没有真人玩家，不能覆盖真实存档内的区块卸载时序。

## 三、生成器

| 脚本 | 什么时候跑 |
|---|---|
| `gen_cleanup.py` | **动过 `summon` / 刷怪蛋 / 运行期 `tag @e add`** → 重新生成 `game/reset_entities.mcfunction`（清场白名单）。漏跑 = 跨局残留 |
| `gen_structure.py` | 增删文件后 → 刷新 `ai-content/01-file-structure.md` |
| `gen_cards.py` | 重建脚本管理的卡片并运行高亮处理。核对手写卡片的差异。 |
| `gen_lobby.py` | 改大厅菜单 / 按钮 |
| `gen_chaos.py` | 改混沌武器池 |
| `gen_rumbling_lyrics.py` | 改音乐（火星地鸣）歌词时间轴 |
| `gen_team_files.py` | 默认校验队伍映射，`--write` 更新 team_index 和 team_join |
| `gen_lyrics.py` | 从 lyrics 生成歌曲歌词时间轴 |
| `gen_soul_potions.py` | 生成魂石药剂相关函数 |

## 四、查资料 / 查故障

| 脚本 | 作用 |
|---|---|
| `scan_logs.py` | 读 `latest.log`，把 `Failed to load function ... Whilst parsing command on line N` 摘出来——**function 静默不加载时第一个跑它** |
| `rcon.py` | 直连测试服发命令：`python tools/rcon.py "reload" "function kitpvp:load"` |
| `nbt_tool.py` | 结构模板（`.nbt`）无损读写：`roundtrip` 自证、`strip-entities` 清实体、`emit-paintings` 导出画 |
| `nbt_info.py` | 批量看模板的 `size` / 方块数 / 调色板 / 实体数 |
| `scan_mca_commands.py` | **1.12.2** 存档 region 扫描（命令方块 / 箱子 / 告示牌） |
| `scan_120.py` | **1.20.1** 存档 region 扫描（`block_entities`；1.20 没有 `Level` 包装，用旧扫描器会一无所获） |
| `find_text.py` | 在 region 里按文本搜（找某个职业名/提示语在哪个命令方块里） |
| `maintenance/normalize_noise.py` | 规范 `skill/sun/noise/` 的 128 条干扰文案 |
| `maintenance/scaffold.py` | 新建数据包骨架（已存在则不覆盖） |
| `maps.csv` 和 `map_registry.py` | slot 留空表示已退役，x/z 是清扫起点，dx/dz 为含端点的坐标差，spawns 为出生点数。编辑后运行 `python tools/map_registry.py --write` 和 `python tools/check.py`。 |
| `kits.csv` 和 `kit_registry.py` | 行顺序决定分发顺序，global_slot 是全池下标，slot 是分类池下标（无分类池时留空）。下标从零连续编号。通过 new_kit.py 新增职业，手改表后运行 `python tools/kit_registry.py --write`，再运行 `python tools/check.py` 校验菜单和生成结果 |
| `new_kit.py` | 新建职业时生成所有需要改的文件骨架 |
| `audit_refill.py` | 审计"补货型冷却"的两条不变量（使用侧写 cd、补货在慢拍且在使用之后） |
| `highlight_cards.py` | 对生成和手写职业卡片做数值高亮 |
| `ai.py` | 可选终端助手，按需读取[开发资料](../ai-content/README.md) |

---

## 五、本地输出和归档

- `out/kitpvp-lowmem.zip` 和 `out/kitpvp-full.zip` 保持原路径。`out/reports/` 放文案报告，`out/ai/` 放助手草稿，`out/tmp/` 放临时测试世界。
- 已整理过的工作区在 `out/history/pre-p26/` 保留旧实验、脚本和旧版产物，清单为 `out/history/pre-p26.csv`。`backups/` 和 `bsave/` 保持原位。上述内容只在本地存在，不能把整个 out 视为可安全清空的缓存。
- 如需恢复某个旧脚本，在清单中查原名，检查脚本内的绝对路径、导入和写入目标，再将它及相应依赖复制回 out 下的原相对位置。先确认目标不存在。旧脚本不参与日常构建。
- `ai.py` 需要 `pip install openai rich python-dotenv prompt_toolkit`。默认上下文和扩展方式见[资料索引](../ai-content/README.md)。模型回复保存在 `out/ai/_last_reply.md`，不会自动覆盖 src。
- `maintenance/` 收纳低频维护工具。旧命令 `python tools/scaffold.py` 和 `python tools/normalize_noise.py` 分别改为 `python tools/maintenance/scaffold.py` 和 `python tools/maintenance/normalize_noise.py`。
