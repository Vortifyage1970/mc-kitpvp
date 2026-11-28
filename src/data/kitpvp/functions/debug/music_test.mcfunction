# 复音测试：一次发 6 个音，全是同一音色（harp）、音高不同 —— 应该听到一个和弦
# 如果只听到一个音，说明客户端对同一种音效有并发限制，那就改用“一条旋律拆成不同音色”的方案
execute as @p at @s run playsound minecraft:block.note_block.harp master @s ^0 ^ ^ 1.0 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.harp master @s ^0 ^ ^ 1.0 0.66742 1
execute as @p at @s run playsound minecraft:block.note_block.harp master @s ^0 ^ ^ 1.0 0.749154 1
execute as @p at @s run playsound minecraft:block.note_block.harp master @s ^0 ^ ^ 1.0 0.890899 1
execute as @p at @s run playsound minecraft:block.note_block.harp master @s ^0 ^ ^ 1.0 1.122462 1
execute as @p at @s run playsound minecraft:block.note_block.harp master @s ^0 ^ ^ 1.0 1.33484 1
# 对照组：同样的六个音，但每个换成不同音色
execute as @p at @s run playsound minecraft:block.note_block.bass master @s ^0 ^ ^ 1.0 0.5 1
execute as @p at @s run playsound minecraft:block.note_block.bell master @s ^0 ^ ^ 1.0 0.66742 1
execute as @p at @s run playsound minecraft:block.note_block.chime master @s ^0 ^ ^ 1.0 0.749154 1
execute as @p at @s run playsound minecraft:block.note_block.flute master @s ^0 ^ ^ 1.0 0.890899 1
execute as @p at @s run playsound minecraft:block.note_block.guitar master @s ^0 ^ ^ 1.0 1.122462 1
execute as @p at @s run playsound minecraft:block.note_block.xylophone master @s ^0 ^ ^ 1.0 1.33484 1
tellraw @a [{"text":"[音乐测试] 先响 6 个同音色 harp 和弦，再响 6 个不同音色 —— 听两次，看哪次是“全响”","color":"yellow"}]
