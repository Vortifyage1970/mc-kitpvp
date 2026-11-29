# 过载演出 FX_E 第 11/20 拍
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.9 0.63 1
execute as @p at @s run playsound minecraft:block.note_block.snare master @s ~ ~ ~ 1.0 1.0 1
execute as @p at @s run particle minecraft:enchant ~ ~1 ~ 0.67 0.67 0.67 0.12 16 force
execute as @p at @s run title @s actionbar {"text":"░=%&+&$","color":"aqua"}
schedule function kitpvp:debug/fx_e_12 1t replace
