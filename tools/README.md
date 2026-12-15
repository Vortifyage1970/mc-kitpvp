# 开发工具

这些脚本把「改数据包 → 自检 → 行为回归 → 上线」串起来。**改完代码至少跑 `check.py`**，提交前建议连 `smoke.py` 一起跑。

只依赖 Python 3.10+ 标准库；`ai.py` 例外，需要 `pip install openai rich python-dotenv`。

```
python tools/check.py
python tools/smoke.py
```

---

## 一、必跑：静态体检

| 脚本 | 作用 |
|---|---|
| `check.py` | 一次性体检：函数引用断链、`tellraw`/`title` 内联 JSON、`place template` 模板是否存在、`summon` 单实体参数、`scoreboard objectives` 判据合法性、清场覆盖、1.20.1 已删物品 id、注释统计……**任何一条 FAIL 都不要提交** |
| `invariants.py` | `check.py` 的实现主体（不变量 + 规则），被 `check.py` 调用；单独跑也能看细节 |

常见失败的含义：

- `函数引用断链` —— 拼错函数名，或删了文件没删调用。
- `行内 JSON 解析失败` —— `tellraw` 少个括号/引号，**整份 function 会静默不加载**。
- `place template 模板不存在` —— `structures/` 里没有对应 `.nbt`。
- `criterion 不合法` —— 写成 `minecraft.used:minecraft:minecraft:xxx`（前缀重复）。

## 二、提交前：行为回归

| 脚本 | 作用 |
|---|---|
| `smoke.py` | 把 `src` 同步到本地测试服 → `reload` → 跑一遍所有入口 + 每个职业选择一次 → 断言没有 `Failed to load function` / `Unknown function` |

需要一台**独立的** vanilla 1.20.1 服务端（不要拿生产服用）：

```
set MC_TEST_SERVER=D:\mc-test-server
set MC_JAVA=C:\path\to\java.exe
python tools/smoke.py            # 跑完自动关服
python tools/smoke.py --keep     # 跑完不关，方便继续手测
```

测试服的 `server.properties` 需要开 RCON（默认连 `127.0.0.1:25578`，密码 `testpw`；可用 `MC_RCON_HOST/PORT/PASS` 覆盖）。

### 地图复原和堆占用对照

在仓库根目录执行。使用与 smoke 相同的 `MC_TEST_SERVER`、`MC_JAVA`，需要已接受 EULA 的原版 1.20.1 服务端，以及带 jcmd 的 JDK（默认 G1）。测试只复制 server.jar 和 eula.txt，在 out 下创建临时超平坦世界，端口随机且仅监听本机。每次运行后关服并移除临时世界。

```powershell
python tools/bench_restore.py
python tools/build_lowmem.py
python tools/bench_restore.py --lowmem
```

默认测试和部署使用 src 中的低内存版。完整模板保存在 map_sources/。更新地图时修改完整模板和 restore 中生成区以外的命令，再运行 `python tools/build_lowmem.py --install` 更新 src，使用 `--check` 校验。无参数生成 out/kitpvp-lowmem.zip 供 --lowmem 测试，使用 --full 生成 out/kitpvp-full.zip 供回退。只安装一个版本。每条新增 fill 最多 3008 格。

构建时只处理完整的 48³ 单调色板无实体模板。按 8×8 列找顶部连续至少 8 层的纯空气，保留底层。把这些空气的复原移到对应 place template 之前的 fill 指令，保留所有非空气记录、缺失格、容器数据、原有拼块顺序和源文件。低内存版必须走整张图的 restore，单独放置一个压缩后的模板不能清除这些位置。

测试先检查大厅、结算、强制重置和过期回调，再依次加载九张图，在豪宅、地球做重复复原和额外箱子掉物回归。豪宅、矿井、沙漠每次复原后等至少 120 游戏刻，检查挂饰数量和对应掉落物。比较最后一张图释放强加载、等待 6 秒后的 post-GC 数字与 reload 后的数字。强制 GC 只用于临时服测量，数值不代表进程总内存或线上峰值。命令旁的秒数包含本地通信耗时，不能当作 MSPT。测试没有真人玩家，不能覆盖真实存档内的区块卸载时序。

## 三、生成器（改了对应内容就要重跑）

| 脚本 | 什么时候跑 |
|---|---|
| `gen_cleanup.py` | **动过 `summon` / 刷怪蛋 / 运行期 `tag @e add`** → 重新生成 `game/reset_entities.mcfunction`（清场白名单）。漏跑 = 跨局残留 |
| `gen_structure.py` | 增删文件后 → 刷新 `ai-content/01-file-structure.md` |
| `gen_cards.py` | 改职业数值 / 装备后 → 重新生成 `kit/info/*.mcfunction` 卡片（**别手改卡片**） |
| `gen_lobby.py` | 改大厅菜单 / 按钮 |
| `gen_chaos.py` | 改混沌武器池 |
| `gen_rumbling_lyrics.py` | 改音乐（火星地鸣）歌词时间轴 |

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
| `normalize_noise.py` | 规范 `skill/sun/noise/` 的 128 条干扰文案 |
| `scaffold.py` | 新建数据包骨架（已存在则不覆盖） |
| `maps.csv` 和 `map_registry.py` | slot 留空表示已退役，x/z 是清扫起点，dx/dz 为含端点的坐标差，spawns 为出生点数。编辑后运行 `python tools/map_registry.py --write` 和 `python tools/check.py`。 |
| `kits.csv` 和 `kit_registry.py` | 行顺序决定分发顺序，global_slot 是全池下标，slot 是分类池下标（无分类池时留空）。下标从零连续编号。通过 new_kit.py 新增职业，手改表后运行 `python tools/kit_registry.py --write`，再运行 `python tools/check.py` 校验菜单和生成结果 |
| `new_kit.py` | 新建职业时生成所有需要改的文件骨架 |
| `audit_refill.py` | 审计"补货型冷却"的两条不变量（使用侧写 cd、补货在慢拍且在使用之后） |
| `highlight_cards.py` | 把 `06-kit-registry.md` 里未完成/待办高亮 |
| `ai.py` | 把 `ai-content/` 当上下文喂给模型的 CLI（可选，需要额外依赖） |

---

## 五、目录约定

| 目录 | 入库 | 说明 |
|---|---|---|
| `src/` | ✅ | 数据包本体，**唯一事实来源** |
| `tools/` | ✅ | 上面这些脚本 |
| `ai-content/` | ✅ | 约束文档（`00`–`07`）、注册表、历史 1.12.2 资料 |
| `out/` | ❌ | 一次性的调试/生成脚本与导出数据，不入库 |
| `balance/` | ❌ | 平衡性试算的临时文件 |
| `.env` / `.venv/` | ❌ | 本地环境 |

`ai-content/` 里以 `_` 开头的都是原始导出数据（JSON/TXT），不入库；正式文档都入库。
