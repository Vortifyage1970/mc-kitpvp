function kitpvp:fx/soul
summon minecraft:bee ~ ~1 ~ {id:"minecraft:bee",Tags:["kitpvp.frost_drone","kitpvp.frost_new","kitpvp.soul_drone","kitpvp.soul_drone_new"],CustomName:'{"text":"寒霜无人机","color":"aqua"}',CustomNameVisible:1b,PersistenceRequired:1b,Health:20f,Attributes:[{Name:"minecraft:generic.max_health",Base:20.0}],CannotEnterHiveTicks:999999}
scoreboard players set @e[type=bee,tag=kitpvp.soul_drone_new,distance=..3] kitpvp.ur_life 400
tag @e[type=bee,tag=kitpvp.soul_drone_new,distance=..3] remove kitpvp.soul_drone_new
