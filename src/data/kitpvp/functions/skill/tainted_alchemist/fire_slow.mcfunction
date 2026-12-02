function kitpvp:skill/tainted_alchemist/clear_splash
scoreboard players set @s kitpvp.cd 1000
title @s actionbar {"text":"缓慢药水：缓慢 IV（25 秒）","color":"dark_gray"}
playsound minecraft:entity.splash_potion.throw master @s ~ ~ ~ 0.8 1.0
