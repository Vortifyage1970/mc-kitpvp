tellraw @a [{"text":"◆　","color":"light_purple"},{"text":"坐杀博徒 · 收束","color":"gray","bold":true},{"text":"　◆","color":"light_purple"}]
playsound minecraft:block.beacon.deactivate master @s ~ ~ ~ 0.6 1.2
execute as @s run function kitpvp:music/all_my_people/stop
execute as @s run function kitpvp:music/all_my_people/lyric/stop
tag @s remove kitpvp.ench_domain
scoreboard players set @s kitpvp.ench_domain_t 0
effect clear @s minecraft:regeneration
effect clear @s minecraft:speed
effect clear @s minecraft:haste
