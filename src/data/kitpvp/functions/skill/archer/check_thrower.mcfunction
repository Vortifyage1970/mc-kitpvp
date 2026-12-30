data modify storage kitpvp:archer candidate set from storage kitpvp:archer owner
execute store success score #different kitpvp.game run data modify storage kitpvp:archer candidate set from entity @s Thrower
execute if score #different kitpvp.game matches 0 run scoreboard players set #loose_bow kitpvp.game 1
