# 地球·75 龙蛋：头顶龙蛋的僵尸，挨一下就像末影人一样闪现到 6–12 格外的随机落点
# 末影人的瞬移是 Java 里写死的，这里用 传送音效 + 传送粒子 + spreadplayers 模拟"结果"
# 跳走时本体照常挨打掉血，没有无敌帧；落地后会响第二声，两头都能听见
summon minecraft:zombie ~ ~ ~ {Tags:["kitpvp.earth_minion","kitpvp.earth_minion_new","kitpvp.earth_dragonegg"],CustomName:'{"text":"龙蛋","color":"dark_purple"}',CustomNameVisible:1b,PersistenceRequired:1b,CanPickUpLoot:0b,Health:20.0f,Attributes:[{Name:"minecraft:generic.max_health",Base:20.0}],HandItems:[{},{}],ArmorItems:[{},{},{},{id:"minecraft:dragon_egg",Count:1b}]}
scoreboard players set @e[tag=kitpvp.earth_dragonegg] kitpvp.dg_cd 0
