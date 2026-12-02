function kitpvp:skill/chaos_alchemist/clear_splash
scoreboard players set @s kitpvp.cd 1200
title @s actionbar {"text":"吐根酊：抗性 III / 挖掘疲劳 VII / 中毒（20/20/40 秒）","color":"gray"}
playsound minecraft:entity.splash_potion.throw master @s ~ ~ ~ 0.8 1.0
