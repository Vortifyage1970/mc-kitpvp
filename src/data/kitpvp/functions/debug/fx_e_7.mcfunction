# 抽卡演出 7/20（A 小调五声琶音，第一个八度）
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.7 1.26 1
schedule function kitpvp:debug/fx_e_8 2t replace
