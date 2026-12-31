function kitpvp:skill/neptune/voice
scoreboard players set @s kitpvp.np_need 24
scoreboard players set @s kitpvp.np_time 240
tag @s add kitpvp.np_source
execute if entity @s[tag=kitpvp.pve_fighting] run effect give @e[tag=kitpvp.pve_mob] minecraft:levitation 12 1 true
execute unless entity @s[tag=kitpvp.in_pve] run effect give @a[tag=kitpvp.selected,tag=!kitpvp.np_source,tag=!kitpvp.spectator,tag=!kitpvp.in_pve,tag=!kitpvp.in_lobby,gamemode=survival,scores={kitpvp.alive=1}] minecraft:levitation 12 1 true
execute unless entity @s[tag=kitpvp.in_pve] at @a[tag=kitpvp.selected,tag=!kitpvp.np_source,tag=!kitpvp.spectator,tag=!kitpvp.in_pve,tag=!kitpvp.in_lobby,gamemode=survival,scores={kitpvp.alive=1}] run function kitpvp:fx/lift
execute if entity @s[tag=kitpvp.pve_fighting] at @e[tag=kitpvp.pve_mob,limit=8,sort=nearest] run particle minecraft:splash ~ ~0.2 ~ 0.36 0.32 0.36 0.05 6 normal
execute if score #state kitpvp.game matches 1 unless entity @s[tag=kitpvp.in_pve] as @e[type=wolf,tag=!kitpvp.pve_mob,tag=!kitpvp.wave_unit,tag=!kitpvp.invincible] if data entity @s Health unless predicate kitpvp:combat_summon if data entity @s Owner run effect give @s minecraft:levitation 12 1 true
execute if score #state kitpvp.game matches 1 unless entity @s[tag=kitpvp.in_pve] as @e[type=!player,type=!armor_stand,tag=!kitpvp.pve_mob,tag=!kitpvp.wave_unit,tag=!kitpvp.invincible] if data entity @s Health if predicate kitpvp:combat_summon run effect give @s minecraft:levitation 12 1 true
tag @s remove kitpvp.np_source
function kitpvp:skill/neptune/load_gun
tellraw @s {"text":"伊比利亚手炮 · 把烟花放到副手，按住右键装填，再右键开火","color":"aqua"}
playsound minecraft:entity.wither.shoot player @a[distance=..48] ~ ~ ~ 0.7 0.6
execute at @s run function kitpvp:fx/tide
execute at @s run particle minecraft:wax_on ~ ~1 ~ 0.36 0.32 0.36 0.05 9 normal
