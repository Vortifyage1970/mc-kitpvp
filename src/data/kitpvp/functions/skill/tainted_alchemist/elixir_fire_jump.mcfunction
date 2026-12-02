tag @s add kitpvp.tainted_alchemist_elixir_used
function kitpvp:skill/tainted_alchemist/clear_elixir
title @s actionbar {"text":"跳跃太高药水：跳跃提升（5 秒）","color":"yellow"}
playsound minecraft:entity.splash_potion.throw master @s ~ ~ ~ 0.8 1.0
