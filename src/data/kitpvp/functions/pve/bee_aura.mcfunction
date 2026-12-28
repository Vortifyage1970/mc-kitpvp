effect give @a[tag=kitpvp.pve_fighting,distance=..10] minecraft:mining_fatigue 1 2 true
effect give @a[tag=kitpvp.pve_fighting,distance=..10] minecraft:slowness 1 1 true
execute as @a[tag=kitpvp.pve_fighting,distance=..10] unless score @s kitpvp.ur_sound matches 1.. at @s run playsound minecraft:block.conduit.deactivate master @s ~ ~ ~ 0.8 0.9
execute as @a[tag=kitpvp.pve_fighting,distance=..10] unless score @s kitpvp.ur_sound matches 1.. run scoreboard players set @s kitpvp.ur_sound 40
