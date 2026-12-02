scoreboard players operation @s kitpvp.cal_elixir_last = @s kitpvp.cal_elixir_used

execute if entity @s[tag=kitpvp.hold_ca_drink_prev] if entity @s[tag=kitpvp.chaos_alchemist_elixir_used] run function kitpvp:skill/chaos_alchemist/elixir_deny
execute if entity @s[tag=kitpvp.hold_ca_drink_prev] unless entity @s[tag=kitpvp.chaos_alchemist_elixir_used] run function kitpvp:skill/chaos_alchemist/elixir_fire
