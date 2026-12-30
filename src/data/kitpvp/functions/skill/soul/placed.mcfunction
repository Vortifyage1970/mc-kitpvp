# 在这次方块交互结束时消费落点，避免下一位玩家先认领。原统计轮询保留作兜底。
advancement revoke @s only kitpvp:player/soul_placed
execute if entity @s[tag=kitpvp.selected,tag=!kitpvp.spectator,scores={kitpvp.alive=1}] if score @s kitpvp.soul_carson_used > @s kitpvp.soul_carson_last at @s run function kitpvp:skill/soul/use_carson
execute if entity @s[tag=kitpvp.selected,tag=!kitpvp.spectator,scores={kitpvp.alive=1}] if score @s kitpvp.soul_farm_used > @s kitpvp.soul_farm_last at @s run function kitpvp:skill/soul/use_farm
execute if entity @s[tag=kitpvp.selected,tag=!kitpvp.spectator,scores={kitpvp.alive=1}] if score @s kitpvp.soul_earth_used > @s kitpvp.soul_earth_last at @s run function kitpvp:skill/soul/use_earth
execute if entity @s[tag=kitpvp.selected,tag=!kitpvp.spectator,scores={kitpvp.alive=1}] if score @s kitpvp.soul_li_used > @s kitpvp.soul_li_last at @s run function kitpvp:skill/soul/use_li
execute if entity @s[tag=kitpvp.selected,tag=!kitpvp.spectator,scores={kitpvp.alive=1}] if score @s kitpvp.soul_venus_used > @s kitpvp.soul_venus_last at @s run function kitpvp:skill/soul/use_venus
execute if entity @s[tag=kitpvp.selected,tag=!kitpvp.spectator,scores={kitpvp.alive=1}] if score @s kitpvp.soul_tamer_used > @s kitpvp.soul_tamer_last at @s run function kitpvp:skill/soul/use_tamer
execute if entity @s[tag=kitpvp.selected,tag=!kitpvp.spectator,scores={kitpvp.alive=1}] if score @s kitpvp.soul_sun_used > @s kitpvp.soul_sun_last at @s run function kitpvp:skill/soul/use_sun
