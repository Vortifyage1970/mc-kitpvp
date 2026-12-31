clear @s minecraft:arrow

# Only reclaim loose arrows thrown by this archer, never another player's stack.
data modify storage kitpvp:archer owner set from entity @s UUID
execute as @e[type=item,nbt={Item:{id:"minecraft:arrow"}}] if data entity @s Thrower run function kitpvp:skill/archer/reclaim
data remove storage kitpvp:archer owner
data remove storage kitpvp:archer candidate

give @s minecraft:arrow 16

title @s actionbar {"text":"换弹完成：16 支箭","color":"gold"}
playsound minecraft:item.crossbow.loading_end master @s ~ ~ ~ 0.8 1.3
execute at @s run particle minecraft:item minecraft:feather ~ ~1 ~ 0.36 0.32 0.36 0.05 5 normal @s
