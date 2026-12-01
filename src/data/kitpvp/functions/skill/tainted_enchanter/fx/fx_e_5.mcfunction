# 老虎机·中密度 5/20
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.9 0.89 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 0.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:cherry_leaves ~ ~1 ~ 0.72 0.72 0.72 0.35 12 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:wax_on ~ ~1 ~ 1.07 1.07 1.07 0.35 22 force
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:entity.parrot.imitate.ghast master @s ~ ~ ~ 0.75 1.2 1
schedule function kitpvp:skill/tainted_enchanter/fx/fx_e_6 1t replace
