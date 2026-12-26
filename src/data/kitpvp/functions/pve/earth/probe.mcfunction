# 由每名 PVE 战斗玩家在自己的位置调用。
execute as @e[tag=kitpvp.pve_mob,tag=kitpvp.earth_grass,tag=!kitpvp.earth_grass_popped,scores={kitpvp.earth_grass_arm=..0},distance=..1] at @s run function kitpvp:summon/earth_grass_pop
