tag @s add kitpvp.tainted_alchemist_elixir_used
function kitpvp:skill/tainted_alchemist/clear_elixir
title @s actionbar {"text":"剧毒药水：剧毒 I（70 秒）","color":"green"}
playsound minecraft:entity.splash_potion.throw master @s ~ ~ ~ 0.8 1.0
