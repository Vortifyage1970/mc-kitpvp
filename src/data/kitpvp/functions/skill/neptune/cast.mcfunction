scoreboard players set @s kitpvp.np_need 24
scoreboard players set @s kitpvp.np_time 240
scoreboard players set @s kitpvp.np_load 0
tag @s add kitpvp.np_source
execute if entity @s[tag=kitpvp.pve_fighting] run effect give @e[tag=kitpvp.pve_mob] minecraft:levitation 12 1 true
execute unless entity @s[tag=kitpvp.in_pve] run effect give @a[tag=kitpvp.selected,tag=!kitpvp.np_source,tag=!kitpvp.spectator,tag=!kitpvp.in_pve,tag=!kitpvp.in_lobby,gamemode=survival,scores={kitpvp.alive=1}] minecraft:levitation 12 1 true
tag @s remove kitpvp.np_source
function kitpvp:skill/neptune/load_gun
tellraw @s {"text":"大型手炮 · 右键发射，手持空炮潜行 0.6 秒装填","color":"aqua"}
playsound minecraft:entity.wither.shoot player @a[distance=..48] ~ ~ ~ 0.7 0.6
