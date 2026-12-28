execute if score #state kitpvp.game matches 1 as @a[tag=kitpvp.selected,tag=!kitpvp.in_pve,gamemode=survival,tag=!kitpvp.respawn_pending,scores={kitpvp.kit=72,kitpvp.alive=1}] at @s run function kitpvp:skill/neptune/tick
execute as @a[tag=kitpvp.pve_fighting,scores={kitpvp.kit=72,kitpvp.alive=1}] at @s run function kitpvp:skill/neptune/tick
execute as @e[type=snowball,nbt={Item:{tag:{KitRiptide:1b}}}] at @s run function kitpvp:skill/neptune/wave
kill @e[type=item,nbt={Item:{tag:{KitNeptuneGun:1b}}}]
kill @e[type=item,nbt={Item:{tag:{KitNeptuneAmmo:1b}}}]
