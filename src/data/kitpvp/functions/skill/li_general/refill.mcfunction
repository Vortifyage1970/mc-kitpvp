clear @s minecraft:arrow

# Only reclaim loose arrows thrown by this archer, never another player's stack.
data modify storage kitpvp:archer owner set from entity @s UUID
execute as @e[type=item,nbt={Item:{id:"minecraft:arrow"}}] if data entity @s Thrower run function kitpvp:skill/archer/reclaim
data remove storage kitpvp:archer owner
data remove storage kitpvp:archer candidate

give @s minecraft:arrow 3

title @s actionbar {"text":"换弹完成：3 支箭","color":"gold"}
playsound minecraft:item.crossbow.loading_end master @s ~ ~ ~ 0.8 1.3

# 冷却 600 刻（30 秒）必须写在最后一行，否则同函数里靠它判定的行全被自己拦死
scoreboard players set @s kitpvp.li_reload 600
tag @s add kitpvp.li_reload_cd
