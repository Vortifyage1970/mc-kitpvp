# 过载演出 FX_E 第 15/20 拍
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.9 1.0 1
execute as @p at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1.0 1.59 1
execute as @p at @s run particle minecraft:crit ~ ~1 ~ 0.59 0.59 0.59 0.4 29 force
execute as @p at @s run title @s actionbar {"text":"$=&=","color":"white"}
schedule function kitpvp:debug/fx_e_16 1t replace
