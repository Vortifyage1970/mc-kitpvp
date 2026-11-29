# 过载演出 FX_F 第 11/14 拍
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:entity.arrow.hit_player master @s ~ ~ ~ 1.0 1.0 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.54 0.54 0.54 0.11 10 force
execute as @p at @s run title @s actionbar {"text":"=#▒+*░","color":"yellow"}
schedule function kitpvp:debug/fx_f_12 1t replace
