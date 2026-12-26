scoreboard players set #arena_wood kitpvp.game 240
execute store result score #arena_farmers kitpvp.game if entity @e[tag=kitpvp.arena_farmer]
execute if score #arena_farmers kitpvp.game matches ..254 run function kitpvp:pve/mob/wood
