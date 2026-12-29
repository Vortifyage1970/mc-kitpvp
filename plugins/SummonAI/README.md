# KitSummonAI

适用于本仓库的 Paper 1.20.1 服务器。将 SummonAI.jar 放入 plugins 后重启服务端。数据包 reload 不会加载插件。停服移除 JAR 即可回滚。

默认只处理正在竞技场战斗的玩家。每 10 刻扫描玩家附近的指定召唤物，优先维持可见的现有目标，否则寻找 16 格内最近的可见波次怪。波次怪和附属实体不作为友军。没有 AI、没有有效归属、无法主动攻击的实体不会获得新的攻击动作。普通伤害和弹射物有友伤保护，数据包自行执行的范围技能不归插件管。

可在 plugins/KitSummonAI/config.yml 中设 pvp: true 并重启。默认关闭。对战时依次优先保护主人、反击自身攻击者、攻击敌方玩家、攻击敌方召唤物。受击记忆持续 3 秒，追击要求目标可见。空闲超过 8 格或离主人超过 24 格时尝试寻路返回，炮台不跟随。不会主动传送。

数据包用 kitpvp.owned 标记已绑定的召唤物，kitpvp.uid0 至 kitpvp.uid3 保存主人 UUID 的四个整数。子代通过 util/inherit_owner 和 util/bind_owner 继承归属。已绑定的主人离线后不会按队伍重新认主。未绑定的单位沿用驯服关系或队伍。保留原版队伍以兼容原版 AI 和插件停用时的行为。

构建需要 JDK 17+。将对应版本 paper-api、adventure-api、adventure-key 放在 lib 目录，在本目录运行下列命令。

    javac --release 17 -proc:none -cp "lib/*" -d classes SummonAI.java
    jar cf SummonAI.jar -C classes . plugin.yml config.yml
