tag @s add kitpvp.soul_cz_self
execute at @r[tag=kitpvp.selected,scores={kitpvp.alive=1},tag=!kitpvp.spectator,tag=!kitpvp.in_pve,tag=!kitpvp.in_lobby,tag=!kitpvp.in_trial,tag=!kitpvp.respawn_pending,gamemode=survival,tag=!kitpvp.soul_cz_self,tag=!kitpvp.soul_cz_target] run tp @a[tag=kitpvp.soul_cz_target,limit=1] ~ ~ ~
tag @s remove kitpvp.soul_cz_self
