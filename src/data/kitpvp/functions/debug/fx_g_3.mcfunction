# 过载演出 FX_G 第 3/24 拍
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1.0 1.59 1
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 0.38 0.38 0.38 0.35 26 force
execute as @p at @s run title @s actionbar {"text":"&#$$","color":"yellow"}
schedule function kitpvp:debug/fx_g_4 1t replace
