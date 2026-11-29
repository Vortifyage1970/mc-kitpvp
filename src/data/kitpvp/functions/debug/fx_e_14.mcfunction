# 过载演出 FX_E 第 14/20 拍
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ~ ~ ~ 0.9 2.0 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 0.74 0.74 0.74 0.4 18 force
execute as @p at @s run title @s actionbar {"text":"#+&$&&","color":"green"}
schedule function kitpvp:debug/fx_e_15 1t replace
