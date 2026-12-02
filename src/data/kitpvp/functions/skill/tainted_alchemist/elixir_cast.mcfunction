# 秘药：首行无条件推进 last（理由同一技能 cast）
scoreboard players operation @s kitpvp.tal_elixir_last = @s kitpvp.tal_elixir_used

execute if entity @s[tag=kitpvp.hold_ta_drink_prev] if entity @s[tag=kitpvp.tainted_alchemist_elixir_used] run function kitpvp:skill/tainted_alchemist/elixir_deny
execute if entity @s[tag=kitpvp.hold_ta_drink_prev] unless entity @s[tag=kitpvp.tainted_alchemist_elixir_used] run function kitpvp:skill/tainted_alchemist/elixir_fire
