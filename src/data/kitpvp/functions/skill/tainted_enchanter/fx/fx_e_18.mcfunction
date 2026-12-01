# 老虎机·中密度 18/20
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.7 1.33 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.7 1.33 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:cherry_leaves ~ ~1 ~ 0.85 0.85 0.85 0.3 28 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:end_rod ~ ~1 ~ 1.09 1.09 1.09 0.3 29 force
schedule function kitpvp:skill/tainted_enchanter/fx/fx_e_19 3t replace
