# 抽卡演出 14/20（小调五声琶音，高八度）
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 1.5 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.7 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.55 1.78 1
schedule function kitpvp:debug/fx_e_15 2t replace
