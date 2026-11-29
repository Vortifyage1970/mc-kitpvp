# 抽卡演出 2/20（A 小调五声琶音，第一个八度）
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 1.0 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.7 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.55 1.12 1
schedule function kitpvp:debug/fx_e_3 2t replace
