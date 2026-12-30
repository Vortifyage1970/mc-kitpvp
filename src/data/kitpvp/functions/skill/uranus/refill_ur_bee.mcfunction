execute store result score #stock kitpvp.game run clear @s minecraft:bee_spawn_egg{KitDrone:1b} 0
execute if score #stock kitpvp.game matches ..1 run give @s minecraft:bee_spawn_egg{KitDrone:1b,display:{Name:'{"text":"寒霜无人机","italic":false,"color":"aqua"}'},EntityTag:{id:"minecraft:bee",Tags:["kitpvp.frost_drone","kitpvp.frost_new"],CustomName:'{"text":"寒霜无人机","color":"aqua"}',CustomNameVisible:1b,PersistenceRequired:1b,Health:20f,Attributes:[{Name:"minecraft:generic.max_health",Base:20.0}],CannotEnterHiveTicks:999999}} 1
scoreboard players set @s kitpvp.ur_bee 0
