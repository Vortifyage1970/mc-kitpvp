# 十连 B-3/10
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 0.67 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.8 1.33 1
execute as @p at @s run playsound minecraft:block.note_block.guitar master @s ~ ~ ~ 0.7 0.67 1
execute as @p at @s run playsound minecraft:block.note_block.basedrum master @s ~ ~ ~ 0.5 0.5 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 1.0 1.0 1.0 0.5 60 force
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 1.0 1.0 1.0 0.4 50 force
execute as @p at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.7 0.7 0.7 0.6 40 force
execute as @p at @s run particle minecraft:explosion_emitter ~ ~1 ~ 0.1 0.1 0.1 0.1 1 force
schedule function kitpvp:debug/fx_t_20 4t replace
