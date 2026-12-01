# 爆奖 A：高音琶音 + 烟花
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.9 2.0 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.8 1.5 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run playsound minecraft:entity.firework_rocket.blast master @s ~ ~ ~ 0.6 1.0 1
execute as @a[tag=kitpvp.fx_owner,limit=1] at @s run particle minecraft:firework ~ ~1 ~ 1.8 1.8 1.8 0.4 25 force
