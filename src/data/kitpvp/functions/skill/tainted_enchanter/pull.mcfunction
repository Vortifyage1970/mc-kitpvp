# 领域外沿用原 1024 档阈值。领域内按千分比抽取，基础 10/1000。
scoreboard players set #li_sixty kitpvp.game 60
scoreboard players set #li_1024 kitpvp.game 1024
scoreboard players set #li_1000 kitpvp.game 1000
scoreboard players set #li_pm kitpvp.game 6
execute if entity @s[tag=kitpvp.ench_domain] run scoreboard players set #li_pm kitpvp.game 10
execute if score @s kitpvp.li_pity matches 73.. run scoreboard players operation #li_tmp kitpvp.game = @s kitpvp.li_pity
execute if score @s kitpvp.li_pity matches 73.. run scoreboard players remove #li_tmp kitpvp.game 72
execute if score @s kitpvp.li_pity matches 73.. run scoreboard players operation #li_tmp kitpvp.game *= #li_sixty kitpvp.game
execute if score @s kitpvp.li_pity matches 73.. run scoreboard players operation #li_pm kitpvp.game += #li_tmp kitpvp.game
scoreboard players operation #li_t kitpvp.game = #li_pm kitpvp.game
scoreboard players operation #li_t kitpvp.game *= #li_1024 kitpvp.game
scoreboard players operation #li_t kitpvp.game /= #li_1000 kitpvp.game
scoreboard players set #pool_size kitpvp.game 1024
execute if entity @s[tag=kitpvp.ench_domain] run scoreboard players set #pool_size kitpvp.game 1000
execute if entity @s[tag=kitpvp.ench_domain] run scoreboard players operation #li_t kitpvp.game = #li_pm kitpvp.game
function kitpvp:util/random_index
scoreboard players operation #li_r kitpvp.game = #rng kitpvp.game
execute if score #li_r kitpvp.game < #li_t kitpvp.game run scoreboard players set @s kitpvp.li_pity 0
execute if score #li_r kitpvp.game < #li_t kitpvp.game run function kitpvp:skill/tainted_enchanter/pull_jackpot
execute unless score #li_r kitpvp.game < #li_t kitpvp.game run function kitpvp:skill/tainted_enchanter/pull_normal
function kitpvp:skill/tainted_enchanter/hud_refresh
