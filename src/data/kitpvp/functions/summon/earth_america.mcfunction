# 地球·58 美利坚（原资本家重做）：头是美国国旗（沿用原资本家那串贴图 Value，没换头）
# 皮革是 YMCA 的三色：蓝胸甲 / 红护腿 / 白靴；本体 Silent，靠脚本放歌，不需要原版声音
# 召唤即开始循环播放 YMCA 副歌，本体死亡（守卫 marker 看不到本体）就停
# 10 格内的人会看到与当前小节同步的歌词（actionbar）
# 挨打掉「十万大刀乐」的逻辑保持不变（流水号防叠，见 skill/earth/junk_serial）
summon minecraft:zombie ~ ~ ~ {Tags:["kitpvp.earth_minion","kitpvp.earth_minion_new","kitpvp.earth_america"],CustomName:'{"text":"美利坚","color":"gold"}',CustomNameVisible:1b,Silent:1b,PersistenceRequired:1b,CanPickUpLoot:0b,Health:20.0f,HandItems:[{},{}],ArmorItems:[{id:"minecraft:leather_boots",Count:1b,tag:{display:{color:16777215}}},{id:"minecraft:leather_leggings",Count:1b,tag:{display:{color:11674164}}},{id:"minecraft:leather_chestplate",Count:1b,tag:{display:{color:736657}}},{id:"minecraft:player_head",Count:1b,tag:{SkullOwner:{Id:[I;274637347,623131056,-199205630,435873489],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvY2JiNDg2ODFhMjc5N2I1OGQ1ZDgyZjA4ZDBkMzI1OTVlYThjOTQwYzNjZjE4OTUzNzk2MzNkZmMwMTZhOGU3ZCJ9fX0="}]}}}}]}
summon minecraft:marker ~ ~ ~ {Tags:["kitpvp.earth_america_guard"]}
scoreboard players set @e[tag=kitpvp.earth_america] kitpvp.cap_prev 2000
scoreboard players set @e[tag=kitpvp.earth_america] kitpvp.usa_t 0
