# 高音过载 FX_E 12/20
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:block.note_block.guitar master @s ~ ~ ~ 0.85 1.59 1
execute as @p at @s run playsound minecraft:block.note_block.banjo master @s ~ ~ ~ 0.85 1.78 1
execute as @p at @s run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.85 1.41 1
execute as @p at @s run playsound minecraft:entity.parrot.imitate.parrot master @s ~ ~ ~ 0.9 1.2 1
execute as @p at @s run particle minecraft:glow ~ ~1 ~ 0.32 0.32 0.32 0.16 19 force
schedule function kitpvp:debug/fx_e_13 1t replace
