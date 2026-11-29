# 抽卡演出 6/20（小调五声琶音，低八度）
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.7 0.67 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.55 1.19 1
schedule function kitpvp:debug/fx_e_7 2t replace
