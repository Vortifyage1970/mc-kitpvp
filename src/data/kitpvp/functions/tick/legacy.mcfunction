execute as @a[gamemode=survival,tag=!kitpvp.in_pve,tag=kitpvp.selected,tag=!kitpvp.respawn_pending,scores={kitpvp.kit=78,kitpvp.alive=1}] at @s unless entity @s[nbt={Health:0.0f}] run function kitpvp:skill/fighter/tick
execute as @a[gamemode=survival,tag=!kitpvp.in_pve,tag=kitpvp.selected,tag=!kitpvp.respawn_pending,scores={kitpvp.kit=79,kitpvp.alive=1}] at @s unless entity @s[nbt={Health:0.0f}] run function kitpvp:skill/charger/tick
execute as @a[gamemode=survival,tag=!kitpvp.in_pve,tag=kitpvp.selected,tag=!kitpvp.respawn_pending,scores={kitpvp.kit=80,kitpvp.alive=1}] at @s unless entity @s[nbt={Health:0.0f}] run function kitpvp:skill/puppeteer/tick
execute as @a[gamemode=survival,tag=!kitpvp.in_pve,tag=kitpvp.selected,tag=!kitpvp.respawn_pending,scores={kitpvp.kit=90,kitpvp.alive=1}] at @s unless entity @s[nbt={Health:0.0f}] run function kitpvp:skill/otto/tick
execute as @a[tag=kitpvp.pve_fighting,gamemode=adventure,tag=!kitpvp.respawn_pending,scores={kitpvp.kit=78,kitpvp.alive=1}] at @s unless entity @s[nbt={Health:0.0f}] run function kitpvp:skill/fighter/tick
execute as @a[tag=kitpvp.pve_fighting,gamemode=adventure,tag=!kitpvp.respawn_pending,scores={kitpvp.kit=79,kitpvp.alive=1}] at @s unless entity @s[nbt={Health:0.0f}] run function kitpvp:skill/charger/tick
execute as @a[tag=kitpvp.pve_fighting,gamemode=adventure,tag=!kitpvp.respawn_pending,scores={kitpvp.kit=90,kitpvp.alive=1}] at @s unless entity @s[nbt={Health:0.0f}] run function kitpvp:skill/otto/tick
execute as @e[type=skeleton,tag=kitpvp.puppet] at @s run function kitpvp:skill/puppeteer/guard
execute as @a[tag=kitpvp.downed] at @s unless entity @s[nbt={Health:0.0f}] run function kitpvp:skill/puppeteer/watch
