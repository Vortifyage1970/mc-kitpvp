# 老虎机·中密度 13/20
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 1.33 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.87 0.87 0.87 0.26 19 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:crit ~ ~1 ~ 0.98 0.98 0.98 0.27 16 force
schedule function kitpvp:skill/tainted_enchanter/fx/fx_e_14 2t replace
