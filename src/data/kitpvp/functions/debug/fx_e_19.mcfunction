# 抽卡演出 19/20（小调五声琶音，高八度）
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 1.5 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.7 1.0 1
schedule function kitpvp:debug/fx_e_20 2t replace
