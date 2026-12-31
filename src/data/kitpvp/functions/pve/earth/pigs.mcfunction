# 同步 60/120/240 刻节奏，独立计时，不启动全服的李朱俊泽事件。
scoreboard players add #arena_pig kitpvp.game 1
execute if score #arena_pig kitpvp.game matches 60 as @e[tag=kitpvp.li_pig,x=984,y=39,z=984,dx=39,dy=31,dz=33] at @s run function kitpvp:summon/li_pig_copy
execute if score #arena_pig kitpvp.game matches 100 at @e[tag=kitpvp.li_pig,x=984,y=39,z=984,dx=39,dy=31,dz=33] run particle minecraft:flame ~ ~0.9 ~ 0.36 0.32 0.36 0.05 4 normal
execute if score #arena_pig kitpvp.game matches 120 as @e[tag=kitpvp.li_pig,x=984,y=39,z=984,dx=39,dy=31,dz=33] at @s run function kitpvp:skill/li_zhujunze/boom5
execute if score #arena_pig kitpvp.game matches 240.. store result score #arena_count kitpvp.game if entity @e[tag=kitpvp.li_pig,tag=!kitpvp.soul_li_pig,x=984,y=39,z=984,dx=39,dy=31,dz=33]
execute if score #arena_pig kitpvp.game matches 240.. if score #arena_count kitpvp.game matches 14.. run scoreboard players set #arena_apoc kitpvp.game 1
execute if score #arena_pig kitpvp.game matches 240.. run scoreboard players set #arena_pig kitpvp.game 0
execute if score #arena_apoc kitpvp.game matches 1 as @e[tag=kitpvp.li_pig,tag=!kitpvp.soul_li_pig,x=984,y=39,z=984,dx=39,dy=31,dz=33] at @s run function kitpvp:skill/li_zhujunze/boom8
