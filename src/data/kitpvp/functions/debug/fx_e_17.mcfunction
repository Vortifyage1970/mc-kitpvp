# 过载演出 FX_E 第 17/20 拍
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 1.26 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:entity.firework_rocket.twinkle master @s ~ ~ ~ 1.0 1.26 1
execute as @p at @s run particle minecraft:note ~ ~1 ~ 0.8 0.8 0.8 0.39 21 force
execute as @p at @s run title @s actionbar {"text":"*░▓▓=▒*░","color":"gold"}
schedule function kitpvp:debug/fx_e_18 1t replace
