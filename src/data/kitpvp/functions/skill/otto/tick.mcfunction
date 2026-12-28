execute unless predicate kitpvp:sneaking if score @s kitpvp.momentum matches 1.. run function kitpvp:skill/otto/release
execute if predicate kitpvp:sneaking run function kitpvp:skill/otto/charge
execute if score @s kitpvp.ot_use matches 1.. if score @s kitpvp.wolves matches 1.. run function kitpvp:skill/otto/wolves
scoreboard players set @s kitpvp.ot_use 0
execute if score @s kitpvp.ot_hit matches 10.. run function kitpvp:skill/otto/voice_hit
execute if score @s kitpvp.ot_hurt matches 20.. run function kitpvp:skill/otto/voice_hurt
execute if score @s kitpvp.ot_kill matches 1.. run function kitpvp:skill/otto/voice_kill
