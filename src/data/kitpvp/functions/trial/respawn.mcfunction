# 试炼中死亡 → 原地复活（判据 tag=kitpvp.in_trial，由 player/after_death 调用）
tag @s remove kitpvp.respawn_pending
scoreboard players set @s kitpvp.alive 1
gamemode creative @s
effect give @s minecraft:instant_health 1 5 true
function kitpvp:trial/spawn
title @s actionbar {"text":"试炼场地：已回到出生点","color":"gray"}
