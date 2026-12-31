data modify storage kitpvp:archer owner set from entity @s UUID
scoreboard players set #loose_bow kitpvp.game 0
execute as @e[type=item,nbt={Item:{id:"minecraft:bow",tag:{KitTaintedBow:1b}}}] if data entity @s Thrower run function kitpvp:skill/archer/check_thrower
data remove storage kitpvp:archer owner
data remove storage kitpvp:archer candidate
execute if score #loose_bow kitpvp.game matches 0 run function kitpvp:skill/tainted_archer/give_bow
