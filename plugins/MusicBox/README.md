# KitMusicBox

Paper 1.20.1，Java 17。构建时将 paper-api、adventure-api、adventure-key、examination-api 和 examination-string 放进 lib 目录。

    javac --release 17 -encoding UTF-8 -proc:none -cp "lib/*" -d classes MusicBox.java
    jar cf MusicBox.jar -C classes . plugin.yml config.yml

将 MusicBox.jar 放进服务器 plugins 目录，并同步数据包 game/end_impl 和 music/box 目录。继续使用原来的 mvpmusic 音乐包。重启后用 /musicbox 选择获胜时播放的凯歌。选择保存在玩家数据中。

## 权限

Winning 默认开放。三个附加权限互相独立，下面的 PlayerName 替换为实际玩家名。

    /lp user PlayerName permission set kitpvp.music.inhuman true
    /lp user PlayerName permission set kitpvp.music.izanagi true
    /lp user PlayerName permission set kitpvp.music.stattrak true

StatTrak 对应带计数的非人类。只有选用该版本获胜时才增加 kitpvp.mvp_count。撤销权限后最多 20 刻切回 Winning，恢复权限后可恢复之前的选择。

plugins/KitMusicBox/config.yml 的 legacy 是额外授权和首次默认曲目。迁移老玩家时先用 LuckPerms 授权，让玩家选择一次，再删除对应配置并重启。保留 legacy 时单独撤销 LuckPerms 权限不会取消该曲目。

## 回滚

停服后移走 MusicBox.jar，恢复原 game/end_impl.mcfunction 并移走 music/box 目录，重启。保留玩家数据和 kitpvp.mvp_count。若只部署数据包，未设置 kitpvp.box 分数时按原有三名玩家的曲目结算。
