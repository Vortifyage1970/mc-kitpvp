# MVP 音乐盒管理

玩家输入 `/musicbox` 打开菜单，点击曲名。也可以直接使用下表中的命令。选中的凯歌在自己取得 PVP 胜利时向全服播放。授权只解锁选项，玩家仍需选曲。

| 曲目 | 玩家命令 | LuckPerms 节点 |
| --- | --- | --- |
| Winning | `/musicbox winning` | 所有人可用 |
| ISOxo - 非人类 | `/musicbox inhuman` | `kitpvp.music.inhuman` |
| 上海アリス幻楽団 - 伊弉諾物質 | `/musicbox izanagi` | `kitpvp.music.izanagi` |
| 非人类（StatTrak™） | `/musicbox stattrak` | `kitpvp.music.stattrak` |

## 个人授权

将 PlayerName 替换为游戏名。游戏中保留开头的斜杠，控制台去掉斜杠。三个节点互相独立，按需执行。

```text
/lp user PlayerName permission set kitpvp.music.inhuman true
/lp user PlayerName permission set kitpvp.music.izanagi true
/lp user PlayerName permission set kitpvp.music.stattrak true
```

## 临时解锁与组奖励

下例分别为个人试用七天和给已有的 arena2 组解锁。

```text
/lp user PlayerName permission settemp kitpvp.music.inhuman true 7d
/lp group arena2 permission set kitpvp.music.izanagi true
/lp group arena2 permission unset kitpvp.music.izanagi
```

## 查询、撤回和恢复继承

```text
/lp user PlayerName permission check kitpvp.music.inhuman
/lp user PlayerName permission unsettemp kitpvp.music.inhuman
/lp user PlayerName permission unset kitpvp.music.inhuman
/lp user PlayerName permission unset kitpvp.music.izanagi
/lp user PlayerName permission unset kitpvp.music.stattrak
```

unset 清除个人设置后仍可能从组继承。需要明确禁用时用 `/lp user PlayerName permission set kitpvp.music.inhuman false`。权限变化后约一秒内刷新，原选择会保留，失去授权时回退至 Winning。无需重启。

## 老玩家与计数

Queen、Vortifyage1970、X__Aether 分别拥有 inhuman、izanagi、stattrak 的兼容授权。它来自 `plugins/KitMusicBox/config.yml` 的 legacy，优先于权限节点。要完全转由 LuckPerms 管理，先授权并让玩家选曲，再移除对应 legacy 条目并重启。保留条目时，单独设为 false 也无法禁用这首曲目。

只有选用 StatTrak 版本获胜才增加计数。可用 `/scoreboard players get PlayerName kitpvp.mvp_count` 查询。用 `/scoreboard players get PlayerName kitpvp.box` 查看在线玩家当前曲目，1 至 4 对应上表顺序。

## 维护

用 `/version KitMusicBox` 和 `/version KitSummonAI` 检查插件。音乐盒回滚见 [插件说明](README.md)。插件安装或移除后须重启服务器，数据包 reload 无法替代重启。


## 沙盒功能 · 私人试听

在开局前的大厅打开 `/musicbox`，点曲目后面的「试听」。未解锁也可试听，试听不会选用曲目或增加计数。StatTrak 与普通版共用音轨。

    /musicbox preview winning
    /musicbox preview inhuman
    /musicbox preview izanagi
    /musicbox stop

同时只能试听一首。重新点另一首会切歌，两次点播间隔至少半秒。离开大厅、开局和结算都会结束试听。试听需要本分支的数据包和装有对应音符函数的 mvpmusic 数据包。
