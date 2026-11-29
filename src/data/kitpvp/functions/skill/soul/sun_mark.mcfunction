# @s = 被日蚀锁定的玩家：一次性 10 秒失明 + 一个跟着他走的倒计时（噪音窗口仍 20 秒，见 sun_hit）
effect give @s minecraft:blindness 10 0 true
tag @s add kitpvp.sun_hit
scoreboard players set @s kitpvp.sun_hit_timer 400
scoreboard players set @s kitpvp.sun_hit_next 20
