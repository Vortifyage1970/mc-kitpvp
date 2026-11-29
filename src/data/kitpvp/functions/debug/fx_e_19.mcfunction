# 抽卡演出 19/20（A 小调五声琶音，第二个八度）
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.85 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.7 1.68 1
schedule function kitpvp:debug/fx_e_20 2t replace
