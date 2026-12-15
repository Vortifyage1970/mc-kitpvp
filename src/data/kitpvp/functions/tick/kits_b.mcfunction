# 手持快照只在对应职业存在时更新。已投出的药水仍独立清理。
execute if entity @a[scores={kitpvp.kit=12},limit=1] run function kitpvp:tick/alchemist

# 掉进虚空的喷溅药水（只认本职业的共用标记）
kill @e[type=minecraft:potion,nbt={Item:{tag:{KitAlchemistPotion:1b}}},y=-100,dy=100]

execute if entity @a[scores={kitpvp.kit=35},limit=1] run function kitpvp:tick/tainted_alchemist
kill @e[type=minecraft:potion,nbt={Item:{tag:{KitTaintedPotion:1b}}},y=-100,dy=100]
kill @e[type=minecraft:potion,nbt={Item:{tag:{KitTaintedElixir:1b}}},y=-100,dy=100]

execute if entity @a[scores={kitpvp.kit=36},limit=1] run function kitpvp:tick/chaos_alchemist
kill @e[type=minecraft:potion,nbt={Item:{tag:{KitChaosPotion:1b}}},y=-100,dy=100]
kill @e[type=minecraft:potion,nbt={Item:{tag:{KitChaosElixir:1b}}},y=-100,dy=100]

# ===== 里·驯兽师（kit 30）=====
# 技能组 1（cd 15 秒）与技能组 2（cd2 60 秒）各自是"整组共享冷却"：用掉任意一枚，整组收走，冷却走完补满。
# 骷髅 / 恼鬼 / 烈焰人蛋与魂石共用同一统计，所以每枚蛋各配一对 used/last（last 无条件推进），
# 再由 spawn_* 用蛋的 EntityTag 确认"这次真的是本职业的蛋"（见 04 §五）。
# 冷却走完补满整套（自愈式，同太阳 / 药剂师）；#state 守卫避免在大厅里反复发蛋

# ===== 混沌纵火狂（kit 37）=====
# 使用入口：投蛋后以载体（鸡）位置召暴徒；使用侧在 cast 里自己起 10 秒补货冷却
# ⚠ 必须带 at @s：cast 里按「距执行位置 16 格内找载体」定位，漏了 at @s 就是在世界原点找，
#    结果既召错位置（退回玩家脚下），又清不掉落在地上的载体鸡
execute as @a[scores={kitpvp.kit=37,kitpvp.alive=1},tag=!kitpvp.spectator] at @s if score @s kitpvp.carson_used > @s kitpvp.carson_last run function kitpvp:skill/chaos_arsonist/cast
# 载体鸡兜底：cast 之后无条件清一遍，任何没被认领的载体都不会留到下一拍（同 地球）
kill @e[type=minecraft:chicken,tag=kitpvp.carson_token]
# 自爆节拍：每 1-2 秒随机点一只场上的暴徒自爆（全场共用一条时钟；没暴徒时只空转重置）
execute if score #carson_boom kitpvp.game matches 0.. run scoreboard players remove #carson_boom kitpvp.game 1
execute if score #carson_boom kitpvp.game matches ..0 run function kitpvp:skill/chaos_arsonist/boom_clock
