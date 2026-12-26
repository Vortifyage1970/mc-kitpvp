# 同步 60/120/240 刻节奏，独立计时，不启动全服的李朱俊泽事件。
scoreboard players add #arena_pig kitpvp.game 1
execute if score #arena_pig kitpvp.game matches 60 as @e[tag=kitpvp.pve_mob,tag=kitpvp.li_pig] at @s run function kitpvp:summon/li_pig_copy
execute if score #arena_pig kitpvp.game matches 120 as @e[tag=kitpvp.pve_mob,tag=kitpvp.li_pig] at @s run function kitpvp:skill/li_zhujunze/boom5
execute if score #arena_pig kitpvp.game matches 240.. store result score #arena_count kitpvp.game if entity @e[tag=kitpvp.pve_mob,tag=kitpvp.li_pig]
execute if score #arena_pig kitpvp.game matches 240.. if score #arena_count kitpvp.game matches 14.. run scoreboard players set #arena_apoc kitpvp.game 1
execute if score #arena_pig kitpvp.game matches 240.. run scoreboard players set #arena_pig kitpvp.game 0
execute if score #arena_apoc kitpvp.game matches 1 as @e[tag=kitpvp.pve_mob,tag=kitpvp.li_pig] at @s run function kitpvp:skill/li_zhujunze/boom8
