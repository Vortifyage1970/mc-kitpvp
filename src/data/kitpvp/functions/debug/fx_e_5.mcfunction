# 抽卡演出 5/20（小调五声琶音，低八度）
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 0.89 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.7 0.59 1
execute as @p at @s run playsound minecraft:block.note_block.basedrum master @s ~ ~ ~ 0.28 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 0.12 0.5 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.6 0.6 0.6 0.2 18 force
schedule function kitpvp:debug/fx_e_6 2t replace
