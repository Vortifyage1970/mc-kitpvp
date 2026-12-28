scoreboard players remove @a[scores={kitpvp.ur_sound=1..}] kitpvp.ur_sound 1
execute as @e[type=minecraft:snowball,nbt={Item:{tag:{KitFrost:1b}}}] at @s run function kitpvp:skill/uranus/snow
execute as @e[type=minecraft:bee,tag=kitpvp.frost_drone] at @s run function kitpvp:skill/uranus/drone
execute if score #state kitpvp.game matches 1 as @a[tag=kitpvp.selected,tag=!kitpvp.in_pve,gamemode=survival,tag=!kitpvp.respawn_pending,scores={kitpvp.kit=73,kitpvp.alive=1}] at @s run function kitpvp:skill/uranus/stock
execute as @a[tag=kitpvp.pve_fighting,scores={kitpvp.kit=73,kitpvp.alive=1}] at @s run function kitpvp:skill/uranus/stock
