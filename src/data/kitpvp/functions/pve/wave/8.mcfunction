# 第 8 波
tellraw @a [{"text":"[尸潮] ","color":"red","bold":true},{"text":"第 8 波：首领","color":"yellow"}]
scoreboard players set #pve_type kitpvp.game 9
function kitpvp:pve/spawn_one
scoreboard players set #pve_type kitpvp.game 5
function kitpvp:pve/spawn_one
function kitpvp:pve/spawn_one
scoreboard players set #pve_type kitpvp.game 2
function kitpvp:pve/spawn_one
function kitpvp:pve/spawn_one
function kitpvp:pve/spawn_one
execute as @a[tag=kitpvp.in_pve] at @s run playsound minecraft:entity.wither.spawn master @s ~ ~ ~ 0.5 1.6
