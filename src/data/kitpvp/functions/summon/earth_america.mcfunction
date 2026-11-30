# 地球·58 美利坚（原资本家）：头顶美国国旗（白底红旗条 + 蓝顶角，用旗帜当帽子），
# 一身 YMCA 配色的皮革（蓝胸甲 / 红护腿 / 白靴），存活期间循环播放 YMCA 副歌，
# 10 格内的人能看到歌词（actionbar），每挨一次打掉一张「十万大刀乐」。
# 死亡判定走脚下守卫 marker（尸体帧在 1.20.1 抓不到，木星踩过的坑）
summon minecraft:zombie ~ ~ ~ {Tags:["kitpvp.earth_minion","kitpvp.earth_minion_new","kitpvp.earth_america"],CustomName:'{"text":"美利坚","color":"gold"}',CustomNameVisible:1b,Silent:1b,PersistenceRequired:1b,CanPickUpLoot:0b,Health:20.0f,HandItems:[{},{}],ArmorItems:[{id:"minecraft:leather_boots",Count:1b,tag:{display:{color:16777215}}},{id:"minecraft:leather_leggings",Count:1b,tag:{display:{color:11674164}}},{id:"minecraft:leather_chestplate",Count:1b,tag:{display:{color:736657}}},{id:"minecraft:white_banner",Count:1b,tag:{BlockEntityTag:{Base:0,Patterns:[{Pattern:"minecraft:small_stripes",Color:14},{Pattern:"minecraft:square_top_left",Color:11}]}}}]}
summon minecraft:marker ~ ~ ~ {Tags:["kitpvp.earth_america_guard"]}
scoreboard players set @e[tag=kitpvp.earth_america] kitpvp.cap_prev 2000
scoreboard players set @e[tag=kitpvp.earth_america] kitpvp.usa_t 0
