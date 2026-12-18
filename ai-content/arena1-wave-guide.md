# 竞技场 I · 编波参考

编号沿用[地球随机池](../src/data/kitpvp/functions/skill/earth/random.mcfunction)。名称链接到召唤函数，描述摘自[职业登记表](06-kit-registry.md)。末列仅供设计参考。

## 手建模板

[世界结构备份](../map_sources/trial_arena1-0c3011d3.nbt)来自 world/generated/kitpvp/structures/trial_arena1.nbt，未覆盖数据包。模板 48³，非空气方块范围 X 0–23、Y 0–10、Z 0–17，无附带实体。局部坐标从模板原点起算，不能直接加到 1000,1000，世界原点尚未确认。

![局部平面图](arena1-plan.svg)

图中 A–E 仅为参考点，脚下 Y=2，Y=3–5 为空。站位取格中心，X 和 Z 各加 0.5。图中青色含台阶，未验证寻路。旧入口 (19.5,3,19.5) 在建筑范围外，模板未提供脚下地面。不要直接覆盖旧模板。

## 农民起义领袖

两版都有力量 II 和速度 I。按首领死亡过关时，建议只跟踪本次召出的首领，避免小兵或玩家自己的领袖干扰判定。

- [里农夫版](../src/data/kitpvp/functions/summon/tainted_farmer_leader.mcfunction)有 100 血，钻石锄和钻石胸甲。
- [农夫魂石版](../src/data/kitpvp/functions/summon/soul_farm_leader.mcfunction)有 20 血。

## 生灵索引

|编号|生灵|原有行为和装备|设计提醒|
|---:|---|---|---|
|0|[阴兵](../src/data/kitpvp/functions/summon/earth_ghost_minion.mcfunction)|隐身 + 抗性提升（各 20 秒，到期自动解除）的锁链头骷髅|隐身期间难找|
|1|[炮台](../src/data/kitpvp/functions/summon/earth_turret.mcfunction)|原地不动的弓骷髅（力量 I 冲击 I）|固定射击点|
|2|[iLsacuL](../src/data/kitpvp/functions/summon/earth_ilsacul.mcfunction)|20 血的猪；参与李朱俊泽的 12 秒循环，复制体保留地球召唤队伍|会复制，明确是否计入|
|3|[Sheepass](../src/data/kitpvp/functions/summon/earth_sheep.mcfunction)|普通羊；每 10 秒给 20 格内玩家 20 秒反胃|辅助单位|
|4|[板砖哥](../src/data/kitpvp/functions/summon/earth_brick_knockback.mcfunction)|砖块头 + 击退 X 板砖的骷髅|注意击出边界|
|5|[板砖哥](../src/data/kitpvp/functions/summon/earth_brick_fire.mcfunction)|砖块头 + 火焰附加 II 板砖的骷髅|近战灼烧|
|6|[斧头哥](../src/data/kitpvp/functions/summon/earth_axe.mcfunction)|南瓜头 + 金斧，生命上限 25|近战|
|7|[护林员](../src/data/kitpvp/functions/summon/earth_forester.mcfunction)|树叶头 + 木锄|近战|
|8|[宇航员](../src/data/kitpvp/functions/summon/earth_astronaut.mcfunction)|白色染色玻璃头，跳跃提升 X + 缓降|留升空净空|
|9|[大炸弹](../src/data/kitpvp/functions/summon/earth_big_bomb.mcfunction)|0.5 秒后爆炸，半径 2|提前预警，按引爆或时间结束|
|10|[跟踪炸弹](../src/data/kitpvp/functions/summon/earth_tracker_bomb.mcfunction)|隐形小僵尸骑着已点燃 6 秒的苦力怕，移速 0.40|按时间结束，检查骑手|
|11|[MC石头](../src/data/kitpvp/functions/summon/earth_stone.mcfunction)|石头头 + 石头，缓慢 IV + 抗性提升 III|高抗性|
|12|[发射器](../src/data/kitpvp/functions/summon/earth_dispenser.mcfunction)|发射器头 + 弓|远程|
|13|[农民](../src/data/kitpvp/functions/summon/earth_farmer.mcfunction)|皮革头盔 + 皮革胸甲 + 木锄|近战|
|14|[超凡升天](../src/data/kitpvp/functions/summon/earth_ascend.mcfunction)|玻璃头 + 两手玻璃；3 秒后漂浮 V 15 秒，再 15 秒后清除|会自行消失|
|15|[水星](../src/data/kitpvp/functions/summon/earth_mercury.mcfunction)|青色皮革甲 + 石剑，移速 +0.2，本体 10 血|高速近战|
|16|[扰动者](../src/data/kitpvp/functions/summon/earth_disruptor.mcfunction)|侦测器头 + 红火把；每 3 秒对 11 格内玩家施加 3 秒反胃，并随机播一条噪音（128 选 1）|辅助干扰|
|17|[渔夫](../src/data/kitpvp/functions/summon/earth_fisher1.mcfunction)|溺尸骑海豚（三叉戟 + 海晶灯头），本体 15 血|区分骑手与坐骑|
|18|[渔夫](../src/data/kitpvp/functions/summon/earth_fisher2.mcfunction)|溺尸骑海龟（三叉戟 + 海晶砖块头），本体 15 血|区分骑手与坐骑|
|19|[船夫](../src/data/kitpvp/functions/summon/earth_boatman_wet.mcfunction)|湿海绵头 + 木铲的僵尸，坐竹筏；坐在筏上时抗性提升 V|先验证下船方式|
|20|[黑客](../src/data/kitpvp/functions/summon/earth_hacker.mcfunction)|玩家头颅 + 纯黑皮革全身 + 活塞；死掉时全场播报|留意全场播报|
|21|[随从](../src/data/kitpvp/functions/summon/earth_retainer.mcfunction)|管珊瑚块头的小僵尸（25 血）骑悦灵（10 血），小僵尸一死悦灵跟着消失|以骑手为准|
|22|[可疑草丛](../src/data/kitpvp/functions/summon/earth_grass.mcfunction)|树叶片头、隐身、移速 -30%、20 血；被打到或敌人贴脸即爆成两只 8 血小僵尸|明确分裂体是否计入|
|23|[秦始皇](../src/data/kitpvp/functions/summon/earth_qin.mcfunction)|金块头 + 金甲 + 金剑、本体 10 血，骑 15 血北极熊|区分骑手与坐骑|
|24|[靶子](../src/data/kitpvp/functions/summon/earth_target.mcfunction)|双手各持一把弓、头戴标靶的僵尸（活靶）|活靶|
|25|[Dominion](../src/data/kitpvp/functions/summon/earth_dominion.mcfunction)|黑皮僵尸 + 红树根头颅；**只在出场时放一次**黑色烟花（原来是每 2 秒一次）|出场特效|
|26|[召集者](../src/data/kitpvp/functions/summon/earth_gatherer.mcfunction)|南瓜头僵尸 + 山羊角；出场吹号，把 50 格内自己的召唤物拉到身边；本体 25 血|依赖召唤归属|
|27|[佩（补水兵）](../src/data/kitpvp/functions/summon/earth_hydrator.mcfunction)|法国旗头颅僵尸，深蓝 / 白 / 红皮革；死亡时脚下灌一格水并喊「补水啦」；常驻速度 II|恢复水源|
|28|[矿车](../src/data/kitpvp/functions/summon/earth_minecart_pick.mcfunction)|隐形无敌蠹虫驮着橡木船，移速 +100%（属性修饰符）、虚弱 X；40 秒后连船带蠹虫自毁|无敌，不计入全灭|
|29|[泄密者](../src/data/kitpvp/functions/summon/earth_leaker.mcfunction)|每 15 秒随机点名一名泄密者当「事故责任人」（还有活着的才播报）|检查播报范围|
|30|[门槛哥](../src/data/kitpvp/functions/summon/earth_threshold.mcfunction)|死后在原地立一扇深色橡木门（上下半截一起放）|恢复门方块|
|31|[滑冰者](../src/data/kitpvp/functions/summon/earth_skater.mcfunction)|蓝冰头 + 冰霜行者靴，脚下持续铺细雪（5 刻一格），常驻缓慢 I|恢复细雪|
|32|[火车头](../src/data/kitpvp/functions/summon/earth_atrain.mcfunction)|速度 II 的僵尸，头戴闪长岩楼梯，击退抗性 100%（打不退）|抗击退|
|33|[讲解石](../src/data/kitpvp/functions/summon/earth_explainer.mcfunction)|滴水石块当头的无 AI 僵尸（不出声）；挨任何一次伤害就当场「退服」（播原版退服消息后消失）|受击消失，不依赖击杀事件|
|34|[野猪骑士](../src/data/kitpvp/functions/summon/earth_hogrider.mcfunction)|戴 hog-rider 头的僵尸骑 15 血小疣猪兽（离开下界 15 秒坐骑自然僵尸化；打死坐骑只把人颠下来）；头颅兼防白天自燃|区分骑手与坐骑|

## 单波笔记模板

以下仅供复制记录。

    波次名
    预警和出生位置
    生灵编号、数量、批次间隔
    下一波触发条件
    剩余敌人及地形怎么处理
