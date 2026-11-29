# 老虎机·密 8/20
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.65 0.67 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.5 0.75 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.32 0.5 1
execute as @p at @s run particle minecraft:firework ~ ~1 ~ 1.15 1.15 1.15 0.25 27 force
execute as @p at @s run particle minecraft:glow ~ ~1 ~ 0.87 0.87 0.87 0.24 63 force
execute as @p at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 1.01 1.01 1.01 0.44 56 force
execute as @p at @s run particle minecraft:explosion_emitter ~ ~1 ~ 0.1 0.1 0.1 0.1 1 force
schedule function kitpvp:debug/fx_e_9 1t replace
