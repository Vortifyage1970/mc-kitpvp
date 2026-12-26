execute store result score #arena_now kitpvp.game if entity @e[tag=kitpvp.earth_hacker,tag=kitpvp.pve_mob]
execute unless score #state kitpvp.game matches 1 if score #arena_now kitpvp.game < #arena_hackers kitpvp.game run function kitpvp:summon/earth_hacker_death
scoreboard players operation #arena_hackers kitpvp.game = #arena_now kitpvp.game
