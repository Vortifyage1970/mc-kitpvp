# ===== 药剂师（kit 12）=====
# 技能组 1：四瓶喷溅药剂，投出任意一瓶就收走整套并进 30 秒冷却，冷却走完补满一套。
# 技能组 2：四瓶饮用式秘药，每条命只能用其中一瓶，用过即锁到死亡（player/after_death 解锁补满）。
# 喷溅药水在本服有多个来源（纵火狂燃烧瓶、本职业），used:splash_potion 只能当粗筛：
# 用"上一刻手持哪一种"的 tag + 分数快照分流，last 的推进无条件（见 05 §12）。
tag @a remove kitpvp.hold_pa_prev
tag @a[tag=kitpvp.hold_pa] add kitpvp.hold_pa_prev
tag @a[scores={kitpvp.kit=12}] remove kitpvp.hold_pa
# 主手或副手拿着都算（剑在主手时右键用的是副手药水）
execute as @a[scores={kitpvp.kit=12}] if data entity @s SelectedItem.tag.KitAlchemistPotion run tag @s add kitpvp.hold_pa
execute as @a[scores={kitpvp.kit=12}] if data entity @s Inventory[{Slot:40b,tag:{KitAlchemistPotion:1b}}] run tag @s add kitpvp.hold_pa
execute as @a[scores={kitpvp.kit=12}] run scoreboard players operation @s kitpvp.pa_type_prev = @s kitpvp.pa_type
scoreboard players set @a[scores={kitpvp.kit=12}] kitpvp.pa_type 0
execute as @a[scores={kitpvp.kit=12}] if data entity @s SelectedItem.tag.KitAlchemistSpeed run scoreboard players set @s kitpvp.pa_type 1
execute as @a[scores={kitpvp.kit=12}] if data entity @s SelectedItem.tag.KitAlchemistRegen run scoreboard players set @s kitpvp.pa_type 2
execute as @a[scores={kitpvp.kit=12}] if data entity @s SelectedItem.tag.KitAlchemistJump run scoreboard players set @s kitpvp.pa_type 3
execute as @a[scores={kitpvp.kit=12}] if data entity @s SelectedItem.tag.KitAlchemistInvis run scoreboard players set @s kitpvp.pa_type 4
execute as @a[scores={kitpvp.kit=12,kitpvp.pa_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitAlchemistSpeed:1b}}] run scoreboard players set @s kitpvp.pa_type 1
execute as @a[scores={kitpvp.kit=12,kitpvp.pa_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitAlchemistRegen:1b}}] run scoreboard players set @s kitpvp.pa_type 2
execute as @a[scores={kitpvp.kit=12,kitpvp.pa_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitAlchemistJump:1b}}] run scoreboard players set @s kitpvp.pa_type 3
execute as @a[scores={kitpvp.kit=12,kitpvp.pa_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitAlchemistInvis:1b}}] run scoreboard players set @s kitpvp.pa_type 4
execute as @a[scores={kitpvp.kit=12,kitpvp.alive=1},tag=!kitpvp.spectator] if score @s kitpvp.alchemist_used > @s kitpvp.alchemist_last run function kitpvp:skill/alchemist/cast

tag @a remove kitpvp.hold_pa_drink_prev
tag @a[tag=kitpvp.hold_pa_drink] add kitpvp.hold_pa_drink_prev
tag @a[scores={kitpvp.kit=12}] remove kitpvp.hold_pa_drink
execute as @a[scores={kitpvp.kit=12}] if data entity @s SelectedItem.tag.KitAlchemistElixir run tag @s add kitpvp.hold_pa_drink
execute as @a[scores={kitpvp.kit=12}] if data entity @s Inventory[{Slot:40b,tag:{KitAlchemistElixir:1b}}] run tag @s add kitpvp.hold_pa_drink
execute as @a[scores={kitpvp.kit=12}] run scoreboard players operation @s kitpvp.pa_drink_type_prev = @s kitpvp.pa_drink_type
scoreboard players set @a[scores={kitpvp.kit=12}] kitpvp.pa_drink_type 0
execute as @a[scores={kitpvp.kit=12}] if data entity @s SelectedItem.tag.KitAlchemistFireRes run scoreboard players set @s kitpvp.pa_drink_type 1
execute as @a[scores={kitpvp.kit=12}] if data entity @s SelectedItem.tag.KitAlchemistStrength run scoreboard players set @s kitpvp.pa_drink_type 2
execute as @a[scores={kitpvp.kit=12}] if data entity @s SelectedItem.tag.KitAlchemistSlowFall run scoreboard players set @s kitpvp.pa_drink_type 3
execute as @a[scores={kitpvp.kit=12}] if data entity @s SelectedItem.tag.KitAlchemistTurtle run scoreboard players set @s kitpvp.pa_drink_type 4
execute as @a[scores={kitpvp.kit=12,kitpvp.pa_drink_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitAlchemistFireRes:1b}}] run scoreboard players set @s kitpvp.pa_drink_type 1
execute as @a[scores={kitpvp.kit=12,kitpvp.pa_drink_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitAlchemistStrength:1b}}] run scoreboard players set @s kitpvp.pa_drink_type 2
execute as @a[scores={kitpvp.kit=12,kitpvp.pa_drink_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitAlchemistSlowFall:1b}}] run scoreboard players set @s kitpvp.pa_drink_type 3
execute as @a[scores={kitpvp.kit=12,kitpvp.pa_drink_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitAlchemistTurtle:1b}}] run scoreboard players set @s kitpvp.pa_drink_type 4
execute as @a[scores={kitpvp.kit=12,kitpvp.alive=1},tag=!kitpvp.spectator] if score @s kitpvp.alchemist_drink_used > @s kitpvp.alchemist_drink_last run function kitpvp:skill/alchemist/elixir_cast

# 掉进虚空的喷溅药水（只认本职业的共用标记）
kill @e[type=minecraft:potion,nbt={Item:{tag:{KitAlchemistPotion:1b}}},y=-100,dy=100]
# 冷却走完补满一套；#state 守卫同太阳，避免在大厅里反复发药

# ===== 里·药剂师（kit 35）=====
tag @a remove kitpvp.hold_ta_prev
tag @a[tag=kitpvp.hold_ta] add kitpvp.hold_ta_prev
tag @a[scores={kitpvp.kit=35}] remove kitpvp.hold_ta
execute as @a[scores={kitpvp.kit=35}] if data entity @s SelectedItem.tag.KitTaintedPotion run tag @s add kitpvp.hold_ta
execute as @a[scores={kitpvp.kit=35}] if data entity @s Inventory[{Slot:40b,tag:{KitTaintedPotion:1b}}] run tag @s add kitpvp.hold_ta
execute as @a[scores={kitpvp.kit=35}] run scoreboard players operation @s kitpvp.ta_type_prev = @s kitpvp.ta_type
scoreboard players set @a[scores={kitpvp.kit=35}] kitpvp.ta_type 0
execute as @a[scores={kitpvp.kit=35}] if data entity @s SelectedItem.tag.KitTaintedWeak run scoreboard players set @s kitpvp.ta_type 1
execute as @a[scores={kitpvp.kit=35}] if data entity @s SelectedItem.tag.KitTaintedSlow run scoreboard players set @s kitpvp.ta_type 2
execute as @a[scores={kitpvp.kit=35}] if data entity @s SelectedItem.tag.KitTaintedHurt run scoreboard players set @s kitpvp.ta_type 3
execute as @a[scores={kitpvp.kit=35,kitpvp.ta_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitTaintedWeak:1b}}] run scoreboard players set @s kitpvp.ta_type 1
execute as @a[scores={kitpvp.kit=35,kitpvp.ta_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitTaintedSlow:1b}}] run scoreboard players set @s kitpvp.ta_type 2
execute as @a[scores={kitpvp.kit=35,kitpvp.ta_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitTaintedHurt:1b}}] run scoreboard players set @s kitpvp.ta_type 3
execute as @a[scores={kitpvp.kit=35,kitpvp.alive=1},tag=!kitpvp.spectator] if score @s kitpvp.tal_used > @s kitpvp.tal_last run function kitpvp:skill/tainted_alchemist/cast

tag @a remove kitpvp.hold_ta_drink_prev
tag @a[tag=kitpvp.hold_ta_drink] add kitpvp.hold_ta_drink_prev
tag @a[scores={kitpvp.kit=35}] remove kitpvp.hold_ta_drink
execute as @a[scores={kitpvp.kit=35}] if data entity @s SelectedItem.tag.KitTaintedElixir run tag @s add kitpvp.hold_ta_drink
execute as @a[scores={kitpvp.kit=35}] if data entity @s Inventory[{Slot:40b,tag:{KitTaintedElixir:1b}}] run tag @s add kitpvp.hold_ta_drink
execute as @a[scores={kitpvp.kit=35}] run scoreboard players operation @s kitpvp.ta_elixir_type_prev = @s kitpvp.ta_elixir_type
scoreboard players set @a[scores={kitpvp.kit=35}] kitpvp.ta_elixir_type 0
execute as @a[scores={kitpvp.kit=35}] if data entity @s SelectedItem.tag.KitTaintedPoison run scoreboard players set @s kitpvp.ta_elixir_type 1
execute as @a[scores={kitpvp.kit=35}] if data entity @s SelectedItem.tag.KitTaintedWither run scoreboard players set @s kitpvp.ta_elixir_type 2
execute as @a[scores={kitpvp.kit=35}] if data entity @s SelectedItem.tag.KitTaintedJump run scoreboard players set @s kitpvp.ta_elixir_type 3
execute as @a[scores={kitpvp.kit=35,kitpvp.ta_elixir_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitTaintedPoison:1b}}] run scoreboard players set @s kitpvp.ta_elixir_type 1
execute as @a[scores={kitpvp.kit=35,kitpvp.ta_elixir_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitTaintedWither:1b}}] run scoreboard players set @s kitpvp.ta_elixir_type 2
execute as @a[scores={kitpvp.kit=35,kitpvp.ta_elixir_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitTaintedJump:1b}}] run scoreboard players set @s kitpvp.ta_elixir_type 3
execute as @a[scores={kitpvp.kit=35,kitpvp.alive=1},tag=!kitpvp.spectator] if score @s kitpvp.tal_elixir_used > @s kitpvp.tal_elixir_last run function kitpvp:skill/tainted_alchemist/elixir_cast
kill @e[type=minecraft:potion,nbt={Item:{tag:{KitTaintedPotion:1b}}},y=-100,dy=100]
kill @e[type=minecraft:potion,nbt={Item:{tag:{KitTaintedElixir:1b}}},y=-100,dy=100]

# ===== 混沌·药剂师（kit 36）=====
tag @a remove kitpvp.hold_ca_prev
tag @a[tag=kitpvp.hold_ca] add kitpvp.hold_ca_prev
tag @a[scores={kitpvp.kit=36}] remove kitpvp.hold_ca
execute as @a[scores={kitpvp.kit=36}] if data entity @s SelectedItem.tag.KitChaosPotion run tag @s add kitpvp.hold_ca
execute as @a[scores={kitpvp.kit=36}] if data entity @s Inventory[{Slot:40b,tag:{KitChaosPotion:1b}}] run tag @s add kitpvp.hold_ca
execute as @a[scores={kitpvp.kit=36}] run scoreboard players operation @s kitpvp.ca_type_prev = @s kitpvp.ca_type
scoreboard players set @a[scores={kitpvp.kit=36}] kitpvp.ca_type 0
execute as @a[scores={kitpvp.kit=36}] if data entity @s SelectedItem.tag.KitChaosIpecac run scoreboard players set @s kitpvp.ca_type 1
execute as @a[scores={kitpvp.kit=36}] if data entity @s SelectedItem.tag.KitChaosRelaxant run scoreboard players set @s kitpvp.ca_type 2
execute as @a[scores={kitpvp.kit=36}] if data entity @s SelectedItem.tag.KitChaosAdrenaline run scoreboard players set @s kitpvp.ca_type 3
execute as @a[scores={kitpvp.kit=36,kitpvp.ca_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitChaosIpecac:1b}}] run scoreboard players set @s kitpvp.ca_type 1
execute as @a[scores={kitpvp.kit=36,kitpvp.ca_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitChaosRelaxant:1b}}] run scoreboard players set @s kitpvp.ca_type 2
execute as @a[scores={kitpvp.kit=36,kitpvp.ca_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitChaosAdrenaline:1b}}] run scoreboard players set @s kitpvp.ca_type 3
execute as @a[scores={kitpvp.kit=36,kitpvp.alive=1},tag=!kitpvp.spectator] if score @s kitpvp.cal_used > @s kitpvp.cal_last run function kitpvp:skill/chaos_alchemist/cast

tag @a remove kitpvp.hold_ca_drink_prev
tag @a[tag=kitpvp.hold_ca_drink] add kitpvp.hold_ca_drink_prev
tag @a[scores={kitpvp.kit=36}] remove kitpvp.hold_ca_drink
execute as @a[scores={kitpvp.kit=36}] if data entity @s SelectedItem.tag.KitChaosElixir run tag @s add kitpvp.hold_ca_drink
execute as @a[scores={kitpvp.kit=36}] if data entity @s Inventory[{Slot:40b,tag:{KitChaosElixir:1b}}] run tag @s add kitpvp.hold_ca_drink
execute as @a[scores={kitpvp.kit=36}] run scoreboard players operation @s kitpvp.ca_elixir_type_prev = @s kitpvp.ca_elixir_type
scoreboard players set @a[scores={kitpvp.kit=36}] kitpvp.ca_elixir_type 0
execute as @a[scores={kitpvp.kit=36}] if data entity @s SelectedItem.tag.KitChaosAmphetamine run scoreboard players set @s kitpvp.ca_elixir_type 1
execute as @a[scores={kitpvp.kit=36}] if data entity @s SelectedItem.tag.KitChaosAnodyne run scoreboard players set @s kitpvp.ca_elixir_type 2
execute as @a[scores={kitpvp.kit=36}] if data entity @s SelectedItem.tag.KitChaosSomatropin run scoreboard players set @s kitpvp.ca_elixir_type 3
execute as @a[scores={kitpvp.kit=36,kitpvp.ca_elixir_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitChaosAmphetamine:1b}}] run scoreboard players set @s kitpvp.ca_elixir_type 1
execute as @a[scores={kitpvp.kit=36,kitpvp.ca_elixir_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitChaosAnodyne:1b}}] run scoreboard players set @s kitpvp.ca_elixir_type 2
execute as @a[scores={kitpvp.kit=36,kitpvp.ca_elixir_type=0}] if data entity @s Inventory[{Slot:40b,tag:{KitChaosSomatropin:1b}}] run scoreboard players set @s kitpvp.ca_elixir_type 3
execute as @a[scores={kitpvp.kit=36,kitpvp.alive=1},tag=!kitpvp.spectator] if score @s kitpvp.cal_elixir_used > @s kitpvp.cal_elixir_last run function kitpvp:skill/chaos_alchemist/elixir_cast
kill @e[type=minecraft:potion,nbt={Item:{tag:{KitChaosPotion:1b}}},y=-100,dy=100]
kill @e[type=minecraft:potion,nbt={Item:{tag:{KitChaosElixir:1b}}},y=-100,dy=100]

# ===== 里·驯兽师（kit 30）=====
# 技能组 1（cd 15 秒）与技能组 2（cd2 60 秒）各自是"整组共享冷却"：用掉任意一枚，整组收走，冷却走完补满。
# 骷髅 / 恼鬼 / 烈焰人蛋与魂石共用同一统计，所以每枚蛋各配一对 used/last（last 无条件推进），
# 再由 spawn_* 用蛋的 EntityTag 确认"这次真的是本职业的蛋"（见 04 §五）。
# 冷却走完补满整套（自愈式，同太阳 / 药剂师）；#state 守卫避免在大厅里反复发蛋

# ===== 混沌·纵火狂（kit 37）=====
# 使用入口：投蛋后以载体（鸡）位置召暴徒；使用侧在 cast 里自己起 10 秒补货冷却
# ⚠ 必须带 at @s：cast 里按「距执行位置 16 格内找载体」定位，漏了 at @s 就是在世界原点找，
#    结果既召错位置（退回玩家脚下），又清不掉落在地上的载体鸡
execute as @a[scores={kitpvp.kit=37,kitpvp.alive=1},tag=!kitpvp.spectator] at @s if score @s kitpvp.carson_used > @s kitpvp.carson_last run function kitpvp:skill/chaos_arsonist/cast
# 载体鸡兜底：cast 之后无条件清一遍，任何没被认领的载体都不会留到下一拍（同 地球）
kill @e[type=minecraft:chicken,tag=kitpvp.carson_token]
# 自爆节拍：每 1-2 秒随机点一只场上的暴徒自爆（全场共用一条时钟；没暴徒时只空转重置）
execute if score #carson_boom kitpvp.game matches 0.. run scoreboard players remove #carson_boom kitpvp.game 1
execute if score #carson_boom kitpvp.game matches ..0 run function kitpvp:skill/chaos_arsonist/boom_clock
