# 抽卡演出 16/20（小调五声琶音，高八度）
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.7 1.33 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.55 1.19 1
execute as @p at @s run playsound minecraft:block.note_block.snare master @s ~ ~ ~ 0.28 0.5 1
execute as @p at @s run particle minecraft:end_rod ~ ~1 ~ 0.4 0.4 0.4 0.2 8 force
schedule function kitpvp:debug/fx_e_17 2t replace
