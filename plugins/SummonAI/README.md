# KitSummonAI

适用于本仓库的 Paper 1.20.1 服务器。将 SummonAI.jar 放入 plugins 后重启服务端。数据包 reload 不会加载插件。停服移除 JAR 即可回滚。

默认只处理正在竞技场战斗的玩家。每 10 刻扫描玩家附近的指定召唤物，优先维持可见的现有目标，否则寻找 16 格内最近的可见波次怪。波次怪和附属实体不作为友军。没有 AI、没有有效归属、无法主动攻击的实体不会获得新的攻击动作。普通伤害和弹射物有友伤保护，数据包自行执行的范围技能不归插件管。

可在 plugins/KitSummonAI/config.yml 中设 pvp: true 并重启。默认关闭。对战时依次优先保护主人、反击自身攻击者、攻击敌方玩家、攻击敌方召唤物。受击记忆持续 3 秒，追击要求目标可见。空闲超过 8 格或离主人超过 24 格时尝试寻路返回，炮台不跟随。不会主动传送。

数据包用 kitpvp.owned 标记已绑定的召唤物，kitpvp.uid0 至 kitpvp.uid3 保存主人 UUID 的四个整数。子代通过 util/inherit_owner 和 util/bind_owner 继承归属。已绑定的主人离线后不会按队伍重新认主。未绑定的单位沿用驯服关系或队伍。保留原版队伍以兼容原版 AI 和插件停用时的行为。

构建需要 JDK 17+。将对应版本 paper-api、adventure-api、adventure-key 放在 lib 目录，在本目录运行下列命令。

    javac --release 17 -proc:none -cp "lib/*" -d classes SummonAI.java
    jar cf SummonAI.jar -C classes . plugin.yml config.yml

## 竞技场阵营与回滚

默认开启 `pve-markers: true`。参战玩家每半秒看到 16 格内最近的至多 12 个可见标记。青绿色菱形表示友方召唤物，橙色感叹号提示汉堡兽或 iLscauL。普通波次怪、隐形单位没有标记。标记由客户端粒子组成，粒子设置可能影响显示。不会修改名称、发光或队伍。旧配置无需补字段，关闭时设置 `pve-markers: false` 并重启。

数据包在绑定时记录 kitpvp.pve_ally，子代和瞬爆实体继承阵营。主人死亡或离场后仍保留友伤保护，地图还原时清理。波次怪优先按敌方处理。iLscauL 不参加插件索敌，也不会被插件选为目标。汉堡兽是例外，能攻击召唤者和队友。

更新时成对替换数据包和插件，再重启。回滚时同样恢复两者的上一版，保留原有 config.yml。验收时用两人组队，检查跟踪炸弹在主人阵亡前后能伤怪、不伤队友，傀儡师能复活，重开后没有上局召唤物。
