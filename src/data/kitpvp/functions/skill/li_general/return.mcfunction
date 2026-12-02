# 先清所有李将军的弓再补发，避免「归还原弓」与「补发新弓」叠成两把
execute as @a[scores={kitpvp.kit=98}] run clear @s minecraft:bow{KitAWP:1b}

execute as @a[scores={kitpvp.kit=98,kitpvp.alive=1},tag=!kitpvp.spectator] run function kitpvp:skill/li_general/give_bow

tellraw @a [{"text":"[!] ","color":"green","bold":true},{"text":"李将军的 AWP 已归还","color":"gray"}]
