# 由 tools/gen_lyrics.py 生成，别手改（改 lyrics/*.txt 后重跑）
# 每刻推进由 lyric/tick.mcfunction 负责，这里只按时间轴派发
execute if score @s kitpvp.amp_lyr_t matches 0 run title @s actionbar {"text":"","color":"white"}
execute if score @s kitpvp.amp_lyr_t matches 40 run title @s actionbar {"text":"（第一句）","color":"white"}
execute if score @s kitpvp.amp_lyr_t matches 120 run title @s actionbar {"text":"（第二句）","color":"white"}
execute if score @s kitpvp.amp_lyr_t matches 200 run title @s actionbar {"text":"（第三句）","color":"white"}
execute if score @s kitpvp.amp_lyr_t matches 280 run title @s actionbar {"text":"（第四句）","color":"white"}
execute if score @s kitpvp.amp_lyr_t matches 360 run title @s actionbar {"text":"（第五句）","color":"white"}
execute if score @s kitpvp.amp_lyr_t matches 440 run title @s actionbar {"text":"（第六句）","color":"white"}
execute if score @s kitpvp.amp_lyr_t matches 520 run title @s actionbar {"text":"（第七句）","color":"white"}
execute if score @s kitpvp.amp_lyr_t matches 600 run title @s actionbar {"text":"（第八句）","color":"white"}
execute if score @s kitpvp.amp_lyr_t matches 680 run title @s actionbar {"text":"-","color":"white"}
