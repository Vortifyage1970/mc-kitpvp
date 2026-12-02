function kitpvp:skill/tainted_alchemist/clear_splash
scoreboard players set @s kitpvp.cd 1000
title @s actionbar {"text":"伤害药水：瞬间伤害 II","color":"red"}
playsound minecraft:entity.splash_potion.throw master @s ~ ~ ~ 0.8 1.0
