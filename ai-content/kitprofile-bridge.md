# KitProfile 接线说明（数据包 ⇄ 插件）

> 2026-12-31。个性化存档插件 `plugins/KitProfile`，数据包通过**成就**给它递事件。
> 为什么不用 `/kitprofile ...` 命令：插件命令不在原版命令分发器里，`.mcfunction` 调不到。

## 通道

数据包只做一件事：`advancement grant`。插件每 10 刻轮询在线玩家，读到达成的成就就
**先撤销判据再处理**，所以同一个成就可以反复触发。

| 成就 | 数据包在哪触发 | 插件做什么 |
|---|---|---|
| `kitpvp:profile/begin` | `game/start_impl`（开局，`tag=kitpvp.selected` 的人） | 开一局（顺带清掉上次残留的旧局） |
| `kitpvp:profile/life` | `player/on_death`（**只在真正的对局里真正扣命**时） | 重置「按单命」类成就进度 |
| `kitpvp:profile/end` | `game/end_impl`（结算第一行） | 收尾这一局并清内存状态 |
| `kitpvp:profile/ev/<事件>` | 事件发生时由对应技能函数 grant | 累加 `event: <事件>` 的成就进度 |

三个生命周期成就是 `minecraft:impossible` 判据、无 display；事件成就要按下面的步骤新加。

## 加一条成就事件（不改 Java）

1. 定一个事件 id，例如 `puppet_revive`。
2. 新建 `src/data/kitpvp/advancements/profile/ev/puppet_revive.json`：
   ```json
   {"criteria":{"x":{"trigger":"minecraft:impossible"}},"requirements":[["x"]]}
   ```
3. 在触发点 grant（函数里）：
   ```
   advancement grant @s only kitpvp:profile/ev/puppet_revive
   ```
4. `plugins/KitProfile/config.yml` 的 `achievements` 里加一条，`event` 填同一个 id：
   ```yaml
   achievements:
     three_returns:
       name: 谢幕之后
       description: 单局触发三次傀儡复活
       event: puppet_revive
       scope: round      # life / round / lifetime
       target: 3
       rewards: [title.puppet_master]
   ```
5. 重启服务端（插件读配置；**reload 不会重读 config.yml**）。

## 构建

服务器上已装 JDK 17，直接：

```
bash /opt/minecraft/build-kitprofile.sh            # 只编译
bash /opt/minecraft/build-kitprofile.sh --install  # 编译并替换插件 jar
systemctl restart minecraft                        # 插件只能在重启时加载
```
脚本从 `/opt/mc-kitpvp/plugins/KitProfile` 取源码，编译产物在 `/tmp/kitprofile-build/KitProfile.jar`。

## 注意

- `config.yml` 在插件目录里，**线上改动不会被 jar 覆盖**；`profiles.db` 是存档，停服备份。
- 插件内存里记着「谁在局中」，重启后需要重新 `begin`（下一局开局会自动发）。
- 结算时已经离线的玩家收不到 `end`；下次开局 `begin` 会顺带清掉旧局，不会串进度。
