# 首行无条件推进快照，漏写会每刻连发
scoreboard players operation @s kitpvp.carson_last = @s kitpvp.carson_used

# 使用侧也要起冷却：满仓时 cd 早转回 0，不在这里压住的话，投出一枚下一拍就被补回（见 03 §2.13）
# ..0 守卫：计时中再投不重置，否则连投会把补货推得越来越远
execute if score @s kitpvp.cd matches ..0 run scoreboard players set @s kitpvp.cd 160

# 蛋一用就会刷出一只带 carson_token 的鸡（只是载体）：以最近载体的位置召暴徒，再清掉载体
# 保持 @s 是使用者，只把执行位置移到蛋的落点；被别人丢弃的蛋也照常能用
execute at @e[type=minecraft:chicken,tag=kitpvp.carson_token,distance=..16,sort=nearest,limit=1] run function kitpvp:skill/chaos_arsonist/summon
# 载体被秒杀 / 掉出世界时退回玩家脚下，别让一枚蛋白耗
execute unless entity @e[type=minecraft:chicken,tag=kitpvp.carson_token,distance=..16] at @s run function kitpvp:skill/chaos_arsonist/summon
kill @e[type=minecraft:chicken,tag=kitpvp.carson_token,distance=..16]
