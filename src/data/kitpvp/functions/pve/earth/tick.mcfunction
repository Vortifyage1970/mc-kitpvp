# 受伤分裂由 tick/earth_grass 处理。这里只补战斗玩家贴身触发。
execute if entity @e[tag=kitpvp.earth_grass,tag=kitpvp.pve_mob] as @a[tag=kitpvp.pve_fighting] at @s run function kitpvp:pve/earth/probe
execute if score #arena_hackers kitpvp.game matches 1.. run function kitpvp:pve/earth/hacker
execute if entity @e[tag=kitpvp.li_pig,x=984,y=39,z=984,dx=39,dy=31,dz=33] run function kitpvp:pve/earth/pigs
execute unless entity @e[tag=kitpvp.li_pig,x=984,y=39,z=984,dx=39,dy=31,dz=33] run scoreboard players set #arena_pig kitpvp.game 0
execute unless entity @e[tag=kitpvp.li_pig,x=984,y=39,z=984,dx=39,dy=31,dz=33] run scoreboard players set #arena_apoc kitpvp.game 0
