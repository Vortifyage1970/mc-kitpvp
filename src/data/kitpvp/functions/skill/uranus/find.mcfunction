tag @s add kitpvp.ice_source
execute as @e[tag=kitpvp.pve_mob,distance=..6,scores={kitpvp.frost=40..},nbt={HurtTime:10s}] at @s run function kitpvp:skill/uranus/check
tag @s remove kitpvp.ice_source
