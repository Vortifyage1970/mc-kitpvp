function kitpvp:skill/chaos_alchemist/clear_splash
scoreboard players set @s kitpvp.cd 1200
title @s actionbar {"text":"肌肉松弛剂：再生 II / 隐身 / 漂浮 / 虚弱（25 秒）","color":"yellow"}
playsound minecraft:entity.splash_potion.throw master @s ~ ~ ~ 0.8 1.0
