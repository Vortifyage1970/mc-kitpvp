# 过载演出 FX_E 第 7/20 拍
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 0.79 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 1.26 1
execute as @p at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 1.0 2.0 1
execute as @p at @s run particle minecraft:electric_spark ~ ~1 ~ 0.43 0.43 0.43 0.19 17 force
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1.0 0.6 1
execute as @p at @s run title @s actionbar {"text":"$▒░$@*%","color":"green"}
schedule function kitpvp:debug/fx_e_8 1t replace
