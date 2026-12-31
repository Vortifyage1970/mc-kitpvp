scoreboard players set @s kitpvp.empowered 1
execute if score @s kitpvp.growth matches 5 run advancement grant @s only kitpvp:profile/ev/fighter_grow5
effect give @s minecraft:strength infinite 1 true
playsound minecraft:entity.player.attack.strong player @s ~ ~ ~ 1 1
scoreboard players set #pool_size kitpvp.game 4
function kitpvp:util/random_index
execute if score #rng kitpvp.game matches 0 run tellraw @a[tag=kitpvp.selected] [{"selector":"@s"},{"text":"：你们解决问题，还是只会仰仗干戈吗！？"}]
execute if score #rng kitpvp.game matches 1 run tellraw @a[tag=kitpvp.selected] [{"selector":"@s"},{"text":"：劲发江潮落！气收秋毫平。"}]
execute if score #rng kitpvp.game matches 2 run tellraw @a[tag=kitpvp.selected] [{"selector":"@s"},{"text":"：千招百式在一息！"}]
execute if score #rng kitpvp.game matches 3 run tellraw @a[tag=kitpvp.selected] [{"selector":"@s"},{"text":"：形不成形，意不在意，再去练练吧！"}]
execute at @s run particle minecraft:dust 0.85 0.04 0.08 1.4 ~ ~1 ~ 0.36 0.32 0.36 0.05 15 normal
