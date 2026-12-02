function kitpvp:skill/chaos_alchemist/clear_splash
scoreboard players set @s kitpvp.cd 1200
title @s actionbar {"text":"肾上腺素：速度 II / 伤害吸收 V / 中毒 II 40 秒","color":"aqua"}
playsound minecraft:entity.splash_potion.throw master @s ~ ~ ~ 0.8 1.0
