# 抽卡演出 17/20（A 小调五声琶音，第二个八度）
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.7 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.basedrum master @s ~ ~ ~ 0.28 0.84 1
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 0.15 0.84 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.6 0.6 0.6 0.2 18 force
schedule function kitpvp:debug/fx_e_18 2t replace
