# 老虎机·中密度 16/20
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.7 1.0 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.7 1.0 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:cherry_leaves ~ ~1 ~ 1.35 1.35 1.35 0.29 20 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:cherry_leaves ~ ~1 ~ 1.08 1.08 1.08 0.34 18 force
schedule function kitpvp:skill/tainted_enchanter/fx/fx_e_17 3t replace
