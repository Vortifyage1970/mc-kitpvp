# @s = 美利坚：每刻推进 usa_t，按小节分派音乐与歌词（4 小节 × 32 刻 = 128 刻一轮）
scoreboard players add @s kitpvp.usa_t 1
execute if score @s kitpvp.usa_t matches 128.. run scoreboard players set @s kitpvp.usa_t 0
execute if score @s kitpvp.usa_t matches 0..31 at @s run function kitpvp:skill/earth/america_a
execute if score @s kitpvp.usa_t matches 32..63 at @s run function kitpvp:skill/earth/america_b
execute if score @s kitpvp.usa_t matches 64..95 at @s run function kitpvp:skill/earth/america_c
execute if score @s kitpvp.usa_t matches 96..127 at @s run function kitpvp:skill/earth/america_d
