tag @s add kitpvp.tainted_alchemist_elixir_used
function kitpvp:skill/tainted_alchemist/clear_elixir
title @s actionbar {"text":"凋零药水：凋零 III（30 秒）","color":"dark_gray"}
playsound minecraft:entity.splash_potion.throw master @s ~ ~ ~ 0.8 1.0
