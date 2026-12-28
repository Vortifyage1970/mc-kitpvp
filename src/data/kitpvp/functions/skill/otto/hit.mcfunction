execute if score @s kitpvp.momentum matches ..399 run damage @a[gamemode=survival,tag=kitpvp.selected,tag=!kitpvp.invincible,distance=0.01..4,sort=nearest,limit=1] 5 minecraft:magic by @s
execute if score @s kitpvp.momentum matches 400 run damage @a[gamemode=survival,tag=kitpvp.selected,tag=!kitpvp.invincible,distance=0.01..4,sort=nearest,limit=1] 10 minecraft:magic by @s
execute if score @s kitpvp.momentum matches 400 unless score @s kitpvp.wolves matches 1.. run give @s minecraft:donkey_spawn_egg{EntityTag:{id:"minecraft:area_effect_cloud",Duration:1,WaitTime:0,Radius:0f},display:{Name:'{"text":"生成b三狼","italic":false}'},KitSkillOtto:1b}
execute if score @s kitpvp.momentum matches 400 run scoreboard players set @s kitpvp.wolves 1
scoreboard players set @s kitpvp.bump 40
playsound minecraft:entity.player.attack.knockback player @a[distance=..12] ~ ~ ~ 1 1
