# 过载演出 FX_G 第 17/24 拍
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 1.0 1.0 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.54 0.54 0.54 0.37 20 force
execute as @p at @s run title @s actionbar {"text":"▒░&#","color":"light_purple"}
schedule function kitpvp:debug/fx_g_18 1t replace
