# 抽卡演出 6/20（A 小调五声琶音，第一个八度）
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 0.84 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.7 1.12 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.55 2.0 1
schedule function kitpvp:debug/fx_e_7 2t replace
