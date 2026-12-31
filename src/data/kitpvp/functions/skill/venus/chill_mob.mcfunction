execute if entity @s[tag=kitpvp.venus_chilled] run scoreboard players add @s kitpvp.coldness 1
execute unless entity @s[tag=kitpvp.venus_chilled] if score @s kitpvp.coldness matches 1.. run scoreboard players remove @s kitpvp.coldness 1
execute if score @s kitpvp.coldness matches 101.. run scoreboard players set @s kitpvp.coldness 100
execute if score @s kitpvp.coldness matches 20.. run function kitpvp:skill/venus/chill_apply
tag @s remove kitpvp.venus_chilled
