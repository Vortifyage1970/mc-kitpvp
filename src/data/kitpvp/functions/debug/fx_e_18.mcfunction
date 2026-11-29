# 过载演出 FX_E 第 18/20 拍
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 0.6 0.6 0.6 0.33 20 force
execute as @p at @s run title @s actionbar {"text":"@░▓&$=+*","color":"yellow"}
schedule function kitpvp:debug/fx_e_19 1t replace
